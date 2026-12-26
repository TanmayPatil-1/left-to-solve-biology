"""Finite HSPR witness, small labelled BFS and checks of the general proof."""

from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations
import json

if not __debug__:
    raise RuntimeError("Run with checks enabled")


def fib(i):
    a, b = 0, 1
    for _ in range(i):
        a, b = b, a + b
    return a


def pairs(a):
    return zip(a, a[1:] + a[:1])


# Internal index i has rank n-i. Indices n through 2n-1 label the leaves.
# Each array begins with two zeroes for an unused index and the root.
def level(t):
    s, q, circle, live = [0, 0], [0, 0], [1], {1: 2}
    for _ in range(t - 2):
        active = [u for u in circle if live[u]]
        added = {}
        for a, b in pairs(active):
            d = len(s)
            added[a] = d
            q.append(a)
            s.append(b)
            live[a] -= 1
            live[d] = 2
        circle = [v for u in circle for v in ([u, added[u]] if u in added else [u])]
    assert len(s) == fib(t + 1)
    return s, q, circle, live


def build(t, labels=()):
    s, q, circle, live = level(t)
    singles = [v for v in circle if live[v] == 1]
    assert len(set(labels)) == len(labels)
    for i in labels:
        a = singles[i]
        x = len(s)
        s.append(a)
        q.append(a)
        circle.insert(circle.index(a) + 1, x)
        live[a] = 0
        live[x] = 2
    slots = [v for v in circle for _ in range(live[v])]
    assert len(slots) == len(s)
    return tuple(s), tuple(q), circle, tuple(sorted(zip(slots[2:] + slots[:2], slots)))


def parents(s, q, records):
    p = s + tuple(a for a, _ in records)
    t = q + tuple(b for _, b in records)
    for arr in (p, t):
        assert len(arr) == 2 * len(s)
        assert sorted(arr[2:]) == [i for i in range(1, len(s)) for _ in range(2)]
        assert all(1 <= arr[i] < i for i in range(2, len(arr)))
    return p, t


def move(p, v, x, y):
    assert 1 < v < len(p) // 2 and x > v and y > v and p[x] == v > p[y] >= 1
    h, k = p[v], p[y]
    p[x], p[v], p[y] = h, k, v


def children(p, v):
    return [i for i in range(v + 1, len(p)) if p[i] == v]


def lower_bound(p, q, circle, j):
    n = len(p) // 2
    order = [i for v in circle for i in [v] + [a for a in range(n, 2*n) if q[a] == v]]
    assert sorted(order) == list(range(1, 2*n))
    if j:
        r = n - 1
        i = order.index(r)
        order = order[i:] + order[:i]
    z = {v: i for i, v in enumerate(order)}

    def score(a):
        return sum(z[i] < z[a[i]] for i in range(2, 2*n))

    if j:
        assert p[r] == order[-1] and set(children(p, r)).isdisjoint(children(q, r))
    if j >= 2:
        x = r - 1
        assert order[z[x] - 1] == p[x]
        assert all(v >= n and z[v] >= z[x] for v in children(p, r))
        assert all(v >= n and z[v] < z[x] for v in children(q, r))
        assert all(v >= n and z[v] < z[x] and q[v] not in (x, r) for v in children(p, x))
    return score(p) - score(q) + min(j, 2), order


# A leaf record is (source parent, target parent). Each reduction here
# gives a legal path. Success suffices and no completeness is assumed.
def options(h, k, records):
    v = len(records) - 1
    a = [y for x, y in records if x == v and y != v]
    b = [x for x, y in records if y == v and x != v]
    old = [p for p in records if v not in p]
    assert len(a) == len(b)
    if not a:
        yield 0, tuple(sorted(old + [(h, k)]))
    elif len(a) == 1:
        yield 1, tuple(sorted(old + [(h, a[0]), (b[0], k)]))
        yield 2, tuple(sorted(old + [(h, k), (b[0], a[0])]))
    else:
        for u, w in dict.fromkeys(permutations(a)):
            for c, d in dict.fromkeys(permutations(b)):
                yield 2, tuple(sorted(old + [(h, u), (c, w), (d, k)]))


@lru_cache(maxsize=180000)
def within(s, q, records, budget):
    if budget < 0:
        return False
    if len(s) == 2:
        return records == ((1, 1), (1, 1))
    for d, r in options(s[-1], q[-1], records):
        if within(s[:-1], q[:-1], r, budget - d):
            return True
    return False


def active(p, q, v):
    roots = [i for i in range(v + 1, len(p)) if p[i] <= v]
    assert roots == [i for i in range(v + 1, len(p)) if q[i] <= v]
    assert len(roots) == v + 1
    return tuple(sorted((p[i], q[i]) for i in roots))


def process_extras(p, q, circle, base):
    # Two lowest ranks exchange one child each at every older extra.
    # The lowest rank acts first. The descending cyclic order fixes
    # which remaining records the later circuit check should see.
    p = list(p)
    path = []
    n = len(p) // 2
    old = range(base, n - 2)
    for v in (n - 1, n - 2):
        grafts = []
        for w in sorted(old, key=lambda u: (circle.index(v)-circle.index(u)) % len(circle)):
            grafts.append(next(i for i in children(q, w) if p[i] != w))
            grafts.append(next(i for i in children(p, w) if q[i] != w))
        grafts.extend(children(q, v))
        promote = children(p, v) + grafts[:-2]
        for x, y in zip(promote, grafts, strict=True):
            path.append((v, x, y))
            move(p, v, x, y)
    for v in range(base, n):
        assert children(p, v) == children(q, v)
    assert len(path) == 4 * (n - base - 1)
    return p, path


def complete(p, q, base, budget):
    # Recover an actual labelled suffix independently of the shell proof.
    path = []
    for v in range(base - 1, 1, -1):
        a = [x for x in children(p, v) if q[x] != v]
        b = [x for x in children(q, v) if p[x] != v]
        trials = [list(zip(u, w)) for u in permutations(a) for w in permutations(b)]
        if len(a) == 1:
            c = next(x for x in children(p, v) if q[x] == v)
            trials.append([(c, b[0]), (a[0], c)])
        for trial in trials:
            work = p[:]
            for x, y in trial:
                move(work, v, x, y)
            assert children(work, v) == children(q, v)
            r = active(work, q, v - 1)
            if within(tuple(work[:v]), q[:v], r, budget - len(trial)):
                p = work
                budget -= len(trial)
                path.extend((v, x, y) for x, y in trial)
                break
        else:
            raise AssertionError("No certified suffix")
    assert tuple(p) == q and budget == 0
    return path


def witness(t, labels, report=False):
    s, u, z, records = build(t, labels)
    p, q = parents(s, u, records)
    d, order = lower_bound(p, q, z, len(labels))
    assert d == 2 * len(s) - 2 - t - max(0, len(labels) - 2)
    base = fib(t + 1)
    w, path = process_extras(p, q, z, base)
    residual = active(w, q, base - 1)
    assert within(tuple(w[:base]), q[:base], residual, d - len(path))
    if report:
        path.extend(complete(w, q, base, d - len(path)))
        w = list(p)
        for step in path:
            move(w, *step)
        assert tuple(w) == q and len(path) == d
        print(json.dumps(dict(leaves=len(s), source=p, target=q, order=order, path=path)))
    return d, residual


def lifts(records):
    # Every inverse of a disjoint two-move alignment.
    v = len(records)
    ans = set()
    for i, j, k in permutations(range(v), 3):
        h, a = records[i]
        b, c = records[j]
        d, g = records[k]
        r = [p for l, p in enumerate(records) if l not in (i, j, k)]
        r.extend([(v, a), (v, c), (b, v), (d, v)])
        ans.add((h, g, tuple(sorted(r))))
    return ans


def check_lifts(t):
    for j in range(3):
        ordinary = extra = 0
        indices = range(fib(t-2))
        for e in permutations(indices, j):
            s, q, z, records = build(t, e)
            d, _ = lower_bound(*parents(s, q, records), z, j)
            assert d == 2*len(s) - 2 - t and within(s, q, records, d)
            locks = set()
            for i in indices:
                if i not in e:
                    a, b, _, r = build(t, e+(i,))
                    locks.add((a[-1], b[-1], r))
            cases = lifts(records)
            assert locks <= cases
            for h, k, r in sorted(cases - locks):
                assert any(cost == 2 and within(s, q, w, d-1)
                           for cost, w in options(h, k, r))
            ordinary += len(cases) - len(locks)
            extra += len(locks)
        print("level, old extras, ordinary lifts, further locks", t, j, ordinary, extra)


def slot_arcs(t, step):
    _, _, circle, live = level(t)
    slots = [u for u in circle for _ in range(live[u])]
    return Counter(zip(slots, slots[step:] + slots[:step]))


def check_shifts(t):
    s, q, z, live = level(t)
    a = [u for u in z if live[u]]
    doubles = [u for u in z if live[u] == 2]
    assert slot_arcs(t, 3) == Counter(pairs(doubles)) + Counter(zip(a, a[2:]+a[:2]))
    proj = Counter((q[i] if live[i] == 2 else i, s[j] if live[j] == 2 else j)
                   for i, j in zip(a, a[2:]+a[:2]))
    assert proj == slot_arcs(t-1, 3)
    # The full short tour at level t leaves the same shifted list
    # at t-1 after suppression of the newest doubles.
    entries = slot_arcs(t, 2)
    assert entries >= Counter(pairs(a))
    entries.subtract(pairs(a))
    old = [u for u in z if u < fib(t)]
    _, _, _, old_live = level(t-1)
    old = [u for u in old if old_live[u]]
    proj = Counter((q[i], s[j]) for i, j in entries.elements())
    assert proj == Counter(zip(old, old[2:]+old[:2]))


def check_intervals(t, tags, records):
    # Directed graph vertices +v on the target side, -v on the source.
    # Verify every arc of the two outer layers of the upper construction.
    s, q, z, live = level(t)
    _, _, old, before = level(t-1)
    a = [u for u in old if before[u]]
    d = [u for u in z if live[u] == 2]
    d = [next(v for v in d if q[v] == u) for u in a]
    assert all(s[i] == v for i, v in zip(d, a[1:]+a[:1]))
    singles = [v for v in z if live[v] == 1]
    skipped = {a.index(singles[i]) for i in tags[:-2]}
    used = {a.index(singles[i]) for i in tags[-2:]}
    edges = Counter((b, -c) for c, b in records)
    edges.update((q[v], v) for v in d)
    edges.update((-v, -s[v]) for v in d)
    edges.update((-v, v) for v in d+a)
    savings = 0

    def spend(path):
        nonlocal savings
        assert path[0] == path[-1]
        edges.subtract(zip(path, path[1:]))
        savings += 1

    def double_run(start, stop):
        return [x for v in D[start:stop+1] for x in (-v, v)]

    for i in sorted(skipped):
        spend([-a[i], a[i], -a[i]])
        idx = [i]
        while True:
            idx.append((idx[-1]+1) % len(a))
            if idx[-1] in skipped:
                break
        u = [a[l] for l in idx]
        D = [d[l] for l in idx[:-1]]
        k = len(D) - 1
        selected = [j for j, l in enumerate(idx) if l in used]
        if k == 0:
            v = D[0]
            assert edges[v, -v] == 2
            edges.subtract([(v, -v)]*2 + [(-v, v), (u[0], v), (-v, -u[1])])
            edges[u[0], -u[1]] += 1
            savings += 2
            continue
        if not selected:
            spend(double_run(0, k)+[-D[0]])
        else:
            spend(double_run(0, selected[0]-1)+[-D[0]])
            spend(double_run(selected[-1], k)+[-D[selected[-1]]])
        tour = [-D[0]]
        for j in range(1, k+1):
            tour.extend([-u[j], u[j]])
            if j == k:
                break
            if len(selected) == 2 and j == selected[0]:
                spend(tour + double_run(j, selected[1]-1) + [-D[0]])
                tour = [-D[j]]
            else:
                tour.append(-D[j] if before[u[j]] == 2 else D[j])
        spend(tour + [D[k], tour[0]])
    assert savings == 3*len(skipped) + 2
    assert min(edges.values()) >= 0
    # What survives must be the previous level minus its all-active tour.
    for v in d:
        for x in (v, -v):
            incoming = [a for a, b in edges.elements() if b == x]
            outgoing = [b for a, b in edges.elements() if a == x]
            assert len(incoming) == len(outgoing) <= 1
            if incoming:
                edges.subtract([(incoming[0], x), (x, outgoing[0])])
                edges[incoming[0], outgoing[0]] += 1
    expected = slot_arcs(t-1, 2)
    expected.subtract(pairs(a))
    assert edges == Counter((i, -j) for i, j in expected.elements())


def audit(t):
    count = 0
    ids = range(fib(t-2))
    for j in range(3, len(ids)+1):
        # Only the two youngest and the subset of older insertions matter.
        for extras in combinations(ids, j):
            for last in permutations(extras, 2):
                labels = tuple(i for i in extras if i not in last) + last
                if t <= 7:
                    _, r = witness(t, labels)
                else:
                    s, q, z, R = build(t, labels)
                    p, u = parents(s, q, R)
                    w, _ = process_extras(p, u, z, fib(t+1))
                    r = active(w, u, fib(t+1)-1)
                check_intervals(t, labels, r)
                count += 1
    print("level and interval checks", t, count)


def ordered_check(distance):
    # Additional bounded BFS using the rank-order theorem. Active lower
    # vertices can be placed just after their target parent for each test.
    s, q, z, R = build(7, (0, 1, 2))
    r = len(s) - 1
    z = z[z.index(r):] + z[:z.index(r)]
    pos = {u:i for i,u in enumerate(z)}

    def delta(v, h, records):
        return (sum((pos[u] < pos[h if u == v else s[u]]) - (pos[u] < pos[q[u]])
                    for u in range(2, v+1))
                + sum(pos[b] < pos[a] for a, b in records))

    def successors(v, h, records, remaining):
        outside = {(a,b) for a,b in records if a != v}
        for u in {t for p,t in records if p == v}:
            for a,b in outside:
                change = ((pos[v] < pos[a]) - (pos[v] < pos[h])
                          + (pos[u] < pos[h]) - (pos[u] < pos[v])
                          + (pos[b] < pos[v]) - (pos[b] < pos[a]))
                if 1 + change > remaining:
                    continue
                new = list(records)
                new.remove((v, u))
                new.remove((a, b))
                new.extend([(h, u), (v, b)])
                yield a, tuple(sorted(new))

    from collections import deque
    queue = deque([(s[r], R, 0)])
    seen = {(s[r], R)}
    matches = 0
    while queue:
        h, record, depth = queue.popleft()
        budget = distance - 1 - depth
        if record.count((r, r)) == 2:
            matches += 1
            v = r-1
            small = tuple(sorted([p for p in record if r not in p] + [(h, q[r])]))
            assert small.count((v, v)) < 2
            spare = budget - delta(v, s[v], small)
            assert not any(successors(v, s[v], small, spare))
        spare = budget - delta(r, h, record)
        for key in successors(r, h, record, spare):
            if key not in seen:
                seen.add(key)
                queue.append((*key, depth + 1))
    print("affordable rank-one states and matches", len(seen), matches)


def histories(n):
    p = [0] * (2*n)

    def grow(v, roots):
        if not v:
            yield tuple(p)
            return
        for a, b in combinations(roots, 2):
            p[a] = p[b] = v
            yield from grow(v-1, (v,) + tuple(i for i in roots if i not in (a, b)))
            p[a] = p[b] = 0

    yield from grow(n-1, tuple(range(n, 2*n)))


def neighbours(p):
    n = len(p) // 2
    for v in range(2, n):
        for x in children(p, v):
            for y in range(v+1, 2*n):
                if p[y] < v:
                    w = list(p)
                    move(w, v, x, y)
                    yield tuple(w)


def child_edges(p):
    # Independent child-list implementation of the cuts, suppression and
    # grafts. Compare the reference spr.c rules after reversing rank IDs.
    n = len(p) // 2
    kids = {v: children(p, v) for v in range(1, n)}
    for y in range(2, 2*n):
        for v in range(p[y]+1, min(y, n)):
            for pruned in kids[v]:
                stay = next(i for i in kids[v] if i != pruned)
                new = {a: list(b) for a, b in kids.items()}
                new[p[v]].remove(v)
                new[p[v]].append(stay)
                new[p[y]].remove(y)
                new[p[y]].append(v)
                new[v] = [pruned, y]
                w = [0] * (2*n)
                for a, b in new.items():
                    for i in b:
                        w[i] = a
                yield tuple(w)


def census(n):
    index = {p: i for i, p in enumerate(histories(n))}
    edges = []
    reps = {}
    for p, i in index.items():
        nb = set(neighbours(p))
        assert len(nb) == (n-2)*(n-1) and nb == set(child_edges(p))
        edges.append([index[w] for w in nb])
        reps.setdefault(p[:n], i)
    # One bit per source. Propagate all labelled searches one step at a time.
    seen = [0]*len(edges)
    for j, i in enumerate(reps.values()):
        seen[i] = 1 << j
    all_bits = (1 << len(reps)) - 1
    radius = 0
    while min(seen) != all_bits:
        layer = seen[:]
        for i, targets in enumerate(edges):
            bits = seen[i]
            for j in targets:
                layer[j] |= bits
        assert layer != seen
        seen = layer
        radius += 1
    assert radius == 3*(n-2)//2
    print("leaves, trees, source shapes, diameter", n, len(index), len(reps), radius)


def main():
    for n in range(2, 8):
        census(n)
    for t in range(4, 13):
        check_shifts(t)
    for t in (6, 7):
        check_lifts(t)
    for t in (6, 7, 8):
        audit(t)
    distance, _ = witness(7, (0, 1, 2), report=True)
    ordered_check(distance)
    assert distance > 3*(24-2)//2
    print(json.dumps({"interval": [str(distance)]*2}))


if __name__ == "__main__":
    main()

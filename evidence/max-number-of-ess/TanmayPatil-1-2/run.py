"""Count strict maxima in a coupled symmetric game using only integer arithmetic."""

from collections import Counter
from functools import cache
from itertools import combinations, product
import json

if not __debug__:
    raise SystemExit("Please run with assertions enabled.")

# Each tuple is a row mask, three linear coefficients and three pair corrections.
# In a given column the three rows and their three unordered pairs are sorted.
PARAMS = (
    (7, (0, -45630, -28454), (-37830, -28410, -27480)),
    (7, (0, -45630, -35462), (-37830, -35730, -34800)),
    (11, (-913, -46309, -46309), (-36660, 1099, 2614)),
    (11, (46309, 0, -35744), (-36844, -34354, -35029)),
    (13, (46309, 9827, -36788), (-39334, -39574, -39499)),
    (14, (37736, 46309, 0), (-45454, -46309, -46309)),
    (21, (-1118, -11294, -46309), (-11171, -38299, -10286)),
    (21, (-866, 46309, -46309), (45424, -39559, 46309)),
    (22, (-46309, -37293, -46309), (-42120, -42585, -41730)),
    (25, (46309, -36284, 38), (-37009, -39454, -37684)),
    (26, (46271, 8403, 46309), (-45649, -46114, -45649)),
    (28, (46309, 0, 37906), (-46309, -44794, -45649)),
)
TYPE = (0, 1, 2, 3, 4, 5, 5, 6, 7, 8, 8, 9, 10, 10, 10, 11, 11, 11)
QUOTA = (2, 3, 3, 3, 3)
DELTA = (614, 74, -454, -298, 74)
ROW = range(5)
COL = range(18)
TYPES = range(12)
MASK = tuple(v[0] for v in PARAMS)
ROWS = tuple(tuple(i for i in ROW if m >> i & 1) for m in MASK)
MULT = tuple(TYPE.count(t) for t in TYPES)
CELLS = tuple((c, i) for c in COL for i in ROWS[TYPE[c]])
SPECIAL = 9
MARK = {0: 2, 2: 3, 6: 2, 7: 2}
WEIGHT = {0: 1, 2: 1, 6: 6, 7: 36}
COPIES = 4909
L = 10**30
K = 10**17
ERR = 10**4
TARGET = 30397
MUMAX = 10**12 * L
T = 10**180
S = COPIES * (18 * L + 10)
B = tuple(L + 10 * (t == SPECIAL) for t in TYPES)
R = tuple((5 * QUOTA[i] + 4) * L // 5 + DELTA[i] for i in ROW)
F = {}
D = {}
Z = {}
P = {}
for t, (_, linear, pairs) in enumerate(PARAMS):
    for i, u in zip(ROWS[t], linear):
        Z[t, i] = int(MARK.get(t) == i)
        D[t, i] = K * WEIGHT.get(t, 0) * Z[t, i]
        F[t, i] = L * u - D[t, i] * (L // 10)
    for (i, j), h in zip(combinations(ROWS[t], 2), pairs):
        P[t, i, j] = P[t, j, i] = L + h


def trees():
    """All five-row trees in an order suited to deleting leaves."""
    for edges in combinations(combinations(ROW, 2), 4):
        degree = [0] * 5
        for a, b in edges:
            degree[a] += 1
            degree[b] += 1
        order = []
        while 1 in degree:
            a = degree.index(1)
            b, = [i + j - a for i, j in edges if a in (i, j) and degree[i + j - a]]
            order.append((a, b))
            degree[a] = 0
            degree[b] -= 1
        if len(order) == 4:
            yield tuple(order)


def decrement(quota, i):
    return quota[:i] + (quota[i] - 1,) + quota[i + 1:]




@cache
def singles(free, quota):
    if not free:
        return Counter({0: 1}) if not any(quota) else Counter()
    t = free[0]
    answer = Counter()
    for i in ROWS[t]:
        if quota[i]:
            for a, w in singles(free[1:], decrement(quota, i)).items():
                answer[a + 5 * Z[t, i]] += w
    return answer


def grouped(edges):
    choices = [[t for t in TYPES if a in ROWS[t] and b in ROWS[t]] for a, b in edges]
    for pick in product(*choices):
        rem = list(MULT)
        factor = 1
        for t in pick:
            factor *= rem[t]
            rem[t] -= 1
        if factor:
            free = tuple(t for t in TYPES for _ in range(rem[t]) if t != SPECIAL)
            for h in ROWS[SPECIAL] if rem[SPECIAL] else (None,):
                quota = decrement(QUOTA, h) if h is not None else QUOTA
                yield pick, h, free, quota, factor


def flow(edges, pick, h, j=None, i=None, tau=0):
    """The tree flow, with tau already assigned to the extra cell if present."""
    need = [4 * L // 5 + d for d in DELTA]
    if h is not None:
        need[h] -= 10
    charge = tau
    if j is not None:
        need[MARK[j]] -= tau
        if i is not None:
            need[i] += tau
    data = []
    for (a, b), t in zip(edges, pick):
        x = need[a]
        y = B[t] - x - (tau if t == j else 0)
        if min(x, y) < L // 20:
            return None, None
        need[b] -= y
        c = sum(ROWS[t]) - a - b
        z = tau if t == j else 0
        assert not z or c == MARK[t]
        charge += x * Z[t, a] + y * Z[t, b]
        ga = F[t, a] + D[t, a] * x - P[t, a, b] * y - P[t, a, c] * z
        gb = F[t, b] + D[t, b] * y - P[t, b, a] * x - P[t, b, c] * z
        gc = F[t, c] + D[t, c] * z - P[t, c, a] * x - P[t, c, b] * y
        data.append((t, a, b, c, ga, gb, gc))
    assert need[b] == 0
    if i is not None:
        r = MARK[j]
        c = sum(ROWS[j]) - i - r
        x = B[j] - tau
        gi = F[j, i] - P[j, i, r] * tau
        gr = F[j, r] + D[j, r] * tau - P[j, r, i] * x
        gc = F[j, c] - P[j, c, i] * x - P[j, c, r] * tau
        # This pair belongs to a single leaf of the reference tree.
        data.append((j, i, i, c, gi, gi, gc))
        data.append((j, i, i, r, gi, gi, gr))
    return data, charge


def gaps(data, mu):
    v = [0] * 5
    for t, a, b, c, ga, gb, gc in reversed(data):
        v[a] = v[b] + gb - ga + mu * (Z[t, a] - Z[t, b])
    single = max(v) - min(v) - 97 * L**2 // 100
    return [v[c] + gc - v[a] - ga + mu * (Z[t, a] - Z[t, c])
            for t, a, b, c, ga, gb, gc in data] + [single]


def ordinary(data):
    return all(max(gaps(data, m)) < 0 for m in (-MUMAX, MUMAX))


def exceptional(edges, pick, h, j, i, charge):
    for delta in (-COPIES * ERR, COPIES * ERR):
        tau = L // 10 + delta
        data, z = flow(edges, pick, h, j, i, tau)
        if data is None or z != charge + tau:
            return False
        extra = pick.index(j) if i is None else 5
        mu = gaps(data, 0)[extra]
        if abs(mu) > MUMAX:
            return False
        out = gaps(data, mu)
        assert out.pop(extra) == 0
        if max(out) >= 0:
            return False
    return True


def classes(edges, pick, h, free, quota):
    data, charge = flow(edges, pick, h)
    deg = (charge + L // 10) // (L // 5)
    assert abs(charge - deg * (L // 5)) <= ERR
    if ordinary(data):
        yield False, None, None, free, quota, deg
    for j, r in MARK.items():
        if j in pick:
            if r in edges[pick.index(j)]:
                continue
            if exceptional(edges, pick, h, j, None, charge):
                yield True, j, None, free, quota, deg
        else:
            rest = tuple(t for t in free if t != j)
            for i in ROWS[j]:
                if i != r and quota[i] and exceptional(edges, pick, h, j, i, charge):
                    yield True, j, i, rest, decrement(quota, i), deg


def histograms():
    V, W = Counter(), Counter()
    records = Counter()
    for edges in trees():
        for pick, h, free, quota, factor in grouped(edges):
            for flag, j, i, rest, left, deg in classes(edges, pick, h, free, quota):
                records[flag, j] += 1
                poly = W if flag else V
                for a, m in singles(rest, left).items():
                    poly[a + deg] += factor * m
    print("Verified ordinary and exceptional groups", dict(records), flush=True)
    return V, W


def payoff(a, b):
    """The entry A[a,b], with zero-based indices, without a dense allocation."""
    assert 0 <= a < 54 * COPIES and 0 <= b < 54 * COPIES
    ua, va = divmod(a, 54)
    ub, vb = divmod(b, 54)
    c, i = CELLS[va]
    d, j = CELLS[vb]
    t, h = TYPE[c], TYPE[d]
    value = 0
    if ua == ub and c == d:
        value = D[t, i] if i == j else -P[t, i, j]
    rhs = (2 * TARGET + 1) * (L // 10)
    # C has every column node, row nodes 0 through 3 and the shared charge.
    dot = (ua == ub) * ((c == d) + (i == j and i < 4)) + Z[t, i] * Z[h, j]
    ax = B[t] + (R[i] if i < 4 else 0) + Z[t, i] * rhs
    bx = B[h] + (R[j] if j < 4 else 0) + Z[h, j] * rhs
    bb = COPIES * (sum(B[p]**2 for p in TYPE) + sum(x**2 for x in R[:4])) + rhs**2
    penalty = S**2 * dot - S * (ax + bx) + bb
    return S**2 * value + S * (F[t, i] + F[h, j]) - T * penalty


@cache
def local_index():
    """Index the verified groups by local degree for the lazy list."""
    out = {}
    for edges in trees():
        for pick, h, free, quota, _ in grouped(edges):
            for is_extra, j, i, rest, left, deg in classes(edges, pick, h, free, quota):
                for d in singles(rest, left):
                    out.setdefault((is_extra, deg + d), []).append(
                        (edges, pick, h, j, i, rest, left, d))
    return out


def local_supports(flag, degree):
    """Yield each ordinary or exceptional local support at the specified degree."""
    label = {e: k for k, e in enumerate(CELLS)}
    for edges, pick, h, j, i, rest, left, budget in local_index().get((flag, degree), ()):
        options = [tuple(c for c in COL if TYPE[c] == t) for t in pick]
        for labels in product(*options):
            if len(set(labels)) < 4:
                continue
            fixed = [label[c, r] for c, pair in zip(labels, edges) for r in pair]
            if h is not None:
                fixed.append(label[TYPE.index(SPECIAL), h])
            if flag:
                mark = TYPE.index(j)
                fixed.append(label[mark, MARK[j]])
                if i is not None:
                    fixed.append(label[mark, i])
            occupied = {CELLS[a][0] for a in fixed}
            todo = tuple(c for c in COL if c not in occupied)
            assert tuple(TYPE[c] for c in todo) == rest

            def visit(pos, remaining, d):
                if pos == len(todo):
                    assert d == 0 and not any(remaining)
                    yield tuple(sorted(fixed))
                    return
                c = todo[pos]
                t = TYPE[c]
                for r in ROWS[t]:
                    if remaining[r]:
                        sub = decrement(remaining, r)
                        e = d - 5 * Z[t, r]
                        if singles(rest[pos + 1:], sub).get(e):
                            fixed.append(label[c, r])
                            yield from visit(pos + 1, sub, e)
                            fixed.pop()

            yield from visit(0, left, budget)


def supports():
    """Lazy list of all counted global supports, using an iterative depth-first walk."""
    def choices(block, exceptional, need):
        lo = max(0, need - 20 * (COPIES - 1 - block) + 5 * (block < exceptional))
        for d in range(lo, min(20, need) + 1):
            for local in local_supports(block == exceptional, d):
                yield d, tuple(54 * block + i for i in local)

    for exceptional in range(COPIES):
        stack = [choices(0, exceptional, TARGET)]
        prefix = []
        need = TARGET
        while stack:
            step = next(stack[-1], None)
            if step is None:
                stack.pop()
                if prefix:
                    need += prefix.pop()[0]
                continue
            d, support = step
            if len(stack) == COPIES:
                assert d == need
                yield tuple(i for _, part in prefix for i in part) + support
            else:
                prefix.append((d, support))
                need -= d
                stack.append(choices(len(stack), exceptional, need))


def divided(value, denominator):
    quotient, remainder = divmod(value, denominator)
    assert remainder == 0
    return quotient


def eliminate(a):
    """Bareiss elimination of the positive definite system. Keep the upper triangle."""
    n = len(a)
    assert all(a[i][j] == a[j][i] for i in range(n) for j in range(i))
    previous = 1
    for k in range(n):
        pivot = a[k][k]
        assert pivot > 0
        for i in range(k + 1, n):
            for j in range(i, n + 1):
                a[i][j] = divided(a[i][j] * pivot - a[k][i] * a[k][j], previous)
        previous = pivot
    z = [0] * n
    for i in reversed(range(n)):
        residual = a[i][n] * previous - sum(a[i][j] * z[j] for j in range(i + 1, n))
        z[i] = divided(residual, a[i][i])
    return z, previous


def direct_check():
    """One full support, with permutations of identical blocks factored out."""
    groups = [(1, next(local_supports(True, 0))),
              (3959, next(local_supports(False, 6))),
              (949, next(local_supports(False, 7)))]
    assert 1 + 3959 + 949 == COPIES and 3959 * 6 + 949 * 7 == TARGET
    scale = 3959 * 949

    def same(i, j):
        return payoff(i, j)

    def other(i, j):
        return payoff(i, j + 54)

    # These two matrices test within-group variations of zero group sum.
    for m, active in groups[1:]:
        assert m > 1 and len(active) == 22
        eliminate([[divided(other(i, j) - same(i, j), S**2)
                    for j in active] + [0] for i in active])

    def entry(g, i, h, j):
        v = scale * other(i, j)
        if g == h:
            v += divided(scale, groups[g][0]) * (same(i, j) - other(i, j))
        return v

    # On vectors constant across copies in a group, use total group coordinates.
    active = [(g, i) for g, (_, support) in enumerate(groups) for i in support]
    assert len(set(active)) == len(active) == 67
    table = {(g, i): [entry(g, i, h, j) for h, j in active]
             for g in range(3) for i in range(54)}
    last = table[active[-1]]
    system = []
    for e in active[:-1]:
        row = table[e]
        system.append([divided(row[-1] + last[j] - row[j] - last[-1], S**2)
                       for j in range(66)] + [divided(row[-1] - last[-1], S)])
    z, d = eliminate(system)
    z.append(S * d - sum(z))
    assert min(z) > 0
    values = {e: sum(x * y for x, y in zip(row, z)) for e, row in table.items()}
    largest = max(values.values())
    assert {e for e, v in values.items() if v == largest} == set(active)
    print("Direct face check passed with 67 active group coordinates", flush=True)


def coefficient(v, w):
    """Return COPIES times the required coefficient of W V^(COPIES-1)."""
    assert max(v) == 20 and max(w) <= 20 and v[0] > 0
    keep = [0] * 20 + [v[0] ** (COPIES - 1)]
    for m in range(1, TARGET + 1):
        a = sum((COPIES * i - m) * v[i] * keep[-i] for i in range(1, 21))
        value, rem = divmod(a, m * v[0])
        assert rem == 0 and value >= 0
        keep = keep[1:] + [value]
    return COPIES * sum(w[d] * keep[-d - 1] for d in w)


def bounds():
    assert len(CELLS) == 54 and sum(QUOTA) == 14 and sum(R) * COPIES == S
    assert sum(B[t] for t in TYPE) * COPIES == S
    assert set(MARK) == set(WEIGHT) and SPECIAL not in MARK
    assert all(MULT[t] == 1 and i in ROWS[t] for t, i in MARK.items())
    assert MULT[SPECIAL] == 1 and len(MARK) == 4
    assert L % 100 == 0 and L // 20 < L // 10 - COPIES * ERR
    assert L // 10 + COPIES * ERR < L // 5
    assert all(99 * L <= 100 * p <= 101 * L for p in P.values())
    assert min(D.values()) >= 0 and 100 * max(D.values()) <= L
    assert max(abs(v) for v in F.values()) * 1000 <= L**2
    assert 1000 * MUMAX <= L**2
    assert 97 * L**2 + 4 * L**2 // 10 < 100 * min(P.values()) * min(B)
    # H is the inverse of the active square constraint matrix.
    # Each entry has absolute value at most 5.
    r = 22 * COPIES + 1
    h = 5 * r
    q = 3 * L
    f = 54 * COPIES * max(map(abs, F.values()))
    beta = T - h**2 * q
    # D0 = h^2 (q S + f) / beta bounds the movement of the active vector.
    assert beta > 0
    assert (2 * h + 1) * q * h**2 * (q * S + f) < beta
    assert L // 20 > 1


def main():
    bounds()
    v, w = histograms()
    print("Ordinary counts", [v[d] for d in range(21)], flush=True)
    print("Exceptional counts", [w[d] for d in range(16)], flush=True)
    assert sum(v.values()) == 3041998489
    assert sum(w.values()) == 694630734
    assert max(w) == 15
    direct_check()
    count = coefficient(v, w)
    n = 54 * COPIES
    assert 1648784 * sum(v.values())**COPIES < count * 10**6
    assert 1648785 * sum(v.values())**COPIES > count * 10**6
    print("Strategies", n, "Support size", 22 * COPIES + 1, flush=True)
    assert 10**46553 <= count < 10**46554
    print("N = 4909 [t^30397] W(t) V(t)^4908")
    print("N has 46554 digits and starts with", count // 10**46534, flush=True)
    assert count**24 > 15120**n
    lo = 1498355528692
    assert lo**n < count * 10**(12 * n) < (lo + 1)**n
    print(json.dumps({"interval": ["1.498355528692", "1.498355528693"]}))


if __name__ == "__main__":
    main()

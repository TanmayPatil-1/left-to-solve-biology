"""Certificate for the number of strict simplex maxima of a 54-by-54 game."""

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
L = 10**9
T = 10**35
RADIUS = 10**18
SPECIAL = 11
ROW = range(5)
COL = range(18)
MASK = tuple(PARAMS[t][0] for t in TYPE)
ROWS = tuple(tuple(i for i in ROW if m >> i & 1) for m in MASK)
CELLS = tuple((c, i) for c in COL for i in ROWS[c])
LABEL = {e: k for k, e in enumerate(CELLS)}
B = tuple(L + 10 * (c == SPECIAL) for c in COL)
R = tuple(QUOTA[i] * L + 4 * L // 5 + DELTA[i] for i in ROW)
S = sum(B)
N = len(CELLS)
F = {}
P = {}
for c in COL:
    _, linear, correction = PARAMS[TYPE[c]]
    assert len(ROWS[c]) == len(linear) == len(correction) == 3
    for i, u in zip(ROWS[c], linear):
        F[c, i] = L * u
    for (i, j), h in zip(combinations(ROWS[c], 2), correction):
        P[c, i, j] = P[c, j, i] = L + h


def bounds():
    assert N == 54 and len(LABEL) == N and len(TYPE) == 18
    assert sum(QUOTA) == 14 and sum(R) == S and L % 5 == 0
    assert min(R + B) > 1 and S < 19 * L
    assert all(99 * L <= 100 * p <= 101 * L for p in P.values())
    assert all(100 * abs(u) <= L * L for u in F.values())
    assert 202 * L * S**2 + 100 * N * RADIUS < 400 * L * S**2
    assert 198 * L * S**2 > 100 * 100 * RADIUS
    assert 8 * L * S**2 + 2 * L**2 * S < T
    assert 23 + sum(map(abs, DELTA)) + sum(abs(b - L) for b in B) < L // 5
    assert all((QUOTA[i] + 1) * (min(B) - 1) > R[i] + 1 for i in ROW)
    beta = T // (22 * 23) - 4 * L
    assert beta > 0 and 100 * L**2 < beta * (L // 10)
    assert 5 * 4 * L * 100 * L**2 < beta
    # Bound the gap for any other retained row of a singleton column.
    assert 90 * L**2 + 2 * L**2 < 99 * L * min(B)


def matrix():
    """The symmetric payoff matrix with strategies numbered in CELLS order."""
    b = R + B
    cols = [[S * (h in (i, 5 + c)) - z for h, z in enumerate(b)] for c, i in CELLS]
    A = []
    for k, (c, i) in enumerate(CELLS):
        row = []
        for m, (d, j) in enumerate(CELLS):
            reward = -P[c, i, j] if c == d and i != j else 0
            penalty = sum(x * y for x, y in zip(cols[k], cols[m]))
            row.append(S**2 * reward + S * (F[c, i] + F[d, j]) - T * penalty)
        A.append(row)
    assert all(A[i][j] == A[j][i] for i in range(N) for j in range(N))
    return A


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
def completions(masks, quota):
    """Coefficient of the quota monomial in a product of linear forms."""
    if not masks:
        return int(not any(quota))
    return sum(completions(masks[1:], decrement(quota, i))
               for i in ROW if quota[i] and masks[0] >> i & 1)


def placements(edges):
    """Enumerate all split labels and fix the distinguished singleton if needed."""
    choices = [[c for c in COL if a in ROWS[c] and b in ROWS[c]] for a, b in edges]
    for pick in product(*choices):
        if len(set(pick)) != 4:
            continue
        free = tuple(c for c in COL if c not in pick and c != SPECIAL)
        masks = tuple(MASK[c] for c in free)
        for h in (None,) if SPECIAL in pick else ROWS[SPECIAL]:
            quota = QUOTA if h is None else decrement(QUOTA, h)
            ways = completions(masks, quota)
            if ways:
                yield pick, h, free, quota, ways


def gaps(edges, pick, h):
    """Return every split gap at the integer tree flow, keyed by inactive strategy."""
    need = [R[i] - QUOTA[i] * L for i in ROW]
    if h is not None:
        need[h] -= B[SPECIAL] - L
    flow = []
    for (a, b), c in zip(edges, pick):
        x = need[a]
        y = B[c] - x
        assert min(x, y) > L // 10
        need[b] -= y
        flow.append((a, b, c, x, y))
    assert need[b] == 0
    v = [0] * 5
    for a, b, c, x, y in reversed(flow):
        v[a] = v[b] + F[c, b] - F[c, a] + P[c, a, b] * (y - x)
    assert 10 * (max(v) - min(v)) < 9 * L**2
    out = {}
    for a, b, c, x, y in flow:
        k = sum(ROWS[c]) - a - b
        out[LABEL[c, k]] = (v[k] + F[c, k] - P[c, k, a] * x - P[c, k, b] * y
                            - v[a] - F[c, a] + P[c, a, b] * y)
    assert len(out) == 4 and all(out.values())
    return out


def expand(edges, pick, h, free, quota):
    """Generate the labeled supports of this class in lexicographic row order."""
    fixed = [LABEL[c, i] for edge, c in zip(edges, pick) for i in edge]
    if h is not None:
        fixed.append(LABEL[SPECIAL, h])
    masks = tuple(MASK[c] for c in free)

    def visit(k, remaining):
        if k == len(free):
            assert not any(remaining)
            yield tuple(sorted(fixed))
            return
        c = free[k]
        for i in ROWS[c]:
            if remaining[i]:
                rest = decrement(remaining, i)
                if completions(masks[k + 1:], rest):
                    fixed.append(LABEL[c, i])
                    yield from visit(k + 1, rest)
                    fixed.pop()

    yield from visit(0, quota)


def supports():
    """Lazy list of all successful supports, with no multiplicities."""
    for edges in trees():
        for pick, h, free, quota, _ in placements(edges):
            if max(gaps(edges, pick, h).values()) < 0:
                yield from expand(edges, pick, h, free, quota)


def face(A, support):
    """Independent direct test. Return probability numerators, denominator, invaders."""
    assert len(support) == len(set(support)) == 22
    b = support[-1]
    J = support[:-1]
    M = [[A[i][b] + A[b][j] - A[i][j] - A[b][b] for j in J]
         + [A[i][b] - A[b][b]] for i in J]
    m = len(J)
    prev = 1
    for k in range(m):
        pivot = M[k][k]
        assert pivot > 0
        for i in range(k + 1, m):
            f = M[i][k]
            for j in range(k + 1, m + 1):
                M[i][j], r = divmod(pivot * M[i][j] - f * M[k][j], prev)
                assert r == 0
        prev = pivot
    z = [0] * m
    for i in reversed(range(m)):
        num = prev * M[i][m] - sum(M[i][j] * z[j] for j in range(i + 1, m))
        z[i], r = divmod(num, M[i][i])
        assert r == 0
    z.append(prev - sum(z))
    assert min(z) > 0 and sum(z) == prev
    payoff = [sum(row[i] * t for i, t in zip(support, z)) for row in A]
    assert {i for i in range(N) if payoff[i] == payoff[b]} == set(support)
    return z, prev, {i for i in range(N) if payoff[i] > payoff[b]}


def main():
    bounds()
    A = matrix()
    ntrees = checks = 0
    classes, counts = Counter(), Counter()
    smallest_gap = None
    for edges in trees():
        ntrees += 1
        tested = set()
        for pick, h, free, quota, ways in placements(edges):
            g = gaps(edges, pick, h)
            above = {j for j, value in g.items() if value > 0}
            k = len(above)
            classes[k] += 1
            counts[k] += ways
            gap = min(map(abs, g.values()))
            if smallest_gap is None or gap < smallest_gap:
                smallest_gap = gap
            if k not in tested:
                I = next(expand(edges, pick, h, free, quota))
                assert face(A, I)[2] == above
                tested.add(k)
                checks += 1
        assert 0 in tested
    assert ntrees == 125 and smallest_gap == 1134562898
    assert smallest_gap * 100 < 7 * L**2
    assert (smallest_gap - 1) * S > 10 * RADIUS
    assert sum(counts.values()) == 3146862188
    assert counts == {0: 3041998489, 1: 103973190, 2: 890509}
    result = counts[0]
    assert result > 3035843831 and result**24 > 15120**N
    assert 1498352702310**N < result * 10**(12 * N) < 1498352702311**N
    print("Classes by number of positive gaps", dict(classes))
    print("Supports by number of positive gaps", dict(counts))
    print("Additional direct face checks", checks)
    print(json.dumps({"interval": [str(result), str(result)]}))


if __name__ == "__main__":
    main()

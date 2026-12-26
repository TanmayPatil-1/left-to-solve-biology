"""A sharp 10 by 16 tanglegram grid. Use python3 -I run.py."""

import json
from collections import Counter
from fractions import Fraction
from functools import cache
from math import comb, gcd


def check(value):
    if not value:
        raise ArithmeticError("certificate check failed")


def leaves(t):
    if isinstance(t, int):
        return (t,)
    return leaves(t[0]) + leaves(t[1])


def parse(word, n):
    stack = []
    for c in word:
        if c == ".":
            b, a = stack.pop(), stack.pop()
            stack.append((a, b))
        else:
            stack.append(int(c, 16))
    check(len(stack) == 1 and sorted(leaves(stack[0])) == list(range(n)))
    return stack[0]


def replace(t, images):
    if isinstance(t, int):
        return images[t]
    return (replace(t[0], images), replace(t[1], images))


def newick(t):
    if isinstance(t, int):
        return str(t)
    return "(" + newick(t[0]) + "," + newick(t[1]) + ")"


def layouts(t, fixed=False):
    # The first child varies fastest, then the second, then this node's flip.
    if isinstance(t, int):
        yield (t,)
        return
    left, right = [tuple(layouts(child)) for child in t]
    for flip in range(1 if fixed else 2):
        for b in right:
            for a in left:
                yield b + a if flip else a + b


def splits(t):
    if not isinstance(t, int):
        yield from splits(t[0])
        yield from splits(t[1])
        yield leaves(t[0]), leaves(t[1])


def reversed_pairs(rank, a, b):
    return sum(rank[x] > rank[y] for x in a for y in b)


def orient(t, rank):
    if isinstance(t, int):
        return (t,)
    a, b = (orient(child, rank) for child in t)
    return b + a if 2 * reversed_pairs(rank, a, b) > len(a) * len(b) else a + b


def inversions(a, b):
    check(len(a) == len(set(a)) == len(b) and set(a) == set(b))
    rank = {x: i for i, x in enumerate(b)}
    return sum(rank[x] > rank[y] for i, x in enumerate(a) for y in a[i + 1:])


def axis(top, grafts):
    n = len(leaves(top))
    for t in [top, *grafts]:
        check(sorted(leaves(t)) == list(range(n)))
    cuts = [cut for t in grafts for cut in splits(t)]
    best = -1
    for count, order in enumerate(layouts(top, fixed=True), 1):
        rank = {x: i for i, x in enumerate(order)}
        total = sum(abs(len(a) * len(b) - 2 * reversed_pairs(rank, a, b))
                    for a, b in cuts)
        if total > best:
            best, opt, opt_rank = total, order, rank
    check(count == 2 ** (n - 2))
    orders = [orient(t, opt_rank) for t in grafts]
    cost = sum(inversions(opt, g) for g in orders)
    check(2 * cost + best == len(grafts) * comb(n, 2))
    return best, cost, opt, orders


def grid(row_top, col_top, row_grafts, col_grafts, expected):
    p, k = len(row_grafts), len(col_grafts)
    check(len(leaves(row_top)) == p and len(leaves(col_top)) == k)
    a, same_col, rows, col_orders = axis(row_top, col_grafts)
    b, same_row, cols, row_orders = axis(col_top, row_grafts)
    rect = comb(p, 2) * comb(k, 2)
    value = rect + same_col + same_row
    check((a, b, value) == expected)
    check(2 * value + a + b == comb(p*k, 2))
    row_ids = [[i*k + j for j in range(k)] for i in range(p)]
    col_ids = list(zip(*row_ids))
    left = replace(row_top, [replace(t, v) for t, v in zip(row_grafts, row_ids)])
    right = replace(col_top, [replace(t, v) for t, v in zip(col_grafts, col_ids)])
    ids = list(range(p*k))
    check(sorted(leaves(left)) == sorted(leaves(right)) == ids)
    x = [i*k + j for i in rows for j in row_orders[i]]
    y = [i*k + j for j in cols for i in col_orders[j]]
    check(inversions(x, y) == value)
    print(json.dumps(dict(n=p*k, L=newick(left)+";", R=newick(right)+";",
                          matching=[[u, u] for u in ids], left_order=x, right_order=y,
                          rectangles=rect, same_column=same_col, same_row=same_row,
                          worst_agreements=[a, b], minimum=value)))
    return value


def trees(n, words):
    return [parse(word, n) for word in words.split()]


TOP8 = parse("01.23..45.67...", 8)


def example():
    top10 = parse("01.23..45.67.89....", 10)
    cols = trees(10, """
        952..70..81.643.... 93.740...81.5.62... 93.61.4..82.70.5... 953..60..842..71...
        90.4.63..82.5.71... 93.70.5..81.62.4... 92.741...853..60... 92.641...83.750....
        943..71..80.652.... 91.653...80.742.... 951..73..842..60... 940..62..851..73...
        950..62..83.71.4... 952..61..80.743.... 940..72..81.653.... 951..72..80.643....
    """)
    # A constant-score block of eight, twice, then four more.
    block = trees(8, """
        70.42..61.53... 71.53..60.42... 73.40..62.51... 71.52..63.40...
        72.50..63.41... 70.53..61.42... 73.41..62.50... 71.42..63.50...
    """)
    halves = block*2 + trees(8, """
        71.53..62.40... 70.42..61.53... 72.51..63.40... 70.43..62.51...
    """)
    top16 = replace(TOP8, [(2*j, 2*j+1) for j in range(8)])
    masks = [66, 7, 36, 114, 105, 117, 59, 8, 17, 94]
    roots = max(sum(abs(8 - 2*(x ^ m).bit_count()) for m in masks) for x in range(256))
    check(roots == 26 and axis(TOP8, halves)[0] == 152)
    rows = []
    for i, m in enumerate(masks):
        first = [2*j + ((m >> j) & 1) for j in range(8)]
        rows.append((replace(halves[2*i], first),
                     replace(halves[2*i+1], [x ^ 1 for x in first])))
    return grid(top10, top16, rows, cols, (174, 178, 6184))


# Uniform and conditional lower bounds. Shapes have 0 = empty, 1 = leaf.
# Each internal triple (f, l, r) remembers whether its sign is held fixed.
def join(x, y, fixed=False):
    if not x or not y:
        return x or y
    if str(x) > str(y):
        x, y = y, x
    return (fixed, x, y)


@cache
def shapes(n):
    if n == 1:
        return (1,)
    return tuple(sorted({join(x, y) for a in range(1, n//2+1)
                         for x in shapes(a) for y in shapes(n-a)}, key=str))


@cache
def parts(t):
    # Color sizes, induced shapes, free magnitudes, count of fixed units.
    if t == 1:
        return {(1, 0, 1, 0, (), 0), (0, 1, 0, 1, (), 0)}
    out = set()
    fixed, l, r = t
    for a, b, x, y, u, h in parts(l):
        for c, d, s, z, v, k in parts(r):
            e = abs(a*d-b*c)
            if fixed:
                check(l == r == 1 and e <= 1)
            coeff = tuple(sorted(u + v + ((e,) if e and not fixed else ())))
            out.add((a+c, b+d, join(x, s, fixed), join(y, z, fixed),
                     coeff, h+k+int(fixed)*e))
    return out


@cache
def field(coeff, bias=0):
    count = Counter({bias: 1})
    for c in coeff:
        nxt = Counter()
        for a, k in count.items():
            nxt[a+c] += k
            nxt[a-c] += k
        count = nxt
    return Fraction(sum(abs(a)*k for a, k in count.items()), 1 << len(coeff))


def value(record, conditional):
    a, b, x, y, coeff, h = record
    root = (field(coeff, h % 2) if conditional else
            field(tuple(sorted(coeff + (1,)*h))))
    return lower(x, conditional) + lower(y, conditional) + root


@cache
def lower(t, conditional=False):
    if t == 1:
        return 0
    return min(value(p, conditional) for p in parts(t) if p[0] and p[1])


def ten():
    means = sorted((lower(t), str(t)) for t in shapes(10))
    top = parse("01.234...56.789....", 10)

    def shape(t):
        return 1 if isinstance(t, int) else join(*map(shape, t))

    check(len(means) == 98 and means[0] == (Fraction(171, 16), str(shape(top))))
    check(means[1][0] == Fraction(87, 8))

    # Weighted bound on the exceptional top from PR 545, section 7.
    # Fix the first split in postorder. Remaining signs are bits 0..7.
    def weight(i):
        if ((i >> 2) ^ (i >> 6)) & 1:
            return 6
        return 1 if ((i >> 1) ^ (i >> 5)) & 1 else 11

    w = [weight(i) for i in range(256)]
    check(sum(w) == 1536)
    masks = [(sum(1 << i for i in x), sum(1 << i for i in y))
             for x, y in splits(top)]
    check(len(masks) == 9)

    def root_score(a, b):
        coeff = [((x & a).bit_count()*(y & b).bit_count()
                  - (x & b).bit_count()*(y & a).bit_count()) for x, y in masks]
        z = [sum(coeff)]
        for c in coeff[1:]:
            z += [s-2*c for s in z]
        return sum(t*abs(v) for t, v in zip(w, z))

    dp = [0]*1024
    for s in range(1, 1024):
        if s.bit_count() == 1:
            continue
        a = (s-1) & s
        best = 46*sum(w)
        while a > (s ^ a):
            b = s ^ a
            best = min(best, dp[a] + dp[b] + root_score(a, b))
            a = (a-1) & s
        dp[s] = best
    check(dp[-1] == 16576 and 16*dp[-1] > 172*sum(w))
    print("10-label shapes, first two means, weighted exceptional bound",
          len(means), means[0][0], means[1][0], Fraction(dp[-1], sum(w)))


def walsh(m):
    # The even nonconstant characters have nonzero coefficients.
    sums = []
    for k in range(2, m+1, 2):
        sums.append(sum((-1)**((x & ((1 << k)-1)).bit_count()) * abs(m - 2*x.bit_count())
                        for x in range(1 << m)))
    check(all(sums))
    return sums


def board(q, cap):
    # No 8 x q board at or below cap. Store minus signs in a row mask.
    full = (1 << q) - 1
    tally = [0]*9

    # W[d][t] / 2^(8-d) is the conditional mean of one column absolute sum
    # when the first d signed entries have exactly t minuses.
    W = [[sum(comb(8-d, j)*abs(8-2*(t+j)) for j in range(9-d))
          for t in range(d+1)] for d in range(9)]
    good = {a for a in range(q+1)
            if max(a*W[2][1]+(q-a)*W[2][0], a*W[2][0]+(q-a)*W[2][1])
            <= (cap << 6)}
    check(0 not in good)

    def dfs(rows, classes, patterns):
        d = len(rows)
        tally[d] += 1
        check(d < 8)
        trial = [0]
        for part in classes:
            prefixes = [0]
            rest = part
            while rest:
                rest &= rest-1
                prefixes.append(part ^ rest)
            trial = [u | v for u in trial for v in prefixes
                     if (u | v).bit_count() <= q//2]
        old = (rows[-1].bit_count(), rows[-1])
        for u in trial:
            if (u.bit_count(), u) <= old:
                continue
            if any((u ^ v).bit_count() not in good for v in rows):
                continue
            kept = []
            for v in patterns:
                for mask in (u, u ^ full):
                    z = tuple(a + ((mask >> j) & 1) for j, a in enumerate(v))
                    if sum(W[d+1][t] for t in z) > cap << (7-d):
                        break
                    kept.append(z)
                else:
                    continue
                break
            else:
                groups = [a for p in classes for a in (p & u, p & ~u) if a]
                dfs(rows + [u], groups, kept)

    dfs([0], [full], [(0,)*q])
    print("Excluded 8 by", q, "at", cap, "prefix counts", tally[1:])


def sixteen():
    def mean(n, offset=0):
        return field((1,)*n, offset)

    F = [0, 0]
    for n in range(2, 17):
        costs = [F[a] + F[n-a] + mean(n - gcd(n, a)) for a in range(1, n//2+1)]
        F.append(min(costs))
        if n in (4, 8, 16):
            check(min(costs[:-1]) >= F[n] + Fraction(1, 2))
            check(mean(n//2, 2) >= mean(n//2) + Fraction(1, 2))
    check((F[8], F[16]) == (Fraction(15, 2), Fraction(275, 16)))
    check(10*(F[16]+Fraction(1, 2)) > 176)
    t = 1
    for i in range(4):
        t = join(t, t, fixed=(i == 0))
    bad = [p for p in parts(t) if p[0] and p[1] and p[-1] != 8]
    check(min(value(p, False) for p in bad) == Fraction(305, 16))
    check(min(value(p, True) for p in bad) == 18)
    cheap = [p for p in bad if value(p, True) == 18]
    check(min(value(p, False) for p in cheap) == Fraction(77, 4))
    for p in cheap:
        if value(p, False) == Fraction(77, 4):
            check(sorted(p[:2]) == [4, 12] and p[4:] == ((2,)*4, 4))
    check(7*F[16] + 3*Fraction(305, 16) > 176)
    check(8*F[16] + 2*Fraction(77, 4) == 176)
    print("Nontransversal records, conditional minimum, cheap records",
          len(bad), 18, len(cheap))
    print("Walsh sums", walsh(4), walsh(8))
    board(9, 22)
    board(10, 24)


if __name__ == "__main__":
    answer = example()
    ten()
    sixteen()
    print(json.dumps({"interval": [str(answer), str(answer)]}))

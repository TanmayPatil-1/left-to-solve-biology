"""Hodgkin-Huxley period fold, voltage sensitivity and an extremum merger.

Python 3.12, standard library. All predicates use integers or exact rationals.
See README.md for the analytic implications of the finite inequalities.
"""

from fractions import Fraction as F
from math import factorial
from operator import mul
import json

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def analytic_margins():
    # Physical units. README gives the comparison inequalities.
    tiny = F(1, 10**92)
    G, H = 10**6, 10**4
    n = 350
    # 6000 bounds products of stored matrices. 9 bounds a partial step.
    assert 6000 / (1 - 6000 * n * 100 * tiny) < 6001
    assert 81 * 6001 < G
    assert G * n * 180 * tiny < F(1, 10**81)
    assert G * (n * 2 * tiny + 10 * H * F(1, 10**82) ** 2) < F(1, 10**82)
    for k, dk in [(18, F(5, 1000)), (48, F(1, 10**32)), (79, F(1, 10**63))]:
        r = F(1, 10**k)
        delta = 200 * r
        assert 100 * r + G * (n * 2 * tiny + 10 * H * delta**2) < delta
        factor = 20 * G * H * delta
        assert factor < 1 and 100 * factor / (1 - factor) + F(1, 10**81) < dk
    # Contraction on the three initial gates and current.
    R = F(1, 10**20)
    assert (2000 * 102 + 1) * R < F(1, 1000)
    assert F("5.2") * F(".006") + F(280, Q) < F(".04")
    assert F("5.2") * (2 * F(1, 10**82) + 2 * R) < F(".96") * F(1, 10**18)
    assert F("5.2") / F(".96") < 6
    # Phase profile on the whole real interval between the two trial periods.
    assert G * (F(3, 10**29) + 20 * 600 * F(2, 10**42) + n * 603 * tiny) < F(4, 10**23)
    for k, e in enumerate((15, 12, 10, 6)):
        assert 2 * factorial(k) * F(1, 10**21) * 10 ** (4 * k) < F(1, 10**e)


def enclosure(z, places):
    # Enclose the initial coordinate plus/minus 10^(-48), with outward rounding.
    def decimal(k):
        a, b = divmod(k, 10**places)
        return str(a) + "." + str(b).zfill(places)

    p = F(z, Q)
    pad = F(1, 10**48)
    return [decimal((p - pad) * 10**places // 1), decimal(-(-(p + pad) * 10**places // 1))]


# Fixed-point Taylor series.


# An integer k in the Taylor calculations represents k / Q.
BITS = 376
Q = 1 << BITS
N = 93
L = N + 1


def absum(a):
    return sum(map(abs, a))


def upper(a, b):
    return -(-a // b)


def coeff(a, b, i):
    return sum(map(mul, a, b[i::-1]))


def tail(a, b):
    # Absolute majorant of the omitted product starting at degree len(a).
    assert len(a) == len(b)
    s = e = 0
    for x, y in zip(a[1:], b[:0:-1]):
        s += abs(y)
        e += abs(x) * s
    return e


def exp0(x, bits):
    one = 1 << bits
    assert abs(x) <= 12 * one
    term = r = one
    for k in range(1, 180):
        term = term * x // ((32 * k) << bits)
        r += term
        if abs(term) <= 1:
            break
    for k in range(5):
        r = r * r >> bits
    return r


def trial(x, j, h):
    """Produce only a trial polynomial. All four differential equations
    are separately checked. No error estimate for this generator is used.
    Extra working bits across removable singularities."""
    v0 = x[0]
    guard = 160 if min(abs(5 * Q - 20 * v0), abs(2 * Q - 20 * v0)) < 2 * Q else 8
    bits = BITS + guard
    S = 1 << bits
    V, m, g, n = [[r << guard] for r in x]
    w = [0]
    J = j << guard
    am, an, bh, em, bm, ah, bn = [], [], [], [], [], [], []
    dm, dn, dh, sm, sg, sn = [], [], [], [], [], []
    m2, m3, n2, n4, na, ek, ena = [], [], [], [], [], [], []
    c1 = exp0(S // 2, bits)
    c2 = exp0(-3 * S // 2, bits)
    for k in range(N):
        c = 0 if k else S
        v = V[k]
        if k == 0:
            em.append(exp0(5 * c // 2 - 10 * v, bits))
            bm.append(4 * exp0(-50 * v // 9, bits))
            ah.append(7 * exp0(-5 * v, bits) // 100)
            bn.append(exp0(-5 * v // 4, bits) // 8)
        else:
            w.append(k * v)
            for E, num, den in ((em, -10, 1), (bm, -50, 9), (ah, -5, 1), (bn, -5, 4)):
                E.append(num * sum(map(mul, w[1:], reversed(E))) // ((den * k) << bits))
        dm.append(em[k] - c)
        dn.append((em[k] * c2 >> bits) - c)
        dh.append((em[k] * c1 >> bits) + c)
        for a, b, p in ((am, dm, 5 * c // 2 - 10 * v), (an, dn, c // 10 - v), (bh, dh, c)):
            a.append(((p << bits) - sum(map(mul, b[1:], reversed(a)))) // b[0])
        sm.append(am[k] + bm[k])
        sg.append(ah[k] + bh[k])
        sn.append(an[k] + bn[k])
        m2.append(coeff(m, m, k) >> bits)
        m3.append(coeff(m, m2, k) >> bits)
        n2.append(coeff(n, n, k) >> bits)
        n4.append(coeff(n2, n2, k) >> bits)
        na.append(120 * (coeff(g, m3, k) >> bits))
        ena.append(115 * c // 100 - v)
        ek.append(12 * c // 100 + v)
        f = (
            (J // 100 if k == 0 else 0)
            + (coeff(na, ena, k) >> bits)
            - 36 * (coeff(n4, ek, k) >> bits)
            + 3 * (10613 * c // 100000 - v) // 10
        )
        V.append(f * h // ((k + 1) << BITS))
        for y, a, b in ((m, am, sm), (g, ah, sg), (n, an, sn)):
            y.append((a[k] - (coeff(y, b, k) >> bits)) * h // ((k + 1) << BITS))
    return [[t >> guard for t in p] for p in (V, m, g, n)]


class Series:
    """Taylor polynomial plus an l1 error, both at scale Q."""

    __slots__ = ("a", "r", "norm")

    def __init__(self, a, r=0):
        self.a, self.r, self.norm = a, r, absum(a)

    def __neg__(self):
        return Series([-x for x in self.a], self.r)

    def __add__(self, b):
        if isinstance(b, int):
            return Series([self.a[0] + b * Q] + self.a[1:], self.r)
        return Series([x + y for x, y in zip(self.a, b.a)], self.r + b.r)

    __radd__ = __add__

    def __sub__(self, b):
        return self + (-b)

    def __rsub__(self, b):
        return -self + b

    def scale(self, u, v=1):
        return Series(
            [x * u // v for x in self.a], upper(abs(u) * self.r, v) + (L if v > 1 else 0)
        )

    def __mul__(self, b):
        if isinstance(b, int):
            return self.scale(b)
        a, c = self.a, b.a
        r = tail(a, c) + self.r * (b.norm + b.r) + self.norm * b.r
        return Series([coeff(a, c, k) >> BITS for k in range(L)], L + upper(r, Q))

    __rmul__ = __mul__

    def __truediv__(self, v):
        return self.scale(1, v)

    def ab(self):
        return self.norm + self.r

    def lower(self):
        return 2 * abs(self.a[0]) - self.ab()

    def inv(self):
        d = self.lower()
        assert d > 0
        a = self.a
        p = [Q * Q // a[0]]
        for k in range(1, L):
            p.append(-sum(map(mul, a[1 : k + 1], reversed(p))) // a[0])
        # Bound 1 - self * p, including the coefficientwise division remainders.
        e = tail(a, p) + self.r * absum(p) + L * abs(a[0])
        return Series(p, upper(e, d))

    def exp(self):
        a = self.a
        assert self.norm - abs(a[0]) <= 2 * Q and self.r < Q // 10
        p = [exp0(a[0], BITS)]
        d = [(k + 1) * t for k, t in enumerate(a[1:])]
        for k in range(1, L):
            p.append(sum(map(mul, d, reversed(p))) // (k * Q))
        # E' - a' E, degrees 0..N-1 incur <k+1 ulps. Include the entire tail.
        res = upper(tail([0] + d, p), Q) + L * L
        r = 8 * 10**12 + 64 * res
        return Series(p, r + upper(2 * self.r * (absum(p) + r), Q))


def const(x, r=0):
    return Series([x] + [0] * N, r)


def ratio(x, y):
    d = y.lower()
    assert d > 0
    a = y.a
    p = []
    for k in range(L):
        p.append(((x.a[k] << BITS) - sum(map(mul, a[1 : k + 1], reversed(p)))) // a[0])
    e = tail(a, p) + y.r * absum(p) + L * abs(a[0]) + x.r * Q
    return Series(p, upper(e, d))


def trap(z):
    """z/(exp(z)-1) and d/dz including z=0."""
    b = z.exp()
    d = b - 1
    if d.lower() > Q // 80:
        a = ratio(z, d)
        return a, ratio(1 - a * b, d)
    assert z.ab() <= 4 * Q
    # g(z)=integral exp(t*z)dt, 0<=t<=1. Horner blocks, degree 119.
    powers = [const(Q), z]
    for _ in range(2, 11):
        powers.append(powers[-1] * z)

    def poly(r):
        t = None
        for j in range(110, -1, -10):
            b = sum((powers[k] / (factorial(j + k) * (j + k + 1 + r)) for k in range(10)), 0)
            t = b if t is None else b + powers[10] * t
        t.r += upper(2 * 4**120 * Q, factorial(120))
        return t

    a = poly(0).inv()
    return a, -a * a * poly(1)


def field(y, j):
    v, m, g, n = [t if isinstance(t, Series) else Series(t) for t in y]
    am, ap = trap(const(5 * Q // 2) - 10 * v)
    an, np = trap(1 - 10 * v)
    an = an / 10
    bm = 4 * (-50 * v / 9).exp()
    ah = 7 * (-5 * v).exp() / 100
    bn = (-5 * v / 4).exp() / 8
    bh = (1 + (3 - 10 * v).exp()).inv()
    sm, sg, sn = am + bm, ah + bh, an + bn
    m2 = m * m
    m3 = m2 * m
    n2 = n * n
    n3 = n2 * n
    na = 120 * m3 * g
    pot = 36 * n2 * n2
    ena = const(115 * Q // 100, 1) - v
    ek = const(12 * Q // 100, 1) + v
    leak = 3 * (const(10613 * Q // 100000, 1) - v) / 10
    f = [const(j) / 100 + na * ena - pot * ek + leak, am - sm * m, ah - sg * g, an - sn * n]
    a = [
        [-na - pot - const(3 * Q // 10, 1), 360 * m2 * g * ena, 120 * m3 * ena, -144 * n3 * ek],
        [-10 * ap * (1 - m) + 50 * bm * m / 9, -sm, None, None],
        [-5 * ah * (1 - g) - 10 * bh * (1 - bh) * g, None, -sg, None],
        [-np * (1 - n) + 5 * bn * n / 4, None, None, -sn],
    ]
    return f, a


def derivative(p):
    return [k * a for k, a in enumerate(p) if k] + [0]


def polynomial_step(x, j, h):
    y = trial(x, j, h)
    f, a = field(y, j)
    err = max((Series(derivative(p)) - q.scale(h, Q)).ab() for p, q in zip(y, f))
    A = [[c.scale(h, Q) if c else None for c in row] for row in a]
    norm = max(sum(c.ab() for c in row if c) for row in A)
    ea = max(sum(c.r for c in row if c) for row in A)
    return y, [[c.a if c else None for c in row] for row in A], err, ea, norm


def evaluate(a):
    y = 0
    for x in reversed(a):
        y = x + 32 * y // 33
    return y


def propagate(A, h):
    # Augmented local fundamental matrix with 4 state columns and a J column.
    Y = [[[int(i == j) * Q] for j in range(5)] for i in range(4)]
    for k in range(N):
        for j in range(5):
            b, c, d, e = (r[j] for r in Y)
            t, u, v, w = b[::-1], c[::-1], d[::-1], e[::-1]
            row = A[0]
            s = (
                sum(map(mul, row[0], t))
                + sum(map(mul, row[1], u))
                + sum(map(mul, row[2], v))
                + sum(map(mul, row[3], w))
            )
            if j == 4 and k == 0:
                s += h * Q // 100
            den = (k + 1) << BITS
            b.append(s // den)
            c.append((sum(map(mul, A[1][0], t)) + sum(map(mul, A[1][1], u))) // den)
            d.append((sum(map(mul, A[2][0], t)) + sum(map(mul, A[2][2], v))) // den)
            e.append((sum(map(mul, A[3][0], t)) + sum(map(mul, A[3][3], w))) // den)
    # Residual starting at degree N, with at most k+2 ulps below.
    err = (
        max(
            sum(
                upper(tail([0] + a[:-1], Y[k][j]), Q) + upper(abs(a[-1]) * absum(Y[k][j]), Q)
                for k, a in enumerate(row)
                if a
                for j in range(5)
            )
            for row in A
        )
        + 10 * L * L
    )
    return [[evaluate(p) for p in row] for row in Y], err, Y


# Validated local fundamental matrices and shooting.


def rowsum(a):
    return max(map(absum, a))


def ident(n):
    return [[Q * int(i == j) for j in range(n)] for i in range(n)]


def mm(a, b):
    c = list(zip(*b))
    return [[sum(map(mul, x, y)) >> BITS for y in c] for x in a]


def mv(a, b):
    return [sum(map(mul, row, b)) >> BITS for row in a]


def difference(a, b):
    return [x - y for x, y in zip(a, b)]


def inverse(a):
    # Only 4x4. Exact fractions for this one elimination.
    w = [[F(t, Q) for t in row + e] for row, e in zip(a, ident(4))]
    for j in range(4):
        pivot = w[j][j]
        w[j] = [x / pivot for x in w[j]]
        for i in range(4):
            if i != j:
                w[i] = [x - w[i][j] * y for x, y in zip(w[i], w[j])]
    return [[int(t * Q) for t in r[4:]] for r in w]


def gridgain(local):
    # Every consecutive product. The factors are the actual computed
    # endpoints, evaluated to scale Q. Round each dot to 90 bits.
    K = 90
    a = 1 << K
    g = a
    diag = [[a * int(i == j) for j in range(4)] for i in range(4)]
    for k in range(len(local)):
        p = diag
        for m in local[k:]:
            col = list(zip(*p))
            p = [[sum(map(mul, r, c)) >> BITS for c in col] for r in m]
            g = max(g, rowsum(p))
    return upper(g, a - 4 * len(local))


def shooting(z, mesh):
    x = z[:4]
    j = z[4]
    steps = []
    local = []
    W = [row[1:] + [0] for row in ident(4)]
    D = W
    assert len(mesh) <= 351 and mesh[0] == 0 and mesh[-1] == z[-1]
    assert 19 * Q < z[-1] < 20 * Q and 6 * Q < z[4] < 7 * Q
    assert Q // 10 < z[0] < Q // 2
    for t, t1 in zip(mesh, mesh[1:]):
        h = (t1 - t) // 32 * 33
        assert (t1 - t) % 32 == 0 and 5 * Q <= h * 1000 <= 200 * Q
        y, A, ex, ea, norm = polynomial_step(x, j, h)
        P, ep, Y = propagate(A, h)
        assert [p[0] for p in y] == x
        assert max(ex, ea, ep) * 10**92 < Q and 10 * norm < 21 * Q
        assert max(map(absum, y)) * 100 < 99 * Q
        assert y[0][0] - absum(y[0][1:]) > -11 * Q // 100
        assert max(absum(p[1:]) for p in y) * 100 < 35 * Q // 10
        assert max(abs(Q - p[0]) + absum(p[1:]) for p in y[1:]) * 100 < 99 * Q
        R = W + [[0, 0, 0, Q]]
        c = [[absum(a) for a in row] for row in Y]
        p0 = rowsum(mm(c, [list(map(abs, row)) for row in R]))
        # mm floors each of four terms of the final row sum.
        assert rowsum(c) < 5 * Q and p0 + 4 < 90 * Q
        assert rowsum(R) < 80 * Q
        W = mm(P, R)
        local.append([row[:4] for row in P])
        steps.append((t, h, y, A, P))
        x = list(map(evaluate, y))
    assert max(map(abs, difference(x, z[:4]))) * 10**92 < Q
    B = [difference(row, d) for row, d in zip(W, D)]
    C = inverse(B)
    gain = gridgain(local)
    assert gain <= 6000 and rowsum(B) < 70 * Q and 10 * rowsum(C) < 52 * Q
    return B, C, steps, gain


# Adjoint, section dynamics and derivatives.


def adjoint(A, w):
    # Local Taylor trial for a row transported by w'=-wA.
    a = [[t] for t in w]
    cols = [[(v, a[i]) for i, v in enumerate(c) if v] for c in zip(*A)]
    for k in range(N):
        b = [-sum(sum(map(mul, v, p[k::-1])) for v, p in c) // ((k + 1) * Q) for c in cols]
        for p, t in zip(a, b):
            p.append(t)
    err = (
        sum(upper(tail([0] + v[:-1], p) + abs(v[-1]) * absum(p), Q) for c in cols for v, p in c)
        + 10 * L * L
    )
    return a, err


def normalized_jet(a, h):
    return [a[0], a[1] * Q // h, 2 * a[2] * Q * Q // (h * h), 6 * a[3] * Q**3 // (h**3)]


def section(B, C, steps, collision, sign):
    t, h, y, A, P = steps[0]
    f = [a[1] * Q // h for a in y]
    v = [-s for s in mv(C, f)]
    w, e = adjoint(A, C[3])
    jet = normalized_jet(w[0], h)
    P = [
        [B[i][j] - (f[i] * B[0][j]) // f[0] + Q * int(i - 1 == j) for j in range(3)]
        for i in range(1, 4)
    ]
    tr = sum(P[i][i] for i in range(3))
    c2 = (
        sum(P[i][i] * P[j][j] - P[i][j] * P[j][i] for i in range(3) for j in range(i + 1, 3)) // Q
    )
    det = (
        sum(
            P[0][i]
            * (P[1][(i + 1) % 3] * P[2][(i + 2) % 3] - P[1][(i + 2) % 3] * P[2][(i + 1) % 3])
            for i in range(3)
        )
        // Q**2
    )
    d = sum(a * b for a, b in zip(C[3][1:], v[:3])) // Q
    assert Q < 5 * f[0] and max(map(abs, f)) < Q
    assert e * 10**92 < Q and sum(map(absum, w)) < 600 * Q
    assert max(map(abs, v)) < Q and rowsum(P) < 100 * Q
    assert max(abs(c2), abs(det)) * 10**9 < Q
    if collision:
        assert abs(tr - number(".578529")) * 10**7 < Q
        assert number("-.036520") < v[3] < number("-.036518")
        assert 32061 * Q < sign * jet[1] * 10**55 < 32063 * Q
        assert abs(jet[2]) * 10**49 < Q
        assert -61 * Q < jet[3] < -60 * Q
    else:
        assert abs(tr - Q) * 10**9 < Q
        assert number("-.054") < d < number("-.053")
        assert 95328 * Q < sign * v[3] * 10**56 < 95329 * Q
    return jet[1] if collision else v[3]


def backward(C, steps):
    w = C[3]
    seq = []
    for t, h, y, A, P in reversed(steps):
        target = w
        w = mv(zip(*P), target)[:4]
        a, e = adjoint(A, w)
        assert sum(map(absum, a)) < 600 * Q and e * 10**92 < Q
        assert (absum(difference(list(map(evaluate, a)), target)) + 4 * L) * 10**92 < Q
        seq.append((t, h, y[0], a[0]))
    return seq[::-1]


# Whole-cycle sign and uniform approximation bounds.


def number(s):
    return int(Q * F(s))


def at(p, x):
    r = 0
    for a in reversed(p):
        r = a + (r * x >> BITS)
    return r


def cover(p, a, b, lo, hi):
    """Certify lo<p<hi at scale Q by linear interpolation with remainder."""
    curvature = absum(derivative(derivative(p)))
    todo = [(a, b, at(p, a), at(p, b))]
    while todo:
        a, b, u, v = todo.pop()
        margin = min(min(u, v) - lo, hi - max(u, v)) - L
        if margin > 0 and curvature * (b - a) ** 2 < 8 * margin * Q**2:
            continue
        assert margin > 0 and b - a > 1, "range check failed"
        m = (a + b) // 2
        r = at(p, m)
        todo.extend(((a, m, u, r), (m, b, r, v)))


def Dt(a, h, k, factor=Q):
    for _ in range(k):
        a = derivative(a)
    return [u * factor * Q**k // (Q * h**k) for u in a]


def profiles(z, seq, collision):
    T = z[-1]
    end = T
    rows = []
    w = number(".3158134851429564")
    c, s = Q, 0
    for t, h, y, p in seq:
        row = [y, Dt(y, h, 1)]
        for k in range(4):
            row.append(Dt(p, h, k, T // 100))
        if not collision:
            a, b = [c], [s]
            r = w * h >> BITS
            assert 0 < r < Q // 10 and max(abs(c), abs(s)) <= 2 * Q
            for k in range(1, L):
                a.append(-r * b[-1] // (k * Q))
                b.append(r * a[-2] // (k * Q))
            c, s = evaluate(a), evaluate(b)
            v, u = number("7.9210452542"), number("-11.2063637426")
            err = [q - ((v * l + u * m) >> BITS) for q, l, m in zip(row[2], a, b)]
            err[0] -= number("0.7346102027")
            row.append(err)
        rows.append((t, h, row))
    e = [15, 12, 15, 12, 10, 6, 10]

    def box(k, x, y, l=None, u=None):
        # time bounds at scale Q. Enlarge on conversion to slab coordinates.
        pad = upper(Q, 10 ** e[k])
        lo = -(10**8) * Q if l is None else number(l) + pad
        hi = 10**8 * Q if u is None else number(u) - pad
        assert 0 <= x <= y <= end
        for t, h, row in rows:
            if t > y or t + h * 32 // 33 < x:
                continue
            a = max(0, (x - t) * Q // h)
            b = min(upper(32 * Q, 33), upper((y - t) * Q, h))
            cover(row[k], a, b, lo, hi)

    def sign(k, x, y, d):
        box(k, x, y, *((0, None) if d > 0 else (None, 0)))

    def isolate(k, windows, x, y, d):
        for center in windows:
            a, b = number(center) - number("0.0000001"), number(center) + number("0.0000001")
            sign(k, x, a, d)
            sign(k + 1, a, b, -d)
            x = b
            d = -d
        sign(k, x, y, d)

    # One upward phase crossing, one downward return to the same level.
    edge = number(".01")
    target = F(z[0], Q)
    box(1, 0, edge, ".1")
    box(1, T - edge, T, ".1")
    a = number("1.68" if collision else "2.28")
    b = a + number(".03")
    box(0, edge, a, target)
    box(1, a, b, None, 0)
    box(0, b, T - edge, None, target)
    if collision:
        isolate(2, ["1.67178159", "11.97339707"], 0, T, 1)
        isolate(3, [".49368279", "1.23363649", "10.22205163", "13.98440877"], edge, T - edge, -1)
        for a, b in [(0, edge), (T - edge, T)]:
            box(5, a, b, -20, -6)
            box(2, a, b, ".029", ".031")
        for a, b in [(0, number(".000001")), (T - number(".000001"), T)]:
            box(5, a, b, "-11.92", "-11.90")
        # Separate the 20 mV upward crossing to give a time reference.
        a, b = T - number(".293282"), T - number(".293280")
        box(0, 0, number("1.94"), ".2")
        box(1, number("1.94"), number("2.05"), None, 0)
        box(0, number("2.05"), a, None, ".2")
        box(1, a, b, 0)
        box(0, b, T, ".2")
        return
    isolate(2, ["1.99744941", "12.28088744"], 0, T, 1)
    stationary = [
        ".23053021",
        ".34680262",
        ".79643187",
        "1.54023162",
        "10.52394405",
        "14.28981713",
    ]
    isolate(3, stationary, 0, T, -1)
    for x, l, u in zip(
        stationary,
        [".028548", ".029909", ".010997", ".020662", "-16.467375", "21.920894"],
        [".028549", ".029910", ".010998", ".020663", "-16.467374", "21.920895"],
    ):
        a = number(x)
        box(2, a - number(".0000001"), a + number(".0000001"), l, u)
    # A near-minimax affine sinusoid. Strict alternation includes the seam.
    assert abs(w * T // Q - number("6.2831853071795864769")) < Q // 10**14
    box(6, 0, T, "-12.21419", "12.21419")
    for x, d in zip(["6.39613", "10.905805", "14.013794", "18.123818"], [1, -1, 1, -1]):
        a = number(x)
        box(6, a, a, *(("12.21418", None) if d == 1 else (None, "-12.21418")))


# Resting equilibrium in the two current neighborhoods.


def equilibrium():
    zero = const(0)

    def gate(v, j):
        f, a = field([v, zero, zero, zero], j)
        gates = [ratio(f[k], -a[k][k]) for k in range(1, 4)]
        return field([v] + gates, j)

    def positive(p):
        return p.a[0] > p.r and p.norm == p.a[0]

    # Current is additive. Use inward-rounded signs at the extremal inputs.
    left = gate(const(number(".03882"), 1), number("6.260"))[0][0]
    right = gate(const(number(".03886"), 1), number("6.266") + 1)[0][0]
    assert positive(left) and positive(-right)
    _, a = gate(const(number(".03884"), number(".00002") + 2), 6 * Q)

    def product(indices):
        p = [const(Q)]
        for i in indices:
            p = [x - y * a[i][i] for x, y in zip([zero] + p, p + [zero])]
        return p

    poly = product(range(4))
    for i in range(1, 4):
        term = product(j for j in range(1, 4) if j != i)
        for k, t in enumerate(term):
            poly[k] = poly[k] - a[0][i] * a[i][0] * t
    d, c, b, a, _ = poly
    h = a * b - c
    assert all(positive(t) for t in poly + [h, c * h - a * a * d])


# Seeds are untrusted. Voltages are divided by 100, mesh times by 10^6.
MESH0 = """
38671 73564 105389 119063 132738 159479 173899 188319 212932 236394 258855 280432
301221 321304 340747 359620 378030 396019 413613 430838 447716 464268 480511 496462
512136 527548 542709 557702 572917 588424 604243 620392 636893 653770 671050 688764
706946 725634 744875 764718 784708 804189 823195 841765 859933 877730 895185 912322
929165 945734 962048 978124 993976 1009620 1025068 1040332 1055422 1070349 1085122
1099749 1114240 1128600 1142837 1156959 1170970 1184876 1198684 1212398 1226024
1239566 1253027 1266414 1279729 1292976 1306160 1319283 1332350 1345362 1358325
1371240 1384110 1396939 1409729 1422483 1435204 1447894 1460556 1473192 1485804
1498397 1510970 1523528 1536072 1548606 1561130 1573648 1586162 1598675 1611188
1623705 1636227 1648758 1661300 1673855 1686426 1699017 1711629 1724265 1736930
1749625 1762354 1775121 1787928 1800779 1813679 1826631 1839640 1852708 1865843
1879047 1892327 1905688 1919135 1932676 1946316 1960063 1973925 1987910 2002027
2016286 2030698 2045273 2060027 2074972 2090124 2105501 2121122 2137011 2153191
2169691 2184462 2201923 2211695 2221467 2239632 2258346 2277683 2297734 2318612
2340459 2363459 2387559 2411521 2435179 2451386 2474339 2489395 2504452 2527381
2550596 2574109 2597931 2622075 2646555 2671383 2696577 2722153 2748127 2774521
2801356 2829393 2859517 2892278 2910399 2928520 2949093 2969666 2993779 3017892
3043902 3069912 3097249 3124587 3153478 3182370 3213114 3243859 3276868 3309877
3345738 3381600 3420771 3459943 3502312 3544681 3591127 3637574 3689565 3741557
3801735 3861913 3936025 4010138 4093492 4176847 4260201 4343556 4426910 4510265
4593619 4676974 4843683 5010393 5177102 5343811 5510520 5677229 5843938 6010648
6177357 6344066 6510775 6677484 6844193 7010903 7177612 7344321 7511030 7677739
7844449 8011158 8177867 8344576 8511285 8677994 8844704 9011413 9178122 9344831
9511540 9678249 9844959 10011668 10178377 10345086 10511795 10678504 10845214 11011923
11178632 11345341 11512050 11678760 11845469 12012178 12178887 12345596 12512305
12679015 12845724 13012433 13179142 13345851 13512560 13679270 13845979 14012688
14179397 14346106 14512815 14679525 14846234 15012943 15179652 15346361 15513070
15679780 15846489 16013186 16177795 16338948 16496855 16651703 16803664 16952894
17099535 17243716 17385559 17525173 17662659 17798113 17864867 17931622 18093634
18222633 18271949 18321265 18447755 18509091 18570428 18681455 18782911 18876912
18964894 19047101 19121692 19190192 19253886 19313664 19370169 19423887 19475194
19524387 19571709 19617176 19659437 19698761 19735687 19770606 19803814 19835540
19865966
"""
MINUS0 = """
0.2
0.256721453158711937327004079978110152977316146542784400085401468440431865826862911693437443632099168239725188454
0.3508279613323997796436892446911505511581568424301352417366561035587534984688748398712306407295876577059531637869
0.446869639122123081335001974691302697041906864491064084883268785529984719140807810288858639507233117549156860413
6.260321274513722572174476265528493568279575958036240027635624396173595688123611525971281287857383136101674862219
19.89524071252193062544979323636102026779285289283255930218816067358899854582014120207330546064344226817013018328
"""
PLUS0 = """
0.2
0.2567214531587119373270040799781101529773161465427845675012177120700217108929201967010567882565411787036108704083
0.3508279613323997796436892446911505511581568424301347934282214971602856935269237150498279298126762086420374883553
0.4468696391221230813350019746913026970419068644910643193005019781167212687152219111788838444364206831377055065451
6.260321274513722572174476265528493568279575958036240027635624396173595688123611525971281287857383136101674862219
19.89524071252193062544979323636102026779285289283257930218816067358899854582014120207330546064344226817013018328
"""
MESH1 = """
19968 39662 58752 77341 95496 113246 130617 147632 164313 180678 196744 212528 228044
243304 258326 273425 288810 304499 320511 336865 353585 370697 388230 406216 424692
443701 463292 483279 502827 521891 540511 558723 576559 594048 611216 628085 644678
661012 677106 692974 708631 724090 739363 754461 769393 784170 798800 813291 827650
841885 856002 870008 883908 897708 911413 925028 938558 952007 965379 978679 991909
1005075 1018179 1031225 1044216 1057156 1070046 1082891 1095694 1108456 1121180
1133871 1146528 1159157 1171758 1184334 1196889 1209423 1221940 1234442 1246930
1259409 1271879 1284343 1296804 1309263 1321724 1334188 1346658 1359137 1371626
1384130 1396649 1409187 1421747 1434331 1446942 1459584 1472260 1484972 1497724
1510520 1523363 1536258 1549207 1562217 1575290 1588432 1601648 1614944 1628324
1641795 1655363 1669036 1682821 1696726 1710759 1724931 1739252 1753732 1768385
1783223 1798263 1813521 1829015 1844767 1860800 1877142 1887332 1897522 1914787
1921570 1928353 1946292 1964753 1983806 2003535 2024043 2045460 2067952 2091700
2115693 2139382 2163898 2186875 2197803 2208731 2231628 2254811 2278290 2302077
2326185 2350626 2375415 2400567 2426099 2452028 2478374 2505157 2532993 2562867
2579087 2595308 2613212 2631117 2651373 2671630 2695376 2719122 2744998 2770874
2798056 2825238 2853946 2882654 2913178 2943703 2976439 3009176 3044689 3080202
3119029 3157856 3199841 3241827 3287768 3333710 3384996 3436283 3495372 3554461
3626599 3698738 3782058 3865379 3948728 4032078 4115427 4198777 4282126 4365476
4448826 4532176 4698875 4865574 5032273 5198973 5365672 5532371 5699070 5865770
6032469 6199168 6365867 6532567 6699266 6865965 7032664 7199364 7366063 7532762
7699461 7866161 8032860 8199559 8366258 8532957 8699657 8866356 9033055 9199754
9366454 9533153 9699852 9866551 10033251 10199950 10366649 10533348 10700048 10866747
11033446 11200145 11366845 11533544 11700243 11866942 12033642 12200341 12367040
12533739 12700438 12867138 13033837 13200536 13367235 13533935 13700634 13867333
14034032 14200732 14367431 14534130 14700829 14867529 15034228 15200927 15367626
15534326 15701025 15866028 16027553 16185808 16340986 16493258 16642782 16789701
16934148 17076243 17216096 17353812 17489485 17647985 17778933 17832017 17885100
18013426 18076760 18140094 18263704 18376002 18478423 18573190 18661799 18744798
18820192 18889312 18953504 19013691 19070543 19124557 19176122 19225542 19273066
19295935 19318805 19340125 19361446 19380587 19399729 19410000 19435884 19454635
19473386 19490081 19506777 19522719 19538662 19553945
"""
MINUS1 = """
0.349736747093122629978100795005054016884201522152030619743000016024937717982410767180880355987528720252469796644
0.3824323839956008321828621924054088041022022915881410417126992890937904486567562644780767614911271907958233538457
0.3215234875126215538619429101538435852534187623116995344585089394104906504716024267935328612753650778835277359772
0.4634415649212983355937531854829833331450332309894712899838494744295678205972720193808525364580193089008177357887
6.265969356948686865288609484243695619906981383906223819112464213065352694140490087978971758042337729280224362686
19.56922878268273062090368930563605754455061027110622078375671071250885952563907196124368554584769864965049186458
"""
PLUS1 = """
0.349736747093122629978100795005054016884201522152030619743000016024937717982410767180880355987528720252469796644
0.3824323839956008321828621924054088041022022915881412465113949846981577531676855581676214948146389374389927140479
0.3215234875126215538619429101538435852534187623116991251812329793270299241627650923995317530847745405688067112676
0.4634415649212983355937531854829833331450332309894715132065521878096343830613441325155132521159701793622237512519
6.265969356948686865288609484243695619906981383906223088728951219176429959131383324852080300785650791151698891375
19.56922878268273062090368930563605754455061027110624078375671071250885952563907196124368554584769864965049186458
"""


def verify(mesh, minus, plus, collision):
    z0, z1 = ([number(t) // 32 * 32 for t in s.split()] for s in (minus, plus))
    assert len(z0) == len(z1) == 6 and z0[0] == z1[0]
    assert max(map(abs, difference(z0, z1))) * 10**48 < Q
    delta = F(z1[-1] - z0[-1], Q)
    assert F("1.999999e-50") < delta < F("2.000001e-50")
    T, J = enclosure(z0[5], 12), enclosure(z0[4], 42)
    assert F("6.260") < F(J[0]) < F(J[1]) < F("6.266")
    if collision:
        assert number(".34973674709") < z0[0] < number(".34973674710")
    else:
        assert abs(z0[0] * 5 - Q) < 200
    ends = []
    for sign, z in ((-1, z0), (1, z1)):
        nodes = [0] + [int(t) * Q // 10**6 // 32 * 32 for t in mesh.split()] + [z[-1]]
        B, C, steps, gain = shooting(z, nodes)
        ends.append(section(B, C, steps, collision, sign))
        if sign < 0:
            profiles(z, backward(C, steps), collision)
        print("period endpoint", sign, "slabs", len(steps), "transfer bound", gain, flush=True)
    slope = F(ends[1] - ends[0], Q) / delta
    R = F("1e-20")
    if collision:
        err = 2 * F("1e-55") / delta + 8 * 20000 * delta / R**2
        assert F(".3201") < slope - err < slope + err < F(".3209")
        assert F("1e-49") + F("1e-52") + 20000 * delta**2 / (F("1e-6") * R**2) < F("3e-48")
        # At the unique crest |t|<1e-45. Mixed Cauchy bound for g_T.
        assert 4 * 20000 * F("1e-45") / (R * F("1e-6")) < F(".0001")
        assert F("1.70") < F(T[0]) * F(".320") / (100 * F(".03653"))
        assert F(T[1]) * F(".321") / (100 * F(".03651")) < F("1.73")
        print("stationary pair merger", T, J)
        print("d/dJ of W_t in (-1.73, -1.70), W_ttt in (-11.92, -11.90)")
    else:
        err = 2 * F("1e-60") / delta + 8 * 12 * delta / R**2
        assert F(".09532") < slope - err < slope + err < F(".09534")
        # Scalar block of the reduced fold Krawczyk test, preconditioner 10.
        r = delta / 2
        midpoint = F(ends[0], Q)
        drift = max(abs(midpoint + r * b) for b in (F(".09532"), F(".09534"))) + F("1e-60")
        assert 10 * drift + F(".047") * r < r
        assert F(".55719") < F("12.21418") / F("21.920895")
        assert F("12.21419") / F("21.920894") < F(".55720")
        # Coefficients of the singular asymptotic phase response, by squaring.
        for low, high, maglo, maghi in [
            ("2.52", "2.53", "21.920894", "21.920895"),
            ("1.89", "1.90", "16.467374", "16.467375"),
        ]:
            assert (F(low) * F(T[1])) ** 2 * 2 * F(".09534") < F(maglo) ** 2
            assert (F(high) * F(T[0])) ** 2 * 2 * F(".09532") > F(maghi) ** 2
        print("period minimum", T, J)
        print("J'' in (0.09532, 0.09534), two zeros, six simple stationary points")
        print("relative uniform error in (0.55719, 0.55720)")
    return J


if __name__ == "__main__":
    analytic_margins()
    equilibrium()
    fold = verify(MESH0, MINUS0, PLUS0, False)
    verify(MESH1, MINUS1, PLUS1, True)
    print(json.dumps({"interval": fold}))

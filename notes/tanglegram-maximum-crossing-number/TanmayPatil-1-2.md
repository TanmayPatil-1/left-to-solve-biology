# A uniform bound on the tanglegram crossing deficit

Write $\gamma(n)$ for the largest minimum crossing count among all binary
tanglegrams with $n$ matched leaves. For each of the $\binom{n}{2}$
pairs of matches, reversing one entire tree toggles whether they cross.
Consequently the best layout has at most half the pairs crossing.
The following construction gets within a linear error of that ceiling.
For all sufficiently large integers $n$ we obtain
$$
 D(n)=\tfrac12\binom n2-\gamma(n)\le 2.007n+O(n^{7/8}\log n).
$$
This gives $\limsup_{n\to\infty}D(n)/n\le2.007$. It improves the
uniform coefficient $C+0.604235\approx2.01658$
from [woud420-14](https://github.com/woud420/left-to-solve-biology/blob/7ffc794abd7de0a1d4b7e815b69508331425dec0/evidence/tanglegram-maximum-crossing-number/woud420-14/README.md). Here $C$ is half the sum of $w(2^j)/2^j$ for $j\ge 0$, with $w$ defined below.
The argument combines the square array and digital
bundles of [#301](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/301)
and [#294](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/294),
the joint optimization of attachments and group corrections used
in woud420-14, and the cell rounding of
[#291](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/291).
We use three equal classes with two kinds of triple. At a pile split
we sometimes move up to three leaves in total, some in each direction.
This gives signed combinations of ranks as extra choices. We integrate
the resulting piecewise linear scores exactly. The accompanying
integer and rational calculation checks the numerical inequalities,
while the asymptotic argument requires mathematical review.

For fixed reference orders write $H_{uv}$ for the determinant of the
two-by-two table counting matches between children of splits $u,v$.
Each leaf pair contributes its signed comparison precisely at its two
lowest common ancestors. Thus the best agreement (noncrossings minus
crossings) is $B(H)=\max_{x,y} x^THy$ over signs at the splits. The
deficit of this tanglegram equals $B(H)/2$. We bound the score for
separate blocks and add the bounds.

## Array and trees

The same three classes of labels on each side will control both the cost of rounding the group sizes and the crossings within small triples.

Let $a$ be the largest number of the form $3\cdot2^d$ at most $n^{1/4}$.
Give each side a top tree on $a$ groups with three equal classes in
the shape $((X,Y),Z)$. Each class is a perfect tree on $a/3$ groups.
Distinguish one group A in class X.
Write $n=aT+t$ with $a\le t<2a$. Let $L$ be the least integer congruent
to $T$ modulo $a$ with $L\ge 2\sqrt{tn/a^2}$, and set $q=(T-L)/a$.
Let $r$ be the floor of the smaller root of $X(L-X)=qt$ and $s=L-r$.
For large $n$, $q\sim n/a^2$, $L^2\ge 4qt$, and
$$
 L,r,s=\Theta(\sqrt{aq}),\qquad |rs-qt|\le L.
$$
Indeed $L<2\sqrt{tn/a^2}+a$, the smaller root is at least $qt/L$,
and rounding costs at most $L$ by the derivative bound. Prescribe
$$
 N_{ij}=q+r[i=A]+s[j=A]+t[i=j=A].
$$
The total is $n$. All two-by-two minors vanish except those using
both exceptional indices, which have magnitude $|qt-rs|$. Aggregating
rows and columns into top splits adds their constituent minors, and
each minor appears at one pair of splits. This costs at most
$(a-1)^2L=O(n^{7/8})$.

In left group $i$ we need $Q=q+r[i=A]$ copies of every opposite
group label, plus $S=s+t[i=A]$ extra copies of $A$. On the right
interchange $r,s$. In each group use a balanced binary tree on $S$
piles, splitting lists by halves with rounding. Pile $l$ has one
extra $A$ leaf and
$$
 k=\lfloor lQ/S\rfloor-\lfloor (l-1)Q/S\rfloor
$$
bundles with one leaf for every label. Thus $k=\Theta(n^{1/8})$.
Each bundle has a binary bottom tree specified below, subject to a
possible deletion of up to two labels. All splits between the top and bottom trees
are called middle splits.

At a split above piles with child counts $(Q_i,S_i)$ of bundles and
extras ($i=0,1$), the sum of absolute determinants against all
opposite top splits is $(a-1)|Q_0S_1-Q_1S_0|$. Only ancestors of $A$
matter, and their other children partition the other labels. The floor
rule makes $|Q_i-S_iQ/S|\le 1$, so the charge is at most
$a(S_0+S_1)$. Summing levels and groups gives $O(n^{7/8}\log n)$
per direction.

## Moving up to three leaves in a pile

Fix an order y of the opposite top labels. For count vectors b,c
the signed comparison between them, ignoring pairs of equal labels,
is the alternating bilinear form
$$
 K(b,c)=\sum_{i\text{ before }j}(b_i c_j-b_j c_i).
$$
This is exactly the signed sum over the opposite top splits. Write
$z(b)=3K(b,\mathbf 1)/a$. On the unit vector $e_i$ this gives the
scaled rank $3(a+1-2\operatorname{position}(i))/a$, positions starting
at one. Each middle split costs at most $|K|$ of its child vectors.

Put $u=z(e_A)$. A pile of $k$ bundles has total vector
$k\mathbf 1+e_A$. For a modified pile choose a vector W and a
fraction p. Split the pile into two parts of vectors
$$
 k_1\mathbf 1+W,\qquad k_2\mathbf 1+e_A-W,\qquad
 k_1=\lfloor pk\rfloor,\quad k_2=k-k_1.
$$
Here W is a signed sum of up to three distinct unit vectors, none at A.
A positive term moves a label from the second part into the first.
A negative term moves a label the other way. Keep the extra A in the
second part. Give each part a balanced tree on its bundle positions
with one position modified. In that position delete any labels with
negative coefficients in the part's modification from the bundle.
Then attach each positive extra as a separate
singleton above that bundle, one at a time. These attachments count
as middle splits. The bottom tree left in the position contains no
label twice. Both $k_1,k_2$ tend to infinity. For an ordinary pile
just use one part with k positions and modification $e_A$.

At the pile root the cost in a modified pile is
$(ak/3)|v-pu|+O(a)$ where $v=z(W)$, by bilinearity and rounding.
Inside the first part only ancestors of the modified position and the
singleton attachments can contribute to the middle score. The sibling
subtrees at those ancestors contain $k_1-1$ full bundles in all, so
the cost is $(a/3)(k_1-1)|v|+O(a)$. The second part works the same
way. Thus the middle splits of a pile cost at most
$$
 \frac{ak}3 g_p(u,v)+O(a),\qquad
 g_p(u,v)=|v-pu|+p|v|+(1-p)|u-v|.
$$
Use $|u|$ in place of g for ordinary piles.

Inside class X let $R_i$ be the labels that first differ from A at
bit i, for $1\le i\le6$. Use the following distribution. Each signed
index $\pm i$ adds $\pm e_B$ to W for a label B sampled uniformly in
$R_i$. The samples are independent. The last column is measured in parts per thousand.

| Signed indices | $100p$ | Piles per thousand |
|---|---:|---:|
| +4 | 80 | 93 |
| +5 | 88 | 123 |
| −1,+4 | 46 | 55 |
| −1,+5 | 46 | 48 |
| −1,+6 | 47 | 49 |
| −2,+5 | 29 | 72 |
| −2,+6 | 28 | 42 |
| −3,+6 | 27 | 109 |
| +1,−2,+3 | 57 | 33 |
| +1,−2,+4 | 59 | 40 |
| +1,−2,+6 | 60 | 35 |
| +1,−3,+5 | 56 | 67 |
| +2,−3,+4 | 71 | 42 |
| +2,−3,+5 | 71 | 24 |
| +2,−4,+6 | 72 | 63 |
| +3,−4,+6 | 76 | 42 |
| +3,−5,+6 | 73 | 33 |
| +4,−5,+6 | 83 | 30 |

Apply this distribution to all $(a-1)s$ piles outside the distinguished
left group (on the right replace s by r). For these piles
$k=q/s+O(1)$. To limit the number of choices, take one representative
in each subtree at depth $\lfloor d/2\rfloor$ in class X, for
$d=\log_2(a/3)$. Replace each sampled label by its representative.
For large a this preserves the sets $R_i$ and changes any rank by
$O(a^{-1/2})$ since each subtree is contiguous. The function g is
uniformly Lipschitz in v, so the total error is $O(n/\sqrt a)$.
Round the target frequencies of the $O(a^{3/2})$ individual
type and label choices to integers within one with the prescribed
total. All g are bounded by an absolute constant. Replacing k by
$q/s$ and rounding the frequencies costs $O(a^2s+a^3q/s)=O(n^{7/8})$
in total, uniformly over y. Use ordinary piles in the distinguished
group, costing $O(aq)=O(n^{3/4})$ for their middle splits. Thus
the total pile score is at most $n\,\mathbb E g/3+O(n^{7/8})$
per direction, with expectation under the displayed distribution.

## Triples and the joint estimate

Temporarily restore all deleted labels to their original bundles,
keeping attachments outside. Each full bundle has a perfect tree on
$a/3$ positions, each position holding a triple with one label from
each of X,Y,Z. Assign 81.8 percent of the triples the shape $((X,Z),Y)$
and the rest $((Y,Z),X)$, rounding the total once. We estimate the
score of these triple interiors jointly with the piles because the
opposite top order y is the same.

By reversal assume class Z comes last. Write $s'=2$ when X is first
and $s'=0$ when X is second. Then $u\in[s'-1,s'+1]$. For $s'=2$
the first triple shape costs one in optimized signed agreement and
the second costs three, since the first shape's paired labels straddle
the remaining label. For $s'=0$ these costs swap. The mean per triple before rounding
is $b_2=1.364$ or $b_0=2.636$. There are at most $n/3$ triples.

We claim, uniformly in y,
$$
 b_{s'}+\mathbb E g\le 7267/2000.                         \tag{1}
$$
Here are details reducing the check to elementary rational arithmetic.
Divide $[s'-1,s'+1]$ into 64 equal bins, numbered $t=0,\ldots,63$.
For large a no actual u is at a bin endpoint. In bin t, the scaled
ranks for labels of $R_i$ are the midpoints of equal subdivisions
of $[l_i,l_i+h_i]$, where
$$
 h_i=2^{1-i},\quad
 l_i=s'-1+h_i\left(\left\lfloor t/2^{6-i}\right\rfloor
                       \mathbin{\mathrm{xor}}1\right).
$$
Indeed the two sibling subtrees occupy adjacent aligned intervals
in either order. Replace each sampled rank by a continuous uniform
variable on this interval. The expectation can only increase by
convexity of g in each sampled rank and the midpoint inequality.
The new expression is convex in u for each fixed bin. Both endpoints
therefore suffice.

For a word of length r at least one, the new v has the law of
$c+U_1+\cdots+U_r$ with independent uniforms $U_j$ of widths $w_j$
starting at zero. The letter $+i$ gives width $h_i$ and adds $l_i$
to c, while $-i$ gives the same width and adds $-l_i-h_i$ to c.
Start c at zero. Write $M(z)=\mathbb E|z+U_1+\cdots+U_r|$.
Using $|x|=2x_+-x$, $x_+=\max(0,x)$, repeated integration gives
$$
 M(z)=\frac{2\sum_{J\subseteq\{1,\ldots,r\}}(-1)^{r-|J|}
 (z+\sum_{j\in J}w_j)_+^{r+1}}{(r+1)!\prod_j w_j}
 -z-\tfrac12\sum_jw_j.
$$
The row contributes $M(c-pu)+pM(c)+(1-p)M(c-u)$ before weighting.
The following table reports the maximum over each group of eight
successive bins, including $b_{s'}$ and rounding upward in units
of $10^{-4}$.
$$
\begin{array}{c|rrrrrrrr}
s'\backslash\lfloor t/8\rfloor&0&1&2&3&4&5&6&7\\
0&36335&36331&36333&36335&36335&36333&36331&36335\\
2&36335&35887&36130&36040&36335&36330&36334&36333
\end{array}
$$
The exact maximum of the endpoint bounds is $116271/32000$ at $s'=2,u=1$. This proves (1)
and bounds the joint score by $(7267/6000)n+O(n^{7/8})$ per direction.

## Remaining blocks

**Above triples inside bundles.** Assign each class independently
to the $a/3$ triple positions using the prefix rule of #294. Read
its $d=\log_2(a/3)$ label bits in reverse order to form the position
word. At each step XOR the next input bit with an arbitrary table
bit indexed by the still unread label prefix, the existing position
prefix, the class and the bundle. Given j initial label bits and
$d-j$ initial position bits, reversing the steps recovers the label.
Thus boxes of total prefix length d have size one. Only depth sums
$d-1$ give nonzero determinants. At those depths each box contains
two matches in opposite corners, giving precisely the freely chosen
signs. At smaller sums the four child counts agree and at larger sums
the box has at most one match. These position splits have zero
determinants against the two splits ordering X,Y,Z, because each triple
has one of each class.

For each depth $j$ inside classes, strip out the triple interiors and consider the block of determinants against position splits of complementary depth $d-1-j$. Its sign matrix has $m=3\cdot 2^j$ rows
and b columns with $mb\le n/2$. Independent fair signs give expected
absolute column sum $w(m)$ for fixed row signs, where w is the expected
absolute sum of m fair signs. The total has upper tail at most
$\exp(-z^2/(2mb))$ above its mean by bounded differences, since
changing one entry changes it by at most two. With $z=2m\sqrt b$
the union bound over $2^m$ row signings gives a block costing at most
$bw(m)+2m\sqrt b$. Summing gives $T_3 n+O(\sqrt{an})$ per direction,
where
$$
 T_3=\tfrac12\sum_{j\ge0}\frac{w(3\cdot2^j)}{3\cdot2^j}<.79578.
$$
For the numerical bound $w(3)/3=1/2$, and at even m use
$c_m=w(m)/m=\binom m{m/2}2^{-m}$. Sum through $M=3\cdot2^{10}$
and bound the remaining tail by
$c_M(1+\sqrt2)(1+1/(2M))/2$, using $\sqrt2<1.41422$.
Indeed $\sqrt{m+1}c_m$ decreases for even m by its consecutive
ratio, and the tail is bounded by a geometric series.

Now make the prescribed deletions. For any retained signs the score
in each affected bundle changes by at most $2(a-1)$ in absolute value, since the
induced order extends to the full tree. At most two bundles per pile change, and there are $O(as)=O(n^{5/8})$ piles on either side. This costs $O(n^{7/8})$ overall. Bottom against middle or bottom vanishes since each actual
bundle has at most one leaf in any opposite group.

**Middle against middle.** In each group cell we still have a free
choice of a bijection of the tips representing that cell. In the
middle tree, each bundle or singleton gives at most one tip for any
given opposite group. At depth $d$ from the root of a group,
each node has $O(q2^{-d})$ tips for the cell. Above piles this
follows from halving $S$ and the bound $O(Q/S)$ per pile. Within a
pile there are at most a constant number of additional levels on
each path besides the balanced tree on $O(Q/S)$ positions. The
depth is at most $\log_2 q+O(1)$. Empty branches and earlier leaves
can be retained with zero or unary padding.

In a cell of size $p\ge q$, process pairs of middle nodes in increasing
sum of depths. At a pair with overlap $N$ and established child margins
$A',B'$, choose the upper left count $X$ by unbiased rounding of
$A'B'/N$ to adjacent integers, independently at each step given the
past. Set all counts zero if $N=0$. Complete the other counts from
the margins. Both rounding choices are feasible since the permitted
interval $[\max(0,A'+B'-N),\min(A',B')]$ has integer endpoints
and contains the mean. Margins at a
group root come from the prescribed tip sets. Thus the final table
specifies a bijection. The determinant $NX-A'B'$ is centered and
has range length at most $N$.

For nodes of sizes $U,V$ in this cell with overlap $N$, we have
$$
 \mathbb E(N)_2\le (U)_2(V)_2/(p)_2,\qquad (x)_2=x(x-1).
$$
Indeed the same independent uniforms can be processed a full left
depth at a time, in order of right depth within it, since only ancestor
pairs determine margins. Condition on the already fixed overlap profile
of a left node $u$ before splitting it. For a child $w$ of $u$ and a
right step $v\to v'$, further condition on $N_{wv}$. The new overlap
is adjacent rounding of $N_{wv}N_{uv'}/N_{uv}$. This minimizes the
second factorial moment at fixed mean among integer variables, by
linear interpolation of the convex sequence $(x)_2$. Comparison with
selecting $N_{wv}$ items uniformly among $N_{uv}$, of which $N_{uv'}$
are marked, bounds its conditional second factorial moment by
$(N_{wv})_2(N_{uv'})_2/(N_{uv})_2$. A vanishing denominator forces
the descendant moment to vanish. The ratio is fixed by the conditioned
profile. Iterating down the right path telescopes it, and repeating
down the left path proves the estimate.

For middle depths $d,e$ let $Z$ be the sum of $N^2$ over overlaps
at least two across all cells. The tip bound gives
$\sum(U)_2=O(q^2/2^d)$ per cell and similarly on the right.
Thus $\mathbb E Z=O(a^2 q^2 2^{-d-e})$ by $N^2\le2(N)_2$ for
$N\ge2$. Given previous depth sums, each signed score at these
depths has exponential moment at most $\exp(\lambda^2 Z/8)$ by
Hoeffding's lemma. At most $a(2^d+2^e)$ signs are involved. Bound
the exponential of the maximum by summing the exponentials and
optimize $\lambda$ to obtain conditional expected score
$O(\sqrt{a(2^d+2^e)Z})$. Taking expectation gives
$O(a^{3/2}q2^{-\min(d,e)/2})$. Summing costs
$O(n\log n/\sqrt a)$ in expectation, and some choice attains this
bound. Adding all blocks and dividing by two proves the result since $7267/6000+.79578<2.007$.


## Checking the constants

Save this block as `bounds.py` and run `python3 -I bounds.py`. It checks
the distribution, the bin endpoint bounds and the tail inequality.
All comparisons use fractions. The decimal output is for orientation.
The construction and the error estimates require mathematical review.

```python
"""Exact finite inequalities for the three-class construction."""
from fractions import Fraction as F
from math import comb, factorial, prod

# Each tuple specifies signed ring indices, percentage p, piles per thousand.
PLAN = (
    ((4,), 80, 93),
    ((5,), 88, 123),
    ((-1, 4), 46, 55),
    ((-1, 5), 46, 48),
    ((-1, 6), 47, 49),
    ((-2, 5), 29, 72),
    ((-2, 6), 28, 42),
    ((-3, 6), 27, 109),
    ((1, -2, 3), 57, 33),
    ((1, -2, 4), 59, 40),
    ((1, -2, 6), 60, 35),
    ((1, -3, 5), 56, 67),
    ((2, -3, 4), 71, 42),
    ((2, -3, 5), 71, 24),
    ((2, -4, 6), 72, 63),
    ((3, -4, 6), 76, 42),
    ((3, -5, 6), 73, 33),
    ((4, -5, 6), 83, 30),
)

def mean_abs(c, widths):
    # E |c + sum of independent uniforms on [0, width]|
    d = len(widths)
    value = F(0)
    for mask in range(1 << d):
        z = c + sum(w for j, w in enumerate(widths) if mask >> j & 1)
        value += (-1)**(d-mask.bit_count()) * max(0,z)**(d+1)
    return 2*value/(factorial(d+1)*prod(widths)) - c - sum(widths)/2

def endpoint(s, t, u):
    value = F(2636 if s == 0 else 1364, 1000)
    for word, num, parts in PLAN:
        widths = []
        c = F(0)
        for digit in word:
            i = abs(digit)
            h = F(2, 2**i)
            lower = s - 1 + ((t // (64 >> i)) ^ 1)*h
            c += lower if digit > 0 else -lower-h
            widths.append(h)
        p = F(num,100)
        value += F(parts,1000)*(mean_abs(c-p*u, widths)
                + p*mean_abs(c, widths) + (1-p)*mean_abs(c-u, widths))
    return value

def check():
    assert __debug__
    assert all(0 < num < 100 and z > 0 and len({abs(j) for j in w}) == len(w)
               and 1 <= len(w) <= 3 and all(1 <= abs(j) <= 6 for j in w)
               for w, num, z in PLAN)
    assert sum(parts for _,_,parts in PLAN) == 1000
    peak = 0
    witness = None
    for s in (0,2):
        caps = []
        for t in range(64):
            v = max(endpoint(s,t,s-1+F(j,32)) for j in [t,t+1])
            if v > peak:
                peak = v
                witness = s, t
            caps.append(-(-10000*v//1))
        print(s, [max(caps[j:j+8]) for j in range(0,64,8)])
    tail = F(1,4)
    for j in range(1,11):
        m = 3*2**j
        z = F(comb(m,m//2),2**(m+1))
        tail += z
    tail += z*F(241422,100000)*(1+F(1,2*m))
    print("Peak", witness, peak, float(peak), "tail bound", float(tail))
    print("Total", float(tail+peak/3))
    assert peak == F(116271,32000) < F(7267,2000)
    assert tail < F(79578,100000)
    assert F(79578,100000)+F(7267,6000) < F(2007,1000)

if __name__ == '__main__':
    check()

```

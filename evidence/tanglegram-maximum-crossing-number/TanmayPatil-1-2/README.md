# A 160-leaf tanglegram with minimum 6,184 and a sharp grid bound

How many crossings can two binary trees force after we choose the best
possible layout of each tree? For the
[Left to Solve problem](https://lefttosolve.com/biology/p/tanglegram-maximum-crossing-number),
the explicit pair in `example` gives **γ(160) ≥ 6,184**. The singleton
interval in `claim.json` is the minimum for this pair. This improves
[Darby Bailey’s 160-leaf example](https://github.com/darbybailey/left-to-solve-biology/blob/981f0a6d1887cacadcfc5f6b5c7aaff451beeef8/evidence/tanglegram-maximum-crossing-number/darbybailey-3/README.md)
from 6,183 to 6,184.

We also prove that **6,184 is the maximum over all complete 10 × 16
grids**. The proof allows arbitrary binary top trees, grafts and
labelings. The unrestricted maximum may be larger. The main extra
difficulty compared with the 8 × 16 and 12 × 16 cases of
[#1215](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1215)
is that a near-optimal construction could afford two exceptional
grafts. We give a conditional average bound and rule out the last
equality case using single flips and the Fourier coefficients of an
eight-sign sum.

A [separate proof for all sufficiently large leaf counts](../../../notes/tanglegram-maximum-crossing-number/TanmayPatil-1-2.md)
bounds the worst-case shortfall from half of all leaf pairs
by $2.007n+O(n^{7/8}\log n)$. That construction does not require
a complete grid and plays no role in the interval.

## 1. Checking the example

Run `python3 -I run.py` under Python 3.12. Only the standard library is
used. All counts, bounds and comparison tests are exact integers or
fractions. There is no numerical error. The first output line contains
both Newick trees, the matching, two attaining orders and their
crossing count. The final line is the interval. The proof of grid
optimality is separate from the computation of the witness minimum.

Each cell (i,j) has label 16i+j on both sides, with indices starting at
zero. The left top tree orders rows, and in each row a graft orders the
columns. On the right, interchange the roles of rows and columns. In
a postfix tree string, a hexadecimal digit pushes a leaf and a dot
joins the two latest trees. Each of the two choices of graft families
may contain repetitions.

For two rows and two columns exactly one opposite-corner pair crosses.
Within a single column, fix the row top order. A split U | V in its
graft has x pairs with the V label earlier in this order. Its best
orientation costs min(x, |U| |V| − x) crossings. All these choices are
independent since every pair belongs to just one split, its lowest
common ancestor. The same reasoning works in the rows, using a disjoint
set of choices.

Call the sum of abs(|U| |V| − 2x) over a graft's splits its score. For
a given common top and k grafts on p labels, maximize their total score
over top orders. The function `axis` checks all 2^(p−2) orientations
up to reversal, which preserves every score. It recovers optimizing
orders, and `grid` counts inversions on the two full leaf lists as a
separate attainment check.

| Source of crossings | Calculation | Minimum |
| --- | ---: | ---: |
| Opposite corners | 45 × 120 | 5,400 |
| Within columns | (16 × 45 − 174)/2 | 273 |
| Within rows | (10 × 120 − 178)/2 | 511 |
| Total | (12,720 − 174 − 178)/2 | **6,184** |

Following #1215, write B(p,k) for the **least** possible maximum
score over all choices of a p-label top and k grafts. The two axes
are independent. The rest of the proof shows B(10,16) ≥ 174 and
B(16,10) ≥ 178. The example attains both simultaneously.

## 2. The ten-label axis

Give each internal node of the top an independent uniform sign for
keeping or reversing its two children. Color the labels at a graft
split red and blue by child. If a top node has child color counts
(a,b) and (c,d), its sign has coefficient ad−bc in the imbalance of
the split. This counts the signed pairs whose lowest common ancestor
is that node. The split score is the absolute value of this signed
sum. The function `field` convolves the independent signs exactly.

For uniform signs, restricting a top tree to a subset and suppressing
unary nodes leaves independent signs at the remaining branching
vertices. Hence the minimum expected graft score on a fixed top has a
simple recurrence. Try each nonconstant root coloring, add its mean
absolute imbalance to the minima on the two induced tops, then take
the least result. A leaf costs zero. Independence of the two induced
orders is unnecessary because expectations add.

The code `shapes` generates all unordered top shapes by joining smaller
shapes. In `parts`, each coloring records both color sizes, both induced
shapes and the list of nonzero absolute coefficients. The last field
is reserved for fixed signs in Section 4. Joining records combines
the shapes of each color, suppresses empty branches and appends the
determinant magnitude when nonzero. This includes every coloring by
induction. The recurrence in `lower` therefore covers all grafts.
It is the induced-shape method of
[#1205](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1205).

Of 98 shapes, 97 have mean at least 87/8 per graft. The remaining
top `01.234...56.789....` has uniform minimum 171/16. For this top
we use the weights of **sturdy4days** in
[#545, §7](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/545).
Fix the first postorder sign by reversal, then index the remaining
signs by bits 0 through 7 in postorder. Use weight 6 if bits 2 and 6
differ. Otherwise use 11 if bits 1 and 5 agree, and 1 if they differ.
The weights sum to 1,536.

For these dependent signs `ten` works on actual subsets of labels.
For every unordered bipartition it builds the signed determinant sum
on every word and takes the weighted sum of its absolute values.
Adding the two child minima and minimizing gives a weighted minimum
of 16,576, hence mean 259/24. Thus on every top, 16 grafts have a
maximum strictly above 172. Its parity is that of 16 × 45, giving
at least 174.

## 3. A forced top and a switching bound

We recall the arguments of
[#128](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/128),
[#129](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/129),
[#130](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/130),
[#1206](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1206),
#1215 and [#1275](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1275).
Write w(s) for the mean absolute sum of s independent fair signs.

At a split of sizes a and b the absolute coefficients sum to at least
a+b−gcd(a,b). Indeed, let g₁,g₂ be the two child color-count gcds and
g the parent gcd, on the induced top. The determinant magnitude is at
least g₁+g₂−g. Parallel vectors give equality at zero. Otherwise the
magnitude is at least g₁g₂ ≥ g₁+g₂−g. Sum over the induced tree. By
convexity, replacing a coefficient of magnitude k by k independent
unit signs cannot increase the expected absolute sum. The new sum
has mean zero and lies between −k and k before addition to the other
terms. Discarding independent terms cannot increase the mean either.

Consequently a uniform lower bound for the mean score of one graft is

    F(1) = 0
    F(n) = min over a+b=n of F(a)+F(b)+w(n−gcd(a,b)).

The code verifies F(8)=15/2 and F(16)=275/16. For n=4,8,16 the
minimum is attained at an equal split s+s, and every unequal split
costs at least 1/2 more.

Call a root split transversal if the top consists of s sibling leaf
pairs (cherries), each with one leaf of each color. At an equal split
failing this condition some balanced node with counts (t,t), t≥2,
has nonparallel children. Otherwise descent from the balanced root
would give the required cherries. At that node the determinant is a
nonzero multiple of t. The gcd estimate has slack at least t−1,
since g₁g₂−g₁−g₂+t ≥ t−1. The total magnitude exceeds s and has the
parity of s², hence is at least s+2. Keep a coefficient of magnitude
two by splitting one large coefficient, split the rest into units,
and retain s units. The resulting mean of abs(2+S_s), with S_s a sum
of s signs, exceeds w(s) by at least 1/2 for s=2,4,8, as checked.

It follows recursively that mean below F(n)+1/2 forces a perfect
top at these three sizes. The root must be transversal. Its children
see the same contracted top, and each child has mean less than 1/2
above its own lower bound. At size two the top is already perfect.

Suppose for contradiction that ten grafts on 16 labels have maximum
at most **176**. This is the only cap to exclude by parity. At least
one graft has mean below F(16)+1/2, so the top is perfect.

Let x be the eight cherry signs. At each transversal root the
imbalance is a dot product with a sign vector of length eight.
The two child scores depend solely on the other top signs. Write
H(x) for the sum of absolute root imbalances of all transversal
grafts. For q such grafts the following lower bounds hold.

| q | 8 | 9 | 10 |
| --- | ---: | ---: | ---: |
| Maximum of H is at least | 20 | 24 | 26 |

For q=8 use the argument from #1215. The mean is 8w(8)=35/2.
The coefficient on a pair of coordinates in the expansion of
abs(Σ xᵢ) as a sum of sign products is 80/256=5/16. If two rows of
the 8 × 8 sign matrix have nonzero inner product, conditioning on the
better product of their two signs increases the mean by at least
2 × 5/16. The maximum is even and exceeds 18. Otherwise after column
sign changes the first row is positive and all others have four
negatives. Each switched total is divisible by four, since the
initial number of negatives is even and every row or column flip
preserves that parity. Again the maximum is at least 20.

For q=9,10 the function `board` excludes caps 22 and 24 respectively.
It extends the prefix test in #1215. Normalize the first row positive
by column flips. Negate each further row if needed to have at most
q/2 negatives. For any two rows, averaging over the other six signs
bounds their Hamming distance, by trying both relative signs. In
particular equal rows are impossible. Among the normalized boards
obtained by permutations of the remaining rows and all columns take
the lexicographically least list of (weight, negative mask) row keys.
Its keys strictly increase. Within every class of identical previous
column prefixes, the next row's negative bits occupy the least
significant available positions. Swapping two such columns would
otherwise decrease that key and preserve the previous ones.

For d fixed row signs and t signed negatives in one column, its
mean absolute sum over the remaining signs is

    Σ_j C(8−d,j) abs(8−2(t+j)) / 2^(8−d).

The code discards a prefix if this sum over columns exceeds the cap
for any choice of signs on the first d rows, up to global negation.
All remaining signs have unbiased marginals. The surviving prefix
counts in increasing depth are

    q=9    1  4  13  26   36   56  0  0
    q=10   1  4  17  75  102  173  0  0.

No board survives. The order-ten bound is attained by the masks in
`example`.

## 4. Controlling nontransversal grafts

Call every other graft exceptional, including any unequal root split.
For each exceptional root coloring we compute two bounds on its entire
score on the perfect top.

* U is the ordinary uniform lower bound from Section 2.
* V is a bound for the conditional mean **for every fixed x**, averaging
  only the signs above the cherries.

Mark the eight original cherry vertices as fixed, carrying the mark
through restrictions only if both leaves survive. A newly exposed
cherry does not acquire a mark. At any split, h nonzero fixed
coefficients contribute a shift that is a sum of h signs, since their
magnitudes are one. Its absolute value is at least h mod 2. The
remaining field is symmetric, so its expected absolute value after
adding a shift is even and convex in the shift. Use h mod 2 as a
lower bound on the absolute shift regardless of x. Minimize the
resulting child costs recursively as in Section 2. This can relax
dependencies between choices and thus remains a lower bound. For U
simply include h further independent unit coefficients.

The function `sixteen` checks all 228 distinct exceptional records
after combining equivalent records. It gives

    U ≥ 305/16,             V ≥ 18,
    V = 18   implies        U ≥ 77/4.

When V=18 and U=77/4, the root sizes are 4 and 12. The root field
uses four cherry coefficients of magnitude one and four independent
upper coefficients of magnitude two.

Three or more exceptions would make the mean at least
7 × 275/16 + 3 × 305/16 > 176. We treat the remaining cases separately.

**No exceptions.** The ten roots reach 26. Their twenty child grafts
on the contracted perfect top can be optimized independently of x.
They have maximum at least 152 by the eight-label formula of #545
or #1205. Here is a direct check. If the maximum were at most 150,
the mean bound 20 F(8)=150 would force constant total and equality in
every mean. Each child root would be transversal. Its four cherry
signs are independent of all descendant scores, so the sum of twenty
absolute dot products on four signs would be constant. This requires
the number of vectors to be a multiple of eight, as shown in Section 5.
Thus the even total reaches 152 and the full score reaches 178.

**One exception.** Choose x attaining at least 24 on the other nine
roots. The conditional mean of the full score is then at least
24 + 9 × 15 + 18 = 177, a contradiction.

**Two exceptions.** Choose x attaining at least 20 on the eight
transversal roots. The conditional mean is at least
20 + 8 × 15 + 2 × 18 = 176. Both V bounds must equal 18. The
unconditional mean is now at least 8 × 275/16 + 2 × 77/4 = 176.
Equality is necessary throughout. In particular the total score is
constant on **every** top layout and both exceptional roots have
the special fields described above.

## 5. Why the last equality case is impossible

Fix x and average over the upper signs. The transversal child
contribution is independent of x. Choose one exceptional graft
and any of the four cherry coordinates involved at its root.
Toggling this coordinate changes its conditional mean by **strictly
less than two**. Indeed the two leaves of the cherry are separated
at the root, so this sign affects no other split in that graft.
Each absolute root field changes by at most two. Giving all four
upper terms positive signs or all four negative signs produces
opposite changes of size two, since their combined magnitude eight
dominates the four cherry terms. Both events have positive probability.
In the other exceptional graft this flip changes just one split by
at most two, since the two leaves have a unique lowest common ancestor.

Thus the two exceptions' combined conditional mean changes by less
than four. But H changes by a multiple of four. Each of the eight
even dot products changes by ±2, and replacing an even number by
its absolute value preserves its residue modulo four. Since the total
was constant, H is invariant under each of the four chosen flips
for every x.

For completeness, products of distinct signs form an orthogonal
basis of functions on the sign cube. For abs(Σ xᵢ) on eight signs
the sums against a product of any 2, 4, 6 or 8 signs are respectively
80, −16, 16 and −80 before division by 256, checked by `walsh`.
On four signs the sums at degrees 2 and 4 are 8 and −8. A column c
in a dot product multiplies the coefficient on a subset by the
product of its entries on that subset.

Choose the four invariant coordinates and a fifth coordinate j.
Negate each of the eight columns if necessary to make its entry at
j positive. Every nonempty even product on the four coordinates has
sum zero across columns, by invariance and the nonzero coefficients.
For an odd product include j to get the same conclusion. Hence every
nonconstant sign product on the four coordinates has zero sum.
Expanding the indicator of any pattern as a product of four factors
(1 ± xᵢ)/2 shows each of the 16 patterns occurs equally often.
Eight columns cannot do so. This excludes two exceptions and finishes
the proof. The four-sign statement used in Section 4 follows in the
same way, fixing one coordinate and using all eight patterns on the
remaining three.

## Independent check on the printed trees

A separate calculation used only the two Newick strings and the
matching. Give each leaf pair a signed entry at the two lowest common
ancestors according to whether the printed orders agree. Summing at
each entry leaves 656 nonzero entries. The bipartite support graph
has six nontrivial components. Enumerating the signs on the smaller
side of each component and optimizing the other signs independently
gives maxima 80, 40, 32, 26, 30 and 144. These sum to 352, giving
the same minimum (12,720 − 352)/2 = 6,184.

## Credit and scope

The signed crossing formulation is from
[Czabarka, Liu and Székely](https://arxiv.org/abs/2307.04309).
See also [#390](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/390)
and [#665](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/665)
on grids. The witness replay adapts our #1275. We searched for grafts
and sign boards using C++ and checked the construction in Python.
The interval requires only the witness computation. The exclusion
of better complete grids uses the written proof as well as the
finite checks, and needs human review.

Prepared with OpenAI Codex for independent review.

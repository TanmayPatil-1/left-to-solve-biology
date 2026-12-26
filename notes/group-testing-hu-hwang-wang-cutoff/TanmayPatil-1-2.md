# The cutoff for pooled testing with a known count

**With 16 marked items, both 47 and 48 items require 46 tests in the worst case.** At 47 items an individual scan is optimal. At 48 items pooling saves one test. We determine where this change happens for every known count from 9 to 16.

Consider an unknown set of exactly $d$ marked labels among $n$. A query to any subset returns one bit saying whether it contains a mark. Queries can depend on all earlier answers. Write $M(d,n)$ for the minimum worst-case number of queries needed to recover the entire set. If $0<d<n$, testing individuals until the last label takes at most $n-1$ tests. Write $M(0,n)=M(n,n)=0$.

**Finite result.** For all 256 pairs with $1\le d\le16$ and $d<n<3d$, individual testing is optimal. At $3d$, pooling saves exactly one test for $9\le d\le18$. Thus the last size at which an individual scan is optimal is exactly $3d-1$ for every $9\le d\le16$. A counterexample strictly below $3d$ would need at least 17 marks.

In particular $M(10,31)=29$ and $M(11,32)=31$. This settles the question [Spergel left open in §5](https://github.com/cspergel/hhw-conjecture/blob/v1.4.0/paper/HHW.typ#L204). His paper and earlier submissions already give counterexamples to the original conjecture at equality.

| Population size | Marked counts | Exact worst-case tests |
|---|---|---|
| $3d-2$ | $17\le d\le19$ | $3d-3$ |
| $3d-1$ | $1\le d\le16$ | $3d-2$ |
| $3d$ | $9\le d\le18$ | $3d-2$ |
| $3d+1$ | $9\le d\le15$ | $3d-1$ |
| $3d+2$ | $9\le d\le15$ | $3d-1$ |
| $3d+4$ | $9\le d\le13$ | $3d$ |
| $33$ | $d=9$ | $28$ |

There is also a formula for entire families with a fixed number $g$ of unmarked labels,
$$
 M(d,d+g)=\min\{d+g-1,\ 2d+\lceil g/2\rceil-2\}.
$$
Each row specifies which values of $g$ and $d$ are covered. Some of these ranges overlap or follow from earlier work.

| $g$ | All $d$ starting at |
|---|---|
| 18 through 22, and 24 | 9 |
| 23 and 26 | 11 |
| 25 and 28 | 12 |
| 27 and 30 | 13 |
| 29 | 14 |
| 31 and 32 | 15 |

The finite exclusions in Sections 2–4 start from no numerical assumptions. The matching upper bounds use a published 25-test tree at $(9,27)$. We include both a proof generator and a separate checker of its transcript.

**Uniform bounds.** Sections 5–7 give an all-count result for $10n<29d$. The same conclusion holds at $10n=29d$ except possibly at $(20,58)$. For $d\ge34$ we extend this to $100n\le291d$.

**Large populations.** Section 8 independently sharpens the error term at $n=3d$ in Wu and Peng's asymptotic bound from $O(\sqrt{d\log d})$ to $O(\log d)$. For example, at $n/d\le 2.975$ our sufficient threshold drops from 140 million marks to 130,000. Section 9 raises the limiting sufficient ratio from $2.98457518928\ldots$ to $2.98457606163\ldots$ by using additional information about the distribution of untested labels. This is a small numerical gain. Its significance is that the proof uses information about the labels left after a positive test to pass a limit on previous local comparisons. The threshold we prove for $n/d\le2.984576$ is 110 billion marks.

**How to check the claims.** The two C++ programs in Section 4 generate and check the finite exclusions. Section 7 checks the arithmetic for the uniform bounds. Sections 8 and 9 each give their own mathematical arguments and rational checks. The large-population results can be read independently of the finite search.

**Scope.** This is a mathematical research note for human review. No Lean proof is claimed. The test count is a worst-case guarantee under a known exact count, perfect binary answers, arbitrary pool sizes and sequential decisions. It gives no estimate of performance with unknown prevalence, dilution, turnaround constraints or assay errors.

## 1. What changes relative to prior work

- [Hu, Hwang and Wang](https://doi.org/10.1137/0602011) studied the cutoff. [Yolanda101, §7](https://github.com/Yolanda101/minimax-group-testing/blob/0529b290dde85ed7385f4d6ac3f02b4bf45c9589/paper/entropy-bound.md#L208-L230) and earlier Left to Solve work cover smaller cases. [Wu and Peng](https://doi.org/10.5281/zenodo.25121706) obtain a stronger asymptotic ratio for sufficiently large counts. We use their work in two ways. One extends the uniform bound with no large-count hypothesis. The other improves the large-count error term. See also [PR 277](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/277) and [PR 365](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/365).
- [NickPlaysCrypto, PR 933](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/933) gave the counterexample $M(9,27)\le25$. [C. D. Spergel, v1.4.0](https://doi.org/10.5281/zenodo.25612611) independently gave a tree, proved the upper bound $M(d,3d)\le3d-2$ for every $d\ge9$, and obtained equality for $d=9,10$. We use those upper bounds and the transfers of [§5](https://github.com/cspergel/hhw-conjecture/blob/v1.4.0/paper/HHW.typ#L149-L204).
- [Darby Bailey, desk 13972](https://github.com/darbybailey/left-to-solve-biology/blob/4361cd67ae4ada98f058bfaa3c36aaba7d56e466/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-5.md) proves the private endpoint lemma and $M(10,29)=28$. [sturdy4days, desk 14953](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md) gives a finite search using a rank bound, the lower bounds at $(11,33),(12,36),(13,39)$ and an all-count result for $22n\le63d$ under stated inputs. See also [mettavector, desk 16452](https://lefttosolve.com/api/desk/board?problem=group-testing-hu-hwang-wang-cutoff&since=16451).
- The additional exclusions at $(10,31),(11,34),(12,37),(13,40),(14,43),(15,46)$ settle six successive strict cutoff cases by the pair transfer below. The boundary computation reaches $(14,42),(15,45),(16,48),(17,51),(18,54)$. The two earlier versions of this note are [desk 20938](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/28d4f56abe54da7dbc47647cddc2b7c9f9dfdc67/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) and [desk 20964](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/a30c3b6857c55d710318158b85b6012f93902536/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md). The latter reached 13 marks for the strict cutoff and 16 at equality. The current note replaces both replays.

## 2. Recurrences used by the replay

For a family of feasible inputs, write its value for the minimum possible worst-case height. Restriction never increases the value. Fixing a known negative gives $M(d,n)\ge M(d,n-1)$ and counting leaves gives $M(d,n)\ge\lceil\log_2\binom nd\rceil$.

**Private pair contraction.** Suppose a family with at least two members is described by a fixed count and positive pools. One of the pools is a pair $\{x,y\}$ with $y$ in no other pool. Remove that pool and $y$, keep $x$, and reduce the count by one. If the reduced family is nonempty with value $v$, the original value is at least $1+v$.

To see this, take an original tree of height $h$. A reduced input $E$ lifts to $E\cup\{y\}$ or to its image under swapping $x,y$. Swapping can only add a mark to other pools. Until the first test touching the pair, both lifts give identical answers. At that test choose the lift placing the added mark in the test. Supply the hit for free, keep that choice of relabeling, and simulate the rest of the tree.

If a path avoids the pair for all $h$ tests, its last test can be omitted. At its parent, every consistent reduced input contains $x$, or else it has two distinct lifts the last test cannot distinguish. If there were two such inputs, take their lifts containing both $x,y$. In the first lift replace $y$ by a label present only in the second. That label occurred in no earlier miss, and the pair is still hit. This gives a third original input at a node with only two possible leaves, a contradiction. Thus the reduced input is already determined at that parent. This proves the contraction.

In particular $M(d,n)\ge1+M(d-1,n-1)$ for $0<d<n$ by restricting to a positive pair. We also have
$$
 M(d,n)\ge M(d-1,n), \qquad M(d,n+1)\le1+M(d,n).
$$
Induct on $d$. The first claim is immediate for $d=1$. For larger $d$ apply the second claim at $(d-1,n-1)$ and then pair contraction. For the second, test a singleton and apply the first claim to the two possible subproblems. Throughout, restoration from $n$ to $n+1$ requires $n>d$.

An upper bound for $n\ge d+2$ is
$$
 M(d,n)\le\max\{1+M(d,n-2),\,2+M(d-1,n-1)\}.
$$
Test a pair. If it hits, test its first item and remove one identified mark. If the first item is negative, it can remain as a known negative slot.

**Two transfers.** If $t=M(d,n)\le n-2$, then
$$
 M(d-1,n-1)\le t-2,\qquad M(d,n+2)\le t+1 .
$$
For the first, remove forced queries and follow singleton misses until the first larger test. There must be one after $s\le n-d-2$ misses. Otherwise a single unmarked label remains among $d+1$ labels and only singleton tests can locate it, costing $d$ more in the worst case. Restrict a hit of the larger test to a positive pair inside it and contract. This gives $s+2+M(d-1,n-s-1)\le t$. Restore the $s$ labels using the previous inequality, or use $M(0,n-1)=0$ if $d=1$.

For the second transfer use induction on $d$ and the pair upper bound at $(d,n+2)$. Its miss term is $1+t$. Its hit term is 2 if $d=1$. Otherwise the first transfer permits applying the induction hypothesis at $(d-1,n-1)$ to give $M(d-1,n+1)\le t-1$.

Thus any lower-bound table $B[n][d]\le M(d,n)$ can be strengthened by
$$
 \min(n-1,2+B[n-1][d-1]),\qquad
 \min(n-1,B[n+2][d]-1)
$$
and the monotonicity, counting and restoration rules above. In particular $M(10,31)\ge29$ forces $M(11,32)\ge31$. Apply the same implication to each of the other five exclusions in Section 1. For example $M(14,43)\ge41$ forces $M(15,44)\ge43$. Restoration then covers smaller $n>d$.

**Matching upper bounds.** If $t\le n-2$, the pair upper bound at $(d+1,n+3)$ gives at most $\max(1+n,3+t)=n+1$, using the second transfer and an individual scan. Iterating from $(9,27)$ and then applying the second transfer repeatedly gives
$$
 M(d,3d+2j)\le 3d-2+j \quad(d\ge9,\ j\ge0).
$$
Odd nonnegative offsets use the next even one by monotonicity. Hence $M(d,n)\le n-2$ for every $n\ge3d$, $d\ge9$. For each fixed $g$ in the displayed formula, let $a=\lceil g/2\rceil-2$. For $d<g-1-a$, these upper bounds give $2d+a$. From $d=g-1-a$ onward an individual scan gives $d+g-1$. The finite replay checks the lower bound at the first $d$ in each row. For fixed $g$, the right side of the formula grows by two until the cap $d+g-1$ is reached, then by one. Thus the first transfer in lower-bound form propagates it for every larger $d$.

## 3. Search proof

A state has $n$ remaining labels, $d$ of them marked, and positive pools. Misses delete their labels everywhere. Supersets of a positive pool are redundant. A positive singleton is known marked, so remove its label, all pools containing it and one mark. An isolated positive pair contracts at cost one as in Section 2. Only a certified exclusion can establish a lower bound.

**Rank shortcut.** In each of $m$ positive pools of size at least two, choose two labels and join them by an edge. Require at most one unmarked label in each connected component. This restriction satisfies the original pools. Write $r$ for the sum of the component sizes minus one per component, so $r\le m$. If $r\le d<n$, the value is at least
$$
 r+M(d-r,n-r).
$$
Indeed, replace a component of size $a\ge2$ by one of size $a-1$, removing one mark and keeping the condition of at most one unmarked label. This costs at least one by the same simulation as for a pair. The added mark can be permuted to any tested position of the component. If a full path avoids the component, every remaining label of the component must be marked at the last parent, since otherwise distinct lifts agree throughout. With two reduced inputs there, moving the added mark to an outside label from the other input again gives a third completion. The disjoint component conditions are preserved. At every step with a nontrivial component there are at least two inputs, since one can choose which of its labels is unmarked and distribute the other unmarked labels among other components, including isolated vertices. This is possible because $1\le n-d\le n-r$. Contract to one label per component.

One may use $k=m$, or $k=m-1$ if the bipartite incidence graph of labels and pools contains a cycle. In the latter case choose the consecutive cycle labels as the two endpoints in each cycle pool. The resulting edge cycle, possibly a parallel pair, gives $r\le m-1$. A new pool meeting a previous connected component in two labels detects such a cycle. If $k\le d$, repeated pair contraction on the unrestricted subproblem gives
$$
 r+M(d-r,n-r)\ge k+M(d-k,n-k)\ge k+B[n-k][d-k].
$$

The checker can also fix a label in several pools as marked and delete those pools at cost zero. For a label appearing in exactly one pool it can first restrict that pool to a positive pair containing the label and use the private pair contraction at cost one. A successful lower bound on the reduced state suffices. When the reduced family has two inputs the original has two as well, by lifting.

**Transfer from a less restricted family.** List the $k$ remaining positive pools in order of nondecreasing sizes $w_1,\ldots,w_k$. Keep an $m$-element universe containing their union, fixing all other labels negative, with $m>d$. Require just the first $r$ pools, $0\le r<k$ and $r\le d$. The rank bound on this larger family is $r+B[m-r][d-r]$. If the original family can be handled in $h$ tests, first test pools $r+1,\ldots,k$ in order. After all hits run the original strategy with the known negative slots. A miss at pool $j$ leaves at most $U(m-w_j,d)$ further tests, where $U$ is any valid unrestricted upper bound. Thus a contradiction follows if
$$
 r+B[m-r][d-r]>h+k-r,\qquad
 U(m-w_j,d)\le h+k-j\quad(r<j\le k).
$$
A miss leaving fewer than $d$ labels is infeasible and may be assigned zero cost.

For clarity, the upper bounds used in this comparison are constructed as follows. Let $C(n,d,t)$ allow one known positive pool of size $t$ and let $U$ be unrestricted. Use $U(n,d)=0$ for $d=0$ or $d\ge n$. For $0<d<n$, take the minimum with the individual bound $n-1$ in each recurrence,
$$
 \begin{aligned}
 C(n,d,1)&=U(n-1,d-1),\\
 C(n,d,t)&=\min\big\{n-1,\ 1+\min_{1\le i<t}\max(C(n,d,i),C(n-i,d,t-i))\big\},\\
 U(n,d)&=\min\big\{n-1,\ 1+\min_{1\le t\le n-d}\max(C(n,d,t),U(n-t,d))\big\}.
 \end{aligned}
$$
The conditional strategy queries a subset of $i$ labels from the positive pool. A miss deletes those labels and the rest of the pool must be positive. The unrestricted strategy queries a pool of size $t$. These are constructive upper bounds. Computing them in increasing order of $n$ and then $t$ suffices.

**Exhausting tests.** A state with at least two feasible inputs can be solved by a tree with a splitting query at its root if it can be solved at all within the given height. Remove any initial queries with fixed answers. To exclude height $h$, every splitting query must have a child that cannot be solved at height $h-1$.

1. Count feasible sets by inclusion-exclusion. To count misses of a query, forbid its labels as well as the union of the pools in each inclusion-exclusion term. More than $2^{h-1}$ inputs on one side exclude that height.
2. Group labels with identical pool incidences. Any permutation within a group preserves the family. Enumerate a query by the numbers taken from each group. For isolated pools of the same size the generator also orders these numbers nonincreasingly, using the freedom to exchange the pools. The separate checker omits that reduction.
3. A hit family only grows under enlargement of a query. Hence if a hit is too hard, prune all supersets. A forced hit also stays forced. A query with no hits need not be checked, but its extensions can still split. The miss family of a size-$a$ test has at most $\binom{n-a}{d}$ inputs, giving a further limit on the sizes worth trying.
4. On a miss delete tested labels. On a hit add the query to the positive pools. A successful exclusion can be reused for an equal or smaller height. The generator records the complete incidence codes and multiplicities after relabeling, together with $n,d$ and the pool count. Equal keys therefore certify isomorphism. Different choices in ordering tied pools can only lose reuses.
5. Each job specifies the height to exclude, an initial set of disjoint positive triples, optional extra positive pools as bit masks, and search limits. A depth or effort limit can leave a job unresolved. No bound is inferred from such a failure. A pure job may be skipped when the lower table already proves it.

The lower table starts with counting and the elementary recursion
$$
 B[n][d]\ \gets\ \max\{B[n][d],B[n-1][d],1+B[n-1][d-1],1+\min(B[n-1][d],1+B[n-1][d-1])\}.
$$
The last term considers a singleton miss or a hit containing a specified positive pair. The same recursion propagates every newly proved pure exclusion. The stronger transfers of Section 2 can also be applied by hand.

### Weighted counting for disjoint triples

The last searches also use a refinement of leaf counting. In a state with several isolated positive triples, some distributions of marks among them require more leaves than the ordinary count alone reveals. The following argument is independent of the analytic assumptions in Section 5.

We build on [Darby Bailey, desk 13160, §§1–3](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L49-L243) and [mettavector, desk #16432 and #16435](https://lefttosolve.com/api/desk/board?problem=group-testing-hu-hwang-wang-cutoff&since=16431). Use one fixed $L$ among $1.05,1.06,1.07,1.08,1.09,1.10$ throughout a projection. Set
$$
 z=2/L-1,\quad G=3+3X+X^2,\quad R=2+X,\quad J=G-R+2z(1+X).
$$
Designate $t$ isolated positive triples, with excess equal to the number of marks on them minus $t$. All other active labels form the exterior. The conditions on exterior words, before fixing the total count, are upward closed. A hit adds a positive clause. After a miss delete the tested zeros, preserving upward closure on the remaining labels. These observations also apply to released triples. Put $A_0=1$, $A_1=G$. For $t\ge2$ take the coefficientwise minimum
$$
 A_t=\min\{LG A_{t-1},\ L(JA_{t-1}-z X^{2t-1}),\
 2(G^2-R^2)A_{t-2}\}
$$
and then set $A_t(2t)=1$, where $A_t(i)$ denotes coefficient $i$. Each candidate top coefficient is at least one. The replay checks positivity for every computed sequence.

For an exact-size family let $W_t$ be the sum over feasible exterior words of $A_t(i)$ at their required excess. We claim $W_t\le2^h$ for height $h$. Induct on $(t,h)$ lexicographically. Ordinary leaf counting suffices at $t=0,1$. In a singleton family every designated triple is saturated, since otherwise permuting it yields another word. Thus the singleton weight is one. At a splitting test avoiding the triples, the two children partition the sum.

If two tested labels belong to one triple, impose a hit on just those labels and move this triple into the exterior. The resulting sum comes from $(G-1)A_{t-1}$ and is at most $2^{h-1}$. Its double dominates $A_t$ since $L\le4/3$. If the test touches at least two triples, one label in each, choose just two of them, impose a hit on their tested positions and release both triples. Each tested position has miss polynomial $R$, so this gives $(G^2-R^2)A_{t-2}$. The third term of the minimum applies. Both imposed hits force the actual hit regardless of the other tested labels.

This leaves a test touching one label of one triple. Release the triple. For an exterior word hitting the test the hit contributes $GA_{t-1}$. Otherwise the hit contributes $(G-R)A_{t-1}$ and a miss leaves a positive pair. If a zero remains after the miss, the family has at least two words. One can swap the two orientations of a singly marked pair. If both endpoints are marked, move one mark to an active zero using upward closure. Thus the isolated pair can be contracted. The spare contributes $(1+X)A_{t-1}$ and the resulting height is at most $h-2$. Count the contracted weight twice, multiplied by $z$. If no zero remains after the miss, the uncontracted miss is a singleton. Give it just weight $z$. This loses $z$ only at excess $2t-1$, since the tested triple has two marks and every other designated triple is full. Its former coefficient from the miss was $2z$ by $A_{t-1}(2t-2)=1$. This proves the second term suffices even in that case. Over all exterior words the resulting sum is at most $2^{h-1}(1+z)$ by the child height bounds, including the singleton case since $h\ge1$. Multiplying by $L$ proves the claim.

**Choosing different bounds in the children.** More generally take two valid predecessor polynomials $H,M$ for $t-1$ triples and one $K$ for $t-2$. Use any $1\le L\le4/3$. The following coefficientwise minimum is valid after setting the top coefficient to one,
$$
 \min\{LGH,\ L(G-R)H+(2-L)[2(1+X)M-X^{2t-1}],\ 2(G^2-R^2)K\}.
$$
Here $H$ pays for the hit, $M$ for the contracted miss and $K$ for a test touching two triples. The singleton correction uses only the saturated coefficient of $M$. The same induction works because $L2^{h-1}+(2-L)2^{h-1}=2^h$. In particular the six fixed choices used later are special cases.

The finite replay keeps eight polynomials per $t$, indexed by $u=0,\ldots,7$. At each index it tries all ordered pairs $H,M$ from the previous list, $K$ from index $u$ two levels back and $L=j/100$ for $100\le j\le133$. Round each new coefficient down to a multiple of $1/65536$. The score used to choose a row is Horner evaluation at $u/10$ on scaled integer coefficients, rounding down at each multiplication. The score has no role in certifying the row. Every choice is a lower weight.

With $n$ labels, $d$ marks and no other pools, the weighted count is
$$
 \sum_{i=0}^{2t} A_t(i)\binom{n-3t}{d-t-i}.
$$
Out-of-range coefficients vanish. Apply inclusion-exclusion to any other pools, all in the exterior. The comparison uses scaled integers throughout. At most 15 pools enter a count in the generator. With $n\le54,d\le18$ the sum of absolute ordinary terms is bounded by $2^{15}\binom{54}{18}<2^{63}$. For the weighted comparison $A_t\le(4/3)^tG^t$ coefficientwise. Even allowing $n\le58$, $t\le16$, a scale of $2^{16}$ and $2^{15}$ terms gives a bound of $2^{16+58+15}(4/3)^{16}<2^{96}$. The short coefficient recurrences and scores also fit in signed 128-bit integers.

## 4. Replaying the finite proof

The generator works from the unrestricted lower table and a list of target states. For example, to rule out height 40 at $(14,43)$, a key family consists of five disjoint triples known to be positive. At height 35 it is still too difficult. The generator first treats some harder-to-reach histories, including a path of five triples joined by four two-label positive pools. The path gives a bound for a hit branch. Shortened triples handle a miss. The proof of the unrestricted result still checks all first queries.

Both programs below use GNU C++17. Save their contents as `lower.cpp` and `check.cpp`. The first program alone proves the finite lower bounds. To have the second program check its work, run

```sh
g++ -O3 -march=native -std=c++17 lower.cpp -o lower
g++ -O3 -march=native -std=c++17 check.cpp -o check
./lower --certificate --prune > proof.txt && ./check proof.txt
```

The optional `--prune` flag retains every unrestricted exclusion and the earlier rows used to prove them, recursively. It reduces the amount of checking without changing the format.

A row of `proof.txt` lists $h,n,d$ followed by positive pool masks in decimal. It asserts that height $h$ is impossible. Each row must follow from direct inequalities, numerical recurrences and earlier rows. The verifier rebuilds the state keys by a different procedure and visits queries by increasing cardinality. A vector of class counts needs testing only when all its immediate predecessors survived as queries whose miss was ruled out. A missing predecessor has a forced hit or a certified hard hit, inherited by every extension. Thus the checker does not need the generator's branch order, search limits or history of failures.

The complete replay produced **3,795,797 rows** and examined 232,205,512 query prefixes during generation. The checker explicitly evaluated 38,160,678 queries. Its final numeric assertions test the claimed exclusions. For comparison, the sum of the numbers of nonempty class vectors before pruning was 2,648,898,201,686. These counters describe this run. The programs require no downloads or precomputed input. Run with assertions enabled. The generated transcript was about 453 MiB, with SHA-256
`0ce6a9266d6422951897f127714eb219577d330a111bcc09d0a51c67e88df1ba`.
One local run took about 6½ CPU minutes to generate and 7 CPU minutes to check. This is a note for human review.

<details>
<summary>Finite proof generator <code>lower.cpp</code></summary>

```cpp
// Finite lower bounds for exact OR decision trees.
// g++ -O3 -std=c++17 lower.cpp -o lower
// ./lower
// ./lower --certificate > proof.txt
// ./lower --certificate --prune > shorter.txt
// Input consists only of the jobs below. No supplied numerical bounds.
#ifdef NDEBUG
#error Assertions are required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <deque>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using U = uint64_t;
using I = int64_t;
// The signed inclusion-exclusion sum is bounded by 2^(K+1) C(n,d)
// at each job root. Descendants only delete labels with their known
// statuses. The scaled weights use signed 128-bit sums.
constexpr int N = 60, P = 16;
U C[N][N];
int B[N][N], budget = 12;
U calls = 0, tests = 0, maxcalls = 0, wins = 0, captests = 0;
constexpr U bit(int x) {
    return U(1) << x;
}
int pop(U x) {
    return __builtin_popcountll(x);
}
U low(U x) {
    return x & -x;
}
int pos(U x) {
    return __builtin_ctzll(x);
}
int high(U x) {
    return 63 - __builtin_clzll(x);
}

using W = __int128_t;
constexpr int sets = 8, Tmax = 15;
W weights[sets][20][64][64];
constexpr int scale = 65536;

// At each t build eight coefficient vectors, all valid lower weights.
// The score at k/10 selects one vector. For the first term x is the
// predecessor, for the contracted miss y, and for a two-triple hit k.
void init_w() {
    W A[sets][20][48]{};
    for (int k = 0; k < sets; k++) {
        A[k][0][0] = scale;
        A[k][1][0] = A[k][1][1] = 3 * scale;
        A[k][1][2] = scale;
    }
    for (int t = 2; t <= Tmax; t++) {
        for (int k = 0; k < sets; k++) {
            W best = 0;
            for (int x = 0; x < sets; x++)
                for (int y = 0; y < sets; y++) {
                    W gc[48]{}, jc[48]{}, mc[48]{}, zc[48]{}, card[48]{};
                    auto v = [&](int a, int u, int i) -> W { return i < 0 ? 0 : A[a][u][i]; };
                    for (int i = 0; i < 2 * t; i++) {
                        W a = v(x, t - 1, i), b = v(x, t - 1, i - 1), c = v(x, t - 1, i - 2);
                        gc[i] = 3 * a + 3 * b + c;
                        jc[i] = a + 2 * b + c;
                        mc[i] = 2 * (v(y, t - 1, i) + v(y, t - 1, i - 1)) -
                                (i == 2 * t - 1 ? scale : 0);
                        zc[i] = 2 * (5 * v(k, t - 2, i) + 14 * v(k, t - 2, i - 1) +
                                     14 * v(k, t - 2, i - 2) + 6 * v(k, t - 2, i - 3) +
                                     v(k, t - 2, i - 4));
                    }
                    card[2 * t] = scale;
                    for (int L = 100; L <= 133; L++) {
                        W val = scale;
                        for (int i = 2 * t - 1; i >= 0; --i) {
                            W g = gc[i] * L, j = jc[i] * L + (200 - L) * mc[i];
                            W e = min(min(g, j) / 100, zc[i]);
                            assert(e > 0);
                            card[i] = e;
                            val = val * k / 10 + e;
                        }
                        if (val > best) {
                            best = val;
                            copy(card, card + 2 * t + 1, A[k][t]);
                        }
                    }
                }
        }
    }
    for (int k = 0; k < sets; k++)
        for (int t = 0; t <= Tmax; t++)
            for (int n = 3 * t; n <= 58; n++)
                for (int d = t; d <= n; d++) {
                    for (int i = 0; i <= min(2 * t, d - t); i++)
                        weights[k][t][n][d] += A[k][t][i] * C[n - 3 * t][d - t - i];
                }
}
// Sum valid weights over the exterior assignments by inclusion and
// exclusion. counts[j] is the signed multiplicity of unions of size j.
bool weigh(int n, int d, int h, const U *r, int k) {
    if (k < 2 || h < 1)
        return false;
    U seen = 0, cross = 0;
    for (int wi = 0; wi < k; wi++) {
        U x = r[wi];
        cross |= seen & x;
        seen |= x;
    }
    int t = 0;
    U rest[P];
    int m = 0;
    for (int wi = 0; wi < k; wi++) {
        U x = r[wi];
        if (pop(x) == 3 && !(cross & x))
            ++t;
        else
            rest[m++] = x;
    }
    if (t < 2)
        return false;

    int counts[N] = {};
    auto rec = [&](auto &&fn, int i, U ban, int sign) -> void {
        if (i == 0) {
            counts[pop(ban)] += sign;
            return;
        }
        if (!(rest[i - 1] & ~ban) || n - pop(ban) < d)
            return;
        fn(fn, i - 1, ban, sign);
        fn(fn, i - 1, ban | rest[i - 1], -sign);
    };
    rec(rec, m, 0, 1);
    W result[sets] = {};
    for (int j = 0; j <= n - d; j++)
        if (counts[j]) {
            for (int exp = 0; exp < sets; exp++)
                result[exp] += W(counts[j]) * weights[exp][t][n - j][d];
        }
    for (W w : result)
        if (w > W(scale) << h)
            return true;
    return false;
}

int UB[N][N], cond[N][N][N];
// UB[n][d] is a nested strategy. cond[n][d][t] knows a positive pool
// of width t. Testing a proper subset of width i gives the two smaller
// conditional states. The same pool can be the first test from scratch.
void makeupper() {
    for (int n = 1; n < N; n++)
        for (int d = 1; d < n; d++) {
            int u = n - 1;

            for (int t = 1; t <= n - d; t++) {
                int c = t == 1 ? UB[n - 1][d - 1] : n - 1;
                for (int i = 1; i < t; i++)
                    c = min(c, 1 + max(cond[n - i][d][t - i], cond[n][d][i]));
                cond[n][d][t] = c;
                u = min(u, 1 + max(UB[n - t][d], c));
            }
            UB[n][d] = u;
        }
}
// Close the already proved pure bounds using a singleton miss or
// a hit on a pair. The remaining lower bound is ordinary leaf counting.
void update() {
    for (int n = 0; n < N; n++) {
        C[n][0] = 1;
        for (int d = 1; d <= n; d++)
            C[n][d] = C[n - 1][d] + C[n - 1][d - 1];
        for (int d = 1; d < n; d++) {
            int a = B[n - 1][d], b = B[n - 1][d - 1];
            B[n][d] = max({a, b + 1, 1 + min(a, 1 + b), B[n][d], high(C[n][d] - 1) + 1});
            assert(B[n][d] < n);
        }
    }
}
struct State {
    int n, d, h, k;
    U r[P]{};
    State(int n, int d, int h) : n(n), d(d), h(h), k(0) {}
    void add(U x) {
        assert(k < P);
        r[k++] = x;
    }
    void dump(ostream &out) const {
        out << h << " " << n << " " << d;
        for (int i = 0; i < k; i++)
            out << " " << r[i];
    }
    // A cycle in the pool-label incidence graph saves one rank.
    bool rank() const {
        if (!k)
            return B[n][d] > h;
        if (k > d + 1)
            return false;
        if (k <= d && B[n - k][d - k] + k > h)
            return true;
        if (B[n - k + 1][d - k + 1] + k - 1 <= h)
            return false;
        U comp[P];
        int z = 0;
        for (int i = 0; i < k; i++) {
            U e = r[i];
            for (int j = 0; j < z; j++)
                if (e & comp[j]) {
                    if (pop(e & comp[j]) > 1)
                        return true;
                    e |= comp[j];
                    comp[j--] = comp[--z];
                }
            comp[z++] = e;
        }
        return false;
    }
    // A subset precedes all its proper supersets in numeric mask order.
    // Fixed marks preserve the count of feasible words. Contracting an
    // isolated pair changes that count, so request a fresh count.
    bool normalize(U &vol) {
        if (h >= n - 1 || d < 1 || n <= d)
            return false;
        if (!k)
            return true;
        sort(r, r + k);
        U fixed = 0, touched = 0, shared = 0;
        int l = 0;
        for (int i = 0; i < k; i++) {
            U x = r[i];
            if (!x)
                return false;
            if (fixed & x)
                continue;
            if (!(x & (x - 1))) {
                fixed |= x;
                continue;
            }
            bool redundant = false;
            for (int j = 0; j < l; j++)
                if ((x & r[j]) == r[j]) {
                    redundant = true;
                    break;
                }
            if (redundant)
                continue;
            shared |= x & touched;
            touched |= x;
            r[l++] = x;
        }
        n -= pop(fixed);
        d -= pop(fixed);
        if (d <= 0 || h >= n - 1)
            return false;
        k = 0;
        for (int i = 0; i < l; i++) {
            U x = r[i];
            if (!(x & shared) && pop(x) == 2) {
                --n;
                --d;
                --h;
                vol = 0;
            } else
                r[k++] = x;
        }
        return d > 0 && n > d && h < n - 1;
    }

    // Retain a short prefix of requirements on m labels. A miss
    // at any subsequent tested pool must fit the indicated pure budget.
    bool prefix_bound() const {
        if (k < 1 || k > 10)
            return false;
        int widths[P];
        U sup = 0;
        for (int i = 0; i < k; i++) {
            widths[i] = pop(r[i]);
            sup |= r[i];
        }
        sort(widths, widths + k);
        int m = n, least = max(d + 1, pop(sup));
        for (int a = k - 1; a >= 0; a--) {
            if (h + k - a >= m - 1)
                break;
            while (m >= least && UB[m - widths[a]][d] > h + k - a - 1)
                m--;
            if (m < least)
                break;
            if (a <= d && a + B[m - a][d - a] > h + k - a) {
                bool valid = true;
                for (int j = a; j < k; j++)
                    if (UB[m - widths[j]][d] > h + k - j - 1)
                        valid = false;
                if (valid)
                    return true;
            }
        }
        return false;
    }
    // A shared label may be required marked at no charge.
    bool shared_mark() const {
        if (k == 0 || d < 2)
            return false;
        U touched = 0, shared = 0;
        for (int i = 0; i < k; i++) {
            shared |= touched & r[i];
            touched |= r[i];
        }
        if (k < 2)
            return false;
        for (U pool = shared; pool; pool -= low(pool)) {
            U x = low(pool);
            State t(n - 1, d - 1, h);
            for (int i = 0; i < k; i++)
                if (!(x & r[i]))
                    t.add(r[i]);
            if (t.rank())
                return true;
        }
        return false;
    }
};
struct Label {
    int incidence;
    int count;
    U mask;
};
// Relabel by incidence. Every key keeps the complete incidence codes
// and multiplicities, so a key match supplies a relabeling. The heuristic
// pool ordering can miss a match without inventing one.
struct Plan {
    Label groups[N];
    int count = 0, wt[P] = {};

    string key;
    U prev[N] = {};
    Plan(State &s) {
        U touched = 0;
        for (int i = 0; i < s.k; i++) {
            U x = s.r[i];
            touched |= x;
            wt[i] = pop(x);
        }

        array<pair<U, U>, P + 4> js;
        for (int i = 0; i < s.k; i++) {
            U sig = 0;
            for (int j = 0; j < s.k; j++)
                if (i != j && s.r[i] & s.r[j])
                    sig += bit(4 * min(13, wt[j] + pop(s.r[i] & s.r[j]) - 1));
            js[i] = {sig + (U(wt[i]) << 56), s.r[i]};
        }
        sort(js.begin(), js.begin() + s.k);
        int codes[N] = {}, t = 0;
        for (int i = 0; i < s.k; i++)
            for (U m = js[i].second; m; m -= low(m))
                codes[pos(m)] |= 1 << i;
        for (U m = touched; m; m -= low(m))
            codes[t++] = codes[pos(m)];
        assert(t <= s.n);
        fill(codes + t, codes + s.n, 0);
        sort(codes, codes + s.n);
        fill(s.r, s.r + s.k, 0);
        int a = 0;
        for (int j = 0; j < s.n; j++) {
            if (codes[j] != codes[a]) {
                groups[count++] = {codes[a], j - a, bit(j) - bit(a)};
                a = j;
            }
            for (int c = codes[j]; c; c &= c - 1)
                s.r[pos(c)] |= bit(j);
        }
        groups[count++] = {codes[a], s.n - a, bit(s.n) - bit(a)};
        key.reserve(4 + 4 * count);
        key.push_back(s.n);
        key.push_back(s.d);
        key.push_back(s.k);
        for (int j = 0; j < count; j++) {
            int c = groups[j].incidence;
            key.push_back(c & 127);
            key.push_back((c >> 7) & 127);
            key.push_back(c >> 14);
            key.push_back(groups[j].count);
        }
        {
            U last[N] = {};
            for (int j = 0; j < count; j++) {
                auto [c, w, r] = groups[j];
                if (c && !(c & (c - 1)) && r == s.r[pos(c)]) {
                    prev[j] = last[w];
                    last[w] = r;
                }
            }
        }
    }
};
// Only deny can certify an exclusion. The other fields can merely
// stop repeated unsuccessful searches in the current job.
int generation = 0;
struct Info {
    size_t row = 0;
    int deny = -1, seen = 0, at = 0, generation = 0;
};
unordered_map<string, Info> memo;
bool saving = false;
// Optional transcript compression. A successful call either uses a direct
// inequality or returns a row number. Retain a call's successful children
// when recording its row. A failed call leaves no dependencies in its parent.
// All pure rows are roots, since their numerical consequences may be used
// anywhere later. The independent checker reads the same line format.
bool pruning = false;
struct Record {
    size_t data, edge;
    bool keep;
};
deque<Record> history;
deque<U> fields;
deque<size_t> dependencies;
vector<size_t> references;
struct Frame {
    size_t start = references.size(), row = 0;
    void record(const State &s) {
        history.push_back({fields.size(), dependencies.size(), s.k == 0});
        row = history.size();
        fields.push_back(s.h);
        fields.push_back(s.n);
        fields.push_back(s.d);
        for (int j = 0; j < s.k; j++)
            fields.push_back(s.r[j]);
        for (size_t j = start; j < references.size(); j++) {
            assert(references[j] > 0 && references[j] < row);
            dependencies.push_back(references[j]);
        }
    }
    ~Frame() {
        if (pruning) {
            references.resize(start);
            if (row)
                references.push_back(row);
        }
    }
};
size_t print_pruned() {
    const size_t count = history.size();
    history.push_back({fields.size(), dependencies.size(), false});
    for (size_t i = count; i > 0; i--)
        if (history[i - 1].keep)
            for (size_t j = history[i - 1].edge; j < history[i].edge; j++)
                history[dependencies[j] - 1].keep = true;
    size_t kept = 0;
    for (size_t i = 0; i < count; i++)
        if (history[i].keep) {
            for (size_t j = history[i].data; j < history[i + 1].data; j++)
                cout << fields[j] << (j + 1 == history[i + 1].data ? '\n' : ' ');
            kept++;
        }
    return kept;
}

bool prove(State s, int left, U volume = 0);
struct Query {
    State &s;
    Plan &p;
    U lim, total, cap;
    int left;
    vector<U> unions;
    Query(State &s, Plan &p, int left, U volume) : s(s), p(p), left(left) {
        lim = s.h > 0 ? bit(s.h - 1) : 0;
        total = volume ? volume : amount(0);
        // Any larger query has at most C(n-|q|,d) misses, hence too
        // many hits. If it exceeds n-d it cannot miss at all.
        cap = s.n - s.d;
        while (cap && C[s.n - cap][s.d] + lim < total)
            --cap;
    }
    // Count inputs omitting q. Selecting a subset of the positive
    // requirements to fail excludes its union as well.
    U amount(U q) {
        if (unions.empty()) {
            unions.resize(1 << s.k);
            for (int i = 0; i < s.k; i++)
                for (int j = 0; j < (1 << i); j++)
                    unions[(1 << i) + j] = unions[j] | s.r[i];
        }
        I x = 0;
        for (int j = 0; j < (1 << s.k); j++) {
            I value = C[s.n - pop(unions[j] | q)][s.d];
            x += __builtin_parity(j) ? -value : value;
        }
        assert(x >= 0);
        return x;
    }
    enum Result { hit_denied, miss_denied, unresolved };
    Result test(U q) {
        if (++tests > captests)
            throw 1;
        for (int i = 0; i < s.k; i++)
            if ((q & s.r[i]) == s.r[i])
                return hit_denied;
        U miss = amount(q);
        assert(miss <= total);
        U hit = total - miss;
        if (!miss || hit > lim)
            return hit_denied;
        if (miss > lim) {
            if (pop(q) > 1) {
                State t = s;
                --t.h;
                t.add(q);
                if (t.rank() || t.shared_mark())
                    return hit_denied;
            }
            return miss_denied;
        }
        if (!hit)
            return miss_denied;
        auto yes = [&](int f) {
            State t = s;
            --t.h;
            t.add(q);
            return prove(t, f, hit);
        };
        auto no = [&](int f) {
            State t = s;
            --t.h;
            t.n -= pop(q);
            for (int i = 0; i < t.k; i++)
                t.r[i] &= ~q;
            return prove(t, f, miss);
        };
        if (yes(0))
            return hit_denied;
        if (no(0))
            return miss_denied;
        if (left > 1) {
            if (hit >= miss) {
                if (yes(left - 1))
                    return hit_denied;
                if (no(left - 1))
                    return miss_denied;
            } else {
                if (no(left - 1))
                    return miss_denied;
                if (yes(left - 1))
                    return hit_denied;
            }
        }
        return unresolved;
    }
    // A query is represented by its counts in the incidence classes.
    // Equal isolated pools permit nonincreasing counts. The hit family
    // only grows on taking a superset, so a denied hit prunes all of them.
    bool check(U q, int index) {
        if (q) {
            Result r = test(q);
            if (r == hit_denied)
                return true;
            if (r == unresolved)
                return false;
            if (pop(q) >= int(cap))
                return true;
        }
        for (int i = index; i < p.count; i++) {
            U remaining = p.groups[i].mask & ~q;
            if (p.prev[i] && pop(q & p.prev[i]) <= pop(q & p.groups[i].mask))
                continue;
            if (remaining && !check(q | low(remaining), i))
                return false;
        }
        return true;
    }
};
// Success means that no tree of height s.h can solve this state.
// A failed attempt establishes nothing. Every logged row depends
// only on direct inequalities and earlier proved rows.
bool prove(State s, int left, U vol) {
    if (++calls > maxcalls)
        throw 1;
    if (!s.normalize(vol))
        return false;
    if (s.rank())
        return true;
    if (s.h < 0)
        return false;
    if (UB[s.n][s.d] <= s.h)
        return false;
    for (int i = 0; i < s.k; i++)
        if (pop(s.r[i]) <= s.n - s.d && cond[s.n][s.d][pop(s.r[i])] <= s.h)
            return false;
    if (vol > bit(s.h))
        return true;
    if (vol == 1)
        return false;
    Frame frame;
    Plan p(s);
    auto it = memo.find(p.key);
    if (it != memo.end()) {
        Info info = it->second;
        if (info.deny >= s.h) {
            frame.row = info.row;
            return true;
        }
        if (info.generation == generation && info.at > 0 && info.seen <= s.h && info.at >= left)
            return false;
    }
    auto certify = [&]() {
        Info &info = memo[p.key];
        info.deny = s.h;
        wins++;
        if (!s.k) {
            B[s.n][s.d] = s.h + 1;
            update();
        }
        if (pruning) {
            frame.record(s);
            info.row = frame.row;
        } else if (saving) {
            s.dump(cout);
            cout << "\n";
        }
        return true;
    };
    if (weigh(s.n, s.d, s.h, s.r, s.k))
        return certify();
    if (s.k > budget)
        return false;
    if (s.prefix_bound())
        return certify();
    if (left <= 0) {
        if (!vol) {
            Query q(s, p, left, 0);
            if (q.total > bit(s.h))
                return true;
            else if (q.total <= 1)
                return false;
        }
        if (s.shared_mark())
            return certify();
        return false;
    }
    if (s.shared_mark())
        return certify();
    for (int i = 0; i < p.count; i++) {
        auto [id, m, mask] = p.groups[i];
        if (!id || id & (id - 1) || pop(s.r[pos(id)]) != 2)
            continue;
        State t(s.n - 1, s.d - 1, s.h - 1);
        for (int j = 0; j < s.k; j++)
            if (j != pos(id))
                t.add(s.r[j]);
        if (prove(t, left, 0))
            return certify();
    }
    Query q(s, p, left, vol);
    if (q.total > bit(s.h))
        return true;
    if (q.total <= 1)
        return false;
    if (q.check(0, 0))
        return certify();
    Info &info = memo[p.key];
    info.seen = s.h;
    info.at = left;
    info.generation = generation;

    return false;
}
// Jobs fix the search order. k initial pools are disjoint triples.
// Additional masks use zero-based binary positions. The bounds first and last are
// the first and last search depths, limit caps active pools, and effort
// caps recursive calls. Every job must be proved or the program fails.
struct Job {
    int d, n, h, k, first, last, limit, effort;
    vector<U> extra = {};
};
const Job initial[] = {
    {2, 8, 5, 0, 1, 3, 10, 2400000},     {2, 11, 6, 0, 1, 3, 10, 2400000},
    {3, 11, 8, 0, 1, 5, 10, 2400000},    {3, 15, 9, 0, 1, 3, 10, 2400000},
    {3, 19, 10, 0, 1, 3, 10, 2400000},   {4, 15, 11, 0, 1, 3, 10, 2400000},
    {4, 18, 12, 0, 1, 3, 10, 2400000},   {5, 18, 14, 0, 1, 7, 10, 2400000},
    {5, 22, 15, 0, 1, 3, 10, 2400000},   {6, 21, 17, 0, 1, 9, 10, 2400000},
    {7, 24, 20, 0, 1, 11, 10, 2400000},  {8, 27, 23, 0, 1, 14, 10, 2400000},
    {6, 26, 18, 0, 1, 3, 10, 2400000},   {7, 29, 21, 0, 1, 3, 10, 2400000},
    {9, 31, 26, 0, 1, 8, 10, 2400000},   {6, 25, 18, 0, 1, 3, 10, 2400000},
    {7, 28, 21, 0, 1, 4, 10, 2400000},   {4, 14, 11, 0, 1, 8, 10, 2400000},
    {4, 17, 12, 0, 1, 7, 10, 2400000},   {5, 21, 15, 0, 1, 3, 10, 2400000},
    {4, 21, 13, 0, 1, 3, 10, 2400000},   {3, 14, 9, 0, 1, 3, 10, 2400000},
    {3, 18, 10, 0, 1, 3, 10, 2400000},   {6, 24, 18, 0, 1, 3, 10, 2400000},
    {10, 31, 28, 0, 1, 13, 10, 2400000}, {6, 28, 19, 0, 1, 3, 10, 2400000},
    {8, 31, 24, 0, 1, 6, 10, 2400000},   {5, 17, 14, 0, 1, 10, 10, 2400000},
    {5, 24, 16, 0, 1, 3, 10, 2400000},   {7, 27, 21, 0, 1, 7, 10, 2400000},
    {11, 34, 31, 0, 1, 15, 10, 2400000}, {7, 32, 22, 0, 1, 3, 10, 2400000},
    {10, 36, 29, 0, 1, 4, 10, 2400000},  {9, 35, 27, 0, 1, 4, 10, 2400000},
    {10, 35, 29, 0, 1, 5, 10, 2400000},  {8, 35, 25, 0, 1, 3, 10, 2400000},
    {6, 32, 20, 0, 1, 3, 10, 2400000},   {9, 34, 27, 0, 1, 8, 10, 2400000},
    {12, 39, 34, 0, 1, 6, 10, 2400000},  {7, 31, 22, 0, 1, 4, 10, 2400000},
    {5, 29, 17, 0, 1, 3, 10, 2400000},   {8, 34, 25, 0, 1, 6, 10, 2400000},
    {13, 39, 36, 0, 1, 11, 10, 2400000}, {11, 39, 32, 0, 1, 4, 10, 2400000},
    {10, 38, 30, 0, 1, 5, 10, 2400000},  {9, 37, 28, 0, 1, 8, 10, 2400000},
    {12, 38, 34, 0, 1, 11, 10, 2400000}, {14, 42, 39, 0, 1, 15, 10, 2400000},
    {4, 26, 14, 0, 1, 3, 10, 2400000},   {4, 25, 14, 0, 1, 3, 10, 2400000},
    {6, 27, 19, 0, 1, 6, 10, 2400000},   {5, 28, 17, 0, 1, 3, 10, 2400000},
    {6, 31, 20, 0, 1, 4, 10, 2400000},   {7, 30, 22, 0, 1, 7, 10, 2400000},
    {8, 30, 24, 0, 1, 10, 10, 2400000},  {12, 37, 34, 0, 1, 18, 10, 2400000},
    {8, 38, 26, 0, 1, 3, 10, 2400000},   {13, 43, 37, 0, 1, 5, 10, 2400000},
    {11, 38, 32, 0, 1, 7, 10, 2400000},  {7, 36, 23, 0, 1, 3, 10, 2400000},
    {7, 35, 23, 0, 1, 3, 10, 2400000},   {7, 34, 23, 0, 1, 5, 10, 2400000},
    {11, 41, 33, 0, 1, 7, 10, 2400000},  {8, 37, 26, 0, 1, 6, 10, 2400000},
    {13, 42, 37, 0, 1, 8, 10, 2400000},  {15, 45, 42, 0, 1, 17, 10, 2400000},
    {10, 37, 30, 0, 1, 12, 10, 2400000}, {8, 33, 25, 0, 1, 15, 10, 2400000},
    {9, 33, 27, 0, 1, 17, 10, 2400000},  {11, 37, 32, 0, 1, 16, 10, 2400000},
    {13, 41, 37, 0, 1, 16, 10, 2400000}, {12, 40, 35, 0, 1, 14, 10, 2400000},
    {14, 45, 40, 0, 1, 15, 10, 2400000},
};
const Job small[] = {
    {5, 20, 15, 0, 1, 14, 9, 1200000}, {2, 23, 8, 0, 1, 5, 9, 1200000},
    {3, 23, 11, 0, 1, 9, 9, 1200000},  {5, 23, 16, 0, 1, 14, 9, 1200000},
    {5, 27, 17, 0, 1, 14, 9, 1200000}, {3, 29, 12, 0, 1, 9, 9, 1200000},
    {4, 30, 15, 0, 1, 11, 9, 1200000}, {6, 30, 20, 0, 1, 14, 9, 1200000},
    {5, 31, 18, 0, 1, 14, 9, 1200000}, {7, 33, 23, 0, 1, 14, 9, 1200000},
    {9, 30, 26, 0, 5, 16, 9, 6000000},
};
const Job disjoint[] = {
    {13, 37, 26, 10, 5, 8, 13, 6000000},         {13, 37, 27, 9, 5, 6, 13, 6000000},
    {13, 34, 26, 9, 5, 5, 13, 6000000},          {13, 34, 27, 8, 5, 9, 13, 6000000},
    {13, 37, 28, 8, 5, 8, 13, 6000000},          {13, 40, 29, 8, 5, 9, 13, 6000000},
    {13, 37, 29, 7, 5, 10, 13, 6000000},         {13, 40, 30, 7, 5, 10, 13, 6000000},
    {13, 40, 31, 6, 5, 11, 13, 6000000},         {13, 39, 31, 5, 5, 6, 12, 6000000},
    {12, 38, 30, 4, 5, 7, 12, 6000000},          {12, 39, 30, 4, 5, 6, 12, 6000000},
    {13, 38, 31, 5, 5, 9, 12, 6000000},          {12, 37, 30, 4, 5, 10, 12, 6000000},
    {13, 38, 32, 4, 5, 10, 12, 6000000},         {13, 40, 31, 5, 5, 11, 9, 6000000, {98305}},
    {13, 40, 31, 5, 5, 10, 9, 6000000, {9}},     {13, 40, 32, 5, 5, 10, 9, 6000000},
    {13, 40, 32, 4, 5, 10, 9, 6000000, {24577}}, {13, 40, 32, 4, 5, 11, 9, 6000000, {9}},
    {13, 40, 32, 4, 5, 10, 9, 6000000, {4105}},  {13, 40, 33, 4, 5, 12, 9, 6000000},
    {13, 40, 33, 3, 5, 11, 9, 6000000, {1537}},  {13, 40, 33, 3, 5, 12, 9, 6000000, {9}},
    {13, 40, 34, 3, 5, 13, 9, 6000000},          {13, 40, 37, 0, 5, 14, 9, 6000000},
};
const Job sixteen[] = {
    {16, 48, 37, 8, 5, 9, 9, 6000000},           {16, 48, 38, 7, 5, 10, 9, 6000000},
    {16, 48, 39, 6, 5, 12, 9, 6000000},          {16, 48, 40, 5, 5, 13, 9, 6000000},
    {16, 48, 40, 4, 5, 13, 9, 6000000, {24577}}, {16, 48, 40, 4, 5, 13, 9, 6000000, {9}},
    {16, 48, 41, 4, 5, 14, 9, 6000000},          {16, 48, 41, 3, 5, 14, 9, 6000000, {1537}},
    {16, 48, 41, 3, 5, 14, 9, 6000000, {9}},     {16, 48, 42, 3, 5, 15, 9, 6000000},
    {16, 48, 45, 0, 5, 18, 9, 6000000},
};
const Job auxiliaries[] = {
    {2, 32, 9, 0, 2, 14, 9, 750000},   {3, 23, 11, 0, 2, 14, 9, 750000},
    {3, 29, 12, 0, 2, 14, 9, 750000},  {3, 37, 13, 0, 2, 14, 9, 750000},
    {5, 20, 15, 0, 2, 14, 9, 750000},  {4, 30, 15, 0, 2, 14, 9, 750000},
    {5, 23, 16, 0, 2, 14, 9, 750000},  {4, 36, 16, 0, 2, 14, 9, 750000},
    {5, 27, 17, 0, 2, 14, 9, 750000},  {5, 31, 18, 0, 2, 14, 9, 750000},
    {5, 36, 19, 0, 2, 14, 9, 750000},  {6, 30, 20, 0, 2, 14, 9, 750000},
    {5, 42, 20, 0, 2, 14, 9, 750000},  {6, 34, 21, 0, 2, 14, 9, 750000},
    {6, 38, 22, 0, 2, 14, 9, 750000},  {7, 33, 23, 0, 2, 14, 9, 750000},
    {6, 43, 23, 0, 2, 14, 9, 750000},  {7, 37, 24, 0, 2, 14, 9, 750000},
    {7, 41, 25, 0, 2, 14, 9, 750000},  {8, 36, 26, 0, 2, 14, 9, 750000},
    {7, 45, 26, 0, 2, 14, 9, 750000},  {8, 40, 27, 0, 2, 14, 9, 750000},
    {8, 44, 28, 0, 2, 14, 9, 750000},  {9, 39, 29, 0, 2, 14, 9, 750000},
    {8, 48, 29, 0, 2, 14, 9, 750000},  {9, 43, 30, 0, 2, 14, 9, 750000},
    {9, 47, 31, 0, 2, 14, 9, 750000},  {10, 43, 32, 0, 2, 14, 9, 750000},
    {9, 51, 32, 0, 2, 14, 9, 750000},  {11, 40, 33, 0, 2, 14, 9, 750000},
    {10, 46, 33, 0, 2, 14, 9, 750000}, {11, 43, 34, 0, 2, 14, 9, 750000},
    {10, 50, 34, 0, 2, 14, 9, 750000}, {11, 46, 35, 0, 2, 14, 9, 750000},
    {12, 43, 36, 0, 2, 14, 9, 750000}, {11, 50, 36, 0, 2, 14, 9, 750000},
    {12, 46, 37, 0, 2, 14, 9, 750000}, {12, 50, 38, 0, 2, 14, 9, 750000},
    {14, 44, 40, 0, 2, 14, 9, 750000}, {13, 50, 40, 0, 2, 14, 9, 750000},
    {14, 47, 41, 0, 2, 14, 9, 750000}, {15, 51, 44, 0, 2, 14, 9, 750000},
};
const Job seventeen[] = {
    {17, 51, 37, 11, 3, 14, 13, 6500000},
    {17, 51, 38, 10, 3, 14, 13, 6500000},
    {17, 51, 39, 9, 3, 14, 12, 6500000},
    {16, 47, 37, 8, 3, 14, 11, 1600000},
    {17, 48, 39, 8, 3, 14, 11, 1600000},
    {17, 49, 39, 8, 3, 14, 11, 1600000},
    {17, 51, 39, 8, 3, 14, 12, 1600000, {9}},
    {17, 51, 39, 8, 3, 14, 12, 1600000, {50331649}},
    {17, 51, 40, 8, 3, 14, 11, 6500000},
    {17, 49, 40, 7, 3, 14, 10, 1600000},
    {17, 51, 40, 7, 3, 14, 11, 1600000, {9}},
    {17, 51, 40, 7, 3, 14, 11, 1600000, {6291457}},
    {17, 51, 41, 7, 3, 14, 10, 6500000},
    {17, 49, 41, 6, 3, 14, 9, 1600000},
    {17, 51, 41, 6, 3, 14, 10, 1600000, {786433}},
    {17, 51, 42, 6, 3, 14, 9, 6500000},
    {17, 49, 42, 5, 5, 14, 9, 1600000},
    {17, 51, 42, 5, 5, 14, 9, 1600000, {98305}},
    {17, 51, 43, 5, 5, 14, 9, 6500000},
    {17, 49, 43, 4, 5, 14, 9, 1600000},
    {17, 51, 43, 4, 5, 14, 9, 1600000, {12289}},
    {17, 51, 44, 4, 5, 14, 9, 6500000},
    {17, 49, 44, 3, 5, 17, 9, 1600000},
    {17, 51, 44, 3, 5, 17, 9, 1600000, {1537}},
    {17, 51, 45, 3, 5, 17, 9, 6500000},
    {17, 49, 45, 2, 5, 17, 9, 1600000},
    {17, 51, 45, 2, 5, 17, 9, 1600000, {193}},
    {17, 51, 46, 2, 5, 17, 9, 6500000},
    {17, 49, 46, 1, 5, 17, 9, 1600000},
    {17, 51, 46, 1, 5, 17, 9, 1600000, {25}},
    {17, 51, 47, 1, 5, 17, 9, 6500000},
    {17, 49, 47, 0, 7, 17, 9, 1600000},
    {17, 51, 48, 0, 7, 17, 9, 6500000},
};
U totalWins = 0, totalTests = 0, totalCalls = 0;
bool attempt(const Job &a) {

    const auto &[d, n, h, t, first, last, K, effort, extra] = a;
    State s(n, d, h);
    assert(n > 1 && n <= 58 && d > 0 && d < n && h > 0 && h < n - 1 && t >= 0 && 3 * t <= n);
    assert(t + int(extra.size()) <= K && K <= 14);
    assert(first >= 1 && first <= last && effort > 0);
    assert((W(1) << (K + 1)) * C[n][d] < (W(1) << 63));
    if (t == 0 && extra.empty() && B[n][d] > h)
        return true;
    for (int j = 0; j < t; j++)
        s.add(U(7) << (3 * j));
    for (U u : extra) {
        assert(u && u < bit(n));
        s.add(u);
    }
    budget = K;
    maxcalls = effort;
    captests = U(effort) * 7;
    calls = tests = wins = 0;
    generation++;
    references.clear();
    bool ok = false;
    try {
        for (int f = first; f <= last; f++) {

            if (prove(s, f)) {
                ok = true;
                break;
            }
        }
    } catch (int) {
        ok = false;
    }
    totalWins += wins;
    totalTests += tests;
    totalCalls += calls;
#ifdef TRACE_JOBS
    cerr << "job " << generation << " d=" << d << " n=" << n << " h=" << h << " t=" << t << " " << ok << " " << calls << " " << tests << " " << wins << " " << memo.size() << endl;
#endif
    if (!ok)
        cerr << "Unproved job for d=" << d << ", n=" << n << ", h=" << h << ", k=" << t << "\n";
    return ok;
}
const Job fourteen[] = {
    {2, 16, 7, 0, 1, 3, 9, 4000000},
    {14, 43, 31, 8, 3, 11, 11, 650000, {9}},
    {14, 43, 31, 8, 3, 11, 11, 650000, {50331649}},
    {14, 43, 32, 8, 3, 14, 11, 1550000},
    {14, 43, 32, 7, 3, 12, 11, 750000, {9}},
    {14, 43, 32, 7, 3, 12, 11, 750000, {6291457}},
    {14, 43, 33, 7, 3, 13, 10, 1300000},
    {14, 41, 33, 6, 3, 12, 10, 600000},
    {14, 43, 33, 6, 3, 13, 10, 1300000, {9}},
    {14, 43, 33, 6, 3, 13, 10, 1300000, {786433}},
    {14, 43, 34, 6, 3, 14, 9, 1800000},
    {14, 41, 34, 5, 3, 13, 9, 1300000},
    {14, 43, 32, 5, 3, 14, 11, 4000000, {98305, 72, 528}},
    {14, 43, 32, 5, 3, 14, 11, 4000000, {98305, 72, 4608}},
    {14, 43, 33, 5, 3, 15, 11, 4000000, {98305, 72}},
    {14, 43, 33, 5, 3, 15, 10, 4000000, {9, 576}},
    {14, 43, 34, 5, 3, 15, 10, 4000000, {98305}},
    {14, 43, 31, 5, 3, 15, 12, 4000000, {132, 1280, 8224, 18432}},
    {14, 41, 31, 3, 3, 15, 12, 4000000, {2560, 5120, 2052, 4224, 288}},
    {14, 43, 32, 5, 3, 15, 12, 4000000, {36, 8448, 18432}},
    {14, 43, 33, 5, 3, 15, 11, 4000000, {8448, 18432}},
    {14, 43, 34, 5, 3, 15, 11, 4000000, {18432}},
    {14, 43, 35, 5, 4, 16, 10, 4500000},
    {14, 43, 33, 4, 3, 9, 11, 4000000, {12289, 72, 528}},
    {14, 43, 34, 4, 3, 10, 11, 4000000, {12289, 72}},
    {14, 43, 34, 4, 3, 11, 10, 4000000, {9, 576}},
    {14, 43, 34, 4, 3, 11, 10, 4000000, {9, 66}},
    {14, 43, 35, 4, 3, 11, 10, 4000000, {9}},
    {14, 43, 35, 4, 3, 12, 10, 4000000, {12289}},
    {14, 43, 36, 4, 5, 13, 9, 4000000},
    {14, 43, 35, 3, 3, 12, 10, 4000000, {9, 66}},
    {14, 43, 36, 3, 3, 13, 10, 4000000, {9}},
    {14, 43, 36, 3, 3, 13, 10, 4000000, {1537}},
    {14, 43, 37, 3, 4, 15, 9, 4000000},
    {14, 43, 40, 0, 6, 17, 9, 4000000},
};
const Job fifteen[] = {
    {15, 46, 33, 9, 3, 13, 12, 1700000, {9}},
    {15, 46, 33, 9, 3, 13, 12, 1700000, {402653185}},
    {15, 46, 34, 9, 3, 14, 12, 1700000},
    {15, 46, 34, 8, 3, 13, 12, 1700000, {9}},
    {15, 46, 34, 8, 3, 13, 12, 1700000, {50331649}},
    {15, 46, 35, 8, 3, 13, 11, 1700000},
    {15, 44, 35, 7, 3, 13, 11, 1700000},
    {15, 46, 35, 7, 3, 13, 11, 1700000, {9}},
    {15, 46, 35, 7, 3, 13, 11, 1700000, {6291457}},
    {15, 46, 36, 7, 3, 14, 10, 1800000},
    {15, 44, 36, 6, 3, 13, 10, 1700000},
    {15, 46, 34, 6, 3, 14, 12, 4000000, {786433, 72, 528}},
    {15, 46, 34, 6, 3, 14, 12, 4000000, {786433, 72, 4608}},
    {15, 46, 35, 6, 3, 15, 12, 4000000, {786433, 72}},
    {15, 46, 35, 6, 3, 15, 11, 4000000, {9, 576}},
    {15, 46, 36, 6, 3, 15, 11, 4000000, {786433}},
    {15, 46, 33, 6, 3, 15, 13, 4000000, {132, 1280, 8224, 18432}},
    {15, 46, 34, 6, 3, 15, 13, 4000000, {36, 8448, 18432}},
    {15, 46, 35, 6, 3, 15, 12, 4000000, {8448, 18432}},
    {15, 46, 36, 6, 3, 15, 12, 4000000, {18432}},
    {15, 46, 37, 6, 4, 16, 11, 4500000},
    {15, 46, 35, 5, 3, 13, 12, 4000000, {98305, 72, 528}},
    {15, 46, 36, 5, 3, 13, 12, 4000000, {98305, 72}},
    {15, 46, 36, 5, 3, 13, 11, 4000000, {9, 576}},
    {15, 46, 36, 5, 3, 13, 11, 4000000, {9, 66}},
    {15, 46, 37, 5, 3, 13, 11, 4000000, {9}},
    {15, 46, 37, 5, 3, 13, 11, 4000000, {98305}},
    {15, 46, 38, 5, 5, 13, 10, 4000000},
    {15, 46, 36, 4, 3, 13, 11, 4000000, {12289, 72, 528}},
    {15, 46, 32, 4, 3, 14, 14, 2600000, {66, 132, 1040, 4352, 8224, 18432, 14336}},
    {15, 46, 33, 4, 3, 14, 13, 2600000, {20, 1152, 4128, 8448, 18432, 14336}},
    {15, 46, 34, 4, 3, 14, 12, 2600000, {20, 4128, 8320, 1280, 14336}},
    {15, 46, 35, 4, 3, 14, 11, 2600000, {36, 1152, 4352, 14336}},
    {15, 46, 32, 4, 3, 14, 14, 1800000, {66, 20, 1152, 4352, 8224, 18432, 14336}},
    {15, 46, 33, 4, 3, 14, 13, 1800000, {132, 1040, 4128, 8448, 18432, 14336}},
    {15, 46, 34, 4, 3, 14, 12, 1800000, {132, 4112, 8448, 1056, 14336}},
    {15, 46, 35, 4, 3, 14, 11, 1800000, {160, 1280, 4100, 14336}},
    {15, 46, 36, 4, 3, 15, 11, 3500000, {4100, 288, 14336}},
    {15, 46, 37, 4, 3, 14, 11, 5500000, {9, 576}},
    {15, 46, 37, 4, 3, 14, 11, 5500000, {9, 66}},
    {15, 46, 33, 4, 3, 14, 13, 3000000, {4100, 8320, 17408, 32800, 73984, 51200}},
    {15, 46, 34, 4, 3, 14, 12, 3000000, {4224, 9216, 16416, 37120, 26624}},
    {15, 46, 35, 4, 3, 14, 11, 3000000, {5120, 8224, 49408, 14336}},
    {15, 46, 36, 4, 3, 14, 11, 4900000, {4128, 24832, 38912}},
    {15, 46, 37, 4, 3, 14, 11, 4900000, {288, 14336}},
    {15, 46, 33, 4, 3, 14, 13, 3000000, {12288, 16896, 1280, 34816, 8224, 26624}},
    {15, 46, 34, 4, 3, 14, 12, 3000000, {544, 5120, 8448, 18432, 14336}},
    {15, 46, 35, 4, 3, 14, 11, 4900000, {544, 5120, 8448, 14336}},
    {15, 46, 36, 4, 3, 14, 11, 4900000, {1056, 4352, 14336}},
    {15, 46, 37, 4, 3, 14, 11, 4900000, {4352, 14336}},
    {15, 46, 38, 4, 3, 14, 11, 12500000, {9}},
    {15, 46, 38, 4, 3, 14, 11, 12500000, {12289}},
    {15, 46, 39, 4, 5, 13, 9, 12500000},
    {15, 46, 38, 3, 3, 14, 11, 12500000, {9, 66}},
    {15, 46, 34, 3, 3, 14, 12, 3000000, {514, 1152, 6144, 8708, 18464, 5376}},
    {15, 46, 35, 3, 3, 14, 11, 3000000, {640, 3072, 12292, 17440, 2816}},
    {15, 46, 36, 3, 3, 14, 11, 4900000, {1536, 6148, 8736, 17664}},
    {15, 46, 37, 3, 3, 14, 11, 4900000, {516, 3104, 4864}},
    {15, 46, 38, 3, 3, 14, 11, 4900000, {36, 1792}},
    {15, 46, 34, 3, 3, 14, 12, 3000000, {20, 640, 3072, 4352, 9248, 2816}},
    {15, 46, 35, 3, 3, 14, 11, 3000000, {20, 640, 3072, 5152, 2816}},
    {15, 46, 36, 3, 3, 14, 11, 4900000, {20, 1536, 2592, 5376}},
    {15, 46, 37, 3, 3, 14, 11, 4900000, {1536, 2592, 5376}},
    {15, 46, 38, 3, 3, 14, 11, 9000000, {544, 1792}},
    {15, 46, 39, 3, 3, 14, 10, 12500000, {9}},
    {15, 46, 39, 3, 3, 14, 10, 12500000, {1537}},
    {15, 46, 40, 3, 4, 15, 9, 12500000},
    {15, 46, 43, 0, 6, 18, 10, 11000000},
};
const Job extras[] = {
    {2, 45, 10, 0, 2, 18, 10, 7000000},
    {3, 47, 14, 0, 2, 18, 10, 7000000},
    {3, 46, 14, 0, 2, 18, 10, 7000000},
    {3, 36, 13, 0, 2, 18, 10, 7000000},
    {4, 43, 17, 0, 2, 18, 10, 7000000},
    {4, 51, 18, 0, 2, 18, 10, 7000000},
    {5, 49, 21, 0, 2, 18, 10, 7000000},
    {6, 50, 24, 0, 2, 18, 10, 7000000},
    {6, 49, 24, 0, 2, 18, 10, 7000000},
    {7, 52, 27, 0, 2, 18, 10, 7000000},
    {7, 51, 27, 0, 2, 18, 10, 7000000},
    {7, 50, 27, 0, 2, 18, 10, 7000000},
    {8, 54, 30, 0, 2, 18, 10, 7000000},
    {10, 54, 35, 0, 2, 18, 10, 7000000},
    {11, 54, 37, 0, 2, 18, 10, 7000000},
    {13, 43, 38, 0, 2, 18, 10, 7000000},
    {12, 54, 39, 0, 2, 18, 10, 7000000},
    {13, 54, 41, 0, 2, 18, 10, 7000000},
    {14, 50, 42, 0, 2, 18, 10, 7000000},
    {14, 54, 43, 0, 2, 18, 10, 7000000},
    {15, 54, 45, 0, 2, 18, 10, 7000000},
    {16, 51, 46, 0, 2, 18, 10, 7000000},
    {16, 54, 47, 0, 2, 18, 10, 7000000},
    {17, 54, 49, 0, 2, 18, 10, 7000000},
    {18, 54, 40, 11, 3, 14, 13, 14400000},
    {18, 54, 41, 10, 3, 14, 13, 14400000},
    {18, 54, 42, 9, 3, 14, 12, 14400000},
    {18, 54, 42, 8, 3, 14, 12, 14000000, {9}},
    {18, 54, 42, 8, 3, 14, 12, 14000000, {50331649}},
    {18, 54, 43, 8, 3, 14, 11, 14400000},
    {18, 54, 43, 7, 3, 16, 10, 15600000, {73}},
    {18, 54, 43, 7, 3, 16, 10, 15600000, {2097161}},
    {18, 54, 43, 7, 3, 16, 10, 15600000, {6291457}},
    {18, 54, 42, 7, 3, 16, 10, 14000000, {9, 65}},
    {18, 54, 42, 7, 3, 16, 10, 14000000, {9, 18}},
    {18, 54, 42, 7, 3, 16, 10, 14000000, {9, 6291458}},
    {18, 54, 43, 7, 3, 18, 11, 54000000, {9}},
    {18, 54, 44, 7, 3, 18, 11, 36000000},
    {18, 52, 44, 6, 3, 15, 10, 14000000},
    {18, 54, 42, 6, 3, 16, 12, 15000000, {786433, 72, 528}},
    {18, 54, 42, 6, 3, 16, 12, 15000000, {786433, 72, 4608}},
    {18, 54, 43, 6, 3, 17, 12, 15000000, {786433, 72}},
    {18, 54, 44, 6, 3, 17, 11, 15000000, {786433}},
    {18, 54, 41, 6, 3, 17, 13, 15000000, {132, 1280, 8224, 18432}},
    {18, 54, 42, 6, 3, 17, 13, 15000000, {36, 8448, 18432}},
    {18, 54, 42, 6, 3, 15, 12, 14000000, {9, 576, 36864}},
    {18, 54, 42, 6, 3, 15, 12, 14000000, {9, 576, 4224}},
    {18, 54, 42, 6, 3, 15, 12, 14000000, {9, 576, 130}},
    {18, 54, 42, 6, 3, 15, 12, 14000000, {9, 576, 4098}},
    {18, 54, 43, 6, 3, 16, 11, 18000000, {9, 576}},
    {18, 54, 43, 6, 3, 16, 11, 18000000, {9, 66}},
    {18, 54, 44, 6, 3, 16, 11, 18000000, {9}},
    {18, 54, 45, 6, 3, 16, 11, 18000000},
    {18, 52, 45, 5, 3, 15, 10, 14000000},
    {18, 54, 43, 5, 3, 14, 11, 14000000, {98305, 72, 528}},
    {18, 54, 43, 5, 3, 14, 11, 14000000, {98305, 72, 4608}},
    {18, 54, 44, 5, 3, 16, 11, 14000000, {98305, 72}},
    {18, 54, 45, 5, 3, 16, 11, 16500000, {98305}},
    {18, 54, 42, 5, 3, 13, 12, 14000000, {132, 1280, 8224, 18432}},
    {18, 54, 43, 5, 3, 15, 12, 14000000, {36, 8448, 18432}},
    {18, 54, 44, 5, 3, 16, 11, 14000000, {9, 576}},
    {18, 54, 44, 5, 3, 16, 11, 14000000, {9, 66}},
    {18, 54, 45, 5, 3, 16, 11, 18000000, {9}},
    {18, 54, 46, 5, 4, 17, 10, 18000000},
    {18, 52, 46, 4, 3, 15, 10, 14000000},
    {18, 54, 44, 4, 3, 13, 11, 14000000, {12289, 72, 528}},
    {18, 54, 45, 4, 3, 15, 11, 14000000, {12289, 72}},
    {18, 54, 45, 4, 3, 15, 11, 15600000, {9, 576}},
    {18, 54, 45, 4, 3, 15, 11, 15600000, {9, 66}},
    {18, 54, 46, 4, 3, 15, 11, 19200000, {9}},
    {18, 54, 46, 4, 3, 15, 11, 19200000, {12289}},
    {18, 54, 47, 4, 4, 17, 10, 19500000},
    {18, 52, 47, 3, 3, 14, 9, 38000000},
    {18, 54, 45, 3, 3, 10, 11, 38000000, {1537, 72, 528}},
    {18, 54, 46, 3, 3, 11, 11, 38000000, {1537, 72}},
    {18, 54, 46, 3, 3, 12, 11, 38000000, {9, 66}},
    {18, 54, 47, 3, 3, 13, 11, 38000000, {9}},
    {18, 54, 47, 3, 3, 13, 11, 38000000, {1537}},
    {18, 54, 48, 3, 4, 15, 11, 38000000},
    {18, 54, 48, 2, 3, 15, 11, 38000000, {9}},
    {18, 54, 48, 2, 3, 15, 11, 38000000, {193}},
    {18, 54, 49, 2, 3, 16, 11, 38000000},
    {18, 54, 49, 1, 3, 15, 11, 38000000, {25}},
    {18, 54, 50, 1, 3, 16, 11, 38000000},
    {18, 54, 51, 0, 5, 18, 11, 38000000},
};
int main(int argc, char **argv) {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    if (argc > 3 || (argc >= 2 && string(argv[1]) != "--certificate") ||
        (argc == 3 && string(argv[2]) != "--prune"))
        return 2;
    saving = argc >= 2;
    pruning = argc == 3;
    ostream &summary = saving ? cerr : cout;
    update();
    makeupper();
    init_w();
    for (const Job &a : initial)
        if (!attempt(a))
            return 1;
    for (const Job &a : small)
        if (!attempt(a))
            return 1;
    for (const Job &a : disjoint)
        if (!attempt(a))
            return 1;
    for (const Job &a : sixteen)
        if (!attempt(a))
            return 1;
    for (const Job &a : auxiliaries)
        if (!attempt(a))
            return 1;
    for (const Job &a : seventeen)
        if (!attempt(a))
            return 1;
    for (const Job &a : fourteen)
        if (!attempt(a))
            return 1;
    for (const Job &a : fifteen)
        if (!attempt(a))
            return 1;
    for (const Job &a : extras)
        if (!attempt(a))
            return 1;
    for (int d = 1; d <= 16; d++)
        for (int n = d + 1; n < 3 * d; n++)
            assert(B[n][d] == n - 1);
    for (int d = 9; d <= 18; d++) {
        assert(B[3 * d][d] >= 3 * d - 2);
        assert(B[3 * d + 1][d + 1] == 3 * d);
        if (d <= 15)
            assert(B[3 * d + 1][d] >= 3 * d - 1);
        if (d <= 15)
            assert(B[3 * d + 2][d] >= 3 * d - 1);
        if (d <= 13)
            assert(B[3 * d + 4][d] >= 3 * d);
    }
    assert(B[33][9] >= 28 && B[54][18] >= 52 && B[55][19] == 54);
    for (auto [g, first] : {pair{18, 9}, pair{19, 9}, pair{20, 9}, pair{21, 9}, pair{22, 9}, pair{23, 11}, pair{24, 9}, pair{25, 12}, pair{26, 11}, pair{27, 13}, pair{28, 12}, pair{29, 14}, pair{30, 13}, pair{31, 15}, pair{32, 15}}) {
        int claimed = min(first + g - 1, 2 * first + (g + 1) / 2 - 2);
        assert(B[first + g][first] >= claimed);
    }
    assert(B[43][14] >= 41 && B[44][15] == 43);
    assert(B[46][15] >= 44 && B[47][16] == 46);
    assert(B[40][13] >= 38 && B[47][15] >= 44 && B[51][17] >= 49);
    for (auto [d, n] :
         {pair{9, 30}, pair{13, 40}, pair{14, 41}, pair{14, 43}, pair{15, 44},
          pair{15, 46}, pair{15, 47}, pair{16, 47}, pair{16, 48}, pair{17, 51}, pair{18, 54}, pair{19, 55}})
        summary << "M(" << d << "," << n << ") >= " << B[n][d] << "\n";
    if (pruning) {
        assert(history.size() == totalWins);
        summary << "Pruned rows " << print_pruned() << "\n";
    }
    summary << "All jobs passed. Stored exclusions " << totalWins << ", query prefixes "
            << totalTests << ", recursive calls " << totalCalls << "\n";
}
```

</details>

<details>
<summary>Separate transcript checker <code>check.cpp</code></summary>

```cpp
// Independent verifier for the transcript emitted by lower --certificate.
// g++ -O3 -std=c++17 check.cpp -o check
// ./check proof.txt
// Every line is checked. No lower bounds are taken as input.
#ifdef NDEBUG
#error Assertions are required
#endif
#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdint>
#include <cstdio>
#include <ctime>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;

constexpr long long LIMIT = 58;
using Row = vector<long long>;

long long C[60][60], lb[60][60];
map<Row, long long> proven;
long long wt(long long x) {
    return __builtin_popcountll((unsigned long long)x);
}
long long size_of(long long n, long long d, Row const &edges, long long banned = 0) {
    function<long long(long long, long long)> count = [&](long long i, long long forbidden) {
        if (i == (long long)edges.size())
            return (long long)C[n - wt(forbidden)][d];
        return count(i + 1, forbidden) - count(i + 1, forbidden | edges[i]);
    };
    return count(0, banned);
}

// Partition refining incidence isomorphism. A full sorted incidence signature
// is retained to guarantee injectivity, even with tied colors.
Row component_key(long long n, long long d, Row e) {
    long long m = e.size();
    if (!m)
        return {n, d, 0};
    assert(m < 25);
    long long allbits = 0;
    for (long long p : e)
        allbits |= p;
    assert(wt(allbits) <= n);
    map<Row, Row> colors;
    for (long long p : e) {
        Row D;
        long long z = p;
        while (z) {
            long long bit = z & -z;
            z -= bit;
            long long deg = 0;
            for (long long q : e)
                deg += bool(q & bit);
            D.push_back(deg);
        }
        sort(D.begin(), D.end());
        D.push_back(-1);
        Row pairs;
        for (long long q : e)
            if (q != p && (q & p))
                pairs.push_back(64 * wt(q) + wt(q & p));
        sort(pairs.begin(), pairs.end());
        D.insert(D.end(), pairs.begin(), pairs.end());
        colors[D].push_back(p);
    }
    vector<pair<long long, long long>> groups;
    e.clear();
    for (auto &[v, P] : colors) {
        long long start = e.size();
        sort(P.begin(), P.end());
        e.insert(e.end(), P.begin(), P.end());
        long long uni = 0;
        for (long long q : P)
            uni |= q;
        bool asymmetric = false;
        for (long long a : P)
            for (long long b : P)
                if (a != b)
                    for (const auto &x : colors)
                        for (long long y : x.second)
                            asymmetric |= (y != a && y != b && ((a ^ b) & y));
        if (P.size() > 1 && v.back() != -1 && asymmetric)
            groups.push_back({start, (long long)e.size()});
    }
    Row best;
    function<void(long long)> walk = [&](long long i) {
        if (i == (long long)groups.size()) {
            Row words = {n, d, m};
            long long y = allbits;
            while (y) {
                long long b = y & -y;
                y -= b;
                long long id = 0;
                for (long long mask : e)
                    id = 2 * id + !!(mask & b);
                words.push_back(id);
            }
            sort(words.begin() + 3, words.end());
            if (best.empty() || words < best)
                best = words;
        } else {
            auto [l, r] = groups[i];
            do {
                walk(i + 1);
            } while (next_permutation(e.begin() + l, e.begin() + r));
        }
    };
    walk(0);
    return best;
}
Row key(long long n, long long d, Row e) {
    Row canonical = {n, d, (long long)e.size()};
    vector<Row> parts;
    while (!e.empty()) {
        Row comp = {e.back()};
        e.pop_back();
        for (size_t i = 0; i < comp.size(); i++)
            for (int j = (int)e.size() - 1; j >= 0; j--) {
                if (e[j] & comp[i]) {
                    comp.push_back(e[j]);
                    e.erase(e.begin() + j);
                }
            }
        parts.push_back(component_key(n, d, comp));
    }
    sort(parts.begin(), parts.end());
    for (auto &part : parts) {
        canonical.push_back(-1);
        canonical.insert(canonical.end(), part.begin(), part.end());
    }
    return canonical;
}

using ll = long long;
using Big = __int128_t;
constexpr ll scale = 65536;
Big wave[8][17][60][60];
void set_weights() {
    {
        constexpr ll size = 8;
        Big P[17][8][38]{};
        for (int q = 0; q < size; q++) {
            P[0][q][0] = scale;
            P[1][q][0] = P[1][q][1] = 3 * scale;
            P[1][q][2] = scale;
        }
        for (int t = 2; t <= 16; t++)
            for (int q = 0; q < size; q++) {
                ll z = q, factor = q;
                Big best = 0;
                for (int code = 0; code < 34 * size * size; code++) {
                    ll L = 100 + code % 34;
                    ll x = code / (34 * size), y = (code / 34) % size;
                    auto shift = [&](int j, int k, int i) -> Big {
                        return i < 0 ? 0 : P[j][k][i];
                    };
                    Big poly[38]{};
                    poly[2 * t] = scale;
                    Big val = scale;
                    for (int i = 2 * t - 1; i >= 0; i--) {
                        Big a = shift(t - 1, x, i), b = shift(t - 1, x, i - 1),
                            c = shift(t - 1, x, i - 2);
                        Big u = L * (3 * a + 3 * b + c) / 100;
                        Big w = 2 * (shift(t - 1, y, i) + shift(t - 1, y, i - 1));
                        if (i == 2 * t - 1)
                            w -= scale;
                        Big v = (L * (a + 2 * b + c) + (200 - L) * w) / 100;
                        Big r = 0;
                        int factors[] = {10, 28, 28, 12, 2};
                        for (int j = 0; j < 5; j++)
                            r += factors[j] * shift(t - 2, z, i - j);
                        poly[i] = min({u, v, r});
                        assert(poly[i] > 0);
                        val = val * factor / 10 + poly[i];
                    }
                    if (val > best) {
                        best = val;
                        copy(poly, poly + 2 * t + 1, P[t][q]);
                    }
                }
                for (int n = 3 * t; n <= 58; n++)
                    for (int d = t; d <= n; d++)
                        for (int i = 0; i <= min(d - t, 2 * t); i++) {
                            wave[q][t][n][d] += P[t][q][i] * C[n - 3 * t][d - t - i];
                        }
            }
    }
}
ll by_weight = 0;
bool enough(ll n, ll d, const Row &e, ll h) {
    if (e.size() < 2 || h < 1)
        return false;
    Row outside;
    ll t = 0;
    for (ll v : e) {
        bool alone = wt(v) == 3;
        if (count(e.begin(), e.end(), v) > 1)
            alone = false;
        for (ll u : e)
            if (u != v && (u & v))
                alone = false;
        if (alone)
            t++;
        else
            outside.push_back(v);
    }
    if (t < 2 || t > 16 || t > d || 3 * t > n)
        return false;
    int counts[60]{};
    auto collect = [&](auto &&f, ll j, ll ban, ll sign) -> void {
        if (!j)
            counts[n - wt(ban)] += sign;
        else {
            f(f, j - 1, ban, sign);
            f(f, j - 1, ban | outside[j - 1], -sign);
        }
    };
    collect(collect, outside.size(), 0, 1);
    for (ll q = 0; q < 8; q++) {
        Big v = 0;
        for (ll i = 3 * t; i <= n; i++)
            if (counts[i])
                v += counts[i] * wave[q][t][i][d];
        if (v > (Big(scale) << h)) {
            by_weight++;
            return true;
        }
    }
    return false;
}

ll rankcount, sharedcount, privatecount, recursivecount;
bool rank_proves(ll n, ll d, Row const &ant, ll h) {
    if (!d || n <= d)
        return false;
    if (ant.empty())
        return lb[n][d] > h;
    if ((ll)ant.size() > d + 1)
        return false;
    ll dad[64];
    iota(dad, dad + 64, 0);
    auto find = [&](int x) {
        while (dad[x] != x) {
            dad[x] = dad[dad[x]];
            x = dad[x];
        }
        return x;
    };
    bool cycle = false;
    for (ll edge : ant) {
        assert(wt(edge) >= 2);
        int u = find(__builtin_ctzll(edge));
        for (ll z = edge & (edge - 1); z; z &= z - 1) {
            int v = find(__builtin_ctzll(z));
            if (v == u)
                cycle = true;
            dad[v] = u;
        }
    }
    ll k = ant.size() - cycle;
    return k <= d && k + lb[n - k][d - k] > h;
}
bool hard(long long n, long long d, Row e, long long h, bool deep = false) {
    sort(e.begin(), e.end(),
         [](long long x, long long y) { return make_pair(wt(x), x) < make_pair(wt(y), y); });
    Row ant;
    for (long long r : e)
        if (none_of(ant.begin(), ant.end(), [&](long long z) { return (z & r) == z; }))
            ant.push_back(r);
    if (ant.size() && ant[0] == 0)
        return false;
    while (ant.size() && wt(ant[0]) == 1) {
        n--;
        d--;
        ant.erase(ant.begin());
    }
    for (long long i = (long long)ant.size() - 1; i >= 0 && h; i--) {
        if (wt(ant[i]) != 2)
            continue;
        bool isolated = true;
        for (long long j = 0; j < (long long)ant.size(); j++)
            if (j != i && (ant[i] & ant[j]))
                isolated = false;
        if (isolated) {
            n--;
            d--;
            h--;
            ant.erase(ant.begin() + i);
        }
    }
    if (d <= 0 || n <= d)
        return false;
    if (ant.empty() && lb[n][d] > h)
        return true;
    if (rank_proves(n, d, ant, h)) {
        rankcount++;
        return true;
    }
    if (size_of(n, d, ant) > (1ll << h))
        return true;
    auto it = proven.find(key(n, d, ant));
    if (it != proven.end() && it->second >= h)
        return true;
    if (!deep || d <= 1 || ant.empty())
        return false;
    ll active = 0;
    for (ll x : ant)
        active |= x;
    while (active) {
        ll bit = active & -active;
        active -= bit;
        Row keep;
        ll discarded = 0;
        bool pair = false;
        for (ll x : ant) {
            if (x & bit) {
                discarded++;
                pair |= wt(x) == 2;
            } else
                keep.push_back(x);
        }
        assert(discarded > 0);
        if (discarded == 1) {
            if (h >= 1 && rank_proves(n - 1, d - 1, keep, h - 1)) {
                privatecount++;
                return true;
            }
            if (h >= 1 && pair && hard(n - 1, d - 1, keep, h - 1, true)) {
                recursivecount++;
                return true;
            }
        } else if (rank_proves(n - 1, d - 1, keep, h)) {
            sharedcount++;
            return true;
        }
    }
    return false;
}

long long memo[60][60][60];
ll upper(ll n, ll d, ll positive = 0) {
    if (d <= 0 || d >= n)
        return 0;
    auto &a = memo[n][d][positive];
    if (a > 0)
        return a;
    if (positive == 1)
        return a = upper(n - 1, d - 1);
    a = n - 1;
    if (!positive) {
        for (ll pool = 1; pool <= n - d; pool++)
            a = min(a, 1 + max(upper(n, d, pool), upper(n - pool, d)));
    } else
        for (ll first = 1; first < positive; first++)
            a = min(a, 1 + max(upper(n, d, first), upper(n - first, d, positive - first)));
    return a;
}
ll transferred = 0;
bool transfer(ll n, ll d, Row E, ll h) {
    if (E.empty())
        return false;
    ll used = 0;
    for (auto &x : E) {
        used |= x;
        x = wt(x);
        if (x < 2)
            return false;
    }
    sort(E.begin(), E.end());
    ll k = E.size();
    for (ll r = 0; r < k && r <= d; r++)
        for (ll M = n; M >= max(wt(used), d + 1); M--) {
            if (r + lb[M - r][d - r] <= h + k - r)
                break;
            bool ok = true;
            for (ll j = r; j < k; j++)
                if (upper(M - E[j], d) > h + k - j - 1) {
                    ok = false;
                    break;
                }
            if (ok) {
                transferred++;
                return true;
            }
        }
    return false;
}
int main(int argc, char **argv) {
    for (long long n = 0; n <= LIMIT; n++) {
        C[n][0] = 1;
        for (long long d = 1; d <= n; d++)
            C[n][d] = C[n - 1][d] + C[n - 1][d - 1];
        for (long long d = 1; d < n; d++) {
            long long a = lb[n - 1][d - 1], b = lb[n - 1][d];
            lb[n][d] = max({b, 1 + a, min(2 + a, 1 + b), 64LL - __builtin_clzll(C[n][d] - 1)});
        }
    }
    if (argc != 2)
        return 2;
    set_weights();
    long long rows = 0;
    long long cnt = 0, evals = 0;
    string line;
    {
        ifstream f(argv[1]);
        assert(f);
        cnt = evals = rows = 0;
        long long hh = 0, nn = 0, dd = 0;

        while (getline(f, line)) {
            istringstream in(line);
            long long h, n, d, r;
            if (!(in >> h >> n >> d))
                return 2;
            hh = h;
            nn = n;
            dd = d;
            Row e;
            while (in >> r)
                e.push_back(r);
            assert(in.eof() && e.size() <= 15);
            assert(d <= 18 && n <= 54);
            assert(0 < d && d < n && n <= LIMIT && 0 < h && h < n - 1);
            for (long long v : e)
                assert(v > 0 && (v >> n) == 0);
            long long total = size_of(n, d, e);
            assert(total >= 2);
            map<long long, Row> M;
            for (long long i = 0; i < n; i++) {
                long long id = 0;
                for (long long z : e)
                    id = (id << 1) + ((z >> i) & 1);
                auto &v = M[id];
                if (v.empty())
                    v.push_back(0);
                v.push_back(v.back() | (1LL << i));
            }
            long long N = 1;
            vector<Row> choices;
            for (auto &kv : M) {
                choices.push_back(kv.second);
                N *= kv.second.size();
            }
            assert(N - 1 <= LLONG_MAX - cnt);
            cnt += N - 1;

            // A level of the product-of-chains lattice stores only queries whose
            // misses are certified, including impossible hits. For every other
            // query, its hit refutes the budget or is predetermined positive.
            // This property passes to every superset, including absent nodes.
            if (!enough(n, d, e, h) && !hard(n, d, e, h, true) && !transfer(n, d, e, h)) {
                unordered_set<long long> live = {0};
                vector<long long> mask;
                for (auto &v : choices)
                    mask.push_back(v.back());
                while (!live.empty()) {
                    unordered_set<long long> next;
                    for (long long prefix : live) {
                        // Each vector is generated once, by adding its highest class.
                        for (long long i = (long long)mask.size() - 1; i >= 0; i--) {
                            long long add = mask[i] & ~prefix;
                            if (add) {
                                long long Q = prefix | (add & -add);
                                bool redundant = false;
                                for (long long m : mask) {
                                    long long hit = Q & m;
                                    if (hit &&
                                        !live.count(Q ^ (1LL << (63 - __builtin_clzll(hit))))) {
                                        redundant = true;
                                        break;
                                    }
                                }
                                if (!redundant) {
                                    evals++;
                                    long long no = size_of(n, d, e, Q), yes = total - no;
                                    assert(no >= 0 && yes >= 0);
                                    if (no && yes <= (1ll << (h - 1))) {
                                        bool force_miss = (!yes || no > (1ll << (h - 1)));
                                        if (!force_miss) {
                                            Row a = e;
                                            a.push_back(Q);
                                            if (!hard(n, d, a, h - 1)) {
                                                Row b = e;
                                                for (long long &y : b)
                                                    y &= ~Q;
                                                if (!hard(n - wt(Q), d, b, h - 1) &&
                                                    !hard(n, d, a, h - 1, true) &&
                                                    !hard(n - wt(Q), d, b, h - 1, true)) {
                                                    fprintf(stderr,
                                                            "failed row %lld q=%lld state %s\n",
                                                            rows, Q, line.c_str());
                                                    return 1;
                                                }
                                                force_miss = true;
                                            }
                                        }
                                        if (force_miss)
                                            next.insert(Q);
                                    }
                                }
                            }
                            if (prefix & mask[i])
                                break;
                        }
                    }
                    live.swap(next);
                }
            }
            long long &old = proven[key(n, d, e)];
            old = max(old, h);
            if (!e.size()) {
                lb[n][d] = max(lb[n][d], h + 1);
                for (long long i = n + 1; i <= LIMIT; i++)
                    for (long long j = 1; j < i; j++) {
                        long long x = lb[i - 1][j - 1], y = lb[i - 1][j];
                        lb[i][j] = max({lb[i][j], 1 + x, y, min(2 + x, 1 + y)});
                    }
            }
            rows++;
        }
        assert(f.eof());
        printf("weight exclusions %lld\n", by_weight);
        printf("prefix transfers %lld\n", transferred);
        printf("counts (rank,shared,private,recursive) = %lld, %lld, %lld, %lld\n", rankcount,
               sharedcount, privatecount, recursivecount);
        printf("%s OK M(%lld,%lld)>%lld, %lld rows %lld class vectors %lld evaluated %.2fs\n",
               argv[1], dd, nn, hh, rows, cnt, evals, double(clock()) / CLOCKS_PER_SEC);
        fflush(stdout);
    }

    for (int d = 1; d <= 16; d++)
        for (int n = d + 1; n < 3 * d; n++)
            assert(lb[n][d] == n - 1);
    for (int d = 9; d <= 18; d++) {
        assert(lb[3 * d][d] >= 3 * d - 2);
        assert(lb[3 * d + 1][d + 1] == 3 * d);
        if (d <= 15)
            assert(lb[3 * d + 1][d] >= 3 * d - 1);
        if (d <= 15)
            assert(lb[3 * d + 2][d] >= 3 * d - 1);
        if (d <= 13)
            assert(lb[3 * d + 4][d] >= 3 * d);
    }
    assert(lb[33][9] >= 28 && lb[54][18] >= 52 && lb[55][19] == 54);
    for (auto [g, first] : {pair{18, 9}, pair{19, 9}, pair{20, 9}, pair{21, 9}, pair{22, 9}, pair{23, 11}, pair{24, 9}, pair{25, 12}, pair{26, 11}, pair{27, 13}, pair{28, 12}, pair{29, 14}, pair{30, 13}, pair{31, 15}, pair{32, 15}}) {
        int claimed = min(first + g - 1, 2 * first + (g + 1) / 2 - 2);
        assert(lb[first + g][first] >= claimed);
    }
    assert(lb[43][14] >= 41 && lb[44][15] == 43);
    assert(lb[46][15] >= 44 && lb[47][16] == 46);
    assert(lb[40][13] >= 38 && lb[47][15] >= 44 && lb[51][17] >= 49);
    cout << "All final assertions passed.\n";
}
```

</details>

## 5. An all-count bound

For $1\le D<N$, assuming the results specified below, we obtain
$$
 10N\le29D\quad\Longrightarrow\quad M(D,N)=N-1
$$
except possibly at $(D,N)=(20,58)$. In particular $10N<29D$ suffices without exceptions. The proof first uses $p=.1955$ in five size ranges. Section 6 uses $p=.1937$ for the last four cases outside the finite proof.

Write $S$ for [sturdy4days #14953](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md) and $B$ for [Darby Bailey #13160](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md). We assume their results and inputs, including [#13972](https://github.com/darbybailey/left-to-solve-biology/blob/4361cd67ae4ada98f058bfaa3c36aaba7d56e466/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-5.md) and [Wu and Peng v2.0.0](https://doi.org/10.5281/zenodo.25121706). The new argument keeps a positive weight at the saturated rank of each collection of triples. It then compares the weighted count with the mode by cancelling a first moment and bounding the remaining difference with a Fourier integral.

### Reduction to mode estimates

Let $p=391/2000$, $r=1-p$ and $T=(2p)^D(2r)^{N-D}/(16p)$. The induction in [S, lines 28–143](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L28-L143) gives
$$
 N\le3D-3,\quad T<q(D,N)\quad\Longrightarrow\quad M(D,N)=N-1
$$
whenever $q$ is nonincreasing in both variables and at each mode stop $\pi_* Q\Lambda\ge q(D,N)$. Here $\pi_*$ is the largest atom of the count under Bernoulli $p$ labels conditioned on all the positive clauses, $Q$ is a factor certified by counting or projection, and $\Lambda$ records the savings before the stop. Use the maximum over individually certified factors $Q$. In particular, a lower bound on the product $\pi_*Q$ is sufficient. The dependence on $D$ is harmless. In the singleton induction $D$ is unchanged. At the stop with $S=2$ the smaller unrestricted instance has mark count $w=d-e\le D-1$ and total size $w+g\le N-1$. Thus the same comparison of thresholds works. We use this induction only at $N\le232$.

Take the first applicable row of the following table. The column $m$ bounds the number of labels just after the initial pair contraction.

| Condition | $m$ | $q(D,N)$ |
|---|---|---|
| $N\le75$, $D\le26$ | 74 | .1054 |
| $N\le116$ | 115 | .0777 |
| $N\le145$ | 144 | .055 |
| $N\le174$ | 173 | .039 |
| $N\le232$ | 231 | .027 |

Let $t,b$ count isolated triples and pending isolated pairs. We have $b\le4$. The stopping rules in S handle $g\le2$ before the mode estimate, so the mode case has $g\ge3$ unmarked labels, unchanged by pair contractions. Use the savings pairs $(s,f)$ from [S, lines 313–341](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L313-L341), including $(0,1.10)$ for $b>0$. At least one applicable pair gives $n\le m-s$ labels remaining and $\Lambda\ge f$. Require $3t+2b\le m-s$.

### A sharp variance bound

For $p=391/2000$, put $r=1-p$ and $v=pr$.
Condition independent Bernoulli $p$ bits on hitting every clause
in a family of pairs and triples with maximum label degree two.
For their total $Y$ on $m$ labels we claim
$$
 \operatorname{Var}Y\le vm .
$$
Equality occurs for free labels. Repeated clauses and redundant
supersets may be deleted in this proof without changing the law.

Write $h_x=\operatorname{Cov}(I_x,Y)$ for the bit at $x$. We use
the mean comparisons and individual estimates in
[S, lines 213–290](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L213-L290).
Under any feasible partial assignment, when both values of a remaining
bit are possible, the mean of $Y$ given marked is at most one above
its mean given unmarked. Fixing a degree-at-most-one bit to zero when
possible decreases the mean by at least $d=p/(1+r)$. Consequently,
imposing a hit of probability $q>0$ on $k$ such bits raises the
mean by at least $kd(1/q-1)$. Indeed, if the miss is possible it
decreases the mean by at least $kd$ by successive fixings. The
mean comparisons in S use only $0<p<1$. Also
$$
 h_x<.181\quad\text{off all pairs},\qquad
 h_x+.16r\Pr(I_x=1)<.25\quad\text{on exactly one pair}.
$$

**Allocation to pairs.** Allocate each pair label's $h_x$ and budget
$v$ equally among its incident pairs, counting only pair incidences.
Reserve another $2(.181-v)$ from that budget for each endpoint of
pair degree one. For any pair $x,y$ write $H=h_x+h_y$ and
$c=r/p$. Since $I_x+I_y=1+I_xI_y$, the one-bit comparison gives
$H\le1/4$. Thus a pair of degrees $(2,2)$ costs at most $.125<v$.

For degrees $(1,1)$ or $(1,2)$ let $x$ have pair degree one.
Condition on both marked and consider switching $x$ or $y$ alone
to zero. Let $q,u$ be the respective probabilities of still satisfying
all the clauses under this exterior law. The masses of orientations
$11,01,10$ are $A,Acq,Acu$ with $A=(1+c(q+u))^{-1}$.
At a degree-one endpoint the only possible new requirement is a
hit on two exterior labels, as the two endpoints share no further
clause. Its probability is at least $1-r^2$ by successive conditioning
and upward closure. For $(1,1)$ this gives
$A\le(1+2c(1-r^2))^{-1}<.257$ and
$H\le A(1-A)<.192$.

For $(1,2)$, changing $y$ requires a hit on one exterior label.
The new requirements involve labels of degree at most one before
the addition. Thus the mean losses from $11$ to $01$ and $10$
are at most $1-2d(1/q-1)$ and $1-d(1/u-1)$, including the
case $q=1$. Expanding $\operatorname{Cov}(I_xI_y,Y)$ gives
$$
 H\le A^2c\big[(1+2d)q+(1+d)u-3d\big]
 \le \frac{(1+2d)^2}{4(1+2d+3cd)}<.146 .
$$
The second inequality maximizes
$[(1+2d)w-3cd]/(1+w)^2$ over $w=c(q+u)\ge0$.
Since $u\ge p$, $q\le1$, we have
$\Pr(I_x=1)=(1+cu)/(1+c(q+u))\ge p/(p+r/(1+r))$,
so $h_x<.211$ by the individual estimate.
Here $v>.156$. Costs including the reserves
are therefore below $.192+4(.025)<2v$ for $(1,1)$ and
$(.146+.211)/2+2(.025)<1.5v$ for $(1,2)$.

Call a triple clean when none of its labels belongs to any pair.
Each remaining label on a triple but on no clean triple can be
assigned to an endpoint of a pair sharing one of its triples.
That endpoint has pair degree one and receives at most two such
labels, so the reserve pays their excess over $v$. Free labels
cost $v$.

**Clean triples.** For a clean triple $U$ let $Z=\sum_{i\in U}I_i$.
All nonempty patterns on $U$ are feasible. Write $a_i$ for the
probability of the singleton $i$ and $b_i$ for that of the double
missing $i$. If $U=\{i,j,k\}$ then
$$
 (b_j+b_k)/a_i\ge2p/r,\qquad
 (a_j+a_k)/b_i\ge r+r(1-r^2)/p.
$$
The first bound turns one zero into a mark.
For the second, starting with $i$ unmarked and $j,k$ marked,
switch $k$ to zero. Then $a_j/b_i$ equals $r/p$ times the chance
of still meeting every clause. The only possible new requirement
comes from one further triple through $k$. A requirement on two
exterior labels succeeds with probability at least $1-r^2$ and
one on a single exterior label with probability at least $p$.
The single-label case requires the further triple to contain $i$.
Since $i$ lies on at most one other triple and duplicates are
excluded, this can happen in at most one of the two switches.

The bounds multiply to $2p(2+r)>1$, giving
$a_i b_i\le(a_j+a_k)(b_j+b_k)$. Thus the conditional probability of
singleton $i$ given $Z=1$ plus that of missing $i$ given $Z=2$
is at most one. The fractional Hall condition couples these two
layers by inclusion, since any two singletons together have all
three doubles as neighbors. Coupling to $Z=3$ is automatic. Along
an inclusion the one-bit mean comparison applies after fixing the
other two bits. Thus $\mathbb E[Y\mid Z=l]-l$ is nonincreasing in
$l$, so its covariance with $Z$ is nonpositive. We obtain
$$
 \sum_{i\in U}h_i=\operatorname{Cov}(Z,Y)\le\operatorname{Var} Z.
$$

Write $P_l=\Pr(Z=l)$ and $X=Z-1$. For $P_3/P_2\le t$,
$\mathbb E X^2\le C(t)\mathbb E X$ with
$C(t)=(1+4t)/(1+2t)$. If a further triple meets $U$ in two
labels, turning either of those labels off from $Z=3$ adds no
requirement. Turning the third off succeeds with probability at
least $1-r^2$. Hence $P_3/P_2\le p/[r(3-r^2)]<.105$ and
$\operatorname{Var} Z\le C(.105)^2/4<.345$.

Otherwise every switch from a double to a singleton uses at most
one requirement on two exterior labels. Summing over switches yields
$P_1/P_2\ge r(1-r^2)/p=r(1+r)$. A switch from $Z=3$ also succeeds
with probability at least $1-r^2$, so
$$
 t=\frac{p}{3r(1-r^2)}\ge P_3/P_2,\qquad
 \mathbb E X\le a=\frac{1+2t}{1+r(1+r)+t}<C(t)/2.
$$
Consequently $\operatorname{Var}Z\le C(t)a-a^2$.
Here this expression is below $.4194$. We have
$\operatorname{Var}Z+2(.181)<5v$.

Allocate each remaining label equally among its clean triples.
If $l\le2$ labels in a clean triple have clean degree one,
the allocated sum is at most
$(\operatorname{Var} Z+.181l)/2\le v(3+l)/2$, by the last
bound and $.181>v$. For $l=3$ use
$\operatorname{Var} Z<3v$ directly.
This accounts for every $h_x$ once and proves the claim.

Use the isolated triple weights from Section 3 without rounding. Write $G=3+3X+X^2$ as there.

### Passage to a count distribution

Write $P_i$ for the joint excess law on the $t$ triples and $b$ pairs. Use probabilities proportional to $(3r^2,3pr,p^2)$ for each triple and Bernoulli mean $p/(2-p)$ for each pair. Obtain the weights $B_i$ by multiplying coefficient $i$ of $A_t$ by $(2pr^2)^t(p/r)^i$, then convolving with $\operatorname{Bin}(b,p)$. The exterior count law $F$ is independent of the blocks. Write $j$ for the total mode less $t+b$, with laws zero outside their supports. As in [S, lines 383–404](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L383-L404), we may use
$$
 \pi_*=\sum_i P_iF_{j-i},\qquad \pi_* Q\ge\sum_i B_iF_{j-i}.
$$
Indeed, contracting the $b$ pairs before applying the weight bound replaces $[X^i]G^t(2+X)^b$ by $2^b[X^i]A_t(1+X)^b$ in the leaf requirement. The ratio is $(B_i/P_i)/Q_0$, where $Q_0=[2(1-r^3)]^t(1-p/2)^b$ is the ordinary counting factor. More explicitly, [B, §5 (9)](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L303-L311) gives $2^{e+\alpha R} Z(H)\ge Q_0$ in the potential notation of S. Averaging over the original uniform layer gives the stated comparison. When $t\le40$ we may also use $Q\ge\max(.6,Q_0)$ by [B, (8a)](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L221-L243). For arbitrary $t$ we may use $Q\ge(1-p/2)^b/2$ by B (5), (8) and (9), leaving the $b$ pairs in the exterior of the triple projection. This keeps the actual pair count in the factor of S, line 141.

### A restriction from the least mode

In the first band only, refine the savings cases with $b=3,4$ and $s>0$. If $x$ counts a guaranteed number of degree-two marked deletions, we may take
$$
 (b,s,x)\ \in\ \{(3,2,2),(3,5,1),(4,3,3),(4,4,2),(4,7,1)\}.
$$
Indeed, use $u,v$ of S, lines 324–341, in the absence of a step giving $(0,1.10)$. They satisfy $u\ge1$ and $b\le1.75u+1.035v-.05$. At $b=3$, either $u\ge2$ or $u=1$ and $v\ge2$. At $b=4$, either $u\ge3$, or $u=2$ and $v\ge1$, or $u=1$ and $v\ge3$. Applying $s\le u+2v$ and the corresponding savings products of S gives the listed rows with $u\ge x$. Elsewhere put $x=0$.

In the first band the remaining mark count therefore satisfies $d\le D-1-x\le25-x$. The initial pair contraction accounts for one removed mark. At the mode stop $d$ is the least mode. Erase all exterior clauses, retaining the $t$ isolated triples and $b$ isolated pairs. By [B, §1](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L49-L51) this cannot raise the least mode. With $a=n-3t-2b$ exterior labels, the remaining law has least mode $t+b$ plus the least maximizing index of
$$
 P*\operatorname{Bin}(a,p).
$$
It is nondecreasing in $a$ by the free-bit comparison there. For $x>0$ the replay finds the largest $a\le m-s-3t-2b$ for which this mode is at most $25-x$. Use that upper limit instead, discarding the profile only if even $a=0$ fails. This calculation uses the actual joint excess law $P$, before any weighting or contraction.

### Slope and pair comparisons

For $L=21/20$ also use the slope estimate of S. Put $\lambda_i=P_{i+1}/P_i$, including zero at the end. With $u\ge0$ and real $c$,
$$
 Q\ge c-u-\frac{\sum_i((c-u\lambda_i)P_i-B_i)_+}{\max_iP_i}.
$$
Indeed $\sum_iP_{i+1}F_{j-i}\le\pi_*$ and $F_{j-i}\max_l P_l\le\pi_*$ by the mode property. Try lines $c-u\lambda$ through neighboring points $(\lambda_i,B_i/P_i)$.

For a second projection contract just the $b$ isolated pairs, leaving all triples in the exterior. Let $P'_i$ be the $\operatorname{Bin}(b,p/(2-p))$ probabilities. Write $F$ for the exterior count law, $j$ for the total mode minus $b$ and $x_i=P'_i F_{j-i}/\pi_*$. At pair excess $i$, contracting the pairs replaces $2^{b-i}\binom bi$ completions by $\binom bi$. The $b$ tests earned multiply the reduced count by $2^b$. Thus ordinary leaf counting after these contractions gives
$$
 Q\ge Q_0\sum_i 2^i x_i\ge Q_0(2-x_0).
$$
In particular if $x_0\le a$ the factor $2-a$ is available. Otherwise $F_j>0$ and, writing $\ell=P'_1/P'_0=bp/(2r)$,
$$
 \frac{F_{j-1}}{F_j}=\frac{x_1}{\ell x_0}\le\frac{1-a}{\ell a}=L,\qquad
 \frac{F_{j+1}}{F_j}\le \frac1a-\ell=R.
$$
The last inequality keeps just the first two terms in the mass one above the total mode. With $a=.91$ for $b=3$ and $.86$ for $b=4$, both bounds lie in $(0,1)$. The exterior is log-concave with contiguous support by B §1. Summing both geometric tails yields
$$
 \pi_*\ge P'_0F_j\ge \frac{P'_0}{1+L/(1-L)+R/(1-R)}.
$$
In this second case keep any earlier bound on $Q$. In the first case use the general lower bound on $\pi_*$ below. Taking the lesser product handles both cases. The $F$ and $j$ of this paragraph are local to this projection.

### Two characteristic function estimates

For both the full count and the exterior count use [B, §7](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L448-L471). Each is a sum of independent variables supported on $\{0,1,2\}$ up to a shift, with probabilities $a_0,\beta,a_2$ satisfying $\beta^2\ge a_0a_2$. For one factor put
$$
 c=a_0a_2,\quad d=a_2-a_0,\quad v=\beta(1-\beta)+4c,\quad y=\sin^2(x/2).
$$
The centered characteristic function and its squared modulus are
$$
 \psi=e^{-idx}[\beta+(1-\beta)\cos x+i d\sin x],\qquad
 M=1-4vy+16cy^2.
$$
For a product $\Phi$ of total variance $V$ we prove
$$
 |\Phi(x)|\le e^{-VK(y)},\qquad K(y)=2y(1-2y/5),\qquad
 |\arg\Phi(x)|\le 11Vx^3/60\quad(0\le x\le7/5),
$$
where the modulus bound holds on $[0,\pi]$ and the argument is continuous from zero.

First, $v\ge\sqrt c+3c$. Indeed $\sqrt c\le\beta\le1-2\sqrt c$, so $\beta(1-\beta)\ge\sqrt c(1-\sqrt c)$ by checking the endpoints and using $3\sqrt c\le1$. Also $v\ge6c$. For $v>0$ put $a=4c/v\le2/3$, so $v\ge4a/(4-3a)^2$. With $z'=4vy(1-ay)$ one has $M=1-z'$. For $z'<1$, $-\log(1-z')\ge2z'/(2-z')$ with natural logarithm. Hence $-\log M\ge 4vy(1-2y/5)$ follows if
$$
 a-2/5\le 2v(1-ay)(1-2y/5).
$$
The right side is at least $24a(1-a)/(5(4-3a)^2)$. After clearing the positive denominator the difference has numerator $(2-3a)(15a^2-28a+16)\ge0$. The cases $M=0$ and $v=0$ are immediate. Multiplication gives the modulus bound.

For the argument, on $0\le x\le7/5$ one has $0\le y\le21/50$ and $M>0$ by [S, lines 347–360](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L347-L360). Differentiating gives
$$
 (\arg\psi)'=\frac{2dy(2v-\beta-8cy)}{M}.
$$
The replay certifies the polynomial inequality
$$
 100((1-\beta)^2-4c)(2v-\beta-8cy)^2
 \le121(1+y/3)^2v^2M^2 .
$$
Use $x^2\ge4y(1+y/3)$ from $\arcsin w\ge w+w^3/6$. Thus $|(\arg\psi)'|\le11vx^2/20$. Integrate and sum over factors.

The polynomial check uses two unit cubes with coordinates $u,h,w$. Take $y=21w/50$. On the first take $\beta=u/3$, $c=\beta^2h$ and cancel $\beta^2$. On the second take $1-\beta=2u/3$, $c=(1-\beta)^2h/4$ and cancel $(1-\beta)^2$. The cancelled endpoint cases follow by continuity. These cubes cover the domain because $c\le\min(\beta^2,(1-\beta)^2/4)$. The replay checks nonnegativity of the difference using Bernstein coefficients of degrees $(6,4,6)$, on five boxes and one box respectively.

### Cancelling a first moment

Return to the joint projection of all isolated triples and pairs. Set
$$
 q'=\sum_i B_i,\qquad \mu=\sum_i i(B_i-q'P_i),\qquad
 C_i=B_i-q'P_i+|\mu|(P_{i+\sigma}-P_i)
$$
with $\sigma=1$ for $\mu\ge0$ and $-1$ otherwise. Keep the exterior terms at ranks $-1$ and $2t+b+1$. Since $\sum_i P_{i+\sigma}F_{j-i}\le\pi_*$,
$$
 \pi_*Q\ge q'\pi_*+\sum_i C_iF_{j-i}.
$$
Both the sum and the first moment of $C$ vanish. Therefore
$$
 \sum_i C_i X^{i+1}=(1-X)^2D(X).
$$
Put $U=\sum_l |D_l|$ for its coefficient norm. We may always use $k=0$ below. For certain profiles the replay certifies a stronger inequality for an integer $1\le k\le20$,
$$
 |D(e^{ix})|\le U(1-y/2)^k .
$$
To verify it, square both sides and use $\cos(lx)=T_l(1-2y)$ for the Chebyshev polynomial. The squared left side is $\sum_i D_i^2+2\sum_{l\ge1}T_l(1-2y)\sum_i D_i D_{i+l}$. Check the difference on $0\le y\le1$ by Bernstein coefficients. Starting at $\min(20,t+b)$, a failed check merely decreases $k$.

Write $V_E$ for the exterior variance. By Fourier inversion the magnitude of the convolution error is at most the integral of the absolute product of the two transforms, divided by $2\pi$ on $[-\pi,\pi]$. Use $|1-e^{ix}|^2=4y$, the exterior modulus bound, and $(1-y/2)^k\le\exp(-kK(y)/4)$. This gives
$$
 \pi_*Q\ge q'\pi_*-U I(V_E+k/4),\qquad
 I(a)=\pi^{-1}\int_0^\pi 4y e^{-aK(y)}\,dx .
$$
This estimate works for any of the six values of $L$. It uses no prior information about the exterior mean or where its own mode lies.

### Exact arithmetic

For the general mode bound, add an independent Bernoulli bit making the mean integral. This cannot increase the maximum atom. By the new variance bound and the isolated block calculation in [S, lines 305–309](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L305-L309) the new variance $V$ satisfies
$$
 V\le V_E+.205t+.097b+1/4,\qquad
 V_E\le .1573a,
$$
where $a$ is the number of exterior labels and $pr=.15727975$. At $V\le3$ use $\pi_*\ge1/\sqrt{37}>.163$ from the density bound of B §3. Otherwise take $(B-1)/32\le V\le W=B/32$. The mass at the augmented integer mean is $\pi^{-1}\int_0^\pi\Re\Phi(x)\,dx$.

The mesh has width $1/1024$. Use upper and lower bounds $y_+,y_-$ for $y$ given by the degree-six Taylor upper bound for $(1-\cos x)/2$ at the right endpoint, capped by one, and the degree-twelve lower bound at the left endpoint. The upper polynomial is increasing up to the final mesh point. Use $K(y_-)$ for the exponent since $K$ is increasing. For right endpoint $x\le7/5$ put $z=11Wx^3/60$. When $z\le1.56$ use the lower bound
$$
 (1-4y_+/3)^{3W/2}(1-z^2/2+z^4/24-z^6/720)
$$
by the central modulus estimate of S and the positive cosine minorant. For $z>1.56$ subtract at most
$$
 \min(1,z-1.56)\exp(-(B-1)K(y_-)/32).
$$
This follows from $\pi/2>1.56$ and the unit Lipschitz bound for cosine. If $x>7/5$ use the full negative modulus. Extending the mesh through $22/7$ adds only negative contributions. Multiply the positive integral lower bound by $7/22$. For $I(a)$ use $4y_+\exp(-aK(y_-))$ and multiply the upper integral by $50/157$.

All fixed-point calculations use scale $2^{52}$. Six downward-rounded square roots and a cube give the central base to exponent $3/64$. Successive downward products give exponent $3B/64$. The phase and its square round up. For the exponential step $e^{-h}$ with $h=K(y_-)/32$ use $(1+h/2^{20})^{-2^{20}}$ rounded up at the reciprocal and every square. Subsequent powers round up. The mode table takes the minimum over all smaller variance cells. In a profile needing the convolution bound enumerate $i=\lceil32V_E\rceil$ from zero through the ceiling of its upper limit. Use $i/32$ for the mode variance contribution and $\max(0,i-1)/32$ for the argument of the decreasing function $I$ before adding $k/4$.

For the polynomial checks, coefficients $a_i$ in the power basis give Bernstein coefficients $\sum_{i\le j}\binom ji a_i/\binom ni$ at degree $n$. Nonnegative coefficients suffice by nonnegativity of the basis functions on the unit interval. For several variables convert one coordinate at a time. Subdivision at one half uses successive pairwise averages of adjacent coefficients, retaining the left and right boundaries of the resulting triangle. The replay clears positive denominators, including the common power of two in each subdivision.

### Results

The four profile counts in each row indicate which comparison finished the check, in order of ordinary or previously known bound, slope, separate pair projection, and variance cells with the convolution estimate. The last column is the least certified product rounded down at scale $10^{12}$.

For the slope comparison use $L=1.05$ and the ordinary alternatives $Q_0$ and $.6$ for $t\le40$, or $Q_0$ and $(1-p/2)^b/2$ for larger $t$. The first-moment comparison still uses all six fixed choices. As elsewhere every successful alternative suffices independently.

| $m$ | $q$ | Profiles | Counts | Minimum scaled product |
|---|---|---|---|---|
| 74 | .1054 | 321 | 6, 89, 0, 226 | 105428574200 |
| 115 | .0777 | 549 | 119, 215, 4, 211 | 77761021676 |
| 144 | .055 | 696 | 582, 112, 2, 0 | 55020482663 |
| 173 | .039 | 840 | 787, 53, 0, 0 | 39014371510 |
| 231 | .027 | 1131 | 1131, 0, 0, 0 | 27723990042 |

For $D\ge81$ use the $2.90$ entry in [S, lines 145–172](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L145-L172). There are 120 pairs with $D\le80$, $22N>63D$ and $10N\le29D$. Direct substitution leaves only
$$
 \{(D,3D-1):8\le D\le10\}\ \cup \{(D,3D-2):15\le D\le20\}\ \cup \{(D,3D-3):27\le D\le30\}.
$$
The first three are known or follow from the finite replay. In particular $M(8,27)\ge24$ and $M(9,30)\ge27$ imply the assertions for $D=9,10$ by the second and then first transfers. For $15\le D\le19$ use the first transfer from $M(D-1,3D-3)\ge3D-5$. The next section supplies the four cases $27\le D\le30$.

## 6. A second parameter through $(30,87)$

For this extension alone use
$$
 p=.1937,\quad r=1-p,\qquad
 \sigma=.2735,\quad \ell=.02884,\quad \gamma=.389,\quad \chi=.11.
$$
Apply the induction in [S, lines 28–143](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L28-L143) on $N\le87$, $D\le30$, $N\le3D-3$ with constant $q=.0961$. The arithmetic conditions hold since $2p<1<2r$ and $8pr^2>1$, the last also ensuring $1/2<k<1$. The interlacing comparisons, pair and rank contractions, and count factorization are independent of $p$. This extension uses neither of B's numerical triple projection bounds (5) or (8a). Here are the remaining parameter checks.

**Upper responses.** In [B, §4](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L245-L301) retain the definition of $R$ with the new charges. We have $0<\ell<\chi<\sigma<1/2$, $\chi+\gamma<1/2$ and $\chi<\sigma-2\ell$. For a degree-two marked deletion, called a cut below, the respective upper bounds on $\Delta R$ in two triples, two pairs or a mixed cut are $2-\gamma$, $1+2\sigma$, $3/2+\sigma-2\ell$. Their maximum is $1.71582$. When at least three pending pairs arise, the last query before any contractions must be a cut. Its bound is $1.611$ by the two-triple limit and the $3/2$ mixed limit of [B, §7](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L530-L532). A two-negative action still has $\Delta R\le1+\ell$. A replacement, a single negative or a pair endpoint negative with marked mate is called a special action, with price-$U$ cost at most $b_0+1.5\alpha$.

A cost $x\alpha+yb_0$ earns a factor $2(4p)^x r^y$ in $\Lambda$. All upper responses earn at least one. The checks include $2(4p)^\chi r>1.415>\sqrt2$, verifying $b_0+\alpha\chi<1/2$. At the other price use $1-k<1/2$. The following further bounds are certified by raising to integer powers.

| Action | Factor at least |
|---|---|
| Special | 1.099 |
| Cut with $\Delta R\le1.611$ | 1.0273 |
| Cut with $\Delta R\le1.5$ | 1.0568 |
| Two negatives with $\Delta R\le\ell+.889$ | 1.0287 |
| Two negatives with $\Delta R\le\ell+.778$ | 1.0568 |

**Hitting probability.** Use [B, §5](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L303-L370), replacing its table entry $10^6 f_P$ by $794950$ and $G=1.007767$ by $1.00736$. The constants $1.071333,1.00736,1.025906$ are below $(4p)^{-z}$ for $z=\sigma,\ell,\chi$ respectively. The path and bridge allocations, conditional path-end probabilities, return estimates and all 282 and 44 main-triple products pass. One allowance changes. Each isolated star, a triple with three pendant single-edge paths, now contributes at least
$$
 2[2(1-r^2)]^3[1-(r/(1+r))^3](4p)^{-(3/2+\sigma)}>.9816 .
$$
Call their number $c$. Thus use the factor $.9816^c$ multiplying all estimates on $\pi_*Q$, including ordinary counts and projections. Conversely all neighboring charges of B remain unused by that product proof. A neighboring pair still present gives the additional factor $(4p)^{-\gamma}>1.10$.

### Tracking free ends and neighboring pairs

All factors below are available before the star allowance. Suppose there is no special action. Let $u,v$ count cuts and two-negative actions. Write $F$ in this local argument for the number of free ends on pair paths outside isolated pairs. Let $b$ denote the number of pending pairs at the stop. With $b>0$ a cut must have occurred. Indeed there are no pending pairs before a query. A positive addition cannot create one, since two free positions in a two-position query are answered negatively. Two negatives leave strictly positive gap, as neither raises the mode. They create at most one pending pair, since the first shrink creates none. That pair would have to be contracted before a mode stop, leaving none.

We need the following consequences of B §4.

1. A two-pair cut has $\Delta R\le1.5$. Each of the two pieces can add a free end and gain at most $\sigma-\ell$ by shortening. A far triple newly earning $\sigma$ previously paid at least $\ell$. A disappearing piece can gain at most $\chi$. Two gains at a common triple require only one bound of $\sigma$. In particular $1+2(\sigma-\ell)<1.5$.
2. A mixed cut with $\Delta R>1.5$ deletes a triple with three arms and shortens a path to give a distinct three-arm triple the charge $\sigma$. Both triples previously paid at least $\ell$. Indeed at most one other arm of the deleted triple gives the bound $1+\sigma$, and disappearance of the path gives at most $1+\chi$. Only shortening an arm at the far triple can raise the bound above $1.5$. The shortened arm is a pendant edge at that far triple.
3. A two-triple cut with $\Delta R>1.5$ destroys a neighboring pair. Conversely any cut destroying a particular neighboring pair has $\Delta R\le1.611$. For two triples or two pairs this is already established. A mixed cut deleting one of the neighbors via its arm has at most one other arm there. If an arm instead disappears at the far end the bound is $1+\chi$. While a neighboring pair persists its shared label and four arm positions have degree two. No degree-at-most-one response can remove any of its incident arm edges.
4. Of the operations other than cuts, only two negatives can increase $F$. In a positive pair addition any new free endpoint consumes an old one. A positive triple addition can only use existing free ends. In a two-negative response the first negative is free or the first shrink joins or extends paths, creating no new free end. The second shrink increases $F$ by at most one. Two remaining positions without incidence would give an isolated pair. If exactly one has no other incidence, this new end costs $1/2$ in $R$. When the mate extends a path no further positive charge is required. If the mate belongs to another triple, the pendant arm cannot make a return. It can give a three-arm charge of at most $\sigma$ or a new neighboring charge $\gamma$, since these require different numbers of arms. The first shrink costs at most $\ell$ except in B's mutual-neighbor case, in which the two shrinks together join the old arms and do not increase $F$. Thus each rise in $F$ earns at least $1.0287$. Unless a neighboring charge is created it earns at least $1.0568$.
5. A neighboring pair created by two negatives also earns at least $1.0287$. The ordinary first shrink joins paths or supplies a third arm and does not create neighboring status. In the second shrink with no new free end, a bridge between two labels on distinct triples can gain at most $2\max(\gamma,\sigma)=.778$, since no new return is possible. Two labels on one other triple make a one-edge return with possible gain at most $\ell+\gamma$. Extending an arm to a shared position gives at most $\chi+\gamma$. Joining two arms makes no new neighboring relation. B's mutual-neighbor case joins the old arms and has the same last property. The estimates apply to the total change by adding the ordinary first-shrink bound $\ell$.

For later use consider the creation of a neighboring pair by a positive addition. A new triple in such a pair uses two old free ends, and gains at most $\gamma+\chi$ for the relation and a possible return. A new pair joining labels of two triples without using a free end cannot profitably create the relation under the positive-addition rule. Any offset from upgrading an old return to three arms is at most $\chi-\ell$ per end, less in total than $\gamma$. If the new pair uses a free end to give a triple its second arm, then the loss of $1/2$ offsets $\gamma$ with at least $.111$ to spare, earning a factor of at least $1.0287$, unless this arm creates a return as well. Such a return has length at least two. If still intact when the two neighbors are deleted together it cannot expose a pending pair from either arm, since its remaining path has length at least two. The two other arm positions then give at most two pending pairs. To break it while keeping the neighboring pair requires a cut at an internal label of the path, hence a two-pair cut earning at least $1.0568$. Lengthening cannot change this conclusion. These are all ways to create a neighboring pair, since deleting clauses cannot create arms or shared positions.

### Three or four pending pairs

At $b\ge3$ the final query before contractions is a cut. If its $\Delta R\le1.5$ it earns $1.0568$. Otherwise the cut deletes two neighbors, since a mixed cut exposing at least three pairs has the $1.5$ bound of B §7. The neighboring pair either earned $1.0287$ when created or required a return-breaking cut as above. Combine with $1.0273$ at deletion for a factor above $1.056$.

If $u=1$, at least two of the $2b$ endpoints were already free before that cut. Only four positions at most can lose an incidence through the cut. Each newly exposed isolated pair was a pair already, so its previously free end counted towards $F$. Thus at least two previous two-negative actions increased $F$, giving at least $1.0287^2\cdot1.0273>1.085$ together with the cut. In particular $u+2v\ge5$.

Suppose $b=4$ and $u=2$. The final cut exposes four distinct isolated pairs and so deletes two neighboring triples with four distinct pendant edges. Thus $F\ge4$ just before it. If the first cut has $\Delta R\le1.5$, use $1.0568\cdot1.0273>1.085$. If it deletes neighbors, the formation of those neighbors before the first cut earned $1.0287$ or there was an earlier rise in $F$ earning that much. Indeed the only possible exception in a positive addition uses a free end. Thus use $1.0287\cdot1.0273^2>1.085$ for this case.

Otherwise the first cut is mixed with $\Delta R>1.5$. It can raise $F$ by at most three, one of them on a short pendant arm of the surviving three-arm triple receiving $\sigma$. Suppose at most one other action increased $F$. Attaining four then forces all three new ends and no decreases throughout the history before the final cut. The three-arm triple must persist, as every one of its positions has degree two and there is no intervening cut. Its pendant path must retain a free end. One may extend the path with a new free label but attaching its end to a triple or another path would lower $F$. That end is unavailable for the final deletion of two neighbors. This contradicts the need for all four ends there. Thus there are at least two additional increases in $F$ and the product again exceeds $1.085$. In every case with $b=4,u=2$, $v\ge1$ since $4\le R\le1.71582u+(1+\ell)v$.

### Before the first cut

We give a separate argument for $b\le2$. If a two-negative action before the first cut increases $F$ or makes a neighboring pair, the combined factor is at least $1.056$. Indeed an increase of $F$ without a neighboring relation already suffices. For a relation, its creation earns $1.0287$ and its eventual disappearance earns at least $1.0273$, or the surviving relation supplies the unused factor above from B §5. With no such action and no special action, $F$ is zero and no neighboring pair can arise before the first cut.

Suppose the combined factor is still below $1.056$. Before the first cut, every positive individual charge on a triple is $\ell$, from three arms with a long path or return, or from a two-arm return of length at least three. The number of charged triples is at most the number of contracted pending pairs when checked just before a query or a mode stop.

To prove the assertion start with zero charges. With $F=0$, positive additions cannot spend an existing charge. A new triple cannot have arms. Adding a third arm to a long return retains the charge $\ell$. The positive rule has $\Delta R\le0$, and cycles have only degree-two labels. Thus no new charge is available this way. For a two-negative action, the ordinary first shrink either joins paths, making at most one return of length at least three, or extends a path to give one new long third arm. The latter has length at least two. The mutual-neighbor case instead joins the old arms and yields a cycle or gain at most $\ell$, the latter already earning $1.0568$. In the ordinary second shrink, unless the result is a new cycle or isolated pair, the bound $.778$ above applies. This includes joining two arms with gain at most $\ell$ and all cases without a new free end. Thus the whole action would earn at least $1.0568$, contrary to assumption. A new cycle in that shrink uses up a return on the triple being shrunk, possibly the return just formed by the first shrink. Hence the number of charges cannot rise in that case. A new isolated pair allows a rise by at most one, and must be contracted before any subsequent query or mode stop. This proves the induction.

If the first cut occurs, a change $\Delta R\le1.5$ suffices. Otherwise it must be mixed, and the two distinct previously charged triples of item 2 require at least two earlier two-negative actions and two contractions. Including this cut, at least seven labels and three marks have been removed after the initial pair contraction. With $F=0$ just before this mixed cut, its shortened arm cannot give a pending pair and the two other positions of its deleted triple can expose at most one between them. Therefore $b=2$ requires another cut and hence at least eight removed labels and four removed marks.

### The case without cuts

In the remaining case above we have $b=0$, $F=0$, and the stated restrictions on individual charges. In particular there are no pendant edges and no isolated stars. We show that the component products of B §5 give an additional factor $1.04$ except in a simple case calculated directly.

If a main triple remains in that argument, take the first one. There are no early triples since there are no pendant edges. With no return, its slots are among $0,N,B,2,3,5$ and cannot be $000$. Every such product exceeds $1.04$ except $002$, which exceeds $1.033$. For a return use the same choices of third slot. A return of length two with third slot $0$ or $N$ is excluded by the restrictions on charges. All other products exceed $1.04$ except that length two with third slot $2$ gives over $1.033$. In either exception the two-edge path is a bridge to a distinct main triple with a slot $2$. All such products, including returns, exceed $1.021$. Their product with $1.033$ exceeds $1.04$. The replay checks these comparisons in the same loops as B's product bounds.

If no main triple remains, the exterior consists only of free labels and cycles of pairs. Indeed each retained bare leaf would require a main triple and any path unattached to triples would have free ends. For a cycle of length $i\ge2$, write $C_i$ for its hit probability times $2^i$. The transfer matrix
$$
 \begin{pmatrix}0&2p\\2r&2p\end{pmatrix}
$$
forbids consecutive zeros. Its $i$th power has trace $C_i$ by summing the weights of closed words. Thus $C_0=2,C_1=2p$ and $C_i=2pC_{i-1}+4prC_{i-2}$. Including the cycle charge, $C_i/(4p)>1.04$ except that $i=3$ gives over $1.012$. Check $2\le i\le5$ and use $2p+4pr>1$ thereafter. Also $1.012^4>1.04$. The only remaining exterior has at most three triangle cycles and some free labels. The direct check below handles it.

### Savings table and variance

Write $(s,x,f)$ for at least $s$ removed labels and $x$ removed marks since the initial pair contraction, with combined factor at least $f$ before star allowances. Apart from the direct check, the arguments above give one applicable row below. Include $(0,0,1.099)$ for every $b>0$ if a special action occurs. For $b=2$ we use that a single cut with no two-negative response cannot create two pending pairs from the initial zero charge, since $R\le1.71582$ in that case.

| $b$ | $(s,x,f)$ |
|---|---|
| 0 | $(0,0,1.04),(7,3,1)$ |
| 1 | $(1,1,1.056),(7,3,1)$ |
| 2 | $(2,1,1.056),(8,4,1)$ |
| 3 | $(2,2,1.056),(5,1,1.085)$ |
| 4 | $(3,3,1.056),(4,1,1.085)$ |

The replay verifies the two tangent estimates from S at the same tangent points, plus the pair, mixed and clean triple inequalities above. Replace $.4194$ by $.4187$ for the clean triple variance, retaining $.4187+2(.181)<5pr$. Thus the sharp variance proof gives $pr$ per label at this parameter as well. The isolated triple and pair variance bounds become $.203$ and $.096$.

Each isolated star on six labels has minimum count three. Its excess polynomial is $(2+X)^3-1=7+12X+6X^2+X^3$ from the three hit pairs with the all-outer orientation excluded. Weight coefficient $i$ by $(p/r)^i$ and normalize to get its law. Its variance is below $.3042$. For each $(t,b,s,x)$ consider all $c,a\ge0$ with
$$
 3t+2b+6c+a\le86-s.
$$
Retain the isolated triples, pairs and stars, and remove all remaining exterior clauses. As in the earlier least-mode argument this cannot raise the least mode. Thus the least mode of the sum of these blocks and $a$ free bits must be at most $29-x$. For each $c$ surviving this check take the largest allowed $a$. The exterior variance, including stars, is bounded by $pr a+.3042c$. Use the largest resulting ceiling $\lceil32(pr a+.3042c)\rceil$ as the last variance cell. In cell $i$ pay the factor $.9816^c$ with the largest $c$ whose ceiling is at least $i$. For checks without cells use the largest $c$ overall.

### Rank weights with distinct choices for the two children

At $t\ge2$ let $H,M$ be two already proved weight polynomials at $t-1$ and $K$ one at $t-2$. For $1\le L\le4/3$, use the coefficientwise minimum
$$
 \min\{LGH,\ L(G-R)H+(2-L)[2(1+X)M-X^{2t-1}],\ 2(G^2-R^2)K\}
$$
and reset the top coefficient to one. Here $R=2+X$ in the polynomial notation only. As in Section 3 use the same induction with an upward-closed exterior on the active labels, deleting fixed zeros after a miss. This condition holds for positive clauses and is preserved by all releases and restrictions used here. When a miss leaves an isolated positive pair and a remaining zero, the residual family has at least two inputs. One can swap orientations, or if both ends are marked move one mark to an active exterior zero. This justifies contraction in the nonsaturated case. For the test touching one label of one triple multiply the hit sum by $L$ using $H$, and the contracted miss sum by $2(2-L)$ using $M$. In the no-zero case use $2-L$ for the singleton, accounting for the subtraction. The total budget is $L2^{h-1}+(2-L)2^{h-1}=2^h$. A test touching two labels in one triple uses $H$ and the first term, and two distinct triples use $K$ and the third term.

The replay uses $K$ from the fixed $1.05$ recurrence. Start each list at $t=0,1$ with the usual sole choice. Form candidates from every ordered pair $H,M$ on the previous list and $L=j/100$ for $101\le j\le110$. For each of the following twelve linear objectives retain a maximizing row, breaking ties in increasing $j$, then previous list order for $H$, then for $M$, and removing duplicates in order of first appearance.
$$
 \sum_i A_t(i)(k/20)^i\quad(2\le k\le6),\qquad
 \sum_i A_t(i)2^{-i(i-2\lfloor(t+2)/5\rfloor-j+2)}
 \quad(-4\le j\le2).
$$
These choices only select valid polynomials. No optimality statement is needed. At a profile try the resulting list and the six fixed weights for both slope and convolution. For the latter comparison the script additionally rounds positive factors $q',\pi_*$ down, and error factors $U,I$ up, at scale $2^{52}$.

For the direct check with $t$ isolated triples, $z\le3$ triangle cycles and $a$ free labels, let $E$ be the law of the sum of $a$ Bernoulli $p$ variables and $z$ Bernoulli variables of parameter $p/(3r+p)$. Each triangle cycle has two marks plus its indicated bit. For $3t+3z+a\le86$ calculate the least mode $j$ of $P*E$ and keep $j+t+2z\le29$. Use the largest $(1.012)^z\sum_i B_iE_{j-i}$ over the rank choices. The 4,357 possibilities have minimum above $.09833955$.

The general check at $m=86$ covers 307 profiles with method counts $0,40,0,267$. Its least product is above $.09614820525$ at $(t,b,s)=(17,4,4)$. This exceeds $.0961$, while $T(D,3D-3)\le T(30,87)<.096064$ for $27\le D\le30$. The four cases follow.

### The ratio 2.91 from 34 marks onward

Under the same assumptions as the $29/10$ argument, one has
$$
 D\ge34,\quad D<N,\quad 100N\le291D
 \quad\Longrightarrow\quad M(D,N)=N-1.
$$
Only the endpoint checks and parameter choices change. The following computations use the same proof, with $m$ bounding the number of labels after the first contraction.

For $51\le D\le100$ use the original $p=.1955$ and the bands below. The first three keep the original savings cases, the single slope choice $L=1.05$ and all six fixed choices in the first-moment comparison.

| $m$ | $q$ | Profiles | Counts | Minimum product scaled by $10^{12}$ and rounded down |
|---|---|---|---|---|
| 159 | .058 | 771 | 297, 447, 17, 10 | 58045715667 |
| 191 | .0412 | 930 | 753, 177, 0, 0 | 41219415627 |
| 223 | .0293 | 1089 | 1074, 15, 0, 0 | 29328719754 |
| 290 | .0208 | | | |

For the last band, if $t\le40$ the density bound and B (8a) give
$$
 \pi_*Q\ge .6/\sqrt{1+12(.1573)290}>.0208.
$$
If $t\ge41$, the variance after augmentation is at most
$$
 .1573(290-3\cdot41)+.205\cdot41+.25=34.9241.
$$
Indeed $.205<3(.1573)$ and $.097<2(.1573)$. The Fourier table at $\lceil32(34.9241)\rceil$ times $(1-p/2)^4/2$ is above $.02207754$, using B (5), (8) and (9) as before. Use the first applicable band throughout the induction. At $N=\lfloor291D/100\rfloor$ each of the 50 starting cases has $N\le3D-3$ and $T(D,N)<q$. For $101\le D\le157$ the same endpoints pass S's proposition with $q=(1-p/2)^4/(2\sqrt{1+2.172(N-1)})$. For $D\ge158$ use the 2.93 row of S's table.

For $34\le D\le50$ the new cases beyond $29/10$ are $(41,119),(42,122),(43,125),(44,128)$. Use $p=.1937$ on $D\le44$, $N\le128$, $N\le3D-3$ with $q=.06608$. Keep the second parameter's original savings cases. Replace the surviving mark bound by $43-x$ and the label bound by $127-s$. Use the single fixed $L=1.05$ for both comparisons and for the direct check. The 468 general profiles have counts $10,77,0,381$, with least product above $.06614975887$ at $(t,b,s)=(26,2,8)$. The direct check now takes $3t+3z+a\le127$ and $j+t+2z\le43$. Its 9,736 profiles have minimum above $.06899075938$ at $(t,z,a,j)=(30,0,37,13)$. The largest of the four required $T(D,N)$ is $T(44,128)<.066072$, which proves the claim.

## 7. Exact replay for the uniform bound

Save the next block as `ratio.py` and run `python3 -I ratio.py` with Python 3.10 or later. It uses only the standard library. The script checks the numerical and polynomial comparisons in Sections 5–6. The structural arguments and cited lemmas require mathematical review.

<details>
<summary>Uniform bound arithmetic <code>ratio.py</code></summary>

```python
"""Exact Fourier and projection checks for the 2.90 and 2.91 bounds."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as F
from functools import cache
from math import comb, factorial, isqrt, lcm
from itertools import product

def ceil(x):
    return -(-x.numerator//x.denominator)

def nonneg(coeff,n,depth=0):
    # Bernstein coefficients supplied at a common positive scale.
    if min(coeff)>=0:return 1
    if depth>=10:return 0
    left=[];right=[]
    for i in range(n+1):
        left.append(coeff[0]<<(n-i))
        right.append(coeff[-1]<<(n-i))
        coeff=[x+y for x,y in zip(coeff,coeff[1:])]
    return nonneg(left,n,depth+1) and nonneg(right[::-1],n,depth+1)

def bern(a):
    n=len(a)-1
    k=lcm(*(comb(n,i) for i in range(n+1)))
    scaled=[x*(k//comb(n,i)) for i,x in enumerate(a)]
    return [sum(comb(t,i)*scaled[i] for i in range(t+1)) for t in range(n+1)]

def phase_lemma():
    # A polynomial in b, h, s, represented by its sparse rational coefficients.
    class Poly(dict):
        @staticmethod
        def cast(a):
            return a if isinstance(a,Poly) else Poly({(0,0,0):a})
        def __add__(a,b):
            out=Poly(a)
            for k,v in Poly.cast(b).items():out[k]=out.get(k,0)+v
            return out
        __radd__=__add__
        def __mul__(a,b):
            out=Poly()
            for k,v in a.items():
                for l,w in Poly.cast(b).items():
                    t=tuple(i+j for i,j in zip(k,l))
                    out[t]=out.get(t,0)+v*w
            return out
        __rmul__=__mul__
        def __sub__(a,b):return a+(-1)*b
        def __rsub__(a,b):return b+(-1)*a
        def __pow__(a,n):
            out=Poly.cast(1)
            for _ in range(n):out=out*a
            return out
    u=Poly({(1,0,0):1})
    h=Poly({(0,1,0):1})
    s=Poly({(0,0,1):F(21,50)})
    assert F(7,5)**2/4-F(7,5)**4/48+F(7,5)**6/1440<F(21,50)
    def verify(a):
        shape=tuple(max(k[i] for k in a) for i in range(3))
        keys=list(product(*(range(n+1) for n in shape)))
        denom=lcm(*(F(v).denominator for v in a.values()))
        t={k:int(v*denom) for k,v in a.items()}
        def lines(j):
            for k in keys:
                if k[j]==0:yield [k[:j]+(i,)+k[j+1:] for i in range(shape[j]+1)]
        for j in range(3):
            for row in lines(j):
                t.update(zip(row,bern([t.get(k,0) for k in row])))
        def go(t,depth):
            if min(t.values())>=0:return 1
            assert depth<30
            j=depth%3
            l={};r={}
            for row in lines(j):
                p=[t[k] for k in row]
                for i in range(len(row)):
                    l[row[i]]=p[0]<<(len(p)-1)
                    r[row[-1-i]]=p[-1]<<(len(p)-1)
                    p=[x+y for x,y in zip(p,p[1:])]
            return go(l,depth+1)+go(r,depth+1)
        print('phase',shape,go(t,0))
    for case in (0,1):
        if not case:
            b=F(1,3)*u
            g=b
            c=b*b*h
            V=1-b+4*b*h
            num=((1-b)**2-4*c)*(2*V-1-8*b*h*s)**2
        else:
            g=F(2,3)*u
            b=1-g
            c=F(1,4)*g*g*h
            V=b+g*h
            num=(1-h)*(2*g*V-b-8*c*s)**2
        mod=1-4*g*V*s+16*c*s*s
        verify(121*(1+F(1,3)*s)**2*V**2*mod**2-100*num)

p=F(391,2000)
r=1-p
S=1<<52
A=32
H=1024
BMAX=1220
def exp_hi(y):
    k=1<<20
    q=ceil(S*k/(k+y))
    for _ in range(20):q=(q*q-1)//S+1
    return q
def tables():
    mass=[0]*(BMAX+1)
    err=[0]*(BMAX+1)
    threshold=156*S//100
    low=3*A
    assert F('.163')**2*F('37')<1
    for i in range(1,ceil(F(22,7)*H)+1):
        x=F(i,H)
        x0=x-1/F(H)
        hi=min(F(1),x*x/4-x**4/48+x**6/1440)
        lo=sum((-1)**(j+1)*x0**(2*j)/factorial(2*j) for j in range(1,7))/2
        assert 0<=lo<=hi<=1
        step=exp_hi(2*lo*(1-F(2,5)*lo)/A)
        upper=ceil(4*S*hi)
        start=(x<=F(7,5))
        if start:
            zstep=ceil(F(11,60)*x**3*S/A)
            root=int(S*(1-4*hi/3))
            for _ in range(6):root=isqrt(root*S)
            unit=root**3//S**2
        e=S
        c=S
        err[0]+=upper
        for B in range(1,BMAX+1):
            if start:c=c*unit//S
            if B>low:
                if start and B*zstep<=threshold:
                    z2=((B*zstep)**2+S-1)//S
                    num=720*S**3-360*z2*S*S+30*z2**2*S-z2**3
                    assert num>0
                    mass[B]+=num*c//(720*S**3)
                else:
                    penalty=min(S,B*zstep-threshold) if start else S
                    mass[B]-=(penalty*e+S-1)//S
            e=(e*step+S-1)//S
            err[B]+=(upper*e+S-1)//S
    for i in range(BMAX+1):
        err[i]=F(50*err[i],157*S*H)
        if i<=low:mass[i]=F('.163')
        else:
            assert mass[i]>0
            mass[i]=min(mass[i-1],F(7*mass[i],22*S*H))
    return mass,err

def conv(x,y):
    out=[F(0)]*(len(x)+len(y)-1)
    for i,a in enumerate(x):
        for j,b in enumerate(y): out[i+j]+=a*b
    return out
@cache
def law(t,b,L):
    assert 1<=L<=F(4,3)
    z=2/L-1
    g=[3*r*r,3*p*r,p*p]
    h=[(1+2*z)*r*r,(2+2*z)*p*r,p*p]
    G=[2*p*a for a in g]
    H=[2*p*a for a in h]
    R=[4*p*r*r,2*p*p*r,F(0)]
    U=[2*(x-y) for x,y in zip(conv(G,G),conv(R,R))]
    P=B=[F(1)]
    for i in range(t):
        P=conv(P,[a/sum(g) for a in g])
        if not i:new=G[:]
        else:
            first=conv(B,G)
            second=conv(B,H)
            second[-2]-=z*B[-1]*2*p*p*r
            third=conv(previous,U)
            new=[min(L*x,L*y,z0) for x,y,z0 in zip(first,second,third)]
            assert new[-1]>=(2*p**3)**(i+1)
            new[-1]=(2*p**3)**(i+1)
        assert min(new)>0 and new[-1]==(2*p**3)**(i+1)
        previous,B=B,new
    for i in range(b):
        P=conv(P,[2*r/(2-p),p/(2-p)])
        B=conv(B,[r,p])
    assert len(P)==len(B) and sum(P)==1 and min(P)>0
    return P,B
def base(t,b):
    return (2*(1-r**3))**t*(1-p/2)**b
def times(a,b):
    out=[0]*(len(a)+len(b)-1)
    for j,v in enumerate(b):
        for i,u in enumerate(a):
            out[i+j]+=v*u
    return out

@cache
def policies(t):
    # Denominator 100**t. Keep static 105/100 plus five selected mixed policies.
    if t<2:
        z=(1,) if t==0 else (300,300,100)
        return z,[z]
    upper,rows=policies(t-1)
    block=times([100000,280000,280000,120000,20000],policies(t-2)[0])
    scale=100**t
    def candidate(j,a,b):
        high=times([3,3,1],a)
        forced=times([1,2,1],a)
        low=times([2,2],b)+[0]
        low[-2]-=scale//100
        row=[min(j*h,j*f+(200-j)*l,k) for h,f,l,k in zip(high,forced,low,block)]
        assert row[-1]>=scale and min(row)>0
        row[-1]=scale
        return tuple(row)
    choices=[candidate(j,a,b)for j in range(101,111)for a in rows for b in rows]
    def key(row,v):
        acc=0
        for i,c in enumerate(row[::-1]):
            acc=acc*v+20**i*c
        return acc
    best=[max(choices,key=lambda a:key(a,v))for v in range(2,7)]
    for j in range(-4,3):
        exponent=[i*(i-2*((t+2)//5)-j+2) for i in range(2*t+1)]
        weights=[2**(max(exponent)-z)for z in exponent]
        best.append(max(choices,key=lambda a:sum(u*v for u,v in zip(a,weights))))
    return candidate(105,upper,upper),list(dict.fromkeys(best))

@cache
def weighted(t,b,L):
    if isinstance(L,F):
        return law(t,b,L)
    P=law(t,b,F('1.05'))[0]
    B=policies(t)[1][L]
    for _ in range(b):
        B=times(B,[1,1])
    w=(2*p/100)**t*r**(2*t+b)
    return P,[v*w*(p/r)**i for i,v in enumerate(B)]

single_weight=False
def variants(t):
    if single_weight:
        return [F(21,20)]
    return [F(j,100) for j in range(105,111)]+list(range(len(policies(t)[1])))

@cache
def slope(t,b):
    ans=ordinary(t,b)
    for choice in variants(t) if tilt else [F('1.05')]:
        P,B=weighted(t,b,choice)
        denP=lcm(*(v.denominator for v in P))
        denB=lcm(*(v.denominator for v in B))
        a=[int(v*denP)for v in P]+[0]
        c=[int(v*denB)for v in B]
        u=max(a)
        for i in range(len(P)-1):
            d=a[i+1]**2-a[i]*a[i+2]
            z=a[i]*c[i+1]-a[i+1]*c[i]
            if d<=0 or z<0:continue
            w=a[i+1]*c[i+1]-a[i+2]*c[i]
            e=sum(max(0,w*v-z*q-d*y)for v,q,y in zip(a,a[1:],c))
            ans=max(ans,F(((w-z)*u-e)*denP,d*u*denB))
    return ans
def pairboost(b):
    a=F('.86') if b==4 else F('.91')
    l=b*p/(2*r)
    R=1/a-l
    L=(1-a)/(a*l)
    assert 0<R<1 and 0<L<1
    return 2-a,(2*r/(2-p))**b/(1+R/(1-R)+L/(1-L))
tilted={
0:[(0,0,'1.04'),(7,3,1)],
1:[(0,0,'1.099'),(1,1,'1.056'),(7,3,1)],
2:[(0,0,'1.099'),(2,1,'1.056'),(8,4,1)],
3:[(0,0,'1.099'),(2,2,'1.056'),(5,1,'1.085')],
4:[(0,0,'1.099'),(3,3,'1.056'),(4,1,'1.085')]}
original={0:[(0,1)],1:[(0,'1.1'),(1,'1.016'),(2,'1.003')],2:[(0,'1.1'),(2,'1.033'),(3,'1.020'),(4,'1.007')],3:[(0,'1.1'),(2,'1.046'),(5,'1.036')],4:[(0,'1.1'),(3,'1.064'),(4,'1.049'),(7,'1.039')]}
def ordinary(t,b):
    if tilt:return base(t,b)
    return max(base(t,b),F('.6') if t<=40 else (1-p/2)**b/2)
def normbound(d,k):
    # The squared norm of the residual in y=sin^2(x/2).
    den=lcm(*(x.denominator for x in d))
    u=[int(x*den) for x in d]
    n=max(len(u)-1,2*k)
    a=[0]*(n+1)
    t0=[1]+[0]*n
    t1=[1,-2]+[0]*(n-1)
    for i in range(len(u)):
        dot=sum(x*y for x,y in zip(u,u[i:]))*(2 if i else 1)
        for j in range(n+1):a[j]+=t0[j]*dot
        t0,t1=t1,[2*t1[j]-(4*t1[j-1] if j else 0)-t0[j] for j in range(n+1)]
    c=sum(abs(x) for x in u)
    b=[comb(2*k,j)*(-1)**j*2**(2*k-j)*c*c if j<=2*k else 0 for j in range(n+1)]
    coeff=bern([x-4**k*y for x,y in zip(b,a)])
    return nonneg(coeff,n)

@cache
def residual(t,b,L):
    P,B=weighted(t,b,L)
    q=sum(B)
    c=[x-q*y for x,y in zip(B,P)]
    mu=sum(i*x for i,x in enumerate(c))
    val=[F(0)]*(len(c)+2)
    for i,x in enumerate(c):
        val[i+1]+=x-abs(mu)*P[i]
        val[i if mu>=0 else i+2]+=abs(mu)*P[i]
    for _ in range(2):
        for i in range(1,len(val)):val[i]+=val[i-1]
        assert val.pop()==0
    k=min(20,max(0,t+b))
    while k>0 and not normbound(val,k):k-=1
    return q,sum(abs(x) for x in val),k


def maxex(n,d,t,b,x,c=0):
    P=law(t,b,F(21,20))[0]
    scale=lcm(*(v.denominator for v in P))
    P=[int(v*scale)for v in P]
    a,h=p.numerator,r.numerator
    for _ in range(c):P=times(P,[7*h**3,12*h*h*a,6*h*a*a,a**3])
    k=-1
    for j in range(n-6*c+1):
        if P.index(max(P))+t+b+3*c>d-1-x:break
        k=j
        P=times(P,[r.numerator,p.numerator])
    return k

def test(m,target,mass,err,limit=30):
    rows=[]
    counts=[0,0,0,0]
    lower=[int(v*S)for v in mass]
    upper=[ceil(v*S)for v in err]
    for b in range(5):
        for t in range((m-2*b)//3+1):
            assert t<=77
            vt,vb=(F('.203'),F('.096')) if tilt else (F('.205'),F('.097'))
            delta=ceil(A*(vt*t+vb*b+F('.25')))
            deletions={(4,3):3,(4,4):2,(4,7):1,(3,2):2,(3,5):1}
            cases=tilted[b] if tilt else [(s,deletions.get((b,s),0),f) for s,f in original[b]]
            for sv,x,f0 in cases:
                n=m-sv-3*t-2*b
                if n<0:continue
                if tilt:
                    caps=[]
                    for c in range(n//6+1):
                        count=maxex(n,limit,t,b,x,c)
                        if count>=0:
                            caps.append((c,ceil(A*(p*r*count+F('.3042')*c))))
                    if not caps:continue
                else:
                    if m==74 and x:n=maxex(n,26,t,b,x)
                    if n<0:continue
                    caps=[(0,ceil(A*n*F('.1573')))]
                def stars(i):
                    return F('.9816')**max(c for c,h in caps if h>=i)
                factor=stars(0)
                cap=max(h for c,h in caps)
                f=F(f0)
                Q=ordinary(t,b)
                method=0
                if f*mass[cap+delta]*Q*factor<=target:
                    Q=slope(t,b)
                    method=1
                def proj(pi):
                    if b<3:return pi*Q
                    boost,p0=pairboost(b)
                    return max(pi*Q,min(boost*base(t,b)*pi,p0*Q))
                answer=mass[cap+delta]*Q*factor
                if f*answer<=target and b>=3:
                    answer=proj(mass[cap+delta])*factor
                    method=2
                if f*answer<=target:
                    lines=[residual(t,b,L) for L in (variants(t) if tilt else [F(j,100) for j in range(105,111)])]
                    rounded=[(int(q*S),ceil(norm*S),k)for q,norm,k in lines]
                    cells=[]
                    for i in range(cap+1):
                        pi=mass[i+delta]
                        z=max(q*lower[i+delta]-upper[max(0,i-1)+A*k//4]*norm for q,norm,k in rounded)
                        z=F(z,S*S)
                        cells.append(max(proj(pi),z)*(stars(i) if tilt else 1))
                    answer=min(cells)
                    method=3
                rows.append((answer*f,t,b,sv))
                counts[method]+=1
    val,t,b,sv=min(rows)
    print(m,len(rows),counts,int(val*10**12),(t,b,sv))
    assert val>target

bands=[(74,F('.1054')),(115,F('.0777')),(144,F('.055')),
       (173,F('.039')),(231,F('.027'))]
def threshold(d,n):
    return next(q for m,q in bands if n<=m+1 and (m>74 or d<=26))
def T(d,n):
    return (2*p)**d*(2*r)**(n-d)/(16*p)

from itertools import combinations_with_replacement as multisets
sigma=F('.2735');ell=F('.02884');gamma=F('.389');chi=F('.11')
def lower(c,x,y=0):
    n=x.denominator
    return (2*r**y)**n*(4*p)**x.numerator >= F(c)**n

def charge():
    assert 0<ell<chi<sigma<F('.5')
    assert chi+gamma<F('.5')
    assert chi<sigma-2*ell
    assert r>F('.5') and 8*p*r*r>1
    assert lower('1.0273',3-gamma)
    assert 1+2*(sigma-ell)<F('1.5')
    assert lower('1.0287',gamma-F('.5'))
    assert lower('1.0568',F('2.5'))
    assert lower('1.0287',1+ell-F('.111'),2)
    assert lower('1.0568',1+ell-F('.222'),2)
    assert F('1.0287')*F('1.0273')>F('1.056')
    assert F('1.0287')*F('1.0273')**2>F('1.085')
    assert F('1.0568')*F('1.0273')>F('1.085')
    assert F('1.1')**gamma.denominator*(4*p)**gamma.numerator<1
    assert lower('1',F('2.5')+sigma-2*ell)
    assert lower('1',2+2*sigma)
    assert lower('1.099',F('1.5'),1)
    assert lower('1',1+ell,2)
    assert lower('1.415',chi,1)
    assert lower('1.10',F('1.5'))

def variance():
    d=p/(1+r)
    for I,J,C,B,t in [(4,4,F('.181'),0,F('1.39')),(3,F('2.8'),F('.25'),F('.16')*r,F('1.72'))]:
        a=(C-B)*p*p
        b=J*p*r*d-2*C*r*r/t**3
        c=(2*C-B-1-I*d)*p*r+3*C*r*r/t**2
        assert a>0 and c-b*b/(4*a)>F('.0002')
    c=r/p
    A=1/(1+2*c*(1-r*r))
    assert A<F('.257') and A*(1-A)<F('.192')
    assert (1+2*d)**2/(4*(1+2*d+3*c*d))<F('.146')
    assert F('.25')-F('.16')*r*p/(p+r/(1+r))<F('.211')
    assert 2*p*(2+r)>1
    assert p/(r*(3-r*r))<F('.105')
    C=lambda t:(1+4*t)/(1+2*t)
    assert C(F('.105'))**2/4<F('.345')
    t=p/(3*r*(1-r*r))
    a=(1+2*t)/(1+r*(1+r)+t)
    assert a<C(t)/2 and C(t)*a-a*a<F('.4187')
    assert F('.4187')+2*F('.181')<5*p*r and F('.156')<p*r<F('.157')
    for k in [2,3]:
        var=(k*p*r+(k*p)**2)/(1-r**k)-(k*p/(1-r**k))**2
        assert var<(F('.203') if k==3 else F('.096'))
    vals=[v*(p/r)**j for j,v in enumerate([7,12,6,1])]
    u=sum(i*w for i,w in enumerate(vals))/sum(vals)
    assert sum(w*(i-u)**2 for i,w in enumerate(vals))/sum(vals)<F('.3042')

def local_products():
    # All numerical table entries from the original B proof, in millionths.
    codes='0NPBE234IJ5'
    f=dict(zip(codes,[F(i,10**6) for i in (1000000,951148,794950,812999,860238,946148,879999,890104,883658,886419,907157)]))
    q=dict(zip(codes,[F(i,10**6) for i in (806420,592956,446419,446419,629036,697531,557529,620728,557529,571418,648291)]))
    g1,g2,g3=map(F,('.071333','.00736','.025906'))
    g1+=1;g2+=1;g3+=1
    for g,s in [(g1,sigma),(g2,ell),(g3,chi)]:
        assert g**s.denominator*(4*p)**s.numerator<1
    v=[F(1),2*(1-r*r)]
    for i in range(2,6):v.append(2*p*v[-1]+4*p*r*v[-2])
    assert 2*p+4*p*r>1 and min(v[2:])>4*p and v[4]>v[5]
    S=2*v[1]**3*(1-(r/(1+r))**3)
    x=F('1.5')+sigma
    assert (S/F('.9816'))**x.denominator>(4*p)**x.numerator
    assert f['N']<=2*(1-r**3)
    for i,a,b in [(1,'B','E'),(2,'2','2'),(3,'3','4'),(3,'I','J'),(5,'5','5')]:
        assert f[a]*f[b]<=v[i]
    for i,a in [(1,'P'),(2,'2'),(3,'3'),(3,'I'),(5,'5')]:
        assert 4*p*f[a]**2<=v[i]**2
    d=lambda x:r*(1-x)/(1-r*x)
    D=lambda x:r*x/(p+r*x)
    low=D(1-r*r)
    assert q['0']>=r and q['N']>=low
    a=r;u=low;b=r;j=D(1-(r/(1+r))**2)
    for i in range(1,5):
        u,b=d(b),d(u)
        a=d(a);j=d(j)
        if i==1:assert a<=min(q['P'],q['B']) and b<=q['E']
        if i==2:assert b<=q['2']
        if i==3:assert a<=min(q['3'],q['I']) and b<=q['4'] and j<=q['J']
    m=F('.59')
    assert m<=u<=b<=q['5'] and d(q['5'])>=m and d(m)<=q['5']
    count=0
    for a,b,c in multisets(codes,3):
        if a+b+c in ('000','PPP','PP3','PP4'):continue
        g=1 if a in '0N' else g1 if all(x in 'PBE' for x in (a,b,c)) else g2
        val=2*g*f[a]*f[b]*f[c]*(1-q[a]*q[b]*q[c])
        assert val>1
        if all(x in '0NB235' for x in (a,b,c)):
            assert val>(F('1.033') if a+b+c=='002' else F('1.04'))
        if '2' in (a,b,c) and all(x in '0NBE2345' for x in (a,b,c)):
            assert val>F('1.021')
        count+=1
    assert count==282
    miss=F('.46')
    for i in [4,5]:assert 16*r*r*p*p*v[i-4]<miss*v[i]
    for i,y in [(1,0),(2,4*r*r*p/v[2]),(3,8*r*r*p*p/v[3]),(5,miss)]:
        for a in codes:
            g=g3 if i==2 and a in '0N' else g2
            val=2*g*v[i]*f[a]*(1-y*q[a])
            assert val>1
            if a=='2':assert val>F('1.021')
            if a in '0NB235' and (i!=2 or a not in '0N2'):assert val>F('1.04')
            if i==2 and a=='2':assert val>F('1.033')
    assert F('1.033')*F('1.021')>F('1.04')
    cycles=[F(2),2*p]
    for i in range(2,6):
        cycles.append(2*p*cycles[-1]+4*p*r*cycles[-2])
        assert cycles[i]>(4*p)*(F('1.012') if i==3 else F('1.04'))
    assert F('1.012')**4>F('1.04')
    print('table checks',count,44)
def primitive(a):
    den=lcm(*(x.denominator for x in a))
    return [int(v*den)for v in a],den
def dot(v,w,j):return sum(x*w[j-i] for i,x in enumerate(v)if 0<=j-i<len(w))
def special(m,d,target):
    vals=[]
    a,h=p.numerator,r.numerator
    for t in range(m//3+1):
        P=primitive(law(t,0,F('1.05'))[0])[0]
        rows=[primitive(weighted(t,0,k)[1]) for k in variants(t)]
        for c in range(4):
            ext=[1]
            for _ in range(c):ext=times(ext,[3*h,a])
            y=times(P,ext)
            for n in range(m-3*t-3*c+1):
                j=y.index(max(y))
                if j+t+2*c<=d-1:
                    cand=max(F(dot(u,ext,j),v*sum(ext))for u,v in rows)
                    vals.append((cand*F('1.012')**c,t,c,n,j))
                ext=times(ext,[h,a])
                y=times(y,[h,a])
    print('special',m,len(vals),int(min(vals)[0]*10**12),min(vals)[1:])
    assert min(vals)[0]>target

if __name__=='__main__':
    phase_lemma()
    mass,err=tables()
    tilt=False
    assert all(a[1]>=b[1] for a,b in zip(bands,bands[1:]))
    for m,q in bands:test(m,q,mass,err)
    extra=[(d,n) for d in range(1,81)
           for n in range(63*d//22+1,29*d//10+1)]
    print('additional pairs',len(extra))
    exc=[(d,n) for d,n in extra if n>3*d-3 or T(d,n)>=threshold(d,n)]
    print('outside original bands',exc)
    assert exc==[(d,3*d-i) for i,lo,hi in [(1,8,10),(2,15,20),(3,27,30)]
                 for d in range(lo,hi+1)]
    # Additional bands with N/D at most 2.91, D >= 51.
    more=[(159,F('.058')),(191,F('.0412')),(223,F('.0293')),(290,F('.0208'))]
    for m,q in more[:3]:
        test(m,q,mass,err)
    m,q=more[-1]
    v=F('.1573')
    q4=(1-p/2)**4/2
    assert F('.6')**2>q*q*(1+12*v*m)
    W=v*(m-3*41)+F('.205')*41+F('.25')
    assert F('.205')<3*v and F('.097')<2*v
    pi=mass[ceil(A*W)]
    assert q4*pi>F('.02207754')>q
    print('last band',m,W,int(q4*pi*10**12))
    for d in range(51,101):
        n=291*d//100
        q=next(z for m,z in more if n<=m+1)
        assert n<=3*d-3 and T(d,n)<q
    for d in range(101,158):
        n=291*d//100
        assert n<=3*d-3 and T(d,n)**2*(1+F('2.172')*(n-1))<q4**2
    tilt=True
    p=F(1937,10000)
    r=1-p
    for f in (law,weighted,slope,residual):f.cache_clear()
    charge()
    variance()
    local_products()
    q=F('.0961')
    special(86,30,q)
    test(86,q,mass,err)
    for d,n in [(27,78),(28,81),(29,84),(30,87)]:
        print(d,n,int(T(d,n)*10**12))
        assert n<=3*d-3 and T(d,n)<q

    # The four extra endpoints for 34 <= D <= 50.
    single_weight=True
    for f in (law,weighted,slope,residual):f.cache_clear()
    q=F('.06608')
    test(127,q,mass,err,limit=44)
    special(127,44,q)
    for d in range(34,51):
        n=291*d//100
        if n>29*d//10:
            print('extra',d,n,int(T(d,n)*10**12))
            assert d<=44 and n<=min(128,3*d-3) and T(d,n)<q
    print('All uniform-bound comparisons passed.')
```

</details>

## 8. A logarithmic error at the boundary

Use the notation and results of [Wu and Peng v2.0.0](https://doi.org/10.5281/zenodo.25121706), abbreviated WP. All logarithms are binary except $\ln$. Let $p$ be the root in $(0,1/2)$ of
$$
 8p^3-24p^2+25p-4=0.
$$
Put $a=-\log p$, $b=-\log(1-p)$, $k=(1-b)/(a-1)$ and $\beta=1-k$. For all $1\le g\le 2d$ we obtain
$$
 M(d,d+g)\ge
 \min\{d+g-1,\ \min(2d+\beta g,ad+bg)-32\log(2g+2)\}.
$$
In particular,
$$
 M(d,3d)\ge (a+2b)d-32\log(4d+2).
$$
This retains the leading constant $a+2b=2.989366031730137\ldots$ of [WP Theorem 1](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L80-L124), improving the error there from $O(\sqrt{d\log d})$ to $O(\log d)$. The proof is an extension of WP, independent of the small finite cases.

### The change to prescribed-excess counting

We use [WP's prescribed-excess construction](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L501-L848). Its marked components are $t$ isolated positive triples of type $T$ and $s$ isolated stars of type $S$, each a positive triple joined to three distinct outer labels by positive pairs. Write $N=t+s$, and let $m$ be the initial number of labels. Excess is the number of ones in these components beyond the compulsory $t+3s$. For a fixed exterior weight with $B_{\rm ext}$ exterior words and required excess $i$, we will prove the lower bound
$$
 \log B_{\rm ext}+L_{t,s}(i)-2\log(m+1)-150-38\max\{0,\ln(N/1195)\}. \tag{1}
$$
Here $N>0$. For $N=0$ ordinary exterior counting suffices. The transform $L$ uses the following smooth bonuses, which agree in value and first derivative with WP's at $p$.

For $z=q/(1-q)=2^y$ put
$$
 \begin{aligned}
 G_T(z)&=3+3z+z^2,& G_S(z)&=(2+z)^3-1,\\
 W_T(q)&=-\log(1-q/4)-(q-p)^2,&
 W_S(q)&=.2q(1-q)-.002-(q-p)^2,\\
 f_A(y)&=\log G_A(z)+W_A(q),&
 F(y)&=t f_T(y)+s f_S(y),\\
 L_{t,s}(i)&=\inf_y(F(y)-iy).
 \end{aligned}
$$
Both bonuses are bounded above by the corresponding WP bonuses everywhere, since $.18<p<.2$. Write $m_A(q)$ and $M_A(q)$ for the derivatives in $y$ of $\log G_A(z)$ and $f_A(y)$ respectively. Define $J(q)=tM_T(q)+sM_S(q)$, with inverse $\theta$ for $N>0$. In particular
$$
 m_T=\frac{3q-q^2}{3-3q+q^2},\qquad
 m_S=\frac{3q(2-q)^2}{7-9q+3q^2},\qquad
 M_A=m_A+(\ln 2)q(1-q)W'_A(q).
$$
Hereafter primes on functions of $q$ denote differentiation in $q$. The replay checks
$$
 1.24\le M_A'\le10,\quad |M_A''|\le\min(M_T',M_S')^3,\quad
 M_A(.027)\le m_A(.04),\quad M_A(.88)\ge m_A(.85).
$$
Also $M_A(0)=0$, $M_T(1)=2$, $M_S(1)=3$. Thus the two curvature estimates of [WP, lines 549–578](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L549-L578) hold unchanged, using the same derivative bounds. In particular the excess-dependent price at the minimizer is $q=\theta(i)$.

Retain the [auxiliary exterior law of WP, lines 671–818](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L671-L818). Each exterior word $e$ with completions prescribes excess $i=i(e)$. The tree must work on the full family with its positive clauses and fixed total, even when we privately condition the auxiliary law $P$. Keep track of
$$
 \mathcal L=H(P)+\mathbb E L_{t,s}(i),\quad
 V=\operatorname{Var}(i),\quad \Phi=2V/N.
$$
Use $\Phi=0$ when $N=0$. Initially $P$ is uniform on the exterior words at one fixed weight and $\Phi=0$. We will bound each loss in $\mathcal L$ after credit for tests, including the expected increase in $\Phi$.

### Private conditioning and terminal estimates

When $N\le1200$ stop. The ordinary-odds layer bound of WP costs $\log(m+1)$ plus at most $N/8\le150$ in bonuses. Indeed $W_S\le.048$ and the secant bound $-\log(1-q/4)\le q\log(4/3)\le.416q$ gives $W_T\le.416q-(q-p)^2<1/8$. For clarity, at ordinary odds giving integer mean $i$ the rank probabilities are log-concave. Interpolating their logarithms linearly shows that the mean-rank mass has logarithm at least the expected log mass, hence at least $-\log(m+1)$. Use limits at the endpoints. Evaluating the transform at those odds gives the stated loss, and uniform completions conditional on $e$ give the entropy lower bound.

For larger $N$ privately disclose which case holds for $q=\theta(i)$, namely $q\le.027$, $.027<q<.88$ or $q\ge.88$. The first and third cases are terminal with loss at most $\log(m+1)$. The terminal comparisons above put the ordinary odds in the region where the bonuses are nonpositive, just as in WP. In the middle case the support remains in this interval until some components are released. The entire expected entropy cost of these disclosures is at most $\log(2N_{\rm start}+1)\le\log(m+1)$, with $N_{\rm start}$ the initial component count. To see this, index flags by decreasing $N$, writing zero for every continuation or skipped index and the respective sign for a terminal tail. At most one flag is nonzero. At each index, histories reaching that disclosure already specify all earlier flags. On histories skipping the index its flag is determined. Thus the expected conditional entropy paid at this index is at most the entropy of its flag given the preceding flags. Sum by the chain rule. Private conditioning does not increase expected $\Phi$.

At an active node with $V>2N$, privately condition on $Z=\lfloor i/\sqrt{2N}\rfloor$. The old width exceeds $2\sqrt{2N}$, while each bin has width below $\sqrt{2N}$ and variance at most $N/2$. For $w=V/(2N)>1$, the standard-deviation triangle inequality gives $\sqrt{\operatorname{Var} Z}\le\sqrt w+1/2$. Adding independent uniform noise on an interval of length one gives differential entropy $H(Z)$ and variance $\operatorname{Var} Z+1/12$. The Gaussian entropy bound implies
$$
 H(Z)\le\tfrac12\log(42w)\le4w-1,
$$
where the last bound holds at one and by comparison of derivatives thereafter. The drop in $\Phi$ pays this cost. A split avoiding marked components simply conditions on the answer, paid for by its test and with no increase of expected $\Phi$. No new tail disclosure is needed for these steps at unchanged $N$.

### Active splits

Assume $N>1200$, $V\le2N$ and all prices $.027<q<.88$. For a splitting test meeting the components use the [WP release and spare rule](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L740-L817). Release $1\le j\le6$ touched components. If more than six are touched split privately on the tested positions of six, taking $\epsilon=1$ to allow the original full height on a private miss. Otherwise split on the actual answer and put $\epsilon=0$. Let $I$ indicate a miss, $x=\mathbb E I$, and let $C\le2j$ count one contraction per singly tested $T$ and two per $S$ tested only at one outer position.

Conditional on $e$, sample the $j$ released words independently with weights proportional to $z^{\rm excess}$ at $q=\theta(i(e))$. On a miss replace each of the $C$ pairs by an independent spare of probability $q$ of one as in WP. Let $B_0$ and $B$ denote the removed excess before and after these replacements. With $J_{\rm rel}=\sum_{\rm touched}M_A$ the remaining excess $i'=i-B$ differs from $J_{\rm rem}(q)=i-J_{\rm rel}(q)$ by at most $3j$. The latter is more than $3j$ from both endpoints since $.027(N-j)>3j$. This also holds with respect to completion feasibility before and during the replacements, using the same range of removed excesses. Thus the original contraction argument applies. The new minimizing price $q'$ satisfies
$$
 |q'-q|\le\frac{3j}{1.24(N-j)}\le .45\cdot.027.
$$
At every $w$ between these prices, $w(1-w)\ge.55q(1-q)$. Write $v=q(1-q)$ locally. Since the derivative of the remaining transform in excess is minus the minimizing log odds, the loss in evaluating it at the old price is bounded above by
$$
 \frac{(B-J_{\rm rel}(q))^2}{2(\ln2)\cdot1.24(N-j)\cdot.55v}. \tag{2}
$$

**Expected curvature.** The replay checks for $u_A=(\ln2)W_A'$ that
$$
 v m_A'\le .75,\qquad m_A'>0,\qquad m_A'+6v u_A^2\le6.3.
$$
The mean of one ordinary component is $m_A$ and its variance is $v m_A'$ by differentiation in log odds. Thus, conditional on $e$, independence and Cauchy–Schwarz give
$$
 \mathbb E[(B_0-J_{\rm rel}(q))^2\mid e]
 =v\sum m_A'+v^2(\sum u_A)^2\le 6.3jv.
$$
Conditional on $e$ and a miss the contracted pairs have independent weights $(1,1,z)$. Couple their double indicators and their replacements by independent uniforms per pair, using thresholds $q/(2-q)$ and $q$. The increases are independent Bernoulli variables, given a miss and $e$, with mean $\Delta(q)=q-q/(2-q)=v/(2-q)$. Since $\Delta\le v$, $\Delta^2\le v/8$, and $\Pr(I=1\mid e)\le(2/3)^j$ by WP's one-position bounds,
$$
 \mathbb E[(B-B_0)^2\mid e]
 \le 2jv(1+(2j-1)/8)(2/3)^j\le1.5jv.
$$
Here $\Delta^2\le v/8$ follows from $8q(1-q)\le(2-q)^2$. The conditional $L^2$ triangle inequality now bounds the expected numerator of (2) by $(\sqrt{6.3}+\sqrt{1.5})^2 jv<14jv$. The expected curvature loss is at most $15j/N$.

### Local entropy without a width restriction

As in [WP, lines 788–817](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L788-L817), put $\delta(q)=-\log(1-q/2)$. The expected child $\mathcal L$ plus the earned tests, less the old $\mathcal L$, is at least
$$
 1-H_2(x)+\mathbb E[I(C\delta(q)-\epsilon)]
 -\mathbb E\sum_{\rm touched} W_A(q)-15j/N . \tag{3}
$$
The calculation uses the entropy chain rule at each exterior word. The pair replacement gives $1+\log(1+z)-\log(2+z)=\delta(q)$ including the contraction credit. Only the expected curvature estimate has changed here.

For a lower bound on (3) keep $C_*\le j$ of the $C$ bonuses. For $j\ge2$ keep only the $h$ singly tested $T$'s. For $j=1$ keep one if any contraction is available. Set $\bar q=\mathbb E q$. Both $W_A$ are concave and $\delta$ is convex with $\delta'\le1.5$. Thus it suffices to use the bonuses $W_A(\bar q)$ and replace $\mathbb E[I\delta(q)]$ by $x\delta(\bar q)$ at cost at most $1.5|\operatorname{Cov}(I,q)|$ for each retained contraction.

Write $c=\operatorname{Cov}(i,I)$. Inverse differentiation gives $|\theta'|\le1/(1.24N)$ and $|\theta''|\le1/N^2$ by the derivative checks. Taylor expansion at $\mathbb E i$ and $|I-x|\le1$ give
$$
 |\operatorname{Cov}(I,q)|\le\frac{|c|}{1.24N}+\frac V{2N^2}.
$$
Also $\operatorname{Var}(q)\le V/(1.24N)^2$ by the Lipschitz bound.

Use [WP's local comparisons, lines 595–674](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L595-L674) at the single price $\bar q$. For $j=1$ and $C_*=1$ they hold for every $x$, since $1-H_2(x)+x\delta(\bar q)\ge-\log(1-\bar q/4)$ and this bounds either bonus from above. For all other cases put $\rho=1-q$, $\nu=\rho/(1+\rho)$ and use
$$
 n_1=\frac{\rho+\rho^2}{1+\rho+\rho^2},\quad
 n_2=\frac{\rho^2}{1+\rho+\rho^2},\quad
 o=\frac{\nu}{1-\nu^3},\quad
 l=\frac{\nu-\nu^3}{1-\nu^3}.
$$
Let $Q=n_2$ or $l$ for a single remaining case of type $T$ or $S$, respectively. For $j\ge2$ let $Q=n_1^h o^{j-h}$. WP's quadratic test at fixed price gives
$$
 2.88(y-1/2)^2+(C_*\delta(\bar q)-\epsilon)y
 \ge\sum_{\rm touched}W_A(\bar q)
 \quad (0\le y\le Q(\bar q)).
$$
Indeed the grid proof in WP bounds the same expression using a lower price endpoint and upper bounds on the original, larger bonuses.

We have $x\le\mathbb E Q(q)$ by conditional independence. The replay checks $Q''\le2.1j$. For products use $n_1,o\le2/3$, derivatives bounded by $1.01$ in absolute value and second derivatives bounded above by $.01$. Taylor's formula gives $x\le Q(\bar q)+1.05j\operatorname{Var}(q)$. The quadratic has derivative at least $-4$, so this costs at most $4.2j\operatorname{Var}(q)$. Since $1-H_2(x)\ge2.88(x-1/2)^2$, combining the errors and $V\le2N$ bounds the loss before curvature in (3) by
$$
 (1.21|c|+7)j/N. \tag{4}
$$

### Paying the local loss by conditional variance

The replacements give
$$
 \mathbb E[B\mid e]=\sum_{\rm touched}m_A(q)+C\Pr(I=1\mid e)\Delta(q).
$$
The replay checks that $m_T+\Delta$ and $m_S+2\Delta$ are increasing. Since each type contributes at most one or two contractions respectively, $\sum m_A(q)+Cy\Delta(q)$ is increasing for each fixed $y\in[0,1]$. At each $e$ compare its values at $q$ and $q_0=\theta(\mathbb E i)$, with $y=\Pr(I=1\mid e)$. Multiply the difference by $i-\mathbb E i$ and average. This gives
$$
 \operatorname{Cov}(i,B)\ge C\Delta(q_0)c\ge-2j(.172)|c|,
$$
since $\Delta(q)\le3-2\sqrt2<.172$.

Total variance, $m_A'\le6.3$ and $V\le2N$ give
$$
 \operatorname{Var}(B_0)\le .75j+(6.3j)^2\operatorname{Var}(q)\le1.01j.
$$
We proved $\mathbb E[(B-B_0)^2]\le.375j$. Thus $\operatorname{Var}B\le(\sqrt{1.01}+\sqrt{.375})^2j<2.63j$. For $c'=\operatorname{Cov}(B,I)$ this gives $|c'|\le.811\sqrt j$. Write $V'$ for the variance of $i'$ under the new exterior law in the indicated child. By total variance,
$$
 \mathbb E V'\le V+2.63j+4j(.172)|c|-4(c-c')^2.
$$
Indeed $i'=i-B$. For a nonconstant binary answer the variance of its conditional mean is $(c-c')^2/\operatorname{Var}I$. For a constant answer the subtracted term vanishes.

Since $\Phi=2V/N$ and $V\le2N$, adding (4) to $\mathbb E\Phi'-\Phi$ gives at most
$$
 \frac{(4+5.26+7)j+2.59j|c|-8(c-c')^2}{N-j}
 \le \frac{23j}{N}.
$$
Use $2.59j|c|-8(c-c')^2\le2.59j|c'|+2.59^2j^2/32$, $j\le6$ and $N/(N-j)\le1201/1195$. Including (2), the total per release is at most $38j/N$.

All accounting above can be applied by backward induction in the auxiliary argument. Each active release decreases $N$. Splits avoiding components decrease the available height. A tail disclosure leaves only one continuing class, to which the same disclosure is not repeated at fixed $N$. A variance partition forces the variance condition immediately. The potential telescopes from zero to a nonnegative terminal value. Along any branch with a release, the number of remaining components immediately after the last release is at least $1195$. Thus $\sum j/N\le\ln(N_{\rm start}/1195)$ by summing the successive log ratios. Together with the entropy of the terminal flags and the terminal estimates this proves (1).

### Counting at the shifted layer

The change of bonuses preserves $J(p)$ and both $W_A(p)$. Therefore the [stopping rule and overshoot of WP, lines 1279–1306](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1279-L1306) are unchanged. So is WP's product estimate at $p$. We will replace the loss in [WP, lines 1308–1389](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1308-L1389) by $31L_m$, where $L_m=\log(m+1)$.

If $N\le600$, the small-component calculation there gives $\log\pi_d\ge-L_m-.05N\log100$ and the mode bound $d<.82m$. The argument for these inequalities uses $N\le m/3$. Each dropped bonus is at most $.075$ at $p$. Including the pending-pair cost, the total loss is at most $1.64 L_m+.425N\le31L_m$. For the latter inequality use monotonicity of $N/\log(3N+1)$.

Now take $N>600$. Under WP's product law at $p$ conditioned on all positive clauses, let $P_i$ be the probability of component excess $i$, with mean $\mu$ and a mode $r_0$. The distribution is log-concave by WP's interlacing lemma. Its variance $V_0$ is below $.305N$ by the derivative checks. Put $j_0=j(H)$ for the total mode. For a positive integer $h$, log-concavity gives
$$
 P_i\le(P_{r_0+h}/P_{r_0})P_{i-h}\qquad(i\ge r_0+h).
$$
Multiplying by the exterior mass for total $j_0$ and summing compares this part of the mode with the mass at $j_0-h$, which cannot be larger. The reflected argument applies on the other side. Thus at the total mode the conditional probability of $|i-r_0|\ge h$ is at most
$$
 \frac{P_{r_0-h}+P_{r_0+h}}{P_{r_0}}
 \le\frac{1/P_{r_0}-1}{h}
 \le\frac{\sqrt{1+12V_0}-1}{h}.
$$
Use unimodality for the middle bound. For the last, adding uniform noise of length one gives density bounded by $P_{r_0}$. Its variance is at least $1/(12P_{r_0}^2)$ by integrating the tail lower bound $(1-2P_{r_0}x)_+$ against $2x$ about the mean.

Take $h=\lceil2.2\sqrt N\rceil$. The displayed probability is below $.9$. Also $|r_0-\mu|\le\sqrt{3V_0}$. Indeed a finite unimodal law is a mixture of uniforms on integer intervals containing the mode, by decomposing its histogram into horizontal strips. On an interval of length $L$ in index units the distance to its mean is at most $L/2$ from any point in it, and its variance is $L(L+2)/12$. Use Jensen and total variance for the mixture. Hence one excess $i_0$ with
$$
 |i_0-\mu|<(2.2+.957)\sqrt N
$$
and its corresponding exterior count have joint mass at least $.1/(m+1)^2$. We used that the total mode has probability at least $1/(m+1)$ and there are at most $m+1$ excesses.

Take the same exterior count, replacing $i_0$ by $i=i_0+d-j_0$. This is feasible, since the excess has full support through at least $2N$, $0\le d-j_0\le.05N$, and $\mu<N$. By the overshoot estimate $|i-J(p)|<3.25\sqrt N$. Thus $|\theta(i)-p|<.108$ by $J'\ge1.24N$. Throughout this interval $1/((\ln2)q(1-q))<19$. Consequently evaluating the transform at $p$ costs at most $19\cdot3.25^2/(2\cdot1.24)<81$ by the same curvature calculation as (2).

Use the [counting identity in WP, lines 1370–1389](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1370-L1389). The selected exterior marginal contributes loss at most $2L_m+\log10$. Adding (1), the curvature loss, and $.64$ for pending pairs yields at most
$$
 4L_m+235+38\max\{0,\ln(N/1195)\}\le31L_m.
$$
For $N\le1195$ use $m\ge3N>1800$. Otherwise use $235<38\ln(3\cdot1195)$ and $4+38\ln2<31$. This proves the shifted-layer lower bound $ad+bg-\Gamma_U(H)-31L_m$, where $\Gamma_U$ is the unchanged WP clause potential.

### Transfer and thresholds

Apply [WP's transfer, lines 1391–1515](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1391-L1515) with $\Lambda(m)=31\log(m+1)$. The nondecreasing function $E(g)=32\log(2g+2)$ satisfies $E(g)\ge9/8+1+(a-2)+\Lambda(2g)$ for $g\ge6$ and $E(g)\ge1.55g$ for $1\le g<6$. This proves the theorem. At $g=2d$, $k>1/2$ makes $ad+bg$ the smaller linear form.

For $d<n\le c d$ with $1<c<1+1/k$, the smaller linear surplus over $n$ is $d-kg\ge d(1-k(c-1))$. Thus
$$
 d(1-k(c-1))\ge32\log(4d+2)
$$
suffices for $M(d,n)=n-1$. The table gives sufficient thresholds, alongside those in [WP Table 1](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L181-L199).

| $c$ | New $d$ from | WP $d$ from |
|---|---:|---:|
| 2.975 | 130,000 | $1.4\cdot10^8$ |
| 2.98 | 300,000 | $3.6\cdot10^8$ |
| 2.982 | 520,000 | $8.5\cdot10^8$ |
| 2.983 | 890,000 | $1.9\cdot10^9$ |
| 2.984 | $2.7\cdot10^6$ | $1.1\cdot10^{10}$ |
| 2.9845 | $2.3\cdot10^7$ | $5.7\cdot10^{11}$ |
| 2.98457 | $3.8\cdot10^8$ | $1.4\cdot10^{14}$ |
| 2.984575 | $1.3\cdot10^{10}$ | $1.25\cdot10^{17}$ |
| 2.98457518 | $2.9\cdot10^{11}$ | $6\cdot10^{19}$ |

The replay uses exact rational intervals. The cubic gives $p\in[.19368,.19370]$. Five terms of $2\sum_{j\ge0}3^{-2j-1}/(2j+1)$ with the remaining geometric majorant give $\ln2\in[.693,.694]$. The derivative checks use interval substitution on 1,024 equal closed subintervals of $[0,1]$, computing derivatives of $m=f/g$ from $gm=f$ by the product rule. For the table take $k<.503886174431875$ from [WP, lines 1540–1554](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1540-L1554) and bound $\log(4d+2)$ by its ceiling. At each stated threshold the slope on the left exceeds $32/(d\ln2)$, so the comparison persists for larger $d$.

Run `python3 -I boundary32.py` with assertions enabled to reproduce the derivative, constant and threshold checks.

<details>
<summary>Logarithmic bound arithmetic <code>boundary32.py</code></summary>

```python
"""Rational checks for the logarithmic loss in the Wu-Peng bound."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as F
from itertools import product

class Box:
    def __init__(self,a,b=None):
        if isinstance(a,Box):self.a,self.b=a.a,a.b
        else:self.a,self.b=F(a),F(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,y):
        y=Box(y)
        return Box(self.a+y.a,self.b+y.b)
    __radd__=__add__
    def __neg__(self):return Box(-self.b,-self.a)
    def __sub__(self,y):return self+(-Box(y))
    def __rsub__(self,y):return Box(y)+(-self)
    def __mul__(self,y):
        y=Box(y)
        z=[a*b for a,b in product((self.a,self.b),(y.a,y.b))]
        return Box(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=Box(y)
        assert y.a>0
        return self*Box(1/y.b,1/y.a)
    def __rtruediv__(self,y):return Box(y)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        y=Box(1)
        for _ in range(n):y=y*self
        return y

P=Box('.19368','.19370')
L=Box('.693','.694')
def cubic(x):return 8*x**3-24*x**2+25*x-4
assert cubic(P.a)<0<cubic(P.b)
a=sum(F(2,(2*j+1)*3**(2*j+1))for j in range(5))
assert L.a<a<a+F(2,11*3**11)*F(9,8)<L.b

def values(q,kind):
    if kind=='T':
        f,f1,f2=3*q-q*q,3-2*q,Box(-2)
        g,g1,g2=3-f,-f1,-f2
        u=1/(4-q)-2*L*(q-P)
        u1=1/(4-q)**2-2*L
        u2=2/(4-q)**3
        cuts=1
    else:
        f,f1,f2=3*q*(2-q)**2,12-24*q+9*q*q,-24+18*q
        g,g1,g2=7-9*q+3*q*q,-9+6*q,Box(6)
        u=L*(F(1,5)-F(2,5)*q-2*(q-P))
        u1,u2=-F(12,5)*L,Box(0)
        cuts=2
    m=f/g
    m1=(f1-m*g1)/g
    m2=(f2-2*m1*g1-m*g2)/g
    M=m+q*(1-q)*u
    M1=m1+(1-2*q)*u+q*(1-q)*u1
    M2=m2-2*u+2*(1-2*q)*u1+q*(1-q)*u2
    Q=F
    assert Q('1.24')<=M1.a<=M1.b<=10
    assert m1.a>0 and (m1+cuts*(1-2/(2-q)**2)).a>0
    assert m1.b<=Q('6.3')
    assert (m1*q*(1-q)).b<=Q('.75')
    assert (m1+6*q*(1-q)*u**2).b<=Q('6.3')
    return m,M,m1,M1,M2
def ratio(f,f1,f2,g,g1,g2):
    z=f/g;d=(f1-z*g1)/g;d2=(f2-2*d*g1-z*g2)/g
    return z,d,d2

def probs(q):
    r=1-q
    g=1+r+r*r
    n1=ratio(g-1,-1-2*r,2,g,-1-2*r,2)
    n2=ratio(r*r,-2*r,2,g,-1-2*r,2)
    # o=v/(1-v^3), l=(v-v^3)/(1-v^3) with v=r/(1+r)
    g=1+3*r+3*r*r
    f=r*(1+r)**2
    o=ratio(f,-1-4*r-3*r*r,4+6*r,g,-3-6*r,6)
    l=ratio(r+2*r*r,-1-4*r,4,g,-3-6*r,6)
    return n1,n2,o,l

bins=1024
for i in range(bins):
    q=Box(F(i,bins),F(i+1,bins))
    t=values(q,'T')
    s=values(q,'S')
    low=min(t[3].a,s[3].a)
    assert all(max(abs(z[4].a),abs(z[4].b))<=low**3 for z in (t,s))
    n,m,o,l=probs(q)
    for v in (n,o):
        assert v[1].a>=-F('1.01') and v[1].b<=0
        assert v[2].b<=F('.01')
    assert max(m[2].b,l[2].b)<=F('2.1')
for kind in ('T','S'):
    assert values(Box('.027'),kind)[1].b<values(Box('.04'),kind)[0].a
    assert values(Box('.88'),kind)[1].a>values(Box('.85'),kind)[0].b
    assert (values(P,kind)[2]*P*(1-P)).b<F('.305')
print('derivatives and terminal comparisons passed',bins)

for j in range(1,7):
    j2=F(2,3)**j
    assert 2*(1+F(2*j-1,8))*j2<=F('1.5')
    if j>1:
        bound=F('.01')*F(2,3)**(j-1)+(j-1)*F('1.01')**2*F(2,3)**(j-2)
        assert bound<=F('2.1')
assert F(18)/(F('1.24')*1195)<F('.45')*F('.027')
assert (14*F(1201,1195))/(2*L.a*F('1.24')*F('.55'))<15
assert (14-F('6.3')-F('1.5'))**2>4*F('6.3')*F('1.5')
assert F('1.5')/F('1.24')<F('1.21')
assert 4*F('2.1')/F('1.24')**2+F('1.5')<7
assert F('.75')+12*F('6.3')**2/(1201*F('1.24')**2)<F('1.01')
assert (F('2.63')-F('1.01')-F('.375'))**2>4*F('1.01')*F('.375')
assert 4*F('.811')**2>F('2.63')
assert (3-F('.172'))**2<8
assert F('1.21')+8*F('.172')<F('2.59')
assert F('2.45')**2>6
d=F('2.59')
assert (4+2*F('2.63')+7+d*F('.811')*F('2.45')+6*d*d/32)*F(1201,1195)<23
print('loss per release at most 38j/N')

assert F(4,3)**1000<2**416
assert F('.416')*P.b+F('.416')**2/4<F('.125')
assert F('.18')*P.a/(1-P.a)>F('.01')
assert (1-P.b/4)**40*2**3>1
assert F('1.64')+F('.425')*600/10<31 and 1801>2**10
assert F('1.92')**2>12*F('.305') and F('1.92')/F('2.2')<F('.9')
assert F('.957')**2>3*F('.305') and F('2.2')+F('.957')+F(2,24)<F('3.25')
assert F('3.25')/(F('1.24')*F('24.4'))<F('.108') and F('24.4')**2<600
assert 19*L.a*F('.085')*F('.915')>1
assert 19*F('3.25')**2/(2*F('1.24'))<81
assert F(10)**3<2**10 and F(10,3)+F('.64')<4
assert F(235,10)+4<31 and 38*11*L.a>235 and 3*1195>2**11
assert 4+38*L.b<31
print('shifted-layer loss at most 31 log2(m+1)')

K=F('.503886174431875')
for c,d in [('2.975',130_000),('2.978',200_000),('2.98',300_000),
            ('2.982',520_000),('2.983',890_000),('2.984',2_700_000),
            ('2.9845',23_000_000),('2.98457',380_000_000),
            ('2.984575',13_000_000_000),('2.98457518',290_000_000_000)]:
    u=1-K*(F(c)-1)
    assert u*d>=32*(4*d+1).bit_length() and u*d*L.a>32
    print(c,d)
```

</details>

## 9. A larger limiting ratio

Denote the cubic root from Section 8 by $p_0$. Set
$$
 p=.19368973,\quad a=-\log p,\quad b=-\log(1-p),\quad k=(1-b)/(a-1).
$$
For every $d\ge1$ and $1\le g\le2d$ we obtain
$$
 M(d,d+g)\ge
 \min\{d+g-1,\ \min(2d+(1-k)g,ad+bg)-80\log(2g+2)\}.
$$
In particular, at $g=2d$ the leading coefficient is now $a+2b>2.9893666288745$. The sufficient asymptotic ratio increases from $c(p_0)=2.984575189282555\ldots$ to
$$
 c(p)=1+1/k=2.984576061630835\ldots .
$$
For each fixed $1<c<c(p)$, individual testing is optimal for $d<n\le cd$ once $d$ is sufficiently large. Here are some sufficient thresholds using the comparison at the end of Section 8 with coefficient 80.

| $c$ | Sufficient $d$ from |
|---|---:|
| 2.984575 | $5.5\cdot10^9$ |
| 2.98457518 | $6.5\cdot10^9$ |
| 2.9845752 | $7\cdot10^9$ |
| 2.984576 | $1.1\cdot10^{11}$ |
| 2.98457606 | $5\cdot10^{12}$ |

For moderate ratios we can keep the smaller error from Section 8. The change in the limiting ratio is small. Its interest is how it is achieved. [WP's three-probe result](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L2098-L2233) gives a sharp limit on a local comparison required to hold for arbitrary exterior sources. We use the particular distribution arising from independent bits conditioned on positive clauses. Tracking the sites of a hit allows us to defer part of the comparison until later tests. The exact total is imposed throughout on the tree and at the end on the auxiliary law. This preserves the scope of WP's obstruction.

As in Section 8 a mark counted in $N=t+s$ is a marked component. A one in a word denotes a marked label. In this section $k$ also denotes the number of tested exterior positions when discussing a single split. All logarithms are binary except $\ln$.

### Linear slack outside isolated components

Let $p=.19368973$, $r=1-p$. Count $e_T$ triples and $e_P$ pairs outside the $t$ isolated triples, $s$ isolated stars and $b_2$ pending isolated pairs. Put $e_*=e_T+e_P$. With WP's notation for the probability $Z_p(H)$ of hitting every clause and its charge $\Gamma_U$, we have
$$
 \log Z_p(H)+\Gamma_U(H)+t[-\log(1-p/4)]+s[.2pr-.002]+.16b_2
 \ge .00004(2e_T+e_P)+.002s+.01 b_2-6.3(p_0-p)t .
$$

Here are details strengthening [WP's product calculation](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1078-L1277). The adjusted log factor of an isolated triple is $\log(2(1-r^3))-\log(1-p/4)$. It vanishes at $p_0$ and has derivative less than $6.3$ between $p$ and $p_0$. The normalized probabilities of a star and a pending pair are $2[2(1-r^2)]^3[1-(r/(1+r))^3]$ and $2(1-r^2)$ respectively, with $R=1.7735,1$. Use $\alpha=-\log(4p)>-\log(4\cdot.19368989)$ in the charges. This gives the stated margins, with the star margin exceeding $.002001$.

For the remaining clauses, keep WP's splitting, order, port estimates and return comparisons, changing the factor of port **4** from $.891040$ to $.891039$. This change ensures that the product of factors for ports 3 and 4 does not exceed $V_3$ at the new price. The conditional zero bounds in the same table still hold. The replay checks the finite endpoint inequalities and invariant interval at the new $p$. The normalized path probabilities satisfy $V_4>V_5$ and $2p/1.004+4pr/1.004^2>1$. Thus the positive recurrence proves
$$
 V_i\ge V_5(1.004)^{i-5}\quad (i\ge5).
$$
For paths of length $i\ge4$ allocated to triples, WP's factors need at most $V_5$, including when there is a return. Reserve the excess factor $1.004$ per edge beyond the first five. For pure paths and cycles of length at least two, the remaining factor including the endpoint or cycle charge exceeds $1.012$.

Each of the 282 distinct-path products and 44 return products at a main triple exceeds $1.0005$. The minimum occurs at PPI. Charge two units per triple and one per pair. Besides its own two units, a main triple need pay for at most three attached leaves or incident paths, each costing at most five units after reserving the long-path factors. Assign each shared path to either incident main triple. Each main triple therefore pays at most 17 units, which gives the displayed bound since $\log(1.0005)>.0007>17\cdot.00004$.

The arithmetic uses rationals. To enclose $\ln x$ for $x\ge1$ we sum 20 terms of the odd series at $z=(x-1)/(x+1)$ with tail at most $2z^{41}/(41(1-z^2))$. Invert smaller arguments. The second script uses the analogous bounds with 24 terms.

At this price write
$$
 r=1-p,\qquad z=p/r=2^y,\qquad
 \delta=-\log(1-p/2).
$$
Center the smooth bonuses from the logarithmic prescribed-excess estimate at this $p$. The same interval checks apply. Their values and log-odds derivatives here agree with WP's, namely
$$
 W_T=-\log(1-p/4),\qquad W_S=.2pr-.002,\qquad
 \Delta_T=pr/(4-p),\qquad \Delta_S=(\ln2)pr(1-2p)/5 .
$$
Thus $M_A=m_A+\Delta_A$ and $J=t M_T+s M_S$ at this price. Use WP's charged product argument with the numerical modifications in the product estimate above.

We obtain a gain by preserving the full product law conditioned on the existing positive clauses for the first part of the count. This is important in view of WP's counterexample with arbitrary exterior sources. The use of site and disjoint-pool potentials was inspired by [TheBeems, §§1 and 5](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/360).

### Starting the experiment

At a counting stop write $m$ for the current size, $L_m=\log(m+1)$ and $N=t+s$ for the initial number of marks. Put $e_*$ equal to the number of clauses outside the marks and pending isolated pairs. The direct shifted-layer bound with the product estimate gives
$$
 ad+bg-\Gamma_U(H)-31L_m+.00004e_*+.002s-9.73\cdot10^{-7}t.
$$
Indeed the product estimate enters additively, $6.3(p_0-p)<9.73\cdot10^{-7}$ by the cubic and the small pending-pair loss was already allowed. We may use this directly if
$$
 N\le4.9\cdot10^7 L_m,\qquad\text{or}\qquad e_*\ge.03N,\qquad
 \text{or}\qquad s\ge.001N .
$$
In each case the loss is at most $79L_m$. Henceforth assume none of these conditions, so $m\ge3N$ gives $L_m>32$ by substitution and $N>1.5\cdot10^9$.

Keep an auxiliary law on exterior words $e$, always the product of Bernoulli $p$ bits conditioned on hitting the current exterior clauses. The true tree operates on the full exact family. Write $h_0=t+3s$ and $i(e)=d-h_0-|e|$ using the current data at each node. Use
$$
 \mathcal A=H(e)+\mathbb E[F(y)-i(e)y].
$$
This expression makes sense even when some exterior words lack completions. Initially
$$
 \mathcal A=ad+bg+\log Z_p(H)+tW_T+sW_S
$$
since the marked contribution to $Z_p$ is $r^{3t+6s}z^{h_0}G_T^tG_S^s$.

At each step take the first splitting test of a pruned optimal tree for the current exact family, resolving all choices deterministically from the preceding answers. If the query has at least ten exterior positions, privately test ten of them. Otherwise if more than six marks are touched, privately test the queried positions of six touched marks. In all other cases make the actual split. Private tests are on a subset, so a hit determines the original hit and on a miss the original height is still available.

Remove the zeros imposed on a miss, retaining forced ones as constants. In a split meeting $j$ marks sample those marks independently at $p$ and release them. Perform WP's spare replacements on a miss, one per singly tested $T$ and two per $S$ tested only at one outer position. The $C$ contracted pairs are replaced by independent Bernoulli $p$ spares. The exterior law has the stated product form in each child, since a hit adds a positive clause, while on a miss we impose zeros and replace independent isolated pairs. Only the marks actually used in the split are released.

Write $I$ for a miss, $x=\mathbb E I$ and $\varepsilon$ for the indicator of a private split. The earned tests are $1+I(C-\varepsilon)$. Set
$$
 s_* = 1-H_2(x)+(C\delta-\varepsilon)x-\sum_{A\ \mathrm{released}}W_A .
$$
The expected child $\mathcal A$ plus the earned tests, less the old $\mathcal A$, is exactly $s_*$ by WP's entropy chain rule at the single price. The contraction identity is $1+\log(1+z)-\log(2+z)=\delta$. At $j=0$ simply condition on the exterior answer.

### Two kinds of blocks

Each live exterior bit has posterior at least $p$ even after feasibly fixing other bits. Indeed the remaining event is increasing. Similarly any $k$ live bits are all zero with probability at most $r^k$.

A fresh bit is an independent free bit designated as such. Initially all free bits are fresh. All other exterior bits start as ordinary, each with potential $1-q$ for its marginal $q$ of being one. Fresh bits have zero potential. Keep disjoint blocks of the following two types. The owner can lie in other exterior clauses. No other clause meets any private position in a block. Put
$$
 u=p/(1-r^3),\qquad v=1/(1+r).
$$

* In a block $B$, an owner $W$ of marginal $w$ meets three private bits $(u_1,u_2,u_3)$ through the hit clauses $(W,u_1)$ and $(u_1,u_2,u_3)$. Their respective marginals are $1-(1-u)w,p+(u-p)w,p+(u-p)w$. Given $W=1$ they form a positive triple, while given $W=0$ the first is forced and the others independent. Even conditioned feasibly outside the block, $w\ge p/(p+ru)>.3711$. This follows by first removing the block clauses, then imposing the positive triple and finally the pair. Give the block potential
$$
 A_B(w)=\min\{3.825w,R_B(w)\},\qquad
 R_B(w)=1+2r-[u+2(u-p)]w.
$$
* In a block $D$, an owner $X$ of marginal $t'$ and two private bits $(Y,Z)$ form a positive triple. The private marginals are $v-(v-p)t'$, and $t'\ge u$ by the analogous comparison. Give the block potential
$$
 A_D(t')=\min\{3.27t',R_D(t')\},\qquad
 R_D(t')=1+2(1-v)-[1-2(v-p)]t'.
$$

Each $R$ is the sum of ordinary site potentials in the block. Write
$$
 c_B(w)=R_B(w)-3.825w,\qquad c_D(t')=R_D(t')-3.27t'.
$$
Their positive parts $C_B,C_D$ are the costs of opening blocks by replacing them with ordinary sites. An untouched block keeps its description and has nonincreasing expected potential by concavity. Untested ordinary sites have affine potentials, and untested fresh bits remain independent. At a split open each tested block. Unless one of the special rules below applies, make all surviving tested exterior sites and released marks ordinary, except for spares, which are fresh. A tested zero on a miss is deleted. A forced one carries zero potential.

Write $P$ for the sum of potentials, $L=P-\mathbb E P'$ and $\lambda=.000035$. For $j=0$ take $\rho=0$. For the single-position split on a single $T$ take $\rho=.1$. At other mark contacts take $\rho=.5$. If $f$ fresh positions occur in the split, we claim
$$
 s_*+\lambda L\ge (.1+\rho)s_*+
 \max\{1.25\cdot10^{-6}j,\,2\cdot10^{-7} f\}. \tag{P}
$$
In any split $L\ge-4k-6j$ for $k$ tested exterior positions, counting all opened blocks and newly charged sites. To use affine estimates, if $L\ge m_0-c|x-x_0|$ and $s_*\ge 2.88(x-x_0)^2$, then
$$
 ( .9-\rho )s_*+\lambda L
 \ge\lambda\left(m_0-\frac{\lambda c^2}{4\cdot2.88(.9-\rho)}\right)
$$
by completing the square.

### Exterior splits

Suppose $j=0$. For a private ten-site test $x\le r^{10}<.12$ gives $s_*\ge2.88(.38)^2-.12>.29$. On actual splits $s_*\ge2.88(x-.5)^2$, which pays the costs in (P) if $k\ge4$, since $x\le r^4<.43$ and $k\le9$. The same holds if $k\le3$ and $|x-.5|>.02$, since $.9\cdot2.88(.02)^2>12\lambda+2\cdot10^{-6}$.

It remains to consider $.48\le x\le.52$, $1\le k\le3$. Each tested ordinary or opened site saves $x$ in expectation. On a miss it is deleted, while on a hit its marginal becomes $q/(1-x)$. Testing a fresh site costs $1-x-p$. Subtract the opening costs just once per block. With the two adjustments specified below the resulting bounds are
$$
 L\ge
 \begin{cases}
 .0095-26|x-.5| & f=0,\\
 .0138-15|x-.5| & f>0.
 \end{cases}
$$
Since $f\le2$ in this range, these suffice by the square estimate.

For $k=1$, a fresh site is impossible. In $B$ either $w\ge.48$ or the first private bit is tested and $w>.80$. In $D$ only the owner can be tested. These opening costs are below .38.

For $k=2$, any tested marginal satisfies $q\le1-.48/r<.4047$ by conditioning on that bit being zero. A tested $D$ therefore uses a private bit with $t'>.413$ and has $C_D<.43$. Always $C_B<.884$. Two fresh sites are impossible. With one fresh, the other bit has marginal $1-x/r$. The available saving before opening costs is $2x+p-1>.15$. For a $D$ with positive opening cost this leaves
$$
 2x+p-1-c_D\left(\frac{v-1+x/r}{v-p}\right)>.014-15|x-.5|,
$$
by the value and slope. For $B$ the first private bit is impossible, and either other private bit requires $w>.75$, giving zero opening cost. If the owner is queried, then on a miss its two unforced private bits are independent free bits. Designate them fresh, saving an additional $2rx>.77$ in expectation.

With two nonfresh sites the available saving is $2x\ge.96$. Opening costs fit with at least .07 left except possibly for two different blocks, at least one a $B$. A site of $B$ has marginal above .2728 even after feasible conditioning outside the block. Thus in the $B,D$ case the tested site of $D$ must have marginal at most $1-.48/(1-.2728)<.34$, giving $C_D=0$. For two different $B$'s, neither tested bit is an owner, since then $x\le(1-.3711)(1-.2728)<.48$. Hence each uses its second or third private bit. For owner marginals $w,w'$, conditional independence given the owners yields
$$
 x=r^2-r(u-p)(w+w')+(u-p)^2\Pr(W=W'=1).
$$
The last probability is at least $.3711^2$ by conditional comparison. If both opening costs are positive, their subtraction leaves
$$
 2x-c_B(w)-c_B(w')\ge
 2x-2c_B\left(\frac{r^2-x+(u-p)^2\cdot.3711^2}{2r(u-p)}\right)
 >.0095-26|x-.5|,
$$
again by the value and slope. A single opening cost is already covered.

For $k=3$, every marginal is at most $1-.48/r^2<.262$. No $B$ is possible and every $D$ has zero opening cost. All fresh is impossible since $r^3>.52$. At least two nonfresh sites give a saving of at least $2x-(1-x-p)>.6$. In the remaining case, with one nonfresh site of marginal $q=1-x/r^2$ and two fresh, make the positive child a new $D$ with that owner. Its expected cost is at most $3.27q$, since the owner posterior on the hit is $q/(1-x)$. The old owner had potential $1-q$, so
$$
 L\ge1-4.27(1-x/r^2)>.0138-7|x-.5|.
$$

### Mark contacts

For a split on one position of a single $T$, put $x_*=(2-p)/(4-p)$. Here $s_*=D_2(x\Vert x_*)\ge2.88(x-x_*)^2$. When $|x-x_*|>.02$, the available $.8s_*$ suffices for (P) by the bound on $L$ for $k\le1$. With $k\ge2$, $x\le(1-u)r^2<.39$ is much farther away, even allowing $4k+3\le39$.

In the remaining range exactly one exterior site is tested, since with none the miss probability is $1-u$. Its marginal $q=1-x/(1-u)$ is below .234. This excludes every $B$, and a $D$ touched has zero opening cost. On a hit store the newly exposed four positions as $B$ with this exterior site as owner. On a miss the site disappears and the spare is fresh. If the exterior site was nonfresh, then
$$
 L\ge1-4.825(1-x/(1-u))>.0368-9|x-x_*|,
$$
which gives (P) by the square estimate. If the exterior site was fresh, then $L\ge-3.825p$ and $x=r(1-u)>x_*+.0035$. Here $.8\cdot2.88(.0035)^2-3.825\lambda p>1.25\cdot10^{-6}$.

Every other contact has $s_*\ge.002j$. For a single $T$ touched at two positions, use $x\le.265$ and $W_T<.072$, giving $s_*>.07$. For a single $S$ tested at one outer position, even one contraction gives at least $-\log(1-p/4)>.06$ before subtracting $W_S<.030$. All other single $S$ cases have $x\le.393$ by WP, giving $s_*>.002$, improved to $s_*>.06$ if $k>0$ since then $x\le.393r$. For $2\le j\le6$, if $h$ singly touched triples are present, WP gives $x\le Q=.593^h .491^{j-h}<.352$, $C\delta-\varepsilon\ge b=.146h-\mathbf{1}_{j=6}$. At $x_0=\min(Q,(.5-b/5.76)_+)$, the minimum $2.88(x_0-.5)^2+bx_0-.072j$ exceeds $.01j$ in all 25 cases. The bound $L\ge-4k-6j$ finishes (P), using $k=0$ if $j=1$ and $s_*<.01$.

### The exact total during the experiment

Stop when the cumulative number of released marks reaches $.8N$, the cumulative $f$ reaches $5N$, or the cumulative $s_*$ reaches $10^{-5}N$, whichever comes first. We have $0\le s_*<3$ since $\delta<.16$ and $C\le12$. Also stop immediately at any node at which no exterior word satisfies
$$
 |i(e)-J|\le .002N, \tag{E}
$$
using $J$ for the current remaining marks, while $N$ still denotes the initial number. Call this an exceptional stop.

At a nonexceptional node (E) gives a feasible completion with at least one good label among the remaining marks. Indeed there are at least $.2N-6>.199N$ marks left, $M_A\ge p$ and $\max\mathrm{excess}(A)-M_A\ge 1-p$ by the derivative bounds. The marked excess has full interval support and an interior total has multiple realizations. We can therefore choose a first splitting query whenever needed. Use the optimal height $h$ on the current full exact family at these nodes. At every nonexceptional child the earned tests are justified, even on a private miss. A completion at the projected child lifts through all contractions and all the intermediate families have a good label among untouched marks. At an exceptional child assign terminal comparison height $-12$. The parent height dominates this value plus the earned tests even on an impossible branch, since $C\le12$ and the parent has height at least one. The initial node is nonexceptional by the estimates below. A strict height decrease can occur only finitely many times. Any other step either deletes positions in a private exterior miss or releases marks, so the experiment has $O(m)$ steps.

For a sample path retain all hidden exterior bits as sampled and generate new marked words and spares only as needed. A release changes $i$ by subtracting the adjusted excess $B'\in[0,3j]$ of the released words and changes $J$ by subtracting $J_{\rm rel}=\sum_{\rm released}M_A$. Exterior-only steps preserve $i,J$. Write
$$
 D_0=p-p/(2-p)=pr/(2-p),\qquad
 b_*=\sum_{\rm released}m_A-J_{\rm rel}+Cx D_0.
$$
Put $b_*=0$ for $j=0$. For a single-position split on a single $T$ the exact identity $\Delta_T=x_*D_0$ gives $b_*=(x-x_*)D_0$, so $b_*^2\le .027\,\rho s_*$, since $\rho=.1$ and $D_0<.087$. At all other mark contacts $b_*^2\le .25j s_*=.5 j\rho s_*$. Indeed $.013<\Delta_T<.042$ and $.013<\Delta_S<.014$. For two positions of $T$, $|b_*|<.042$ and $s_*>.07$. A single $S$ with no contractions has $|b_*|<.014$ and $s_* >.002$. With contractions $x<.491$, so $|b_*|<.073$ and $s_* >.03$. For $j\ge2$, use $C\le2j,x<.352$ to obtain $|b_*|<.049j$ and recall $s_* >.01j$.

Write $V=\sum\rho s_*$ along a path. At most $.8N+6$ marks are released. Among these the number released in contacts other than single-position single-$T$ splits is at most $.005N+1500$, since their $s_*\ge.002j$ and $\sum s_*\le10^{-5}N+3$. Cauchy–Schwarz gives
$$
 \left(\sum |b_*|\right)^2
 \le[.027(.8N+6)+.5(.005N+1500)]V
 \le .025NV,\qquad
 \sum |b_*|<.00036N, \tag{D}
$$
using $V\le.5(10^{-5}N+3)$.

### Two martingale bounds

Set $R_0=i_{\rm start}-J_{\rm start}$. By WP's variance bound, independence of the initial exterior and marks, and the mode and overshoot bounds,
$$
 |\mathbb E R_0|\le2+\sqrt{3m/4},\qquad
 \operatorname{Var}R_0\le m/4.
$$
Recall that the squared distance from the mean to any mode of a finite unimodal law is at most three times the variance, by the interval-mixture argument of the shifted-layer estimate.

For each release decompose the discrepancy increment as
$$
 B'-J_{\rm rel}
 =\left(B'-\sum_{\rm released}m_A-C I D_0\right)+C D_0(I-x)+b_* .
$$
The first term is a martingale difference for a filtration including all previously sampled hidden data. Given those data the newly released ordinary words have their independent laws, with excess $B_0$ of mean $\sum_{\rm released}m_A$. Conditional on a miss, the isolated pairs being replaced have independent weights $(1,1,z)$. Thus their double indicators have mean $p/(2-p)$. Couple these indicators and the spare bits by independent uniforms per pair with thresholds $p/(2-p)$ and $p$, respectively. Conditional on the miss, the increases are independent Bernoulli variables of mean $D_0$. The second term is a martingale difference in the public filtration of the experiment, including private split answers but excluding hidden data. The public history determines all choices. Write $Z_1,Z_2$ for the respective sums, padding by zeros after stopping. Thus
$$
 i_{\rm end}-J_{\rm end}=U'-\sum b_*,\qquad U'=R_0-Z_1-Z_2 .
$$

Conditional on the hidden past, $\operatorname{Var} B_0\le .305j$ by the ordinary component variances. The conditional second moment of $B'-B_0-C I D_0$ is at most $.593\cdot2jD_0<.104j$ since the miss probability given any exterior word is at most $.593$. Therefore the first martingale difference has conditional variance at most $(\sqrt{.305}+\sqrt{.104})^2j<.77j$. Its conditional range has length at most $3.2j$ since $0\le B'\le3j$ and $CD_0\le.174j$. The second difference has range of length at most $.18j$ given the public history. The values of $j$ are predictable and $\sum j^2\le6(.8N+6)<4.81N$, so the sums of squared ranges are at most $50N,.16N$. Orthogonality within each sum gives $\mathbb E Z_1^2<.62N$, $\mathbb E Z_2^2<.04N$. Thus
$$
 \|U'\|_2\le\sqrt m+2+\sqrt{.62N}+.2\sqrt N,\qquad
 \mathbb E(U')^2\le
 \begin{cases}
 20N& m\le12N,\\
 1.7m& m>12N.
 \end{cases} \tag{V}
$$
This uses no joint martingale assumption.

For $R_0-\mathbb E R_0,Z_1,Z_2$, an absolute deviation $a$ has probability at most $2\exp(-2a^2/B)$ with respective parameters $B=m,50N,.16N$. Indeed exponential tilting of the initial exterior law by the total count changes the Bernoulli parameter, preserving WP's variance bound $m/4$ at every tilt. Twice integrating the second derivative of the natural log moment generating function gives the centered moment generating function bound $\exp(mv^2/8)$ at $v$. For each martingale sum apply Hoeffding's lemma conditionally, subtracting the predictable squared-range term in the exponent and iterating.

### Terminal comparison

**For $m\le12N$**, the initial $|\mathbb E R_0|<.00008N$. Using (D) and the three tail bounds at $.00045N,.001N,.0001N$, the probability of an exceptional stop or a terminal sample violating (E) is at most
$$
 6\exp(-3.3\cdot10^{-8}N)<6(m+1)^{-2.3}.
$$
At an exceptional stop every terminal sample violates (E). The initial node is nonexceptional by the bound on $R_0$ itself.

At a nonexceptional terminal node apply the logarithmic prescribed-excess estimate to each weight satisfying (E). Its cost is at most $29L_m$ since $150<38\ln(3\cdot1195)$ and $2+38\ln2<29$. With at least $.199N$ remaining marks, the inverse derivative bound puts the minimizing price in $[.18,.21]$. Hence the loss in evaluating at our fixed price is at most
$$
 \frac{(i-J)^2}{2\cdot .199N\cdot(\ln2)\cdot.18\cdot.82}\le \frac{25}{N}(i-J)^2 .
$$
The logarithm of the exterior multiplicity bounds the entropy conditional on the weight. Average over exterior weights, allowing $L_m$ for the entropy of the weight. On the rare failures discard the comparison at cost at most $20m$ per outcome, since conditional entropy is at most $m$, $|i|\le2m$, $|y|<3$, $F(y)\le5m$ and the comparison height is at least $-12$. The total expected cost is below one. Thus with $K_*=25/N$,
$$
 \mathbb E h_{\rm end}\ge\mathbb E\mathcal A_{\rm end}
 -30L_m-3-K_*\mathbb E(i_{\rm end}-J_{\rm end})^2 . \tag{T}
$$

**For $m>12N$**, initially at most $3N+3s+3e_*+8$ positions are in clauses. At most $5N+10$ initially free positions are tested during the experiment. At each node at least $R\ge m-9N>m/4$ initially free positions remain untouched. Given the node, the untouched set is fixed and its law is still independent Bernoulli $p$, independent of the other exterior word $A$. At a terminal node put $i_0=\lfloor J\rfloor$ and
$$
 k_0=d-h_0-|A|-i_0
$$
using current values. Call $A$ valid if $0\le k_0\le R$. At an exceptional stop no $A$ is valid, since a valid one permits an exterior word at excess $i_0$. The initial node is nonexceptional by the same tail argument below applied at time zero.

In fact if $A$ is invalid, the untouched count $Y$ satisfies $|Y-pR|\le pR/2$ with conditional probability at least one half by Chebyshev. On that event $|i-J|=|k_0-Y+i_0-J|\ge pR/2-1>.02m$. By (D) and the three tail bounds at $.005m$ each, the probability of $|i-J|>.02m$ is at most $6\exp(-10^{-5}m)$. Here $|\mathbb E R_0|<.0001m$ and $N<m/12$. The total invalid probability is therefore at most $12\exp(-10^{-5}m)$.

Where the valid event has positive mass, give $A$ its node law conditional on validity, and choose uniformly the $k_0$ ones among the $R$ positions given $A$. All these words have the same exterior weight. Their log multiplicity is at least the conditional entropy of $A$ plus the conditional expectation of $\log\binom R{k_0}$. Apply the prescribed-excess estimate at $i_0$ with loss $29L_m+25/N$. Use the binomial mode comparison
$$
 \log\binom R{k_0}\ge R H_2(k_0/R)-L_m .
$$
Relative to the conditional version of $\mathcal A$ the entropy and linear terms now cost at most $L_m$ plus the conditional mean of $R D_2(k_0/R\Vert p)$, since $k_0-pR=\mathbb E(i\mid A)-i_0$ within this node and $y=\log(p/r)$. The inequality $\ln x\le x-1$ gives $D_2(v\Vert p)\le(v-p)^2/(pr\ln2)$. Jensen's inequality and $R>m/4$ imply at each valid $A$
$$
 R D_2(k_0/R\Vert p)
 \le\frac{75}{m}\left(\mathbb E((i-J)^2\mid A)+1\right).
$$
Average over validity and over terminal nodes. The validity flag costs at most one bit, the expected $20m$ loss on invalid outcomes is below one, and $25/N+75/m<1$. This proves (T) with $K_*=75/m$.

### Combining the estimates

Use (D), (V) and $K_*\le25/N$ to obtain
$$
 \begin{aligned}
 K_*\mathbb E(i_{\rm end}-J_{\rm end})^2
 &\le3K_*\mathbb E(U')^2+1.5K_*\mathbb E\left(\sum b_*\right)^2\\
 &\le1500+1.5\cdot25\cdot .025\,\mathbb E V
 \le1500+\mathbb E V .
 \end{aligned}
$$
Sum (P) and use (T), together with $P_{\rm end}\ge0$. At every nonexceptional stop the cumulative gain beyond $V$ is at least $10^{-6}N$, by whichever stopping threshold was reached. The loss in expectation for exceptional stops is below one. The initial $P$ sums expected zeros over nonfree exterior sites. Counting zeros once per incident clause overcounts, and each positive pair contains at most one zero while each positive triple contains at most two. Thus the product estimate covers $\lambda P_{\rm start}$ on nonpending clauses and its triple shortfall is below $9.73\cdot10^{-7}N$. Allowing also for at most four pending pairs gives
$$
 h_{\rm start}\ge ad+bg-\Gamma_U(H)-30L_m-1505
 \ge ad+bg-\Gamma_U(H)-79L_m .
$$
We used $L_m>32$. This proves the desired shifted-layer estimate in both regimes and in the direct cases at the start.

For WP's prices use $\alpha<.368181$ and $k>.5038859$ in place of the old numerical bounds. Checking the five affine price inequalities at $0,.368181$ with this lower bound on $k$ suffices. The interpolation only needs $U<2$, $U^2<2$, $1/\alpha>2$ and $.5<k<.52$, all unchanged. These five inequalities are the endpoint tests for the cost of a cut, replacement, single or double zero in [WP, lines 906–1075](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L906-L1075). The two shift coefficients remain positive and below .05. Thus WP's stopping rule, overshoot, interpolation and fixed-good transfer apply with $\Lambda(m)=79\log(m+1)$ and $E(g)=80\log(2g+2)$.

### Replay for Section 9

Save the next two blocks as `product.py` and `prefix.py`. Run each separately with Python 3.10 or later and assertions enabled. The files check the constants and scalar inequalities. The probabilistic argument, combinatorial case reductions and use of the cited results require mathematical review.

<details>
<summary>Component probabilities <code>product.py</code></summary>

```python
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as F
from itertools import combinations_with_replacement as combos
from math import prod
p=F(19368973,10**8)
pmax=F(19368989,10**8)
r=1-p
def cubic(x):return 8*x**3-24*x**2+25*x-4
assert cubic(p+F(154,10**9))<0<cubic(pmax)
V=[1,2*(1-r*r)]
for i in range(2,6):V.append(2*p*V[-1]+4*p*r*V[-2])
z=F(1004,1000)
assert V[4]>V[5] and 2*p/z+4*p*r/z**2>1
rows='0NPBE234IJ5'
f=dict(zip(rows,[F(x,10**6) for x in (1000000,951570,794960,811000,862790,946440,880000,891039,884000,887000,907890)]))
q=dict(zip(rows,[F(x,10**6) for x in (806311,592910,446386,446386,628900,697400,557470,620610,557470,571360,648170)]))
a=F(107220,10**5)
b=F(100738,10**5)
c=F(102580,10**5)
vals=[]
for abc in combos(rows,3):
 if ''.join(abc) in ('000','PPP','PP3','PP4'):continue
 g=1 if set(abc)&set('0N') else a if set(abc)<=set('PBE') else b
 v=2*g*prod(f[x] for x in abc)*(1-prod(q[x] for x in abc))
 vals.append((v,''.join(abc)))
assert len(vals)==282
for i,v,re in [(1,V[1],0),(2,V[2],4*r*r*p/V[2]),(3,V[3],8*r*r*p*p/V[3]),(4,V[5],F(46,100))]:
 for x in rows:
  g=c if i==2 and x in '0N' else b
  vals.append((2*v*g*f[x]*(1-re*q[x]),'R'+str(i)+x))
assert len(vals)==326
assert min(vals)[0] > F(2001,2000)
assert min(V[2:])/(4*pmax) > F(1012,1000)
# ln x bounded by the odd-power series and a geometric remainder.
def ln_lower(x):
 if x<1:return -ln_upper(1/x)
 t=(x-1)/(x+1)
 return 2*sum(t**(2*j+1)/(2*j+1) for j in range(20))
def ln_upper(x):
 if x<1:return -ln_lower(1/x)
 t=(x-1)/(x+1)
 return ln_lower(x)+2*t**41/(41*(1-t*t))
assert F(693,1000)<ln_lower(F(2))<=ln_upper(F(2))<F(694,1000)
assert ln_lower(F(2001,2000))>F(7,10000)*ln_upper(F(2))
al=ln_lower(1/(4*pmax))
for f0,x0 in [(a,F(2735,10000)),(b,F(2884,100000)),(c,F(1,10))]:
 assert ln_upper(f0)<al*x0
s=2*V[1]**3*(1-(r/(1+r))**3)
assert ln_lower(s)+al*F(17735,10000)+(p*r/5-F(2,1000)-F(2001,10**6))*ln_lower(F(2))>0
assert ln_lower(V[1])+al+F(15,100)*ln_lower(F(2))>0
# Port entries and returns at the new price.
D=lambda x:r*(1-x)/(1-r*x)
n1=(r+r*r)/(1+r+r*r)
assert r<=q['0'] and n1<=q['N'] and 2*(1-r**3)>=f['N']
assert f['P']**2<=p*(2-p)**2
assert 4*pmax*f['P']**2<=V[1]**2
for ij,i in [('BE',1),('22',2),('34',3),('IJ',3),('55',5)]:
 assert f[ij[0]]*f[ij[1]]<=V[i]
for x,i in [('2',2),('3',3),('I',3),('5',5)]:assert 4*pmax*f[x]**2<=V[i]**2
def path(x,i):
 for _ in range(i):x=D(x)
 return x
assert path(r,1)<=min(q['P'],q['B'])
assert path(r,3)<=min(q['3'],q['I'])
for x in (r,n1):
 for i,code in [(1,'E'),(2,'2'),(3,'4')]:assert path(x,i)<=q[code]
 assert F(59,100)<=path(x,4)<=q['5']
h=1-(r/(1+r))**2
assert path(r*h/(p+r*h),3)<=q['J']
assert F(59,100)<=D(q['5'])<=D(F(59,100))<=q['5']
assert all(16*r*r*p*p*V[i-4]/V[i]<F(46,100) for i in (4,5))
assert (3*r*r/(1-r**3)+1/(4-pmax))<F(693,1000)*F(63,10)
print('All product margins passed')
```

</details>

<details>
<summary>Local gains, stopping estimates and thresholds <code>prefix.py</code></summary>

```python
"""Exact checks for the Bernoulli product prefix at p=.19368973."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as Q

def check_prefix():
    p=Q('.19368973')
    r=1-p
    u=p/(1-r**3)
    v=1/(1+r)
    # Binary logarithm bounds via 24 terms of the odd series.
    def logs(x):
        assert x>=1
        t=(x-1)/(x+1)
        lo=2*sum(t**(2*j+1)/(2*j+1) for j in range(24))
        return lo,lo+2*t**49/(49*(1-t*t))
    l2,h2=logs(Q(2))
    L,U=Q('.693'),Q('.694')
    assert L<l2<h2<U
    al,ah=logs(1/(4*p))
    bl,bh=logs(1/r)
    lo,hi=al/h2,ah/l2
    klo=(1-bh/l2)/(1+hi)
    khi=(1-bl/h2)/(1+lo)
    assert Q('.368180')<lo<hi<Q('.368181')
    assert Q('.5038859')<klo<khi<Q('.503886')
    assert Q('2.9845760616308')<1+1/khi<1+1/klo<Q('2.9845760616309')
    assert Q('2.9893666288745')<2+lo+2*bl/h2<2+hi+2*bh/l2<Q('2.9893666288747')
    # The final thresholds. The slope exceeds the derivative at and above d.
    assert Q('2.984576061630835')<1+1/khi<1+1/klo<Q('2.984576061630836')
    for c,d in [('2.984575',5_500_000_000),('2.98457518',6_500_000_000),
                ('2.9845752',7_000_000_000),('2.984576',110_000_000_000),
                ('2.98457606',5_000_000_000_000)]:
        rate=1-khi*(Q(c)-1)
        assert rate*d>80*(4*d+1).bit_length() and rate*d*L>80
    # The WP interpolation and adversary price inequalities.
    for z in (Q(0),Q('.368181')):
        b=1-Q('.5038859')*(1+z)
        s,l,g=Q('.27350'),Q('.02884'),Q('.285')
        assert max(z*(3-g),z*(Q('2.5')+s-2*l),z*(2+2*s),
                   b+3*z/2,2*b+z*(1+l))<1
    root=lambda p:8*p**3-24*p**2+25*p-4
    assert root(p)<0<root(p+Q('1.544e-7'))
    assert Q('6.3')*Q('1.544e-7')<Q('9.73e-7')
    x0=(2-p)/(4-p)
    D=p*r/(2-p)
    # Bonus and spare bounds.
    y=p/4
    assert Q('.06')<y/U and (y+y*y/(2*(1-y)))/L<Q('.072')
    assert (p/2+(p/2)**2/2)/U>Q('.146') and (p/2)/(1-p/2)/L<Q('.16')
    assert 1+12*Q('.16')<3 and p*r/5-Q('.002')<Q('.030')
    assert Q('.013')<x0*D<Q('.042') and D<Q('.087')
    assert Q('.013')<L*p*r*(1-2*p)/5<U*p*r*(1-2*p)/5<Q('.014')
    # Opening costs before taking positive parts.
    F=Q('3.825')
    G=Q('3.27')
    CB=lambda w:1+2*r-(u+2*(u-p)+F)*w
    CD=lambda t:1+2*(1-v)-(1-2*(v-p)+G)*t
    w=Q('.3711')
    assert p/(p+r*u)>w and p+(u-p)*w>Q('.2728')
    assert Q('.407')<u<Q('.408') and v-(v-p)*u==u
    assert CB(w)<Q('.884')
    assert r**10<Q('.12') and r**4<Q('.43') and r**3>Q('.52')
    # Critical window around 1/2.
    lo=Q('.48')
    hi=Q('.52')
    assert CB(lo)<Q('.38') and CD(lo)<Q('.38')
    assert lo/(1-u)>Q('.80')
    assert 1-lo/r<Q('.4047') and (v-Q('.4047'))/(v-p)>Q('.413')
    assert CD(Q('.413'))<Q('.43')
    assert (1-hi/r-p)/(u-p)>Q('.75') and CB(Q('.75'))<0
    assert 2*lo+p-1+2*r*lo-Q('.884')>Q('.04')
    assert 2*lo+p-1>Q('.15') and 2*r*lo>Q('.77')
    assert 3*lo+p-1>Q('.6')
    assert 1-lo/(1-Q('.2728'))<Q('.34') and CD((v-Q('.34'))/(v-p))<0
    assert (1-w)*(1-Q('.2728'))<lo
    assert 1-lo/r**2<Q('.262') and CD((v-Q('.262'))/(v-p))<0
    # Affine lower bounds through the value and the absolute slope.
    half=Q('1/2')
    def affine(f,x,m,c):
        assert f(x)>Q(m)
        assert abs(f(x+1)-f(x))<c
    affine(lambda x:2*x+p-1-CD((v-1+x/r)/(v-p)),half,'.014',15)
    affine(lambda x:2*x-2*CB((r*r-x+(u-p)**2*w*w)/(2*r*(u-p))),half,'.0095',26)
    affine(lambda x:1-(1+G)*(1-x/r**2),half,'.0138',7)
    affine(lambda x:1-(1+F)*(1-x/(1-u)),x0,'.0368',9)
    assert r*r*(1-u)<Q('.39') and Q('.47')<x0<Q('.48')
    assert 1-(x0-Q('.02'))/(1-u)<Q('.234')
    assert x0<r*(1-u)-Q('.0035')
    lam=Q('.000035')
    assert Q('.8')*Q('2.88')*Q('.0035')**2-lam*F*p>Q('1.25e-6')
    for m,c,rate,target in (('.0095',26,'.9','2e-7'),('.0138',15,'.9','4e-7'),('.0368',9,'.8','1.25e-6')):
        assert lam*(Q(m)-lam*c*c/(4*Q(rate)*Q('2.88')))>Q(target)
    assert Q('.8')*Q('2.88')*Q('.02')**2-12*lam>Q('2e-6')
    assert Q('.8')*Q('2.88')*Q('.07')**2-40*lam>Q('2e-6')
    # All remaining contact cases.
    n=r/(1+r)
    assert 1-u<Q('.593') and r*r/(1+r+r*r)<Q('.265')
    assert n/(1-n**3)<Q('.491') and (n-n**3)/(1-n**3)<Q('.393')
    assert Q('2.88')*Q('.235')**2-Q('.072')>Q('.07')
    assert Q('2.88')*Q('.107')**2-Q('.030')>Q('.002')
    assert Q('2.88')*(half-r*Q('.393'))**2-Q('.030')>Q('.06')
    for j in range(2,7):
        for h in range(j+1):
            q=Q('.593')**h*Q('.491')**(j-h)
            b=Q('.146')*h-int(j==6)
            z=min(q,max(0,half-b/Q('5.76')))
            assert q<Q('.352') and Q('2.88')*(z-half)**2+b*z-Q('.072')*j>Q('.01')*j
    assert Q('.4')*Q('.01')-72*lam>6*Q('1.25e-6')
    assert Q('.4')*Q('.002')-6*lam>Q('1.25e-6')
    # Predictable drift. Coefficients refer to the indicated entropy reserve.
    assert 2*Q('.087')*Q('.352')-Q('.013')<Q('.049')
    assert 2*Q('.087')*Q('.491')-Q('.013')<Q('.073')
    for m,s in (('.049','.01'),('.073','.03'),('.014','.002'),('.042','.07')):
        assert Q(m)**2<Q('.25')*Q(s)
    assert D**2<Q('.027')*Q('.1')*Q('2.88')
    # Large-N range by successive lower bounds on log2(m+1).
    Lm=1
    for _ in range(4):
        Lm=(3*49_000_000*Lm+1).bit_length()-1
    assert Lm>=32 and 49_000_000*32>1_500_000_000
    assert 31+49_000_000*Q('9.73e-7')<79
    assert min(Q('.00004')*Q('.03'),Q('.002')*Q('.001'))>Q('9.73e-7')
    assert min(Q('1.25e-6')*Q('.8'),Q('2e-7')*5,Q('.1')*Q('1e-5'))==Q('1e-6')
    N=1500000000
    assert Q('.027')*(Q('.8')*N+6)+half*(Q('.005')*N+1500)<Q('.025')*N
    assert Q('.025')*half*(Q('1e-5')+Q(3,N))<Q('.00036')**2
    assert Q('.002')/Q('.199')<min(p-Q('.18'),Q('.21')-p)
    assert 1/(2*Q('.199')*L*Q('.18')*Q('.82'))<25
    assert Q('1.5')*25*Q('.025')<1
    # Ordinary component excess variance.
    for g in ((3,3,1),(7,12,6,1)):
        weights=[a*(p/r)**i for i,a in enumerate(g)]
        mu=sum(i*a for i,a in enumerate(weights))/sum(weights)
        assert sum((i-mu)**2*a for i,a in enumerate(weights))<Q('.305')*sum(weights)
    assert 2*D*Q('.593')<Q('.104')
    assert Q('.553')**2>Q('.305') and Q('.323')**2>Q('.104')
    assert (Q('.553')+Q('.323'))**2<Q('.77')
    assert Q('.77')*(Q('.8')*N+6)<Q('.62')*N
    assert 6*(Q('.8')*N+6)<Q('4.81')*N
    assert Q('3.2')**2*Q('4.81')<50 and Q('.18')**2*Q('4.81')<Q('.16')
    # Variance and tail bounds in the two regimes.
    assert Q('3.464')**2<12<Q('3.465')**2 and Q('.788')**2>Q('.62')
    assert (Q('3.465')+Q('.000052')+Q('.788')+Q('.2'))**2<20
    assert (1+(Q('.000052')+Q('.788')+Q('.2'))/Q('3.464'))**2<Q('1.7')
    assert N*Q('.000052')**2>4 and 39000**2>N
    assert 3*39000+2<Q('.00008')*N
    assert Q('.00008')+Q('.00036')+Q('.00045')+Q('.001')+Q('.0001')<Q('.002')
    for e,d in (('.00045','12'),('.001','50'),('.0001','.16')):
        assert 2*Q(e)**2/Q(d)>Q('3.3e-8')
    assert Q('3.3e-8')*49000000>Q('2.3')*U
    assert 2*Q('.005')**2*12/50>Q('1e-5')
    assert 2/(p*r*L*Q('.25'))<75
    assert Q('1e-5')*12*49000000>Q('2.3')*U
    assert (p/2-Q(1,N))/4>Q('.02')
    assert 3*25*20==1500 and 30+Q(1505,32)<79
    assert 3+3*Q('.001')+3*Q('.03')+5+Q(18,N)<9
    assert (p*r*4)/(p*p*3*N)<Q(1,2)
    assert 25*3*20==1500 and 75*3*Q('1.7')<1500
    assert 2+38*U<29 and 150<38*11*L and 3*1195>2**11
    print('All local, concentration and threshold comparisons passed.')

if __name__=='__main__':
    check_prefix()
```

</details>

Prepared with OpenAI Codex for independent review on Left to Solve.

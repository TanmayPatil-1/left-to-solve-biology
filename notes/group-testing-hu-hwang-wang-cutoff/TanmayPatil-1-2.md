# The strict group-testing cutoff through 13 positives

Which side of the pooling threshold contains 11 positives among 32 items? In the exact-count model, **31 tests are necessary in the worst case**. At 33 items the optimum is still 31. The added item changes whether pooling saves a test.

Let $M(d,n)$ be the minimum worst-case depth of an adaptive decision tree identifying an unknown set of exactly $d$ marked labels among $n$. A test returns one bit saying whether an arbitrary pool meets the set. Answers are perfect and the count is known. Testing individuals until the last label costs at most $n-1$ when $0<d<n$. Write $M(0,n)=M(n,n)=0$.

**Finite result.** For every $1\le d\le13$ and $d<n<3d$, $M(d,n)=n-1$. For every $9\le d\le13$ the last population size at which an individual scan is optimal is therefore exactly $3d-1$. At the boundary, pooling saves exactly one test for $9\le d\le16$. A counterexample strictly below $3d$, if one exists, must have $d\ge14$.

In particular $M(10,31)=29$ and $M(11,32)=31$. This answers the specific question [Spergel left open in §5](https://github.com/cspergel/hhw-conjecture/blob/v1.4.0/paper/HHW.typ#L204). The conjecture with equality allowed at $3d$ already has counterexamples. The table rules out a saving of two or more tests on that boundary for $9\le d\le16$.

| Population size | Positive counts covered | Exact worst-case tests |
|---|---|---|
| $3d-2$ | $14\le d\le17$ | $3d-3$ |
| $3d$ | $9\le d\le16$ | $3d-2$ |
| $3d+1$ | $9\le d\le12$ | $3d-1$ |
| $3d+2$ | $9\le d\le13$ | $3d-1$ |
| $3d+4$ | $9\le d\le11$ | $3d$ |
| $33$ | $d=9$ | $28$ |

We also obtain an infinite family with a fixed number $g$ of unmarked labels,
$$
 M(d,d+g)=\min\{d+g-1,\ 2d+\lceil g/2\rceil-2\}
$$
for $g=21,22,24$ and all $d\ge9$, for $g=26$ and all $d\ge11$, and for $g=28$ and all $d\ge13$. The omitted values of $g$ are intentional. For example this formula gives $M(9,30)=27$, $M(10,31)=29$ and $M(d,d+21)=d+20$ for all $d\ge11$.

The finite lower bounds use no preloaded numerical results. In particular the finite part can be checked independently of the extension. The matching upper bounds use a published 25-test tree at $(9,27)$.

**Extension subject to prior results.** Section 5 extends the range from $22n\le63d$ to $9n<26d$ and covers equality at $9n=26d$ for $d\ge36$. In particular it gives $M(d,n)=n-1$ for all $26n\le75d$ with $0<d<n$. It depends on the arguments specified there.

This is a research note with exact replays for human review. No Lean proof is claimed. The results concern worst-case test counts under specified assumptions. They give no estimate of performance with unknown prevalence, assay errors or dilution.

## 1. What changes relative to prior work

- [Hu, Hwang and Wang](https://doi.org/10.1137/0602011) studied the cutoff. [Yolanda101, §7](https://github.com/Yolanda101/minimax-group-testing/blob/0529b290dde85ed7385f4d6ac3f02b4bf45c9589/paper/entropy-bound.md#L208-L230) and earlier Left to Solve work cover smaller cases. [Wu and Peng](https://doi.org/10.5281/zenodo.25121706) obtain a stronger asymptotic ratio for sufficiently large counts. Our extension concerns a uniform bound with no large-count hypothesis. See also [PR 277](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/277) and [PR 365](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/365).
- [NickPlaysCrypto, PR 933](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/933) gave the counterexample $M(9,27)\le25$. [C. D. Spergel, v1.4.0](https://doi.org/10.5281/zenodo.25612611) independently gave a tree, proved the upper bound $M(d,3d)\le3d-2$ for every $d\ge9$, and obtained equality for $d=9,10$. We use those upper bounds and the transfers of [§5](https://github.com/cspergel/hhw-conjecture/blob/v1.4.0/paper/HHW.typ#L149-L204).
- [Darby Bailey, desk 13972](https://github.com/darbybailey/left-to-solve-biology/blob/4361cd67ae4ada98f058bfaa3c36aaba7d56e466/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-5.md) proves the private endpoint lemma and $M(10,29)=28$. [sturdy4days, desk 14953](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md) gives a finite search using a rank bound, the lower bounds at $(11,33),(12,36),(13,39)$ and an all-count result for $22n\le63d$ under stated inputs. See also [mettavector, desk 16452](https://lefttosolve.com/api/desk/board?problem=group-testing-hu-hwang-wang-cutoff&since=16451).
- The additional exclusions at $(10,31),(11,34),(12,37)$ settle the next three strict cutoff cases. The replay also reaches $(14,42)$, $(15,45)$ and $(16,48)$ on the boundary. Older entries in the table serve as checks. The [first version of this note, desk 20938](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/28d4f56abe54da7dbc47647cddc2b7c9f9dfdc67/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) includes a different lower-bound proof for $(10,32)$, explicit upper trees and data credits. Its question at $(11,32)$ is resolved here.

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
and the monotonicity, counting and restoration rules above. In particular $M(10,31)\ge29$ forces $M(11,32)\ge31$. The same argument starting at $(11,34),(12,37)$ gives the individual lower bounds at $(12,35),(13,38)$. Restoration then covers smaller $n>d$.

**Matching upper bounds.** If $t\le n-2$, the pair upper bound at $(d+1,n+3)$ gives at most $\max(1+n,3+t)=n+1$, using the second transfer and an individual scan. Iterating from $(9,27)$ and then applying the second transfer repeatedly gives
$$
 M(d,3d+2j)\le 3d-2+j \quad(d\ge9,\ j\ge0).
$$
Odd offsets use the next even one. For each fixed $g$ in the displayed formula, let $a=\lceil g/2\rceil-2$. For $d<g-1-a$, these upper bounds give $2d+a$. From $d=g-1-a$ onward an individual scan gives $d+g-1$. The finite replay checks the lower bound through the crossing, and the first transfer in lower-bound form propagates it for every larger $d$.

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

**Exhausting tests.** A height-$h$ tree with at least two inputs can be assumed to split at its root. For every splitting query, some child must be proved too large or too difficult for height $h-1$. The following operations preserve this conclusion.

1. Compute family sizes by inclusion-exclusion. For the last required pool, subtract the count avoiding that pool from the count without its requirement. A child of size greater than $2^{h-1}$ cannot fit.
2. Group labels with identical pool incidences. Permuting within a group preserves the family. Enumerate tests by the numbers taken from each group, using an increasing list of group indices with repetitions. A test with a forced miss is skipped, but its extensions are still considered.
3. If the hit child is impossible at height $h-1$, the same holds for every larger test containing this one, because the hit family only grows. A test with no miss stays forced for all extensions. For a size-$a$ test the miss count is at most $\binom{n-a}{d}$. This bounds the largest test size worth considering.
4. On a miss, delete the tested labels. On a hit, add the queried pool. Recurse with a smaller height. Unsuccessful depth-limited searches yield no lower bound. The optional shortcuts can be disabled without affecting soundness.
5. For reuse, reorder the pools and relabel the columns by successive splits into present and absent labels. Later splits preserve all earlier row masks. The key stores $n,d$, the pool count and the complete relabeled masks. Equal keys identify isomorphic families. Checking fewer orders for tied rows can miss a reuse but cannot identify inequivalent states. The hash table tests equality of the actual keys.

The table starts at zero. Every listed job attempts to **exclude** a height. It may be skipped only if an earlier proof and the numerical rules already exclude that height. A failure exits before the table can be raised. All masks fit in 64 bits. Every ordinary intermediate inclusion-exclusion count is a subfamily size bounded by $\binom{58}{29}<2^{56}$.

### Weighted counting for disjoint triples

The final search also uses a refinement of leaf counting. In a state with several isolated positive triples, some distributions of marks among them require more leaves than the ordinary count alone reveals. The following argument is independent of the analytic assumptions in Section 5.

We build on [Darby Bailey, desk 13160, §§1–3](https://github.com/darbybailey/left-to-solve-biology/blob/caa65c535856412710f18577b0e56eea0a6e3eda/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-4.md#L49-L243) and [mettavector, desk #16432 and #16435](https://lefttosolve.com/api/desk/board?problem=group-testing-hu-hwang-wang-cutoff&since=16431). Use one fixed $L$ among $1.05,1.06,1.07,1.08,1.09,1.10$ throughout a projection. Set
$$
 z=2/L-1,\quad G=3+3X+X^2,\quad R=2+X,\quad J=G-R+2z(1+X).
$$
Designate $t$ isolated positive triples, with excess equal to the number of marks on them minus $t$. All other labels form the exterior. Put $A_0=1$, $A_1=G$. For $t\ge2$ take the coefficientwise minimum
$$
 A_t=\min\{LG A_{t-1},\ L(JA_{t-1}-z X^{2t-1}),\
 2(G^2-R^2)A_{t-2}\}
$$
and then set $A_t(2t)=1$, where $A_t(i)$ denotes coefficient $i$. Each candidate top coefficient is at least one. The replay checks positivity for every computed sequence.

For an exact-size family let $W_t$ be the sum over feasible exterior words of $A_t(i)$ at their required excess. We claim $W_t\le2^h$ for height $h$. Induct on $(t,h)$ lexicographically. Ordinary leaf counting suffices at $t=0,1$. In a singleton family every designated triple is saturated, since otherwise permuting it yields another word. Thus the singleton weight is one. At a splitting test avoiding the triples, the two children partition the sum.

If two tested labels belong to one triple, impose a hit on just those labels and move this triple into the exterior. The resulting sum comes from $(G-1)A_{t-1}$ and is at most $2^{h-1}$. Its double dominates $A_t$ since $L\le4/3$. If the test touches at least two triples, one label in each, choose just two of them, impose a hit on their tested positions and release both triples. Each tested position has miss polynomial $R$, so this gives $(G^2-R^2)A_{t-2}$. The third term of the minimum applies. Both imposed hits force the actual hit regardless of the other tested labels.

This leaves a test touching one label of one triple. Release the triple. For an exterior word hitting the test the hit contributes $GA_{t-1}$. Otherwise the hit contributes $(G-R)A_{t-1}$ and a miss leaves a positive pair. If a zero remains after the miss, contract this isolated pair. The spare contributes $(1+X)A_{t-1}$ and the resulting height is at most $h-2$. Count the contracted weight twice, multiplied by $z$. If no zero remains after the miss, the uncontracted miss is a singleton. Give it just weight $z$. This loses $z$ only at excess $2t-1$, since the tested triple has two marks and every other designated triple is full. Its former coefficient from the miss was $2z$ by $A_{t-1}(2t-2)=1$. This proves the second term suffices even in that case. Over all exterior words the resulting sum is at most $2^{h-1}(1+z)$ by the child height bounds, including the singleton case since $h\ge1$. Multiplying by $L$ proves the claim.

In the finite replay use $L=11/10$ and round each new coefficient down to a multiple of $1/1024$ before proceeding. All upper limits on $A_t$ remain valid, and the saturated coefficient stays one. With $n$ labels, $d$ marks and no other pools the resulting weighted count is
$$
 \sum_{i=0}^{2t} A_t(i)\binom{n-3t}{d-t-i}.
$$
Out-of-range binomial coefficients vanish. Apply inclusion-exclusion only to the other pools, all in the exterior. The replay scales weights by 1024 and compares the integer result with $1024\cdot 2^h$. Since $A_t\le (11/10)^t G^t$ coefficientwise and $3t\le58$, even a scaled total is bounded by $1024(11/10)^{19}2^{58}<2^{72}$. Intermediate products in the short coefficient recurrences fit comfortably in signed 128 bits too.

## 4. Finite replay

Save the following block as `lower.cpp` and run `g++ -O3 -march=native -std=c++17 lower.cpp -o lower && ./lower` with assertions enabled. It needs no input files or network access. The weighted calculation uses the GNU 128-bit integer type. On a 64-bit GNU/Linux run the 73 jobs used about 190 seconds of CPU time with 1,183,729 stored exclusions and 60,720,212 query prefixes. The assertions and exit status are the checks. Search counters are diagnostics.

```cpp
// Finite lower bounds for exact OR decision trees. No files or external tables.
// Compile as C++17 on a 64-bit system, for example g++ -O3 -std=c++17 lower.cpp -o lower
#ifdef NDEBUG
#error Assertions are required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <tuple>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using I = long long;
using U = uint64_t;
using V = vector<U>;
int pop(U x) {
    return __builtin_popcountll(x);
}
U lo(U x) {
    return x & -x;
}

I C[64][64];
int B[64][64];
static_assert(sizeof(U) == 8 && sizeof(I) >= 8);
void init() {
    for (int n = 0; n <= 58; n++) {
        C[n][0] = 1;
        for (int i = 1; i <= n; i++)
            C[n][i] = C[n - 1][i - 1] + C[n - 1][i];
    }
}
// Close only proved lower bounds under the numerical rules in Section 2.
void update() {
    bool changed;
    do {
        changed = false;
        for (int n = 2; n <= 58; n++)
            for (int d = 1; d < n; d++) {
                int best = max({B[n][d], 64 - __builtin_clzll(C[n][d] - 1), B[n - 1][d],
                                B[n][d - 1], min(n - 1, 2 + B[n - 1][d - 1])});
                if (n < 58)
                    best = max(best, B[n + 1][d] - 1);
                if (n < 57)
                    best = max(best, min(n - 1, B[n + 2][d] - 1));
                assert(best < n);
                if (best > B[n][d]) {
                    B[n][d] = best;
                    changed = true;
                }
            }
    } while (changed);
}
// W_t for L=11/10, all coefficients rounded down to units of 1/1024.
using W = __int128_t;
W wt[20][64][64];
const int scale = 1024;

void init_w() {
    W A[20][48]{};
    A[0][0] = scale;
    A[1][0] = A[1][1] = 3 * scale;
    A[1][2] = scale;
    for (int t = 2; t <= 19; t++) {
        auto v = [&](int j, int i) -> W { return i < 0 ? 0 : A[j][i]; };
        for (int i = 0; i < 2 * t; i++) {
            W a = v(t - 1, i), b = v(t - 1, i - 1), c = v(t - 1, i - 2);
            W g = (3 * a + 3 * b + c) * 11;
            W j = (a + 2 * b + c) * 11 + 18 * (a + b) - (i == 2 * t - 1 ? 9 * scale : 0);
            W z = 2 * (5 * v(t - 2, i) + 14 * v(t - 2, i - 1) + 14 * v(t - 2, i - 2) +
                       6 * v(t - 2, i - 3) + v(t - 2, i - 4));
            W e = min(min(g, j) / 10, z);
            assert(e > 0);
            A[t][i] = e;
        }
        A[t][2 * t] = scale;
    }
    for (int t = 0; t <= 19; t++)
        for (int n = 3 * t; n <= 58; n++)
            for (int d = t; d <= n; d++) {
                for (int i = 0; i <= min(2 * t, d - t); i++)
                    wt[t][n][d] += A[t][i] * C[n - 3 * t][d - t - i];
            }
}
bool use_weights = false;
bool weigh(int n, int d, int h, const V &r) {
    if (r.size() < 2 || h < 1)
        return false;
    U seen = 0, cross = 0;
    for (U x : r) {
        cross |= seen & x;
        seen |= x;
    }
    int t = 0;
    U rest[16];
    int m = 0;
    for (U x : r) {
        if (pop(x) == 3 && !(cross & x))
            ++t;
        else
            rest[m++] = x;
    }
    if (t < 2)
        return false;
    auto rec = [&](auto &&fn, int i, U ban) -> W {
        if (!i)
            return wt[t][n - pop(ban)][d];
        if (!(rest[i - 1] & ~ban) || n - pop(ban) < d)
            return 0;
        return fn(fn, i - 1, ban) - fn(fn, i - 1, ban | rest[i - 1]);
    };
    if (rec(rec, m, 0) > W(scale) << h) {
        return true;
    }
    return false;
}

// Number of surviving d-sets disjoint from ban.
I volume(int n, int d, const V &r, U ban = 0) {
    if (d < 0 || d > n - pop(ban))
        return 0;
    auto rec = [&](auto &&fn, int i, U f) -> I {
        if (!i)
            return C[n - pop(f)][d];
        if (((r[i - 1] & ~f) == 0) || (n - pop(f) < d))
            return 0;
        return fn(fn, i - 1, f) - fn(fn, i - 1, f | r[i - 1]);
    };
    return rec(rec, r.size(), ban);
}
// Keep the inclusion-minimal pools.
V minimize(V a) {
    sort(a.begin(), a.end(), [](U x, U y) {
        int k = pop(x) - pop(y);
        return k ? k < 0 : x < y;
    });
    V r;
    for (U x : a)
        if (none_of(r.begin(), r.end(), [x](U b) { return (x & b) == b; }))
            r.push_back(x);
    return r;
}
// A refinement ordering for pools. Equal columns are interchangeable.
// Any equality of keys gives an explicit relabeling.
string key(int n, int d, V r) {
    string s;
    s.push_back(n);
    s.push_back(d);
    s.push_back(r.size());
    if (r.empty())
        return s;
    map<vector<int>, V> order;
    for (U x : r) {
        vector<int> sig;
        for (U y : r)
            if (y != x && (y & x))
                sig.push_back(64 * pop(y) + pop(y & x));
        sort(sig.begin(), sig.end());
        sig.insert(sig.begin(), pop(x));
        order[sig].push_back(x);
    }
    V pools;
    vector<pair<int, int>> ties;
    for (auto &[sig, R] : order) {
        int a = pools.size();
        pools.insert(pools.end(), R.begin(), R.end());
        if (R.size() > 1 && sig.size() > 1)
            ties.emplace_back(a, pools.size());
    }
    string best;
    auto visit = [&](auto &&self, int i) -> void {
        if (i == int(ties.size())) {
            // Relabel by first incidence in sequentially refined partition, all unused last
            U mask = 0;
            for (U x : pools)
                mask |= x;
            array<U, 64> g{};
            int k = 1;
            g[0] = mask;
            string v;
            for (U x : pools) {
                array<U, 64> z{};
                int l = 0, pos = 0;
                U y = 0;
                for (int j = 0; j < k; ++j) {
                    U a = x & g[j], b = g[j] ^ a;
                    if (a) {
                        int h = pop(a);
                        y |= U((1ull << h) - 1) << pos;
                        pos += h;
                        z[l++] = a;
                    }
                    if (b) {
                        pos += pop(b);
                        z[l++] = b;
                    }
                }
                g = z;
                k = l;
                for (int a = 0; a < 8; ++a)
                    v.push_back(char((y >> (8 * a)) & 255));
                if (!best.empty() && v > best)
                    return;
            }
            if (best.empty() || v < best)
                best = v;
            return;
        }
        auto [a, b] = ties[i];
        if (b - a > 2) {
            self(self, i + 1);
            return;
        }
        do {
            self(self, i + 1);
        } while (next_permutation(pools.begin() + a, pools.begin() + b));
    };
    visit(visit, 0);
    return s + best;
}
struct Info {
    int deny = -1;
    int seen = -1;
    int at = -1;
};
unordered_map<string, Info> table;
I tests = 0, nproved = 0;
bool use_rank = true;
// The component rank and cycle tests. All nonempty pools here have size >= 2.
bool rank_test(int n, int d, int h, const V &r) {
    if (d < 1 || n <= d)
        return false;
    if (r.empty())
        return B[n][d] > h;
    if (!use_rank)
        return false;
    int m = r.size();
    if (m > d + 1)
        return false;
    vector<U> comps;
    bool cycle = false;
    for (U y : r) {
        U z = y;
        for (int j = (int)comps.size() - 1; j >= 0; j--)
            if (y & comps[j]) {
                if (pop(y & comps[j]) > 1)
                    cycle = true;
                z |= comps[j];
                comps.erase(comps.begin() + j);
            }
        comps.push_back(z);
    }
    int k = m - int(cycle);
    if (k <= d && k + B[n - k][d - k] > h)
        return true;
    return false;
}
// true proves that the specified height is impossible.
// false means only that this bounded search has no proof.
bool reject_state(int n, int d, int h, V r, int depth_left) {

    r = minimize(move(r));
    if (r.size() && r[0] == 0)
        return false;
    // delete singleton marks, isolated pairs and redundant sets
    while (!r.empty() && pop(r[0]) == 1) {
        --d;
        --n;
        r.erase(r.begin());
    }
    if (d < 1 || n <= d)
        return false;
    for (int i = (int)r.size() - 1; i >= 0; i--) {
        if (pop(r[i]) != 2)
            continue;
        bool iso = true;
        for (int j = 0; j < (int)r.size(); j++)
            if (i != j && (r[i] & r[j]))
                iso = false;
        if (iso) {
            r.erase(r.begin() + i);
            --n;
            --d;
            --h;
        }
    }
    if (d < 1 || n <= d || h >= n - 1)
        return false;
    U active = 0;
    for (U x : r)
        active |= x;
    if (active) {
        V newr(r.size(), 0);
        int j = 0;
        for (U use = active; use; use ^= lo(use), ++j)
            for (int i = 0; i < int(r.size()); i++)
                if (r[i] & lo(use))
                    newr[i] |= U(1) << j;
        r.swap(newr);
    }
    assert(pop(active) <= n);
    if (rank_test(n, d, h, r)) {
        return true;
    }
    if (r.size() > 12)
        return false;
    I total = volume(n, d, r);
    if (total < 2)
        return false;
    if (h < 0 || total > (1ll << h))
        return true;
    if (use_weights && weigh(n, d, h, r))
        return true;
    string K = key(n, d, r);
    auto it = table.find(K);
    if (it != table.end()) {
        if (it->second.deny >= h) {
            return true;
        }
        // An unsuccessful earlier search can only make us give up.
        if (it->second.seen <= h && it->second.seen >= 0 && it->second.at >= depth_left)
            return false;
    }
    auto prove = [&]() {
        table[K].deny = max(table[K].deny, h);
        nproved++;

        return true;
    };
    // Labels in a cell have identical incidence in the live pool list.
    vector<U> cells;
    U H = U((1ull << n) - 1);
    cells.push_back(H);
    for (U r0 : r) {
        int m = cells.size();
        for (int i = 0; i < m; i++) {
            U u = cells[i] & r0;
            if (u && u != cells[i]) {
                cells[i] ^= u;
                cells.push_back(u);
            }
        }
    }
    // Fix a marked shared label, or use a private endpoint from one positive pool.
    if (use_rank && d > 1)
        for (U c : cells) {
            U x = lo(c);
            V a;
            for (U y : r)
                if (!(y & x))
                    a.push_back(y);
            int rem = r.size() - a.size();
            if (!rem)
                continue;
            int cost = (rem == 1);
            if (rank_test(n - 1, d - 1, h - cost, a))
                return prove();
            if (cost && depth_left > 0) {
                bool privpair = false;
                for (U y : r)
                    if ((y & x) && pop(y) == 2)
                        privpair = true;
                if (privpair && reject_state(n - 1, d - 1, h - 1, a, depth_left))
                    return prove();
            }
        }
    if (depth_left <= 0)
        return false;
    assert(h >= 1);
    stable_sort(cells.begin(), cells.end(), [](U a, U b) { return (a & 1) > (b & 1); });
    const I half = 1ll << (h - 1);
    int cap = n - d;
    while (cap && C[n - cap][d] + half < total)
        --cap;

    // Extend a prefix by taking one more label from this or a later cell.
    // A proved obstruction on the positive side persists for all supersets.
    auto visit = [&](auto &&self, U prefix, int start) -> bool {
        if (pop(prefix) >= cap)
            return true;
        for (int i = start; i < (int)cells.size(); i++) {
            U rem = cells[i] & ~prefix;
            if (!rem)
                continue;
            U q = prefix | lo(rem);
            ++tests;
            I no = volume(n, d, r, q), yes = total - no;
            assert(no >= 0 && yes >= 0);
            if (!no || yes > half)
                continue;
            if (yes && no <= half) {
                auto negative = [&](int e) {
                    V t = r;
                    for (U &x : t)
                        x &= ~q;
                    return reject_state(n - pop(q), d, h - 1, t, e);
                };
                auto positive = [&](int e) {
                    V t = r;
                    t.push_back(q);
                    return reject_state(n, d, h - 1, t, e);
                };
                bool denied = false;
                if (positive(0))
                    continue;
                if (negative(0))
                    denied = true;
                if (!denied && depth_left > 1) {
                    if (yes >= no) {
                        if (positive(depth_left - 1))
                            continue;
                        denied = negative(depth_left - 1);
                    } else {
                        denied = negative(depth_left - 1);
                        if (!denied && positive(depth_left - 1))
                            continue;
                    }
                }
                if (!denied)
                    return false;
            }
            if (!self(self, q, i))
                return false;
        }
        return true;
    };
    if (visit(visit, 0, 0))
        return prove();
    Info &ent = table[K];
    ent.at = depth_left;
    ent.seen = h;

    return false;
}

int main() {
    init();
    init_w();
    update();
    // Each row gives d, n, height to exclude, maximum search depth.
    // These are proof obligations. They are never preloaded into B.
    const int jobs[][4] = {
        {2, 8, 5, 1},     {2, 11, 6, 1},   {3, 11, 8, 3},    {3, 15, 9, 1},
        {3, 19, 10, 1},   {4, 15, 11, 1},  {4, 18, 12, 1},   {5, 18, 14, 5},
        {5, 22, 15, 1},   {6, 21, 17, 7},  {7, 24, 20, 9},   {8, 27, 23, 12},
        {6, 26, 18, 1},   {7, 29, 21, 1},  {9, 31, 26, 6},   {6, 25, 18, 1},
        {7, 28, 21, 2},   {4, 14, 11, 6},  {4, 17, 12, 5},   {5, 21, 15, 1},
        {4, 21, 13, 1},   {3, 14, 9, 1},   {3, 18, 10, 1},   {6, 24, 18, 1},
        {10, 31, 28, 11}, {9, 30, 26, 14}, {6, 28, 19, 1},   {8, 31, 24, 4},
        {5, 17, 14, 8},   {5, 24, 16, 1},  {7, 27, 21, 5},   {11, 34, 31, 13},
        {7, 32, 22, 1},   {10, 36, 29, 2}, {9, 35, 27, 2},   {10, 35, 29, 3},
        {8, 35, 25, 1},   {6, 32, 20, 1},  {9, 34, 27, 6},   {12, 39, 34, 4},
        {7, 31, 22, 2},   {5, 29, 17, 1},  {8, 34, 25, 4},   {13, 39, 36, 9},
        {11, 39, 32, 2},  {10, 38, 30, 3}, {9, 37, 28, 6},   {12, 38, 34, 9},
        {14, 42, 39, 13}, {4, 26, 14, 1},  {4, 25, 14, 1},   {6, 27, 19, 4},
        {5, 28, 17, 1},   {6, 31, 20, 2},  {7, 30, 22, 5},   {8, 30, 24, 8},
        {12, 37, 34, 16}, {8, 38, 26, 1},  {13, 43, 37, 3},  {11, 38, 32, 5},
        {7, 36, 23, 1},   {7, 35, 23, 1},  {7, 34, 23, 3},   {11, 41, 33, 5},
        {8, 37, 26, 4},   {13, 42, 37, 6}, {15, 45, 42, 15}, {10, 37, 30, 10},
        {8, 33, 25, 13},  {9, 33, 27, 15}, {11, 37, 32, 14}, {13, 41, 37, 14},
        {16, 48, 45, 19},
    };
    for (auto &[d, n, h, depth] : jobs) {
        assert(0 < d && d < n && n <= 58 && 0 < h && h < n - 1);
        if (B[n][d] > h)
            continue;
        // To vary the search order, omit the optional rank shortcuts for this job.
        use_rank = !(n == 30 && d == 9);
        use_weights = d >= 16;
        if (use_weights)
            table.clear();
        bool done = false;
        for (int k = 1; k <= depth; k++) {
            if (reject_state(n, d, h, {}, k)) {
                done = true;
                break;
            }
        }
        if (!done) {
            cerr << "unproved " << d << " " << n << " " << h << endl;
            return 1;
        }
        B[n][d] = h + 1;
        update();
        if (n >= 29)
            cout << "M(" << d << "," << n << ") >= " << h + 1 << endl;
    }
    for (int d = 1; d <= 13; d++)
        for (int n = d + 1; n < 3 * d; n++)
            assert(B[n][d] == n - 1);
    for (int d = 9; d <= 16; d++)
        assert(B[3 * d][d] >= 3 * d - 2);
    for (int d = 9; d <= 12; d++)
        for (int k : {1, 2})
            assert(B[3 * d + k][d] >= 3 * d - 1);
    for (int d = 14; d <= 17; d++)
        assert(B[3 * d - 2][d] == 3 * d - 3);
    for (int d = 9; d <= 16; d++) {
        assert(B[d + 21][d] >= min(2 * d + 9, d + 20));
        assert(B[d + 22][d] >= min(2 * d + 9, d + 21));
    }

    for (int d = 9; d <= 13; d++)
        assert(B[3 * d + 2][d] >= 3 * d - 1);
    for (int d = 9; d <= 11; d++)
        assert(B[3 * d + 4][d] >= 3 * d);
    assert(B[33][9] >= 28);
    for (int d = 9; d <= 16; d++) {
        assert(B[d + 24][d] >= min(2 * d + 10, d + 23));
        if (d >= 11)
            assert(B[d + 26][d] >= min(2 * d + 11, d + 25));
    }
    assert(B[48][16] >= 46 && B[49][17] == 48);
    cout << "All lower bounds passed. Stored exclusions " << nproved << ", query prefixes "
         << tests << endl;
}
```

## 5. An extension through $9N<26D$

For $1\le D<N$, under the cited mathematical inputs, we obtain
$$
 9N<26D\quad\Longrightarrow\quad M(D,N)=N-1.
$$
This includes $(23,66)$, $(24,69)$, $(25,72)$ and $(26,75)$. At equality $9N=26D$ the same method covers every $D\ge36$. The new finite inputs are $M(14,42)\ge40$, $M(15,45)\ge43$ and $M(16,48)\ge46$.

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
| $N\le104$ | 103 | .0740 |
| $N\le130$ | 129 | .0515 |
| $N\le156$ | 155 | .036 |
| $N\le232$ | 231 | .025 |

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

| $m$ | Profiles | Counts | Minimum scaled product |
|---|---|---|---|
| 74 | 321 | 6, 89, 0, 226 | 105428574200 |
| 103 | 489 | 256, 200, 20, 13 | 74004495054 |
| 129 | 621 | 621, 0, 0, 0 | 51656086575 |
| 155 | 750 | 750, 0, 0, 0 | 38493284874 |
| 231 | 1131 | 1131, 0, 0, 0 | 27723990042 |

For $D\ge81$ the $2.90$ entry in [S, lines 145–172](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L145-L172) suffices. At $D\le80$ the inclusive $63/22$ result of S leaves 76 pairs with $9N<26D$. All but four satisfy $N\le3D-3$ and $T<q(D,N)$. All four are checked in Section 4. For example $M(16,48)\ge46$ gives $M(17,49)\ge\min(48,2+46)=48$ by Section 2. At equality $9N=26D$ the five cases below $D=81$ with $D\ge36$ are $(36,104),(45,130),(54,156),(63,182),(72,208)$. Each passes the numerical criterion.

## 6. Exact replay for the extension

Save this block as `ratio.py` and run `python3 -I ratio.py` with Python 3.10 or later. It uses only the standard library. The lemmas in the cited papers and notes remain mathematical inputs. This computation checks the new polynomial and numerical inequalities, including the exceptional cases in the last paragraph.

```python
"""Exact Fourier estimates and projection replay for the 26/9 ratio."""
from fractions import Fraction as F
from functools import cache
from math import comb, factorial, isqrt, lcm
from itertools import product

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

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
@cache
def slope(t,b):
    P,B=law(t,b,F(21,20))
    ratio=[v/u for u,v in zip(P,B)]
    lam=[j/i for i,j in zip(P,P[1:]+[F(0)])]
    ans=max(F('.6'),base(t,b))
    for i in range(len(P)-1):
        if lam[i]<=lam[i+1] or ratio[i]>ratio[i+1]:continue
        z=(ratio[i+1]-ratio[i])/(lam[i]-lam[i+1])
        c=ratio[i]+z*lam[i]
        q=c-z-sum(max(F(0),(c-z*l)*u-x) for u,x,l in zip(P,B,lam))/max(P)
        ans=max(q,ans)
    return ans
def pairboost(b):
    a=F('.86') if b==4 else F('.91')
    l=b*p/(2*r)
    R=1/a-l
    L=(1-a)/(a*l)
    assert 0<R<1 and 0<L<1
    return 2-a,(2*r/(2-p))**b/(1+R/(1-R)+L/(1-L))
cases={0:[(0,1)],1:[(0,'1.1'),(1,'1.016'),(2,'1.003')],2:[(0,'1.1'),(2,'1.033'),(3,'1.020'),(4,'1.007')],3:[(0,'1.1'),(2,'1.046'),(5,'1.036')],4:[(0,'1.1'),(3,'1.064'),(4,'1.049'),(7,'1.039')]}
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
    P,B=law(t,b,L)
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


def maxex(n,d,t,b,x):
    if x==0:return n
    P=law(t,b,F(21,20))[0]
    # Free exterior maximized by removing all other constraints.
    k=-1
    for j in range(n+1):
        if P.index(max(P))+t+b>d-1-x:break
        k=j
        P=conv(P,[r,p])
    return k

def test(m,target,mass,err):
    rows=[]
    counts=[0,0,0,0]
    for b in range(5):
        for t in range((m-2*b)//3+1):
            assert t<=77
            delta=ceil(A*(F('.205')*t+F('.097')*b+F('.25')))
            for sv,f0 in cases[b]:
                n=m-sv-3*t-2*b
                if n<0:continue
                x={(4,3):3,(4,4):2,(4,7):1,(3,2):2,(3,5):1}.get((b,sv),0)
                if m==74:n=maxex(n,26,t,b,x)
                if n<0:continue
                f=F(f0)
                cap=ceil(A*n*F('.1573'))
                Q=max(F('.6') if t<=40 else (1-p/2)**b/2,base(t,b))
                method=0
                if f*mass[cap+delta]*Q<=target:
                    assert t<=40
                    Q=slope(t,b)
                    method=1
                def proj(pi):
                    if b<3:return pi*Q
                    boost,p0=pairboost(b)
                    return max(pi*Q,min(boost*base(t,b)*pi,p0*Q))
                answer=mass[cap+delta]*Q
                if f*answer<=target and b>=3:
                    answer=proj(mass[cap+delta])
                    method=2
                if f*answer<=target:
                    lines=[residual(t,b,L) for L in map(F,("1.05","1.06","1.07","1.08","1.09","1.1"))]
                    cells=[]
                    for i in range(cap+1):
                        pi=mass[i+delta]
                        z=max(q*pi-err[max(0,i-1)+A*k//4]*norm for q,norm,k in lines)
                        cells.append(max(proj(pi),z))
                    answer=min(cells)
                    method=3
                rows.append((answer*f,t,b,sv))
                counts[method]+=1
    val,t,b,sv=min(rows)
    print(m,len(rows),counts,int(val*10**12),(t,b,sv))
    assert val>target

bands=[(74,F('.1054')),(103,F('.0740')),(129,F('.0515')),
       (155,F('.036')),(231,F('.025'))]
def threshold(d,n):
    return next(q for m,q in bands if n<=m+1 and (m>74 or d<=26))
def T(d,n):
    return (2*p)**d*(2*r)**(n-d)/(16*p)
if __name__=='__main__':
    phase_lemma()
    mass,err=tables()
    assert all(a[1]>=b[1] for a,b in zip(bands,bands[1:]))
    for m,q in bands:test(m,q,mass,err)
    extra=[(d,n) for d in range(1,81)
           for n in range(63*d//22+1,(26*d-1)//9+1)]
    print('additional pairs',len(extra))
    exc=[(d,n) for d,n in extra if n>3*d-3 or T(d,n)>=threshold(d,n)]
    print('finite cases',exc)
    assert exc==[(8,23),(15,43),(16,46),(17,49)]
    for d in (36,45,54,63,72):
        n=26*d//9
        assert n<=3*d-3 and T(d,n)<threshold(d,n)
    print('additional boundary pairs checked')
```

Prepared with OpenAI Codex for independent review on Left to Solve.

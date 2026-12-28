# When does it help to pool a retest with a fresh sample?

**Research note for [Left to Solve Biology](https://lefttosolve.com/biology/p/group-testing-hu-hwang-wang-cutoff) · TanmayPatil-1 · developed with OpenAI Codex (GPT-6)**

A sample can be tested at most twice. Can a strategy save tests by putting a previously tested sample in a pool with an untested one? For a batch of 96 with at most four positives, the answer in the noiseless model is **yes, exactly two tests**. With pools of at most six, the worst-case optimum falls from 34 to 32. Allowing larger pools cannot improve either number.

| Maximum pool size | 2 | 3 | 4 | 5 | 6 | Unrestricted |
|---|---:|---:|---:|---:|---:|---:|
| No pooling of previously tested with fresh samples | 54 | 41 | 36 | 35 | 34 | 34 |
| Mixing allowed | 53 | 40 | 35 | 33 | 32 | 32 |

Both rows allow the next test to depend on **all** previous answers. The difference isolates the mixing rule. For scale, test 16 disjoint pools of six and then individually retest every member of each positive pool. This uses at most 40 tests. When four pools are positive each has exactly one positive member, so the last member of each can be inferred. That simple two-round refinement uses at most 36 tests. The comparisons with 34 and 32 allow more rounds.

**Scope.** Any subset of at most $d$ labels among $n$ can be marked, including the empty set. A test on up to $K$ distinct labels reports whether any is marked. It costs one test, even for a singleton. Each label can appear at most twice on each realized path. We require exact recovery on every allowed input and minimize the maximum number of tests. A fresh label has appeared zero times. An old label has appeared once. A mixed test contains both kinds.

The count ceiling is a hard assumption. An estimated prevalence of 4% would not guarantee four or fewer positives. A fifth positive can invalidate the decoder. This is a mathematical benchmark for a decision rule. It provides no guarantee under measurement errors or dilution and assigns no price to delays, sample handling or verification of inferred results. The savings could be outweighed by waiting for feedback.

## Contribution and closest work

* [Vakil, Parnes and Raghavarao (1990)](https://api.zbmath.org/v1/document/4192920) studied nonadaptive testing for up to two defectives when every item occurs exactly twice. The linked zbMATH summary specifies those restrictions. Graph approaches to two-defective search also predate this work, for example [Andreae (1991)](https://doi.org/10.1016/0012-365X%2891%2990003-K).
* [Tan and Scarlett, Theorem 7, Section II-B2 and (36)](https://arxiv.org/abs/2004.03119) give a zero-error adaptive construction with a use bound and allow an upper bound on the number of positives. Their splitting approach with two uses and initial pools of six gives the 40-test benchmark above. [Gebhard et al.](https://arxiv.org/abs/2004.11860) discuss constraints on divisibility and pool size. [Aldridge](https://arxiv.org/abs/2005.06617) considers a two-stage design with individual confirmation under a prevalence model.
* The reviewed [Hu–Hwang–Wang statement](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1390) has an exactly known count and permits unlimited reuse. The [main-target Lean proof](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/529d30505825d537161daf68b53ed8b74f861c13/proofs/group-testing-hu-hwang-wang-cutoff.lean) is separate. My [earlier note on two uses and the number of rounds](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/735718ffb69b4d6af47817bca1dec4e328ea2af8/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-3.md) gives exact formulas at caps two and three for $d\ge4$, and a simpler capacity recurrence proved exact for $d\ge K+2$. Its general lower bound discards a constraint at the last possible extra mark.

Here I retain that constraint using a graph of possible pairs of extra marks. This gives an **exact finite recurrence for every $K,d\ge1$** and measures the effect of permitting mixed tests. For at most two marks I derive different sharp leading constants with and without mixing. I found no matching result in the sources checked. The priority search is incomplete. The proposed contribution is the sufficient description of the remaining possibilities, the optimization based on it and the resulting comparison.

## A nine-label example that can be checked by hand

With at most two marks among $A,B,C,1,2,3,4,5,6$, six tests suffice with cap three. Without mixing, even an unrestricted pool size needs seven. The lower bounds follow from the recurrence below. The program also searches all legal strategies at cap three for this example.

One small tool is useful. With at most one mark among four fresh and two old labels, test three fresh together. On a hit, test two of the three separately and infer the third. On a miss, pair the last fresh label separately with each old label. The four possible answers identify either old label, the fresh one, or no mark. This takes three tests. Fewer labels of either kind are harmless. Ignore missing labels and treat their answers as negative.

1. Test $ABC$. On a miss, test the pair $1,2$. If that misses, scan $3,4,5,6$. Otherwise test $1$ alone. Either $1$ is marked or a miss identifies $2$. At most one more mark remains among the four fresh labels and possibly $2$. Use the three-test tool.
2. On a hit of $ABC$, test $A,1$ together. On a miss of that test, test $B$ alone. A hit identifies $B$ and a miss identifies $C$. At most one extra mark remains among $2,\ldots,6$ and possibly $C$. In the tool, treat one of the five fresh labels as old, using it at most once.
3. On a hit of both $ABC$ and $A,1$, test $1,2$ together. A miss forces $A$ and leaves at most one extra mark among $B,C,3,4,5,6$. Use the tool. A hit leaves just three individual tests. Read $B,C,2$. If $2$ is marked then $A,2$ are the two marks. Otherwise $1$ is marked and exactly one member of $ABC$ is marked, identified by the readings of $B,C$.

The third branch illustrates the information carried by the graph. After two hits, $A$ is exhausted. Among $B,C,1$ the extra pair can only be $\{B,1\}$ or $\{C,1\}$. Either pair implies that $A$ was absent. The permitted pairs specify how to recover a label that can never be queried again.

## Exact optimization for arbitrary pool caps

We first need a fact about labels with just one use left.

**One-use lemma.** Suppose there is exactly one mark in each of several disjoint groups of sizes $r_i$, plus at most one mark among $f$ optional labels. All combinations are possible. Each label has at most one use left. The optimum is

$$f+\sum_i(r_i-1).$$

Reading every optional label and all but one label in each group proves the upper bound. For the lower bound, induct on the number of remaining tests. Omit labels whose status is known. Two optional labels cannot share a test because they could be interchanged. An optional label cannot share with a group member, since a mark on that member hides the optional mark. Two members of the same group cannot share because interchanging the mark is invisible. In each case the test exhausts the labels in question.

On an optional singleton take the miss. On just one group member take the miss, shrinking its group. Each reduces the displayed quantity by one. If the test takes one member from each of two or more groups, take a hit. Consider the inputs in which every queried member is marked, or just one of those marks moves to another member of its group. In the latter case take no optional mark. Every one of these inputs hits. Projecting away the exhausted labels gives the old optional set enlarged by all the unqueried members of the touched groups, with at most one mark in the enlarged set. The untouched groups are independent as before. The quantity has not decreased. These choices prove the bound, since with zero tests there must be just one possibility.

### Describing all remaining inputs

Write $h$ for remaining tests and $x$ for the number of fresh labels. Among the old labels, record a multiset $G$ of disjoint **required groups** of sizes $r\ge2$. At least one member of each must be marked. The remaining old labels are optional. Our basic family consists of all sets meeting each required group with at most $|G|+b$ marks in total. Here $|G|$ counts groups with multiplicity, and $b\ge1$ is the number of spare marks.

Only when $b=1$ do we need an additional possibility. Keep a graph on the optional old labels. Allow **one edge** to be marked at both ends, in addition to exactly one mark per required group, with no further marks anywhere. The basic family remains available. The graph consists of $f$ isolated optional vertices and a multiset $B$ of disjoint complete bipartite graphs. A block $(a,c)$ allows every pair with one member in each of its two parts of sizes $a,c$. No pair within a part is allowed. At the start $b=d$, $G,B$ are empty, $f=0$ and $x=n$. When $b\ge2$ the graph has no edges.

Define

$$s=\sum_{r\in G}r+f+\sum_{(a,c)\in B}(a+c),\quad
t=h-s,\quad L=\sum_{r\in G}(r-1),\quad j=h-L.$$

Thus $s$ counts all old labels. The **capacity** $V(h,b,G,f,B)$ is the largest $x$ that can be handled with those parameters. The optimum is the first $h$ for which $V(h,d,\varnothing,0,\varnothing)\ge n$. We suppress the fixed $K$ and mixing rule. Removing fresh labels cannot make a strategy harder. Simulate them as known negatives, dropping them from all tests and skipping any empty tests.

Two structural restrictions follow by looking only at the basic family.

1. A test can contain at most one old label. Choose one mark per group avoiding the first old label. If the second is marked, adding the first is invisible. Otherwise adding one or the other gives identical answers. Both old labels are exhausted by this test, so later tests cannot distinguish the inputs.
2. If $b\ge2$, any old label tested must be alone. Mark a fresh companion in addition to a baseline of one per group avoiding the old label. Adding the old label is now invisible.

At least $s$ tests are necessary. To see this, ignore all fresh labels by fixing them negative. If a test misses all old labels it gives no information. On an optional probe choose a miss. On a required member choose a hit and retain only the basic family with that member fixed marked. The other members of its group are now optional. In either case a subfamily with $s-1$ old labels and the same $b$ remains. Induction gives the claim. At $h=s$ and $b\ge2$, capacity is zero. With any fresh labels outstanding, a fresh-only miss would violate the bound, and the same old singleton answers keep $h=s$ while leaving all fresh labels untouched.

### Computing one entry

Use only states with $h\ge s$. At $h=0$ the answer is zero. Otherwise maximize over the moves below. A query containing $k$ fresh labels removes those labels from the fresh count on both outcomes. Its score is **$k$ plus the smaller of the two child capacities**, each computed with $h-1$ tests. When a branch settles all the remaining fresh labels as negative, only its feasibility matters. Unmentioned state entries are unchanged.

**A. Fresh labels only.** This needs $t\ge1$ because of the miss. On a miss no old state changes.

* If $b\ge2$, a single fresh label gives score $1+$ the miss capacity, since a hit only lowers the ceiling. For $2\le k\le\min(K,t-1)$ a hit creates a required group of size $k$ and replaces $b$ by $b-1$. The upper limit on $k$ is necessary because a hit leaves $s+k$ old labels.
* If $b=1$, a hit forces exactly one mark in the new pool, exactly one per existing group and no others. By the one-use lemma this costs $L+k-1$ further tests. Take $k=\min(K,j)$, the largest feasible choice, since the miss capacity is independent of $k$.

**B. One optional old label and $k$ fresh labels.** Let $q$ be its graph degree. A miss deletes the old vertex and its incident edges. Any resulting isolated vertices join the $f$ labels.

* If $b\ge2$, $k=0$ and the hit is no harder than the miss.
* If $b=1$, a hit leaves exactly one mark per required group and at most one among the $q$ neighbors and the $k$ tested fresh labels. Every such choice is possible. When a tested fresh label is marked, the exhausted vertex was absent. Otherwise it was marked. The one-use lemma gives cost $L+q+k$ after the hit, so take $k=\min(K-1,j-1-q)$. This is nonnegative because the vertex and its neighbors are optional.

The score in both cases is $k$ plus the miss capacity.

**C. One member of a required group of size $r$ and $k$ fresh labels.** A miss shrinks the group to size $r-1$. If that size is one, its last member is known marked. Remove the group and that member, keeping $b$ unchanged.

On a hit, remove the group. If $k=0$, its other $r-1$ members become isolated optional labels. Otherwise $b=1$. Introduce the block $(r-1,k)$ on those $r-1$ members and the tested fresh labels. This update is exact.

* If the old member was marked, at most one extra mark is available under the basic rule. Any previously allowed edge also remains possible under the edge rule.
* If it was absent, the group and the test must both be hit. This forces one mark on each side of the new block and exactly one per other required group. No additional mark is possible. Conversely every new edge gives such an input.

The final answer therefore recovers the exhausted member too. It was absent exactly when the extra marks form a new edge. A hit leaves $s-1+k$ old labels. Try every $0\le k\le\min(K-1,t)$ when $b=1$, and just $k=0$ otherwise.

**Restriction.** To forbid mixing set $k=0$ in B and C. Then no block is created. Pooling two old labels is already impossible in the main states. In the one-use lemma the optimum uses only singletons. Consequently even a rule requiring every retest to be individual gives exactly the restricted optimum.

**Why the recurrence is exact.** Every unresolved label has either two uses or one. The masking arguments exhaust the possibilities for the next query. Each update describes precisely the projected family, with a way to reconstruct any removed marks. For singleton hits which only narrow a ceiling, the miss branch already determines the cost. The one-use lemma resolves the other terminal branches. Thus induction on $h$ bounds every strategy by the maximum score. Conversely, with $k$ queried fresh labels and the smaller child capacity in reserve, the chosen branches are executable. Smaller inputs follow by deleting fresh labels. Canonical sorting loses only the names of labels, which can be restored by relabeling. Together these arguments prove both directions.

Only group sizes, block sizes and counts are needed. In particular $|G|+|B|\le d-1$ along the recursion. Each block replaces a required group, and creating a required group consumes a spare mark. For fixed $d$, the number of states is polynomial in the test budget. For example, the entries specifying groups and blocks use at most $2(d-1)$ integers in $[0,h]$, along with $f$, remaining tests and a bounded number of patterns for fixed $d$. This bound can grow quickly with $d$.

### A useful simplification

When $b=1$, $G$ is empty, mixing is allowed and either the graph has no edges or $h\le K$, the answer is

$$V=t+\sum_{i=0}^{h-1}\min(K-1,i)-|E|,$$

where $|E|$ is the number of graph edges. Induct on $h$. A fresh-only move spends one unit of $t$ and takes $\min(K,h)$ fresh labels. An optional probe keeps $t$ unchanged. Its maximum companion count is $\min(K-1,h-1-q)$. If there are edges, the cap is nonbinding here and deleting a degree-$q$ vertex removes exactly $q$ from the edge penalty. Either type of available move gives the same total. This proves the shortcut used in the code.

## How large is the effect for at most two marks?

For this section only, remove the pool-size cap, keep the two-use limit and assume **at most two marks**. For budget $h$ let $C(h)$ be the maximum population. Use the subscript $0$ for the restriction forbidding mixed tests. Then

$$
\left|C(h)-\frac{3-\sqrt6}{2}h^2\right|\le4h,\qquad
\left|C_0(h)-\frac{3-\sqrt5}{4}h^2\right|\le4h.
$$

Inverting gives optimal costs of $1.90604\ldots\sqrt n+O(1)$ and $2.28825\ldots\sqrt n+O(1)$ respectively. Thus mixing saves about **16.7%** of the restricted worst-case test count in the limit. This concerns increasing $n$ at a fixed count ceiling and growing allowable pools. It does not predict a savings percentage at fixed prevalence or fixed pool size.

### Reducing to two scalar recurrences

Let $A(r,t)$ count the additional fresh labels that fit after a positive $r$-set, $r\ge2$, with $r+t$ tests left, no other old labels and one spare mark. For either rule the initial recursion becomes

$$
C(0)=0,\qquad C(h+1)=\max\left(1+C(h),\
\max_{2\le r\le h}\{r+\min(C(h),A(r,h-r))\}\right).
$$

Ignore an empty inner maximum. Define

$$S(t)=t(t+3)/2,\qquad B(r,t)=t+\binom{t+r-1}{2}.$$

First $A(2,t)=S(t)$. Probing one member of the pair alone gives this capacity. On a hit there is one optional old label and $t+1$ tests, giving $S(t)$ by the shortcut. A miss resolves the pair and gives one more place. With $p$ fresh companions, the hit score including those companions is $S(t)-p$. A fresh-only move contributes $t+1+A(2,t-1)=S(t)$ when $t>0$, by induction.

For $r\ge3$ take the maximum of the following options.

* A fresh-only move contributes $t+1+A(r,t-1)$ if $t>0$.
* For each integer $0\le p\le t$, probe one group member with $p$ fresh companions. The score is

$$\min\left(p+A(r-1,t),\ B(r,t)-(r-1)p\right).$$

Indeed the miss leaves $r-1$ in the group. A hit leaves $t-p$ units of slack with a graph having $(r-1)p$ edges and $r+t-1$ tests. The shortcut and adding back the $p$ companions give the second expression.

**Without mixing**, $A_0(r,t)=S(t)$ for every $r\ge2$. For an upper bound, use induction on $r+t$. A fresh-only move contributes at most $S(t)$. A probe of a group member must be alone. At $r\ge3$ take a miss, and at $r=2$ take a hit. In the latter case, with one optional old label and $t+1$ tests, a strategy without mixing has capacity at most the unrestricted $S(t)$. For achievability, spend $t$ fresh-only moves of sizes $t+1,t,\ldots,2$ along the miss path. A first hit leaves exactly one mark in each of two groups, solvable by the one-use lemma. If they all miss, scan the original $r$ labels. The sizes sum to $S(t)$.

### Bounding the positive branch

Set

$$F(r,t)=t^2/2+rt/2+r^2/6.$$

For every $r\ge2$ we have $A(r,t)\le F(r,t)+t$. If $2r\le3t$, we also have $A(r,t)\ge F(r,t)-(r+t)$.

For the upper bound induct on $r+t$. The base $r=2$ follows from $S$. In a fresh move the inductive upper bound leaves margin $(r-1)/2$. For a group probe, average the two terms bounding the minimum with weights $(r-1)/r$ and $1/r$. The variable $p$ cancels. After substituting the upper bound for $A(r-1,t)$, subtracting $F(r,t)+t$ and multiplying by $r$, the difference is $-r-t+5/6\le0$.

For the lower bound induct on $r$, starting at two. Take

$$D=F(r,t)-F(r-1,t)=t/2+r/3-1/6,\qquad p=\lfloor D\rfloor.$$

The condition $2r\le3t$ ensures $0\le p\le t$. Write $E=F(r-1,t)-(r-1+t)$. Since $p\ge D-1$, the miss term is at least $E+p\ge F(r,t)-(r+t)$. Since $B(r,t)-E=rD+t-1/6\ge rp$, the hit term is at least $E+p$ too.

### Bounding the initial population

Put $q=3-\sqrt6$ with mixing and $q=(3-\sqrt5)/2$ without. In either case $1/3\le q\le5/9$. For total budget $H=r+t+1$, compare the hit score $r+A(r,t)$ or $r+S(t)$ with the corresponding expression

$$P(H,r)=H^2/2-Hr/2+r^2/6,\qquad P_0(H,r)=(H-r)^2/2.$$

These are $F(r,t+1)$ and $(t+1)^2/2$. The preceding bounds give a hit score at most $P+4H$ in all cases and at least $P-4H$ if $2r\le3t$, with the same statements for $P_0$. Both expressions decrease on $0\le r\le H$ and at $r=qH$ equal $(q/2)H^2$ for their respective $q$.

Induct on $H$. For the upper bound take the hit if $r\ge qH$, and otherwise the miss, using $r+C(H-1)$ and the inductive upper estimate. A singleton uses $1+C(H-1)$ and satisfies the same upper bound. For the lower bound the claim follows from nonnegativity through $H=13$. From $H=14$ take $r=\lfloor qH\rfloor$. Then $r\ge2$ and $2r\le3(H-1-r)$. The hit estimate applies. On the miss, $r\ge qH-1$ and the inductive lower estimate give the claim. This proves the displayed bounds. For inversion, sandwich $n$ between the capacities at the minimum budget and one test less, then complete the square.

**Formal scope.** The Lean appendix defines the finite maxima explicitly as `TwoScale.values` and `TwoScale.count`. It proves the two displayed error bounds for those recursively defined functions. The identification of those functions with the testing problem, including the one-use lemma and the graph update, is the written proof above. Lean does not check that modeling step or the Python implementation.

## Reproducing the results

For 96 samples the next table gives three capacity checks per mark ceiling. Use the mixing rule. Column four excludes any strategy one test shorter. Column five gives the matching construction. Column six shows that a smaller pool cap fails. A cap of 96 already permits every possible pool on 96 labels.

| Ceiling $d$ | Optimum $h$ | Smallest sufficient cap $K$ | Cap 96 at $h-1$ | Cap $K$ at $h$ | Cap $K-1$ at $h$ |
|---:|---:|---:|---:|---:|---:|
| 1 | 14 | 11 | 91 | 99 | 95 |
| 2 | 20 | 8 | 92 | 96 | 91 |
| 3 | 26 | 7 | 91 | 96 | 92 |
| 4 | 32 | 6 | 92 | 96 | 93 |
| 5 | 37 | 6 | 91 | 96 | 94 |
| 6 | 42 | 6 | 92 | 96 | 95 |

For the main example with **no mixing**, 33 tests at cap 96 have capacity 91. At cap six, 34 tests have capacity 96. The replay below checks both policies at cap six.

### Replay instructions

Use Python 3.10 or newer with assertions enabled. The Python program is self-contained and uses the standard library. For the Lean part use the biology repository's pinned Lean and Mathlib 4.33.1. Inspect the blocks before running. From the root of that checkout set `note` to a local copy of this Markdown file.

```sh
set -eu
work=$(mktemp -d)
python3 -I - "$note" "$work" <<'PY'
import re, sys
from pathlib import Path
s = Path(sys.argv[1]).read_text(encoding="utf-8")
for lang,name in (("python","check.py"), ("lean","TwoScale.lean")):
    (src,) = re.findall(r"^```"+lang+r"\n(.*?)^```$",s,re.M|re.S)
    (Path(sys.argv[2])/name).write_text(src,encoding="utf-8")
PY
python3 -I "$work/check.py"
lake env lean -s 65536 -DautoImplicit=false -DrelaxedAutoImplicit=false "$work/TwoScale.lean"
```

* `program` implements the recurrence. The only pruning inside a descending loop over $k$ stops when even $k$ plus the miss capacity cannot improve an available score. The miss capacity is independent of $k$ within that loop. `table` prints the two tables and the critical capacities.
* `brute` uses direct input families and remaining use masks. It has no group or graph assumptions. It checks every nonconstant allowed query unless the binary leaf count rules it out. Expect 270 comparisons across both rules, all $1\le n\le8$, $1\le d\le\min(4,n)$ and $1\le K\le n$, plus $(9,2,3)$ for both rules. `scalar` checks the two-mark reduction against the general recurrence for budgets 0 through 100.
* `replay` traverses the policies on **all 3,469,497** possible inputs each, including the empty set. Queries are functions of the state reached from the previous answers. The lists of inputs are used to check the policies. At each branch it partitions actual subsets by the test answer. It checks the test count, pool size and individual use limits. At the final individual tests, distinct answer masks within each branch give an injective transcript and hence exact recovery. With the tie order in the program, 2,746,132 inputs take 32 tests with mixing and 1,856,471 take 34 without it. These are subset counts with no prevalence interpretation.
* `TwoScale.mixed_bound` and `TwoScale.separate_bound` should report only `propext`, `Classical.choice` and `Quot.sound`. The Markdown check on a research note only checks format.

Reviewers can challenge the lower bound by looking for a missed query type, a lost input during projection or an invalid use of the one-use lemma. For the upper bound the replay checks the 96-sample policies directly. The sharp leading constants also require the derivation of the scalar recurrences.

## Python checker

```python
"""Exact minimax capacity for two appearances per item. Python 3.10+."""

from functools import cache
from itertools import combinations
from collections import Counter

assert __debug__


def add(T, x):
    return tuple(sorted(T + (x,)))


def drop(T, x):
    i = T.index(x)
    return T[:i] + T[i+1:]


def program(K, mix=True):
    # State (h,b,G,f,B): tests, spare marks, mandatory sizes,
    # isolated optional labels, optional complete bipartite blocks.
    # Each move yields (fresh capacity, kind, index, fresh count).
    assert K >= 1

    @cache
    def cap(h, b, G=(), f=0, B=()):
        assert b >= 1 and h >= 0
        assert (not B or (b == 1 and mix)) and (not G or G[0] >= 2)
        s = sum(G) + f + sum(a+c for a,c in B)
        assert h >= s
        if h == 0 or (b >= 2 and h == s):
            return 0
        if b == 1 and not G and mix and (not B or h <= K):
            # No mandatory groups. When the cap does not bind,
            # each remaining edge costs exactly one place.
            return h-s + sum(min(K-1,i) for i in range(h)) - sum(a*c for a,c in B)
        return max(v for v, *_ in moves(h,b,G,f,B,True))

    def moves(h, b, G=(), f=0, B=(), prune=False):
        s = sum(G) + f + sum(a+c for a,c in B)
        t = h-s
        j = h-sum(r-1 for r in G)
        best = -1
        if t:
            miss = cap(h-1,b,G,f,B)
            if b == 1:
                k = min(K,j)
                best = miss+k
                yield miss+k, 'new', 0, k
            else:
                yield miss+1, 'new', 0, 1
                best = miss+1
                for k in range(min(K,t-1),1,-1):
                    if prune and k+miss <= best:
                        break
                    hit = cap(h-1,b-1,add(G,k),f,())
                    best = max(best,k+min(miss,hit))
                    yield k+min(miss,hit), 'new', 0, k

        if f:
            k = min(K-1,j-1) if b == 1 and mix else 0
            free = k+cap(h-1,b,G,f-1,B)
            best = max(best,free)
            yield free, 'free', 0, k

        for a,c in sorted(set(B)):
            C = drop(B,(a,c))
            for l,r in sorted({(a,c),(c,a)}):
                if l == 1:
                    miss = cap(h-1,b,G,f+r,C)
                else:
                    E = tuple(sorted((l-1,r)))
                    miss = cap(h-1,b,G,f,add(C,E))
                k = min(K-1,j-1-r)
                assert k >= 0
                best = max(best,k+miss)
                yield k+miss, 'block', (l,r), k

        for r in sorted(set(G)):
            U = drop(G,r)
            miss = cap(h-1,b,add(U,r-1) if r>2 else U,f,B)
            for k in range(min(K-1,t) if b == 1 and mix else 0, -1, -1):
                if prune and k+miss <= best:
                    break
                if k:
                    E = tuple(sorted((r-1,k)))
                    hit = cap(h-1,b,U,f,add(B,E))
                else:
                    hit = cap(h-1,b,U,f+r-1,B)
                best = max(best,k+min(miss,hit))
                yield k+min(miss,hit), 'group', r, k

    return cap, moves


def table():
    # Number of fresh items possible one test short, at optimum,
    # and one below the best pool cap. At K=1 the optimum is n.
    rows = [(1,14,11), (2,20,8), (3,26,7), (4,32,6),
            (5,37,6), (6,42,6)]
    for d,h,K in rows:
        a = program(96)[0](h-1,d)
        c = program(K)[0](h,d)
        e = program(K-1)[0](h,d)
        print('d h K / C(96,h-1) C(K,h) C(K-1,h):',d,h,K,'/',a,c,e)
        assert a < 96 <= c and e < 96

    for K in (2,3,4,5,6,96):
        for mix in (True,False):
            C,_ = program(K,mix)
            h = next(i for i in range(97) if C(i,4) >= 96)
            print('K, mixing allowed, tests, capacities:',K,mix,h,C(h-1,4),C(h,4))
            C.cache_clear()


def replay(K=6, mix=True, H=32, n=96, d=4):
    C,moves = program(K,mix)
    counts,steps = Counter(),Counter()
    assert C(H-1,d) < n <= C(H,d)
    labels = tuple(1<<i for i in range(n))

    def finish(A, h, read, twice):
        # Final tests are individual. Check transcript injectivity
        # directly, independent of the compressed state's decoder.
        if not A:
            return
        assert len(read) <= h and len(set(read)) == len(read)
        rows = sum(read)
        assert not (rows & twice)
        assert len({D & rows for D in A}) == len(A)
        counts[H-h+len(read)] += len(A)

    def visit(A,h,b,G,F,B,X,once,twice):
        if not A:
            return
        if not X:
            old = F + sum(G,()) + sum((u+v for u,v in B),())
            return finish(A,h,old,twice)
        gs = tuple(sorted(map(len,G)))
        bs = tuple(sorted(tuple(sorted((len(u),len(v)))) for u,v in B))
        state = (h,b,gs,len(F),bs)
        _,kind,idx,k = next(m for m in moves(*state)
                             if m[0] >= len(X) and
                             (m[3] <= len(X) or (b == 1 and m[1] != 'group')))
        k = min(k,len(X))
        new,Y = X[:k],X[k:]
        rest, free, blocks = G,F,B
        pivot,tail = 0,()
        if kind == 'group':
            g = next(g for g in G if len(g)==idx)
            rest = drop(G,g)
            pivot,tail = g[0],g[1:]
        elif kind == 'free':
            pivot,free = F[0],F[1:]
        elif kind == 'block':
            a,c = next((a,c) for a,c in B if tuple(sorted((len(a),len(c)))) ==
                       tuple(sorted(idx)))
            blocks = drop(B,(a,c))
            if len(a) != idx[0]:
                a,c = c,a
            pivot,tail = a[0],c
            if len(a)>1:
                blocks += ((a[1:],c),)
            else:
                free += c

        # Picked using only the state reached by the query history.
        Q = pivot | sum(new)
        assert h > 0 and 1 <= Q.bit_count() == k+int(bool(pivot)) <= K
        assert not (Q & twice)
        assert mix or Q.bit_count()==1 or not (Q & once)
        steps[kind, bool(k and pivot)] += 1
        both, used = twice | (once & Q), once | Q
        yes,no = [],[]
        for D in A:
            (yes if D & Q else no).append(D)
        A.clear()

        if kind == 'new':
            visit(no,h-1,b,G,F,B,Y,used,both)
            if b == 1:
                finish(yes,h-1,sum((g[:-1] for g in G),())+new[:-1],both)
            elif k == 1:
                visit(yes,h-1,b-1,G,F,B,Y,used,both)
            else:
                visit(yes,h-1,b-1,G+(new,),F,B,Y,used,both)
        elif kind == 'group':
            missed = rest+((tail,) if len(tail)>1 else ())
            visit(no,h-1,b,missed,F,B,Y,used,both)
            if k:
                visit(yes,h-1,b,rest,F,B+((tail,new),),Y,used,both)
            else:
                visit(yes,h-1,b,rest,F+tail,B,Y,used,both)
        else:
            visit(no,h-1,b,G,free,blocks,Y,used,both)
            if b == 1:
                finish(yes,h-1,sum((g[:-1] for g in G),())+tail+new,both)
            else:
                visit(yes,h-1,b-1,G,free,blocks,Y,used,both)

    inputs = [sum(D) for j in range(d+1) for D in combinations(labels,j)]
    size = len(inputs)
    visit(inputs,H,d,(),(),(),labels,0,0)
    assert sum(counts.values()) == size and max(counts) == H
    print('Cap, mixing, input count, histogram:',K,mix,size,sorted(counts.items()))
    print('Nodes by type and actual mixing:',sorted(steps.items()))
    C.cache_clear()


def brute(n, d, k, mix=True):
    # Bit i of a word says whether label i is marked. Bit w of a family
    # says whether the complete word w is still a possible input.
    words = range(1 << n)
    initial = sum(1 << w for w in words if w.bit_count() <= d)
    queries = [(q, sum(1 << w for w in words if w & q))
               for q in words if 1 <= q.bit_count() <= k]

    @cache
    def feasible(family, two, one, depth):
        size = family.bit_count()
        if size <= 1:
            return True
        if size > (1 << depth):  # Each remaining query has two answers.
            return False
        available = two | one
        limit = 1 << (depth - 1)
        for q, positive in queries:
            if q & ~available:
                continue
            if not mix and q & one and q & two:
                continue
            yes = family & positive
            no = family ^ yes
            # A constant answer cannot help: dropping the query saves
            # a test and leaves every label at least as many uses.
            if not yes or not no:
                continue
            if yes.bit_count() > limit or no.bit_count() > limit:
                continue
            # Spend a use of each queried label on both outgoing edges.
            t = two & ~q
            o = (one & ~q) | (two & q)
            if feasible(no, t, o, depth - 1) and feasible(yes, t, o, depth - 1):
                return True
        return False

    # Individual tests always suffice. A smaller tree must have at least
    # one leaf per input. Check every depth between those two bounds.
    bottom = (initial.bit_count() - 1).bit_length()
    best = next((h for h in range(bottom, n)
                 if feasible(initial, (1 << n) - 1, 0, h)), n)
    feasible.cache_clear()
    return best


def check_small():
    checked = 0
    for mix in (True,False):
        for K in range(1,9):
            C,_ = program(K,mix)
            for n in range(K,9):
                for d in range(1,min(4,n)+1):
                    h = brute(n,d,K,mix)
                    assert C(h-1,d) < n <= C(h,d), (n,d,K,mix,h)
                    checked += 1
            C.cache_clear()
        h = brute(9,2,3,mix)
        assert h == (6 if mix else 7)
        C,_ = program(3,mix)
        assert C(h-1,2) < 9 <= C(h,2)
        checked += 1
        C.cache_clear()
    print("Full OR-tree comparisons:",checked)
    assert checked == 270


def scalar(H,mix):
    # Direct, independent implementation of the two-mark recurrences.
    A = [[0]*(H+1) for _ in range(H+1)]
    for r in range(2,H+1):
        for t in range(H-r+1):
            if r == 2 or not mix:
                A[r][t] = t*(t+3)//2
            else:
                B = t+(t+r-1)*(t+r-2)//2
                V = max(min(p+A[r-1][t],B-(r-1)*p) for p in range(t+1))
                if t:
                    V = max(V,t+1+A[r][t-1])
                A[r][t] = V
    C = [0]
    for h in range(1,H+1):
        C.append(max([1+C[-1]] + [r+min(C[-1],A[r][h-1-r]) for r in range(2,h)]))
    return C


def check_scalar():
    for mix in (True,False):
        C,_ = program(100,mix)
        values = scalar(100,mix)
        assert all(v == C(h,2) for h,v in enumerate(values))
        print('Mixing allowed, capacities at h = 6, 20, 100:',mix,
              [values[i] for i in (6,20,100)])
        C.cache_clear()


if __name__ == '__main__':
    table()
    check_small()
    check_scalar()
    replay(6,True,32)
    replay(6,False,34)
```

## Lean bounds for the scalar recurrences

```lean
import Mathlib

namespace TwoScale

noncomputable def F (r t : ℝ) : ℝ := (3*t^2 + 3*r*t + r^2)/6

noncomputable def B (r t : ℝ) : ℝ := t + (t+r-1)*(t+r-2)/2

noncomputable def Separate (_r t : ℕ) : ℝ := (t : ℝ)*((t : ℝ)+3)/2

/-- Exact recurrence for the number of additional fresh labels after
a positive pool of r, with r+t tests left. The recurrence assumptions
are separate from the mathematical argument identifying the states. -/
structure Tail (A : ℕ → ℕ → ℝ) : Prop where
  base : ∀ t, A 2 t = Separate 2 t
  upper : ∀ r t : ℕ, 3 ≤ r →
    (0 < t ∧ A r t ≤ (t : ℝ)+1 + A r (t-1)) ∨
    (∃ p : ℕ, p ≤ t ∧ A r t ≤ (p : ℝ) + A (r-1) t ∧
      A r t ≤ B r t - ((r : ℝ)-1)*p)
  lower : ∀ r t p : ℕ, 3 ≤ r → p ≤ t →
    min ((p : ℝ) + A (r-1) t) (B r t - ((r : ℝ)-1)*p) ≤ A r t

/-- Outer recurrence. On a nontrivial pool, h tests remain after
the first query. We write h as r+t. -/
structure Outer (A : ℕ → ℕ → ℝ) (C : ℕ → ℝ) : Prop where
  zero : C 0 = 0
  upper : ∀ h : ℕ, C (h+1) ≤ 1+C h ∨
    ∃ r t : ℕ, 2 ≤ r ∧ r+t = h ∧ C (h+1) ≤ (r : ℝ)+C h ∧
        C (h+1) ≤ (r : ℝ)+A r t
  single : ∀ h : ℕ, 1+C h ≤ C (h+1)
  lower : ∀ r t : ℕ, 2 ≤ r →
    (r : ℝ)+min (C (r+t)) (A r t) ≤ C (r+t+1)

end TwoScale

namespace TwoScale

open Finset

noncomputable def best (m : ℕ) (v : ℕ → ℝ) : ℝ :=
  (range (m+1)).sup' (by exact ⟨0, mem_range.mpr (Nat.succ_pos m)⟩) v

private theorem attains (m : ℕ) (v : ℕ → ℝ) : ∃ p ≤ m, best m v = v p := by
  unfold best
  obtain ⟨p, hp, he⟩ := Finset.exists_mem_eq_sup'
    (show (range (m+1)).Nonempty from ⟨0, mem_range.mpr (Nat.succ_pos m)⟩) v
  exact ⟨p, Nat.le_of_lt_succ (mem_range.mp hp), he⟩

private theorem option_le (m : ℕ) (v : ℕ → ℝ) (p : ℕ) (hp : p ≤ m) :
    v p ≤ best m v := by
  exact Finset.le_sup' v (mem_range.mpr (Nat.lt_succ_of_le hp))

noncomputable def both (L : ℕ → ℝ) (r t p : ℕ) : ℝ :=
  min ((p : ℝ)+L t) (B r t - ((r : ℝ)-1)*p)

noncomputable def row (L : ℕ → ℝ) (r : ℕ) : ℕ → ℝ
  | 0 => best 0 (both L r 0)
  | t+1 => max (((t+1 : ℕ) : ℝ)+1 + row L r t) (best (t+1) (both L r (t+1)))

noncomputable def values : ℕ → ℕ → ℝ
  | 0 => fun _ => 0
  | 1 => fun _ => 0
  | 2 => Separate 2
  | r+3 => row (values (r+2)) (r+3)

theorem has_tail : Tail values := by
  constructor
  · intro t
    rw [values]
  · intro r t hr
    obtain ⟨k, h⟩ : ∃ k, r = k+3 := ⟨r-3, by omega⟩
    subst r
    have eq : values (k+3) = row (values (k+2)) (k+3) := by rw [values]
    rw [eq]
    have positive (ht : row (values (k+2)) (k+3) t ≤
        best t (both (values (k+2)) (k+3) t)) :
        ∃ p : ℕ, p ≤ t ∧ row (values (k+2)) (k+3) t ≤ (p : ℝ)+values (k+2) t ∧
        row (values (k+2)) (k+3) t ≤ B (↑(k+3 : ℕ)) t - ((↑(k+3 : ℕ) : ℝ)-1)*p := by
      obtain ⟨p,hp,hp'⟩ := attains t (both (values (k+2)) (k+3) t)
      rw [hp'] at ht
      exact ⟨p,hp, le_min_iff.mp ht⟩
    by_cases ha : row (values (k+2)) (k+3) t ≤ best t (both (values (k+2)) (k+3) t)
    · exact Or.inr (positive ha)
    left
    cases t with
    | zero => exact (ha (by rw [row])).elim
    | succ t =>
        refine ⟨Nat.succ_pos _, ?_⟩
        rw [row] at ha ⊢
        exact (max_le_iff.mpr ⟨le_rfl, le_of_not_ge (fun h => ha (max_le h le_rfl))⟩)
  · intro r t p hr hp
    obtain ⟨k, h⟩ : ∃ k, r = k+3 := ⟨r-3, by omega⟩
    subst r
    rw [show values (k+3) = row (values (k+2)) (k+3) by rw [values]]
    apply le_trans (option_le t (both (values (k+2)) (k+3) t) p hp)
    cases t with
    | zero => rw [row]
    | succ t => rw [row]; exact le_max_right _ _

noncomputable def choice (A : ℕ → ℕ → ℝ) (h : ℕ) (v : ℝ) (r : ℕ) : ℝ :=
  if 2 ≤ r then (r : ℝ) + min v (A r (h-r)) else 1+v

noncomputable def count (A : ℕ → ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | h+1 => best h (choice A h (count A h))

theorem has_outer (A : ℕ → ℕ → ℝ) : Outer A (count A) := by
  constructor
  · rw [count]
  · intro h
    obtain ⟨r,hr,he⟩ := attains h (choice A h (count A h))
    rw [count,he]
    unfold choice
    split_ifs with h2
    · right
      exact ⟨r,h-r,h2,by omega, add_le_add le_rfl (min_le_left _ _),
        add_le_add le_rfl (min_le_right _ _)⟩
    exact Or.inl le_rfl
  · intro h
    have hs := option_le h (choice A h (count A h)) 0 (Nat.zero_le _)
    rw [count]
    simpa [choice] using hs
  · intro r t hr
    have hs := option_le (r+t) (choice A (r+t) (count A (r+t))) r (by omega)
    rw [count]
    simpa [choice,hr] using hs

end TwoScale

namespace TwoScale

theorem tail_upper {A : ℕ → ℕ → ℝ} (a : Tail A) (r t : ℕ) (hr : 2 ≤ r) :
    A r t ≤ F r t + t := by
  generalize hs : r + t = s
  induction s using Nat.strong_induction_on generalizing r t with
  | h s ih =>
    have ht' : 0 ≤ (t : ℝ) := by positivity
    by_cases base : r = 2
    · subst r
      rw [a.base]
      unfold Separate F
      norm_num
      linarith
    have hr' : 3 ≤ (r : ℝ) := by exact_mod_cast (show 3 ≤ r by omega)
    rcases a.upper r t (by omega) with ⟨ht, fresh⟩ | ⟨p, _, left, right⟩
    · have prev := ih (r + (t-1)) (by omega) r (t-1) hr rfl
      rw [Nat.cast_sub ht, Nat.cast_one] at prev
      unfold F at prev ⊢
      linarith
    · have prev := ih (r-1 + t) (by omega) (r-1) t (by omega) rfl
      rw [Nat.cast_sub (show 1 ≤ r by omega), Nat.cast_one] at prev
      -- Weight the two constraints so the choice of p cancels.
      have step := mul_le_mul_of_nonneg_left
        (left.trans (add_le_add le_rfl prev)) (by linarith : 0 ≤ (r : ℝ) - 1)
      apply le_of_mul_le_mul_left _ (by linarith : 0 < (r : ℝ))
      unfold F at step ⊢
      unfold B at right
      linarith only [step, right, hr', ht']

theorem tail_lower {A : ℕ → ℕ → ℝ} (a : Tail A) (r t : ℕ) (hr : 2 ≤ r)
    (ht : 2*r ≤ 3*t) : F r t - ((r : ℝ)+t) ≤ A r t := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    have ht' : 1 ≤ (t : ℝ) := by exact_mod_cast (show 1 ≤ t by omega)
    by_cases base : r = 2
    · subst r
      rw [a.base]
      unfold Separate F
      norm_num
      linarith
    have hr' : 3 ≤ (r : ℝ) := by exact_mod_cast (show 3 ≤ r by omega)
    have bound : 2*(r : ℝ) ≤ 3*t := by exact_mod_cast ht
    have prev := ih (r-1) (by omega) (by omega) (by omega)
    rw [Nat.cast_sub (show 1 ≤ r by omega), Nat.cast_one] at prev
    -- Round down the increment F(r,t) - F(r-1,t).
    let D : ℝ := (t : ℝ)/2 + r/3 - 1/6
    let p := ⌊D⌋₊
    have hi : (p : ℝ) ≤ D := Nat.floor_le (by unfold D; linarith)
    have lo : D < (p : ℝ) + 1 := Nat.lt_floor_add_one D
    have fit : p ≤ t := by
      have h : (p : ℝ) ≤ t := hi.trans (by unfold D; linarith)
      exact_mod_cast h
    refine le_trans (le_min ?_ ?_) (a.lower r t p (by omega) fit)
    · unfold D at lo
      unfold F at prev ⊢
      linarith only [lo, prev]
    · have step := mul_le_mul_of_nonneg_left hi (by linarith : 0 ≤ (r : ℝ)-1)
      unfold D at step
      unfold F B
      linarith only [step, ht']

end TwoScale

namespace TwoScale

private theorem slope (r t : ℕ) (q : ℝ) (u : q ≤ 5/9) :
    q * ((r : ℝ)+t+1) ≤ (r : ℝ)+t+1 := by
  exact mul_le_of_le_one_left (by positivity) (by linarith)

theorem mixed_hi {A : ℕ → ℕ → ℝ}
    (aux : ∀ r t : ℕ, 2 ≤ r → A r t ≤ F r t + t)
    (q : ℝ) (u : q ≤ 5/9) (e : q^2 - 6*q + 3 = 0)
    (r t : ℕ) (hr : 2 ≤ r) (cut : q * ((r : ℝ)+t+1) ≤ r) :
    (r : ℝ) + A r t ≤ (q/2)*((r : ℝ)+t+1)^2 + 4*((r : ℝ)+t+1) := by
  have pr := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr cut)
    (show (r : ℝ)+q*(r+t+1)-3*(r+t+1) ≤ 0 by
      linarith only [slope r t q u, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t])
  have root := congrArg (fun x : ℝ => x * ((r : ℝ)+t+1)^2) e
  have bound := aux r t hr
  unfold F at bound
  ring_nf at root pr bound ⊢
  linarith only [root, pr, bound, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t]

theorem mixed_lo {A : ℕ → ℕ → ℝ}
    (aux : ∀ r t : ℕ, 2 ≤ r → 2*r ≤ 3*t → F r t - ((r : ℝ)+t) ≤ A r t)
    (q : ℝ) (u : q ≤ 5/9) (e : q^2 - 6*q + 3 = 0)
    (r t : ℕ) (hr : 2 ≤ r) (ht : 2*r ≤ 3*t) (cut : (r : ℝ) ≤ q * ((r : ℝ)+t+1)) :
    (q/2)*((r : ℝ)+t+1)^2 - 4*((r : ℝ)+t+1) ≤ (r : ℝ) + A r t := by
  have pr := mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr cut)
    (show (r : ℝ)+q*(r+t+1)-3*(r+t+1) ≤ 0 by
      linarith only [slope r t q u, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t])
  have root := congrArg (fun x : ℝ => x * ((r : ℝ)+t+1)^2) e
  have bound := aux r t hr ht
  unfold F at bound
  ring_nf at root pr bound ⊢
  linarith only [root, pr, bound, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t]

theorem mixed_q : let q : ℝ := 3-Real.sqrt 6
    1/3 ≤ q ∧ q ≤ 5/9 ∧ q^2 - 6*q + 3 = 0 := by
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 6 by norm_num)
  dsimp only
  refine ⟨?_,?_,?_⟩
  · nlinarith [Real.sqrt_nonneg 6]
  · nlinarith [Real.sqrt_nonneg 6]
  · nlinarith

theorem separate_hi (q : ℝ) (u : q ≤ 5/9) (e : q^2 - 3*q + 1 = 0)
    (r t : ℕ) (_hr : 2 ≤ r) (cut : q * ((r : ℝ)+t+1) ≤ r) :
    (r : ℝ) + Separate r t ≤ (q/2)*((r : ℝ)+t+1)^2 + 4*((r : ℝ)+t+1) := by
  have pr := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr cut)
    (show (r : ℝ)+q*(r+t+1)-2*(r+t+1) ≤ 0 by
      linarith only [slope r t q u, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t])
  have root := congrArg (fun x : ℝ => x * ((r : ℝ)+t+1)^2) e
  unfold Separate
  ring_nf at root pr ⊢
  linarith only [root, pr, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t]

theorem separate_lo (q : ℝ) (u : q ≤ 5/9) (e : q^2 - 3*q + 1 = 0)
    (r t : ℕ) (_hr : 2 ≤ r) (_ht : 2*r ≤ 3*t) (cut : (r : ℝ) ≤ q * ((r : ℝ)+t+1)) :
    (q/2)*((r : ℝ)+t+1)^2 - 4*((r : ℝ)+t+1) ≤ (r : ℝ) + Separate r t := by
  have pr := mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr cut)
    (show (r : ℝ)+q*(r+t+1)-2*(r+t+1) ≤ 0 by
      linarith only [slope r t q u, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t])
  have root := congrArg (fun x : ℝ => x * ((r : ℝ)+t+1)^2) e
  unfold Separate
  ring_nf at root pr ⊢
  linarith only [root, pr, Nat.cast_nonneg (α := ℝ) r, Nat.cast_nonneg (α := ℝ) t]

theorem separate_q : let q : ℝ := (3-Real.sqrt 5)/2
    1/3 ≤ q ∧ q ≤ 5/9 ∧ q^2 - 3*q + 1 = 0 := by
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 5 by norm_num)
  dsimp only
  refine ⟨?_,?_,?_⟩
  · nlinarith [Real.sqrt_nonneg 5]
  · nlinarith [Real.sqrt_nonneg 5]
  · nlinarith

end TwoScale

namespace TwoScale

private theorem outer_nonneg {A : ℕ → ℕ → ℝ} {C : ℕ → ℝ}
    (o : Outer A C) (h : ℕ) : 0 ≤ C h := by
  induction h with
  | zero => exact o.zero.ge
  | succ h ih => exact le_trans (by linarith) (o.single h)

-- The integer choice r = floor(q(h+1)) stays within the region in
-- which the lower estimate for the positive branch is available.
private theorem outer_split {q : ℝ} (l : 1/3 ≤ q) (u : q ≤ 5/9)
    {h : ℕ} (large : 13 ≤ h) :
    ∃ r t : ℕ, 2 ≤ r ∧ r+t = h ∧ 2*r ≤ 3*t ∧
      (r : ℝ) ≤ q * ((h : ℝ)+1) ∧ q * ((h : ℝ)+1) < (r : ℝ)+1 := by
  let r := ⌊q * ((h : ℝ)+1)⌋₊
  have hh : (13 : ℝ) ≤ h := by exact_mod_cast large
  have pos : 0 ≤ (h : ℝ)+1 := by positivity
  have low := mul_le_mul_of_nonneg_right l pos
  have high := mul_le_mul_of_nonneg_right u pos
  have down : (r : ℝ) ≤ q * ((h : ℝ)+1) := Nat.floor_le (by linarith only [hh,low])
  have up : q * ((h : ℝ)+1) < (r : ℝ)+1 := Nat.lt_floor_add_one _
  have valid : (2 : ℝ) ≤ r := by linarith only [hh,low,up]
  have room : 5*(r : ℝ) ≤ 3*h := by linarith only [hh,high,down]
  have ok : 5*r ≤ 3*h := by exact_mod_cast room
  exact ⟨r,h-r,by exact_mod_cast valid,by omega,by omega,down,up⟩

/-- The two one-sided tail estimates imply matching quadratic growth
of the outer recurrence, up to a linear error. -/
theorem outer_bound {A : ℕ → ℕ → ℝ} {C : ℕ → ℝ}
    (o : Outer A C) (q : ℝ) (l : 1/3 ≤ q) (u : q ≤ 5/9)
    (hi : ∀ r t : ℕ, 2 ≤ r → q * ((r : ℝ)+t+1) ≤ r →
      (r : ℝ) + A r t ≤ (q/2)*((r : ℝ)+t+1)^2 + 4*((r : ℝ)+t+1))
    (lo : ∀ r t : ℕ, 2 ≤ r → 2*r ≤ 3*t → (r : ℝ) ≤ q * ((r : ℝ)+t+1) →
      (q/2)*((r : ℝ)+t+1)^2 - 4*((r : ℝ)+t+1) ≤ (r : ℝ) + A r t)
    (h : ℕ) : |C h - (q/2)*(h : ℝ)^2| ≤ 4*(h : ℝ) := by
  induction h with
  | zero => simp [o.zero]
  | succ h ih =>
    obtain ⟨lower,upper⟩ := abs_le.mp ih
    rw [Nat.cast_succ,abs_le]
    constructor
    · by_cases large : 13 ≤ h
      · obtain ⟨r,t,valid,sum,room,down,up⟩ := outer_split l u large
        have eq : (r : ℝ)+t = h := by exact_mod_cast sum
        have hit := lo r t valid room (by rwa [eq])
        rw [eq] at hit
        have step := o.lower r t valid
        rw [sum,add_min] at step
        rw [le_sub_iff_add_le]
        apply le_trans _ step
        exact le_min (by linarith only [lower,up,l]) (by linarith only [hit])
      have small : (h : ℝ)+1 ≤ 13 := by exact_mod_cast (show h+1 ≤ 13 by omega)
      have pos : 0 ≤ (h : ℝ)+1 := by positivity
      have flat : (q/2)*((h : ℝ)+1) ≤ 4 := by
        linarith only [small,mul_le_mul_of_nonneg_right u pos]
      linarith only [mul_le_mul_of_nonneg_right flat pos,outer_nonneg o (h+1)]
    rcases o.upper h with one|⟨r,t,valid,sum,miss,hit⟩
    · have pos : 0 ≤ (h : ℝ) := by positivity
      linarith only [one,upper,l,mul_le_mul_of_nonneg_right l pos,pos]
    rcases le_total (r : ℝ) (q * ((h : ℝ)+1)) with small|large
    · linarith only [miss,upper,small,u]
    have eq : (r : ℝ)+t = h := by exact_mod_cast sum
    have bound := hi r t valid (by rwa [eq])
    rw [eq] at bound
    linarith only [hit,bound]

end TwoScale

namespace TwoScale

/-- Bounds on the explicit recurrences. The modeling step is proved in prose. -/
theorem mixed_bound (h : ℕ) :
    |count values h - ((3 - Real.sqrt 6)/2)*(h : ℝ)^2| ≤ 4*(h : ℝ) := by
  obtain ⟨l,u,e⟩ := mixed_q
  exact outer_bound (has_outer values) _ l u (mixed_hi (tail_upper has_tail) _ u e)
    (mixed_lo (tail_lower has_tail) _ u e) h

theorem separate_bound (h : ℕ) :
    |count Separate h - ((3 - Real.sqrt 5)/4)*(h : ℝ)^2| ≤ 4*(h : ℝ) := by
  obtain ⟨l,u,e⟩ := separate_q
  rw [show (3 - Real.sqrt 5)/4 = (3 - Real.sqrt 5)/2/2 by ring]
  exact outer_bound (has_outer Separate) _ l u (separate_hi _ u e)
    (separate_lo _ u e) h

end TwoScale

#print axioms TwoScale.mixed_bound
#print axioms TwoScale.separate_bound
```

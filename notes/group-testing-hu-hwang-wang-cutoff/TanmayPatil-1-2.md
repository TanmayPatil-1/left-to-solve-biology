# The cutoff for pooled testing with a known count

**With 10 marks among 46 labels, triples suffice to achieve the optimum of 34 tests.** An individual scan takes 45 tests in the worst case. Pairs and singletons need 37. Even with unrestricted pool sizes, 33 tests are impossible.

**With 17 marks, 50 items and 51 items both require 49 tests in the worst case.** At 50 items an individual scan is optimal. At 51 items pooling saves one test. We locate this transition for each known count from 9 through 17.

Consider an unknown set of exactly $d$ marked labels among $n$. A query to any subset returns one bit saying whether it contains a mark. Queries can depend on all earlier answers. Write $M(d,n)$ for the minimum worst-case number of queries needed to recover the entire set. If $0<d<n$, testing individuals until the last label takes at most $n-1$ tests. Write $M(0,n)=M(n,n)=0$.

**Finite result.** Individual testing is optimal for all $17^2=289$ pairs with $1\le d\le17$ and $d<n<3d$. At $n=3d$, pooling saves exactly one test for $9\le d\le19$. The last size at which an individual scan is optimal is therefore $3d-1$ for each $9\le d\le17$. A counterexample strictly below $3d$ would require at least 18 marks.

In particular $M(10,31)=29$ and $M(11,32)=31$. This settles the question [Spergel left open in §5](https://github.com/cspergel/hhw-conjecture/blob/v1.4.0/paper/HHW.typ#L204). His paper and earlier submissions already give counterexamples to the original conjecture at equality.

| Population size | Marked counts | Exact worst-case tests |
|---|---|---|
| $3d-2$ | $2\le d\le20$ | $3d-3$ |
| $3d-1$ | $1\le d\le17$ | $3d-2$ |
| $3d$ | $9\le d\le19$ | $3d-2$ |
| $3d+1$ | $1\le d\le16$ | $3d-1$ |
| $3d+2$ | $8\le d\le16$ | $3d-1$ |
| $3d+3$ | $1\le d\le9$ | $3d$ |
| $3d+4$ | $1\le d\le13$ | $3d$ |
| $33$ | $d=9$ | $28$ |

**Pools of at most three.** We give a strategy using only singletons, pairs and triples. For every $0<d<n$ it takes at most
$$
 \min\{n-1,\ 2d+\lfloor(n-2)/3\rfloor\}
$$
tests. Section 2 proves the bound by induction and identifies 106 pairs above $3d$ where even unrestricted pools cannot beat it. The smallest pool limit that attains the optimum is three in 72 cases and two in the other 34. With the pool limit of three, the formula is exact for every $n>d$ when $1\le d\le7$, using earlier finite bounds for the last two counts. We also characterize when the formula holds at every population size for any one fixed count.

**Saving three tests.** For every $d$, a population of $3d+4$ suffices to save three tests relative to the individual scan. For $1\le d\le9$ it is the first such size. Section 2 uses this result to narrow [Spergel’s question](https://github.com/cspergel/hhw-conjecture/blob/259b2442f1901b81461084cc92aec4bc6d734fe1/paper/HHW.typ#L200) about when three saved tests can become two.

There is also a formula for entire families with a fixed number $g$ of unmarked labels,
$$
 M(d,d+g)=\min\{d+g-1,\ 2d+\lceil g/2\rceil-2\}.
$$
Each row specifies which values of $g$ and $d$ are covered. Some of these ranges overlap or follow from earlier work.

| $g$ | All $d$ starting at |
|---|---|
| 1 through 22, and 24 | 9 |
| 23 and 26 | 11 |
| 25 and 28 | 12 |
| 27 and 30 | 13 |
| 29 | 14 |
| 31 and 32 | 15 |
| 33 and 34 | 16 |
| 36 | 18 |
| 35 and 38 | 19 |
| 37 | 20 |

In particular the formula holds throughout $d\ge16$ and $1\le g\le34$.

The finite exclusions in Sections 2–4 start from no numerical assumptions. The upper bounds use a published 25-test tree at $(9,27)$ and the direct construction in Section 2. We include both a proof generator and a separate checker of its transcript.

**A variance theorem.** Start with independent marks of possibly different probabilities, each at least $1/12$. Conditional on every specified pool being positive, the variance of the total number of marks cannot exceed its original value if each label occurs in at most two pools. Section 5 proves this for arbitrary pool sizes. It also gives the largest guaranteed decrease in variance per unit increase in the mean when the probability floor is at least $.12387774703$. We prove exactly where this formula starts to hold, using a three-label example to rule out extending it further. For two positive pools we determine the smallest possible floor for variance nonincrease, $\beta=.06783965549\ldots$. Two triples meeting in one label attain it and give counterexamples just below it. The smallest floor for general families of degree two remains open here. These conclusions are independent of the finite search and the conditional cutoff results.

**Uniform bounds.** Under the assumptions in Sections 5–7, individual testing is optimal for every $21n<61d$. This includes $10n\le29d$ without exception. The additional range up to $100n\le291d$ has only two possible exceptions, $(21,61)$ and $(22,64)$. For $d\ge38$ the six further cases here and the results of [PR 1327](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1327) together give $100n\le292d$. The case $M(34,99)=98$ extends the conditional result at $3d-3$ through $d=34$. The new value $M(20,58)=57$ that closes the previous gap at $2.90$ follows from the finite proof alone.

**Large populations.** Sections 8–9 give a conditional lower bound at $3d$ of $2.989977573710602d-2\log_2(4d+2)-28$. They raise the limiting sufficient ratio for individual optimality from Wu and Peng's $2.98457518928\ldots$ and our earlier $2.98457606163\ldots$ to $2.98546819876\ldots$. For $n/d\le2.975$ this gives a sufficient start of 11,400 marks, down from 130,000 in our previous note. The improvement uses a variance penalty in the counting argument and a larger charge for isolated triples in the adversary argument.

**How to check the claims.** Section 4 includes a generator, a separate checker and an optional small-instance comparison by direct minimax. The short Python replay in Section 5 covers the independent variance results. Section 7 checks the arithmetic for the uniform bounds. Sections 8 and 9 give mathematical arguments and three rational arithmetic checks. The large-population results can be read independently of the finite search.

**Scope.** This is a mathematical research note for human review. No Lean proof is claimed. The test count is a worst-case guarantee under a known exact count, perfect binary answers and sequential decisions. Pool sizes are unrestricted except when a limit is explicitly specified. In the separate probability model of Section 5 the count is random. That model measures uncertainty about the count given a feasible history of answers. Neither analysis estimates clinical performance under dilution, assay errors or turnaround constraints.

## 1. What changes relative to prior work

- [Hu, Hwang and Wang](https://doi.org/10.1137/0602011) studied the cutoff. [Yolanda101, §7](https://github.com/Yolanda101/minimax-group-testing/blob/0529b290dde85ed7385f4d6ac3f02b4bf45c9589/paper/entropy-bound.md#L208-L230) and earlier Left to Solve work cover smaller cases. [Wu and Peng](https://doi.org/10.5281/zenodo.25121706) obtain a stronger asymptotic ratio for sufficiently large counts. We use their work in two ways. One extends the uniform bound with no large-count hypothesis. The other improves the large-count error term. See also [PR 277](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/277) and [PR 365](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/365).
- [NickPlaysCrypto, PR 933](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/933) gave the counterexample $M(9,27)\le25$. [C. D. Spergel, v1.4.0](https://doi.org/10.5281/zenodo.25612611) independently gave a tree, proved the upper bound $M(d,3d)\le3d-2$ for every $d\ge9$, and obtained equality for $d=9,10$. We use those upper bounds and the transfers of [§5](https://github.com/cspergel/hhw-conjecture/blob/v1.4.0/paper/HHW.typ#L149-L204).
- [Darby Bailey, desk 13972](https://github.com/darbybailey/left-to-solve-biology/blob/4361cd67ae4ada98f058bfaa3c36aaba7d56e466/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-5.md) proves the private endpoint lemma and $M(10,29)=28$. [sturdy4days, desk 14953](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md) gives a finite search using a rank bound, the lower bounds at $(11,33),(12,36),(13,39)$ and an all-count result for $22n\le63d$ under stated inputs. See also [mettavector, desk 16452](https://lefttosolve.com/api/desk/board?problem=group-testing-hu-hwang-wang-cutoff&since=16451).
- The additional exclusions at $(10,31),(11,34),(12,37),(13,40),(14,43),(15,46),(16,49)$ settle seven successive strict cutoff cases by the pair transfer below. The boundary computation reaches $(14,42),(15,45),(16,48),(17,51),(18,54),(19,57)$. Our first two versions are [desk 20938](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/28d4f56abe54da7dbc47647cddc2b7c9f9dfdc67/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) and [desk 20964](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/a30c3b6857c55d710318158b85b6012f93902536/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md). The latter reached 13 marks for the strict cutoff and 16 at equality. The next version, [desk 20999](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/4a29712620500aa44a1ef59b3196d68c2f1ff91d/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md), reached 16 and 18 respectively.
- [PR 1356](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1356) from the same account concerns the upper bound at equality, already known from Spergel. The work here establishes matching lower bounds on an extended range and gives a separate construction for small pools. For conditional results on the strict side, [n8butcher-debug, PR 1327](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1327) uses parts of desk 20999 and improves several sufficient thresholds. We compare to that work in Sections 6 and 9.
- Relative to [the earlier finite computation](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/24121702fea413f2461ee591412ead90dd5d8abc/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md), the new starting points are $M(16,49)\ge47$ and $M(19,57)\ge55$. The latter closes the single exception in the all-count $2.90$ bound. Section 5 takes the sufficient floor for nonincrease of variance from $1/10$ to $1/12$ and gives the exact threshold for two positive pools of any sizes, as in [our variance revision](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/3a730adad5213be29b179b106df90b03262ac06e/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md). Our [intermediate revision](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/d05b2c9453b4a80e0a08a4538d49ccd7df6e6a77/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) extended the sharp coefficient formula from $1/6$ to its exact lower endpoint and gave the adaptive corollary. For the three-test question we add a uniform threshold and an exact criterion for its loss. The path argument gives a bound for every population size and connects optimality under a pool limit of three to the cutoff one count higher. Some of the individual cases were already known. Section 6 adds the endpoint $(34,99)$ under its hypotheses.

### Checking one result at a time

A good starting point is the 17-mark example. A strategy achieving 49 tests at 51 labels needs a matching lower bound to rule out 48. The search supplies the lower bound by showing that every possible first test has a hard answer. It also rules out 48 at 50 labels. The upper strategies at these sizes come from different sources, a previous pooling construction at 51 and the individual scan at 50.

| Claim | Inputs needed for review | Replay |
|---|---|---|
| Finite lower bounds, including $M(20,58)\ge57$ | Sections 2–4 only | Generate the transcript using `lower.cpp`, then run `check.cpp` |
| Exact finite values | Lower bounds and Section 2 upper transfers, starting with the cited tree or the direct construction where needed | Run `saving.py` for the path strategy and the numerical deductions. Check the unrestricted inputs with the transcript. |
| Pools of at most three | Section 2 for the strategy. The extension to all sizes at six and seven marks uses the cited finite results of Yolanda101. | `python3 -I saving.py` simulates small inputs. The induction proves the general bound. |
| Variance comparison, exact two-pool floor and endpoint of the coefficient formula | The variance argument in Section 5, independent of the finite results | `python3 -I variance.py` |
| Uniform ratios | Cited structural results of B and S, the finite cases, and Sections 5–7 | `python3 -I ratio.py` |
| Large-population result | Cited inputs of WP and Sections 8–9 | `python3 -I loss.py`, `python3 -I product.py`, `python3 -I precursor.py` |

To extract the nine sources from the raw Markdown, save it as `TanmayPatil-1-2.md` and run the following from its directory. The script creates a fresh directory and only writes the sources. It does not execute them. The Python replays require Python 3.10 or newer and use only the standard library. Review the code before running it.

```sh
python3 -I - <<'PY'
import hashlib, pathlib, re
src = pathlib.Path('TanmayPatil-1-2.md').read_text(encoding='utf-8')
files = re.findall(r'<code>([\w.]+)</code></summary>\s*`{3}(?:cpp|python)\n(.*?)`{3}', src, re.S)
expected = ['saving.py','lower.cpp','check.cpp','small.cpp','variance.py','ratio.py','loss.py','product.py','precursor.py']
assert [name for name, data in files] == expected
out = pathlib.Path('replay')
out.mkdir()
for name, data in files:
    raw = data.encode('utf-8')
    (out / name).write_bytes(raw)
    print(hashlib.sha256(raw).hexdigest(), name)
PY
cd replay
```

The Python scripts check the numerical inequalities used in the arguments. The variance replay took about fifteen seconds on one CPU. The optional small-instance comparison takes only a few seconds in its default mode. The larger C++ replay uses several gigabytes of disk and memory. Its two stages have separate checksums below so reviewers can also compare partial output.

## 2. Recurrences used by the replay

For the unrestricted recurrences and transfers take $0<d<n$ unless a boundary value is explicitly specified. For a family of feasible inputs, write its value for the minimum possible worst-case height. Restriction never increases the value. Fixing a known negative gives $M(d,n)\ge M(d,n-1)$ and counting leaves gives $M(d,n)\ge\lceil\log_2\binom nd\rceil$.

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
and the monotonicity, counting and restoration rules above. In particular $M(10,31)\ge29$ forces $M(11,32)\ge31$. Apply the same implication to each of the other six exclusions in Section 1. For example $M(14,43)\ge41$ forces $M(15,44)\ge43$. Restoration then covers smaller $n>d$.

**Matching upper bounds.** If $t\le n-2$, the pair upper bound at $(d+1,n+3)$ gives at most $\max(1+n,3+t)=n+1$, using the second transfer and an individual scan. Iterating from $(9,27)$ and then applying the second transfer repeatedly gives
$$
 M(d,3d+2j)\le 3d-2+j \quad(d\ge9,\ j\ge0).
$$
Odd nonnegative offsets use the next even one by monotonicity. Hence $M(d,n)\le n-2$ for every $n\ge3d$, $d\ge9$. For each fixed $g$ in the displayed formula, let $a=\lceil g/2\rceil-2$. For $d<g-1-a$, these upper bounds give $2d+a$. From $d=g-1-a$ onward an individual scan gives $d+g-1$. The finite replay checks the lower bound at the first $d$ in each row. For fixed $g$, the right side of the formula grows by two until the cap $d+g-1$ is reached, then by one. Thus the first transfer in lower-bound form propagates it for every larger $d$.

**Checking the input tree.** For the starting upper bound we replayed [C. D. Spergel's 27-label tree, v1.4.0](https://github.com/cspergel/hhw-conjecture/blob/259b2442f1901b81461084cc92aec4bc6d734fe1/hhw_927.bin.gz). Its compressed SHA-256 is `5ff07d947730c9fcae9e87ff74d85f9a109ce87844b71c6a2b452f6659c53fab`. After decompression there are 9,373,649 little-endian 32-bit words in preorder. A zero denotes a leaf and every other word is a nonempty query mask on the 27 labels.

Here is a short way to repeat the check. Scan backwards, recording the first position $e(i)$ past each subtree. For a leaf use $i+1$. At an internal node the miss child is $i+1$, the hit child is $e(i+1)$, and $e(i)=e(e(i+1))$. Check all indices and require the root to consume exactly the file. Trace every nine-element subset from the root, rejecting a repeated leaf or a 26th test. The 4,686,825 inputs reached distinct leaves. Of these, 1,936,672 required 25 tests. All 16 depth counts matched [Spergel's Table 1](https://github.com/cspergel/hhw-conjecture/blob/259b2442f1901b81461084cc92aec4bc6d734fe1/paper/HHW.typ#L82-L88). This checks the cited construction separately from the new exclusions.

For the $3d+1$ row start with $M(1,4)=2$ by binary search and apply the same pair strategy for increasing $d$. The lowering of the $3d+2$ row to $d=8$ uses $M(8,26)\le23$ by downward transfer. The remaining small upper bounds are given next.

**Separating the arithmetic from the search.** The following 17 unrestricted lower bounds suffice as numerical inputs to deduce both finite tables in the introduction. The list is one sufficient subset. Establishing the bounds themselves still uses earlier transcript rows.

```text
 d   n   lower bound on M(d,n)
 3  14   10
 5  20   16
 7  24   21
 8  27   24
 9  30   27
 9  33   28
11  34   32
11  37   33
12  37   35
12  40   36
13  40   38
13  43   39
14  43   41
15  46   44
16  49   47
18  54   52
19  57   55
```

For a short numerical check, initialize by leaf counting up to $n=59$, take the maximum with these entries, and apply the two transfers, monotonicity in both coordinates and restoration until the entries stop changing. For example, $M(9,30)\ge27$ gives $M(10,31)\ge29$ and then $M(11,32)\ge31$. The last row gives $M(20,58)\ge\min(57,2+55)=57$. Check the lower bounds in the first table and the first $d$ in each row of the second. The fixed-$g$ argument above does the rest. No assertion about the analytic estimates in Sections 5–9 is needed.

### A strategy with pools of at most three

Write $M_{\le3}$ for the value when each test may use one, two or three labels. For every $0<d<n$,
$$
 M(d,n)\le M_{\le3}(d,n)\le F(d,n),\qquad
 F(d,n)=\min\{n-1,\ 2d+\lfloor(n-2)/3\rfloor\}.
$$
This part has a direct proof, with no search or external input. In particular $M(d,3d+1+3j)\le3d-1+j$ for all $j\ge0$. At those sizes we can save at least $2j+1$ tests.

For $n\ge3d+2$ the strategy begins with a triple and continues along a path of overlapping pairs for as long as every answer is positive. The main point is what to do after a miss. It erases three labels and allows us to reuse earlier positive answers in a smaller problem.

**The path.** For $n\ge2d+2$, name distinct labels $B,C,x_0,\ldots,x_{2d-1}$. Until the first miss prescribe the tests
$$
 \{B,C,x_0\},\quad \{x_0,x_1\},\quad \{x_1,x_2\},\quad\ldots,\quad \{x_{2d-2},x_{2d-1}\}.
$$
If all hit, the $d$ disjoint pairs starting at even indices use every mark. Hence $B,C$ are unmarked, $x_0$ is marked and $x_1$ is unmarked. The remaining hits force alternation. This leaves a unique input, with exactly the even-indexed $x_i$ marked.

Write $P(d,n)$ for the minimum height subject to this prescription, allowing any tests of size at most three after a miss. Let $D=d+1$, $N=n+3$. Then
$$
 P(D,N)\le\max\{1+M_{\le3}(D,n),\ 3+P(d,n)\}.
$$
A triple miss gives the first term. After the triple hits, suppose the first $k$ pairs hit and the next pair $\{x_k,x_{k+1}\}$ misses. This has used $k+2$ tests.

- If $k=0$, resolve the positive pair $B,C$ with one more test. Delete the two negatives from the miss and one located mark. The other member of $B,C$ can stay even if known negative. Start the smaller strategy on $n$ labels.
- If $k=1$, the miss forces $x_0$ marked. Remove it and the two negatives. Start the smaller strategy after three tests.
- If $k\ge2$, the miss forces $x_{k-1}$ marked. Remove $x_{k-1},x_k,x_{k+1}$. On the $n$ remaining labels the triple and the first $k-2$ pairs have hit. Relabel the unused positions arbitrarily and resume the smaller strategy **after** its first $k-1$ tests. This costs at most $k+2+P(d,n)-(k-1)=3+P(d,n)$ in total.

For example, suppose the triple and $\{x_0,x_1\},\{x_1,x_2\},\{x_2,x_3\}$ hit, then $\{x_3,x_4\}$ misses. We have located the mark $x_2$. After removing $x_2,x_3,x_4$, the smaller problem already has answers for the triple and the first pair. Five tests have done the work of two in the smaller problem while accounting for the three extra labels.

The all-hit branch also fits since $P(d,n)\ge2d$ and the prescribed branch for $D$ uses $2d+2$ tests. All these arguments work with unrestricted pools after the first miss as well.

**Proof of the bound.** Induct on $n$, requiring the prescribed path whenever $n\ge3d+2$. For $n\le3d$ use the individual scan. For $n=3d+1$ test a pair. A miss costs at most $1+(n-3)=3d-1$ with the scan. A hit and a singleton cost two tests and leave at most $3d-3$ more by induction at $(d-1,3d)$, or zero if $d=1$.

For $n\ge3d+2$ the triple miss costs at most $1+F(d,n-3)\le F(d,n)$. With $d=1$ the other branches take at most three tests. For $d\ge2$ the smaller problem has $n-3\ge3(d-1)+2$ labels, so its strategy has the required path and
$$
 3+F(d-1,n-3)=F(d,n).
$$
This proves the bound with pools of size at most three throughout. The implementation drops a known negative immediately when the singleton resolving a pair misses. In those cases the next problem starts without a prescribed positive prefix, and dropping a label cannot increase $F$.

[Bailey, Sections 5–6](https://github.com/darbybailey/left-to-solve-biology/blob/07d085f0c6c76a8cf59e12e810d51779b929a25c/notes/group-testing-hu-hwang-wang-cutoff/darbybailey-2.md) also uses a member of a positive triple with a fresh label, then tests the other two members. The path here continues with a new label at each step and reuses the surviving prefix. For comparison, at $n=3d+7$ it gives $3d+1$, one below the bound $\lceil(n+3d)/2\rceil-2$ there for $d\ge9$. At $n=3d$ and $3d+2$ the earlier unrestricted constructions for $d\ge9$ remain better. [Cariolaro, Shen and Zhang](https://arxiv.org/abs/1407.3631) study a different restriction requiring tests of exactly a fixed size. Here a singleton is always legal.

### Where the bound is exact

**Unrestricted pools.** At the following 106 pairs even arbitrary pools cannot improve the path and pair bound. Set $n=3d+c$. In every row,
$$
 M(d,n)=M_{\le3}(d,n)=3d+\lfloor(c-2)/3\rfloor.
$$

| $c$ | Inclusive range of $d$ | Value |
|---:|---:|---:|
| 1 | 1–16 | $3d-1$ |
| 2 | 1–5 | $3d$ |
| 3 | 1–9 | $3d$ |
| 4 | 1–13 | $3d$ |
| 5 | 2–5 | $3d+1$ |
| 6 | 1–9 | $3d+1$ |
| 7 | 1–12 | $3d+1$ |
| 8 | 5 | $3d+2$ |
| 9 | 3–9 | $3d+2$ |
| 10 | 2–12 | $3d+2$ |
| 12 | 5–9 | $3d+3$ |
| 13 | 4–11 | $3d+3$ |
| 16 | 5–10 | $3d+4$ |

These ranges follow from the computation and include previously known values. We make no claim of priority for every entry or of failure outside the table. The 17 lower bounds above suffice for the introductory tables. To obtain this expanded table, include the 34 additional unrestricted rows in the list `extra` below and repeat the same numerical closure. All 51 inputs are checked against the transcript. As an example, 12 marks among 46 labels require 38 tests, even though pools of size three or smaller suffice.

**When are triples necessary?** [Fischer, Klasner and Wegener](https://doi.org/10.1016/S0166-218X(98)00119-X) established the cutoff for tests of size at most two. For comparison we include the short argument giving the cost at every size with this restriction,
$$
 M_{\le2}(d,n)=\min\{n-1,\ \lfloor(n+3d)/2\rfloor-1\}.
$$

Induct on $n$ with the one-negative case as a base. The contraction proof preserves the pool limit. At $n\le3d$ a singleton miss requires $n-2$ more tests by induction. A pair hit requires at least $1+M_{\le2}(d-1,n-1)$ more, so the full cost is at least $n-1$ by substitution, including $d=1,n=3$. An individual scan attains it. At $n>3d$ a miss costs at least $1+M_{\le2}(d,n-2)$ including the first test, even if it was a singleton. This equals the formula. The pair strategy attains it, since its hit term $2+M_{\le2}(d-1,n-1)$ also fits.

Thus for any $c\ge1$, raising the allowed size from two to three saves at least
$$
 M_{\le2}(d,3d+c)-F(d,3d+c)=\lfloor c/2\rfloor-1-\lfloor(c-2)/3\rfloor
$$
tests in the worst case. The guarantee increases by one when six labels are added at fixed $d$. The bound on the difference is exact throughout the table. Across the 106 pairs the difference is zero in 34 cases, one in 42, two in 24 and three in six. Individual testing is suboptimal in every row. Thus the least possible maximum query size of an optimal strategy is two in 34 cases and three in 72. For example, at $(10,46)$ the pair formula gives 37. The path gives 34, and the unrestricted exclusion `33 46 10` supplies the matching lower bound. This yields a minimum pool limit even though the proof of the lower bound allows arbitrary pools.

**A cap of three.** For a fixed $d\ge1$ the following are equivalent.
$$
 \begin{aligned}
 & M_{\le3}(d,n)=F(d,n) &&\text{for every }n>d,\\
 & M_{\le3}(d+1,3d+3)=3d+2. &&
 \end{aligned}
$$
Indeed the two transfers and the pair strategy above preserve the cap. The simulations use relabeling, deletion of known slots, singletons and pairs. As in the step criterion below, individual optimality at $(d+1,3d+3)$ is equivalent to $M_{\le3}(d,3d+2)\ge3d$. The forward direction of the displayed equivalence now follows.

For the converse, the assumed optimality also gives $M_{\le3}(d,3d)=3d-1$, since a saving there propagates to $(d+1,3d+3)$. Restoration covers smaller populations. The value at $3d+2$ forces $3d-1$ at $3d+1$ by restoration and $3d$ at $3d+3$ by monotonicity and the upper bound. For $n>d+3$,
$$
 M_{\le3}(d,n)\ge1+M_{\le3}(d,n-3).
$$
Take a miss on the first query and fix enough extra negatives to remove exactly three labels. This propagates the three starting values to every larger size, as $F$ increases by one every three labels in this range.

In particular the formula holds for **all $n>d$ when $1\le d\le7$**. The unrestricted results at $(7,21)$ and $(8,24)$ used here are from [Yolanda101, Section 7](https://github.com/Yolanda101/minimax-group-testing/blob/0529b290dde85ed7385f4d6ac3f02b4bf45c9589/paper/entropy-bound.md#L208-L230). See also [Jung](https://doi.org/10.5281/zenodo.25531922) and [PR 277](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/277) for overlapping results. We replayed Yolanda101's [six-mark](https://github.com/Yolanda101/minimax-group-testing/blob/0529b290dde85ed7385f4d6ac3f02b4bf45c9589/verification/replay.py) and [seven-mark](https://github.com/Yolanda101/minimax-group-testing/blob/0529b290dde85ed7385f4d6ac3f02b4bf45c9589/verification/replay_triple.py) programs at the cited revision. The outputs matched both logs, with 7,761 states in the former and 131,253 rows in the latter. These prior inputs are separate from the 51 rows used above.

For $d\le5$ the result already follows from the 106 pairs and the strict table, using restoration at $3d+1$ and the miss rule. The same rule applied to the first and third rows gives $M_{\le3}(d,3d+1+3j)=3d-1+j$ for every $1\le d\le16$ and $j\ge0$, and $M_{\le3}(d,3d+3+3j)=3d+j$ for $1\le d\le9$ and $j\ge0$. The unrestricted tree at $(9,27)$ does not settle the capped question at that size. The cited tree contains tests of up to eight labels.

For a practical distinction between the two mathematical models, consider one mark among 16 labels. Four unrestricted queries suffice by bisection. With at most three labels per query the exact cost is six. The cap here constrains only how many labels can be queried together. Answers are still noiseless.

### When does a saving of three tests persist?

Write the saving as $n-1-M(d,n)$. [Spergel, after Corollary 3](https://github.com/cspergel/hhw-conjecture/blob/259b2442f1901b81461084cc92aec4bc6d734fe1/paper/HHW.typ#L196-L200) proves that savings of at least one and at least two persist under $(d,n)\mapsto(d+1,n+3)$. Four can become three. He asks whether three can become two.

**Result.** A saving of three cannot fall to two if $d\le9$ or $n\ge3d+4$. In fact
$$
 M(d,3d+4)\le3d\quad(d\ge1),\qquad
 M(d,3d+3)=M(d,3d+4)=3d\quad(1\le d\le9).
$$
For $10\le d\le16$ the only possible starting size for such a fall is $n=3d+3$. We give an exact criterion for all counts. The general question remains open here.

The first bound follows from the path strategy. The second uses the lower bounds in the introductory table. The monotonicity and restoration inequalities imply that the saving is nondecreasing in $n$ and increases by at most one per step. Thus the first size saving three for $1\le d\le9$ is $3d+4$. Starting at or above this line, the saving remains at least three after any number of steps $(d,n)\mapsto(d+1,n+3)$.

There is also a sufficient condition below the line. Suppose $n\ge2d+2$ and some tree of height at most $n-4$ uses the prescribed path until the first miss, with unrestricted queries afterward. Then the same is true at $(d+1,n+3)$ with height at most $n-1$. In the path recurrence the first term is at most $n-1$ by the pair upper bound
$$
 M(d+1,n)\le\max\{1+M(d+1,n-2),\ 2+M(d,n-1)\}\le n-2.
$$
The second term is at most $3+(n-4)$. This argument can be iterated as well.

**Exact criterion.** Write $N(d)$ for the largest size with zero saving, and $C_j(d)$ for the smallest size saving at least $j$. These sizes exist since $M(d,d+1)=d$ and the savings above are unbounded as $n$ grows. By the step criterion in Spergel's Section 5, $C_2(d)=N(d+1)$. Indeed
$$
 M(d+1,n+1)\le n-1 \quad\Longleftrightarrow\quad M(d,n)\le n-3.
$$
The forward implication is downward transfer. For the reverse direction the pair strategy gives at most $\max(1+M(d+1,n-1),2+M(d,n))\le n-1$. A first saving at $(d+1,d+2)$ is impossible. As $C_1(d)=N(d)+1$, single-step growth and the two-label transfer now give
$$
 C_{j+1}(d)-C_j(d)\in\{1,2\},\quad
 N(d+1)-N(d)\in\{2,3\},\quad
 C_3(d)=N(d+1)+e_d,\quad e_d\in\{1,2\}.
$$

A saving of three becomes two **if and only if**
$$
 n=N(d+1)+1,\qquad (e_d,\ N(d+2)-N(d+1),\ e_{d+1})=(1,3,2).
$$
Indeed the size must satisfy $C_3(d)\le n<C_3(d+1)-3$. The difference of thresholds is at most four, with equality precisely for the displayed pattern. In that case the two sizes are $C_3(d)$ and $C_3(d+1)-1$, giving savings of exactly three and two. In particular the same loss cannot occur at two consecutive values of $d$. For $10\le d\le16$ substitute $N(d+1)=3d+2$ from the finite cutoff. Define $X_d=3d-M(d,3d+3)\in\{0,1\}$ for these seven counts. For $10\le d\le15$ the loss is precisely a transition from $X_d=1$ to $X_{d+1}=0$.

Two further tests for a possible counterexample follow.

1. A loss at $(d,n)$ requires $C_4(d)=n+2$. Otherwise $M(d,n+1)\le n-4$. At $(d+1,n+3)$ test a triple, then on a hit test a singleton in it, resolving the remaining positive pair if necessary. This uses at most
   $$
   \max\{1+M(d+1,n),\ 2+M(d,n+2),\ 3+M(d,n+1)\}\le n-1,
   $$
   since $n>N(d+1)$ and $M(d,n+2)\le M(d,n)+1=n-3$. This would preserve a saving of three.
2. If $r$ is the first index in $10,\ldots,16$ with $X_r=1$, any tree of height $3r-1$ at $(r,3r+3)$ must use at least three labels in both its first test and the next test after a hit. A smaller first test leaves a miss with value at least $M(r,3r+1)=3r-1$. For a second test of at most two labels, take its hit if it contains two members of the first pool. Otherwise take its miss. In either case restrict to a positive pair from the first pool among at least $3r+1$ labels. This costs at least $1+M(r-1,3r)=3r-2$ further tests, one too many. Here $M(r-1,3r)=3r-3$ follows from the table for $r=10$ and from the choice of $r$ otherwise.

**Replay.** Run `python3 -I saving.py` to check the numerical implications and simulate the bounded-pool strategy on physical labels. At each node the simulation partitions the inputs by the answer to the actual query. It stops early only if at most one input remains. It checks pool sizes, depth and the number of inputs reaching leaves. There are 524,250 inputs over all nontrivial counts and sizes through 18 labels. We also get the following results at $3d+4$.

| $d$ | $n$ | Inputs | Maximum depth | Leaves at that depth |
|---:|---:|---:|---:|---:|
| 1 | 7 | 7 | 3 | 6 |
| 2 | 10 | 45 | 6 | 30 |
| 3 | 13 | 286 | 9 | 164 |
| 4 | 16 | 1,820 | 12 | 942 |
| 5 | 19 | 11,628 | 15 | 5,586 |
| 6 | 22 | 74,613 | 18 | 33,864 |
| 7 | 25 | 480,700 | 21 | 208,620 |
| 8 | 28 | 3,108,105 | 24 | 1,300,926 |

The same script computes a second set of depth counts by recursion. A singleton scan branches into the two possible remaining counts. A pair test has a miss and two ways to resolve a hit. For a positive triple followed by $k$ positive pairs, the next hit extends the path. Its miss has exactly the smaller families in the proof, since the forced mark satisfies every deleted positive constraint. Add the depths already spent and sum the branch histograms. The recursion checks the total against $\binom nd$ and the maximum against $F$ for all 106 pairs. Every depth count agrees with direct simulation on the smaller cases above.

For $(10,46)$ the recursion counts all 4,076,350,421 inputs. Exactly 1,389,390,552 of them reach depth 34 in this strategy. This uses counts of disjoint families, so it does not require a loop over four billion placements. The count at maximum depth describes this particular strategy. Optimality of the depth itself requires the separate lower bound.

To check that the 51 numerical inputs occur in a successfully verified transcript, also run

```sh
LC_ALL=C grep -E '^[0-9]+ [0-9]+ [0-9]+$' proof.txt > roots.txt
python3 -I saving.py roots.txt
```

Merely finding a line in the transcript does not prove it. The checker in Section 4 establishes the exclusions.

<details>
<summary>Three-test saving and numerical transfers <code>saving.py</code></summary>

```python
"""Check numerical implications and a strategy using a triple and a path."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb
import sys

# The short numerical implication check. The actual lower bounds in "seed"
# require a successful transcript replay by check.cpp.
seed=[
    (3,14,10),(5,20,16),(7,24,21),(8,27,24),(9,30,27),(9,33,28),
    (11,34,32),(11,37,33),(12,37,35),(12,40,36),(13,40,38),
    (13,43,39),(14,43,41),(15,46,44),(16,49,47),(18,54,52),(19,57,55)]
# Further unrestricted lower bounds for the larger table.
extra=[
    (2,8,6),(2,11,7),(2,16,8),(3,11,9),(3,18,11),
    (4,14,12),(4,17,13),(4,21,14),(4,25,15),(5,17,15),
    (5,23,17),(5,27,18),(5,31,19),(6,27,20),(6,30,21),
    (6,34,22),(7,27,22),(7,30,23),(7,33,24),(7,37,25),
    (8,30,25),(8,33,26),(8,36,27),(8,40,28),(9,36,29),
    (9,39,30),(9,43,31),(10,43,33),(10,46,34),(11,40,34),
    (11,43,35),(11,46,36),(12,43,37),(12,46,38),
]

def close(B):
    while True:
        A=B.copy()
        for n in range(2,60):
            for d in range(1,n):
                B[d,n]=min(n-1,max(A[d,n],A[d-1,n],A[d,n-1],
                          A[d-1,n-1]+2,A.get((d,n+1),0)-1,A.get((d,n+2),0)-1))
        if A==B: break

def numerical():
    if len(sys.argv)>1:
        assert len(sys.argv)==2
        with open(sys.argv[1]) as f:
            roots={tuple(map(int,line.split())) for line in f}
        assert all((v-1,n,d) in roots for d,n,v in seed+extra)
        print('All 51 unrestricted exclusions are present.')
    else:
        print('Testing numerical implications only. Check the exclusions separately.')
    B={(d,n):(comb(n,d)-1).bit_length() for n in range(60) for d in range(n+1)}
    for d,n,v in seed:
        B[d,n]=max(v,B[d,n])
    close(B)
    assert all(B[d,n]==n-1 for d in range(1,18) for n in range(d+1,3*d))
    assert all(B[d,3*d-2]==3*d-3 for d in range(2,21))
    for j,first,last in [(0,9,19),(1,1,16),(2,8,16),(3,1,9),(4,1,13),(6,9,9)]:
        for d in range(first,last+1):
            assert B[d,3*d+j]==3*d-2+(j+1)//2
    start=[9]*22+[11,9,12,11,13,12,14,13,15,15,16,16,19,18,20,19]
    for g,d in enumerate(start,1):
        assert B[d,d+g]==min(d+g-1,2*d+(g+1)//2-2)
    for d,n,v in extra:
        B[d,n]=max(v,B[d,n])
    close(B)
    rows=[(1,1,16),(2,1,5),(3,1,9),(4,1,13),(5,2,5),(6,1,9),(7,1,12),
          (8,5,5),(9,3,9),(10,2,12),(12,5,9),(13,4,11),(16,5,10)]
    cases=[(d,3*d+c) for c,a,z in rows for d in range(a,z+1)]
    assert len(set(cases))==106
    assert all(max(counts(d,n))==bound(d,n) for d,n in cases)
    assert all(B[d,n]==bound(d,n) for d,n in cases)
    def pair_cost(d,n):
        return min(n-1,(n+3*d)//2-1)
    differences=Counter(pair_cost(d,n)-bound(d,n) for d,n in cases)
    assert differences=={0:34,1:42,2:24,3:6}
    assert all(bound(d,n)<n-1 for d,n in cases)
    assert pair_cost(10,46)==37 and B[10,46]==34
    assert sum(counts(10,46).values())==4076350421
    assert counts(10,46)[34]==1389390552
    print('Both sets of numerical consequences and the pool limits passed.')


def bound(d,n):
    return min(n-1,2*d+(n-2)//3)

# Depth histograms for a second replay. Drop a known negative immediately
# when a singleton miss finishes a positive pair.

def join(*children):
    result=Counter()
    for cost,child in children:
        for depth,multiplicity in child.items():
            result[depth+cost]+=multiplicity
    return result

@lru_cache(None)
def scan_counts(d,n):
    if d==0 or d==n: return Counter({0:1})
    return join((1,scan_counts(d,n-1)),(1,scan_counts(d-1,n-1)))

@lru_cache(None)
def counts(d,n):
    if d==0 or d==n: return Counter({0:1})
    if n<=3*d:
        a=scan_counts(d,n)
    elif n==3*d+1:
        a=join((1,counts(d,n-2)),(2,counts(d-1,n-1)),(2,counts(d-1,n-2)))
    else:
        a=join((1,counts(d,n-3)),(1,continuation(d,n,0)))
    assert sum(a.values())==comb(n,d) and max(a)<=bound(d,n)
    return a

@lru_cache(None)
def continuation(d,n,k):
    if k==2*d-1: return Counter({0:1})
    hit=(1,continuation(d,n,k+1))
    if k==0: return join(hit,(2,counts(d-1,n-3)),(2,counts(d-1,n-4)))
    if k==1: return join(hit,(1,counts(d-1,n-3)))
    return join(hit,(1,continuation(d-1,n-3,k-2)))

def check(r,N):
    hist=Counter()
    limit=bound(r,N)
    def query(xs,Q,h):
        assert 0<Q<(1<<N) and Q.bit_count()<=3 and h<limit
        return [s for s in xs if not s&Q],[s for s in xs if s&Q]
    def done(xs,h):
        assert h<=limit
        if len(xs)>1: return False
        if xs: hist[h]+=1
        return True
    def scan(xs,L,h):
        if done(xs,h): return
        assert len(L)>1
        for child in query(xs,L[0],h): scan(child,L[1:],h+1)
    def start(xs,L,d,h):
        if done(xs,h): return
        n=len(L)
        assert 0<d<n and h+bound(d,n)<=limit
        if n<=3*d: return scan(xs,L,h)
        if n==3*d+1:
            a,b=L[:2]
            miss,hit=query(xs,a|b,h)
            start(miss,L[2:],d,h+1)
            if done(hit,h+1): return
            neg,pos=query(hit,a,h+1)
            start(neg,L[2:],d-1,h+2)
            start(pos,L[1:],d-1,h+2)
            return
        miss,hit=query(xs,L[0]|L[1]|L[2],h)
        start(miss,L[3:],d,h+1)
        path(hit,L,d,0,h+1)
    def path(xs,L,d,k,h):
        # L is B,C,x0,x1,... and k pairs have already hit.
        assert h+bound(d,len(L))-1-k<=limit
        if done(xs,h): return
        assert 0<=k<2*d-1
        miss,hit=query(xs,L[2+k]|L[3+k],h)
        path(hit,L,d,k+1,h+1)
        if done(miss,h+1): return
        if k==0:
            neg,pos=query(miss,L[0],h+1)
            start(neg,L[4:],d-1,h+2)
            start(pos,L[1:2]+L[4:],d-1,h+2)
        elif k==1:
            start(miss,L[:2]+L[5:],d-1,h+1)
        else:
            path(miss,L[:k+1]+L[k+4:],d-1,k-2,h+1)
    L=[1<<i for i in range(N)]
    start([sum(c) for c in combinations(L,r)],L,r,0)
    assert sum(hist.values())==comb(N,r) and max(hist)<=limit
    assert hist==counts(r,N)
    return comb(N,r),max(hist),hist[max(hist)]

numerical()
print('Depth distribution for (10,46):',sorted(counts(10,46).items()))
print('All populations through 18 labels:',
      sum(check(d,n)[0] for n in range(2,19) for d in range(1,n)))
for d in range(1,9):
    n=3*d+4
    print(d,n,*check(d,n))
```

</details>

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
5. Each job specifies the height to exclude, an initial set of disjoint positive triples, optional extra positive pools as bit masks, and search limits. A depth or effort limit can leave a job unresolved. No bound is inferred from such a failure. The first stage can skip an unrestricted job when the numerical table already proves it.

The lower table starts with counting and the elementary recursion
$$
 B[n][d]\ \gets\ \max\{B[n][d],B[n-1][d],1+B[n-1][d-1],1+\min(B[n-1][d],1+B[n-1][d-1])\}.
$$
The last term considers a singleton miss or a hit containing a specified positive pair. The same recursion propagates every newly proved pure exclusion. The second stage and the checker also close the table under monotonicity and both transfers from Section 2.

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

This leaves a test touching one label of one triple. Fix a word on the old exterior and release the triple. If this word hits the test, the hit contributes $GA_{t-1}$. Otherwise the hit contributes $(G-R)A_{t-1}$ and a miss leaves a positive pair. If a zero remains after the miss, the family has at least two words. One can swap the two orientations of a singly marked pair. If both endpoints are marked, move one mark to an active zero using upward closure. Thus the isolated pair can be contracted. The spare contributes $(1+X)A_{t-1}$ and the resulting height is at most $h-2$. Count the contracted weight twice, multiplied by $z$. If no zero remains after the miss, the uncontracted miss is a singleton. Give it just weight $z$. This loses $z$ only at excess $2t-1$, since the tested triple has two marks and every other designated triple is full. Its former coefficient from the miss was $2z$ by $A_{t-1}(2t-2)=1$. This proves the second term suffices even in that case. Over all exterior words the resulting sum is at most $2^{h-1}(1+z)$ by the child height bounds, including the singleton case since $h\ge1$. Multiplying by $L$ proves the claim.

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
Out-of-range coefficients vanish. Apply inclusion-exclusion to any other pools, all in the exterior. The comparison uses scaled integers throughout. There are at most 15 pools in any row and 16 after adding a query. The generator uses signed 128-bit sums for inclusion-exclusion. The bound $2^{15}\binom{57}{19}$ for an ordinary sum already exceeds $2^{64}$. The separate checker uses a recursive difference of nested subfamily counts, so each intermediate is nonnegative and at most $\binom{59}{29}<2^{56}$. For the scaled weights $A_t\le(4/3)^tG^t$ coefficientwise. Even allowing 59 labels, 16 triples and $2^{16}$ terms at scale $2^{16}$ gives $2^{16+59+16}(4/3)^{16}<2^{98}$. The short coefficient recurrences and scores also fit in signed 128 bits.

## 4. Replaying the finite proof

The generator works from the unrestricted lower table and a list of target states. For example, to rule out height 40 at $(14,43)$, a key family consists of five disjoint triples known to be positive. At height 35 it is still too difficult. The generator first treats some harder-to-reach histories, including a path of five triples joined by four two-label positive pools. The path gives a bound for a hit branch. Shortened triples handle a miss. The proof of the unrestricted result still checks all first queries.

The first stage proves the bounds through $(18,54)$ and the separate strict case from $(16,49)$. The second stage searches for $(19,57)$. It starts with the earlier unrestricted rows through $(18,54)$ and proves its own auxiliary exclusion at $(12,56)$. Restarts can forget successful or failed searches, reorder tied pools and reuse selected earlier exclusions. The batch limits, including two fixed prefix lengths, set the order of search only. Each kept row is checked without those choices.

Save the two programs as `lower.cpp` and `check.cpp`. With GNU C++17 and assertions enabled, run

```sh
set -e
g++ -O3 -march=native -std=c++17 lower.cpp -o lower
g++ -O3 -march=native -std=c++17 check.cpp -o check
./lower --certificate --prune > proof.txt
./check proof.txt
```

The transcript contains every unrestricted exclusion and the earlier rows used to prove them, recursively. A line gives $h,n,d$ followed by decimal positive pool masks. It asserts that height $h$ is impossible. It must follow from direct inequalities, numerical recurrences or earlier rows. The checker constructs independent incidence keys. It can make one additional private pair contraction followed by ordinary normalization, counting, rank or an earlier row. Longer chains can use those earlier rows. A successful exclusion of a nonnegative budget for the reduced family guarantees at least two inputs, so each such contraction can be lifted.

For a row that requires testing queries, the checker visits vectors of class counts in increasing order of cardinality. It can omit a vector if any immediate predecessor is missing. Every omitted predecessor has a forced hit or a certified hard hit, a property inherited by every extension. This procedure does not rely on the generator's enumeration order or its ordering restriction on interchangeable pools.

**Reproduction record.** On 64-bit Linux with GCC 14.2.0, the generator took about 69 minutes and checking took about 21 minutes. These are elapsed times on one CPU per program, with other work on the machine. We used the two optimization flags shown above. Adding `-DTRACE_JOBS` when building the generator and `-DSHOW_PROGRESS` when building the checker enables progress lines on standard error. Reserve at least 4 GB just for the transcript and several GB of RAM. The largest resident memory observed during generation was about 4.5 GB. The transcript can be regenerated locally, so only its sources and checksums are included here.

| Stage | Exclusions before pruning | Query prefixes | Recursive calls | Kept rows | Bytes |
|---|---:|---:|---:|---:|---:|
| Through $(18,54)$ and $(16,49)$ | 16,015,156 | 659,850,338 | 255,120,457 | 11,296,497 | 1,464,385,924 |
| Through $(19,57)$ | 27,071,861 | 1,125,156,216 | 449,732,237 | 16,696,937 | 2,457,236,011 |

The two pieces matched separate runs byte for byte. The full transcript has **27,993,434 rows and 3,921,621,935 bytes**. Here are the SHA-256 checks for the first piece, second piece and entire file, respectively.

```sh
head -c 1464385924 proof.txt | sha256sum
# 5de3f3f013173d87182f4af71aaa6762e368b0bbf4a525f772327616466e7252
tail -c +1464385925 proof.txt | sha256sum
# c961fa348fd47b1962929ce49cacc4747a4f8ad4b07817c452e4f56a1af1ef2e
sha256sum proof.txt
# b7cdbc6d64f6e2274345c9b7ff614a2abea6e6381f77f47baf90515d53ef495e
```

The checker passed the following totals. The class-vector count is the sum of the numbers of nonempty vectors over the rows, **before** shortcuts. Only the evaluated vectors reached explicit query counting.

```text
weight exclusions 2123471
prefix transfers 2424
counts (rank,shared,private,recursive) = 8042309, 4070011, 0, 6958153
Checked 27993434 rows, 39159718327818 class vectors, 244769814 evaluated
M(16,49) >= 47, M(17,50) >= 49, M(19,57) >= 55, M(20,58) >= 57
All final assertions passed.
```

The checker also prints its CPU time. A replay on the joined pieces with `-fsanitize=signed-integer-overflow,shift,bounds -fno-sanitize-recover=all` passed in about 25 minutes. As a negative control the checker rejected the lone input row `2 4 1` at query mask 3. That false exclusion would rule out binary search with one mark among four labels. Checksums serve to identify the run. If a build produces a different order of exclusions, the question is still whether every row and all final assertions pass. None of these software checks replaces review of the mathematical reductions.

<details>
<summary>Finite proof generator <code>lower.cpp</code></summary>

```cpp
// Finite lower bounds for exact OR decision trees.
// g++ -O3 -std=c++17 lower.cpp -o lower
// ./lower --certificate --prune > proof.txt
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
using I = __int128_t;
// Both the signed inclusion-exclusion sum and the scaled weights use
// signed 128-bit integers. After selecting a job, any restriction can
// only decrease the number of feasible sets.
constexpr int N = 60, P = 16;
U C[N][N];
// Joint count of size-d sets hitting t disjoint triples and p disjoint
// pairs. To impose one more pool, subtract the sets missing that pool.
U isolated[P][P][N][N];
void init_isolated() {
    for (int t = 0; t < P; ++t)
        for (int p = 0; p + t < P; ++p)
            for (int n = 3 * t + 2 * p; n < N; ++n)
                for (int d = t + p; d <= n; ++d) {
                    if (p)
                        isolated[t][p][n][d] =
                            isolated[t][p - 1][n][d] - isolated[t][p - 1][n - 2][d];
                    else if (t)
                        isolated[t][p][n][d] =
                            isolated[t - 1][p][n][d] - isolated[t - 1][p][n - 3][d];
                    else
                        isolated[t][p][n][d] = C[n][d];
                }
}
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
bool use_transfers = false;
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
    if (use_transfers) {
        // Use both transfers of Section 2 in lower-bound form together
        // with monotonicity. At most n-1 is possible for 0 < d < n.
        bool changed;
        do {
            changed = false;
            for (int n = 2; n < N; n++)
                for (int d = 1; d < n; d++) {
                    int v = max({B[n][d], B[n-1][d], B[n][d-1], min(n-1, B[n-1][d-1]+2)});
                    if (n+1 < N) v = max(v, B[n+1][d]-1);
                    if (n+2 < N) v = max(v, min(n-1, B[n+2][d]-1));
                    if (v > B[n][d]) {
                        B[n][d] = v;
                        changed = true;
                    }
                }
        } while (changed);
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
        key.reserve(3 + 3 * count);
        key.push_back(s.n);
        key.push_back(s.d);
        key.push_back(s.k);
        for (int j = 0; j < count; j++) {
            int c = groups[j].incidence;
            key.push_back(c & 127);
            key.push_back((c >> 7) & 127);
            // There are at most 15 positive pools and fewer than 64
            // labels. Store incidence bit 14 above the six width bits.
            assert(c < (1 << 15) && groups[j].count < 64);
            key.push_back(((c >> 14) << 6) + groups[j].count);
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
    uint32_t row = 0;
    int16_t deny = -1, seen = 0, at = 0, generation = 0;
};
// The hash chooses a bucket only. Equality always compares the entire key.
struct KeyHash {
    size_t operator()(const string &key) const noexcept {
        return hash<string>{}(key);
    }
};
unordered_map<string, Info, KeyHash> memo;
bool saving = false;
// Transcript compression. A successful call either uses a direct
// inequality or returns a row number. Retain a call's successful children
// when recording its row. A failed call leaves no dependencies in its parent.
// All pure rows are roots, since their numerical consequences may be used
// anywhere later. The independent checker reads the same line format.
bool pruning = false;
struct Record {
    // Rehashing preserves pointers to keys. Only unreferenced entries are discarded.
    const string *key;
    uint32_t edge;
    int16_t h;
    bool keep;
};
deque<Record> history;
deque<uint32_t> dependencies;
vector<uint32_t> references;
struct Frame {
    size_t start = references.size();
    uint32_t row = 0;
    void record(const State &s, const string &key) {
        assert(dependencies.size() <= UINT32_MAX && 0 <= s.h && s.h < N);
        history.push_back({&key, uint32_t(dependencies.size()), int16_t(s.h), s.k == 0});
        assert(history.size() <= UINT32_MAX);
        row = uint32_t(history.size());
        // Multiple queries can require the same earlier row. Keep one
        // reference per child, since only reachability matters below.
        auto first = references.begin() + start;
        sort(first, references.end());
        references.erase(unique(first, references.end()), references.end());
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
State decode(const Record &entry) {
    // Decode consecutive labels with identical pool incidences.
    const string &key = *entry.key;
    int n = key[0], d = key[1], k = key[2], off = 0;
    State s(n, d, entry.h);
    s.k = k;
    for (size_t j = 3; j < key.size(); j += 3) {
        assert(j + 2 < key.size());
        int code = key[j] + (key[j + 1] << 7) + ((key[j + 2] >> 6) << 14);
        int width = key[j + 2] & 63;
        assert(code < (1 << k) && off + width <= n);
        U mask = bit(off + width) - bit(off);
        for (int m = code; m; m &= m - 1)
            s.r[pos(m)] |= mask;
        off += width;
    }
    assert(off == n);
    return s;
}
size_t print_pruned() {
    const size_t count = history.size();
    assert(dependencies.size() <= UINT32_MAX);
    history.push_back({nullptr, uint32_t(dependencies.size()), 0, false});
    for (size_t i = count; i > 0; i--)
        if (history[i - 1].keep)
            for (size_t j = history[i - 1].edge; j < history[i].edge; j++)
                history[dependencies[j] - 1].keep = true;
    size_t kept = 0;
    for (size_t i = 0; i < count; i++)
        if (history[i].keep) {
            State s = decode(history[i]);
            s.dump(cout);
            cout << "\n";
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
    int t = 0;
    U triples[P];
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
            U used = 0, repeated = 0;
            for (int i = 0; i < s.k; ++i) {
                repeated |= s.r[i] & used;
                used |= s.r[i];
            }
            U rest[P];
            int count = 0;
            for (int i = 0; i < s.k; ++i) {
                U edge = s.r[i];
                if (pop(edge) == 3 && !(edge & repeated))
                    triples[t++] = edge;
                else
                    rest[count++] = edge;
            }
            unions.resize(1 << count);
            for (int i = 0; i < count; ++i)
                for (int j = 0; j < (1 << i); ++j)
                    unions[(1 << i) + j] = unions[j] | rest[i];
        }
        // On a miss each isolated triple either persists, shrinks to a
        // pair, forces a mark or makes the miss impossible. Its surviving
        // labels are disjoint from all the remaining positive pools.
        int full = t, pairs = 0, forced = 0;
        for (int j = 0; j < t; ++j) {
            int removed = pop(q & triples[j]);
            if (removed == 3)
                return 0;
            if (removed) {
                --full;
                pairs += removed == 1;
                forced += removed == 2;
            }
        }
        if (s.d < forced + pairs + full)
            return 0;
        auto &counts = isolated[full][pairs];
        I x = 0;
        for (size_t j = 0; j < unions.size(); ++j) {
            int n = s.n - forced - pop(unions[j] | q);
            I value = counts[n][s.d - forced];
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
        auto entry = memo.try_emplace(p.key).first;
        Info &info = entry->second;
        info.deny = s.h;
        wins++;
        if (!s.k) {
            B[s.n][s.d] = s.h + 1;
            update();
        }
        if (pruning) {
            frame.record(s, entry->first);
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
// caps recursive calls. Every first-stage job must be proved.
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
    assert(generation <= INT16_MAX);
    references.clear();
    // Failed searches from older jobs can no longer affect any decision.
    static size_t limit = 4000000;
    if (memo.size() >= limit) {
        for (auto it = memo.begin(); it != memo.end();) {
            if (it->second.deny < 0)
                it = memo.erase(it);
            else
                ++it;
        }
        limit = memo.size() + 1500000;
    }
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
const Job strict17[] = {
    {16, 46, 34, 10, 3, 10, 14, 1600000, {9}},
    {16, 46, 34, 10, 3, 10, 14, 1600000, {3221225473}},
    {16, 46, 35, 10, 3, 10, 14, 1600000},
    {10, 28, 23, 3, 3, 12, 9, 1600000, {9}},
    {10, 28, 24, 3, 3, 12, 9, 1600000},
    {11, 31, 25, 4, 3, 12, 9, 1600000, {9}},
    {11, 31, 26, 4, 3, 12, 9, 1600000},
    {12, 34, 27, 5, 3, 12, 9, 1600000, {9}},
    {12, 34, 27, 5, 3, 12, 9, 1600000, {98305}},
    {12, 34, 28, 5, 3, 12, 9, 1600000},
    {13, 37, 29, 6, 3, 12, 10, 1600000, {9}},
    {13, 37, 29, 6, 3, 12, 10, 1600000, {786433}},
    {13, 37, 30, 6, 3, 12, 10, 1600000},
    {14, 40, 31, 7, 3, 12, 11, 1600000, {6291457}},
    {15, 43, 33, 8, 3, 12, 12, 1600000, {50331649}},
    {16, 46, 35, 9, 3, 12, 13, 1600000, {402653185}},
    {10, 30, 23, 4, 3, 12, 9, 1600000, {9}},
    {11, 33, 25, 5, 3, 12, 9, 1600000, {9}},
    {11, 33, 25, 5, 3, 12, 9, 1600000, {98305}},
    {16, 49, 36, 9, 3, 12, 13, 1600000, {402653185}},
    {14, 40, 31, 7, 3, 15, 11, 4600000, {9}},
    {14, 40, 32, 7, 3, 15, 11, 4600000},
    {15, 43, 33, 8, 3, 15, 12, 4600000, {9}},
    {15, 43, 34, 8, 3, 15, 12, 4600000},
    {16, 46, 35, 9, 3, 15, 13, 4600000, {9}},
    {16, 46, 36, 9, 3, 15, 13, 4600000},
    {16, 49, 36, 9, 3, 15, 13, 4600000, {9}},
    {11, 34, 26, 4, 3, 11, 7, 1600000, {61440}},
    {13, 40, 30, 6, 3, 11, 9, 1600000, {3932160}},
    {14, 43, 32, 7, 3, 11, 10, 1600000, {31457280}},
    {15, 46, 34, 8, 3, 11, 11, 1600000, {251658240}},
    {10, 28, 23, 3, 3, 14, 7, 1600000, {7680}},
    {11, 31, 25, 4, 3, 14, 8, 1600000, {61440}},
    {12, 34, 27, 5, 3, 14, 9, 1600000, {491520}},
    {13, 37, 29, 6, 3, 14, 10, 1600000, {3932160}},
    {14, 40, 31, 7, 3, 14, 11, 1600000, {31457280}},
    {15, 43, 33, 8, 3, 14, 12, 1600000, {251658240}},
    {16, 46, 35, 9, 3, 14, 13, 1600000, {2013265920}},
    {16, 46, 33, 9, 3, 14, 14, 2500000, {2013265920, 32212254720, 515396075520}},
    {16, 46, 34, 9, 3, 14, 14, 2500000, {2013265920, 32212254720}},
    {16, 49, 34, 9, 3, 14, 14, 2500000, {2013265920, 32212254720, 515396075520}},
    {16, 49, 35, 9, 3, 14, 14, 2500000, {2013265920, 32212254720}},
    {16, 49, 36, 9, 3, 14, 14, 2500000, {2013265920}},
    {16, 49, 37, 9, 3, 15, 13, 2500000},
    {16, 46, 34, 8, 3, 14, 14, 2500000, {251658240, 4026531840, 64424509440}},
    {16, 46, 35, 8, 3, 14, 14, 2500000, {251658240, 4026531840}},
    {16, 49, 35, 8, 3, 14, 14, 2500000, {251658240, 4026531840, 64424509440}},
    {16, 49, 36, 8, 3, 14, 14, 2500000, {251658240, 4026531840}},
    {16, 49, 37, 8, 3, 14, 14, 2500000, {251658240}},
    {16, 49, 37, 8, 3, 14, 12, 6800000, {9}},
    {16, 49, 37, 8, 3, 14, 12, 6800000, {50331649}},
    {16, 49, 38, 8, 3, 14, 11, 7200000},
    {16, 47, 38, 7, 3, 14, 11, 6800000},
    {16, 49, 36, 7, 3, 14, 13, 5600000, {6291457, 72, 528}},
    {16, 49, 36, 7, 3, 14, 13, 5600000, {6291457, 72, 4608}},
    {16, 49, 37, 7, 3, 15, 13, 5600000, {6291457, 72}},
    {16, 41, 33, 3, 3, 14, 12, 2600000, {1536, 6144, 24576, 98304, 2560, 40960}},
    {16, 43, 34, 4, 3, 14, 12, 2600000, {12288, 49152, 196608, 20480, 65537}},
    {16, 45, 35, 5, 3, 14, 12, 2600000, {98304, 393216, 163840, 9}},
    {16, 47, 36, 6, 3, 14, 12, 2600000, {786432, 262145, 72}},
    {16, 49, 37, 7, 3, 15, 12, 5600000, {9, 576}},
    {16, 49, 35, 7, 3, 15, 14, 5600000, {132, 1280, 8224, 18432}},
    {16, 49, 36, 7, 3, 15, 14, 5600000, {36, 8448, 18432}},
    {16, 49, 37, 7, 3, 15, 13, 5600000, {8448, 18432}},
    {16, 49, 38, 7, 3, 15, 13, 5600000, {18432}},
    {16, 49, 37, 6, 3, 14, 13, 5600000, {786433, 72, 528}},
    {16, 49, 33, 8, 3, 14, 14, 3800000, {18874368, 100663296, 138412032, 51380224, 209715200}},
    {16, 49, 34, 8, 3, 14, 14, 3800000, {2621440, 17825792, 37748736, 58720256}},
    {16, 49, 35, 8, 3, 14, 14, 3800000, {17825792, 37748736, 58720256}},
    {16, 49, 36, 8, 3, 14, 13, 3800000, {20971520, 58720256}},
    {16, 49, 37, 7, 3, 14, 12, 7200000, {2621440, 7340032}},
    {16, 49, 38, 7, 3, 15, 12, 8600000, {7340032}},
    {16, 49, 39, 7, 4, 16, 12, 8800000},
    {16, 45, 36, 4, 3, 14, 11, 2000000, {12288, 49152, 40960, 198656}},
    {16, 47, 37, 5, 3, 14, 11, 2000000, {98304, 67584, 409600}},
    {16, 41, 34, 3, 3, 13, 11, 1000000, {1536, 6144, 24576, 33280, 10240}},
    {16, 47, 37, 6, 3, 13, 11, 1000000, {294912, 9}},
    {16, 49, 38, 6, 3, 14, 13, 5600000, {786433, 72}},
    {16, 41, 34, 2, 3, 13, 11, 1000000, {192, 768, 3072, 12288, 320, 5120}},
    {16, 43, 35, 3, 3, 13, 11, 1000000, {1536, 6144, 24576, 2560, 8193}},
    {16, 45, 36, 4, 3, 13, 11, 1000000, {12288, 49152, 20480, 9}},
    {16, 49, 35, 7, 3, 14, 14, 2000000, {2162688, 18432, 131328, 13631488}},
    {16, 43, 35, 3, 3, 13, 11, 1000000, {1536, 6144, 24576, 2560, 9216}},
    {16, 45, 36, 4, 3, 13, 11, 1000000, {12288, 49152, 4097, 16386}},
    {16, 49, 33, 8, 3, 14, 14, 1300000, {73728, 278528, 2621440, 5242880, 8519680}},
    {16, 49, 34, 7, 3, 14, 14, 1300000, {9216, 34816, 327680, 655360, 1064960}},
    {16, 49, 35, 6, 3, 14, 14, 1300000, {1152, 4352, 40960, 81920, 133120}},
    {16, 49, 36, 6, 3, 14, 13, 1300000, {4352, 40960, 81920, 133120}},
    {16, 49, 37, 6, 3, 14, 12, 3100000, {8448, 81920, 133120}},
    {16, 49, 38, 6, 3, 14, 12, 4200000, {2304, 147456}},
    {16, 49, 38, 6, 3, 14, 12, 4200000, {67584, 147456}},
    {16, 49, 34, 7, 3, 14, 14, 1000000, {2359296, 4718592, 9437184, 20987904, 3276800}},
    {16, 49, 35, 6, 3, 14, 14, 1000000, {327680, 1572864, 2228224, 4734976, 1441792}},
    {16, 49, 36, 6, 3, 14, 13, 1060000, {327680, 1572864, 2637824, 1441792}},
    {16, 49, 37, 6, 3, 14, 12, 1900000, {786432, 1327104, 2752512}},
    {16, 49, 34, 6, 3, 14, 14, 1000000, {327680, 655360, 3145728, 4202496, 5259264, 2490368}},
    {16, 49, 35, 6, 3, 14, 14, 1000000, {270336, 1572864, 2162688, 802816, 3276800}},
    {16, 49, 36, 6, 3, 14, 13, 1060000, {270336, 589824, 1327104, 2752512}},
    {16, 49, 37, 6, 3, 14, 12, 1900000, {327680, 1589248, 2490368}},
    {16, 49, 38, 6, 3, 14, 11, 3400000, {802816, 3276800}},
    {16, 49, 33, 6, 3, 14, 14, 1000000, {263168, 34816, 589824, 3145728, 4325376, 1327104, 2752512}},
    {16, 49, 34, 6, 3, 14, 14, 1000000, {34816, 327680, 1572864, 2228224, 4734976, 1441792}},
    {16, 49, 35, 6, 3, 14, 14, 1060000, {34816, 327680, 540672, 1179648, 917504}},
    {16, 49, 36, 6, 3, 14, 13, 1900000, {34816, 327680, 540672, 917504}},
    {16, 49, 37, 6, 3, 14, 12, 3400000, {67584, 278528, 917504}},
    {16, 49, 38, 6, 3, 14, 12, 5600000, {278528, 917504}},
    {16, 49, 39, 6, 3, 14, 11, 7400000, {9}},
    {16, 49, 34, 6, 3, 14, 14, 1000000, {8448, 49152, 264192, 589824, 1179648, 917504}},
    {16, 49, 35, 6, 3, 14, 14, 1000000, {2304, 278528, 589824, 1179648, 917504}},
    {16, 49, 36, 6, 3, 14, 13, 1060000, {278528, 589824, 1179648, 917504}},
    {16, 49, 37, 6, 3, 14, 12, 1900000, {278528, 589824, 917504}},
    {16, 49, 38, 6, 3, 14, 12, 5400000, {327680, 917504}},
    {16, 49, 39, 6, 3, 14, 12, 5600000, {917504}},
    {16, 49, 40, 6, 4, 16, 10, 6400000},
    {16, 41, 35, 1, 3, 13, 10, 1000000, {24, 96, 384, 1536, 40, 640}},
    {16, 43, 36, 2, 3, 13, 10, 1000000, {192, 768, 3072, 320, 1025}},
    {16, 43, 36, 2, 3, 13, 10, 1000000, {192, 768, 3072, 320, 1152}},
    {16, 41, 35, 2, 3, 13, 10, 1000000, {192, 768, 3072, 4160, 1280}},
    {16, 43, 36, 3, 3, 13, 10, 1000000, {576, 3072, 12288, 5120}},
    {16, 45, 37, 4, 3, 13, 10, 1000000, {4608, 24576, 8193}},
    {16, 47, 38, 5, 3, 13, 10, 1000000, {36864, 9}},
    {16, 43, 36, 3, 3, 13, 10, 1000000, {1536, 6144, 8704, 3072}},
    {16, 45, 37, 4, 3, 13, 10, 1000000, {12288, 16385, 4098}},
    {16, 45, 38, 4, 3, 13, 9, 1000000, {12288, 20480}},
    {16, 47, 39, 5, 3, 13, 9, 1000000, {36864}},
    {16, 49, 34, 5, 3, 14, 14, 1000000, {66, 132, 1040, 33024, 65568, 133120, 100352}},
    {16, 49, 35, 5, 3, 14, 14, 1000000, {20, 1152, 32800, 65792, 133120, 100352}},
    {16, 49, 36, 5, 3, 14, 13, 1000000, {20, 32800, 65664, 1280, 100352}},
    {16, 49, 37, 5, 3, 14, 12, 1300000, {36, 1152, 33024, 100352}},
    {16, 49, 34, 5, 3, 14, 14, 1000000, {66, 20, 1152, 33024, 65568, 133120, 100352}},
    {16, 49, 35, 5, 3, 14, 14, 1000000, {132, 1040, 32800, 65792, 133120, 100352}},
    {16, 49, 36, 5, 3, 14, 13, 1000000, {132, 32784, 65792, 1056, 100352}},
    {16, 49, 35, 5, 3, 14, 14, 1000000, {32772, 65664, 132096, 262176, 590080, 395264}},
    {16, 49, 36, 5, 3, 14, 13, 1000000, {32896, 66560, 131104, 295168, 198656}},
    {16, 49, 37, 5, 3, 14, 12, 1300000, {33792, 65568, 393472, 100352}},
    {16, 49, 35, 5, 3, 14, 14, 1000000, {98304, 131584, 1280, 264192, 65568, 198656}},
    {16, 49, 36, 5, 3, 14, 13, 1000000, {544, 33792, 65792, 133120, 100352}},
    {16, 49, 37, 5, 3, 14, 12, 1300000, {544, 33792, 65792, 100352}},
    {16, 49, 33, 7, 3, 14, 14, 1000000, {2098176, 4202496, 16640, 8390656, 50462720, 76546048}},
    {16, 49, 33, 7, 3, 14, 14, 1000000, {2098176, 4202496, 18432, 8388864, 50462720, 76546048}},
    {16, 49, 33, 5, 3, 14, 14, 1000000, {98304, 4128, 139264, 262400, 540672, 1049600, 1116160, 409600}},
    {16, 49, 34, 5, 3, 14, 14, 1000000, {98304, 544, 132096, 262400, 532480, 395264, 606208}},
    {16, 49, 35, 6, 3, 14, 14, 1000000, {786432, 2304, 1114112, 6307840, 1703936}},
    {16, 49, 35, 5, 3, 14, 14, 1000000, {98304, 139264, 1056, 262400, 788480, 212992}},
    {16, 49, 36, 5, 3, 14, 13, 1000000, {33792, 8224, 65792, 165888, 344064}},
    {16, 49, 37, 5, 3, 14, 12, 1560000, {288, 40960, 198656, 311296}},
    {16, 49, 37, 5, 3, 14, 12, 1560000, {288, 32772, 198656, 311296}},
    {16, 49, 37, 5, 3, 14, 12, 1560000, {36, 33024, 198656, 311296}},
    {16, 49, 37, 5, 3, 14, 12, 1560000, {8224, 33024, 198656, 311296}},
    {16, 49, 38, 5, 3, 14, 11, 2500000, {288, 100352, 409600}},
    {16, 49, 38, 5, 3, 14, 12, 2500000, {33024, 198656, 311296}},
    {16, 47, 34, 5, 6, 14, 14, 1464720, {98304, 393216, 66560, 264192, 288, 1589248}},
    {15, 44, 34, 3, 5, 14, 11, 1055084, {1536, 2064, 1028, 12320, 24832}},
    {16, 45, 35, 3, 5, 14, 12, 1734854, {1536, 6144, 1040, 4100, 8224, 24832}},
    {15, 46, 35, 4, 6, 14, 11, 1242030, {4224, 36, 24832, 51200}},
    {16, 47, 36, 4, 6, 14, 12, 1242034, {12288, 8320, 36, 49408, 100352}},
    {16, 45, 36, 3, 6, 14, 11, 5200000, {1536, 6144, 1028, 4128, 24832}},
    {16, 49, 38, 5, 3, 14, 12, 6600000, {36, 2304, 114688}},
    {16, 45, 35, 3, 5, 14, 12, 2400000, {1536, 6144, 1040, 4128, 8196, 24832}},
    {16, 45, 36, 3, 6, 14, 11, 5200000, {1536, 6144, 1040, 4128, 24832}},
    {16, 47, 37, 4, 6, 14, 11, 5200000, {12288, 8320, 288, 51200}},
    {16, 49, 38, 5, 3, 14, 12, 6600000, {1056, 2304, 114688}},
    {15, 44, 35, 3, 6, 14, 11, 5200000, {1536, 2080, 5120, 12544}},
    {16, 47, 37, 4, 6, 14, 11, 5200000, {12288, 24576, 288, 51200}},
    {16, 49, 38, 5, 3, 14, 13, 6600000, {2304, 32800, 114688}},
    {16, 47, 36, 4, 5, 14, 12, 1000000, {12288, 9216, 36, 16640, 51200}},
    {16, 47, 36, 4, 5, 14, 12, 1000000, {12288, 9216, 160, 16640, 51200}},
    {16, 47, 37, 4, 5, 14, 11, 2400000, {12288, 9216, 16640, 51200}},
    {16, 49, 37, 5, 5, 14, 12, 1277024, {1152, 40960, 98560, 149504}},
    {16, 49, 38, 5, 3, 14, 12, 6200000, {8448, 34816, 114688}},
    {16, 49, 34, 5, 3, 14, 14, 1000000, {33792, 69632, 131328, 270336, 540672, 100352, 409600}},
    {16, 49, 35, 5, 3, 14, 14, 1000000, {36864, 65792, 139264, 278528, 559104, 212992}},
    {16, 49, 36, 5, 3, 14, 13, 1000000, {36864, 65792, 139264, 296960, 212992}},
    {16, 49, 37, 5, 3, 14, 12, 1900000, {33024, 73728, 395264, 114688}},
    {16, 49, 37, 5, 5, 14, 12, 1000000, {40960, 16640, 198656, 311296}},
    {16, 49, 37, 5, 3, 14, 12, 1900000, {40960, 196864, 788480, 1097728}},
    {16, 49, 38, 5, 3, 14, 11, 3400000, {98560, 395264, 1589248}},
    {15, 48, 36, 5, 6, 14, 11, 1000000, {49152, 198656, 802816}},
    {16, 49, 37, 5, 5, 14, 12, 1016560, {98304, 147456, 329728, 1589248}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {98336, 393472, 542720}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {98560, 395264, 802816}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {49152, 198656, 802816}},
    {16, 49, 39, 5, 3, 14, 12, 7600000, {98305, 393224}},
    {16, 47, 37, 4, 5, 14, 11, 1103204, {12288, 8196, 49184, 67840}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {36, 98560, 149504}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {8224, 98560, 149504}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {16416, 98560, 149504}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {288, 100352, 212992}},
    {16, 49, 37, 5, 3, 14, 12, 1900000, {36864, 73728, 164096, 83968}},
    {16, 49, 38, 5, 3, 14, 11, 3400000, {40960, 98560, 149504}},
    {16, 47, 37, 4, 5, 14, 11, 1101030, {12288, 24576, 49184, 67840}},
    {16, 49, 38, 6, 5, 14, 11, 2400000, {264192, 409600}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {34816, 212992, 311296}},
    {16, 49, 38, 5, 5, 14, 11, 2400000, {32800, 98560, 149504}},
    {16, 49, 38, 6, 6, 14, 12, 1580000, {327680, 409600}},
    {16, 49, 38, 5, 6, 14, 12, 1580000, {98304, 180224, 344064}},
    {16, 49, 38, 5, 6, 14, 12, 2948636, {32896, 98560, 149504}},
    {16, 49, 38, 5, 6, 14, 12, 1580000, {40960, 198656, 180224}},
    {16, 49, 38, 5, 6, 14, 12, 1580000, {98304, 73728, 212992}},
    {16, 49, 38, 5, 6, 14, 12, 2284556, {40960, 81920, 180224}},
    {16, 49, 39, 5, 4, 14, 12, 11780000, {40960, 114688}},
    {16, 47, 38, 4, 6, 14, 12, 5071152, {12288, 8448, 51200}},
    {16, 49, 38, 5, 6, 14, 12, 1580000, {9216, 98560, 149504}},
    {16, 49, 38, 5, 6, 14, 12, 1849736, {1280, 100352, 212992}},
    {16, 49, 38, 5, 6, 14, 12, 2918368, {34816, 2304, 212992}},
    {16, 49, 38, 5, 6, 14, 12, 1580000, {2304, 49152, 212992}},
    {16, 49, 38, 5, 6, 14, 12, 1580000, {1280, 34816, 114688}},
    {16, 49, 39, 5, 4, 14, 12, 11780000, {2304, 114688}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {34816, 81920, 180224}},
    {16, 49, 38, 5, 7, 14, 12, 1580000, {33024, 34816, 114688}},
    {16, 49, 38, 5, 7, 14, 12, 5399632, {34816, 16640, 114688}},
    {16, 49, 38, 5, 7, 14, 12, 1959548, {9216, 34816, 114688}},
    {16, 49, 38, 5, 7, 14, 12, 1921844, {33792, 34816, 114688}},
    {16, 49, 39, 5, 4, 14, 12, 11780000, {34816, 114688}},
    {16, 49, 38, 5, 5, 14, 12, 4149144, {8196, 288, 51200}},
    {16, 47, 38, 4, 5, 14, 12, 3045496, {12288, 8224, 2304}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {32800, 2304, 57344}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {288, 17408, 51200}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {1056, 8448, 51200}},
    {16, 49, 38, 5, 5, 14, 12, 3457284, {49152, 2304, 16416}},
    {16, 49, 38, 5, 7, 14, 12, 1580000, {1056, 2304, 57344}},
    {16, 49, 38, 5, 7, 14, 12, 1580000, {132, 288, 51200}},
    {16, 49, 40, 5, 4, 15, 11, 7200000, {98305}},
    {16, 49, 38, 5, 7, 14, 12, 7600000, {8196, 16416, 2304}},
    {16, 49, 38, 5, 7, 14, 12, 4185716, {288, 8196, 18432}},
    {16, 49, 38, 5, 7, 14, 12, 3836496, {9216, 18432, 288}},
    {16, 49, 38, 5, 7, 14, 12, 4685220, {288, 17408, 18432}},
    {16, 49, 39, 5, 4, 15, 12, 14200000, {9, 576}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {4128, 8448, 51200}},
    {16, 47, 38, 4, 5, 14, 12, 1618436, {12288, 9216, 2304}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {34816, 8448, 18432}},
    {16, 47, 38, 4, 7, 14, 12, 1580000, {12288, 4352, 10240}},
    {16, 49, 38, 5, 7, 14, 12, 1958980, {34816, 16640, 57344}},
    {16, 49, 38, 5, 7, 14, 12, 7600000, {49152, 10240, 16640}},
    {16, 49, 39, 5, 4, 15, 12, 14200000, {9, 66}},
    {16, 49, 39, 5, 7, 14, 11, 7600000, {288, 51200}},
    {16, 49, 40, 5, 4, 15, 11, 11160000, {9}},
    {16, 49, 41, 5, 5, 15, 10, 7200000},
    {16, 41, 36, 0, 3, 13, 10, 1000000, {3, 12, 48, 192, 5, 80}},
    {16, 43, 37, 1, 3, 13, 10, 1000000, {24, 96, 384, 40, 129}},
    {16, 43, 37, 1, 3, 13, 10, 1000000, {24, 96, 384, 40, 144}},
    {16, 43, 37, 2, 3, 13, 10, 1000000, {72, 384, 1536, 640}},
    {16, 45, 38, 3, 3, 13, 10, 1000000, {576, 3072, 1025}},
    {16, 45, 38, 3, 3, 13, 10, 1000000, {1536, 2049, 514}},
    {16, 47, 40, 4, 3, 13, 10, 5000000, {4608}},
    {16, 49, 36, 4, 3, 14, 13, 1000000, {20, 1152, 4128, 8448, 18432, 14336}},
    {16, 49, 37, 4, 3, 14, 12, 1000000, {20, 4128, 8320, 1280, 14336}},
    {16, 49, 36, 4, 3, 14, 13, 1000000, {132, 1040, 4128, 8448, 18432, 14336}},
    {16, 49, 37, 4, 3, 14, 12, 1000000, {132, 4112, 8448, 1056, 14336}},
    {16, 49, 36, 4, 3, 14, 13, 1000000, {12288, 16896, 1280, 34816, 8224, 26624}},
    {16, 49, 34, 4, 3, 14, 14, 1000000, {12288, 516, 17408, 32800, 67584, 131200, 139520, 51200}},
    {16, 45, 37, 2, 5, 14, 10, 1000000, {192, 768, 130, 516, 3104}},
    {16, 49, 35, 4, 3, 14, 13, 1000000, {4224, 8704, 16416, 33792, 67584, 12544, 51200}},
    {16, 49, 36, 4, 3, 14, 13, 1000000, {4608, 8224, 17408, 34816, 69888, 26624}},
    {16, 49, 37, 4, 3, 14, 12, 1000000, {4608, 8224, 17408, 37120, 26624}},
    {16, 49, 38, 4, 5, 14, 11, 1000000, {5120, 2080, 24832, 38912}},
    {16, 49, 37, 4, 7, 14, 12, 2955272, {20, 96, 1152, 4352, 14336}},
    {16, 49, 38, 4, 4, 14, 12, 6800000, {36, 1152, 4352, 14336}},
    {16, 49, 37, 4, 7, 14, 12, 1580000, {5120, 24576, 98336, 139520, 22528}},
    {16, 47, 37, 3, 6, 14, 12, 1580000, {1536, 1028, 2176, 12320, 18688}},
    {16, 49, 38, 4, 4, 14, 12, 6800000, {36, 5120, 24832, 38912}},
    {16, 49, 38, 4, 7, 14, 12, 1738272, {4112, 36, 24832, 38912}},
    {16, 49, 38, 4, 6, 14, 12, 4076812, {36, 12288, 20736, 43008}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {36, 4352, 24832, 38912}},
    {16, 49, 38, 4, 6, 14, 12, 6800000, {1028, 4128, 24832, 38912}},
    {16, 49, 37, 4, 5, 14, 12, 1580000, {5120, 8224, 18432, 98560, 14336}},
    {16, 49, 38, 4, 4, 14, 12, 2362924, {5120, 8224, 49408, 14336}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {132, 12320, 49408, 100352}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {36, 6144, 24832, 100352}},
    {16, 49, 39, 4, 4, 14, 11, 10540000, {36, 12544, 51200}},
    {16, 49, 38, 4, 6, 14, 12, 4465284, {4128, 2052, 24832, 38912}},
    {16, 49, 38, 4, 6, 14, 12, 2692800, {132, 288, 14336, 51200}},
    {16, 47, 38, 3, 6, 14, 12, 2976212, {1536, 1040, 36, 6400}},
    {16, 49, 38, 4, 5, 14, 12, 3065824, {4128, 8196, 20736, 43008}},
    {16, 49, 38, 5, 5, 14, 12, 1580000, {288, 32772, 51200}},
    {16, 49, 38, 4, 5, 14, 12, 1888616, {288, 4100, 26624, 38912}},
    {16, 47, 38, 3, 5, 14, 12, 3017152, {1536, 3072, 36, 6400}},
    {16, 49, 38, 4, 5, 14, 12, 2719444, {1028, 4224, 12320, 18688}},
    {16, 49, 38, 4, 5, 14, 12, 1580000, {36, 4224, 24832, 22528}},
    {16, 49, 38, 4, 6, 14, 12, 7600000, {5120, 8224, 20736, 43008}},
    {16, 49, 39, 4, 6, 14, 11, 7237996, {12320, 49408, 198656}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {130, 1028, 12320, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 4203944, {640, 1028, 12320, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {1028, 2176, 12320, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {1152, 2052, 12320, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 7274956, {144, 36, 12544, 26624}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {144, 36, 14336, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 2424192, {4128, 132, 288, 26624}},
    {16, 49, 39, 4, 4, 14, 12, 14200000, {132, 288, 14336}},
    {16, 47, 38, 3, 5, 14, 12, 4547756, {1536, 1056, 2052, 6400}},
    {16, 49, 38, 4, 5, 14, 12, 1580000, {160, 1028, 12544, 26624}},
    {16, 49, 38, 4, 5, 14, 12, 1580000, {160, 4100, 24832, 22528}},
    {16, 49, 38, 4, 5, 14, 12, 2524044, {4352, 8196, 288, 26624}},
    {16, 49, 38, 4, 5, 14, 12, 1580000, {288, 4100, 10240, 22528}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {144, 288, 4100, 14336}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {4100, 272, 288, 14336}},
    {16, 49, 39, 4, 4, 14, 12, 14200000, {288, 4100, 14336}},
    {16, 49, 38, 4, 6, 14, 12, 4039688, {1056, 12288, 20736, 43008}},
    {16, 49, 38, 4, 6, 14, 12, 7600000, {1056, 4352, 24832, 38912}},
    {16, 49, 38, 5, 6, 14, 12, 7374756, {32800, 8448, 51200}},
    {16, 49, 39, 4, 4, 14, 12, 14200000, {1056, 4352, 14336}},
    {16, 49, 39, 4, 5, 14, 11, 1580000, {12320, 49408, 100352}},
    {16, 49, 39, 4, 5, 14, 11, 2648260, {6144, 24832, 100352}},
    {16, 49, 38, 4, 6, 14, 12, 7134580, {1040, 4128, 24832, 38912}},
    {16, 49, 39, 4, 6, 14, 12, 8498358, {4128, 24832, 38912}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {12288, 22528, 43008}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {12288, 9216, 26624}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {1152, 12320, 18688}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {160, 12544, 26624}},
    {16, 49, 39, 4, 5, 14, 11, 1560800, {4352, 288, 26624}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {288, 6144, 26624}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {4128, 4352, 14336}},
    {16, 49, 39, 4, 5, 14, 11, 4200000, {4352, 2080, 14336}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {4224, 4352, 14336}},
    {16, 47, 39, 3, 5, 14, 11, 4200000, {1536, 1028, 288}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {4100, 288, 7168}},
    {16, 49, 39, 4, 5, 14, 11, 1094000, {36, 2176, 6400}},
    {16, 49, 39, 4, 5, 14, 11, 2823520, {132, 1056, 6400}},
    {16, 49, 39, 4, 5, 14, 11, 4200000, {6144, 288, 2052}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {132, 288, 7168}},
    {16, 49, 39, 4, 5, 14, 11, 4200000, {1152, 2304, 36}},
    {16, 49, 39, 4, 5, 14, 11, 2521520, {36, 2176, 2304}},
    {16, 49, 40, 4, 4, 15, 11, 9234648, {9, 576}},
    {16, 49, 39, 4, 5, 14, 11, 2124048, {516, 1056, 6400}},
    {16, 47, 39, 3, 5, 14, 11, 2448496, {1536, 1152, 288}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {4352, 1056, 2304}},
    {16, 47, 39, 3, 5, 14, 11, 1262352, {1536, 544, 1280}},
    {16, 49, 39, 4, 5, 14, 11, 1000000, {4352, 2080, 7168}},
    {16, 49, 39, 4, 5, 14, 11, 4200000, {6144, 1280, 2080}},
    {16, 49, 35, 4, 4, 15, 12, 1000000, {4224, 8448, 17408, 98304, 133120, 37120, 83968}},
    {16, 49, 36, 4, 4, 15, 13, 1900000, {4224, 9216, 49152, 67584, 20736, 43008}},
    {16, 49, 37, 4, 5, 15, 13, 3800000, {5120, 24576, 34816, 73984, 22528}},
    {16, 49, 38, 4, 6, 15, 12, 7600000, {5120, 24576, 41216, 22528}},
    {16, 49, 39, 4, 6, 15, 12, 14250000, {12288, 20736, 43008}},
    {16, 49, 36, 5, 4, 15, 12, 1000000, {32896, 1056, 73728, 164096, 83968}},
    {16, 49, 37, 5, 4, 15, 13, 1900000, {1056, 40960, 196864, 51200}},
    {16, 49, 38, 5, 5, 15, 13, 3800000, {40960, 196864, 51200}},
    {16, 49, 39, 4, 6, 15, 12, 7600000, {5120, 24832, 38912}},
    {16, 49, 40, 4, 4, 15, 11, 16000000, {12289, 49160}},
    {16, 49, 38, 5, 6, 14, 12, 2268484, {40960, 81920, 51200}},
    {16, 49, 39, 5, 5, 14, 12, 4378128, {40960, 51200}},
    {16, 47, 38, 3, 6, 14, 12, 1580000, {1536, 1056, 2176, 6400}},
    {16, 49, 39, 4, 5, 14, 12, 4475424, {4112, 12320, 18688}},
    {16, 49, 39, 4, 5, 14, 12, 2200000, {5120, 24832, 22528}},
    {16, 49, 39, 4, 5, 14, 12, 6300000, {5120, 10240, 22528}},
    {16, 49, 40, 4, 4, 14, 11, 14400000, {5120, 14336}},
    {16, 47, 39, 3, 5, 14, 12, 3529872, {1536, 1056, 6400}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {1026, 4100, 12320, 18688}},
    {16, 49, 39, 4, 5, 14, 12, 2200000, {160, 4352, 14336}},
    {16, 49, 39, 4, 5, 14, 11, 2295696, {1028, 12320, 18688}},
    {16, 49, 39, 4, 5, 14, 11, 1580000, {36, 12544, 26624}},
    {16, 49, 39, 4, 6, 14, 11, 3044992, {4128, 24832, 7168}},
    {16, 49, 39, 4, 6, 14, 11, 3289272, {2176, 12320, 18688}},
    {16, 49, 40, 4, 4, 14, 11, 11700000, {288, 14336}},
    {16, 49, 38, 4, 4, 14, 12, 1580000, {4100, 8224, 20512, 35072}},
    {16, 49, 38, 4, 4, 14, 12, 1580000, {5120, 8224, 20512, 35072}},
    {16, 49, 38, 4, 4, 14, 12, 1580000, {4128, 10240, 49408, 38912}},
    {16, 47, 38, 3, 4, 14, 12, 1870240, {1536, 1152, 2304, 4352}},
    {16, 49, 39, 4, 5, 14, 12, 6300000, {4352, 10240, 22528}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {18, 4100, 12320, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {528, 5120, 12320, 18688}},
    {16, 49, 38, 4, 6, 14, 12, 1580000, {4352, 8320, 1280, 26624}},
    {16, 49, 39, 4, 5, 14, 12, 6300000, {1152, 4352, 14336}},
    {16, 49, 38, 4, 6, 15, 12, 4285152, {4224, 8448, 51200, 75776}},
    {16, 49, 39, 4, 6, 15, 12, 6151828, {4352, 26624, 38912}},
    {16, 49, 39, 4, 6, 15, 12, 4401416, {4100, 12320, 18688}},
    {16, 49, 39, 4, 6, 15, 12, 3910468, {5120, 12320, 18688}},
    {16, 49, 39, 4, 6, 15, 12, 5379948, {4128, 24832, 22528}},
    {16, 49, 39, 4, 6, 15, 12, 4856332, {4128, 14336, 18688}},
    {16, 49, 39, 4, 6, 15, 12, 3488872, {12288, 20512, 10496}},
    {16, 49, 40, 4, 6, 15, 11, 11000000, {12320, 18688}},
    {16, 49, 35, 4, 4, 15, 12, 1000000, {1088, 4224, 8224, 49152, 67584, 20736, 43008}},
    {16, 49, 39, 4, 6, 15, 12, 5087920, {4128, 8448, 14336}},
    {16, 47, 39, 3, 6, 15, 12, 1700000, {1536, 1028, 2336}},
    {16, 49, 39, 4, 6, 15, 12, 1729852, {20, 5152, 10496}},
    {16, 49, 39, 4, 6, 15, 12, 4130716, {4128, 36, 10496}},
    {16, 49, 39, 4, 6, 15, 12, 1700000, {36, 6144, 10496}},
    {16, 49, 40, 4, 4, 15, 11, 14040000, {9, 66}},
    {16, 49, 40, 4, 5, 15, 11, 14040000, {36, 6400}},
    {16, 49, 40, 4, 4, 15, 11, 16000000, {4352, 14336}},
    {16, 49, 41, 4, 4, 15, 11, 16000000, {12289}},
    {16, 49, 41, 4, 4, 15, 11, 13680000, {9}},
    {16, 49, 42, 4, 5, 15, 11, 9720000},
    {16, 43, 38, 0, 4, 13, 12, 1000000, {3, 12, 48, 5, 18}},
    {16, 43, 38, 1, 4, 13, 12, 1000000, {9, 48, 192, 80}},
    {16, 45, 39, 2, 4, 13, 12, 1000000, {72, 384, 129}},
    {16, 45, 39, 2, 4, 13, 12, 1000000, {192, 257, 66}},
    {16, 47, 41, 3, 4, 13, 11, 5000000, {576}},
    {16, 49, 37, 3, 4, 14, 12, 1000000, {1536, 2112, 160, 4352, 1028, 3328}},
    {16, 49, 36, 3, 4, 14, 12, 1000000, {528, 1088, 2052, 4224, 8448, 1568, 6400}},
    {16, 49, 37, 3, 4, 14, 12, 1000000, {576, 1028, 2176, 4352, 8736, 3328}},
    {16, 49, 38, 3, 4, 14, 12, 1000000, {576, 1028, 2176, 4640, 3328}},
    {16, 49, 39, 3, 5, 14, 12, 1000000, {640, 260, 3104, 4864}},
    {16, 49, 37, 3, 5, 16, 13, 1400000, {514, 1152, 6144, 8708, 18464, 5376}},
    {16, 49, 38, 3, 5, 16, 12, 3000000, {640, 3072, 12292, 17440, 2816}},
    {16, 49, 39, 3, 5, 16, 12, 3600000, {1536, 6148, 8736, 17664}},
    {16, 49, 37, 3, 5, 16, 13, 1400000, {20, 640, 3072, 4352, 9248, 2816}},
    {16, 49, 38, 3, 5, 16, 12, 3000000, {20, 640, 3072, 5152, 2816}},
    {16, 49, 39, 3, 5, 16, 12, 3600000, {20, 1536, 2592, 5376}},
    {16, 49, 36, 3, 4, 15, 12, 1000000, {136, 528, 1028, 6144, 8448, 2592, 5376}},
    {16, 47, 39, 2, 5, 15, 12, 2100000, {192, 384, 1540, 2336}},
    {16, 49, 39, 3, 5, 15, 12, 2281140, {528, 1540, 6176, 12544}},
    {16, 49, 39, 3, 5, 15, 12, 3370984, {516, 1028, 6176, 9472}},
    {16, 49, 39, 3, 5, 15, 12, 2100000, {516, 3072, 5152, 2816}},
    {16, 49, 39, 3, 5, 15, 12, 2937664, {640, 3072, 5152, 2816}},
    {16, 49, 39, 3, 5, 15, 12, 2748740, {544, 1028, 6176, 9472}},
    {16, 49, 39, 3, 5, 15, 12, 2100000, {514, 1028, 2592, 5376}},
    {16, 47, 39, 2, 5, 15, 12, 2159228, {192, 130, 260, 800}},
    {16, 49, 35, 4, 4, 15, 12, 1000000, {4100, 96, 9216, 49152, 65664, 24832, 100352}},
    {16, 49, 36, 4, 4, 15, 13, 1000000, {96, 5120, 24576, 32896, 12544, 51200}},
    {16, 49, 37, 3, 5, 15, 13, 1960000, {12, 640, 3072, 4112, 1568, 6400}},
    {16, 49, 38, 3, 6, 15, 12, 3920000, {640, 3072, 4112, 1568, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 7350000, {144, 1536, 2592, 5376}},
    {16, 49, 40, 3, 5, 16, 12, 11520000, {1536, 2592, 5376}},
    {15, 48, 37, 3, 6, 15, 12, 3238908, {516, 272, 1568, 6400}},
    {16, 49, 37, 3, 4, 15, 12, 1000000, {514, 1040, 2176, 4612, 9248, 18688}},
    {16, 49, 38, 3, 6, 15, 12, 2797460, {576, 12, 144, 3104, 6400}},
    {16, 49, 38, 3, 6, 15, 12, 3920000, {528, 1152, 2052, 4640, 3328}},
    {16, 49, 38, 3, 4, 15, 13, 1260000, {528, 1152, 6148, 8736, 17664}},
    {16, 49, 38, 3, 4, 15, 13, 1000000, {528, 130, 1028, 2592, 5376}},
    {16, 49, 39, 3, 6, 15, 12, 1430776, {20, 544, 3328, 4864}},
    {16, 49, 39, 3, 6, 15, 12, 1392692, {80, 640, 1540, 2336}},
    {16, 49, 39, 3, 6, 15, 12, 1200000, {18, 132, 1568, 3328}},
    {16, 49, 39, 3, 6, 15, 12, 1200000, {516, 1040, 36, 3328}},
    {16, 49, 39, 3, 6, 15, 12, 3804100, {12, 144, 1568, 3328}},
    {16, 49, 39, 4, 6, 15, 12, 1200000, {4100, 9248, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 2039588, {1536, 1028, 6176, 9472}},
    {16, 49, 39, 3, 6, 15, 12, 3909100, {640, 1028, 2592, 5376}},
    {16, 49, 39, 3, 6, 15, 12, 1921372, {1536, 2052, 4640, 3328}},
    {16, 49, 39, 3, 6, 15, 12, 3257464, {516, 160, 3104, 4864}},
    {16, 49, 39, 3, 6, 15, 12, 7350000, {528, 1028, 2592, 5376}},
    {16, 49, 39, 3, 5, 15, 13, 2520000, {640, 3076, 12320, 17152}},
    {16, 49, 39, 3, 5, 15, 13, 1520000, {130, 516, 3104, 4864}},
    {16, 49, 40, 3, 5, 16, 12, 12672000, {516, 3104, 4864}},
    {16, 49, 40, 3, 6, 15, 12, 5040000, {1540, 6176, 24832}},
    {16, 49, 37, 4, 4, 15, 13, 1000000, {4112, 132, 9216, 20512, 10496}},
    {16, 49, 38, 3, 6, 15, 12, 1719192, {640, 12, 1040, 6176, 5376}},
    {16, 49, 38, 3, 6, 15, 12, 4781936, {514, 1056, 2064, 36, 6400}},
    {16, 49, 38, 4, 5, 15, 13, 1640000, {132, 5120, 24608, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 1200000, {640, 272, 1540, 2336}},
    {16, 49, 39, 3, 6, 15, 12, 1200000, {18, 516, 3104, 2816}},
    {16, 49, 39, 3, 6, 15, 12, 1985324, {12, 528, 3104, 2816}},
    {16, 49, 39, 3, 6, 15, 12, 1200000, {12, 528, 1792, 2336}},
    {16, 49, 39, 3, 6, 15, 12, 7887340, {544, 1040, 36, 3328}},
    {16, 49, 39, 3, 6, 15, 12, 7875564, {1536, 6176, 8960, 17664}},
    {16, 49, 39, 3, 6, 15, 12, 6534344, {640, 3076, 12320, 8960}},
    {16, 49, 39, 4, 6, 15, 12, 3280000, {5120, 24608, 6400}},
    {16, 49, 40, 3, 5, 15, 12, 12852000, {640, 3104, 4864}},
    {16, 49, 38, 4, 5, 15, 13, 1000000, {144, 1056, 4100, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 3041520, {640, 160, 3076, 14624}},
    {16, 49, 39, 4, 6, 15, 12, 4298816, {4128, 10240, 6400}},
    {16, 49, 39, 4, 6, 15, 12, 1728412, {4128, 2052, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 2000000, {20, 640, 3104, 2816}},
    {16, 49, 39, 4, 6, 15, 12, 2000000, {1028, 4128, 6400}},
    {16, 49, 40, 3, 6, 15, 12, 1899048, {144, 1540, 2336}},
    {16, 49, 40, 3, 6, 15, 12, 1378008, {20, 1792, 2336}},
    {16, 49, 40, 3, 6, 15, 12, 5505612, {544, 36, 3328}},
    {16, 49, 40, 4, 6, 15, 12, 4971420, {4128, 6400}},
    {16, 49, 40, 3, 6, 15, 12, 6275628, {544, 3328, 4864}},
    {16, 47, 42, 3, 5, 15, 11, 1000000},
    {16, 47, 43, 2, 5, 15, 11, 1000000},
    {15, 48, 37, 3, 6, 15, 12, 2208468, {544, 20, 1056, 3328}},
    {16, 49, 38, 3, 6, 15, 12, 2208472, {516, 1056, 20, 2080, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 7308232, {544, 20, 1056, 3328}},
    {16, 49, 39, 3, 6, 15, 12, 1250816, {20, 544, 3200, 2816}},
    {16, 49, 39, 3, 6, 15, 12, 5560260, {1536, 20, 1056, 3328}},
    {16, 49, 39, 3, 5, 15, 12, 2500000, {20, 544, 1280, 2816}},
    {16, 49, 40, 3, 6, 15, 12, 12708360, {528, 36, 1792}},
    {16, 49, 41, 3, 6, 15, 12, 10962000, {1568, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 2555004, {36, 1536, 3200, 5376}},
    {16, 49, 39, 3, 6, 15, 12, 2569324, {516, 1280, 2592, 12544}},
    {16, 49, 39, 3, 6, 15, 12, 3027596, {132, 768, 3104, 6400}},
    {16, 49, 39, 3, 6, 15, 12, 1702184, {132, 1536, 3104, 5376}},
    {16, 49, 40, 3, 6, 15, 12, 3284824, {36, 1664, 3328}},
    {16, 49, 40, 3, 6, 15, 12, 5471136, {36, 768, 3328}},
    {16, 49, 40, 3, 6, 15, 12, 4861548, {640, 1540, 2336}},
    {16, 49, 40, 3, 6, 15, 12, 8200000, {132, 1568, 3328}},
    {16, 49, 40, 3, 6, 15, 12, 3200000, {20, 1568, 3328}},
    {16, 49, 41, 3, 5, 16, 12, 11520000, {36, 1792}},
    {15, 48, 38, 3, 6, 15, 12, 3481680, {272, 1568, 7424}},
    {15, 48, 38, 3, 6, 15, 12, 2743764, {544, 1792, 7456}},
    {15, 48, 38, 3, 6, 15, 12, 1413664, {544, 1792, 6432}},
    {16, 49, 39, 3, 6, 15, 12, 3481684, {528, 272, 3104, 14592}},
    {16, 49, 39, 3, 6, 15, 12, 2743768, {1536, 1056, 3328, 14624}},
    {16, 49, 39, 3, 6, 15, 12, 1459092, {20, 544, 1280, 896}},
    {16, 49, 40, 3, 6, 15, 12, 1200000, {516, 1792, 2336}},
    {16, 49, 40, 3, 6, 15, 12, 1200000, {1536, 2592, 1408}},
    {16, 49, 40, 3, 6, 15, 12, 1663928, {144, 1568, 3328}},
    {16, 49, 40, 3, 6, 15, 12, 1859604, {528, 3104, 2816}},
    {16, 49, 40, 3, 6, 15, 12, 2743688, {544, 3200, 2816}},
    {16, 49, 40, 3, 6, 15, 12, 7639204, {1536, 1056, 3328}},
    {16, 49, 40, 3, 6, 15, 12, 1983652, {516, 1056, 1792}},
    {16, 49, 40, 3, 6, 15, 12, 1658780, {544, 260, 1792}},
    {16, 49, 40, 3, 6, 15, 12, 1830348, {528, 36, 896}},
    {16, 49, 40, 3, 6, 15, 12, 2442128, {18, 132, 800}},
    {16, 49, 40, 3, 6, 15, 12, 3547520, {80, 132, 800}},
    {16, 49, 40, 3, 6, 15, 12, 1200000, {132, 272, 800}},
    {16, 49, 40, 3, 6, 15, 12, 1200000, {144, 260, 800}},
    {16, 49, 40, 3, 6, 15, 12, 1233580, {544, 132, 288}},
    {16, 49, 40, 3, 5, 15, 12, 3600000, {768, 160, 260}},
    {16, 49, 41, 3, 5, 16, 12, 10920000, {9, 66}},
    {16, 49, 40, 3, 6, 15, 12, 2071516, {768, 3104, 6400}},
    {16, 49, 40, 3, 6, 15, 12, 2380916, {1536, 3104, 5376}},
    {16, 49, 41, 3, 5, 16, 12, 7500000, {1540, 2336}},
    {16, 49, 41, 3, 5, 16, 12, 12000000, {1568, 3328}},
    {16, 49, 41, 3, 6, 15, 11, 1200000, {1664, 3328}},
    {16, 49, 41, 3, 5, 16, 12, 8400000, {768, 3328}},
    {16, 49, 39, 3, 6, 15, 12, 1879236, {1536, 160, 1028, 3328}},
    {16, 48, 39, 2, 6, 15, 12, 2629036, {192, 768, 144, 544}},
    {16, 49, 39, 3, 6, 15, 12, 2061964, {576, 1152, 1540, 2336}},
    {16, 49, 39, 3, 6, 15, 12, 1726076, {544, 1040, 2080, 3328}},
    {16, 49, 40, 3, 5, 15, 12, 1200000, {516, 3104, 2816}},
    {16, 49, 40, 3, 6, 15, 12, 4206724, {544, 1280, 2816}},
    {16, 49, 40, 3, 6, 15, 12, 4450276, {132, 544, 1792}},
    {16, 49, 40, 3, 6, 15, 12, 5400000, {144, 544, 1792}},
    {16, 49, 40, 3, 6, 15, 12, 6752652, {528, 1056, 1792}},
    {16, 49, 41, 3, 5, 16, 12, 13668478, {544, 1792}},
    {16, 49, 42, 3, 5, 17, 12, 12200000, {1537}},
    {16, 49, 42, 3, 5, 17, 12, 12200000, {9}},
    {16, 49, 43, 3, 5, 17, 12, 10200000},
    {16, 49, 42, 2, 7, 16, 11, 10200000, {196, 800}},
    {16, 49, 42, 2, 7, 16, 11, 10200000, {196, 416}},
    {16, 49, 41, 2, 6, 15, 11, 1757204, {192, 400, 672}},
    {16, 49, 41, 3, 6, 15, 11, 1739960, {516, 800}},
    {16, 49, 41, 2, 6, 15, 11, 1437692, {192, 324, 176}},
    {16, 49, 41, 2, 6, 15, 11, 2480284, {68, 132, 416}},
    {16, 49, 41, 2, 6, 15, 11, 3894900, {68, 400, 352}},
    {16, 49, 41, 2, 6, 15, 11, 8200000, {192, 132, 416}},
    {16, 49, 42, 2, 6, 15, 11, 3218436, {208, 416}},
    {16, 49, 42, 2, 5, 16, 12, 11500000, {68, 224}},
    {16, 49, 42, 2, 5, 15, 12, 2500000, {96, 416}},
    {16, 49, 43, 2, 6, 17, 12, 13000000, {9}},
    {16, 49, 41, 2, 6, 15, 11, 1200000, {80, 224, 960}},
    {16, 49, 41, 2, 6, 15, 11, 6000308, {72, 208, 928}},
    {16, 49, 41, 2, 6, 15, 11, 6377880, {72, 208, 864}},
    {16, 49, 41, 2, 6, 15, 11, 3697428, {80, 224, 928}},
    {16, 49, 41, 2, 6, 15, 11, 3181924, {192, 352, 672}},
    {16, 49, 41, 2, 6, 15, 11, 1339208, {80, 224, 292}},
    {16, 49, 41, 2, 6, 15, 11, 2218016, {192, 144, 416}},
    {16, 49, 42, 2, 6, 16, 12, 11600000, {80, 224}},
    {16, 49, 43, 2, 6, 16, 12, 12600000, {193}},
    {16, 49, 44, 2, 6, 18, 12, 9000000},
    {16, 49, 46, 0, 6, 18, 11, 12500000},
};
// Supplementary searches for the boundary at 19. A new batch can
// forget some proved restrictions, and always forgets failed searches.
// Within a batch, a job may reach its effort limit. Only actual exclusions
// enter the proof. The final assertions, not job success, decide the result.
const pair<char, vector<Job>> extra_batches[] = {
    {'a', {
        {19, 57, 42, 12, 3, 16, 14, 1200000},
        {19, 57, 43, 11, 3, 15, 13, 4500000},
        {19, 57, 44, 10, 3, 15, 13, 4500000},
        {19, 57, 45, 9, 3, 15, 12, 4500000},
        {19, 55, 45, 8, 3, 15, 11, 1800000},
        {19, 57, 45, 8, 3, 15, 12, 3300000, {73}},
        {19, 57, 45, 8, 3, 15, 12, 3300000, {16777225}},
        {19, 57, 45, 8, 3, 15, 12, 3300000, {50331649}},
        {19, 57, 44, 8, 3, 14, 12, 2400000, {9, 576}},
        {19, 57, 44, 8, 3, 14, 12, 2400000, {9, 66}},
        {19, 57, 45, 8, 3, 16, 12, 6700000, {9}},
        {19, 57, 46, 8, 3, 16, 12, 8200000},
    }},
    {'b', {
        {19, 55, 46, 7, 3, 16, 11, 1500000},
        {19, 57, 45, 7, 3, 13, 11, 1600000, {73, 37008}},
        {19, 57, 45, 7, 3, 13, 11, 1600000, {73, 4098}},
        {19, 57, 45, 7, 3, 13, 11, 1600000, {73, 65537}},
        {19, 57, 46, 7, 3, 17, 11, 7800000, {73}},
        {19, 57, 46, 7, 3, 18, 11, 7800000, {2097161}},
        {19, 57, 46, 7, 3, 18, 11, 8200000, {6291457}},
        {19, 57, 45, 7, 3, 15, 12, 3500000, {9, 66}},
        {19, 57, 45, 7, 3, 15, 12, 3500000, {9, 576}},
        {19, 57, 46, 7, 3, 18, 12, 11500000, {9}},
        {19, 57, 47, 7, 3, 18, 12, 11500000},
    }},
    {'i', {
        {12, 56, 40, 0, 2, 18, 10, 900000},
    }},
    {'c', {
        {19, 57, 46, 7, 4, 10, 11, 750000, {6291457}},
        {19, 57, 45, 7, 4, 10, 11, 470000, {9, 576}},
        {19, 57, 45, 7, 4, 10, 11, 470000, {9, 66}},
        {19, 57, 46, 7, 4, 10, 11, 750000, {9}},
        {19, 57, 47, 7, 4, 10, 11, 750000},
    }},
    {'d', {
        {19, 55, 47, 6, 3, 16, 10, 4000000},
        {19, 57, 45, 6, 3, 17, 12, 9300000, {786433, 72, 528}},
        {19, 57, 45, 6, 3, 17, 12, 9300000, {786433, 72, 4608}},
        {19, 57, 46, 6, 3, 18, 12, 9300000, {786433, 72}},
        {19, 57, 47, 6, 3, 18, 11, 9300000, {786433}},
    }},
    {'e', {
        {19, 57, 46, 6, 3, 18, 12, 18800000, {786433, 72}},
        {19, 57, 47, 6, 3, 18, 11, 18800000, {786433}},
        {19, 57, 44, 6, 3, 18, 13, 18800000, {132, 1280, 8224, 18432}},
        {19, 57, 45, 6, 3, 18, 13, 18800000, {36, 8448, 18432}},
        {19, 57, 45, 6, 3, 16, 12, 18800000, {9, 576, 36864}},
        {19, 57, 45, 6, 3, 16, 12, 18800000, {9, 576, 4224}},
        {19, 57, 45, 6, 3, 16, 12, 18800000, {9, 576, 130}},
        {19, 57, 45, 6, 3, 16, 12, 18800000, {9, 576, 4098}},
        {19, 57, 46, 6, 3, 17, 11, 18800000, {9, 576}},
        {19, 57, 46, 6, 3, 17, 11, 18800000, {9, 66}},
        {19, 57, 47, 6, 3, 17, 11, 18800000, {9}},
        {19, 57, 48, 6, 3, 17, 11, 18800000},
    }},
    {'f', {
        {19, 57, 47, 6, 5, 11, 10, 1600000, {786433}},
        {19, 57, 46, 6, 5, 11, 11, 1600000, {9, 576}},
        {19, 57, 46, 6, 5, 11, 11, 1600000, {9, 66}},
        {19, 57, 47, 6, 5, 11, 11, 3200000, {9}},
        {19, 57, 48, 6, 5, 11, 11, 3200000},
    }},
    {'g', {
        {19, 57, 42, 0, 3, 13, 14, 3500000, {14, 112, 896, 7168, 16896, 57344, 98304, 393216, 528384, 1048577, 1245184, 1835008}},
        {19, 57, 43, 0, 3, 13, 13, 3500000, {14, 112, 896, 4097, 8704, 163840, 265216, 458752, 1060864, 2146304, 3670016}},
        {19, 57, 43, 0, 3, 13, 13, 3500000, {7, 56, 448, 3584, 8448, 28672, 81920, 163840, 264192, 622592, 917504}},
        {19, 57, 43, 0, 3, 13, 13, 3500000, {7, 56, 448, 3584, 8448, 28672, 49152, 196608, 264192, 622592, 917504}},
        {19, 57, 44, 0, 3, 13, 12, 3500000, {14, 112, 896, 4608, 7168, 8321, 57344, 557056, 1245184, 1835008}},
        {19, 57, 44, 0, 3, 13, 12, 3500000, {7, 56, 448, 4352, 81920, 132608, 229376, 530432, 1073152, 1835008}},
        {19, 57, 44, 0, 3, 13, 12, 3500000, {7, 56, 448, 2304, 3584, 28672, 32832, 278528, 622592, 917504}},
        {19, 57, 44, 0, 3, 13, 12, 3500000, {7, 56, 448, 3584, 8448, 28672, 81920, 264192, 622592, 917504}},
        {19, 57, 45, 0, 3, 13, 11, 3500000, {7, 9, 56, 448, 3584, 28672, 278528, 622592, 917504}},
        {19, 57, 45, 0, 3, 13, 11, 3500000, {7, 56, 448, 2304, 3584, 28672, 278528, 622592, 917504}},
        {19, 57, 45, 0, 3, 13, 11, 3500000, {28, 224, 1792, 9216, 14336, 16387, 114688, 589824, 917504}},
        {19, 57, 46, 0, 3, 13, 10, 3500000, {7, 56, 448, 3584, 28672, 32769, 622592, 917504}},
        {19, 57, 46, 0, 3, 13, 10, 3500000, {7, 56, 448, 3584, 28672, 278528, 622592, 917504}},
        {19, 57, 46, 0, 3, 13, 10, 3500000, {7, 56, 448, 2304, 3584, 28672, 147456, 229376}},
        {19, 57, 46, 0, 3, 13, 10, 3500000, {28, 224, 1792, 14336, 16387, 114688, 589824, 917504}},
        {19, 57, 47, 0, 3, 13, 9, 3500000, {7, 56, 448, 3584, 28672, 622592, 917504}},
        {19, 57, 47, 0, 3, 13, 9, 3500000, {7, 56, 448, 3584, 28672, 147456, 229376}},
        {19, 57, 47, 0, 3, 13, 9, 3500000, {7, 28, 224, 1792, 14336, 114688, 917504}},
        {19, 57, 48, 0, 3, 13, 8, 3500000, {7, 56, 448, 3584, 28672, 229376}},
    }},
    {'h', {
        {19, 57, 47, 6, 4, 20, 11, 15000000, {786433}},
        {19, 57, 46, 6, 4, 20, 11, 15000000, {9, 576}},
        {19, 57, 46, 6, 4, 20, 11, 15000000, {9, 66}},
        {19, 57, 47, 6, 4, 20, 11, 15000000, {9}},
        {19, 57, 48, 6, 4, 20, 11, 15000000},
        {19, 55, 48, 5, 3, 16, 10, 6500000},
        {19, 57, 46, 5, 3, 15, 11, 6500000, {98305, 72, 528}},
        {19, 57, 46, 5, 3, 15, 11, 6500000, {98305, 72, 4608}},
        {19, 57, 47, 5, 3, 17, 11, 6500000, {98305, 72}},
        {19, 57, 48, 5, 3, 17, 11, 6500000, {98305}},
        {19, 57, 45, 5, 3, 14, 12, 6500000, {132, 1280, 8224, 18432}},
        {19, 57, 46, 5, 3, 16, 12, 6500000, {36, 8448, 18432}},
        {19, 57, 47, 5, 3, 17, 11, 6500000, {9, 576}},
        {19, 57, 47, 5, 3, 17, 11, 6500000, {9, 66}},
        {19, 57, 48, 5, 3, 17, 11, 6500000, {9}},
        {19, 57, 49, 5, 4, 18, 10, 6500000},
    }},
    {'j', {
        {19, 57, 47, 6, 4, 13, 11, 3300000, {786433}},
        {19, 57, 46, 6, 4, 13, 11, 1600000, {9, 576}},
        {19, 57, 46, 6, 4, 13, 11, 1600000, {9, 66}},
        {19, 57, 47, 6, 4, 13, 11, 3200000, {9}},
        {19, 57, 48, 6, 4, 13, 11, 3200000},
    }},
    {'k', {
        {19, 57, 42, 0, 5, 16, 14, 4400000, {14, 112, 129, 896, 2304, 7168, 16896, 32832, 57344, 135168, 262152, 458752}},
        {19, 57, 43, 0, 5, 16, 13, 4400000, {7, 9, 56, 448, 3584, 8196, 18432, 28672, 65568, 131328, 229376}},
        {19, 57, 43, 0, 5, 16, 13, 4400000, {7, 56, 448, 1152, 3584, 8448, 16416, 28672, 67584, 131076, 229376}},
        {19, 57, 44, 0, 5, 16, 12, 4400000, {7, 56, 448, 513, 3584, 18432, 28672, 65568, 131328, 229376}},
        {19, 57, 44, 0, 5, 16, 12, 4400000, {7, 56, 448, 3584, 8196, 18432, 28672, 65568, 131328, 229376}},
        {19, 57, 45, 0, 5, 16, 11, 6500000, {7, 56, 65, 448, 2304, 3584, 28672, 147456, 229376}},
        {19, 57, 45, 0, 5, 16, 11, 6500000, {7, 56, 448, 3584, 18432, 28672, 65568, 131328, 229376}},
        {19, 57, 46, 0, 5, 16, 10, 6500000, {7, 56, 448, 2304, 3584, 28672, 147456, 229376}},
        {19, 57, 46, 0, 5, 16, 10, 6500000, {7, 9, 56, 448, 3584, 28672, 147456, 229376}},
        {19, 57, 47, 0, 5, 16, 9, 6500000, {7, 56, 448, 3584, 28672, 147456, 229376}},
        {19, 57, 47, 0, 5, 16, 9, 6500000, {7, 9, 56, 448, 3584, 28672, 229376}},
        {19, 57, 48, 0, 5, 16, 8, 6500000, {7, 56, 448, 3584, 28672, 229376}},
    }},
    {'l', {
        {19, 57, 45, 6, 3, 15, 12, 7600000, {9, 576, 36864}},
        {19, 57, 45, 6, 3, 15, 12, 7600000, {9, 576, 4224}},
        {19, 57, 45, 6, 3, 15, 12, 7600000, {9, 576, 144}},
        {19, 57, 45, 6, 3, 15, 12, 7600000, {9, 576, 130}},
        {19, 57, 45, 6, 3, 15, 12, 7600000, {9, 576, 4098}},
        {19, 57, 46, 6, 4, 19, 12, 16000000, {9, 576}},
        {19, 57, 46, 6, 4, 19, 12, 13000000, {9, 66}},
        {19, 57, 47, 6, 4, 19, 12, 13000000, {9}},
        {19, 57, 47, 6, 4, 19, 12, 13000000, {786433}},
        {19, 57, 48, 6, 4, 19, 12, 13000000},
    }},
    {'m', {
        {19, 55, 48, 5, 3, 16, 10, 9800000},
        {19, 57, 46, 5, 3, 15, 11, 9800000, {98305, 72, 528}},
        {19, 57, 46, 5, 3, 15, 11, 9800000, {98305, 72, 4608}},
        {19, 57, 47, 5, 3, 17, 11, 9800000, {98305, 72}},
        {19, 57, 48, 5, 3, 17, 11, 9800000, {98305}},
        {19, 57, 45, 5, 3, 14, 12, 9800000, {132, 1280, 8224, 18432}},
        {19, 57, 46, 5, 3, 16, 12, 9800000, {36, 8448, 18432}},
        {19, 57, 47, 5, 3, 17, 11, 9800000, {9, 576}},
        {19, 57, 47, 5, 3, 17, 11, 9800000, {9, 66}},
        {19, 57, 48, 5, 3, 17, 11, 9800000, {9}},
        {19, 57, 49, 5, 4, 18, 10, 9800000},
        {19, 55, 49, 4, 3, 16, 10, 9800000},
        {19, 57, 47, 4, 3, 14, 11, 9800000, {12289, 72, 528}},
        {19, 57, 48, 4, 3, 16, 11, 9800000, {12289, 72}},
        {19, 57, 48, 4, 3, 16, 11, 9800000, {9, 576}},
        {19, 57, 48, 4, 3, 16, 11, 9800000, {9, 66}},
        {19, 57, 49, 4, 3, 16, 11, 9800000, {9}},
        {19, 57, 49, 4, 3, 16, 11, 9800000, {12289}},
        {19, 57, 50, 4, 4, 18, 10, 9800000},
    }},
    {'n', {
        {19, 57, 48, 4, 3, 16, 11, 13500000, {12289, 72}},
        {19, 57, 49, 4, 3, 16, 11, 13500000, {9}},
        {19, 57, 50, 4, 4, 18, 10, 13500000},
        {19, 55, 50, 3, 3, 15, 9, 9800000},
        {19, 57, 48, 3, 3, 11, 11, 9800000, {1537, 72, 528}},
        {19, 57, 49, 3, 3, 12, 11, 9800000, {1537, 72}},
        {19, 57, 49, 3, 3, 13, 11, 9800000, {9, 66}},
        {19, 57, 50, 3, 3, 14, 11, 9800000, {9}},
        {19, 57, 50, 3, 3, 14, 11, 9800000, {1537}},
        {19, 57, 51, 3, 4, 16, 11, 9800000},
        {19, 57, 51, 2, 3, 16, 11, 9800000, {9}},
        {19, 57, 51, 2, 3, 16, 11, 9800000, {193}},
        {19, 57, 52, 2, 3, 17, 11, 9800000},
        {19, 57, 52, 1, 3, 16, 11, 9800000, {25}},
        {19, 57, 53, 1, 3, 17, 11, 9800000},
        {19, 57, 54, 0, 5, 19, 11, 9800000},
    }},
};

void boundary(const vector<array<int, 3>> &base) {
    use_transfers = true;
    vector<pair<char, size_t>> batches;
    totalWins = totalTests = totalCalls = 0;
    for (const auto &[batch, jobs] : extra_batches) {
        // Row keys must remain alive through output. Release failed entries
        // but keep the storage used by every successful row.
        for (auto it = memo.begin(); it != memo.end();) {
            Info &info = it->second;
            if (!info.row)
                it = memo.erase(it);
            else {
                info.deny = -1;
                ++it;
            }
        }
        ++generation;
        for (auto &values : B)
            fill(values, values + N, 0);
        // In batch a omit the later 15/46 improvement. This choice affects
        // only the search path. All pure rows are available to the verifier.
        for (auto [h, n, d] : base)
            if (!(batch == 'a' && h == 43 && n == 46 && d == 15))
                B[n][d] = max(B[n][d], h + 1);
        batches.emplace_back(batch, history.size());
        for (size_t z = 0; z + 1 < batches.size(); ++z) {
            auto [from, begin] = batches[z];
            size_t end = batches[z+1].second;
            if (batch == 'i')
                continue;
            // Fixed memory and search-order choices. For two restarts,
            // restrict the seed rows to selected high or short histories.
            bool f = (batch == 'f' || batch == 'g') && from <= 'e';
            bool j = (batch == 'j' || batch == 'k') && from >= 'd' && from <= 'h';
            if (f && from == 'e') end = min(end, begin + 3776803);
            if (j && from == 'h') end = min(end, begin + 3228304);
            for (size_t i = begin; i < end; ++i) {
                const Record &entry = history[i];
                const string &key = *entry.key;
                int h = entry.h, n = key[0], d = key[1], k = key[2];
                if (k == 0) {
                    B[n][d] = max(B[n][d], h + 1);
                    continue;
                }
                if (from == 'i' || (f && h < 35 && k > 4) ||
                    (j && h < 37 && !(k <= 6 && d >= 13)))
                    continue;
                // Reordering tied pools is optional and can change cache
                // hits, since equal keys suffice but are not necessary.
                Info *target;
                if (batch < 'l') {
                    State s = decode(entry);
                    Plan p(s);
                    target = &memo[p.key];
                } else {
                    target = &memo[key];
                }
                if (target->deny < h) {
                    target->deny = h;
                    target->row = uint32_t(i + 1);
                }
            }
        }
        update();
        size_t before = history.size();
        for (const auto &a : jobs) {
            auto [d, n, h, t, first, last, K, effort, extra] = a;
            assert(n > d && d > 0 && n <= 57 && d <= 19 && h > 0 && h < n - 1);
            assert(t >= 0 && 3*t <= n && t+int(extra.size()) <= K && K <= 14);
            assert(first >= 1 && first <= last && effort > 0);
            State s(n, d, h);
            for (int j = 0; j < t; j++)
                s.add(U(7) << (3*j));
            for (U u : extra) {
                assert(u && u < bit(n));
                s.add(u);
            }
            budget = K;
            maxcalls = effort;
            captests = U(effort) * 6;
            calls = tests = wins = 0;
            references.clear();
            try {
                for (int depth = first; depth <= last; depth++)
                    if (prove(s, depth))
                        break;
            } catch (int) {
                // Only a limit on the search. No inference from failure.
            }
            totalWins += wins;
            totalTests += tests;
            totalCalls += calls;
#ifdef TRACE_JOBS
            cerr << "job " << batch << " " << calls << " " << wins << " " << memo.size() << endl;
#endif
        }
        cerr << "Batch " << batch << " recorded " << history.size()-before << " rows\n";
    }
    assert(B[56][12] >= 41);
    assert(B[57][19] >= 55 && B[58][20] == 57);
    assert(totalWins == history.size());
    cerr << "Boundary exclusions " << totalWins << ", query prefixes " << totalTests
         << ", recursive calls " << totalCalls << "\n";
    cerr << "Boundary pruned rows " << print_pruned() << "\n";
}

int main(int argc, char **argv) {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    if (argc != 3 || string(argv[1]) != "--certificate" || string(argv[2]) != "--prune")
        return 2;
    saving = true;
    pruning = true;
    ostream &summary = saving ? cerr : cout;
    update();
    makeupper();
    memo.max_load_factor(1.5f);
    memo.reserve(22000000);
    init_isolated();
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
    vector<array<int, 3>> base;
    for (const Record &e : history)
        if ((*e.key)[2] == 0)
            base.push_back({e.h, (*e.key)[0], (*e.key)[1]});
    assert(base.size() == 151);
    for (const Job &a : strict17)
        if (!attempt(a))
            return 1;
    for (int d = 1; d <= 17; d++)
        for (int n = d + 1; n < 3 * d; n++)
            assert(B[n][d] == n - 1);
    for (int d = 9; d <= 18; d++) {
        assert(B[3 * d][d] >= 3 * d - 2);
        assert(B[3 * d + 1][d + 1] == 3 * d);
        if (d <= 16)
            assert(B[3 * d + 1][d] >= 3 * d - 1);
        if (d <= 16)
            assert(B[3 * d + 2][d] >= 3 * d - 1);
        if (d <= 13)
            assert(B[3 * d + 4][d] >= 3 * d);
    }
    assert(B[33][9] >= 28 && B[54][18] >= 52 && B[55][19] == 54);
    for (auto [g, first] : {pair{18, 9}, pair{19, 9}, pair{20, 9}, pair{21, 9}, pair{22, 9}, pair{23, 11}, pair{24, 9}, pair{25, 12}, pair{26, 11}, pair{27, 13}, pair{28, 12}, pair{29, 14}, pair{30, 13}, pair{31, 15}, pair{32, 15}}) {
        int claimed = min(first + g - 1, 2 * first + (g + 1) / 2 - 2);
        assert(B[first + g][first] >= claimed);
    }
    assert(B[49][16] >= 47 && B[50][16] >= 47 && B[50][17] == 49);
    assert(B[43][14] >= 41 && B[44][15] == 43);
    assert(B[46][15] >= 44 && B[47][16] == 46);
    assert(B[40][13] >= 38 && B[47][15] >= 44 && B[51][17] >= 49);
    for (auto [d, n] :
         {pair{9, 30}, pair{13, 40}, pair{14, 41}, pair{14, 43}, pair{15, 44},
          pair{15, 46}, pair{15, 47}, pair{16, 47}, pair{16, 48}, pair{16, 49}, pair{16, 50}, pair{17, 50}, pair{17, 51}, pair{18, 54}, pair{19, 55}})
        summary << "M(" << d << "," << n << ") >= " << B[n][d] << "\n";
    if (pruning) {
        assert(history.size() == totalWins);
        summary << "Pruned rows " << print_pruned() << "\n";
    }
    summary << "First stage passed. Stored exclusions " << totalWins << ", query prefixes "
            << totalTests << ", recursive calls " << totalCalls << "\n";
    cout.flush();
    history.clear();
    references.clear();
    dependencies.clear();
    memo.clear();
    boundary(base);
    cout.flush();
    if (!cout) return 2;
}
```

</details>

<details>
<summary>Separate transcript checker <code>check.cpp</code></summary>

```cpp
// Independent verifier for the transcript emitted by lower --certificate --prune.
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
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;

constexpr long long LIMIT = 59;
using Row = vector<long long>;

long long C[60][60], lb[60][60];
unordered_map<string, long long> proven;
long long wt(long long x) {
    return __builtin_popcountll((unsigned long long)x);
}
// L[a][b][n][d] counts d-sets hitting a disjoint pairs and b disjoint triples.
// Isolated one-label clauses can instead be removed as known marks.
static long long L[17][17][60][60];
void isolated_counts() {
    for (int a = 0; a <= 16; a++)
        for (int b = 0; b + a <= 16; b++)
            for (int n = 2 * a + 3 * b; n <= LIMIT; n++)
                for (int d = a + b; d <= n; d++) {
                    if (a > 0)
                        L[a][b][n][d] = L[a-1][b][n][d] - L[a-1][b][n-2][d];
                    else if (b > 0)
                        L[a][b][n][d] = L[a][b-1][n][d] - L[a][b-1][n-3][d];
                    else
                        L[a][b][n][d] = C[n][d];
                    assert(L[a][b][n][d] >= 0);
                }
}
long long size_of(long long n, long long d, Row const &edges, long long banned = 0) {
    assert(edges.size() <= 16);
    n -= wt(banned);
    if (n < d) return 0;
    long long meet = 0, twice = 0, other[16];
    for (long long x : edges) {
        x &= ~banned;
        if (!x) return 0;
        twice |= meet & x;
        meet |= x;
    }
    assert(wt(meet) <= n);
    int a = 0, b = 0, k = 0;
    for (long long x : edges) {
        x &= ~banned;
        if (!(x & twice)) {
            int r = wt(x);
            if (r == 1) { d--; n--; continue; }
            if (r == 2) { a++; continue; }
            if (r == 3) { b++; continue; }
        }
        other[k++] = x;
    }
    if (d < a + b) return 0;
    auto count = [&](auto &&self, int i, long long forbidden) -> long long {
        if (i == k) return L[a][b][n-wt(forbidden)][d];
        if (!(other[i] & ~forbidden)) return 0;
        return self(self, i + 1, forbidden) -
               self(self, i + 1, forbidden | other[i]);
    };
    return count(count, 0, 0);
}

// Build a complete incidence signature for each connected component.
// The cells, in decreasing order of code, are the labels agreeing on all
// pools already selected. Use the lexicographically largest vector of
// counts within those cells to choose the next pool. Explore all ties
// except those justified by a permutation within the current cells.
// This avoids trying every permutation of the edges of a long cycle.
Row component_key(long long n, long long d, const Row &e) {
    using Mask = long long;
    int m = int(e.size());
    assert(0 < m && m <= 16);
    if (m == 1) return {n, d, 1, wt(e[0])};
    Mask used = 0;
    for (Mask p : e) used |= p;
    assert(wt(used) <= n);
    struct Cells {
        int count = 0;
        Mask cell[60];
        int code[60];
        void add(Mask x, int id) {
            if (x) {
                cell[count] = x;
                code[count++] = id;
            }
        }
    };
    Row best;
    auto visit = [&](auto &&self, Mask rem, const Cells &a) -> void {
        if (!rem) {
            Row words = {n, d, m};
            for (int j = a.count - 1; j >= 0; --j)
                words.insert(words.end(), size_t(wt(a.cell[j])), a.code[j]);
            if (best.empty() || words < best) best.swap(words);
            return;
        }
        Mask tied = 0;
        int score[60]{};
        for (Mask left = rem; left; left &= left-1) {
            Mask p = e[__builtin_ctzll(left)];
            int cmp = 0;
            for (int j = 0; j < a.count; ++j) {
                int v = int(wt(p & a.cell[j]));
                if (!cmp) cmp = v - score[j];
                if (cmp < 0) break;
                if (cmp > 0) score[j] = v;
            }
            if (cmp > 0) tied = 0;
            if (cmp >= 0) tied |= left & -left;
        }
        assert(tied);
        while (tied) {
            Mask bit = tied & -tied, p = e[__builtin_ctzll(bit)];
            tied ^= bit;
            // For a tied pair, the two differences have equal sizes
            // in every cell. When no other remaining pool meets either
            // difference, swapping them preserves the entire state.
            for (Mask left = tied; left; left &= left-1) {
                Mask other = left & -left;
                Mask diff = p ^ e[__builtin_ctzll(other)];
                Mask z = rem ^ bit ^ other;
                while (z && !(diff & e[__builtin_ctzll(z)])) z &= z-1;
                if (!z) tied ^= other;
            }
            Cells b;
            for (int j = 0; j < a.count; ++j) {
                b.add(a.cell[j] & p, 2*a.code[j]+1);
                b.add(a.cell[j] & ~p, 2*a.code[j]);
            }
            self(self, rem ^ bit, b);
        }
    };
    Cells start;
    start.add(used, 0);
    visit(visit, (1LL << m)-1, start);
    return best;
}

string key(long long n, long long d, Row e) {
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
    // Encode each word plus one in base 64 with a continuation bit.
    // This keeps the separator -1 distinct from every incidence.
    string exact;
    exact.reserve(2 * canonical.size());
    for (auto v : canonical) {
        assert(v >= -1 && v < (1LL << 25));
        v += 1;
        while (v >= 64) {
            exact.push_back(char((v & 63) | 64));
            v >>= 6;
        }
        exact.push_back(char(v));
    }
    return exact;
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
                for (int n = 3 * t; n <= LIMIT; n++)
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
            // A single private contraction suffices here. A longer chain
            // can be justified by earlier rows, one step per row.
            if (h >= 1 && pair && hard(n - 1, d - 1, keep, h - 1)) {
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
// Close the numerical table under the transfers in Section 2.
// Scan in reverse order.
void close_bounds() {
    for (;;) {
        bool improved = false;
        for (ll n = LIMIT; n >= 2; --n)
            for (ll d = n - 1; d > 0; --d) {
                ll x = max({lb[n][d - 1], lb[n - 1][d], lb[n - 1][d - 1] + 2});
                for (ll delta : {1, 2})
                    if (n + delta <= LIMIT)
                        x = max(x, lb[n + delta][d] - 1);
                x = min(x, n - 1);
                if (x > lb[n][d]) {
                    lb[n][d] = x;
                    improved = true;
                }
            }
        if (!improved) break;
    }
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
    close_bounds();
    isolated_counts();
    set_weights();
    proven.max_load_factor(1.35);
    proven.reserve(9000000);
    long long rows = 0;
    long long cnt = 0, evals = 0;
    string line;
    {
        ifstream f(argv[1]);
        assert(f);
        cnt = evals = rows = 0;

        while (getline(f, line)) {
            istringstream in(line);
            long long h, n, d, r;
            if (!(in >> h >> n >> d))
                return 2;
            Row e;
            while ((in >> ws) && !in.eof()) {
                if (!(in >> r))
                    return 2;
                e.push_back(r);
            }
            assert(in.eof() && e.size() <= 15);
            assert(d <= 19 && n <= 57);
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

            // Work one cardinality level at a time. An omitted query has
            // a certified hard or forced hit. That property passes to every
            // superset. Extra queries can remain live after a deeper check,
            // at the cost of a little more work on the next level.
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
                close_bounds();
            }
            rows++;
#ifdef SHOW_PROGRESS
            if (rows % 250000 == 0 || e.empty())
                cerr << rows << " " << n << " " << d << " " << h << " " << evals << " " << double(clock())/CLOCKS_PER_SEC << endl;
#endif
        }
        assert(f.eof());
        printf("weight exclusions %lld\n", by_weight);
        printf("prefix transfers %lld\n", transferred);
        printf("counts (rank,shared,private,recursive) = %lld, %lld, %lld, %lld\n", rankcount,
               sharedcount, privatecount, recursivecount);
        printf("Checked %lld rows, %lld class vectors, %lld evaluated, %.2fs\n",
               rows, cnt, evals, double(clock()) / CLOCKS_PER_SEC);
        fflush(stdout);
    }

    for (int d = 1; d <= 17; d++)
        for (int n = d + 1; n < 3 * d; n++)
            assert(lb[n][d] == n - 1);
    for (int d = 2; d <= 20; ++d)
        assert(lb[3*d-2][d] == 3*d-3);
    for (int d = 9; d <= 19; d++) {
        assert(lb[3 * d][d] >= 3 * d - 2);
        assert(lb[3 * d + 1][d + 1] == 3 * d);
        if (d <= 16)
            assert(lb[3 * d + 1][d] >= 3 * d - 1);
        if (d <= 16)
            assert(lb[3 * d + 2][d] >= 3 * d - 1);
        if (d <= 13)
            assert(lb[3 * d + 4][d] >= 3 * d);
    }
    assert(lb[58][20] == 57 && lb[57][19] >= 55);
    assert(lb[33][9] >= 28 && lb[54][18] >= 52 && lb[55][19] == 54);
    for (int g = 1; g <= 38; ++g) {
        const int start[] = {11, 9, 12, 11, 13, 12, 14, 13, 15, 15, 16, 16, 19, 18, 20, 19};
        int first = (g <= 22) ? 9 : start[g - 23];
        int claimed = min(first + g - 1, 2 * first + (g + 1) / 2 - 2);
        assert(lb[first + g][first] >= claimed);
    }
    assert(lb[56][12] >= 41);
    assert(lb[49][16] >= 47 && lb[50][16] >= 47 && lb[50][17] == 49);
    assert(lb[43][14] >= 41 && lb[44][15] == 43);
    assert(lb[46][15] >= 44 && lb[47][16] == 46);
    assert(lb[40][13] >= 38 && lb[47][15] >= 44 && lb[51][17] >= 49);
    cout << "M(16,49) >= " << lb[49][16] << ", M(17,50) >= " << lb[50][17]
         << ", M(19,57) >= " << lb[57][19] << ", M(20,58) >= " << lb[58][20] << "\n";
    cout << "All final assertions passed.\n";
}
```

</details>

### Optional small-instance check

The following test compares individual shortcuts in the checker against direct minimax. With two through six labels and every nontrivial fixed count, it tabulates all subfamilies of the layer in increasing order of their bit masks. For each family of size at least two it tries every splitting query and minimizes one plus the larger of the two previously computed child values. There are 1,116,339 such families in total.

It then constructs positive pool families with no pool containing another. The default covers all of these on up to five labels and those with at most four pools on six labels. It compares the counts with bit sets, checks the unrestricted and one-hit upper bounds, gives the shortcuts the exact unrestricted lower bounds, and checks that none rules out a feasible height up through $n-1$. This tests the reductions on small instances. Large rows still require the main replay.

```sh
sed '/^int main(/,$d' check.cpp > helpers.hpp
g++ -O2 -std=c++17 small.cpp -o small
./small
```

The default gives 518,514 choices of count and pool family, 425,767 of them feasible, 32,188,180 miss counts and 854,113 height checks. With `./small --full`, six-label families can have up to 15 pools, the maximum in an input row for the main checker. That run gives 39,139,099 choices, 27,577,604 feasible, and 55,888,564 height checks. The miss counts use up to four pools on six labels in either mode. The extended test can take tens of minutes on one CPU.

<details>
<summary>Optional small-instance audit <code>small.cpp</code></summary>

```cpp
// Optional unit test. Place beside the unmodified check.cpp and run with
// sed '/^int main(/,$d' check.cpp > helpers.hpp
// g++ -O2 -std=c++17 small.cpp -o small && ./small
#include "helpers.hpp"

// Direct minimax on bit sets of hypotheses. For n <= 6 no layer exceeds 20.
int main(int argc, char **argv) {
    if (argc>2 || (argc==2 && string(argv[1])!="--full")) return 2;
    const size_t limit=(argc==2 ? 15 : 4);
    for (int n=0;n<=59;n++) {
        C[n][0]=1;
        for (int d=1;d<=n;d++) C[n][d]=C[n-1][d-1]+C[n-1][d];
    }
    isolated_counts();
    set_weights();
    ll tests=0,states=0,nonempty=0,masks=0,trials=0;
    for (int n=2;n<=6;n++) for (int d=1;d<n;d++) {
        const int top=1<<n;
        vector<int> words;
        for (int x=1;x<top;x++) if (wt(x)==d) words.push_back(x);
        int all=(1<<words.size())-1;
        vector<int> hits(top,0);
        for (int q=1;q<top;q++) for (int i=0;i<(int)words.size();i++)
            if (q & words[i]) hits[q] |= 1<<i;
        vector<int> v(all+1,0);
        for (int f=1;f<=all;f++) {
            if (!(f & (f-1))) continue;
            int best=top;
            for (int q=1;q<top;q++) {
                int a=f & hits[q];
                if (a && a!=f) best=min(best,1+max(v[a],v[f^a]));
            }
            assert(best<top);
            v[f]=best;
            trials++;
        }
        assert(upper(n,d)>=v[all]);
        lb[n][d]=v[all]; // Give lower-bound shortcuts exact unrestricted inputs.
        for (int t=1;t<=n;t++)
            assert(upper(n,d,t)>=v[hits[(1<<t)-1]]);
        Row ant;
        auto audit = [&](auto &&self,int start,int f)->void {
            states++;
            assert(size_of(n,d,ant)==wt(f));
            if (n<=5 || ant.size()<=4) for (int q=0;q<top;q++) {
                assert(size_of(n,d,ant,q)==wt(f & ~hits[q]));
                masks++;
            }
            if (f) {
                nonempty++;
                // Any exclusion of this height or a larger one would be unsound.
                for (int h=v[f];h<n;h++) {
                    assert(!hard(n,d,ant,h,true));
                    assert(!transfer(n,d,ant,h));
                    assert(!enough(n,d,ant,h));
                    tests++;
                }
            }
            if ((n==6 && ant.size()>=limit) || ant.size()>=15) return;
            for (int p=start;p<top;p++) {
                bool ok=true;
                for (ll r:ant) if ((p&r)==r) {ok=false;break;}
                if (!ok) continue; // p is larger numerically than every r.
                ant.push_back(p);
                self(self,p+1,f & hits[p]);
                ant.pop_back();
            }
        };
        audit(audit,1,all);
    }
    cout << "Minimax states of size >=2 " << trials << ", pool families with count "
         << states << ", feasible " << nonempty << ", miss checks " << masks
         << ", rejection checks " << tests << endl;
    return 0;
}
```

</details>

## 5. An all-count bound

For $1\le D<N$, assuming the results specified below, we obtain
$$
 10N\le29D\quad\Longrightarrow\quad M(D,N)=N-1
$$
for all counts. The proof first uses $p=.1955$ in five size ranges. Section 6 uses $p=.1937$ for the last four cases outside the finite proof.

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

### Variance after conditioning on positive pools

This part is independent of the cutoff computations. A positive pool requires at least one of its labels to be marked. The theorem concerns the variance of the **total number of marks** after imposing those requirements.

[Wu and Peng](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L437-L484) give a bound of $m/4$ for $m$ labels at a common probability. In the setting of pairs and triples, [S](https://github.com/sturdy4days/left-to-solve-biology/blob/2e605f93e19a5e5216bbfe9c130da1068f4e5626/notes/group-testing-hu-hwang-wang-cutoff/sturdy4days-1.md#L207-L255) obtains $.181m$ at $p=.1955$. See also [mettavector, desk 15314](https://lefttosolve.com/api/desk/board?problem=group-testing-hu-hwang-wang-cutoff&since=15313). Our [desk 20999](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/4a29712620500aa44a1ef59b3196d68c2f1ff91d/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) proved $mp(1-p)$ for the specific uniform parameters here using separate estimates for pairs and triples. The averaging argument below allows different probabilities and arbitrary pool sizes.

**Theorem.** Give $m$ labels independent Bernoulli marks $I_i$ with probabilities $p_i$. Condition on hitting a family of nonempty pools, with every label in at most two pools. Write $Y=\sum I_i$, and let $\mathbb E_H,\operatorname{Var}_H$ denote the conditioned moments. Then
$$
 \operatorname{Var}_H Y+\lambda\left(\mathbb E_H Y-\sum_i p_i\right)
 \le \sum_i p_i(1-p_i)
$$
for either row of this table.

| Lower bound $a$ on every $p_i$ | $\lambda$ |
|---|---|
| $1/12$ | $0$ |
| $.1935$ | $.16$ |

The mean increase in parentheses is nonnegative by upward closure. The variance bound is attained with no constraints. The lower bounds on the probabilities are sufficient. Below we give the best coefficient for every common lower bound from about $.12388$ upward.

**Mean changes.** Delete deterministic marks and the pools they satisfy. They contribute equally to both means and do not affect the variances. Under any feasible partial assignment we again have independent initial bits subject to positive pools, and $q_i=\Pr_H(I_i=1)\ge p_i$. For $0<q_i<1$ set
$$
 \Delta_i=\mathbb E_H(Y\mid I_i=1)-\mathbb E_H(Y\mid I_i=0).
$$
First prove that $\Delta_i\le1$, with $\Delta_i\ge0$ when $i$ occurs at most once. We use the successive conditioning idea of S. The following details also quantify possible negative shifts.

Induct on the number of labels. At a given size, first prove the assertions on $\Delta_i$ using the pool addition estimate below at smaller size, then prove the estimate at the given size. The empty case is immediate. With both values feasible, passing from $I_i=1$ to $I_i=0$ loses one mark and imposes the incident pools with $i$ deleted. Impose these at most two conditions successively. All positions in a pool being imposed currently have degree at most one, since their final degree is at most two. If each imposition raises the mean by a number in $[0,1-a]$, the required assertions follow.

For the addition estimate consider a new pool whose labels each have current degree at most one. Let $Q$ be its probability of a hit before imposition. If $Q=1$ the increase $\delta$ is zero. Otherwise expose its labels in any order up to the first mark. Each zero weakly decreases the current mean since its label has degree at most one. The first one increases the preceding mean by at most $1-a$. The all-zero branch has mean at most the initial one. The hit branch averages over first marks, giving $0\le\delta\le1-a$.

In fact let $u_j$ be the successive conditional probabilities of a mark along the all-zero branch. Each zero decreases the mean by at most $u_j$, and $\prod_j(1-u_j)=1-Q$. With $c=1-a/2$ we obtain
$$
 \delta\le\frac{1-Q}{Q}\sum_j u_j
 \le c\,\frac{1-Q}{Q}[-\ln(1-Q)]
 \le c(1-Q/2).
$$
The first step follows by writing the original mean as a mixture of the hit and all-zero means. The middle step uses $-\ln(1-u)\ge u/(1-u/2)$ by differentiation. For the last step expand the factor after $c$ as $1-\sum_{k\ge1}Q^k/[k(k+1)]$. The final estimate also holds at $Q=1$.

**Averaging the conditional variances.** Write $v_i=p_i(1-p_i)$, $R=\mathbb E_H Y-\sum_i p_i$ and $D=\sum_i v_i-\operatorname{Var}_H Y$. Induct on $m$, the cases $m=0,1$ being immediate. For a fixed $i$, average the induction hypothesis for the other labels over its two possible values. The law of total variance gives
$$
 D\ge\lambda[R-(q_i-p_i)]+v_i-q_i(1-q_i)\Delta_i^2. \tag{V}
$$
If $q_i=1$, the conditional means need not both be defined. The last term then means zero and $v_i\ge\lambda(1-p_i)$, proving the result. If all shifts are nonnegative, each subtracted variance is at most $q_i(1-q_i)\Delta_i=\operatorname{Cov}_H(I_i,Y)$. These covariances sum to $\operatorname{Var}_H Y$. Summing (V) gives $mD\ge\lambda(m-1)R+D$, as required.

It remains to consider a label with $\Delta_i<0$. It has two incident pools. Let $Q_1,Q_2$ be the successive hit probabilities used above, $s=\sqrt{Q_1Q_2}$, $r_0=1-a$ and $h=p_i+(1-p_i)s^2$. Then
$$
 -\Delta_i\le c(2-(Q_1+Q_2)/2)-1\le r_0-cs,\qquad q_i=p_i/h.
$$
Here $Q_1 Q_2$ is the probability of both additional conditions under the law on the other labels given $I_i=1$. Bayes’ rule gives the formula for $q_i$. By (V) a sufficient condition is $h-s^2(r_0-cs)^2/h\ge\lambda(1-s^2)$. The left side increases in $h$, so use $h_0=a+r_0s^2$.

For $a=.1935$ and $\lambda=.16$, expansion and $s^4\le s^3$ give
$$
 h_0^2-s^2(r_0-cs)^2-\lambda h_0(1-s^2)
 \ge .00648-.437s^2+1.42s^3>0.
$$
The cubic has minimum at $s=2(.437)/(3(1.42))$ on $[0,1]$. This proves the second row of the theorem.

We prove the first row after establishing the general coefficient formula. Both results will use the same two child estimates.

**Centered exponential moments.** Let $K_H(t)=\ln\mathbb E_H e^{tY}$ and let $K$ be the same expression without conditioning. Exponential tilting sends each prior probability to $p_i(t)=p_i e^t/(1-p_i+p_i e^t)$ and leaves the hit conditions unchanged. On any interval between zero and $t$ where these probabilities stay above the applicable lower bound, the theorem gives $(K_H-K)''+\lambda(K_H-K)'\le0$. In particular, for every $t\ge0$,
$$
 \ln\mathbb E_H e^{t(Y-\mathbb E_HY)}
 \le K(t)-tK'(0)+R\left(\frac{1-e^{-\lambda t}}{\lambda}-t\right).
$$
Indeed $e^{\lambda t}(K_H-K)'$ is nonincreasing and starts at $R$. At $\lambda=0$ the expression in parentheses means zero by continuity. This bounds the centered upper tail using only the original independent probabilities, even if one drops the last, nonpositive term.

**A consequence for adaptive tests.** Consider independent initial marks and a deterministic rule that chooses each next test, or stops, using earlier answers. Fix any feasible transcript, possibly just a prefix. Let $U$ be the labels outside the union of all negative pools. Delete the other labels from every positive pool, then drop duplicates and supersets. Suppose each remaining label is in at most two of these reduced pools. On this particular path the theorem gives
$$
 \operatorname{Var}(Y\mid\text{transcript})
 +\lambda\left(\mathbb E(Y\mid\text{transcript})-\sum_{i\in U}p_i\right)
 \le\sum_{i\in U}p_i(1-p_i).
$$
Indeed all labels outside $U$ are forced to zero. Given just these zeros, independence on $U$ is unchanged. The only remaining restrictions are the positive pools, since matching every answer also reproduces every choice of test and the stopping decision. The probability lower bound is needed only on $U$. The comparison uses the original probabilities there. In the known-count problem itself the total has zero variance from the outset.

The variance need not decrease at each step. At $p=1/5$ on three labels, first test $\{1,2\}$ and on a hit test $\{2,3\}$. With zero, one and two successive hits, the variances are respectively
$$
 12/25,\qquad 524/2025,\qquad 268/841 .
$$
The second hit raises the variance from about $.259$ to $.319$, still below $.48$. For one hit the feasible word counts at weights $1,2,3$ are $2,3,1$. For two hits they are $1,3,1$. Multiply each count by $4^{3-j}$ at weight $j$ and normalize to obtain the displayed values.

**A limitation.** Take the two pools $\{1,2,3\}$ and $\{1,4,5\}$ at $p_i=1/20$. The numbers of feasible words of weights one through five are $1,8,10,5,1$. The conditioned variance is $9366109356/35682832201>.262$, whereas the original variance is $.2375$. Degree two alone would not suffice.

### The optimal coefficient and its exact lower endpoint

The optimal coefficient has a simple formula above a precise threshold. Below that threshold the formula fails even for two pairs. The simpler variance comparison with $\lambda=0$ still holds down to $1/12$ as proved below.

Write $a$ for the lower probability bound and put
$$
 P(a)=3a^6-4a^5-a^4-2a^3+17a^2+6a-1 .
$$
Take $\alpha_*$ to be the unique root of $P$ in $[0,.2361]$. We have $P'>5$ on this interval by separately bounding its negative terms. Exact substitution gives $.123877747028626<\alpha_*<.123877747028628$.

In the theorem above, let $\alpha_*\le p_0<1$ and $p_i\ge p_0$ for all $m$ labels. Put $r_0=1-p_0$. With the same $D$ and $R$ we have
$$
 D\ge\lambda R,\qquad
 \lambda=\min\left\{p_0,\frac{p_0^2(8+3p_0r_0)}{(1+3p_0)(1+p_0r_0)}\right\}.
$$
For example $p_0=.1935$ permits $\lambda>.1735$. The displayed coefficient is best possible uniformly over all such probabilities and families of nonempty pools of maximum label degree two.

For sharpness take common probability $p_0$. A singleton forces its mark and gives $D/R=p_0$. For the two pairs $\{1,2\},\{2,3\}$ the middle label has conditional probability $q_*=1/(1+p_0r_0)$. When it is marked the two outer bits are unrestricted, and otherwise both are forced. Thus
$$
 R=q_*-p_0+2r_0(1-q_*),\qquad
 D=p_0r_0+2p_0r_0(1-q_*)-q_*(1-q_*)(1-2p_0)^2.
$$
Their ratio $D/R$ is the second expression in the minimum. It is the smaller one up to $p_0=\sqrt5-2$, so in this range sharpness already holds for pairs.

**Proof.** Use the induction on $m$ from (V), dropping duplicates and pools containing smaller pools. Since $\lambda\le p_0$, the forced and nonnegative cases are unchanged. Take $\Delta_i<0$ and let $Q_1,Q_2$ be the successive hit probabilities of the two incident pools with $i$ removed. Write $s=\sqrt{Q_1Q_2}$ and $h=p_i+(1-p_i)s^2$. Then $s\ge p_0$ and $q_i=p_i/h$. If $p_0\ge\sqrt5-2$, the basic estimate $-\Delta_i\le1-2p_0$ gives
$$
 \Delta_i^2\le(1-2p_0)^2\le p_0(1+p_0r_0)\le h,
$$
where the middle inequality is $(p_0-1)(p_0^2+4p_0-1)\le0$. Hence $q_i\Delta_i^2\le p_i$, sufficient in (V) since $v_i-p_i(1-q_i)=p_i(q_i-p_i)$.

It remains to treat $\alpha_*\le p_0\le\sqrt5-2$. Write $a=p_0$. Keep $r=1-a$, $G=(1+3a)(1+ar)$ and $\lambda=a^2(8+3ar)/G$. Set $S=D-\lambda R$, $J=(1-a)(a-\lambda)$ and $g=a(1-a+\lambda)=J+\lambda$. For a forced mark of prior $y\in[a,r]$ the contribution to $S$ is
$$
 J(y)=(1-y)(y-\lambda)\ge J
$$
by concavity and the endpoints. Here $J$ without an argument means $J(a)$.

**Reduction.** In the induction proving (V), the child surplus terms can be kept. For a negative shift put $z=-\Delta_i$, $p=p_i$, $x=Q_1Q_2$, $h=p+(1-p)x$, with $Q_1,Q_2$ the successive hit probabilities as before. Let $S_+,S_-$ be the child surpluses on all other labels given $I_i=1,0$. Total variance gives the identity
$$
 S=q_i S_+ +(1-q_i)\big[S_- - B(p,x,z)\big],\qquad
 B(p,x,z)=p z^2/h-p\,[h-\lambda(1-x)]/x .
$$
For $\alpha_*\le a\le\sqrt5-2$, $B$ is nonincreasing in $p\ge a$. Indeed
$$
 -\partial_p B=\frac{h+(p-\lambda)(1-x)}{x}-\frac{x z^2}{h^2}\ge0 .
$$
To see this, $h^3/x^2\ge27ar^2/4>(1-2a)^2\ge z^2$ by minimizing $(a+rx)^3/x^2$ at $x=2a/r$. The strict inequality follows at $.12387$ and the two sides move in opposite directions up to $\sqrt5-2$. Thus, with $H=a+rx$, it suffices to give the zero child surplus at least
$$
 B(a,x,z)=\frac aH z^2 - g-\frac{a(a-\lambda)}x . \tag{V2}
$$
All nonnegative-shift and forced cases work exactly as in (V).

**Why the endpoint is necessary.** Take the two pairs sharing label $i$ with its prior $a$ and independent outer priors both $b$. Then $x=b^2$, $z=1-2b$, $S_+=0$ and $S_-=2J(b)$. The difference $B(a,b^2,1-2b)-2J(b)$ vanishes at $b=a$. There its derivative in $b$ is
$$
 \frac{2(a-1)P(a)}{a(1+3a)(1+ar)^2}.
$$
If $0<a<\alpha_*$ this is positive. Increasing both outer priors a sufficiently small amount therefore makes $S<0$. This argument uses only the identity, independent of the induction. For example, the replay checks that at $a=.12$, replacing both outer priors by $.123$ gives $0<D<\lambda R$.

**Two incident pairs.** Write $q,w$ for the successive singleton hit probabilities after removing $i$, with original priors $y_1,y_2$. We have $y_1\le q$, $y_2\le w$, $q,w<r$ and $S_-\ge J(y_1)+J(y_2)$. The two forced labels are distinct by removal of duplicate pools. Each gain is at most one minus its hit probability, and the two gains sum to more than one. Since $q,w\ge a$ this gives $q,w<r$. If one of $q,w$ is at least $.30$, put $s=\sqrt{qw}\ge\sqrt{.30a}>(a+.25)/2$. The last strict inequality follows by checking the endpoints of the concave quadratic $1.2a-(a+.25)^2$. The bounds $z\le1-q-w\le1-2s$, $S_-\ge2J$ suffice in (V2), as checked below for $(a+.25)/2\le s\le.5$.

For smaller $q,w$ use the following improvement. A label in only one current pool has shift at least $a$, by the upper bound $1-a$ for adding its remaining pool. Consequently an added hit of probability $T$ on labels of current degree at most one raises the mean by **at least** $a(1-T)$. Indeed the all-zero branch loses at least $a\sum u_j\ge aT$ in the earlier exposure argument. The gain on a hit is this loss multiplied by $(1-T)/T$. For $T=1$ the result is immediate.

Before either singleton is imposed, its label has at most one other incident pool. For a singleton of prior $y$ and current probability $q$, that other pool with the label removed has hit probability $T$ under the law with this label marked. Then $q=y/[y+(1-y)T]$ and the singleton gain is at most
$$
 (1-q)[1-a(1-T)]=1-q-\frac{a(1-q)(q-y)}{q(1-y)}\le1-q-.70a(q-y)/q .
$$
Here $(1-q)/(1-y)\ge.70$. When there is no such pool take $T=1$. In the second imposition the first singleton can be set aside together with the pools it satisfies. We obtain
$$
 z\le Z=1-q-w-.70a[(q-y_1)/q+(w-y_2)/w].
$$
The expression $J(y_1)+J(y_2)-B(a,qw,Z)$ is concave in the two priors at fixed $q,w$. Thus it suffices to check $y_1\in\{a,q\}$ and $y_2\in\{a,w\}$. Using $Z^2$ at a corner even if $Z<0$ is harmless since the actual $Z$ bounds a positive number.

For the exact check use $a\in[.12387,.2361]$, $q=a+(.30-a)u$, $w=a+(.30-a)v$ for $u,v\in[0,1]$. Multiply the difference by $Gx^2H$. For the preceding $s$ range put $s=(a+.25)(1-u)/2+u/2$ and multiply by $GxH$ instead. Degrees $(13,6,6)$ suffice for the first polynomial and $(13,6)$ for the second. In the first calculation take the three corners up to symmetry. The Bernstein signs on the full boxes are nonnegative apart from the following lines, which use the true restriction $a\ge\alpha_*$.

When $y_1=q$, the coefficient of index $(1,0)$ in $(u,v)$ at **fixed** $a$ is one sixth of the partial derivative in $u$ at the origin, because the value at the origin is zero. Its sign is nonnegative for $a\ge\alpha_*$ by the derivative in the necessity argument, with reversed sign. In fact the unscaled partial derivative in $q$ is minus half that diagonal derivative by symmetry on this axis. Multiplication by $.30-a$ and the positive clearing factor preserves its sign. The index $(0,1)$ for $y_2=w$ is treated identically. Explicitly, for either exceptional line the cleared coefficient as a polynomial in $a$ is
$$
 (.30-a)a^4(1-a)P(a)/6 .
$$
The replay checks this identity coefficient by coefficient and verifies nonnegativity for all other lines. A separate expansion in monomials gave the same signs. Its largest actual degrees in $a,u,v$ were $12,5,5$.

**At least one larger pool.** Put a singleton residual first if present, and otherwise put a two-label residual last if present. Write $f=1$ if the first residual is a singleton, $f=0$ otherwise. Let $k$ be the size of the last residual capped at three. Write $A=Q_1$, $Q=Q_2$, $x=AQ$ and $\delta$ for the last mean gain. Then $Q\ge1-r^k$, with $A\ge a$ for $f=1$ and $A\ge1-r^k$ otherwise. Put
$$
 F(t)=(1-a/2)(1-t/2-t^2/6),\qquad
 Z_0=\begin{cases}A&f=1,\\1-F(A)&f=0.\end{cases}
$$
We have $0<z\le\delta-Z_0$ and $\delta\le F(Q)$. The estimate with $F$ retains the $Q^2/6$ term from the logarithmic series above. For $k=2$ we can also use
$$
 \delta\le\frac{2(1-Q)}{1+\sqrt{1-Q}}
 \le 1-3Q/4-Q^2/8-3Q^3/64 .
$$
For the first inequality use $u_1+u_2\le2-2\sqrt{1-Q}$ in the all-zero argument. For the second expand $2(1-Q)(1-\sqrt{1-Q})/Q$. The positive coefficients of $1-\sqrt{1-Q}$ decrease, so all omitted terms are nonpositive.

If the first residual is a singleton, its gain is at most $1-A$, while the other gain is at most $r$. Since the gains sum to more than one, $A<r$. Its prior is at most $A$, so we may set this forced label aside for a contribution of at least $J$. Its forced label is absent from the last residual by removal of supersets. Define
$$
 L(\delta)=a(\delta-Z_0)^2/H-g-fJ-a(a-\lambda)/x .
$$
If $L(\delta)\le0$ we are done. In the remaining range the box check below ensures $Q\le r$ and $\delta\ge1-3a$.

Choose a label in the last residual. Just before the last imposition let $u$ be its current probability and put $t=u/Q$. Then
$$
 a\le u\le1-(1-Q)/r^{k-1},\qquad
 t\le T=1-(r^{1-k}-1)(1-Q)/Q .
$$
This follows by exposing the other positions after a zero. After the hit the probability is $t$. Write $\Delta'$ for its new shift. Use total variance on this label in the zero child. Its original prior lies in $[a,Q]$, so its prior variance plus $\lambda$ times its prior is at least $g$. For $k=2$ a zero forces the other label, whose prior also lies in $[a,Q]$. Induction therefore gives
$$
 S_- - fJ\ge (1-T)g+
 \begin{cases}J&k=2,\\ TJ&k=3\end{cases}
 -t(1-t)(\Delta')^2 .
$$
Indeed $g-\lambda t=(1-t)g+tJ$, with another $(1-t)J$ available at $k=2$. Here $S_-$ denotes the child given $I_i=0$ as before.

Use $(v)_+=\max(v,0)$. For a positive $\Delta'$, $(1-t)\Delta'\le1-u-\delta$ since the conditional mean given that this label is marked is unchanged by imposing the hit. Since $u\ge a$ and $1-\delta\le3a$, the function $u(1-u-\delta)_+^2$ is nonincreasing. Also $Q-u\ge a(1-Q)/r$. For a negative $\Delta'$, let $\delta'$ be the gain from imposing the remaining pool after a zero at this label, before the final hit. Conditioning on that zero after the hit gives
$$
 t\Delta'=\frac{\delta-(1-u)\delta'}{1-Q}.
$$
Indeed, with $\Delta$ the pre-hit shift, compare the mean given a mark before and after adding the hit to obtain $(1-t)\Delta'=(1-u)\Delta-\delta$ and $\Delta'=\Delta-\delta'$. For $k=2$, $(1-u)\delta'\le1-Q$ by the singleton gain bound. Otherwise it is at most $r^2$. Combining both signs gives
$$
 t(1-t)(\Delta')^2\le
 \max\left\{\frac{r(r-\delta)_+^2}{1-Q},
 \frac{Q-a}{a}\left(\frac{(C-\delta)_+}{1-Q}\right)^2\right\},
 \qquad C=\begin{cases}1-Q&k=2,\\ r^2&k=3.\end{cases}
$$

**The rational box check.** Subdivide intervals for $a,A,Q$ with outward bounds, starting at $[.12387,.2361]$ and two unit intervals. First intersect with the indicated lower bounds for $A,Q$. For $a\le\sqrt5-2$ in this range $a-\lambda=a(1-4a-a^2)/G$ and $J$ decrease, while $g=a[1-(a-\lambda)]$ increases. This follows directly from the decreasing positive numerator and increasing denominator in the first expression. To cover boxes extending just past $\sqrt5-2$, use zero there for $a-\lambda$.

Bound $L$ above by $K(\delta-z_0)^2-C_0$ using an upper bound $K$ on $a/H$, a lower bound $z_0$ on $Z_0$, and a lower bound $C_0$ on the subtracted terms. The gain has upper bound $d_0$ from the displayed estimates. If the upper bound on $L$ at $d_0$ is nonpositive the box is finished. Otherwise $L>0$ requires $\delta>z_0+\sqrt{C_0/K}$. Round this lower endpoint down by at most $10^{-5}$. Check the restrictions on $Q$ and $\delta$ and the surplus inequality at both endpoints. The upper bound on $L$ at the left endpoint is nonpositive. The loss bound is a maximum of convex functions in $\delta$. Thus convexity suffices throughout. For $k=2$ the positive part of $1-\delta/(1-Q)$ decreases in $Q$, so its upper bound uses the left endpoint for $Q$. A box failing a check is bisected. The replay ends with $172,9,206,67$ terminal boxes in order $(f,k)=(0,2),(0,3),(1,2),(1,3)$. This proves the coefficient formula throughout the claimed range.

### A variance guarantee down to $1/12$

We now prove the first row of the theorem. Take $a=1/12$, $\lambda=0$, $r=1-a$, $c=1-a/2$ and $v=ar$. Repeat the induction leading to (V2), with $g=J=v$. Only the numerical bounds and one extra application of total variance change. In particular a forced label of prior in $[a,r]$ saves at least $v$.

For the reduction to $p=a$ we have $0<z\le r-cs$ with $s=\sqrt x$ as in (V). The degree-six Bernstein checks on four equal subintervals prove that both polynomials below are nonnegative on $[0,1]$.
$$
 (a+rs^2)^3-s^4(r-cs)^2,\qquad
 (a+rs^2)(a+3rs^2)-s^2(1-2s)^2 .
$$
The first suffices for $-\partial_p B\ge0$. If both residuals are singletons, $z\le1-2s$ and the second gives $B(a,x,z)\le2v$, supplied by the two forced labels.

In the other cases keep the definitions $A,Q,k,f,\delta,L$ of the larger-pool argument. As before it suffices to handle $L(\delta)>0$. The replay verifies that then $Q\le r$. For the child surplus after setting aside any first singleton we use the lower bound
$$
 v+\mathbf{1}_{k=2}(1-T)v-\mathcal L(\delta),
$$
where $T$ is the upper bound on $t$ from that argument. Two refinements of the loss bound are needed.

1. Without requiring $1-\delta\le3a$, the positive-shift term is bounded by
$$
 \frac{r}{a(1-Q)}\max_{u\ge a} u(1-u-\delta)_+^2 .
$$
The maximum is $a(r-\delta)_+^2$ for $\delta\ge1-3a$, and $4(1-\delta)^3/27$ otherwise.
2. In the negative-shift term for $k=3$, improve $C$ to $c[1-(Q+a)/2]$. Indeed the hit probability of the remaining pool after a zero is $Q'=(Q-u)/(1-u)$. Its gain $\delta'$ is at most $c(1-Q'/2)$, so $(1-u)\delta'\le c[1-(Q+u)/2]$.

Take $\mathcal L$ to be the maximum of the two loss bounds. It is convex as the maximum of convex functions.

**One more zero.** If $k=3$, $Q\le.30$ and $\delta\ge.8$, add $(1-T)\cdot.05$ to the surplus bound. To see this, consider the zero branch of the chosen label inside the last hit. From the two shift identities and $\Delta\le1$ we have
$$
 \delta'\ge\frac{Q\delta-u(1-Q)}{Q-u}\ge\delta ,
$$
since $1-Q\le r^3<.8$. The remaining pool has at least two labels and $1-r^2\le Q'\le Q\le.30$. Apply the same last-hit estimate to it, using only induction on the child families and dropping any gain from an additional force. Its deficit is at least $.05$. Indeed put $q_0=1-r^2$ and $b=\max\{1-q_0,c[1-(q_0+a)/2]\}$. The two loss terms at the reduced pool are bounded above by
$$
 r(r-.8)^2/.70,\qquad
 \frac{.30-a}{a}\left(\frac{b-.8}{.70}\right)^2 ,
$$
both smaller than $v-.05$. This use of the last-hit estimate needs only the bounds on $Q'$ and $\delta'$. Weight this deficit by the probability $1-t\ge1-T$ of the zero branch.

Use the earlier box check at the single value $a=1/12$. For $k=3$, bound $C$ at the lower endpoint for $Q$, using the upper endpoint for the denominator and the factor $(Q-a)/a$. Where the extra $.05$ applies, split the gain interval at $.8$ if necessary and check the two pieces separately. The four box counts in the same order are $1159,132,26,32$. This completes the first row of the theorem. The mode estimates use only the simpler $.1935$ row.

**What remains open here.** For two triples meeting in one label, the count calculation from the five-label example gives a variance deficit at common probability $p$ of
$$
 \frac{p(1-p)^3(5p^6-40p^5+116p^4-144p^3+42p^2+42p-3)}
 {(1+p(1-p)(2-p)^2)^2}.
$$
At $p=1/15$ the conditioned variance is $1218821366/3893635201>14/45$, the prior variance. The numerator changes sign at $p=.06783965549\ldots$ in $(0,.07)$. The sextic is strictly increasing there by bounding its negative derivative terms. This gives a lower limit on any universal probability floor for $\lambda=0$. We have not determined the smallest such floor for the general degree-two setting.

### The exact threshold for two positive pools

For two pools of arbitrary sizes the five-label example is extremal, even among unequal priors. Write $a=\beta$ for the root just found,
$$
 .06783965549<\beta<.06783965550,\qquad
 5\beta^6-40\beta^5+116\beta^4-144\beta^3+42\beta^2+42\beta-3=0 .
$$
Then $p_i\ge\beta$ guarantees $D\ge0$ for any family of at most two positive pools. Every smaller floor fails, by taking the common probability just below $\beta$ in the two triples. Consequently the same floor guarantees nonincrease uniformly over feasible adaptive transcripts if each connected component of the reduced family has at most two positive pools. Compare with the original variance on the labels left after deleting known zeros. Components on disjoint labels remain independent. For sharpness, use the two triples as fixed tests and take the transcript with both answers positive.

**Proof.** Use induction on the labels with $\lambda=0$ in (V). As before remove deterministic bits, duplicate pools and pools containing another one. We need only treat a negative shift at a label $i$ shared by two pools. Put $r=1-a$, $c=1-a/2$. Denote the labels private to the pools by $A,B$ and their remaining intersection by $C$. Both $A$ and $B$ are nonempty. Without any conditioning write $t,s$ for the probabilities of hitting $A,B$ and $g_A,g_B$ for the respective increases in mean on a hit. Put $w=\sqrt{ts}$. By the addition bounds,
$$
 g_A+g_B-1\le r-cw .
$$

Suppose first that $C$ is nonempty. Given $I_i=0$ and both hits, either $C$ is hit or it is missed and both $A,B$ are hit. The first case has mean gain at most $r$ relative to the unconditioned other labels. In the second case this gain is at most $g_A+g_B$, and its conditional probability is at most $rw^2/(a+rw^2)$ since $C$ has hit probability at least $a$. Thus
$$
 0<z=-\Delta_i\le\frac{rw^2}{a+rw^2}(r-cw)\le\tfrac12.
$$
The last step follows by minimizing $a-r(2r-1)w^2+2rcw^3$ at $w=(2r-1)/(3c)$, using $a=.06783965549$ in the check. Both factors in the preceding upper bound on $z$ decrease with $a$ where positive. For $p=p_i$, let $x$ be the probability that both pools are hit given $I_i=0$. With $h=p+(1-p)x$ we have $h/\sqrt{x}\ge a/\sqrt{x}+r\sqrt{x}\ge2\sqrt{ar}>1/2$. So $q_i(1-q_i)z^2\le p(1-p)$ and (V) gives the result.

It remains that $C$ is empty. Now $x=ts$ and $z=g_A+g_B-1$. When $I_i=1$ the other labels are free. When $I_i=0$ the conditions on the two groups are independent. As in (V2), the required inequality is
$$
 D_A+D_B\ge \frac{a}{H}z^2-\frac{aH}{ts},\qquad H=a+rts ,
$$
where $D_A,D_B$ are the variance deficits for the single hits. To reduce from $p$ to $a$ use $(a+rw^2)^3\ge w^4(r-cw)^2$ when $r-cw>0$. The replay checks the polynomial at the lower endpoint $.06783965549$ by degree-six Bernstein coefficients on eight equal subintervals. Increasing $a$ increases the left side and decreases the positive upper bound on $z$.

For one group with hit probability $t$, let $\mu,V$ be its original mean and variance. Conditioning on a hit removes only the all-zero outcome. Hence its gain and deficit are
$$
 g=(1-t)\mu/t,\qquad D_{\rm group}=(1-t)(\mu^2-tV)/t^2 .
$$
Let $k$ be its size capped at three and parametrize $t=1-r^k(1-u)$ with $0\le u\le1$. Put $l=ka+ru$. We have $\mu\ge l$. Indeed split into $k$ nonempty parts. Their hit probabilities sum to at most $\mu$, and their miss probabilities have product $1-t$ and are at most $r$. Their sum is maximized with $k-1$ of them equal to $r$, by replacing $b,d\le r$ by $r,bd/r$. This proves the lower bound.

For $k=1,2$, the sum of squared priors is at least $\mu^2/k$. For $k=3$ use $V\le r\mu$. Since $l\ge t$, both lower estimates for $\mu^2-tV$ increase with $\mu$ in this range. Therefore
$$
 t^2D_{\rm group}\ge W=(1-t)l(l-t+tb),\qquad
 b=\begin{cases}l/k&k=1,2,\\a&k=3.\end{cases}
$$
The following bounds give $g\le F/(1+r)^2$ in the three cases,
$$
 F=\begin{cases}
 (1+r)^2(1-t)&k=1,\\
 r^2[2(1+r)-(2+r)u]&k=2,\\
 (1+r)^2 c(1-t/2-t^2/6)&k=3 .
 \end{cases}
$$
For two labels the arithmetic-geometric mean inequality on their miss probabilities gives $\mu\le 2-2\sqrt{1-t}$. Use the tangent of $2(1-t)/(1+\sqrt{1-t})$ at $1-r^2$. Its derivative $-(2+\sqrt{1-t})/(1+\sqrt{1-t})^2$ is decreasing. The last bound is the logarithmic series estimate above.

With $W_A,F_A$ and $W_B,F_B$ so defined, multiply the required comparison by $(1+r)^4 H t^2s^2$. Since $z>0$ it suffices to check
$$
 (1+r)^4\{H(s^2W_A+t^2W_B)+atsH^2\}
 -a(ts)^2[F_A+F_B-(1+r)^2]^2\ge0 .
$$
There are six unordered choices of the two capped sizes. The polynomial has degree at most 31 in $a$ and six in each of the two unit parameters. On the displayed bracket for $\beta$ and the two unit intervals, all tensor Bernstein coefficients have nonnegative sign with one exception described next. We use degrees $(31,6,6)$, elevated to $(31,8,8)$ for two singleton groups.

When both groups are pairs the coefficient at the origin in the two unit parameters, as a polynomial in $a$, equals
$$
 a^5r^2(1+r)^6(5a^6-40a^5+116a^4-144a^3+42a^2+42a-3).
$$
Its value at $a=\beta$ is exactly zero. The arithmetic below checks this identity and the signs of all remaining coefficients, completing the proof.

### A sharp deficit with at least three constraints

For the common probabilities $p=.193532,.1937,.1955$ there is a further uniform refinement when all pools are pairs or triples. Delete duplicates and pools containing a smaller pool. Put $v=p(1-p)$ and let $D_2$ be the deficit $3v-\operatorname{Var}_H Y$ on $\{1,2\},\{2,3\}$. With at least three surviving pools we have
$$
 \operatorname{Var}_H Y\le mv-2D_2.
$$
This is sharp by two disjoint copies of that example. At $p=.1937$ the subtracted amount is above $.30905$.

For one to four pools the variance replay enumerates their sorted sizes and the size of each pairwise intersection. There are no triple intersections by the degree condition. Each intersection must be smaller than its two pool sizes, and the intersection sizes in each pool sum to at most its size. Conversely those conditions construct the pools by using disjoint sets of labels for the intersections and filling the unused positions with private labels. Free labels make zero contribution to the deficit. The $2,7,48,452$ resulting arrays give deficit at least $D_2$ for one or two pools and at least $2D_2$ for three or four, with $0<D_2<v$.

Induct on the number of labels when there are at least five pools. On setting one label to one, at most two pools disappear. On setting it to zero, let $f$ be the number of incident pairs. These force $f$ distinct other marks and remove at most $2f$ pools in total. Each incident triple shrinks to a pair, making at most one other pool redundant because its two surviving labels each occur at most twice. No forced label lies in an incident triple by the deletion of supersets. Thus at least $5-2f-(2-f)=3-f$ pools remain after the forced marks are set aside. These marks contribute $fv$ to the deficit. In all cases the deficit among the other labels is at least $2D_2$ by induction and the small cases. If some shift is negative, the proof of (V) gives $v-q_i(1-q_i)\Delta_i^2\ge0$ for that label. Otherwise sum as before. This proves the stated bound.

For $k$ surviving constraints one also has $D\ge k/20$. Use the better of this and the preceding bound. For a pool of size $w=2$ or $3$, conditioning just on its hit raises the expected count there by $wp(1-p)^w/[1-(1-p)^w]$. Conditioning further on the other hits can only increase this count in expectation. Indeed, conditional on a fixed count in the pool the marked positions are uniform before those further conditions. A uniform permutation couples these sets by inclusion as the count increases, so the likelihood of the other hits is nondecreasing. Sum the gains over pools. Each nonnegative marginal increase is counted at most twice. Thus $.16R$ is at least $k$ times the minimum of $.08wp(1-p)^w/[1-(1-p)^w]$, which exceeds $.05$ for the three probabilities used here.

**Independent check on small families.** The next script checks the rational inequalities, the optimal coefficient, the two-pool threshold and the small-pool deficit calculations. It also evaluates the conditional moments directly for all 1,625 reduced pool families of degree at most two on five labels, including the empty family. Across 768 specified probability vectors, all 1,248,000 checks pass. We also test all 317 reduced families with at most two pools on these labels. The 324,608 checks using priors chosen independently from $.06783965550,.1,.5,1$ pass. Lower the common prior to $.06783965549$ and exactly 15 of the 317 families fail. These are precisely the relabelings of the two triples with one common label. The finite examples sample the probability range. The general results follow from the proof above. Run `python3 -I variance.py` with Python 3.10 or later.

<details>
<summary>Variance checks <code>variance.py</code></summary>

```python
"""Exact checks for the variance theorem and its refinements."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as F
from math import comb, isqrt

def variance_theorem():
    from itertools import combinations, product
    # Cubic certificate in the negative-shift case.
    a,L=F('.1935'),F('.16')
    r0,c=1-a,1-a/2
    assert a*(a-L)>F('.00648')
    assert 2*a*r0+(a-r0)*L-r0*r0>-F('.437')
    assert r0*(r0+L)-c*c<0
    assert 2*r0*c+r0*(r0+L)-c*c>F('1.42')
    z=2*F('.437')/(3*F('1.42'))
    assert F('.00648')-F('.437')*z*z+F('1.42')*z**3>0

    # Given clause widths and the sizes of the disjoint intersections,
    # count the words hitting every clause, by total number of marks.
    def poly(width,edge,over):
        n=sum(width)-sum(over)
        cnt=[0]*(n+1)
        for mask in range(1<<len(width)):
            u=sum(x for i,x in enumerate(width) if mask>>i&1)
            u-=sum(x for x,(i,j) in zip(over,edge) if mask>>i&1 and mask>>j&1)
            assert 0<=u<=n
            sign=(-1)**mask.bit_count()
            for j in range(n-u+1):
                cnt[j]+=sign*comb(n-u,j)
        assert min(cnt)>=0 and cnt[-1]==1
        return tuple(cnt)
    def var(cnt,t):
        a,b=t.numerator,t.denominator-t.numerator
        v=[x*a**i*b**(len(cnt)-1-i) for i,x in enumerate(cnt)]
        m0=sum(v)
        m1=sum(i*x for i,x in enumerate(v))
        m2=sum(i*i*x for i,x in enumerate(v))
        return F(m0*m2-m1*m1,m0*m0)
    # All three stages of the adaptive example, with exact masses.
    hit_var=[]
    for steps in range(3):
        cnt=[0]*4
        for w in product((0,1),repeat=3):
            if all(w[j] or w[j+1] for j in range(steps)):
                cnt[sum(w)]+=1
        hit_var.append(var(cnt,F(1,5)))
    assert hit_var==[F(12,25),F(524,2025),F(268,841)]
    assert hit_var[1]<hit_var[2]<hit_var[0]
    ex=poly((3,3),[(0,1)],[1])
    assert ex==(0,1,8,10,5,1)
    assert var(ex,F(1,20))==F(9366109356,35682832201)>F('.262')>5*F(19,400)
    def five(p):
        return 5*p**6-40*p**5+116*p**4-144*p**3+42*p*p+42*p-3
    assert five(F('.06783965549'))<0<five(F('.06783965550'))
    t=F('.07')
    assert 42-200*t**4-432*t*t>0
    assert var(ex,F(1,15))==F(1218821366,3893635201)>F(14,45)
    # After clearing denominators the two expressions are polynomials
    # of degree at most twelve. Test thirteen distinct rational values.
    for j in range(1,14):
        t=F(j,15)
        r=1-t
        assert (5*t*r-var(ex,t))*(1+t*r*(2-t)**2)**2==t*r**3*five(t)
    patterns=[]
    for k in range(1,5):
        edge=list(combinations(range(k),2))
        rows=[]
        for j in range(k+1):
            widths=(2,)*j+(3,)*(k-j)
            for over in product(*(range(min(widths[u],widths[v])) for u,v in edge)):
                if all(sum(z for z,uv in zip(over,edge) if i in uv)<=w
                       for i,w in enumerate(widths)):
                    rows.append(poly(widths,edge,over))
        patterns.append(rows)
    assert list(map(len,patterns))==[2,7,48,452]
    for t in map(F,('.193532','.1937','.1955')):
        v=t*(1-t)
        for w in [2,3]:
            assert F('.08')*w*t*(1-t)**w/(1-(1-t)**w)>F('.05')
        D2=3*v-var((0,1,3,1),t)
        assert 0<D2<v
        if t==F('.1937'):assert 2*D2>F('.30905')
        minima=[min((len(row)-1)*v-var(row,t) for row in rows) for rows in patterns]
        assert minima[0]>=D2==minima[1] and minima[2]>=2*D2==minima[3]
        print('Variance deficit',t,'sharp constant',2*D2)

def bernstein_values(y):
    # Interpolate at j/n in Newton form, then convert powers to Bernstein.
    n = len(y) - 1
    v = list(y)
    for k in range(1, n + 1):
        for j in range(n, k - 1, -1):
            v[j] = (v[j] - v[j-1]) * F(n, k)
    a = [v[n]]
    for j in range(n-1, -1, -1):
        a = [b - F(j, n)*c for b, c in zip([v[j]] + a, a + [0])]
    return [sum(a[k]*F(comb(i, k), comb(n, k)) for k in range(i+1))
            for i in range(n+1)]

def zero_cover(a=F(1,12)):
    r,c=1-a,1-a/2
    g=J=r*a
    t0=1-r*r
    lim=F('.8')
    eps=F('.05')
    qmax=F('.30')
    b=max(1-t0,c*(1-(t0+a)/2))
    assert r**3<lim<r and lim>1-3*a and t0<qmax<r
    assert b>=lim and max(r*(r-lim)**2/(1-qmax),
                          (qmax-a)/a*((b-lim)/(1-qmax))**2)<g-eps
    for j in range(4):
        w=[F(6*j+i,24) for i in range(7)]
        assert min(bernstein_values([(a+r*s*s)**3-s**4*(r-c*s)**2 for s in w]))>=0
        assert min(bernstein_values([(a+r*s*s)*(a+3*r*s*s)-s*s*(1-2*s)**2 for s in w]))>=0
    def cap(x):return c*(1-x/2-x*x/6)
    def covers(f,k,x,y,u,v,level=0):
        x=max(x,a if f else 1-r**k)
        u=max(u,1-r**k)
        if x>y or u>v:return 1
        C=g+f*J+a*a/(y*v)
        K=a/(a+r*x*u)
        z=x if f else 1-cap(x)
        d=cap(u) if k==3 else 1-3*u/4-u*u/8-3*u**3/64
        top=K*max(0,d-z)**2-C
        if top<=0:return 1
        left=z+F(isqrt(int(C/K*10**10)),10**5)
        if v<=r:
            t=1-(1/r**(k-1)-1)*(1-v)/v
            def loss(w):
                pp=r*max(0,r-w)**2/(1-v) if w>=1-3*a else 4*(1-w)**3*r/(27*a*(1-v))
                e=1-w/(1-u) if k==2 else (c*(1-(u+a)/2)-w)/(1-v)
                return max(pp,(v-a)/a*max(0,e)**2)
            B=g+(1-t)*J*(k==2)
            def easy(d0,d1,B):
                return max(K*max(0,s-z)**2-C+loss(s)for s in (d0,d1))<=B
            if easy(left,d,B):return 1
            if k==3 and d>lim and v<=qmax:
                if (left>=lim or easy(left,lim,B)) and easy(max(left,lim),d,B+(1-t)*eps):return 1
        assert level<44
        if y-x>v-u:
            m=(x+y)/2
            return covers(f,k,x,m,u,v,level+1)+covers(f,k,m,y,u,v,level+1)
        m=(u+v)/2
        return covers(f,k,x,y,u,m,level+1)+covers(f,k,x,y,m,v,level+1)
    for f in [0,1]:
        for k in [2,3]:
            n=covers(f,k,F(0),F(1),F(0),F(1))
            assert n==[[1159,132],[26,32]][f][k-2]
            print('Variance-only boxes',f,k,n)

def two_pools():
    lo,hi=F('.06783965549'),F('.06783965550')
    a=lo
    r=1-a
    c=1-a/2
    z=(2*r-1)/(3*c)
    assert 4*a*r>F(1,4)
    assert a>r*(2*r-1)*z*z-2*r*c*z**3
    for j in range(8):
        t=[F(6*j+i,48) for i in range(7)]
        assert min(bernstein_values([(a+r*s*s)**3-s**4*(r-c*s)**2 for s in t]))>=0
    def data(k,a,u):
        r=1-a
        t=1-r**k*(1-u)
        l=k*a+r*u
        w=(1-t)*l*(l-t+t*(l/k if k<=2 else a))
        if k==1:y=(1+r)**2*(1-t)
        if k==2:y=r*r*(2*(1+r)-(2+r)*u)
        if k==3:y=(1+r)**2*(1-a/2)*(1-t/2-t*t/6)
        return t,w,y
    def form(a,x,y):
        r=1-a
        t,h,f=x
        s,k,g=y
        X=t*s
        H=a+r*X
        return (1+r)**4*(H*(s*s*h+t*t*k)+a*X*H**2)-a*X**2*(f+g-(1+r)**2)**2
    def corner(a):
        r=1-a
        root=5*a**6-40*a**5+116*a**4-144*a**3+42*a*a+42*a-3
        return a**5*r*r*(1+r)**6*root
    D=31
    ps=[lo+(hi-lo)*F(j,D) for j in range(D+1)]
    for m in range(1,4):
        for n in range(m,4):
            U=8 if m==n==1 else 6
            grid=[]
            for a in ps:
                x=[data(m,a,F(j,U)) for j in range(U+1)]
                y=[data(n,a,F(j,U)) for j in range(U+1)]
                grid.append([[form(a,s,t) for t in y] for s in x])
            for _ in range(3):
                ni,nj,nk=len(grid),len(grid[0]),len(grid[0][0])
                grid=[[bernstein_values([grid[i][j][k] for i in range(ni)])
                       for k in range(nk)] for j in range(nj)]
            if m==n==2:
                assert [q[0][0] for q in grid]==bernstein_values([corner(a) for a in ps])
                for q in grid:q[0][0]=0
            assert all(t>=0 for q in grid for row in q for t in row)
            print('Two-pool comparison',m,n,(D,U,U))

def cutoff_poly(a):
    return 3*a**6-4*a**5-a**4-2*a**3+17*a*a+6*a-1

def f2cover():
    lo,hi=F('.12387'),F('.2361')
    assert cutoff_poly(F('.123877747028626'))<0<cutoff_poly(F('.123877747028628'))
    assert 6-20*hi**4-4*hi**3-6*hi**2>5
    assert (hi+2)**2>5 and 1-8*lo-3*lo**2<0
    assert F(27,4)*lo*(1-lo)**2>(1-2*lo)**2
    assert all(F('1.2')*a>(a+F('.25'))**2 for a in [lo,hi])
    p=F('.1935')
    assert p*p*(8+3*p*(1-p))>F('.1735')*(1+3*p)*(1+p*(1-p))

    # The cleared two-pair comparison. The derivative lines are
    # checked as polynomials, including their signs at the root.
    def coeff(d,e,g,fun):
        b = [[[fun(F(i,d),F(j,e),F(k,g)) for k in range(g+1)]
              for j in range(e+1)] for i in range(d+1)]
        for _ in range(3):
            ni, nj, nk = len(b), len(b[0]), len(b[0][0])
            b = [[bernstein_values([b[i][j][k] for i in range(ni)])
                  for k in range(nk)] for j in range(nj)]
        lines={-1:[],0:[(1,0),(0,1)],1:[(0,1)],2:[]}[l]
        def entry(p):
            return (F('.30')-p)*p**4*(1-p)*cutoff_poly(p)/6
        exact=bernstein_values([entry(lo+(hi-lo)*F(i,d)) for i in range(d+1)])
        for j in range(e+1):
            for k in range(g+1):
                row=[z[j][k] for z in b]
                if (j,k) in lines:
                    assert row==exact
                else:
                    assert min(row)>=0
        print('Two-pair comparison',l,(d,e,g),'derivative lines',lines)
    for l in (-1,0,1,2):
        def value(t,u,v):
            p=lo+(hi-lo)*t
            r=1-p
            G=(1+3*p)*(1+p*r)
            L=p*p*(8+3*p*r)
            if l<0:
                s=(p+F('.25'))*(1-u)/2+u/2
                z=1-2*s
                x=s*s
                h=p+r*x
                return p*(G*h*h-L*h*(1-x)-x*G*z*z)+x*h*2*r*(p*G-L)
            q=p+(F('.30')-p)*u
            w=p+(F('.30')-p)*v
            a=p if l>=1 else q
            b=p if l>=2 else w
            x=q*w
            h=p+r*x
            y=x*(1-q-w)-F('.70')*p*((q-a)*w+(w-b)*q)
            return p*(G*x*h*h-L*x*h*(1-x)-G*y*y)+x*x*h*((1-a)*(G*a-L)+(1-b)*(G*b-L))
        coeff(13,6,1 if l<0 else 6,value)

def sharp_cover():
    # Return g, J and a minus the optimal coefficient.
    def cash(a):
        r=1-a
        d=max(F(0),a*(1-4*a-a*a)/((1+3*a)*(1+a*r)))
        return a*(1-d),r*d,d
    def cap(a,t):return (1-a/2)*(1-t/2-t*t/6)
    # The box is [a,b] x [x,y] x [u,v] for the lower bound and two hits.
    def covers(f,k,a,b,x,y,u,v,level=0):
        r=1-a
        x=max(x,a if f else 1-r**k)
        u=max(u,1-r**k)
        if x>y or u>v:return 1
        g=cash(a)[0]
        _,J,c=cash(b)
        C=g+f*J+a*c/(y*v)
        K=b/(b+(1-b)*x*u)
        z=x if f else 1-cap(a,x)
        d=cap(a,u) if k==3 else 1-3*u/4-u*u/8-3*u**3/64
        top=K*max(0,d-z)**2-C
        if top<=0:return 1
        left=z+F(isqrt(int(C/K*10**10)),10**5)
        if v<1 and left>=1-3*a and v<=1-b:
            t=1-(1/r**(k-1)-1)*(1-v)/v
            base=(1-t)*g+J*(1 if k==2 else t)
            def loss(w):
                pp=r*max(0,r-w)**2/(1-v)
                e=1-w/(1-u) if k==2 else (r*r-w)/(1-v)
                return max(pp, (v-a)/a*max(0,e)**2)
            if max(loss(left),top+loss(d))<=base:return 1
        assert level<42,(a,b,x,y,u,v,top)
        widths=(3*(b-a),y-x,v-u)
        j=widths.index(max(widths))
        args=[a,b,x,y,u,v]
        L=args.copy();R=args.copy()
        L[2*j+1]=R[2*j]=(args[2*j]+args[2*j+1])/2
        return covers(f,k,*L,level+1)+covers(f,k,*R,level+1)
    for f in [0,1]:
        for k in [2,3]:
            ends=[F(0),F(1)]*2
            cells=covers(f,k,F('.12387'),F('.2361'),*ends)
            assert cells==[[172,9],[206,67]][f][k-2]
            print('Rational boxes',f,k,cells)

def pair_limits():
    # Direct check of failure of the two-pair coefficient at 12 percent.
    from itertools import product
    p=F('.12')
    L=p*p*(8+3*p*(1-p))/((1+3*p)*(1+p*(1-p)))
    for b in (p,F('.123')):
        s=m=v=F(0)
        for i,j,k in product((0,1),repeat=3):
            if (i or j) and (j or k):
                u=(b if i else 1-b)*(p if j else 1-p)*(b if k else 1-b)
                s+=u
                m+=u*(i+j+k)
                v+=u*(i+j+k)**2
        excess=m/s-p-2*b
        deficit=p*(1-p)+2*b*(1-b)-v/s+(m/s)**2
        assert excess>0
        if b==p:assert deficit==L*excess
        else:assert 0<deficit<L*excess
    print('Three-label endpoint counterexample passed')

def small_families():
    """Exhaust reduced pool systems on five labels. Sample the probabilities."""
    from itertools import product
    from math import prod
    n, base = 5, 6000
    words = range(1 << n)
    rows, pairs = [], []
    def visit(start, seen, twice, pools):
        rows.append([x for x in words if all(x & y for y in pools)])
        if len(pools)<=2:
            pairs.append((pools,rows[-1]))
        for mask in range(start, 1 << n):
            # Numeric order puts a strict subset before its supersets.
            if mask & twice or any((y & mask) == y for y in pools):
                continue
            visit(mask + 1, seen | mask, twice | (seen & mask), pools + [mask])
    visit(1, 0, 0, [])
    assert len(rows) == 1625
    vectors = set()
    for pair in [(600,1200), (600,5100), (1000,5300), (1140,5800),
                 (1161,2450), (1200,2100), (1800,4500), (3000,5900),
                 (744,745), (746,1197), (750,5801), (777,1721),
                 (800,888), (810,5990), (880,1300), (900,2101),
                 (500,501), (502,599), (510,1258), (520,5111),
                 (530,601), (540,5120), (560,1348), (580,5961)]:
        vectors.update(product(pair, repeat=n))
    vectors.update([(600,1900,2800,5700,6000), (1000,1900,2800,5700,6000)])
    assert len(vectors) == 768
    tight = 0
    for u in sorted(vectors):
        p = F(min(u), base)
        r = 1-p
        assert p >= F(1,12)
        L = min(p, p**2*(8+3*p*r)/((1+3*p)*(1+p*r))) if p>=F('.12388') else F(0)
        if p>=F('.1935'):
            assert L > F('.1735')
        wt = [prod(v if (x>>i)&1 else base-v for i,v in enumerate(u)) for x in words]
        prior = sum(v*(base-v) for v in u)
        for row in rows:
            z = sum(wt[x] for x in row)
            y = sum(x.bit_count()*wt[x] for x in row)
            y2 = sum(x.bit_count()**2*wt[x] for x in row)
            # Common denominator base^2 z^2 for the two differences.
            increase = (base*y - z*sum(u))*base*z
            deficit = prior*z*z - (z*y2 - y*y)*base**2
            assert z > 0 and increase >= 0
            assert deficit*L.denominator >= L.numerator*increase
            if increase and deficit*L.denominator == L.numerator*increase:
                tight += 1
    assert tight == 2476
    print('Variance checks', len(rows)*len(vectors), 'nontrivial equalities', tight)
    # Test both sides of the smallest possible floor for at most two pools.
    # Direct independent integer masses, no use of the polynomial bounds.
    base=10**11
    low=6783965549
    high=low+1
    def failures(u):
        wt=[prod(v if x>>i&1 else base-v for i,v in enumerate(u)) for x in words]
        prior=sum(v*(base-v) for v in u)
        bad=[]
        for pools,row in pairs:
            z=sum(wt[x] for x in row)
            y=sum(x.bit_count()*wt[x] for x in row)
            y2=sum(x.bit_count()**2*wt[x] for x in row)
            if prior*z*z<(z*y2-y*y)*base**2:
                bad.append(pools)
        return bad
    bad=failures([low]*5)
    critical=[p for p,row in pairs if len(p)==2 and
              p[0].bit_count()==p[1].bit_count()==3 and (p[0]&p[1]).bit_count()==1]
    assert len(bad)==15 and bad==critical
    for u in product([high,base//10,base//2,base],repeat=5):
        assert not failures(u)
    print('Two-pool families',len(pairs),'checks',4**5*len(pairs),'failures just below',len(bad))

if __name__ == '__main__':
    variance_theorem()
    zero_cover()
    two_pools()
    f2cover()
    sharp_cover()
    pair_limits()
    small_families()
```

</details>

For the mode estimates below it suffices to use the first theorem with $\lambda=0$ on the exterior, taking the exact variances of the isolated components separately. Return to the common probability $p=391/2000$, with $r=1-p$ and $v=pr$.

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
The first three are known or follow from the finite replay. In particular $M(8,27)\ge24$ and $M(9,30)\ge27$ imply the assertions for $D=9,10$ by the second and then first transfers. For $15\le D\le20$ use the first transfer from $M(D-1,3D-3)\ge3D-5$. The next section supplies the four cases $27\le D\le30$.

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

The variance theorem of Section 5 applies also at $p=.1937$, yielding the bound $pr$ per exterior label. The isolated triple and pair variance bounds at this price are $.203$ and $.096$, respectively.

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

### Extending 2.91 down to 23 marks

Under the same hypotheses,
$$
 D\ge23,\quad D<N,\quad 100N\le291D\quad\Longrightarrow\quad M(D,N)=N-1.
$$
For $23\le D<34$ the only additional pairs beyond $29/10$ are $(31,90),(32,93),(33,96)$. Thus the new cases give $M=89,92,95$, respectively. The result from 34 marks appeared in [desk #20999](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/4a29712620500aa44a1ef59b3196d68c2f1ff91d/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md). For larger counts see also [n8butcher-debug, PR #1327](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1327), which builds on that version and gives $2.92$ from 51 marks under its assumptions.

Apply the same induction for $D\le33$, $N\le96$, $N\le3D-3$, using $p=.1937$ and constant $q=.09822$. The three starting values of $T$ are below $.096777,.097496,.098220$ in order. It suffices to prove the mode estimate with $m=95$ and at most 32 marks after the first contraction. All refinements below apply only to this extension.

#### Rank weights

In the single-position test on one designated triple, a feasible miss puts one or two marks on that triple. Permuting them gives at least three inputs before the test, hence $h\ge2$. Even if the miss leaves no active zero, its single input can be counted twice within $2^{h-1}$. Otherwise contract as before. Thus the subtraction at degree $2t-1$ is unnecessary.

Take nonnegative combinations $H,M$ of proved rows at $t-1$ with coefficient sums $L,2-L$ respectively, $1\le L\le4/3$. At $t\ge2$ also take a convex combination $K$ of rows at $t-2$. By linearity and the same child budgets take the coefficientwise minimum
$$
 \min\{GH,\ (G-R)H+2(1+X)M,\ 2(G^2-R^2)K\}
$$
with top coefficient reset to one. Here $R=2+X$ locally. Omit the last term at $t=1$ and start with $A_0=1$.

In the Section 7 replay, each entry of a recipe through $t=27$ encodes $32w+j$ with $0\le j<32$ and weight $w/2048$. Until total weight two, index the previous list twice in succession from zero, for $H$ then $M$. Remaining entries at $t\ge2$ have total weight one and index the list two stages back for $K$. The code checks the weights. Retain the first maximizer of $q'-aU$ for each $a=0,.10,.14,.20,.27,.50$ in order, omitting duplicates. Here $q',U$ are the mass and residual norm in Section 5. Try up to the first four retained choices for the slope and all for the residual and direct checks. Above $t=27$ use the earlier fixed $L=1.05$ recurrence. No optimality assertion is needed.

#### Fourier refinements

In both upper modulus estimates take
$$
 K_*(y)=2s(1-s/10-3s^2/10),\qquad s=\min(y,4/5).
$$
The uncapped expression increases up to $4/5$ and is concave thereafter, with value at one larger than at $4/5$. For that expression replace $2/5$ in the Section 5 proof by $\epsilon=1/10+3y/10$. The sufficient inequality becomes
$$
 8a(1-ay)(1-\epsilon y)-(a-\epsilon)(4-3a)^2\ge0 .
$$
On $0\le a\le2/3$, $0\le y\le1$ check ten times this polynomial in Bernstein form, first in $y$ and then in $3a/2$ with subdivision.

In the notation of Section 5 the isolated triple and pair laws satisfy, for $0\le y\le.42$,
$$
 0\le |d|(2v-\beta-8cy)\le .85v(1+y/3)M,\qquad M\ge(1-2y/5)^{10v}.
$$
For the first use Bernstein coefficients. For the second the derivative of the log ratio has the sign of
$y[32c+1.6v-16v^2+(64vc-12.8c)y]\ge0$.
Their variances lie in $(.202868,.202869)$ and $(.095736,.095737)$, respectively. For augmented variance $V\le W=B/32$ take
$$
 w=\min(7,\lfloor 8(.202868t+.095736b)/W\rfloor),\qquad f=w/8 .
$$
The isolated factors supply at least fraction $f$ of the variance. Thus use central phase bound $(1.1-.25f)Wx^3/6$ and lower modulus
$$
 (1-4y/3)^{3(1-f)W/2}(1-2y/5)^{5fW}.
$$
Indeed $(1-4y/3)^{3/10}\le1-2y/5$ by concavity. Take nine downward square roots of each base and powers $24-3w,10w$ for the step $1/32$. Take the running minimum separately at each $w$. Use $.199<1/\sqrt{25}$ at variance at most two and $333/106<\pi<355/113$ for the prefactors, checked by alternating sums in Machin's identity.

For the residual polynomial write $k=4l+j$, $0\le j<4$. Certify by the same squared Chebyshev comparison
$$
 |D(e^{ix})|\le U R_{1/2}(y)^l R_{j/8}(y),\qquad R_a(y)=1-ay+(a/10+a^2/2)y^2 .
$$
For $0\le a\le1/2$ put $z=1-R_a(y)$. Then $0\le z<1$ and
$$
 -\ln R_a\ge z+z^2/2\ge ay(1-y/10-3y^2/10)\ge a K_*(y)/2 .
$$
The middle difference is at least $ay^3[.3-a(.1+a/2)]$. Use $I(V_E+k/16)$ with the new kernel. The initial integer $k$ is only a guess, decreased until the polynomial check passes or $k=0$.

#### Savings needed

Decrease $\sigma$ to $.259$, using $1.06831$ for its allocation factor and $.9779^c$ for the star allowance. The replay checks the new products and inequalities. Retain the meaning of $(s,x,f)$ from above, before the star allowance. Apart from the direct count, we prove one applicable row for each history.

| $b$ | $(s,x,f)$ |
|---|---|
| 0 | $(0,0,1.068),(2,0,1.0567),(3,1,1.049),(6,2,1.041),(7,3,1.022),(9,3,1.012),(10,4,1.0039)$ |
| 1 | $(0,0,1.11),(1,1,1.068),(3,1,1.0567),(8,4,1.031),(14,6,1.0078)$ |
| 2 | $(0,0,1.11),(1,1,1.099),(2,2,1.085),(3,1,1.07),(4,2,1.06),(5,1,1.063),(8,4,1.031),(14,6,1.0078)$ |
| 3 | $(0,0,1.11),(1,1,1.099),(2,2,1.085),(5,1,1.085),(6,2,1.06)$ |
| 4 | $(0,0,1.11),(1,1,1.099),(3,3,1.085),(4,2,1.085),(9,1,1.146),(7,3,1.064)$ |

A replacement or single negative earns at least $1.11$. A pair endpoint negative with forced mate earns $1.099$ with two labels and one mark removed. Exclude these special actions henceforth. With $u$ cuts, $v$ two-negative responses and $k$ further pair contractions, exactly $u+2v+k$ labels and $u+k$ marks have been removed. A surviving neighboring charge gives over $1.10$, enough also for $b>0$ using $u\ge1$ and the row with $s=x=1$.

Every cut earns at least $2(4p)^{5/2+\sigma-2\ell}>1.0039$, as $\Delta R\le1.70132$. Distinguish three cases by the preceding path analysis.

* At $\Delta R\le1.5$ the gain is at least $1.0568$.
* At $\Delta R>1.5$ in two triples it deletes neighbors and earns at least $1.0273$.
* Every other cut shortens a two-edge path between distinct three-arm triples to a pendant edge, turning the far charge into $\sigma$. Both paid $\ell$ since both had a long arm. Call only these cuts mixed in what follows. No such cut destroys neighbors.

A two-negative response increasing $F$ or creating neighbors earns at least $1.0287$. For an increase without creating neighbors the second shrink costs at most $.5+\sigma=.759$, so the gain is at least $1.063$. A cut destroying neighbors earns at least $1.0273$, and $1.0287\cdot1.0273>1.0567$.

#### Main-triple products

Without early triples we may choose any first main triple. In particular there are no early triples with at most one free end or if every triple has at most two arms. Call a main triple partial if it has at most two arms and no return. Such a first main has a slot $0$ or $N$ and slots among $0,N,P,B,2,3,5$. The same product table gives the following bounds.

* A partial first main gives over $1.0339$, and over $1.049$ except for $002$. Without $P$ it gives over $1.068$ except for $002,005$. A partial main without pendants on the other end of a bridge of code $2$ or $5$ gives over $1.0339$ or $1.021$, respectively. Any second main with slot $2$ and no pendants gives over $1.021$.
* With at most one free end and no two-arm return of length two, a first main gives over $1.018$, including returns. A first main $PBB$ gives over $1.0227$.
* A return of length at least three with third slot $0$ or $N$ gives over $1.049$. For $i\ge4$ check $2(1.00736)f_N[V_i-16q'_0r^2p^2V_{i-4}]>1.049$ at four and five, then use the positive recurrence. Every cycle except a triangle exceeds $1.068$. Six triangle factors suffice too.
* The previous no-cut factor $1.04$ outside the direct case increases to $1.041$. The two old exceptions with slot $2$ still use the second factor above $1.021$. A length-two return with slot $5$ gives over $1.04$, and the other end with slot $5$ gives over $1.005$ including returns. Also $1.012^4>1.041$.

#### Two facts about mixed cuts

Call the part before the first cut regular if no two-negative response there earns $1.0568$, raises $F$, or creates neighbors. Use the whole history if there is no cut. An irregular part implies $v\ge1$ and a combined gain for the history of at least $1.0567$ from the step itself or from creating and eventually losing a neighboring pair. Each mixed cut contributes separately.

In a regular part the earlier induction before the first cut gives $F=0$, no neighbors, and only $\ell$ as a positive individual charge. Just before each query or mode stop the number of these charges is at most the number of contractions. There are no one-edge returns, even on three-arm triples. A positive addition making such a return would require a replacement or an uncontracted isolated pair. An ordinary first shrink joins paths or extends an arm. The second must close a cycle or create an isolated pair by the $.778$ bound. The mutual-neighbor case must close a cycle. None creates a one-edge return.

1. **A first mixed cut requires $v\ge2$ unless the prior gain already reaches $1.085$.** With $v=0$ no individual charge can arise. Suppose there was exactly one two-negative response. Before it, all charges and free ends were zero. For gain below $1.085$ the ordinary second shrink must add more than $.67$ since $2r^2(4p)^{\ell+.67}>1.085$. It cannot create an individual $\ell$ or $\chi$. Joining arms gains at most $\ell$ except for a cycle. An extension or return with a neighboring gain adds at most $\chi+\gamma$. A bridge between distinct triples giving a new long third arm gains only $\ell$ there and at most $\gamma$ at the other end. A new free end with a long third arm gains only $.5+\ell$, and a return cannot also give a free end. The first shrink adds at most one $\ell$, while the mutual-neighbor case adds none when closing a cycle.

   Positive additions cannot supply the missing long three-arm triple cheaply. Without spending a free end the only possible offset in adding a pair to two triples is changing a two-arm $\chi$ return to three arms. No such available return exists. Making $\chi$ by spending one free end releases at least $.5-\chi$ unless $\gamma$ also arises. In that exception the two triples are saturated at every position and unavailable until a cut. Giving a triple a long third arm using a free end releases at least $.5-\ell$, and a new three-arm triple spends three free ends. Extending a $\sigma$ arm releases $\sigma-\ell>.23$ for gain over $1.0568$. A new $\sigma$ in the two-negative response required a free end since $\sigma+\gamma<.67$. That creation already earned at least $1.063$, so the product exceeds $1.085$.

2. **After a first mixed cut preceded by a regular part**, suppose all cuts are mixed and no subsequent non-cut step earns $1.0273$. No neighbors can arise since they would persist. Two negatives cannot increase $F$. The ordinary first shrink can add at most one $\ell$, with the same restrictions on second shrinks and the mutual-neighbor case as above. Positive additions can extend a free end or close a cycle. Spending any free end, including one exposed by a mixed cut, to make an individual charge without neighbors releases at least $.5-\sigma>.23$. There is no existing $\chi$ to finance a new charge. Thus a cheap positive join cannot create $\chi$ or $\ell$. Each cheap ordinary second shrink closes a return cycle, consuming $\ell$, or makes an isolated pair that must be contracted before another cut. The far $\sigma$ created in a mixed cut persists. Lengthening its arms loses $\sigma-\ell>.23$ even if the rest of the response uses its full allowance. Another mixed cut needs two $\ell$ triples. Hence the number of $\ell$ charges left plus twice the number of mixed cuts is bounded by the number of contractions. An ordinary cycle consumed a return charged $\ell$, since a $\sigma$ triple has no return.

   We also use the positive-addition argument with $v=0$. Before the first cut all pair paths are one-edge bridges and every triple has at most two arms. That cut can create free ends but no new individual charge. The next cut cannot be mixed without an intervening gain of $1.0568$. Indeed creating the needed charges without existing $\chi$ requires spending free ends as above, and a $\chi$ created together with neighbors is unavailable until a cut.

#### Regular history up to a first mixed cut

For now take $b\le2$. Two prior pair contractions and two two-negative responses are necessary. Thus $s\ge7,x\ge3$. With a second cut $s\ge8,x\ge4$. A second cut of another type or a later step earning $1.0273$ gives $1.0039\cdot1.0273>1.031$. Otherwise fact 2 gives at least four contractions and four two-negative responses. Thus $s\ge14,x\ge6$, and the two mixed cuts give $1.0078$.

With only this one cut, $b=0$. Its shortened arm still meets a triple, and exposing a pending pair on the two other positions would require a one-edge return, as $F=0$ before the cut. A later gain of $1.0273$ suffices, so take the conditions of fact 2. Since $k\ge2$ and $v\ge k$, either $s\ge10,x\ge4$ or $(v,k)=(2,2),(3,2)$. In the latter case at least one two-negative action made a cycle, as each isolated pair made this way was contracted. A cycle persists through mixed cuts and gives at least $1.012$ with $s=9,x=3$.

At $(v,k)=(2,2)$ the far triple has three short arms on distinct paths. The deleted triple must have had another long arm besides the two-edge bridge. Suppose both triples had two other short arms. With no one-edge return these are distinct at each end. The bridge could have been formed only by a first shrink extending an old one-edge arm to a shared label on another triple. Positive joins could not do this with $F=0$, joining arms gives length at least three, and both second shrinks made isolated pairs. At the old endpoint the two other short arms could not both have been present then, as this would give $\sigma$. But the last short arm could not arrive later either. Only a positive addition could supply that short third arm, which would increase the payment from zero to $\ell$. Its first two arms were not a return since the bridge went to a distinct triple. This proves the assertion.

Only the two triples used by the cut carried a charge. If another arm of the deleted triple went directly to the far triple, the remaining long arm now has a free end and its other end on a partial main. Take this partial main first for over $1.0339$. Otherwise the far triple can be taken first with $PBB$, giving over $1.0227$. No early triple occurs since the only three-arm triple has short arms. Subsequent cheap positive additions preserve these short arms and cannot consume a free end attached to a partial triple without paying its half unit, except in an already excluded neighboring creation. This gives $(7,3,1.022)$.

#### No cuts or a single cut without two negatives

When $u=0$ we have $b=0$. An irregular part gives $(2,0,1.0567)$. In a regular part with $k\ge2$ the no-cut estimate gives $(6,2,1.041)$ outside the direct case. If $k=0$ every main is partial without pendants. The first gives over $1.068$ except for $002,005$. Multiply in these cases by the factor at the other end, using $1.0339^2,1.049\cdot1.021>1.068$. For $k=1$ take a partial main first if possible. It gives over $1.049$ except in $002$, when $1.0339\cdot1.021>1.049$. If a main exists but none is partial, there is just one, as every nonpartial main is charged. With no bridges or pendants it has a return of length at least three and third slot $0$ or $N$, sufficient for $(3,1,1.049)$.

With no main use the cycle gains or directly count $t$ isolated triples, $z\le5$ triangles and $a$ free labels. For this direct check take $n=3t+3z+a\le95$ and least mode $d=t+2z+j\le32$ as before. Keep only $3d>n$ since
$$
 3d-n=3D-N-2+2(v-k)\ge1
$$
by $N\le3D-3$ and $k\le v$ in the absence of cuts.

For $u=1,v=0$ there were no free ends or charges before the cut. It can expose at most three ends and hence at most one pending pair. At $\Delta R\le1$ its gain alone suffices. Otherwise three ends were exposed and the cut earns $1.0568$. If a pending pair was contracted use $(2,0,1.0567)$ at $b=0$. Else $b\le1$ and at least one of the three ends remains attached to a triple by a path. With only positive additions and no surviving neighbors, individual charges remain zero unless a further gain of $1.0568$ occurs, by fact 2. Thus the attached end gives a partial main and the combined gain exceeds $1.068$.

#### Other cuts with at most two pending pairs

The first cut either follows an irregular part giving at least $1.0567$ in total, or itself earns $1.0568$, as a regular part has no neighbors. For $b=0$ at least two labels have been removed and this suffices.

Let $b=1,2$ and $u\ge2$. Two nonmixed cuts give over $1.085$ if one earns $1.0568$. If both delete neighbors at the smaller gain $1.0273$, an additional $1.0287$ was earned before the first cut. Indeed a neighboring relation there requires two-negative creation or a prior rise of $F$, and an earlier mixed cut would follow an irregular part. Thus $1.0287\cdot1.0273^2>1.085$ suffices.

With at least one mixed cut and at most one other cut the factor $1.0567$ is separate from the mixed cut gain. Also $v\ge1$ unless the total exceeds $1.085$. Otherwise the first cut earned $1.0568$ and fact 2 prevents the next being mixed at such small additional cost. Hence $s\ge4,x\ge2$ with factor over $1.06$.

Let $u=1$, so $v\ge1$ by the cases already treated. For $b=1$ use $(3,1,1.0567)$. For $b=2$ distinguish the cut types.

* For a mixed cut fact 1 leaves $v\ge2$. No neighbors could have arisen since they would persist. A rise in $F$ was needed as zero prior free ends would allow at most one pending pair on the other two positions. This gives $(5,1,1.063)$.
* For $\Delta R\le1.5$ a regular preceding part is impossible. With neither free ends nor neighbors a two-triple deletion releases at most three ends, a two-pair cut exposes at most one pending pair even when breaking a cycle, and a triple and pair deletion frees at most three ends. A preceding gain of $1.0287$ therefore gives $(3,1,1.07)$.
* The remaining cut deletes neighbors and earns $1.0273$. A prior gain of $1.0568$ or two prior gains of $1.0287$ suffice. Otherwise exactly one rise in $F$ made the neighbors. Indeed a rise without creating neighbors earns $1.063$. Two-negative creation with no rise earns $1.0568$ by the $.778$ bound. Positive creation needs a prior free end. Any further relation would survive.

  This sole free end was on a pendant arm of the neighboring pair. It stays on that path until deletion, possibly moving by extension. A positive addition using it on another triple earns over $1.0568$ unless it creates another neighboring pair. All positions of the original neighbors have degree two. No two-negative action can remove the free end while preserving the pair. The four released arms and the prior end give five ends, of which the two pending pairs account for four. The remaining path meets a main triple, since a path free at both ends would need two ends. No other triple has a two-arm return of length two. A regular shrink creates only a return of length at least three or a long third arm, the unique rise made a pendant, and positive creation of such a return needs the larger gain or another neighboring pair. There is no early triple. Thus a first main factor above $1.018$ gives $1.0287\cdot1.0273\cdot1.018>1.07$.

#### Three or four pending pairs

For $u=1$ retain the preceding estimates ($v\ge2$ for $b=3$), counting four earlier free ends at $b=4$ to get $v\ge4$ and $1.0287^4\cdot1.0273>1.146$. For $b=4,u=2$ the earlier estimate gives $1.085$ with $s\ge4,x\ge2$.

Take $u\ge2$ for $b=3$ or $u\ge3$ for $b=4$. The final cut before any last contractions earns $1.0273$ or more and cannot be mixed as at least three pending pairs were exposed. By the earlier argument it earns $1.0567$ together with a possible neighbor creation or return-breaking step. None of these steps is mixed.

If the first cut earns $1.0568$ its product with the final cut exceeds $1.085$. If the first deletes neighbors at the smaller gain use the additional pre-cut $1.0287$ as above. If the first is mixed, fact 1 leaves $v\ge2$. If a cut between the first and the final is nonmixed, $1.0568$ there suffices, or two neighbor deletions use the extra $1.0287$ for the final one as above. The extra factor for the final neighbor deletion comes from a non-cut creation. If it instead requires a cut breaking a two-pair return, that cut already earns $1.0568$. Otherwise all earlier cuts are mixed. At $b=3$ this gives $s\ge6,x\ge2$ and $1.0567\cdot1.0039>1.06$. At $b=4$ it gives $s\ge7,x\ge3$ and $1.0567\cdot1.0039^2>1.064$.

#### Replay

Use $3t+2b+6c+a\le95-s$, surviving mark bound $32-x$, and $B=i+\lceil32(.202869t+.095737b+.25)\rceil$ in exterior variance cell $i$. The 750 general profiles use ordinary, slope and residual checks in counts $0,77,673$, with minimum above $.09825375472$ at $(t,b,s)=(18,4,0)$. The 3,449 direct cases have minimum above $.09992428442$ at $(t,z,a,j)=(23,0,24,9)$. Both exceed $.09822$, proving the three endpoints.

### The ratio 2.92 from 38 marks

The same proof gives
$$
 38\le D\le50,\quad D<N,\quad 100N\le292D
 \quad\Longrightarrow\quad M(D,N)=N-1.
$$
For $38\le D\le50$ the only cases beyond the $2.91$ result are $(D,3D-4)$ for $45\le D\le50$. Repeat the preceding induction at $p=.1937$ on $D\le50$, $N\le146$, $N\le3D-3$ with $q=.069071$. Use the same charges, products, savings and variance calculations, with $m=145$ and at most $49-x$ surviving marks. In the direct comparison use $n=3t+3z+a\le145$ and $d=t+2z+j\le49$, retaining $3d>n$ as before.

For this calculation only, repeat the stage-27 recipe list at each subsequent stage through 49, using the new lists of the preceding two stages each time. Each stage still satisfies the same exact rank-weight checks. The 1,183 general profiles have method counts $0,156,1027$ and minimum product above $.06911318846$ at $(t,b,s)=(34,0,6)$. The 7,661 direct cases give a minimum above $.07297101480$ at $(t,z,a,j)=(34,0,43,15)$. Both exceed $.069071$, while the largest required $T(D,3D-4)$ is $T(50,146)<.06907011$.

Consequently, combining this finite extension with the $D\ge51$ result of [n8butcher-debug, PR #1327](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1327), under its stated assumptions, gives the $2.92$ bound for every $D\ge38$.

That dependency uses their separate results for $D\ge63$ and [their corollary at $51\le D\le62$](https://github.com/n8butcher-debug/left-to-solve-biology/blob/9060a447dd65f3d389c10765e97ba641361b0e61/notes/group-testing-hu-hwang-wang-cutoff/n8butcher-debug-1.md#L241-L266). For the latter we replayed their arithmetic with the Section 7 code from desk 20999. The 674 general profiles and 19,829 direct cases reproduced the minima above $.04683080665$ and $.05228828266$. The corollary depends on that older version, so the extension here does not create a circular dependency.

### A separate endpoint with 34 marks

The following extra step gives $M(34,99)=98$ under the same hypotheses. The product required at this endpoint is just above the earlier guarantee $.09822$. Two changes suffice. We keep track of the variance lost to the exterior constraints, and we shift the Fourier estimate away from the mean to account for asymmetry in the count distribution.

Apply the upper responses at $p=.1937$ directly to this starting pair. A first singleton miss gives $(34,98)$, covered by $2.90$. At a stop with $S=2$, the rank argument needs $M(w,w+g)=w+g-1$ with $1\le w\le33$ and $w+g\le 3w-3$. The preceding results cover that range. The small-$g$ argument is unchanged. We therefore need the mode bound only for histories starting from $(d,n)=(33,98)$ after the first contraction. Take $q=.098949>T(34,99)$ and the same savings table as for $D=33$. Above stage 27 continue the stage-27 recipes as for $D=50$.

**The exceptional direct count.** In the no-cut direct case with $t$ isolated triples, $z\le5$ triangles and free labels, one has
$$
 k=33-d,\qquad 98-n=2v+k,\qquad 0\le k\le v
$$
with $v$ two-negative responses and $k$ pair contractions. Thus retain only $0\le 3k\le98-n$ and $98-n-k$ even. Also discard $(t,z,n)=(23,0,98)$. Indeed with no removals, no replacement or other special action, only positive additions could have occurred. The construction retains even redundant clauses with multiplicity. To finish with just these disjoint triples the penultimate family would be 22 of them and 32 free labels. Its least mode is already 33 by exact convolution, forcing a stop. The remaining direct calculation is as before, with factor $1.012^z$.

**Two cases for the exterior.** Set aside the $t$ isolated triples, $b$ pending pairs and $c$ isolated stars. In the remaining exterior on $a$ labels, delete duplicate clauses and supersets for the distribution calculation only. Keep the original savings accounting. Let $D_E$ be the variance deficit there relative to $apr$, excluding the stars.

The sharp three-constraint estimate in Section 5 extends to $D_E\ge3D_2$ for at least five surviving clauses at this $p$. Here $D_2$ is again the deficit for two pairs meeting at one label. Check five and six clauses by the same intersection enumeration, now with 5,544 and 87,092 arrays. For at least seven clauses the one branch leaves at least five. As in Section 5, the zero branch with $f$ singleton forces leaves at least $5-f$ clauses and gains $fpr$ from those forces. For $f=1,2$ the three-constraint estimate and $pr>D_2$ suffice. For $f=0$ use induction. If a shift is negative, the variance remainder in (V) at $\lambda=0$ is nonnegative for that label by the $.1935$ calculation. Otherwise sum (V) with the additional child deficit as in Section 5. Disjoint copies of the two-pair example again give sharpness.

* For $D_E<3D_2$, enumerate all possible count polynomials on the nonfree labels in this exterior. This gives 43 distinct polynomials, including the constant one. For each, weight degree $i$ of a polynomial on $h$ labels by $p^i r^{h-i}$ and normalize. Convolve with the stars and free labels to obtain $F$. Try all $n\le98$ and $0\le b\le4$, compute the actual least mode $d$ using $P*F$ and retain $d\le33$, $n-d\le65$. Take the smallest savings factor among rows whose $s,x$ fit $98-n,33-d$, respectively. At excess $j=d-t-b$, use the largest $\sum B_i F_{j-i}$ over the retained recipes, multiplying by that factor and $.9779^c$.
* For $D_E\ge3D_2>.4635$, the variance of the full exterior including stars is at most $apr-.4635+.3042c$. For each savings row impose $3t+2b+6c+a\le98-s$. Since there is at least one surviving clause, keep **one** such pair or triple when computing the least-mode restriction. For each width leave all other positions in these $a$ labels free. If neither width permits a least mode at most $33-x$ the size is impossible. Take the largest permitted $a$ for each $c$. For the residual calculation return to the original distribution and use the preceding variance ceiling. The bound $apr-.4635$ must be nonnegative even before adding the star allowance to the variance. Only the mode mass estimate changes, as follows.

**Shifting to cancel part of the phase.** Write $V$ for the actual count variance before adding any rounding bit. Use the notation of Section 5 for a single independent factor and set $u=d(2v-\beta)/v$, taking $u=0$ at zero variance. Here $d$ in this formula denotes $a_2-a_0$. For $0\le x\le7/5$ we have
$$
 |u|\le1.1,\qquad
 |(\arg\psi)'-uvx^2/2|\le Cvx^4/2,\qquad C=.30 .
$$
For the isolated triples and pairs, $|u|\le.85$ and $C=.05$ suffice. The bounds on $u$ follow by putting $y=0$ in the earlier phase estimates. To check the remainder let $x^2/4=y(1+\rho y)$. Then $1/3\le\rho\le1/2$ for $x>0$. The first inequality follows from the arcsine bound. For the second put $a=x^2/4\le.49$ and use $y\ge a-a^2/3$ to obtain $y+y^2/2\ge a$. By the derivative formula it suffices to check
$$
 |d|\left|(2v-\beta)(4v-16cy-\rho M)-8c\right|
 \le 4Cv M(1+y/3)^2 .
$$
Check the endpoints in $\rho$ and square. The two unit cubes of Section 5, with the same cancellations, give polynomials of degrees $(8,5,8)$. The two isolated laws need only univariate checks.

Let $u_*$ be the variance-weighted mean of these $u$ values, set to zero when $V=0$. With $\mu$ the count mean, add an independent Bernoulli bit of mean $\lceil\mu+u_*/2\rceil-(\mu+u_*/2)$. Thus the new mean plus $u_*/2$ is an integer. For this bit alone of variance $w$ the absolute centered phase derivative is
$$
 \frac{2yw\sqrt{1-4w}}{1-4wy}\le .14x^2/2
$$
by $y\le.42$, $4y\le x^2$ and a cubic check. Its modulus is at least $\sqrt{1-y}$. Adding the bit cannot increase the maximum atom. Evaluate the probability of the indicated integer. If the original isolated factors supply at least fraction $f$ of $V$, integration and subtraction of the shift give a phase bounded in absolute value by
$$
 (1.1-.25f)|Vx^3/6-x/2|+(.30-.25f)Vx^5/10+.14x^3/6 .
$$
Use the preceding lower modulus with $W$ bounding $V$, multiplying by $\sqrt{1-y}$. For negative contributions use the original upper modulus with the rounding bit bounded by one.

Use cells $B=\lceil32V\rceil$ and the previous mesh. For $V\le2$ the density bound gives $1/\sqrt{12V+1}\ge.2$ and we use $.19$. To bound the absolute value in the last display on $[x_0,x]$ take the larger of $Bx^3/192-x_0/2$ and $x/2-(B-1)x_0^3/192$. All other terms use right endpoints. As before, take the running minimum for each allowed fraction $f$. In exterior cell $i$ look up the bound at $B=i+\lceil32(.202869t+.095737b)\rceil$ with the same eighths rule for $f$. This keeps the variance of the extra bit out of $B$. Use the original residual integral with $K_*$.

**Replay.** The 1,887 exceptional direct counts have minimum above $.09978487646$ at $(t,z,a,j)=(25,0,17,8)$, where $a$ counts free labels here. The 1,037,287 small-deficit counts have minimum above $.10063065416$ with seven isolated triples, one star and 61 free labels. In the large-deficit case the 746 profiles split into $0,84,662$ ordinary, slope and residual checks. The smallest certified product exceeds $.09898026069$ at $(t,b,s)=(21,4,0)$. All three minima exceed $.098949$.

### Passing from the endpoints to all counts

The last new finite case gives $M(19,57)\ge55$. By the first transfer, $M(20,58)\ge\min(57,55+2)=57$. This supplies the final $D=20$ case of Section 5.

For $D<23$ the only integer pairs with $29D<10N$ and $100N\le291D$ are $(11,32),(21,61),(22,64)$. The first is covered by the finite replay. The smallest of the remaining ratios is $61/21$. Hence, under the stated hypotheses,
$$
 21N<61D\quad\Longrightarrow\quad M(D,N)=N-1.
$$
The inequality is strict. The same integer check at $2.92$ leaves at most eight pairs outside the results here, namely $N=3D-2$ for $21\le D\le25$ and $N=3D-3$ for $35\le D\le37$. In particular, for $D\ge23$ we obtain the sufficient condition $23N<67D$, and for $D\ge24$ we obtain $35N<102D$. This is a list of gaps in the argument. It gives no counterexample.

## 7. Exact replay for the uniform bound

Save the next block as `ratio.py` and run `python3 -I ratio.py` with Python 3.10 or later. It uses only the standard library. The script checks the numerical and polynomial comparisons for the cutoff in Sections 5–6. The variance theorem has its own replay above. The structural arguments and cited lemmas require mathematical review.

<details>
<summary>Uniform bound arithmetic <code>ratio.py</code></summary>

```python
"""Exact Fourier and projection checks through the 2.92 bound."""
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

def phase_lemma(shift=False):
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
        if not shift:continue
        def shifted(k,beta,overlap,variance,den,M,D2):
            # v = den * variance. D2 is (a2-a0)^2 divided by den^2.
            v=den*variance
            for rho in (F(1,3),F(1,2)):
                h0=4*v-16*overlap*s-rho*M
                z=(2*v-beta)*h0-8*overlap
                upper=(4*k)**2*variance**2*M**2*(1+F(1,3)*s)**4
                verify(upper-D2*z**2)
        C=F('.30')
        if case==0:
            # Divide beta, c and v in z by g, leaving d^2 unchanged.
            for rho in (F(1,3),F(1,2)):
                z=(2*V-1)*(4*g*V-16*c*s-rho*mod)-8*b*h
                verify((4*C)**2*V**2*mod**2*(1+F(1,3)*s)**4-((1-b)**2-4*c)*z**2)
        else:
            shifted(C,b,c,V,g,mod,1-h)
    if not shift:return
    assert p==F('.1937')
    for t,b0 in ((1,0),(0,1)):
        dist=law(t,b0,F('1.05'))[0]+[0]
        beta,c=dist[1],dist[0]*dist[2]
        v=beta*(1-beta)+4*c
        M=1-4*v*s+16*c*s*s
        shifted(F('.05'),beta,c,v,1,M,(dist[0]-dist[2])**2)
    # Bernoulli interpolation phase error
    v=F(1,4)*u
    verify(F('.14')**2*(1-4*v*F(21,50))**2-v**2*(1-4*v))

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
    assert p==F(".1937") and F(".156")<p*r<F(".157")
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

# Further cases for 100N <= 291D. Keep earlier functions import-compatible.
def systems(k):
    from itertools import combinations
    e=list(combinations(range(k),2))
    def fill(j):
        if j==len(e):
            yield None
            return
        a,b=e[j]
        for i in range(min(left[a]+1,left[b]+1,w[a],w[b])):
            left[a]-=i;left[b]-=i;links[j]=i
            yield from fill(j+1)
            left[a]+=i;left[b]+=i
    def getpoly(w,links):
        n=sum(w)-sum(links)
        coeff=[0]*(n+1)
        for mask in range(1<<k):
            a=sum(y for i,y in enumerate(w) if mask>>i&1)-sum(y for (i,j),y in zip(e,links) if (mask>>i)&(mask>>j)&1)
            coeff[n-a]+=(-1)**mask.bit_count()
        return tuple(sum(comb(t,s)*v for t,v in enumerate(coeff)) for s in range(n+1))
    A=set();m=0
    for j in range(k+1):
        w=[2]*j+[3]*(k-j);left=w[:];links=[0]*len(e)
        for _ in fill(0):
            m+=1
            A.add(getpoly(w,links))
    return m,sorted(A)
def block_var(coeff,p):
    n=len(coeff)-1
    v=[w*p.numerator**i*(p.denominator-p.numerator)**(n-i) for i,w in enumerate(coeff)]
    y=sum(i*z for i,z in enumerate(v));y2=sum(i*i*z for i,z in enumerate(v));z=sum(v)
    return F(z*y2-y*y,z*z)

def endpoint_replay():
    BMAX=935
    sigma=F('.259')

    def checks():
        # The preceding main block checked charge(), variance() and phase_lemma().
        assert (A,H,S,p,r)==(32,1024,2**52,F('.1937'),F('.8063'))
        assert 0<ell<chi<sigma<F('.2735') and chi<sigma-2*ell
        assert F('1.5')+sigma-2*ell==F('1.70132')
        assert 2-gamma<=F('1.70132') and 1+2*(sigma-ell)<F('1.5')
        assert lower('1',2+2*sigma)
        assert lower('1.0039',F('2.5')+sigma-2*ell)
        assert F('1.0039')**2>F('1.0078')
        assert F('1.0287')**4*F('1.0273')>F('1.146')
        assert F('1.04')*F('1.005')>F('1.041')
        # Machin's identity, using two consecutive partial sums.
        def atan(n,k):
            return sum(F((-1)**j,(2*j+1)*n**(2*j+1))for j in range(k))
        assert F(333,106)<16*atan(5,10)-4*atan(239,11)
        assert 16*atan(5,11)-4*atan(239,10)<F(355,113)
        # Ten times the modulus comparison. Convert in y, then in a.
        u=[[16,-104,249,-90],[48,-80,-53,0],[0,-24,8,0],[0,0,24,0]]
        columns=[bern(list(v))for v in zip(*u)]
        for row in zip(*columns):
            assert nonneg(bern([z*2**k*3**(3-k)for k,z in enumerate(row)]),3)
        for t,b,lo in [(1,0,202868),(0,1,95736)]:
            a=law(t,b,F(21,20))[0]+[0]
            beta=a[1]
            c=a[0]*a[2]
            d=abs(a[0]-a[2])
            v=beta*(1-beta)+4*c
            assert lo<10**6*v<lo+1
            ymax=F(21,50)
            assert 2*v-beta-8*c*ymax>0
            row=times([1,F(1,3)],[1,-4*v,16*c])
            row=[F('.85')*v*z for z in row]
            row[0]-=d*(2*v-beta)
            row[1]+=d*8*c
            assert min(bern([z*ymax**k for k,z in enumerate(row)]))>0
            slope=64*v*c-F('12.8')*c
            assert 32*c+F('1.6')*v-16*v*v+min(0,slope*ymax)>=0
        assert 2*r*4*p>F('1.11')
        assert lower('1.11',F('1.5'))
        assert lower('1.063',ell+F('.759'),2)
        assert lower('1.085',ell+F('.67'),2)
        assert lower('2.17',F('-.335'))
        assert lower('2.1136',F('-.23'))
        assert lower('1.11',F(2))
        for x,y in [
            (['1.0287','1.0273'],'1.0567'),(['1.0567','1.0039'],'1.06'),
            (['1.0567','1.0039','1.0039'],'1.064'),(['1.0273','1.0039'],'1.031'),
            (['1.0227','1.0039'],'1.022'),(['1.0567','1.018'],'1.07'),
            (['1.0568','1.018'],'1.068'),(['1.0339','1.0339'],'1.068'),
            (['1.049','1.021'],'1.068'),(['1.0339','1.021'],'1.049')]:
            v=F(1)
            for z in x:v*=F(z)
            assert v>F(y)
        assert F('1.012')**6>F('1.068')
        assert F('1.0568')*F('1.063')>F('1.085')
        assert F('1.063')*F('1.0273')>F('1.07')
        assert F('1.0287')**2*F('1.0273')>F('1.085')
        assert F('1.0568')*F('1.0273')>F('1.085')
        assert F('1.0287')*F('1.0273')**2>F('1.085')
        assert F('.5')-sigma>F('.23') and sigma-ell>F('.23')
        assert 1-sigma>F('.67') and sigma+gamma<F('.67')
        assert F('.5')+sigma==F('.759') and 2*gamma==F('.778')
        assert F('.5')-ell>F('.335') and F('.5')-gamma==F('.111')
        print('Endpoint price and Fourier comparisons passed')


    def tables(w):
        mass=[0]*(BMAX+1)
        err=[0]*(BMAX+1)
        threshold=156*S//100
        low=2*A
        assert F('.199')**2*F('25')<1
        for i in range(1,ceil(F(22,7)*H)+1):
            x=F(i,H)
            x0=x-1/F(H)
            hi=min(F(1),x*x/4-x**4/48+x**6/1440)
            lo=sum((-1)**(j+1)*x0**(2*j)/factorial(2*j) for j in range(1,7))/2
            assert 0<=lo<=hi<=1
            u=min(lo,F(4,5))
            step=exp_hi(2*u*(1-(F(1,10)+F(3,10)*u)*u)/A)
            upper=ceil(4*S*hi)
            start=(x<=F(7,5))
            if start:
                zstep=ceil((F(11,60)-F(w,192))*x**3*S/A)
                root=int(S*(1-4*hi/3))
                arm=int(S*(1-2*hi/5))
                for _ in range(9):
                    root=isqrt(root*S)
                    arm=isqrt(arm*S)
                unit=(root**(24-3*w)*arm**(10*w))//S**(23+7*w)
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
            err[i]=F(106*err[i],333*S*H)
            if i<=low:mass[i]=F('.199')
            else:
                assert mass[i]>0
                mass[i]=min(mass[i-1],F(113*mass[i],355*S*H))
        return mass,err

    menu=[
    [(65536, 65537), (87360, 43713)],
    [(69409, 61666, 65536), (65536, 65538, 65536), (81921, 49155, 65536)],
    [(67520, 63556, 65536), (70592, 60483, 65536), (71810, 59267, 65536), (75552, 55523, 65536)],
    [(68353, 62724, 65537), (68931, 62148, 65537), (70051, 61028, 65537), (69442, 61636, 65536), (70882, 60197, 65537), (69376, 61700, 14401, 51138), (75938, 55142, 65537), (69442, 61636, 65537)],
    [(68770, 62317, 65538), (69379, 61709, 65538), (70019, 61064, 65538), (69412, 61672, 65538), (70758, 60330, 65538), (68256, 62829, 65539), (69412, 61672, 65539), (70500, 60586, 65538), (72166, 58924, 65538)],
    [(69185, 61902, 165, 65382), (68771, 62318, 65542), (69540, 61545, 65542), (70692, 60395, 65542), (70472, 60620, 65542), (68128, 62958, 4033, 61510), (68930, 62158, 65538), (69635, 61449, 65541), (70472, 60620, 65541), (72232, 58865, 65542), (69255, 61833, 65542)],
    [(68647, 62448, 65538), (68802, 62288, 65538), (69348, 61745, 65538), (69924, 61170, 65538), (72868, 58222, 65538), (67718, 63376, 65541), (68647, 62448, 65536), (69347, 61740, 65544), (70148, 60949, 65540), (72489, 58607, 65541), (69219, 61867, 65538), (69635, 61457, 65538), (69540, 61548, 65538)],
    [(68458, 62642, 65537), (69388, 61709, 65537), (69219, 61869, 65537), (70564, 60535, 65537), (70729, 60368, 65537), (68480, 62610, 65541), (68458, 62642, 65541), (69219, 61869, 65541), (70404, 60688, 65537), (70825, 60277, 65545), (69004, 62093, 65537), (69128, 61965, 65537), (70020, 61076, 65537)],
    [(68546, 62546, 65540), (68779, 62322, 65548), (69635, 61463, 65548), (69860, 61231, 65548), (72137, 58969, 65548), (68672, 62418, 65537), (68546, 62546, 65539), (69899, 61207, 65536), (69892, 61208, 65537), (71433, 59670, 65545), (69444, 61655, 65548), (69860, 61231, 65545)],
    [(69153, 61937, 65537), (20898, 47818, 2764, 59633, 65537), (69315, 61773, 65537), (69668, 11918, 49523, 65537), (71364, 59727, 65544), (68256, 62833, 65545), (69153, 61937, 65541), (69155, 61933, 65541), (69832, 61267, 65544), (72265, 58837, 65541), (68706, 62385, 65545), (69059, 62028, 65537), (69832, 61267, 65537)],
    [(68651, 62450, 65541), (68610, 62482, 65541), (68995, 49325, 12791, 65541), (70084, 61012, 65541), (70404, 60693, 65541), (68096, 62994, 65536), (68651, 62450, 65540), (68872, 62221, 65543), (70052, 61045, 65539), (71209, 59889, 65544), (68610, 62482, 65543), (69186, 61901, 65541), (68968, 62125, 65541), (69987, 61112, 65541), (69764, 61332, 65541)],
    [(68491, 62612, 65537), (60770, 7821, 8623, 53908, 65537), (69155, 61935, 65538), (69636, 61467, 65537), (71625, 59475, 65537), (68576, 62516, 65536), (68491, 62612, 65545), (69197, 61903, 65547), (69444, 61659, 65545), (70377, 60727, 65538), (35682, 32812, 62612, 65543), (69134, 61967, 65537), (69155, 61935, 65537), (69443, 61658, 65536), (69636, 61467, 65545)],
    [(68683, 62420, 65547), (68834, 62260, 65547), (68931, 62159, 65547), (69828, 61276, 65547), (70372, 60722, 65547), (68608, 62484, 65537), (68647, 62452, 65548), (68941, 62159, 65550), (69449, 47126, 14556, 65548), (70628, 60472, 65540), (68834, 62260, 65545), (68941, 62159, 65539), (68867, 62223, 65547), (70051, 61046, 65547), (69417, 39926, 21786, 65547)],
    [(68743, 62356, 65543), (68738, 62356, 65543), (69123, 49104, 12885, 65543), (70116, 60988, 65543), (72004, 59090, 65543), (68389, 62708, 65544), (68743, 62356, 65539), (69037, 62069, 65541), (69923, 61180, 65539), (70473, 60631, 65546), (68748, 62356, 65549), (69037, 62069, 65544), (9101, 59918, 62101, 65538), (69379, 61718, 65543), (69316, 61782, 65543)],
    [(57889, 10631, 62580, 65545), (68973, 62127, 65545), (69070, 62031, 65540), (70116, 60988, 65540), (71044, 60050, 65540), (68288, 62804, 65538), (68522, 62580, 65542), (68973, 62127, 65536), (69411, 61686, 65543), (70345, 60759, 65540), (68940, 62159, 65542), (69037, 62063, 65550), (69070, 62031, 65539), (69411, 61686, 65544), (69539, 61558, 65545)],
    [(68619, 62484, 65540), (68834, 62261, 65549), (43939, 25262, 61913, 65541), (69924, 61175, 65540), (71460, 59640, 65549), (68038, 63060, 65541), (68554, 62548, 65537), (30856, 37867, 62389, 65546), (69225, 61882, 65548), (70500, 60600, 65540), (68674, 62420, 65545), (39714, 29000, 62389, 65539), (69230, 61881, 65546), (43939, 25262, 61913, 65536), (69539, 61562, 65540)],
    [(68363, 62740, 65540), (68898, 62197, 65550), (47875, 21166, 62064, 65550), (11587, 57892, 61627, 65550), (71460, 59640, 65540), (68326, 62772, 65545), (68353, 62740, 65542), (68844, 62261, 65536), (69539, 61563, 65541), (69737, 61367, 65541), (68844, 62261, 65541), (68898, 62197, 65540), (69006, 62095, 65544), (61187, 7918, 62006, 65547), (69539, 61563, 65540)],
    [(68481, 62612, 65540), (68652, 30900, 31573, 65546), (69155, 61942, 65546), (69924, 61175, 65546), (70500, 60600, 65540), (68518, 62580, 65541), (68455, 62644, 65543), (69196, 61910, 65541), (69192, 61910, 65547), (70377, 60727, 65543), (68652, 30900, 31573, 65545), (68706, 62389, 65540), (69192, 61910, 65540), (69507, 61595, 65550)],
    [(68619, 62483, 65540), (68808, 62292, 65541), (36995, 32045, 62063, 65541), (69476, 61622, 65541), (71620, 59473, 65539), (68326, 62771, 65540), (68641, 62451, 65536), (68744, 62356, 65538), (69417, 61686, 65536), (70243, 60855, 65542), (68680, 13523, 48916, 65540), (68808, 62292, 65540), (68834, 62260, 65536), (69293, 61813, 65548), (69539, 61558, 65549)],
    [(68513, 62580, 65539), (68802, 1236, 61077, 65539), (69134, 61974, 65539), (69796, 48055, 13277, 65540), (70788, 60307, 65540), (68230, 62868, 65544), (68519, 62580, 65542), (68717, 62389, 65536), (69134, 61968, 65541), (69737, 61367, 65541), (68588, 62516, 65541), (68802, 62293, 65545), (69102, 62006, 65540), (69166, 61936, 65547), (69123, 61968, 65549)],
    [(68481, 62612, 65540), (68813, 62293, 65540), (69326, 61782, 65543), (69763, 61340, 65539), (71460, 59634, 65543), (68134, 62964, 65544), (68448, 62644, 65541), (68812, 62293, 65550), (69065, 39894, 22171, 65549), (69955, 61144, 65550), (68812, 62293, 65545), (68813, 62293, 65546), (68846, 62255, 65543), (69326, 61782, 65540), (69507, 61595, 65548)],
    [(68417, 62676, 65537), (68652, 62453, 65540), (69155, 61942, 65537), (69732, 32919, 28477, 65537), (72260, 58835, 65541), (68422, 62676, 65538), (68551, 62549, 65541), (68641, 62453, 65542), (69256, 61846, 65550), (69769, 61335, 65549), (68641, 62453, 65536), (8546, 60076, 62485, 65546), (69134, 61974, 65540), (69155, 61942, 65544), (69251, 61840, 65541)],
    [(68513, 62580, 65540), (68706, 56655, 5748, 65540), (68942, 62166, 65540), (69891, 61213, 65540), (69444, 61651, 65540), (68389, 62708, 65541), (68519, 62580, 65539), (68776, 62325, 65545), (69506, 61591, 65541), (70121, 60984, 65538), (68648, 49615, 12852, 65538), (68834, 62261, 65542), (68910, 62198, 65540), (47043, 22345, 61719, 65544)],
    [(68577, 13939, 48596, 65536), (68706, 62388, 65540), (69155, 17045, 44921, 65536), (70147, 60955, 65540), (74403, 56689, 65545), (68294, 62803, 65547), (68422, 62675, 65543), (68716, 62388, 65536), (69069, 62037, 65536), (69539, 61558, 65547), (68684, 62420, 65548), (68973, 7668, 54485, 65540), (3011, 66093, 62005, 65542), (69283, 61818, 65540)],
    [(68449, 62643, 65542), (67362, 1420, 56046, 6292, 65540), (69005, 62101, 65542), (70435, 60667, 65540), (74083, 57009, 65541), (68134, 62963, 65541), (68458, 62643, 65538), (68904, 62200, 65546), (51369, 17549, 62197, 65545), (69667, 61431, 65547), (68577, 62516, 65542), (68716, 18356, 44056, 65543), (68973, 62136, 65540), (69005, 62101, 65537), (69411, 61686, 65544)],
    [(61738, 6571, 62804, 65548), (68674, 62421, 65540), (49475, 19694, 61942, 65548), (70211, 60893, 65540), (70595, 60498, 65540), (68134, 62964, 65541), (68330, 62772, 65538), (68647, 62453, 65541), (69134, 61974, 65545), (69961, 61149, 65547), (68716, 62389, 65548), (68674, 62421, 65543), (68802, 62297, 65540), (69134, 61974, 65537), (49475, 19694, 61942, 65540)],
    [(68394, 62708, 65540), (6536, 61996, 62581, 65540), (21506, 47491, 62105, 65541), (69700, 61393, 65540), (69380, 61715, 65540), (68390, 62708, 65541), (68423, 62677, 65547), (68940, 62166, 65541), (68872, 62230, 65540), (69481, 61623, 65541), (68524, 62581, 65544), (68744, 12277, 50102, 65547), (68898, 62198, 65546), (69507, 61591, 65546)]
    ]
    @cache
    def policies(t):
        if not t:return [(1,)]
        previous=policies(t-1)
        old=policies(t-2)if t>1 else []
        n=len(previous)
        rows=[]
        for recipe in menu[t-1]:
            u,v=0,0
            h=[0]*(2*t-1)
            m=[0]*(2*t-1)
            k=[0]*(2*t-3)
            for w in recipe:
                weight,j=divmod(w,32)
                assert weight>0
                if u<4096:
                    mat,lst=(h,previous[j]) if j<n else (m,previous[j-n])
                    u+=weight
                else:
                    mat,lst=k,old[j]
                    v+=weight
                for i,x in enumerate(lst):mat[i]+=weight*x
            assert u==4096 and v==2048*(t>1)
            assert 2048**t<=h[-1] and 3*h[-1]<=4*2048**t
            hi=times([3,3,1],h)
            lo=times([1,2,1],h)
            mi=times([2,2],m)+[0]
            kk=times([2048*x for x in [10,28,28,12,2]],k) if t>1 else hi
            row=[min(a,b+c,d)for a,b,c,d in zip(hi,lo,mi,kk)]
            assert min(row)>0 and row[-1]>=2048**t
            row[-1]=2048**t
            rows.append(row)
        return rows

    @cache
    def weighted(t,b,L):
        if isinstance(L,F):
            return law(t,b,L)
        P=law(t,b,F('1.05'))[0]
        B=policies(t)[L]
        for _ in range(b):
            B=times(B,[1,1])
        w=(2*p/2048)**t*r**(2*t+b)
        return P,[v*w*(p/r)**i for i,v in enumerate(B)]

    @cache
    def variants(t,b):
        if t>len(menu):return [F(21,20)]
        vals=[]
        for k in range(len(policies(t))):
            q,h,U=data(t,b,k)
            vals.append((q,U,k))
        use=[]
        for a in map(F,("0",".1",".14",".2",".27",".5")):
            k=max(vals,key=lambda row:row[0]-a*row[1])[2]
            if k not in use:use.append(k)
        return use


    @cache
    def slope(t,b):
        ans=base(t,b)
        for choice in variants(t,b)[:4]:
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
    def normbound(d,k):
        # The squared norm of the residual in y=sin^2(x/2).
        den=lcm(*(x.denominator for x in d))
        u=[int(x*den) for x in d]
        k,j2=divmod(k,4)
        n=max(len(u)-1,4*k+4)
        a=[0]*(n+1)
        t0=[1]+[0]*n
        t1=[1,-2]+[0]*(n-1)
        for i in range(len(u)):
            dot=sum(x*y for x,y in zip(u,u[i:]))*(2 if i else 1)
            for j in range(n+1):a[j]+=t0[j]*dot
            t0,t1=t1,[2*t1[j]-(4*t1[j-1] if j else 0)-t0[j] for j in range(n+1)]
        c=sum(abs(x) for x in u)
        b=[c*c]
        for _ in range(2*k):b=times(b,[40,-20,7])
        for _ in range(2):b=times(b,[640,-80*j2,8*j2+5*j2*j2])
        b.extend([0]*(n+1-len(b)))
        coeff=bern([x-640**2*1600**k*y for x,y in zip(b,a)])
        return nonneg(coeff,n)

    @cache
    def data(t,b,L):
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
        return q,val,sum(abs(x) for x in val)

    @cache
    def residual(t,b,L):
        q,val,U=data(t,b,L)
        if not U:return q,U,0
        assert sum(val)
        m=sum(i*x for i,x in enumerate(val))/sum(val)
        v=sum((i-m)**2*x for i,x in enumerate(val))/sum(val)
        k=min(84,max(0,int(16*v)))
        while k and not normbound(val,k):k-=1
        return q,U,k


    def test(m,d,target,tilted,mass,err,shift=False):
        starvals=[F('.9779')**i for i in range(m//6+1)]
        rows=[]
        counts=[0,0,0]
        lower=[[int(v*S)for v in row] for row in mass]
        upper=[ceil(v*S)for v in err]
        for b in range(5):
            for t in range((m-2*b)//3+1):
                assert t<=77
                vt,vb=F('.202869'),F('.095737')
                delta=ceil(A*(vt*t+vb*b+(0 if shift else F('.25'))))
                for sv,x,f0 in tilted[b]:
                    n=m-sv-3*t-2*b
                    if n<0:continue
                    if shift:
                        caps=list(caps34(t,b,x,n))
                    else:
                        caps=[]
                        for c in range(n//6+1):
                            count=maxex(n,d,t,b,x,c)
                            if count>=0:
                                caps.append((c,ceil(A*(p*r*count+F('.3042')*c))))
                    if not caps:continue
                    def stars(i):
                        return starvals[max(c for c,h in caps if h>=i)]
                    factor=stars(0)
                    cap=max(h for c,h in caps)
                    f=F(f0)
                    def frac(j):
                        return min(7,8*A*(202868*t+95736*b)//(1000000*max(1,j)))
                    def pi0(j):return mass[frac(j)][j]
                    Q=base(t,b)
                    method=0
                    if f*pi0(cap+delta)*Q*factor<=target:
                        Q=slope(t,b)
                        method=1
                    answer=pi0(cap+delta)*Q*factor
                    if f*answer<=target:
                        lines=[residual(t,b,L) for L in variants(t,b)]
                        rounded=[(int(q*S),ceil(norm*S),k)for q,norm,k in lines]
                        cells=[]
                        for i in range(cap+1):
                            pi=pi0(i+delta)
                            low=lower[frac(i+delta)][i+delta]
                            z=max(q*low-upper[max(0,i-1)+A*k//16]*norm for q,norm,k in rounded)
                            z=F(z,S*S)
                            cells.append(max(pi*Q,z)*stars(i))
                        answer=min(cells)
                        method=2
                    rows.append((answer*f,t,b,sv))
                    counts[method]+=1
        val,t,b,sv=min(rows)
        print(m,len(rows),counts,int(val*10**12),(t,b,sv))
        assert val>target

    last={
    0:[(0,0,'1.068'),(2,0,'1.0567'),(3,1,'1.049'),(6,2,'1.041'),(7,3,'1.022'),(9,3,'1.012'),(10,4,'1.0039')],
    1:[(0,0,'1.11'),(1,1,'1.068'),(3,1,'1.0567'),(8,4,'1.031'),(14,6,'1.0078')],
    2:[(0,0,'1.11'),(1,1,'1.099'),(2,2,'1.085'),(3,1,'1.07'),(4,2,'1.06'),(5,1,'1.063'),(8,4,'1.031'),(14,6,'1.0078')],
    3:[(0,0,'1.11'),(1,1,'1.099'),(2,2,'1.085'),(5,1,'1.085'),(6,2,'1.06')],
    4:[(0,0,'1.11'),(1,1,'1.099'),(3,3,'1.085'),(4,2,'1.085'),(9,1,'1.146'),(7,3,'1.064')]}

    def products():
        # All numerical table entries from the original B proof, in millionths.
        codes='0NPBE234IJ5'
        f=dict(zip(codes,[F(i,10**6) for i in (1000000,951148,794950,812999,860238,946148,879999,890104,883658,886419,907157)]))
        q=dict(zip(codes,[F(i,10**6) for i in (806420,592956,446419,446419,629036,697531,557529,620728,557529,571418,648291)]))
        g1,g2,g3=map(F,('.06831','.00736','.025906'))
        g1+=1;g2+=1;g3+=1
        for g,s in [(g1,sigma),(g2,ell),(g3,chi)]:
            assert g**s.denominator*(4*p)**s.numerator<1
        v=[F(1),2*(1-r*r)]
        for i in range(2,6):v.append(2*p*v[-1]+4*p*r*v[-2])
        assert 2*p+4*p*r>1 and min(v[2:])>4*p and v[4]>v[5]
        S=2*v[1]**3*(1-(r/(1+r))**3)
        x=F('1.5')+sigma
        assert (S/F('.9779'))**x.denominator>(4*p)**x.numerator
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
                assert val>(F('1.033') if a+b+c=='002' else F('1.041'))
            if '2' in (a,b,c) and all(x in '0NBE2345' for x in (a,b,c)):
                assert val>F('1.021')
            if '5' in (a,b,c) and all(x in '0NBE2345' for x in (a,b,c)):
                assert val>F('1.005')
            st=a+b+c
            if set(st)<=set('0NPB235'):
                if st.count('P')<=1:assert val>F('1.018')
                if '0' in st or 'N' in st:
                    assert val>F('1.0339')
                    if st!='002':assert val>F('1.049')
                    if st not in ('002','005') and 'P' not in st:assert val>F('1.068')
            if set(st)<=set('0NBE2345') and ('0' in st or 'N' in st):
                if '2' in st:assert val>F('1.0339')
                if '5' in st:assert val>F('1.021')
            if st=='PBB':assert val>F('1.0227')
            count+=1
        assert count==282
        miss=F('.46')
        for i in [4,5]:assert 16*r*r*p*p*v[i-4]<miss*v[i]
        for i,y in [(1,0),(2,4*r*r*p/v[2]),(3,8*r*r*p*p/v[3]),(5,miss)]:
            for a in codes:
                g=g3 if i==2 and a in '0N' else g2
                val=2*g*v[i]*f[a]*(1-y*q[a])
                assert val>1
                if a in '0NPB235' and (i!=2 or a not in '0N'):assert val>F('1.018')
                if a in '0N' and i==3:assert val>F('1.049')
                if a=='2':assert val>F('1.021')
                if a=='5':assert val>F('1.005')
                if a in '0NB235' and (i!=2 or a not in '0N2'):assert val>F('1.04' if i==2 and a=='5' else '1.041')
                if i==2 and a=='2':assert val>F('1.033')
        assert F('1.033')*F('1.021')>F('1.041')
        for i in (4,5):
            assert 2*g2*f['N']*(v[i]-q['0']*16*r*r*p*p*v[i-4])>F('1.049')
        cycles=[F(2),2*p]
        for i in range(2,6):
            cycles.append(2*p*cycles[-1]+4*p*r*cycles[-2])
            assert cycles[i]>(4*p)*(F('1.012') if i==3 else F('1.068'))
        assert F('1.012')**4>F('1.041')
        print('table checks',count,44)
    def direct(m,d,target):
        vals=[]
        a,h=p.numerator,r.numerator
        for t in range(m//3+1):
            P=primitive(law(t,0,F('1.05'))[0])[0]
            rows=[primitive(weighted(t,0,k)[1]) for k in variants(t,0)]
            for c in range(6):
                ext=[1]
                for _ in range(c):ext=times(ext,[3*h,a])
                y=times(P,ext)
                for n in range(m-3*t-3*c+1):
                    j=y.index(max(y))
                    if j+t+2*c<=d-1 and 3*(j+t+2*c)>3*t+3*c+n:
                        cand=max(F(dot(u,ext,j),v*sum(ext))for u,v in rows)
                        vals.append((cand*F('1.012')**c,t,c,n,j))
                    ext=times(ext,[h,a])
                    y=times(y,[h,a])
        print('direct',m,len(vals),int(min(vals)[0]*10**12),min(vals)[1:])

        assert min(vals)[0]>target

    def layer_check(q):
        # At (33,98) the path of disjoint triples stops by the 22nd triple.
        m,d=98,34
        a,h=p.numerator,r.numerator
        P=primitive(law(22,0,F('1.05'))[0])[0]
        for _ in range(32):P=times(P,[h,a])
        assert P.index(max(P))+22==33
        least=1
        count=0
        for t in range(m//3+1):
            P=primitive(law(t,0,F('1.05'))[0])[0]
            rows=[primitive(weighted(t,0,k)[1]) for k in variants(t,0)]
            for c in range(6):
                ext=[1]
                for _ in range(c):ext=times(ext,[3*h,a])
                y=times(P,ext)
                for n in range(m-3*t-3*c+1):
                    j=y.index(max(y))
                    N=3*t+3*c+n
                    k=33-(j+t+2*c)
                    if 0<=3*k<=m-N and (m-N-k)%2==0 and (t,c,N)!=(23,0,98):
                        cand=max(F(dot(u,ext,j),v*sum(ext))for u,v in rows)
                        count+=1
                        value=cand*F('1.012')**c
                        if value<least: least,who=value,(t,c,n,j)
                    ext=times(ext,[h,a])
                    y=times(y,[h,a])
        print('Direct at 34',count,int(least*10**12),who)
        assert least>q

    def low_deficit(q):
        # All reduced systems with deficit below 3 D2, modulo free labels.
        v=p*r
        gap=3*v-block_var([0,1,3,1],p)
        assert v>gap>F('.154525')
        patterns={(1,)}
        for k in range(1,7):
            num,allrows=systems(k)
            assert num==[2,7,48,452,5544,87092][k-1]
            for row in allrows:
                delta=(len(row)-1)*v-block_var(row,p)
                assert delta>=((k+1)//2)*gap
                if delta<3*gap:patterns.add(row)
        print('Small deficit polynomials',len(patterns))
        a,h=p.numerator,r.numerator
        count=0
        least=F(1)
        w=[7*h**3,12*h*h*a,6*h*a*a,a**3]
        @cache
        def data2(t,b):
            P=primitive(law(t,b,F('1.05'))[0])[0]
            rows=[primitive(weighted(t,b,L)[1])for L in variants(t,b)]
            return P,rows
        @cache
        def gain(b,s,x):
            return min((F(y)for u,k,y in last[b]if u<=s and k<=x),default=0)
        for poly in sorted(patterns):
            n0=len(poly)-1
            base=[z*a**i*h**(n0-i)for i,z in enumerate(poly)]
            for c in range((98-n0)//6+1):
                if c:base=times(base,w)
                price=F('.9779')**c
                for b in range(5):
                    for t in range((98-6*c-n0-2*b)//3+1):
                        M=n0+6*c+3*t+2*b
                        if t+b+3*c>33:break
                        P,rows=data2(t,b)
                        ext=base
                        y=times(P,base)
                        for free in range(98-M+1):
                            j=y.index(max(y))
                            d=j+t+b+3*c
                            # The least mode cannot go down on adding free bits.
                            if d>33:break
                            n=M+free
                            factor=gain(b,98-n,33-d)
                            if factor and n-d<=65:
                                count+=1
                                z=sum(ext)
                                val=max(F(dot(u,ext,j),w0*z)for u,w0 in rows)*factor*price
                                if val<least:
                                    least=val
                                    who=(poly,t,b,c,free,j)
                            y=times(y,[h,a])
                            ext=times(ext,[h,a])
        print('Low deficit',count,int(least*10**12),who)
        assert least>q
    def centered(w):
        # A=32, w/8 is a lower bound for the isolated variance fraction.
        limit=520
        table=[0]*(limit+1)
        low=2*A
        f=F(w,8)
        c=F('1.1')-f/4
        h=F('.30')-f/4
        for i in range(1,ceil(F(22,7)*H)+1):
            x=F(i,H)
            x0=F(i-1,H)
            hi=min(F(1),x*x/4-x**4/48+x**6/1440)
            lo=sum((-1)**(j+1)*x0**(2*j)/factorial(2*j) for j in range(1,7))/2
            u=min(lo,F(4,5))
            step=exp_hi(2*u*(1-u/10-3*u*u/10)/A)
            start=x<=F(7,5)
            if start:
                root=int(S*(1-4*hi/3))
                arm=int(S*(1-2*hi/5))
                for _ in range(9):
                    root=isqrt(root*S)
                    arm=isqrt(arm*S)
                unit=(root**(24-3*w)*arm**(10*w))//S**(23+7*w)
                mod=isqrt(int(S*S*(1-hi)))
                # Two upper affine bounds in B for the absolute value.
                q1=ceil(S*c*x**3/(6*A))
                b1=ceil(-S*c*x0/2)
                q2=ceil(-S*c*x0**3/(6*A))
                b2=ceil(S*c*(x/2+x0**3/(6*A)))
                q3=ceil(S*h*x**5/(10*A))
                b3=ceil(S*F('.14')*x**3/6)
            e=S
            cut=156*S//100
            for B in range(1,limit+1):
                if start:mod=mod*unit//S
                if B>low:
                    if start:
                        z=max(B*q1+b1,B*q2+b2)+B*q3+b3
                        assert z>=0
                    if start and z<=cut:
                        z2=(z*z+S-1)//S
                        num=720*S**3-360*z2*S*S+30*z2**2*S-z2**3
                        assert num>0
                        table[B]+=num*mod//(720*S**3)
                    else:
                        penalty=min(S,z-cut) if start else S
                        table[B]-=(penalty*e+S-1)//S
                e=(e*step+S-1)//S
        for i in range(limit+1):
            if i<=low:table[i]=F('.19')
            else:
                assert table[i]>0
                table[i]=min(table[i-1],F(113*table[i],355*S*H))
        return table

    @cache
    def keep_one(t,b,c,u):
        # Leave one nonempty exterior pool, of width u, and discard the rest.
        a,h=p.numerator,r.numerator
        P=primitive(law(t,b,F('1.05'))[0])[0]
        for _ in range(c):P=times(P,[7*h**3,12*h*h*a,6*h*a*a,a**3])
        P=times(P,[0]+[comb(u,i)*a**i*h**(u-i)for i in range(1,u+1)])
        modes=[]
        for _ in range(99-u-6*c-3*t-2*b):
            modes.append(P.index(max(P))+t+b+3*c)
            P=times(P,[h,a])
        return modes

    def caps34(t,b,x,n):
        for c in range(n//6+1):
            count=-1
            for u in (2,3):
                if n<6*c+u:continue
                for a,mode in enumerate(keep_one(t,b,c,u),u):
                    if a>n-6*c:break
                    if mode<=33-x:count=max(count,a)
            V=p*r*count-F('.4635')
            if V>=0:
                yield c,ceil(A*(V+F('.3042')*c))
    checks()
    products()
    extra=[(d,n) for d in range(23,34) for n in range(29*d//10+1,291*d//100+1)]
    assert extra==[(31,90),(32,93),(33,96)]
    mass=[]
    for w in range(8):
        table,err=tables(w)
        mass.append(table)
    q=F('.09822')
    for d,n in extra:
        assert 3*d-3==n and T(d,n)<q
        print('T',d,n,int(T(d,n)*10**12))
    direct(95,33,q)
    test(95,33,q,last,mass,err)
    print('All three endpoint comparisons passed.')
    extra=[(d,n) for d in range(38,51) for n in range(291*d//100+1,292*d//100+1)]
    assert extra==[(d,3*d-4) for d in range(45,51)]
    q=F('.069071')
    for d,n in extra:
        assert n<=146 and d<=50 and T(d,n)<q
        print('T',d,n,int(T(d,n)*10**12))
    menu.extend([menu[-1]]*(49-len(menu)))
    variants.cache_clear()
    slope.cache_clear()
    direct(145,50,q)
    test(145,50,q,last,mass,err)
    print('All six further endpoint comparisons passed.')

    phase_lemma(True)
    q=F('.098949')
    assert T(34,99)<q
    layer_check(q)
    low_deficit(q)
    mass=[centered(w)for w in range(8)]
    test(98,34,q,last,mass,err,shift=True)
    print('Additional endpoint (34,99) passed.')
    gaps=[(d,n) for d in range(1,38) for n in range(29*d//10+1,292*d//100+1)
          if d>20 and (n>3*d-3 or d>34)]
    assert gaps==[(d,3*d-2)for d in range(21,26)]+[(d,3*d-3)for d in range(35,38)]
    assert all(35*n>=102*d for d,n in gaps if d>=24)

if __name__=='__main__':
    endpoint_replay()
```

</details>

## 8. A lower bound for large populations

The next two sections can be checked independently of the finite search. Let $g$ be the number of unmarked labels, with $1\le g\le 2d$. Use binary logarithms except where $\ln$ is written. Put
$$
 p=.193532,\quad r=1-p,\quad a=-\log p,\quad b=-\log r,\quad
 k=\frac{1-b}{a-1},\quad \beta=1-k,\quad E(g)=2\log(2g+2)+28.
$$

**Claim.** Under the mathematical inputs from [Wu and Peng, v2.0.0](https://doi.org/10.5281/zenodo.25121706) (WP) identified below,
$$
 M(d,d+g)\ge\min\{d+g-1,\ \min(2d+\beta g,ad+bg)-E(g)\}.
$$
This gives a sufficient limiting ratio $1+1/k=2.985468198766784\ldots$. In particular,
$$
 M(d,3d)\ge (a+2b)d-2\log(4d+2)-28,\qquad
 a+2b=2.989977573710602\ldots .
$$

WP obtained a limiting ratio $2.984575189282555\ldots$ with a loss of order $\sqrt{d\log d}$ at $3d$. Our [earlier version, desk 20999](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/4a29712620500aa44a1ef59b3196d68c2f1ff91d/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) gave a logarithmic loss with coefficient 32 at WP's original price and used a separate argument for a small increase in the ratio. Here a single proof gives both improvements. The counting argument uses at most two components of any query, pays for the variation in conditional probabilities without partitioning them into narrow intervals, and chooses an exterior count near the mean excess. The adversary in Section 9 gives extra weight to isolated triples by choosing among five prices.

### Counting with prescribed excess

Retain [WP's marked components and auxiliary law](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L501-L848). A positive clause means that the indicated set is known to contain at least one mark. Here the word "component" refers to one of the following designated isolated components.

* Each of $t$ components of type $T$ consists of one positive triple.
* Each of $s$ components of type $S$ consists of a positive inner triple and three positive pairs, joining its positions to distinct outer positions.

Write $N=t+s$. Excess is the number of marks on these components beyond the compulsory $t+3s$. Each remaining label belongs to the exterior. Given a feasible exterior word $e$, the fixed total prescribes an excess $i(e)$ in the full integer interval $[0,2t+3s]$. At a fixed exterior weight let $B_{\rm ext}$ count the exterior words and $i$ denote their common required excess.

For $z=2^y=q/(1-q)$ use
$$
\begin{aligned}
 G_T(z)&=3+3z+z^2, &G_S(z)&=(2+z)^3-1,\\
 W_T(q)&=-\log(1-q/4)-(q-p)^2, &
 W_S(q)&=.2q(1-q)+.0014-(q-p)^2,\\
 f_A(y)&=\log G_A(z)+W_A(q),&
 F(y)&=tf_T(y)+sf_S(y),\\
 L_{t,s}(i)&=\inf_y(F(y)-iy).
\end{aligned}
$$
Let $m_A,M_A$ be the derivatives in $y$ of $\log G_A(2^y),f_A(y)$ and let $J=tM_T+sM_S$. With $v=q(1-q)$ and primes denoting differentiation in $q$,
$$
 m_T=\frac{3q-q^2}{3-3q+q^2},\qquad
 m_S=\frac{3q(2-q)^2}{7-9q+3q^2},\qquad
 u_A=(\ln2)W_A',\quad M_A=m_A+vu_A.
$$
The ordinary component law assigns each word probability $z^{\rm excess}/G_A(z)$. Its excess has mean $m_A$ and variance $v m_A'$ by differentiation. The checks below give $1.24\le M_A'\le10$, $0<m_A'$ and $vm_A'\le.75$. Also $M_A(0)=0$, $M_T(1)=2$, $M_S(1)=3$. Thus for $N>0$ the minimizing price is $q=J^{-1}(i)$, using limits at endpoints.

We prove the depth bound
$$
 \log B_{\rm ext}+L_{t,s}(i)-A(N), \qquad
 A(N)\le 21.5+2.15\max\{0,\ln(N/139)\} \quad(N>0). \tag{1}
$$
For $1\le N\le140$ we also have $A(N)\le.111N+5.45$. When $N=0$ exterior counting alone suffices. As in WP, use an auxiliary law $P$ on exterior words admitting completions. The strategy must solve the full family with its current clauses and total, even when we condition the auxiliary law. Write
$$
 \mathcal L=H(P)+\mathbb E L_{t,s}(i),\quad V=\operatorname{Var}i,\quad
 \Phi=\lambda V/N,\qquad \lambda=.07.
$$
Take $\Phi=0$ for $N=0$. The quantity propagated is $\mathcal L-\Phi$. Initialize $P$ uniformly at the specified exterior weight, so $\Phi=0$.

### Terminal estimates

At ordinary odds giving integer mean excess $i$, the rank probabilities are log-concave by [WP's interlacing lemma](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L366-L447). The log mass at the mean is at least the expected log mass, by piecewise linear interpolation and concavity. The entropy of the rank is at most
$$
 D_N=\tfrac12\log\big(18(.75N+1/12)\big).
$$
Indeed add independent uniform noise of length one, which preserves the discrete entropy as differential entropy, and apply the Gaussian variance bound with $2\pi\mathrm e<18$. Evaluating $F(y)-iy$ at these ordinary odds shows that the log number of completions is at least $L_{t,s}(i)-D_N$ less the sum of the bonuses at those odds. Uniform conditional completions therefore give a depth estimate by entropy, also at endpoints by limits.

For $N\le140$ terminate. Both bonuses are at most $.111$, so this loses at most $.111N+D_N<21$ for positive $N$. For $N>140$ privately disclose whether $q=J^{-1}(i)$ is at most $.035$, is at least $.80$, or is between them. For either outside class terminate. The ordinary price is then at most $.0505$ or at least $.75$, respectively, by the checks $M_A(.035)\le m_A(.0505)$ and $M_A(.80)\ge m_A(.75)$. On these two tails both bonuses are at most $-.001$, by concavity and the endpoint values and slopes. The loss there is at most $D_N-.001N$. Conditioning never increases expected $\Phi$. We account for the entropy of these disclosures below.

### Active splits

In the continuing class all prices are in $(.035,.80)$. Take a first splitting test of an optimal pruned tree. A test avoiding all designated components simply splits $P$, its entropy paid by the test. No new disclosure is needed at unchanged $N$. For a test meeting components use one of two rules, with $j$ the number released into the exterior.

1. **Require a hit.** If two or more components are touched, take one tested position in each of any two and require a hit on those two positions. Set $j=2$. If just one component is touched and at least two of its positions are tested, require a hit on the tested positions of that component. Do the same for one tested inner position of an $S$. Set $j=1$ in these single-component cases. Given $e$, use the ordinary product law at $q$ conditioned on this required hit, keeping the marginal law of $e$. This restriction forces the queried answer whatever the other tested labels do.
2. **Use both answers.** The only remaining cases touch one position of a $T$ or one outer position of an $S$, with any exterior positions. Release this component, so $j=1$. Given $e$, draw its word under the ordinary law at $q$ and split on the actual answer. On a miss contract one isolated positive pair. In an $S$ the tested outer position's mate is marked and the two other pairs are isolated, so one pair can be left uncontracted. As in [WP's spare construction](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L740-L817), replace the contracted pair in the auxiliary law by a fresh Bernoulli bit of probability $q$ of one.

Write $B$ for the removed excess after any replacement. A spare contributes its bit as excess. Write $J_{\rm rel},J_{\rm rem}$ for the released and remaining portions of $J$. The remaining excess is $i'=i-B$ and
$$
 |i'-J_{\rm rem}(q)|=|B-J_{\rm rel}(q)|\le 3j.
$$
Both distances from $J_{\rm rem}(q)$ to the endpoints are at least $1.24(N-j)\cdot.035>3j$, even for $N=141,j=2$. Thus every sampled word has a completion before and after the replacement, with a zero remaining. This also ensures that there are multiple candidates. For a required hit add only the selected positive clause to the exterior. The actual answer is then forced and untouched components stay isolated, even if tested. For the other tests a hit adds the tested clause and a miss substitutes the tested exterior zeros. When this miss releases a component, use the pair contraction of Section 2. The restricted height drops by at least one, or two for a contracted miss. Fixed positions are retained as constants for recovery of the old exterior word.

### Gain before curvature and variance

First evaluate the remaining transform at the old price. At fixed $e$, entropy of the released word plus mean removed excess times $y$ is $\sum_{\rm rel}\log G_A(z)$ under the ordinary law. Conditioning on a required hit adds the log probability of that hit. For an actual miss the isolated pair has weights $(1,1,z)$ conditionally on the other data, and the spare has weights $(1,z)$. With the extra test credited this gives
$$
 \delta(q)=1+\log(1+z)-\log(2+z)=-\log(1-q/2).
$$
Consequently the expected child $\mathcal L$ at the old price plus tests, less the old $\mathcal L$, has gain $G$ given by
$$
 \begin{aligned}
 G_{\rm required}&=1+\mathbb E\left[\log\Pr(\text{required hit}\mid e)-\sum_{\rm rel} W_A(q)\right],\\
 G_{\rm actual}&=1-H_2(x)+\mathbb E[I\delta(q)-W_A(q)] .
 \end{aligned} \tag{2}
$$
Here $I$ indicates an actual miss, $x=\mathbb EI$, and $H_2$ is binary entropy. The probability in the first formula is before conditioning. These identities follow by the entropy chain rule, subtracting the entropy of the answer only in the second case.

Put $R=\mathbb E(q-p)^2$ and $b_*(q)=-\log(1-q/4)$. Throughout the active interval,
$$
 W_T-W_S\ge (q/4+q^2/32)/.694-q(1-q)/5-.0014\ge.0045.
$$
With $\rho=1-q$ and $\nu=\rho/(1+\rho)$ let
$$
 n_1=\frac{\rho+\rho^2}{1+\rho+\rho^2},\qquad
 o=\frac{\nu}{1-\nu^3},\qquad
 l=\frac{\nu-\nu^3}{1-\nu^3}.
$$
These are the ordinary miss probabilities at a single $T$ position, at an outer $S$ position, and at an inner $S$ position, respectively. They follow by counting orientations, as in [WP, lines 610–628](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L610-L628). Here $o\le n_1\le2/3$. The miss probability for two $T$ positions is $\rho^2/(1+\rho+\rho^2)\le l$, and for two outer positions it is $\nu^2/(1-\nu^3)\le l$. Thus the required hit has probability at least $1-Q$ for $Q=l$ at $j=1$ or $Q=n_1^2$ at $j=2$, in particular at least $5/9$. The replay verifies
$$
 1+\log(1-Q)\ge j\left[b_*(q)-\tfrac12(q-p)^2+.08\right]
$$
using $\ln z\ge1-1/z$ at $z=2(1-Q)(1-q/4)^j$. Hence $G_{\rm required}\ge j(.5R+.08)$.

### Using the quadratic penalty in the bonuses

For an actual answer put $c=\operatorname{Cov}(i,I)$ and $x_p=(2-p)/(4-p)$. We claim
$$
 G_{\rm actual}\ge .5R+\frac{\delta'(p)}{J'(p)}c+.0045\,\mathbf{1}_{A=S}. \tag{3}
$$
Set $D(q)=(J(q)-J(p))/J'(p)$. The replay proves for both component types on the active interval
$$
 -.45\le\frac{M_A(q)-M_A(p)-M_A'(p)(q-p)}{M_A'(p)(q-p)^2}\le.75,\qquad
 1.24\le M_A'(p)\le1.75.
$$
Take continuous limits at $p$. These bounds pass to $J$ by positive averaging. Hence $|D(q)|\le1.46|q-p|$ and $V\le\mathbb E(i-J(p))^2\le(2.6N)^2 R$.

For $y=0,1$ we have
$$
 (b_*-y\delta)(q)-(b_*-y\delta)(p)
 \le (b_*'-y\delta')(p)D(q)+.25(q-p)^2.
$$
Indeed $b_*''/2\le.071$ and $\delta''/2\ge.18$. For $y=0$ the quadratic coefficient after changing $q-p$ to $D$ is at most $.071+.38\cdot.45$. For $y=1$ it is at most $.071-.18+.421\cdot.75$, using $0<\delta'(p)-b_*'(p)<.421$.

The tangent to $1-H_2$ at $x_p$ gives
$$
 1-H_2(x)\ge b_*(p)-x\delta(p)+2.88(x-x_p)^2
$$
by its second derivative. Use $b_*'(p)=x_p\delta'(p)$ and the preceding two bounds with $y=I$. In (2) the remaining first-order term, besides $\delta'(p)c/J'(p)$, is $\delta'(p)(x-x_p)\mathbb E D$. Together with $2.88(x-x_p)^2$ it costs at most $(.8\cdot1.46)^2 R/(4\cdot2.88)<.12R$. The unit coefficient of $(q-p)^2$ in $W_T$ therefore gives (3).

### Curvature and the variance change

For $q$ in the active interval let $D_j(q)$ be the minimum of $M_T'(w),M_S'(w)$ for $|w-q|\le 3j/(1.24(N-j))$. All these prices are interior. Write $L_{\rm rem}$ for the remaining transform. Its derivative in excess is the negative minimizing log odds, so the loss from using the old price in (2) is at most
$$
 \frac{(B-J_{\rm rel}(q))^2}{(\ln2)(N-j)D_j(q) v}\int_0^1\frac{1-z}{1-r_*z}\,dz. \tag{4}
$$
Here $r_*=1$ always works. For an actual answer use $r_*=.33$ at $T$ or $.50$ at $S$. In fact the price $w$ at fraction $z$ of the way in excess from $J_{\rm rem}(q)$ to $i'$ satisfies $|w-q|\le z|B-J_{\rm rel}|/(1.24(N-j))$. Since $\min(q,1-q)\ge.035$, we get $w(1-w)\ge(1-r_*z)v$ using $|B-J_{\rm rel}|\le2$ at a single $T$ and $\le3$ at a single $S$. Integrating the second derivative gives (4). The integral is at most $1/2+r_*/6+r_*^2/12+r_*^3/4$ by expanding the first three geometric terms and using $(1-z)/(1-r_*z)\le1$ on the remainder.

For a required hit, before conditioning on it,
$$
 \mathbb E[(B-J_{\rm rel})^2\mid e]\le v\sum_{\rm rel}(m_A'+2vu_A^2)\le2.1jvD_j(q).
$$
Use independence, $j\le2$ and the replay. Conditioning on the hit increases this upper bound by at most a factor $9/5$. Moreover $\mathbb E[B\mid e]$ after conditioning is increasing in $q$, since the retained words have probabilities proportional to powers of the odds. Thus $\operatorname{Cov}(i,B)\ge0$, and $\operatorname{Var} B\le9j^2/4$ by its range.

For an actual answer one pair on a miss changes its double-mark probability from $q/(2-q)$ to $q$, an increase $\Delta_1=v/(2-q)$. The other excess on that miss has mean $b_0=0$ for $T$ and $b_0=q/(2-q)$ for $S$, independently of this pair. Put $o_A=n_1$ or $o$ respectively. The miss probability given $e$ is zero or $o_A$. Thus
$$
 \frac{\mathbb E[(B-M_A(q))^2\mid e]}{v}
 \le m_A'+vu_A^2+\frac{o_A}{2-q}\max(0,1+2b_0-2M_A)
 \le C_A D_1(q),
$$
where $C_T=1.33$, $C_S=1.85$. The correction follows by subtracting the squared deviations with the last bit set to zero and one. The last inequality is checked on intervals.

Let $V'$ denote variance of the new excess under the new exterior law in a child. In both rules the cost of replacing the denominator $N$ by $N-j$ in $\Phi$ is
$$
 \frac{\lambda jV}{N(N-j)}\le .5j R
$$
by the bound on $V$ and $N\ge141$. For a required hit the rest of the variance increase and (4) cost at most
$$
 \frac{j}{N-j}\left(\frac{2.1\cdot9}{5\ln2}+\frac{9\lambda j}4\right)<.08j.
$$
Thus the gain in (2) covers both costs.

For an actual answer let $q_0=J^{-1}(\mathbb E i)$ and $c'=\operatorname{Cov}(B,I)$. We have $\mathbb E[B\mid e]=m_A(q)+\Pr(I=1\mid e)\Delta_1(q)$. The replay checks that $m_A$ and $m_A+\Delta_1$ increase. For each $e$ compare the right side at $q$ and $q_0$ keeping the conditional probability fixed. Multiply by $i-\mathbb Ei$ and average to obtain
$$
 \operatorname{Cov}(i,B)\ge\Delta_1(q_0)c.
$$
Total variance of $i-B$ now gives
$$
 \mathbb E V'\le V+\operatorname{Var}B-2\Delta_1(q_0)c-4(c-c')^2.
$$
The subtracted square uses $\operatorname{Var}I\le1/4$ and vanishes for a constant answer. Put $a_1=(N-1)\delta'(p)/J'(p)+2\lambda\Delta_1(q_0)$. Since $q(1-q)/(2-q)\le.172$ by completing the square, $0\le a_1\le.8/1.24+2\lambda\cdot.172<.67$. Combining with (3), the remaining variance cost involves
$$
 -a_1 c-4\lambda(c-c')^2\le .67|c'|+.67^2/(16\lambda).
$$
If $h=2$ for $T$ or $3$ for $S$, then $0\le B\le h$, $|c'|\le h/4$ and $\operatorname{Var}B\le h^2/4$. In all, the loss in $\mathcal L-\Phi$ after crediting tests is at most
$$
 \frac{1}{N-1}\left(\frac{C_A}{\ln2}\int_0^1\frac{1-z}{1-r_*z}\,dz+
 \lambda h^2/4+.67h/4+.67^2/(16\lambda)\right)
 -.0045\,\mathbf{1}_{A=S}\le\frac{2.15}{N}.
$$

### Summing along the tree

Each release costs at most $2.15j/N\le 2.15\ln(N/(N-j))$. Along any branch with a release the last remaining count is at least 139. The entropy of the private disclosures must also be paid. At each decreasing $N>140$ record zero for continuation or a skipped index, and one of two signs for a terminal tail. A disclosure is made at most once per index. Histories reaching it determine all earlier flags, and skipping that index is known on skipped histories. Hence the expected sum of the disclosure entropies is at most the entropy of this flag sequence by the chain rule. Equivalently, at a reached index we may bound the entropy plus expected remaining loss by the log of the sum of two to the powers of the three remaining loss bounds.

There is at most one nonzero flag. For the all-zero sequence the terminal cost is at most 21. For a tail at $N$ the cost is at most $D_N-.001N$. Using $H(F)+\mathbb E c(F)\le\log\sum_f2^{c(f)}$ for a discrete flag sequence $F$, the total of the disclosure and terminal costs is bounded by
$$
 \log\left(2^{21}+8\sum_{N\ge1}\sqrt N\,2^{-.001N}\right)<21.5.
$$
Indeed $2^{D_N}\le4\sqrt N$. With $x=2^{-.001}$ the sum is at most $(1-x)^{-3/2}<1500^{3/2}$ by Cauchy–Schwarz. This also follows by backward induction at each disclosure after setting aside the release bound. The auxiliary recursion terminates because a release decreases $N$ and a split at unchanged $N$ decreases available height. Initially the variance penalty vanishes and finally it is nonnegative, proving (1).

### Counting at the shifted layer

Take the counting state of Section 9 on $m_0=d+g\le m$ remaining labels, where $m$ is the starting size. Let $\pi_j$ be the law of the total under Bernoulli $p$ labels conditioned on hitting the clauses $\mathcal H$, with least mode $j_0$. Write
$$
 \mu=tm_T(p)+sm_S(p),\qquad \Delta=J(p)-\mu.
$$
Section 9 gives $0\le d-j_0\le\Delta\le.05N$, $j_0+\Delta-d\le2$ and $b_2\le4$ isolated pairs. With its product estimate (F) we claim a depth lower bound
$$
 ad+bg-\Gamma_U(\mathcal H)-\Lambda(m),\qquad
 \Lambda(m)=2L_m+24.9,\qquad L_m=\log(m+1). \tag{5}
$$

First the variance of the total is at most $m_0/4$. Given the bit at one position, changing it from one to zero adds up to two shortened clauses on the rest. These are nonempty and can be added successively within the degree bound. The first ratio in [WP's interlacing lemma](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L367-L452) makes each addition stochastically increase the remaining count. Thus the covariance of each bit with the total is at most its own variance. Sum over the bits. For any integer law with peak mass $M$ and variance $V_0$, adding independent uniform noise of length one gives density at most $M$. Its variance is at least $1/(12M^2)$ by integrating $2x(1-2Mx)_+$ about the mean for $x\ge0$. Therefore
$$
 \pi_{j_0}\ge1/\sqrt{3m_0+1},\qquad -\log\pi_{j_0}\le .5L_m+.8.
$$

For $N\le80$ use [WP's mode bound and extension count](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1308-L1340). A hitting set of size $j>.8m_0$ has at least $3j-2m_0$ removable ones, since each indispensable one uses a distinct witness clause containing a zero and every zero occurs at most twice. Comparing deletions with extensions gives $\pi_j/\pi_{j-1}\le p(m_0-j+1)/(r(3j-2m_0))<1$ at those feasible ranks. Thus $j_0\le.8m_0$ and $d\le.8m_0+.05N<.82m_0$ since $3N\le m_0$. Upward closure gives $\pi_{j+1}/\pi_j\ge(p/r)(m_0-j)/(j+1)\ge.18p/r>1/25$ from $j_0$ to $d$. There are at most four steps. The log count $ad+bg+\log Z_p(\mathcal H)+\log\pi_d$ suffices for (5) by (F), as each dropped bonus is at most $.075$ and
$$
 .5L_m+.8+4\log25+80\cdot.075+.64\le\Lambda(m).
$$

For $N\ge81$ write $P_i$ for the law of the excess, independent of the exterior count with law $T_\ell$. Let $h_0=t+3s$. We have
$$
 \pi_j=\sum_i P_i T_{j-h_0-i}.
$$
The law $P$ is log-concave by interlacing, has mean $\mu$, and has variance $V_0\le.305N$ by the checks at $p$. For a mode $r_0$, the peak bound above gives $1/P_{r_0}\le\sqrt{1+12V_0}<1.92\sqrt N$. Also $|r_0-\mu|\le\sqrt{3V_0}<\sqrt N$. To see this, split the histogram into horizontal strips. Each is uniform on an integer interval containing $r_0$. For endpoints $L$ apart the distance to that interval's mean is at most $L/2$ while its variance is $L(L+2)/12$. Apply Jensen and total variance.

Let $i_+=\lceil\mu+1.5\sqrt N\rceil$, $i_-=\lfloor\mu-1.5\sqrt N\rfloor$, using zero masses outside the support. For $h=i_+-r_0$ and $i\ge i_+$,
$$
 P_i\le(P_{i_+}/P_{r_0})P_{i-h}
$$
by log-concavity. Sum against $T_{j_0-h_0-i}$ to bound this tail of the convolution by $(P_{i_+}/P_{r_0})\pi_{j_0-h}\le(P_{i_+}/P_{r_0})\pi_{j_0}$. Reflect for the other tail. Moving either endpoint $z$ integer steps towards the mode for $0\le z<.5\sqrt N$ can only increase its mass. Hence
$$
 \begin{aligned}
 V_0&\ge(P_{i_+}+P_{i_-})\sum_{0\le z<.5\sqrt N}(1.5\sqrt N-z)^2\\
 &\ge(P_{i_+}+P_{i_-})N^{3/2}(1.5^3-1)/3
 \end{aligned}
$$
by integration. Thus $(P_{i_+}+P_{i_-})/P_{r_0}\le.305\cdot1.92\cdot3/(1.5^3-1)<.75$. Since $\sum_i P_i=1$, some $i_0$ with $|i_0-\mu|<1.5\sqrt N$ and $P_{i_0}>0$ satisfies
$$
 T_{\ell}\ge.25\pi_{j_0},\qquad \ell=j_0-h_0-i_0.
$$
This uses the **exterior marginal** directly, saving the cost of specifying an individual excess.

Keep $\ell$ and replace $i_0$ by $i=i_0+d-j_0$. This is feasible since $\mu<N$ and $0\le i<N+1.5\sqrt N+.05N<2N$. The overshoot gives $|i-J(p)|\le1.5\sqrt N+2$. For $y(q)=\log(q/(1-q))$ and $y_p=y(p)$, write $D_2(u\Vert p)=u\log(u/p)+(1-u)\log((1-u)/r)$. Integrating the derivative of the transform gives
$$
 \begin{aligned}
 F(y_p)-iy_p-L_{t,s}(i)
 &=\int_{J(p)}^i [y(J^{-1}(z))-y_p]\,dz\\
 &\le 1.24N D_2\left(p+\frac{i-J(p)}{1.24N}\,\Big\Vert\,p\right).
 \end{aligned}
$$
Indeed $J'\ge1.24N$ lets us replace the inverse by $p+(z-J(p))/(1.24N)$, increasing the absolute integrand on either side. The following bounds satisfy $1.5+2/\sqrt N\le Y$, $Y/(1.24\sqrt N)\le X$, $0<p-X<p+X<1/2$ and $D_2(p-X\Vert p)\le KX^2$.

| $N$ | $Y$ | $X$ | $K$ |
|---|---:|---:|---:|
| 81 to 110 | 1.723 | .155 | 6.42 |
| 111 to 129 | 1.690 | .130 | 5.92 |
| 130 to 139 | 1.676 | .120 | 5.76 |
| 140 and up | 1.670 | .115 | 5.68 |

Since the second derivative of $D_2(u\Vert p)$ is $1/((\ln2)u(1-u))$, decreasing for $u<1/2$, integrating twice gives $D_2(p+x\Vert p)\le K x^2$ for $|x|\le X$. The cost above is at most $KY^2/1.24$.

For the chosen exterior count, [WP's counting identity](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1370-L1389) reads
$$
 \log B_{\rm ext}+F(y_p)-iy_p
 =ad+bg+\log Z_p(\mathcal H)+tW_T(p)+sW_S(p)+\log T_\ell .
$$
It follows by factoring the probability of hitting the clauses over the exterior and the components, using $d=\ell+h_0+i$. Apply (1) and (F). With $.8+2+.64=3.44$, the total loss is at most
$$
 .5L_m+3.44+A(N)+KY^2/1.24\le\Lambda(m).
$$
For the first three rows check the last inequality using $.111N_{\rm hi}+5.5$ for $A(N)$ and $3N_{\rm lo}+1$ for $m+1$. For the last use $21.5+2.15\ln(N/139)$ and $417(N/139)$, with $2.15\ln2<1.5$. This proves (5).

### Arithmetic for Section 8

The accompanying program uses exact rational intervals. It checks global derivative and bonus bounds on 2,048 intervals, using $-\ln(1-x)\le x+x^2/(2(1-x))$ for $x=q/4$ and $.693<\ln2<.694$. The two bonuses are concave by differentiation, increasing at $.0505$ and decreasing at $.75$. For the 765 active intervals of width $.001$, it also bounds the intermediate derivatives in (4) by taking the smallest lower bound on every grid cell intersecting the expanded interval. The secant check cancels $(q-p)^2$ algebraically. For example, if $m=f/g$ and subscripts 1 and 2 denote the derivative at $p$ and second divided difference about $p$, respectively, then $m_2=(f_2-m(p)g_2-m_1(g_1+(q-p)g_2))/g(q)$. The entropy table uses the first 50 odd powers in the expansion of $\ln x$ in $(x-1)/(x+1)$ with a geometric remainder bound.

## 9. The price of an isolated triple

Here we prove the structural part of the lower bound. Throughout this section $\log$ has base two. Write
$$
 p=.193532,\quad r=1-p,\quad a=-\log p,\quad b=-\log r,\quad
 U=a-1,\quad\alpha=a-2,\quad k=(1-b)/U,\quad\beta=1-k.
$$
At this price the following are strict rational enclosures.
$$
 \begin{aligned}
 2.985468198766784 &< 1+1/k < 2.985468198766785,\\
 2.989977573710602 &< a+2b < 2.989977573710603.
 \end{aligned}
$$

The issue is that a positive triple on three fresh labels costs slightly more than one unit in the probability estimate. We start using the upper responses of [Wu and Peng (WP)](https://doi.org/10.5281/zenodo.25121706) slightly below slope one. At sufficiently high slopes we can answer a test of three fresh labels negatively. This leaves an interval on which to increase the charge for an isolated triple. The product estimate also needs a small extra charge for two triples joined by a path of length three. We distribute the cost over several configurations that precede this path under successive restrictions.

### States and the counting stop

Let $\mathcal H$ be a multiset of positive clauses, each a subset of the remaining $d+g$ labels. Candidates are all sets of exactly $d$ defective labels meeting every clause. A good label has bit zero, a defective one bit one. Degrees count incidences with repetitions. During the construction of the counting state the maximum degree is at most two. Write $Z_p(\mathcal H)$ for the probability of satisfying the clauses under independent Bernoulli $p$ labels, and $j(\mathcal H)$ for the least mode of the total number of defectives conditional on satisfying them. The [interlacing lemma of WP](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L367-L452) applies to arbitrary clause sizes at this degree bound. Adding a clause increases the mode by at most one. Removing a clause or a free label cannot increase it.

Mark the $t$ isolated positive triples and the $s$ isolated stars, each star comprising a triple with one pair from each position to a distinct outside label. Let $b_2$ count isolated pairs. Recompute these counts after each elementary step. We use the stop
$$
 0\le d-j(\mathcal H)\le\Delta,\qquad
 \Delta=t\,\frac{pr}{4-p}+s(\ln2)pr\,\frac{1-2p}{5}.
$$
Both coefficients are in $(0,.05)$. At a first stop we will have $j(\mathcal H)+\Delta-d\le2$ and $b_2\le4$. The product estimate below uses only the central bonuses
$$
 W_T(p)=-\log(1-p/4),\qquad W_S(p)=pr/5+.0014.
$$

### Clauses and charges

Maintain pairs, triples and the four-clauses specified below. Let $e$ count all clauses. A position in at least one clause is occupied. In the multigraph of pair clauses, a nonempty path has two ends and its length is its edge count. Two equal edges form a cycle. An end incident to a triple is an arm of that triple. Other ends are free ends. A label in no clause is a free position. Two arms of one triple on the same path form a return.

Use [WP's charge $R$](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L855-L902) with parameters
$$
 \sigma=.2615,\qquad \ell=.02712,\qquad \gamma=.295,\qquad \chi=.10.
$$
For clarity, its contributions before our additions are as follows.

* Count $1/2$ per free end and one per cycle.
* A triple with three arms contributes $\sigma$ for three distinct paths all of length one, and $\ell$ otherwise. A triple with exactly two arms forming a return contributes $\chi$ for length two and $\ell$ for every other length.
* Count $\gamma$ per unordered pair of neighboring triples, meaning triples sharing one position whose four remaining positions are arms.

To $R$ add the following four charges. A short arm means a path of length one. A private position of a triple has degree one. A terminal triple, denoted by $A$ or $B$, has two short arms on distinct paths. Its third position is specified in each row. A middle triple, denoted by $M$ or $M'$, has the listed incidences and all remaining positions private. In the table $-$ means a shared position of two triples, and $[i]$ a pair path of length $i$ connecting them. All triples in a row are distinct.

| Row | Configuration | Additional charge |
|---|---|---:|
| 0 | $A\ [3]\ B$ | $c_0=.0094$ |
| 1 | $A-M\ [2]\ B$ | $c_1=.00675$ |
| 2 | $A-M\ [1]\ M'-B$ | $c_2=.00410$ |
| 3 | $A-M$ | $c_3=.00205$ |

In row 0 or 1 the indicated long arm and the two short arms at either three-armed terminal must be three distinct paths. In row 3 the two unspecified positions of $M$ are private. The far ends of the terminals' short arms are unrestricted, including paths to other triples. Count each occurrence just once, identifying reversal when appropriate.

These configurations are disjoint in their triples. A terminal has exactly two short arms and the remaining position determines where to look next. A middle triple has either a unique shared position and two private positions, or a unique shared position, a unique arm and a private position. The shared position leads to its terminal and the arm, if present, determines the rest of the row. No triple in a row has a neighboring or return charge. The terminals on long arms have individual charge $\ell$. In particular the individual payment at any triple, including any incident additional charge in full, is below $.4$ even when a neighboring and return payment are both present. Consequently $0\le R\le e-t$ as in WP, since ends and cycles use at most one unit per pair, and isolated triples contribute nothing.

A four-clause may be isolated or share one position with one triple, with all other positions private. Each triple meets at most one four-clause. Before a query any such attached four-clause must meet a terminal with two short arms on distinct paths. If this is no longer so, replace the four-clause by a positive triple containing the shared position before the next query, checking the stopping rule after each replacement. This leaves all charges unchanged. The new triple has two private positions and a shared position, and row 3 is excluded by the condition triggering replacement. The four-clause itself never supplies an arm or a triple for any charge.

### Prices

Set
$$
 w=.99275,\quad h=1.3237,\quad H=1.333,\quad \tau=.000999,\qquad
 X=d-kg,\quad A_u=1+u,\quad B_u=1-ku .
$$
For $0\le u\le w$ set $\Gamma_u=ue$. On $w\le u\le U$ put
$$
 \lambda=\frac{u-w}{U-w},\qquad q=w+(1-w)\lambda,\qquad
 z=u-q=\alpha\lambda,\qquad \eta=\tau\lambda,\qquad
 \Gamma_u=q e+zR+\eta t.
$$
Here $q$ and $z$ denote local price coefficients. An isolated pair contributes $u$ at every price. By the [isolated-pair lemma of WP](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L322-L363) its contraction removes one defective, leaves a free label, earns one test and drops $A_ud+B_ug-\Gamma_u$ by exactly one. At the top price $\Gamma_U=e+\alpha R+\tau t$.

As in WP let $\Delta d=d-d'$, $\Delta g=g-g'$, while $\Delta e,\Delta R,\Delta t$ denote the new values minus the old. At an upper price the drop under a restriction is
$$
 A_u\Delta d+B_u\Delta g+q\Delta e+z\Delta R+\eta\Delta t . \tag{A}
$$
The price replay gives the following bounds on the upper interval.
$$
 \begin{aligned}
 1-q+z(3-\gamma)&\le1,&
 1-q+z(5/2+\sigma-2\ell)&\le1,\\
 1-q+z(2+2\sigma)+4\eta&\le1,&
 1-q+B_u+3z/2+4\eta&\le1,\\
 B_u+\max(z,\eta)&\le1,& z(3/2+c_0)+\eta&\le1,\\
 2B_u+z(1+\ell)&\le1,&
 2B_u+z+\eta&\le1,\qquad 2B_u+2\eta\le1 .
 \end{aligned} \tag{B}
$$
These are affine endpoint checks after expanding the maximum. The price replay uses $q=w$ and $z=\eta=0$ at $w$, and $q=1$, $z=\alpha$, $\eta=\tau$ at $U$. Also $c_2=2c_3$ and for $\xi=\max(c_0-c_1,c_1-c_2)=.00265$ one has $z\xi\le\eta$. In particular $zc_3\le\eta$. For two special types of three-position query we use
$$
 \begin{aligned}
 q+\eta&\le1 &&(w\le u\le h),&
 3B_u&\le1 &&(h\le u\le U),\\
 q+zc_3&\le1 &&(w\le u\le H),&
 3B_u+z\ell&\le1 &&(H\le u\le U).
 \end{aligned} \tag{C}
$$

### Effects on the path charges

We give the details that change [WP's cut, shrink and join argument](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L917-L1048). Turning an attached end into a free end does not change its path length. At a surviving triple at the other end this alone creates no new row. This is the reason for allowing arbitrary far ends on the two short paths of each terminal.

**Cutting two clauses at a tested degree-two position.** Fix the position defective. The cost is $1-q+z(1+\Delta R)+\eta\Delta t$. Always $\Delta t\le4$. Two pairs or triples have at most four other positions in total. In the case of an attached four-clause and a triple the three other positions of the four-clause are private, leaving only the other two positions of the triple. Deleting a triple exposes at most half a unit per arm. At any remaining position a surviving triple losing its shared incidence can gain at most $c_0$ in a newly completed row. No new neighboring or individual arm payment is made merely for losing a shared incidence.

Cutting a pair path can contribute a free end and shorten the far arm of each surviving piece. The gain at that far end beyond the free end is at most $\sigma$. Indeed a shortened arm with a new row has individual and row charges at most $\ell+c_0$. A shortened arm terminating in the new free end cannot create a return. Losing an arm altogether can gain at most $\chi$ from the two remaining arms or a row charge at most $c_0$, with no new free end at that triple. The position losing the arm is private, so no new neighboring charge is possible there. A broken cycle loses its unit.

* For two triples with four other arms the old neighboring payment disappears. Thus $\Delta R\le2-\gamma$ and $\Delta t\le0$. Otherwise $\Delta R\le3/2+c_0$, since each position lacking an arm contributes at most $c_0$ instead of $1/2$.
* For a pair and a triple, if the other two triple positions are both arms and the far end of a surviving shortened path newly earns $\sigma$, both the deleted and far triples previously had three arms and each paid at least $\ell$. Then $\Delta R\le3/2+\sigma-2\ell$, and $\Delta t\le0$ since the other two positions were arms and the shortened piece persists. With fewer than two other arms the total gain is at most $1+c_0+\sigma$. With two but no new $\sigma$ it is at most $3/2+\max(\chi,\ell+c_0)$, below $3/2+\sigma-2\ell$. In the latter case $\Delta t>0$ requires removal of the last attachment of another triple. This leaves no surviving shortened piece, and the gain is at most $1+\chi$.
* Two pairs give $\Delta R\le1+2\sigma$. A triple and a four-clause give at most one, by their incidence rule.

These cases are covered by the first three bounds of (B).

**Shrinking a triple.** Setting a degree-one position good replaces a triple with the pair of remaining positions. No new private position of a surviving triple results. In particular no triple becomes isolated. We have $\Delta R\le1$, and
$$
 \Delta R\le 1-\xi\quad\text{if the shrunk triple was not isolated}. \tag{D}
$$
After the preliminary replacements prescribed above a triple sharing with a four-clause has no degree-one position. For a shrink, an endpoint formerly in no pair either becomes a free end or makes an arm of a surviving triple. The latter gains at most $.4$ including any row, neighboring or return payment. Two new free ends require the shrunk triple to have been isolated. If a path is extended, there can be no shortening at its far end. Any new return or row using that extension is covered at its newly attached end. An extension ending freely creates neither a return nor a new row. Closing a path gains the cycle unit but loses the old return payment of at least $\ell$.

Joining two distinct paths can create a return of length at least three, costing at most $\ell$. It could instead complete row 0. Both old paths then had length one and the far triples had three distinct short arms each. Each falls from $\sigma$ to $\ell$, more than paying $c_0$. Thus a join of two distinct paths still gains at most $\ell$. In these arguments any newly formed row must use the new path, either as a short arm or as the indicated connecting path. No surviving triple gains a shared position or a private position.

**Adding a pair or triple.** When adding a pair at degree-one or free positions with at least one already in a pair, $\Delta R\le0$. Each used free end pays back half a unit, covering an extension to a free position or an arm with possible additional payment at a triple. Joining two paths can create a return or a row, covered by the two released halves. Closing a path uses them for the cycle payment.

When adding a triple at positions of degree at most one, each new arm uses an old free end, covering all new payments if there is an arm. All path lengths stay the same. Any new row must involve the new triple, since no old triple gains a private position and all new sharing involves that triple. If the new triple has no arms, only row 3 can give an increase. This requires one position on a triple with two short arms on distinct paths, and two free positions.

### Two positions on distinct triples

Suppose the tested positions have degree one on distinct triples. Add the pair if $\Delta R\le0$. Its cost is then at most $q$. Otherwise make both positions good. We check that they can be taken in an order for which
$$
 z\Delta R+\eta\Delta t\le z(1+\ell). \tag{E}
$$
There is no net change in clause count. We first give the orders when the proposed pair would complete three distinct arms at a triple, or create neighboring triples, as in WP.

1. For three distinct arms shrink that triple first. This joins distinct paths and gains at most $\ell$.
2. For a new neighboring pair with one member already two-armed, first shrink the tested triple with one arm and a position shared with that member. The latter gets a third arm of length at least two. Its ordinary individual gain is at most $\ell$. If this extension also creates row 0, the pre-existing configuration was row 1. Indeed the shared position and one-armed triple just eliminated accounted for one step in the length-three path, and the tested position was private. If the new arm is the length-two connector in row 1, the pre-existing configuration was row 2 by the same reasoning. These are the only possible new rows since the new arm is a third arm and has length at least two. Thus the total gain is at most $\ell+\xi$.
3. If both members would become neighbors of each other simultaneously, they already share a position and each has one old arm. The two shrinks join those arms through the shared position by two new edges. A cycle gains at most one, a return at the far ends gains at most $\ell$, and any intermediate payment disappears. If the result is a path, its length is at least four, so no new row uses it. This proves (E) in this case.

Here are the additional triggers for a positive $\Delta R$. The newly inserted pair can only be a length-one edge between the two tested triples. If a new row uses it at a three-armed terminal, case 1 applies. If the edge is the middle edge in row 2, then before insertion each side was row 3, since each middle triple had a second private position in place of the connecting edge. The two lost charges pay $c_2$ exactly, so this gives no net increase. In the remaining case a new row uses the edge to give a terminal $A$ its second short arm while $A$ shares a position with a middle triple $M$. Shrink $A$ first. This extends its previous one-edge arm through the shared position to $M$. The latter has at most one other arm and at least one private position after the shrink. If it already had an arm, that arm went to the other terminal or the other middle triple, so it did not belong to the extended path. No return or neighboring payment arises. The new length-two path cannot give a row because its $M$ end now has no shared position and fewer than three arms. Thus this first shrink has gain at most zero. This also covers simultaneous triggers by choosing any such terminal.

For any of the ordered first shrinks the second gains at most $1-\xi$ by (D) unless its triple is isolated. In that exception $\Delta t\le-1$ across the two steps because the first shrink cannot newly isolate a triple. Then $\eta$ pays $\xi z$. This proves (E), and (B) gives cost at most one.

### Completing the replies

Suppose $g\ge4$, $d>j(\mathcal H)$ with $\mathcal H$ the current family of clauses, and no pending isolated pair. Perform any preliminary four-to-three replacements specified above before choosing a new query, checking for a counting stop after each one. On $[0,w]$ use WP's lower response. If possible fix a tested position in an old clause defective, including a four-clause. Otherwise set a free singleton good or impose the positive pair on two tested free positions. Each costs at most one throughout the lower interval.

On the upper interval first handle any tested position of degree two by the cut above. For the remaining tests first suppose that no four-clause is met.

* Set a free singleton or a singleton in a triple good, at cost at most $B_u+z$. In a pair set the singleton good and its mate defective. Since the pair was not isolated its mate belongs to a second clause. Both clauses disappear. The old free end pays back half. Deleting a triple exposes at most one unit at its two other positions, and shortening a pair path exposes at most $1/2+\sigma$. Thus $\Delta R\le1/2$, $\Delta t\le4$ and the fourth bound of (B) applies.
* For two free positions or one free and one in a triple, make both good at cost at most $2B_u+z$. For two positions of one triple impose their positive pair and discard the triple. The resulting isolated pair and the discarded third position give $\Delta R\le3/2+c_0$ and $\Delta t\le1$. Otherwise, if a tested position belongs to a pair add the tested pair at cost at most $q$. For distinct triples use (E).
* With at least three positions, at least two occupied, impose a positive triple using at least two occupied positions. This costs at most $q$ since no isolated triple or new bare middle triple of row 3 appears. With exactly one occupied position we can also impose a positive triple using that position unless it is the third position on a triple $A$ with two short arms on distinct paths.
* For four or more free positions impose an isolated positive four-clause. For an all-free triple impose a positive triple on $[w,h]$ or answer negatively on $[h,U]$, as in (C).
* In the remaining case there is one occupied position on $A$ as just described, with two or more free positions. With three or more free positions impose a four-clause using that position and three free positions. This is the permitted attached four-clause, at cost $q$. With two free positions impose a positive triple on $[w,H]$, creating row 3, or answer negatively on $[H,U]$. On a negative the shrink joins two distinct paths, gaining at most $\ell$ in $R$ and never increasing $t$. The second line of (C) applies.

When four-clauses are met and there is no tested degree-two position, all their tested positions are private. Use these rules.

* On a singleton set the position good and shrink the four-clause to a triple. The increase is at most $\eta$ for an isolated triple or $zc_3\le\eta$ for row 3 in the attached case. For two positions in the same four-clause impose the positive pair and discard that clause, costing $z$. At a formerly attached terminal the two short arms remain but the third position is now private.
* For a pair meeting two four-clauses or a four-clause and a free position, make both positions good at cost at most $2B_u+2\eta$. For a four-clause and a triple, first shrink the four-clause as in the singleton case and then shrink the triple, at total cost at most $2B_u+z+\eta$.
* For the remaining pair case and for larger queries we use a different preliminary restriction. For a selected isolated four-clause choose a positive triple containing the selected positions in it. For an attached four-clause use its three private positions as a positive triple, leaving its former terminal with two short arms and a private position. Each restriction gives one isolated triple, no other new payment and no new private position except possibly the one at that terminal, which cannot become a middle triple.
* For a four-clause and a pair position perform that restriction and add the tested pair. The new triple is no longer isolated, so the net cost is at most $q$ by the pair join. For a larger query select three tested positions including one in a four-clause. Perform the preliminary restriction on every four-clause meeting the selected positions, then impose the selected positive triple. Every replacement triple is nonisolated at the end. The added triple meets at least one replacement with no arms, so cannot give row 3 without also having an arm or another shared position. The triple join bound applies and the net cost is at most $q$. Keep both occurrences if two clauses coincide.

These rules preserve the stipulated incidences. In an attached four-clause its shared triple has all three positions of degree two before the query, so that triple cannot itself be shrunk or replaced by any degree-one rule. If this triple is deleted, the four-clause is either also deleted or becomes isolated. If it survives but the two short arms change, apply the zero-cost preliminary restriction before another query. This allows a stop at an intermediate family where a four-clause still meets just one triple at an arbitrary single position.

### Feasibility of the replies

Use the stopping rule before every reply and contraction, between separate shrinks and after each four-to-three restriction. A restriction deleting clauses, deleting fixed bits and then adding a clause can increase the mode by at most one. More precisely, the decrease in $d-j(\mathcal H)$ is at most the number of defectives fixed plus the number of new clauses, by deleting affected clauses before removing the now free bits. This sum is at most one in each elementary step. This includes the three-good reply with a shrink, which replaces just one clause. A contraction removes a pair and one defective and adds no clause. Starting at a positive integer gap, we cannot jump below zero. At least one good remains since a reply starts with $g\ge4$ and removes at most three goods. The exact family thus remains nonempty by upward closure. All restrictions lift to candidates of the old family.

If counting interrupts the preliminary restrictions within a query, at most three charges $\eta$ have accumulated, hence at most one unpaid unit. A stop after the first of two shrinks also costs at most one, by the single-shrink bounds. Such a stop is a restriction of the original family, so no answer to the current test is needed. Otherwise the completed reply forces its stated answer and earns one test. The extra four-to-three replacements performed before a new query have zero cost.

At most nine positions belong to the changed clauses of any one elementary step, counting both old and new clauses. Every newly isolated marked component must contain such a position. They are disjoint, so $\Delta$ increases by at most $9\cdot.05$. At the empty start $\Delta=0$, proving the stated overshoot bound at a first visit. Also a cut deleting two triples can expose at most four isolated pairs. A mixed cut exposes at most two at the triple and one on the shortened path. Cutting two pairs, shrinking twice or replacing one clause by a pair can expose at most two. A four-clause has no incident pair, and adding a clause can create at most its own isolated pair. No other step increases this maximum. All pending pairs are contracted before a new query unless counting has begun.

### Product estimate at the new price

For every maintained family, including the intermediate families allowed at a stop, we claim
$$
 \log Z_p(\mathcal H)+\Gamma_U(\mathcal H)+tW_T(p)+sW_S(p)+.16b_2\ge0. \tag{F}
$$
We give the details of the changes to [WP's product comparison](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1078-L1277). Normalize the probability by a factor of two per clause, accounting for $e$ in $\Gamma_U$. The normalized probability $V_i$ for a path of length $i$ satisfies
$$
 V_0=1,\qquad V_1=2(1-r^2),\qquad V_i=2pV_{i-1}+4prV_{i-2}\quad(i\ge2)
$$
by conditioning on its first bit. For the zero probability at an exposed end, extending by one independent bit and imposing the new pair sends $x$ to
$$
 D_p(x)=\frac{r(1-x)}{1-rx},\qquad v=D_p(r)=\frac{r}{1+r}.
$$
Powers of $D_p$ denote iterates.

An isolated pair has $R=1$ and $\log V_1+\alpha+.16>0$. An isolated triple satisfies
$$
 -\log[2(1-r^3)]-W_T(p)<.000995<\tau.
$$
An isolated star has normalized probability $2V_1^3(1-v^3)$, excluding the all-outer choice, and $R=3/2+\sigma$. The replay checks (F) with $W_S(p)$.

The only additional row payment used here is $c_0$ for an isolated component $C$ in row 0 whose four short paths are pendants to free ends. First impose the four pendant pairs and the joining path. Before the first triple is imposed the zero probability at its joining endpoint is $x_0$. With that triple imposed, the corresponding probability at the other end is $x_1$, where
$$
 x_0=D_p^3(r),\qquad x_1=D_p^3\left(\frac{r(1-v^2)}{p+r(1-v^2)}\right).
$$
Indeed the two pendant positions at the first triple have probability $1-v^2$ of containing at least one defective before imposing the triple. Starting at this triple with its constraint included and then extending the path gives the second formula. The normalized probability is therefore
$$
 Z_C=4V_1^4 V_3 (1-v^2x_0)(1-v^2x_1).
$$
The replay also counts all $2^{12}$ words directly and gets the same value. For weights six through twelve the counts are $33,136,204,150,59,12,1$, with no word at smaller weights. We have $\log Z_C+\alpha(2+2\ell+c_0)>0$.

Remove the independent components just treated. Discard all other row and neighboring payments. Splitting a shared position into independent copies, one at each occurrence, lowers or preserves the probability of satisfying all clauses. Conditional on the other bits, the difference at the two affected clauses is $pr$ times the product of their nonnegative increments when that position changes from zero to one. Split each position shared between a four-clause and a triple. Each split produces an isolated four-clause and can create at most one newly isolated triple. The four-clause pays for this triple even without an isolated-triple charge or bonus, since
$$
 2(1-r^4)>1,\qquad 2(1-r^4)\,2(1-r^3)>1.
$$
No path attachment changes and no new three-armed triple is made, so no new isolated star or $C$ appears. In the actual counting family the four-clauses stay in the exterior. Splitting serves only the product comparison.

For the remaining shared triple positions keep an inclusion-minimal set of sharing edges covering the triples without arms. Split the other shared positions. Each retained edge has an armless endpoint meeting no other retained edge, by minimality. Thus each component of retained edges is a star with armless leaves. Designate one armless end as leaf in the single-edge case. Impose pair paths first, then these leaves, then the remaining main triples. The main triples have disjoint position sets. Each leaf contributes $2(1-r^3)$, leaving zero probability $n_1=(r+r^2)/(1+r+r^2)$ at the position shared with the center. All path ends and individual triple payments are preserved. The recurrence and $2p+4pr>1$, $V_4>V_5$ show that $V_i\ge V_5$ for $i\ge4$. Pure paths of length at least two have $V_i>4p=2^{-\alpha}$, which suffices with the two free ends. Cycles have the same unit payment and splitting one vertex reduces them to such paths.

Impose first the main triples with two one-edge pendants and a third arm of length three. Call these triples early and break ties arbitrarily. In the following table $f$ is a lower factor assigned to a position and $q'$ an upper bound on its conditional zero probability. The earlier and later positions refer to the order of imposing the main triples. A three-edge path with a free end uses the earlier role for its attached position.

| Code | Position | $f$ | $q'$ |
|---|---|---:|---:|
| 0 | Neither path nor retained leaf | 1 | .806468 |
| N | Retained armless leaf | .950961 | .592977 |
| P | One edge to a free end | .794706 | .446434 |
| B | One edge between triples, earlier | .813482 | .446434 |
| E | One edge between triples, later | .859537 | .629096 |
| 2 | Length two | .946018 | .697590 |
| 3 | Length three, earlier and non-early | .877926 | .557557 |
| 4 | Length three, opposite code 3 | .891797 | .620779 |
| I | Length three, earlier and early | .889852 | .557557 |
| J | Length three, opposite code I | .879845 | .571449 |
| 5 | Length at least four | .906836 | .648347 |

For distinct attached ends the factors multiply to at most $V_i$. For a free end the corresponding check is $4p f^2\le V_i^2$, since the free end supplies half a unit in $R$.

The zero bounds hold even after exposing earlier positions of the same main triple as zeros. An impossible prefix has miss probability zero. Otherwise remove the path and any already imposed far triple. With its far triple absent the starting zero probability is $r$. Reimposing the far triple changes this to $rH_0/(p+rH_0)$ where $H_0$ is the probability of hitting one of its two other positions. Neither of those positions is among the exposed zeros, and the remaining constraints after substitution are increasing. Conditioning those two positions to be zero can only decrease the probability of those constraints. Thus $H_0\ge1-r^2$, and the starting probability lies in $[n_1,r]$. For code J the other two positions have independent pendant pairs, giving $H_0=1-v^2$. Apply $D_p^i$ to the endpoints of the starting interval, using its monotonicity. For all lengths from four onwards the replay checks the invariant interval $[.59,.648347]$.

For a main triple with no return the normalized lower factor is
$$
 2G f_1f_2f_3(1-q'_1q'_2q'_3).
$$
Use $G=1.069240$ for three one-edge arms, $1.006967$ for any other three arms, and $1$ otherwise. The first two factors are below $2^{\alpha\sigma}$ and $2^{\alpha\ell}$ respectively. The row $000$ is excluded by the armless-leaf construction, $PPP$ is an isolated star, and $PP3,PP4$ are excluded by the early order. Also $PPJ$ would join two early triples with four pendants, exactly the component $C$ removed above.

For a return of length $i$ the path is independent of the third position before imposing this triple. On a hit path the conditional probability of two zero endpoints is
$$
 b_1^*=0,\quad b_2^*=4r^2p/V_2,\quad b_3^*=8r^2p^2/V_3,\quad
 b_i^*=16r^2p^2 V_{i-4}/V_i\quad(i\ge4)
$$
by forcing their neighbors defective. For $i\ge4$ this is at most $.46$ by the checks at four and five and the same positive recurrence for numerator and denominator. The normalized factor is bounded below by $2G V_i f(1-b_i^* q')$, where $f,q'$ are for the third position. Take $G=1.025932<2^{\alpha\chi}$ for a return of length two with no third arm and $G=1.006967$ otherwise. For lengths at least four use $V_5$ and $.46$ in this lower bound.

All 281 remaining distinct-path rows and the 44 return rows give factors above $1.0009$. Multiplying in the order of imposition proves (F). The rational checks in the two programs below use the odd series for $\ln x$ with $z=(x-1)/(x+1)$. After $k'$ terms for $x\ge1$ the remaining tail is at most $2z^{2k'+1}/((2k'+1)(1-z^2))$. Use inversion for smaller arguments. The product script uses 20 terms and the price script uses 24.

### Selecting the price interval

Set $T_v(u)=\min(u,v)-uv/U$ for an auxiliary slope $v$, and put
$$
 C(u)=5T_w(u)+4T_h(u)+4T_H(u),\qquad
 V=\min_{u\in\{0,w,h,H,U\}}\{d+g+uX-\Gamma_u-C(u)\}.
$$
Here $0\le C(u)<1.7$ and both endpoint values vanish. Indeed $T_v$ is nonnegative with maximum $v(U-v)/U$, and the price replay bounds the sum of the three weighted maxima. Continue the minimized expression linearly between the five slopes. The derivative of $\Gamma_u$ is $e$ below $w$ and
$$
 D=R+\frac{(1-w)(e-R)+\tau t}{U-w}
$$
above $w$. Since $R\le e-t$ and $\tau<\alpha$, we have $D\le e$. Thus the continued expression is convex, with an upward slope jump of at least five at $w$ and exactly four at each of $h,H$.

The first slope is $X-e-C'(0+)$. Every completed response before contractions and every allowed interruption changes $X-e$ by at most two in absolute value. Indeed a clause addition gives $-1$, fixing a defective gives zero or one, a singleton with forced mate gives $1+k$, and deleting up to three goods without changing the clause count gives at most $3k$. Clause replacements and contractions preserve $X-e$ when no goods are deleted.

If the first slope is at least $-2$, use the lower response. At the child the second slope is positive, so a minimum occurs in $[0,w]$. Otherwise use the upper responses, since the first slope at the child will be negative. Only the two query types in (C) still require a choice. Use $v=h$ for an all-free triple and $v=H$ for the other type. Let $M$ be the parent slope immediately left of $v$. If $M\ge-3.75$, impose the stated positive triple. This decreases $M$ by less than $.022$, since the change of $D$ is either $(1-w+\tau)/(U-w)$ or $(1-w+\alpha c_3)/(U-w)$. Hence the child slope immediately right of $v$ is positive, giving a minimum in $[w,v]$.

If $M<-3.75$, reply negatively. The increase in $X$ is $3k<1.53$. On the all-free negative $D$ is unchanged. In the other case $t,e$ are unchanged, while $R$ can decrease by at most two. Indeed the removed triple had two distinct short arms and a private position, with no individual, neighboring or row payment. Only the two far ends can lose payments when the paths join. Neither path had two free ends, and any free end remains free. The payments per far triple including its incident row and any neighboring charge are below $.4$. Thus $D$ decreases by at most two, and the child slope to the left of $v$ stays negative. A minimum occurs in $[v,U]$.

For all these choices the parent minimum is bounded above by the parent expression at such a minimizing child price. Subtracting the child minimum cancels the intercept at that price. Thus the drop in $V$ is at most the response cost already bounded above.

### Transfer to the unrestricted problem

Suppose that the counting argument at a first stop, using (F), gives depth at least
$$
 ad+bg-\Gamma_U(\mathcal H)-\Lambda(m)
$$
in the current state, with $m$ the **starting** number of labels. Let $\Lambda$ be nondecreasing and at least six, increasing it to six if needed. Contract any pending pair before choosing a test. At each query step take the first splitting test of a pruned optimal tree. Such a test exists at positive gap because a mode-size hitting set admits at least two distinct extensions to $d$ defectives when $g\ge1$. An answered test or isolated pair contraction decreases the optimal depth. The preliminary restrictions before a query preserve every price and strictly reduce the number of four-clauses. Thus the process terminates.

At $g\le3$ we lose at most seven against $V\le d+g$. For one good all clauses are automatic and only singleton tests can split, giving depth $d$. For two goods fix one good label and at most two pair neighbors defective, giving depth at least $d-2$ when $d\ge2$. For three goods and $d\ge4$ fix two good labels not forming a pair, available by the degree bound. Hit each of their at most four incident clauses by fixing one of the other positions defective. With one good left all remaining clauses are automatic, giving depth at least $d-4$. The smaller counts follow from nonnegativity.

At a counting stop $V\le ad+bg-\Gamma_U$, while at the empty root $V\ge\min(m,ad+bg)-1.7$. Evaluating the parent at a minimizing child price as above bounds each decrease by the tests earned, apart from at most one unpaid unit at a final interruption. An unpaid interruption is a counting stop, so it cannot also incur the small-$g$ loss of seven. The allowance $1+\Lambda(m)$ covers either case. Summing gives, for an empty start with $g\ge1$, $d\ge j(\varnothing)$ and $m=d+g$,
$$
 M(d,m)\ge\min(m,ad+bg)-1.7-1-\Lambda(m).
$$

We include the [fixed-good argument of WP](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L1466-L1515) to specify the conditions used at the new price. The price-selection proof above replaces their earlier interpolation, which used $\alpha\le.368180$. Here we have $\alpha>0$, $.5<k<.52$ and $p<.1985$. Let $E$ be nondecreasing and satisfy
$$
 E(g)\ge1.7+1+\alpha+\Lambda(2g)\quad(g\ge6),\qquad
 E(g)\ge1.55g\quad(1\le g<6).
$$
Write $d_0=\lfloor kg\rfloor$. We use
$$
 ad+bg-(2d+\beta g)=\alpha(d-kg),\qquad
 2d+\beta g-(d+g)=d-kg.
$$
For $g\ge6$ the binomial least mode at $d_0$ is at most $(d_0+g+1)p$. Since $d_0\ge g/2-1$ the starting gap is at least $(1/2-3p/2)g-1-p>0$. Also $d_0+g\le2g$. The empty-root bound and the two identities give $M(d_0,d_0+g)\ge2d_0+\beta g-E(g)$, with the floor costing at most $\alpha$. For $g<6$ use $2d_0+\beta g\le(1+k)g<1.55g$.

Induct on $d+g$ for $d\ge d_0$ to get the minimum of $d+g-1$ and $2d+\beta g-E(g)$. The base $d=d_0$ and the case $g=1$ are covered. Above the base with $g\ge2$, answer a singleton negatively. The floor cannot increase, the cap drops by one and the second expression drops by at most $\beta$. On a larger test impose a positive pair within it and contract it. This earns two tests and leaves $d-1\ge d_0$ with the same $g$. The cap drops by one and the second expression by two.

For $d<d_0$ with $g\le2d$ the size is at most $2g$, and for $g\ge6$ the initial gap is at least $(1/2-3p/2)g-p>0$. Apply the empty-root bound directly. The smaller linear form is $ad+bg$, below $d+g$. For $g<6$ nonnegativity suffices. Thus for all $1\le g\le2d$ we have
$$
 M(d,d+g)\ge\min\{d+g-1,\ \min(2d+\beta g,ad+bg)-E(g)\}.
$$

### Consequences of the lower bound

Apply this transfer with (5), using $E(g)=2\log(2g+2)+28$. We have $1.7+1+\alpha+24.9<28$, which gives the required inequalities. This proves the claim at the beginning of Section 8. At $g=2d$ the inequality $k>1/2$ makes $ad+bg$ the smaller form, and this form minus $E(g)$ lies below $d+g-1$.

For $d<n\le cd$ with $1<c<1+1/k$, the smaller form is $2d+\beta g$. Its surplus over $n$ is $d-kg\ge d(1-k(c-1))$. Therefore
$$
 d(1-k(c-1))\ge 2\log(4d+2)+28
$$
suffices for $M(d,n)=n-1$. The table gives convenient sufficient starts. The comparisons use [WP Table 1](https://github.com/zxcipo753/hu-hwang-wang-group-testing-bound-157-57/blob/v2.0.0/main.tex#L181-L199), our [earlier version, desk 20999](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/4a29712620500aa44a1ef59b3196d68c2f1ff91d/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-2.md) and [n8butcher-debug, PR 1327](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1327). No optimality of these thresholds is claimed.

| $c$ | Here, $d$ from | Earlier sufficient $d$ at the same ratio |
|---|---:|---|
| 2.974 | 10,400 | 30,039 in PR 1327 |
| 2.9742 | 10,600 | 65,001 in PR 1327 |
| 2.975 | 11,400 | 130,000 in desk 20999 and $1.4\cdot10^8$ in WP |
| 2.98 | 22,600 | 300,000 in desk 20999 |
| 2.982 | 36,700 | 520,000 in desk 20999 |
| 2.983 | 51,500 | 890,000 in desk 20999 |
| 2.984 | 89,300 | $2.7\cdot10^6$ in desk 20999 |
| 2.9845 | 140,000 | $2.3\cdot10^7$ in desk 20999 |
| 2.9845752 | 152,000 | |
| 2.985 | 300,000 | |
| 2.9852 | 520,000 | |
| 2.9854 | 2,220,000 | |
| 2.98545 | 8,800,000 | |
| 2.98546 | 20,000,000 | |
| 2.985468 | 920,000,000 | |

For each row the arithmetic check rounds $\log(4d+2)$ up to an integer and uses an upper bound for $k$. At the starting $d$ it verifies the displayed condition and $d(1-k(c-1))\ln2>2$. The latter makes the difference between the two sides increasing from there onward.

### Exact arithmetic for Sections 8 and 9

Save each program under the indicated name. Run each with Python 3.10 or later, for example using the following commands. All three use only the standard library. They verify the numerical inequalities. The structural and information-theoretic arguments still require mathematical review.

```sh
python3 -I loss.py
python3 -I product.py
python3 -I precursor.py
```

<details>
<summary>Counting and variance <code>loss.py</code></summary>

```python
"""Rational interval checks for the shifted-layer estimate, p=.193532."""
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

p=F('.193532')
L=Box('.693','.694')
a=sum(F(2,(2*j+1)*3**(2*j+1)) for j in range(5))
assert L.a<a<a+F(2,11*3**11)*F(9,8)<L.b
P=Box(p)
def values(x,kind):
    if kind=='T':
        f=3*x-x*x
        g=3-f
        m=f/g
        m1=(3-2*x)*(1+m)/g
        u=1/(4-x)-2*L*(x-p)
        u1=1/(4-x)**2-2*L
    else:
        f=3*x*(2-x)**2
        g=7-9*x+3*x*x
        m=f/g
        m1=(12-24*x+9*x*x-m*(-9+6*x))/g
        u=L*(F(1,5)-F(2,5)*x-2*(x-p))
        u1=-F(12,5)*L
    v=x*(1-x)
    return m,m+v*u,m1,m1+(1-2*x)*u+v*u1,u

def secant(q,kind):
    # M(q)=M(p)+M'(p)(q-p)+C(q)(q-p)^2.
    m0,_,m1,D,u0=values(P,kind)
    v0=p*(1-p)
    if kind=='T':
        # f2,g2 are the second divided differences about p.
        g=3-3*q+q**2
        f2,g2,g1=-1,1,-3+2*p
        u1=1/(4-p)**2-2*L
        u2=1/((4-p)**2*(4-q))
    else:
        g=7-9*q+3*q*q
        f2,g2,g1=-12+6*p+3*q,3,-9+6*p
        u1=-F(12,5)*L
        u2=Box(0)
    m2=(f2-m0*g2-m1*(g1+(q-p)*g2))/g
    v=q*(1-q)
    C=m2-u0+(1-p-q)*u1+v*u2
    return C/D
def miss(q):
    r=1-q
    v=r/(1+r)
    return (r+r*r)/(1+r+r*r),v/(1-v**3),(v-v**3)/(1-v**3)
def prove(x,lo=None,hi=None):
    if lo is not None:assert x.a>=F(lo),(float(x.a),lo)
    if hi is not None:assert x.b<=F(hi),(float(x.b),hi)

def summary():
    for kind in 'TS':
        m,M,d,D,_=values(P,kind)
        prove(D,'1.24','1.75')
        prove(M-m,0,'.05')
        prove(m,0,1)
        prove(p*(1-p)*d,0,'.305')
        assert values(Box('.035'),kind)[1].b<values(Box('.0505'),kind)[0].a
        assert values(Box('.80'),kind)[1].a>values(Box('.75'),kind)[0].b
    def bonuses(x):
        z=x/4
        return ((z+z*z/(2*(1-z)))/L-(x-p)**2,
                x*(1-x)/5+F('.0014')-(x-p)**2)
    for x in bonuses(P):
        prove(x,0,'.075')
    for q in (Box('.0505'),Box('.75')):
        for x in bonuses(q):prove(x,hi='-.001')
    for i in range(2048):
        q=Box(F(i,2048),F(i+1,2048))
        for x in bonuses(q):prove(x,hi='.111')
        for kind in 'TS':
            m,M,d,D,u=values(q,kind)
            prove(D,'1.24',10)
            prove(d,0)
            prove(d+1-2/(2-q)**2,0)
            prove(q*(1-q)*d,0,'.75')
    print('Endpoint and global derivative tests passed.')

def active():
    for i in range(35,800):
        q=Box(F(i,1000),F(i+1,1000))
        v=q*(1-q)
        n,o,l=miss(q)
        for j,Q in [(1,l),(2,n*n)]:
            z=2*(1-Q)*(1-q/4)**j
            # ln z >= 1-1/z
            prove(1-1/z-j*L*(F('.08')-(q-p)**2/2),0)
        for kind in 'TS':
            prove(secant(q,kind),'-.45','.75')
            m,M,d,_,u=values(q,kind)
            b=0 if kind=='T' else q/(2-q)
            hit=n if kind=='T' else o
            extra=max(0,(1+2*b-2*M).b)
            single=d+v*u*u+hit*extra/(2-q)
            for j in (1,2):
                span=F(3*j,1)/(F('1.24')*(141-j))
                # Cover all intermediate prices using the grid values.
                a=(q.a-span)*1000
                b=(q.b+span)*1000
                first=a.numerator//a.denominator
                last=-((-b.numerator)//b.denominator)
                D=min(mins[first:last])
                prove((d+2*v*u*u)/D,hi='2.1')
                if j==1:
                    prove(single/D,hi='1.33' if kind=='T' else '1.85')
    print('765 active intervals passed.')

summary()
mins=[min(values(Box(F(i,1000),F(i+1,1000)),kind)[3].a
          for kind in 'TS') for i in range(1000)]
active()

# Local losses, including the variance potential.
def local():
    b=1/(L*(4-p))
    d=1/(L*(2-p))
    prove(b,0,'.38')
    prove(d,0,'.80')
    prove(d-b,0,'.421')
    assert F(1,2)/(L.a*F('3.2')**2)<F('.071')
    assert F(1,8)/L.b>F('.18')
    assert F('.071')+F('.38')*F('.45')<F('.25')
    assert F('.071')-F('.18')+F('.421')*F('.75')<F('.25')
    assert 1+F('.75')*(F('.80')-p)<F('1.46')
    assert 1+F('.45')*p<F('1.46')
    assert F('1.46')*F('1.75')<F('2.6')
    assert (F('.8')*F('1.46'))**2/(4*F('2.88'))<F('.12')
    assert 2/L.b>F('2.88')
    assert 1/(4*L.b)>F('.36')
    q=F('.035')
    assert (q/4+q*q/32)/L.b-q*(1-q)/5-F('.0014')>F('.0045')
    penalty=F('.07')
    assert penalty*F('2.6')**2*F(141,139)<F('.5')
    a=F('.67')
    assert F('1.172')**2<4*F('.344')
    assert F('.80')/F('1.24')+2*penalty*F('.172')<a
    assert 6<F('1.24')*139*F('.035')
    for j in (1,2):
        # Forced hits have probability >= 5/9.
        assert (F('2.1')*F(9,5)/L.a+penalty*9*j/4)/(141-j)<F('.08')
    for h,R,C,bonus in [(2,'.33','1.33',0),(3,'.50','1.85','.0045')]:
        R=F(R)
        assert h<F('1.24')*140*F('.035')*R
        integral=F(1,2)+R/6+R**2/12+R**3/4
        loss=F(C)*integral/L.a+penalty*h*h/4+a*h/4+a*a/(16*penalty)
        assert loss*F(141,140)-141*F(bonus)<F('2.15')
    print('Active loss <= 2.15 j/N')
local()

def ln(x):
    assert x>0
    z=(x-1)/(x+1)
    A=2*sum(z**(2*i+1)/(2*i+1) for i in range(50))
    tail=2*abs(z)**101/(101*(1-z*z))
    return Box(A-tail,A+tail)

def shift():
    assert (18*(F(3,4)*140+F(1,12)))**10<2**109
    assert F('.111')*140+F('5.45')<F(21)
    assert 18*(F(3,4)+F(1,12))<16
    assert F(1499,1500)**1000>F(1,2)
    assert (2**21+8*1500*39)**2<2**43 and 39**2>1500
    assert F('1.92')**2>12*F('.305')+F(1,81)
    assert 3*F('.305')<1
    assert F('.305')*F('1.92')*3/(F('1.5')**3-1)<F('.75')
    assert 3**5<2**8 and F('.18')*p/(1-p)>F('.04')
    assert 25**3<2**14
    assert F('.8')+4*F(14,3)+80*F('.075')+F('.64') < F('24.9')+F('1.5')
    # n0,n1 are component counts. A zero top means no upper limit.
    for n0,n1,Y,X,K in [(81,110,'1.723','.155','6.42'),
                          (111,129,'1.690','.130','5.92'),
                          (130,139,'1.676','.120','5.76'),
                          (140,0,'1.670','.115','5.68')]:
        Y,X,K=map(F,(Y,X,K))
        assert (Y-F('1.5'))**2*n0>=4
        assert Y**2<=(X*F('1.24'))**2*n0
        assert 0<p-X<p+X<F(1,2)
        div=((p-X)*ln((p-X)/p)+(1-p+X)*ln((1-p+X)/(1-p)))/L
        assert div.b<=K*X**2
        # A <= top plus 2.15 ln(N/139) only in the last row.
        top=F('.111')*n1+F('5.5') if n1 else F('21.5')
        base=3*n0+1 if n1 else 3*139
        # 1.5 log2(base) >= floor(15 log2(base))/10.
        credit=F((base**15).bit_length()-1,10)
        margin=F('24.9')+credit-top-K*Y*Y/F('1.24')-F('3.44')
        assert margin>0,(n0,float(margin))
    assert F('2.15')*L.b<F('1.5')
    assert F('24.9')+F('1.7')+1+F('.37')<28
    print('Shifted loss <= 2 log2(m+1)+24.9')
shift()
```

</details>

<details>
<summary>Product estimates <code>product.py</code></summary>

```python
"""Exact probability comparisons for the five-price argument."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as F
from itertools import combinations_with_replacement as triples
from math import prod

p = F('.193532')
r = 1-p
sigma, ell, chi = map(F, ('.2615', '.02712', '.10'))

def ln_lower(x):
    if x < 1:
        return -ln_upper(1/x)
    t = (x-1)/(x+1)
    return 2*sum(t**(2*j+1)/(2*j+1) for j in range(20))

def ln_upper(x):
    if x < 1:
        return -ln_lower(1/x)
    t = (x-1)/(x+1)
    return ln_lower(x)+2*t**41/(41*(1-t*t))

ln2 = ln_lower(F(2))
alpha_ln2 = ln_lower(1/(4*p))
assert F('.693') < ln2 <= ln_upper(F(2)) < F('.694')

# Normalized path probabilities. A cycle is bounded below by the same path.
V = [1, 2*(1-r*r)]
for i in range(2, 6):
    V.append(2*p*V[i-1]+4*p*r*V[i-2])
assert V[4] > V[5] and 2*p+4*p*r > 1
assert min(V[2:]) > 4*p

def D(x):
    return r*(1-x)/(1-r*x)

def path(x, length):
    for _ in range(length):
        x = D(x)
    return x

# Isolated pair, triple, star, four-clause, and a split four plus triple.
u = D(r)
star = 2*V[1]**3*(1-u**3)
assert ln_lower(V[1])+alpha_ln2+F('.16')*ln2 > 0
assert ln_lower(2*(1-r**3)/(1-p/4))+F('.000995')*ln2 > 0
assert ln_lower(star)+(F(3, 2)+sigma)*alpha_ln2+(p*r/5+F('.0014'))*ln2 > 0
assert 2*(1-r**4) > 1 and 4*(1-r**4)*(1-r**3) > 1

# Row 0 with four pendant pairs. Compute the probability two ways.
h = 1-u*u
x0 = path(r, 3)
x1 = path(r*h/(p+r*h), 3)
Z = 4*V[1]**4*V[3]*(1-u*u*x0)*(1-u*u*x1)
clauses = [(0,1,2), (5,6,7), (2,3), (3,4), (4,5), (0,8), (1,9), (6,10), (7,11)]
masks = [sum(1 << i for i in edge) for edge in clauses]
counts = [0]*13
for word in range(1 << 12):
    if all(word & mask for mask in masks):
        counts[word.bit_count()] += 1
assert counts == [0]*6+[33, 136, 204, 150, 59, 12, 1]
assert Z == 2**9*sum(c*p**i*r**(12-i) for i, c in enumerate(counts))
assert ln_lower(Z)+(2+2*ell+F('.0094'))*alpha_ln2 > 0

# Columns are code, lower factor, upper conditional zero probability.
ports = [
    ('0', 1000000, 806468), ('N', 950961, 592977), ('P', 794706, 446434),
    ('B', 813482, 446434), ('E', 859537, 629096), ('2', 946018, 697590),
    ('3', 877926, 557557), ('4', 891797, 620779), ('I', 889852, 557557),
    ('J', 879845, 571449), ('5', 906836, 648347),
]
f = {code: F(v, 10**6) for code, v, _ in ports}
q = {code: F(v, 10**6) for code, _, v in ports}
assert f['0'] == 1 and 2*(1-r**3) >= f['N']
a, b, c = map(F, ('1.069240', '1.006967', '1.025932'))
for factor, exponent in [(a, sigma), (b, ell), (c, chi)]:
    assert ln_upper(factor) < alpha_ln2*exponent
for (x, y), i in [('BE', 1), ('22', 2), ('34', 3), ('IJ', 3), ('55', 5)]:
    assert f[x]*f[y] <= V[i]
for x, i in [('P', 1), ('2', 2), ('3', 3), ('I', 3), ('5', 5)]:
    assert 4*p*f[x]**2 <= V[i]**2

n1 = (r+r*r)/(1+r+r*r)
assert r <= q['0'] and n1 <= q['N']
assert path(r, 1) <= min(q['P'], q['B'])
assert path(r, 3) <= min(q['3'], q['I'])
for x in (r, n1):
    for i, code in [(1, 'E'), (2, '2'), (3, '4')]:
        assert path(x, i) <= q[code]
    assert F('.59') <= path(x, 4) <= q['5']
assert x1 <= q['J']
assert F('.59') <= D(q['5']) <= D(F('.59')) <= q['5']

# Three positions on distinct paths or without a path.
values = []
for row in triples(f, 3):
    if ''.join(row) in ('000', 'PPP', 'PP3', 'PP4', 'PPJ'):
        continue
    factor = 1 if set(row) & set('0N') else a if set(row) <= set('PBE') else b
    values.append(2*factor*prod(f[x] for x in row)*(1-prod(q[x] for x in row)))
assert len(values) == 281

# A return of length 1, 2, 3, or at least 4.
for i in (4, 5):
    assert 16*r*r*p*p*V[i-4]/V[i] < F('.46')
returns = [(V[1], 0), (V[2], 4*r*r*p/V[2]), (V[3], 8*r*r*p*p/V[3]), (V[5], F('.46'))]
for i, (v, both_zero) in enumerate(returns, start=1):
    for x in f:
        factor = c if i == 2 and x in '0N' else b
        values.append(2*v*factor*f[x]*(1-both_zero*q[x]))
assert len(values) == 325 and min(values) > F('1.0009')
print('All component comparisons passed, including 281 distinct-path and 44 return rows.')
```

</details>

<details>
<summary>Prices and sufficient thresholds <code>precursor.py</code></summary>

```python
"""Five-price endpoint checks, rational arithmetic only."""
if not __debug__:
    raise RuntimeError('Enable assertions for the replay')

from fractions import Fraction as F

def check_precursor():
    p=F('.193532')
    sigma,ell,gamma,chi=map(F,('.2615','.02712','.295','.10'))
    k0,k1,k2,k3=map(F,('.0094','.00675','.00410','.00205'))
    w,tau,h,H=map(F,('.99275','.000999','1.3237','1.333'))
    def ln(x):
        assert x>=1
        z=(x-1)/(x+1)
        lo=2*sum(z**(2*i+1)/(2*i+1) for i in range(24))
        return lo,lo+2*z**49/(49*(1-z*z))
    l,r2=ln(F(2))
    def log2(x):
        lo,hi=ln(x)
        return lo/r2,hi/l
    r=1-p
    x,y=log2(1/(4*p))
    a0,a1=2+x,2+y
    b0,b1=log2(1/r)
    kl,kh=(1-b1)/(1+y),(1-b0)/(1+x)
    assert F('.369355')<x<y<F('.369356')
    assert F('.503659')<kl<kh<F('.503660')
    assert F('2.985468198766784')<1+1/kh<1+1/kl<F('2.985468198766785')
    assert F('2.989977573710602')<a0+2*b0<a1+2*b1<F('2.989977573710603')
    assert log2((1-p/4)/(2*(1-r**3)))[1]<tau
    assert 2*(1-r**4)*2*(1-r**3)>1
    # Individual, neighboring and precursor prices.
    assert 0<k3<k2<k1<k0<ell<chi<sigma-2*ell
    assert chi+gamma<F('.4') and ell+k0<sigma<F('.4')
    d=max(k0-k1,k1-k2)
    assert k2<=2*k3 and y*d<tau<x
    assert ell+k0<chi and F('1.5')+k0<1+2*sigma
    # At w use (w,0,0,B_w). At U separately upper-bound alpha and b.
    for q,z,E,B in ((w,0,0,1-kl*w),(1,y,tau,b1)):
        t=1-q
        costs=(
            t+z*(3-gamma),                       # TT, four exposed arms
            t+z*(F('2.5')+sigma-2*ell),          # mixed, expensive
            t+z*(2+2*sigma)+4*E,                # remaining cuts
            t+B+F('1.5')*z+4*E,                 # singleton pair
            B+z, B+E,                           # singleton triple, four
            z*(F('1.5')+k0)+E,                  # pair within triple
            2*B+z*(1+ell),                      # ordered double shrink
            2*B+z+E, 2*B+2*E,                  # four/triple, four/four
            2*B+z,                             # free/triple
        )
        assert max(costs)<1
    # Fresh and near-fresh triples, interpolation and transfer error.
    for U in (1+x,1+y):
        d=(1-w+tau)/(U-w)
        e=(1-w+(U-1)*k3)/(U-w)
        assert w+(h-w)*d<1 and 3*(1-kl*h)<1
        assert w+(H-w)*e<1
        assert d<F('.022') and e<F('.022') and 3*kh<F('1.53')
        for A in (H,U):
            z=(U-1)*(A-w)/(U-w)
            assert 3*(1-kl*A)+z*ell<1
        assert (5*w*(U-w)+4*h*(U-h)+4*H*(U-H))/U<F('1.7')
    assert 14>2**3*F(3,2) and F('1.7')+1+y<F('3.5')
    assert F('1.7')+1+y+F('24.9')<28 and 28>F('1.55')*5
    # Check E(2d) versus the minimum surplus. The second inequality
    # makes the margin increasing from d onward.
    for c,d in [('2.974',10400), ('2.9742',10600), ('2.975',11400),
                ('2.98',22600), ('2.982',36700), ('2.983',51500),
                ('2.984',89300), ('2.9845',140000), ('2.9845752',152000),
                ('2.985',300000), ('2.9852',520000), ('2.9854',2220000),
                ('2.98545',8800000), ('2.98546',20000000),
                ('2.985468',920000000)]:
        u=1-kh*(F(c)-1)
        assert u*d>=2*(4*d+1).bit_length()+28 and u*d*l>2,(c,d)
    print('All five-price checks passed.')

if __name__=='__main__':
    check_precursor()
```

</details>

Prepared with OpenAI Codex for independent review on Left to Solve.

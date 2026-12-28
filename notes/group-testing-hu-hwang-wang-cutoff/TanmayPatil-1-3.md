# How many rounds does pooled testing need if each sample can be used twice?

**Research note for [Left to Solve Biology](https://lefttosolve.com/biology/p/group-testing-hu-hwang-wang-cutoff) · TanmayPatil-1 · developed with OpenAI Codex (GPT-6)**

Suppose a batch of 96 samples contains at most four positives. Each sample can enter at most two tests. A test of up to three samples tells us without error whether any member is positive. We want to identify every positive sample. **How much could we save by waiting for results before choosing more tests?**

| Maximum pool size | One round | Two rounds | Three rounds | Four or more rounds |
|---|---:|---:|---:|---:|
| 2 | 96 | 54 | 54 | **53** |
| 3 | 96 | 41 | **40** | **40** |

Entries are optimal **worst-case** test counts. With triples, a second round saves 55 tests. A third saves one. Even a fully sequential plan cannot save another. With pairs, a third round saves nothing, yet a fourth helps. The last distinction has a written proof below. Both two-round optima and both unrestricted optima have Lean proofs in this note.

The point for screening design is the tradeoff between the number of tests, the number of times a sample can be used and the need to wait for earlier answers. An estimate of 4% prevalence would **not** guarantee the assumed ceiling of four. A fifth positive could invalidate the decoder. The model omits dilution, misclassification, unequal sample volumes, processing time and the cost of waiting. These are mathematical benchmarks with no clinical performance claim.

## Model and scope

There are $n$ labels. Every marked subset $D$ with $0\le |D|\le d$ is possible. Each test asks whether $Q\cap D$ is nonempty, for a pool $Q$ of at most $K$ labels. Singletons count as tests. A round commits all its pools before receiving any of their answers. Pools may overlap. Every appearance of a label counts, even within a round. On every valid input we must output $D$ exactly, using each label at most twice. Minimize the maximum number of tests over all valid inputs.

This is a resource-constrained variant of the reviewed [adaptive OR-tree model](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1390). The original problem specifies **exactly** $d$ marks and allows unrestricted reuse. Its main target is addressed separately in [the Lean proof at commit 529d305](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/529d30505825d537161daf68b53ed8b74f861c13/proofs/group-testing-hu-hwang-wang-cutoff.lean). That file also treats uncertain counts. Its `TripleBound.batch_96` gives 39 for the same four-mark ceiling and triples with unrestricted reuse. The two-use constraint therefore costs exactly one test in that comparison. The results below are self-contained and do not import that proof.

## Exact answers

Write $R_K$ for the two-round optimum and $A_K$ for the optimum with unrestricted feedback. Both still enforce the two-use limit. For **all** $n$ and $d\ge3$,

$$
R_2=\min\{n,\lceil n/2\rceil+2(d-1)\},\qquad
R_3=\min\{R_2,\lceil n/3\rceil+3(d-1)\}.
$$

An optimal two-round strategy exists with disjoint first-round pools and only individual follow-ups, even though the lower bound allows arbitrary overlaps and pooled follow-ups.

For **all** $n$ and $d\ge4$, put $\delta=1$ if $d\ge5$ and $n\equiv1\pmod3$, and $\delta=0$ otherwise. Then

$$
A_2=\min\{n,\lceil n/2\rceil+2d-3\},\qquad
A_3=\min\{A_2,\lceil n/3\rceil+3d-4-\delta\}.
$$

* Restricting feedback to two rounds costs at most **one** test with pairs and at most **two** with triples. Both gaps occur. For $(n,d)=(97,5)$ with triples, $R_3=45$ and $A_3=43$.
* For either cap, two rounds first beat individual tests at $n=4d-2$. With unrestricted feedback the first saving is at $n=4d-4$, **even if pools of any size are allowed**. For $n\le6d-6$ pairs already attain the optimum for every $K\ge2$.
* On 96 samples, a ceiling of 25 permits 95 tests with pairs, while two rounds with triples still need 96. At 26, even unrestricted pool size and feedback need all 96.
* Three rounds attain $A_3$. They attain $A_2$ except for $d=4$ and even $n\ge12$, when four rounds are necessary and sufficient. For this exceptional family the three-round optimum equals $R_2=A_2+1$.

**What was checked.** The Lean appendix proves the one-round lower bound, the exact two-round and unrestricted formulas, both cutoff statements, the bounds on the gaps, and the general recurrence below. The three- and four-round results use the written arguments and executable constructions below. Their round limits are not formalized in Lean. The scripts check the constructions, while optimality requires the lower bounds.

## A concrete 40-test schedule

Test 31 disjoint triples, leaving three samples untouched.

1. With at most two positive triples, test their members and the three untouched samples individually. This costs at most 40 in total.
2. With four positive triples, each contains exactly one mark. Test two members of each individually and infer the third. This costs 39.
3. With three positive triples, test two members of each individually. Two misses identify the third as marked. A hit leaves the third unresolved. We have found at least three marks. Stop if four are known.
4. Otherwise at most one additional mark remains. Assign the unresolved third members distinct words from `100, 010, 001` and the three untouched samples `110, 101, 011`. Run one test per bit, pooling just the labels with a 1 there. Each pool contains at most three labels. A previously tested label appears once more at most, an untouched one twice. The three answers give the word of the extra mark, or `000` for none. This branch costs $31+6+3=40$.

The two-round comparison starts with 32 triples. For one to three positive triples, scan all their members. With four, scan two per triple. The worst case is $32+9=41$. The first script checks each schedule on **all 3,469,497** allowed inputs, including the empty one.

## Why two rounds cannot do better

For an upper bound, split into blocks of size at most $k$, for $k=2$ or $3$. Test each block. Scan all members of positive blocks when fewer than $d$ blocks hit. With $d$ hits, omit one member in each positive block since there is exactly one mark per block. The follow-up costs at most $k(d-1)$ because $d\ge k$. Individual testing supplies the other option.

For a lower bound, repeated pools within a round can be discarded. If a label occurs twice in round one, one test must be its singleton. Otherwise mark one partner in each test. Adding the label changes neither answer, and the label has no use left. The two inputs have at most three marks. Remove each singleton-tested label from the other first-round pools and reconstruct their original answers using the singleton results. Thus we may assume a disjoint first round.

Let $f$ be its test count, $u$ the untouched count, $m$ the number of nonsingleton pools and $a$ the number of triples. Then $n\le f+m+a+u$. Select $g=\min(m,d-1)$ nonsingletons, preferring triples, and make exactly those positive. Write $s$ for their total size. A baseline puts one mark per selected pool, leaving at least one spare mark.

Every one of the $s$ old labels needs a distinct second-round test. If absent, it can be added to a baseline omitting it. If two share their only test, add one or the other to a baseline omitting the first. The transcripts agree. Call second-round tests that contain none of the $s$ labels **clear**, and write $c$ for their number. The total budget must cover $f+s+c$.

**One spare mark.** Every untouched label needs a clear test. Otherwise choose an old label in one of its tests, and choose a baseline hitting its other test if present. Adding the untouched label or the chosen old label gives the same answers. Moreover, the untouched labels have distinct columns on the clear tests. Each can have at most one other test, which contains one old label. If two clear columns agreed, offset those old labels by choosing the baseline representatives in opposite order. In a pool containing both old labels, choose the other's representative in each input. In a pool containing only one, use that label in both inputs. Elsewhere choose the same representative. This makes the full transcripts coincide. Thus at most $c$ of the $u$ columns have weight one. Counting the $3c$ available places gives $2u-c\le3c$, hence $u\le2c$.

If there are at least $d-1$ triples, $s=3(d-1)$ and $n\le3f+u$. This gives the triple bound. Otherwise, if $m\ge d-1$, then $s=2(d-1)+a$ and $n\le2f+a+u$, giving the pair bound.

**At least two spare marks.** Here $g=m$ and $s=2m+a$. No untouched label can share a test with an old label. Marking the untouched one would hide the addition of the old one. With three or more spares the clear tests alone require $c\ge u$. Each untouched label needs a private test among them, by the initial masking argument. This also gives the one-round lower bound $n$ for $d\ge3$, without any pool-size restriction.

With exactly two spares, an untouched label occurring only once needs a test private to it among the untouched labels. Remove these $p$ labels and their $p$ tests. The remaining $w=u-p$ labels each occur twice in $\ell=c-p$ rows. Thus $2w\le3\ell$. Pairs sharing a test number at most $3\ell$. Each other pair produces a different four-row transcript, so

$$
\binom w2\le3\ell+\binom\ell4.
$$

These inequalities give $w\le\ell+1$ or $w+4\le2\ell$. The only possible exceptions to the linear bounds are $(w,\ell)=(6,4),(7,5),(9,6)$, each excluded by the pair count. Since $m=d-2\ge1$, the first case gives $u\le c+m$, hence $f+s+c\ge n$. The second gives $2c-u\ge4$, hence $2(f+s+c)\ge n+4(d-1)$. This completes the lower bound. With cap two the case of $d-1$ triples never arises.

## Why full adaptation cannot do better

This section gives a guide to the formal proof. An unrestricted decision tree can depend on every previous answer. `Twice.Achievable K d n h` checks correctness, size, depth and uses on the actual path of each allowed input. `Twice.prune` removes unreachable subtrees, so an illegal query on an impossible history cannot strengthen the lower bound.

**Counting future tests.** In the residual problem, $x$ labels are untouched and $s$ old labels have one use left. Disjoint groups of old labels, each of size two or three, must each have a mark. Let $b$ be the number of spare marks beyond one per required group. All assignments meeting these requirements and the total ceiling are possible. An old label outside the groups is free. Let $w$ count the required groups plus the free old labels.

With $b\ge1$ two old labels cannot be queried together. Put a mark in each required group, avoiding the first label, and add one queried label or the other. A hit exhausts both, making the two inputs indistinguishable. For $b\ge2$, even a fresh companion could mask an old label. Consequently each old label costs a future test in the worst case (`Lower.Works.debt`). To see this by induction, answer a query missing all old labels negatively. A query touching a free old label can also miss. For a query touching a required group, fix the queried group member as marked. The remaining $s-1$ old labels still count, as do any fresh companions now down to one use.

Write the budget as $s+t+1$. For $b\ge2$ an old query is a singleton. Answer a free one negatively, a member of a pair positively, and a member of a triple negatively, shrinking the triple to a pair. Each transition removes one old label and never increases $w$. For a query on $k$ fresh labels, a miss leaves $x-k$ fresh labels with $t$ tests beyond the old ones. For $k\ge2$ a hit commits all $k$ labels to the old count, leaving $t-k$ extra tests and one less spare mark. In particular $k\le t$. For larger pools we may restrict the hit branch to assignments hitting a fixed pair in the pool. The remaining members still have one use left.

**The endpoint for triples.** When $K\le3$, $b\ge1$, $w\le3$ and the whole remaining budget is $s$, at most $\max(0,2w-3)$ fresh labels can remain (`Lower.Works.tight`). A fresh-only query could miss, violating the old-label lower bound. Mixing a required member with fresh labels fails on the branch where that member is marked. A free old label can be mixed, but its negative branch loses a slot. At three slots it can take at most two companions. At one or two slots it can take at most $w-1$. Indeed, with all old labels free, the positive branch must distinguish one mark anywhere in the query using $s-1$ tests. With one free label and one required group of size $r=2,3$, $k$ companions would require $(k+1)r\le2^r$. These bounds give the claim by induction. In particular, for $d=4$ the hit that reduces $b$ from two to one with zero extra tests can leave at most three fresh labels.

**Closing the induction.** For $K=2,3$, $d\ge4$, $b\ge2$, $w+b\le d$ and budget $s+t$, the necessary condition `Twice.Fits` is the disjunction

$$
x\le t,\qquad x+4b\le 2t+6,\qquad
K=3\ \text{and}\ x+9b\le 3t+e,
$$

where $e=12$ for $d=4$ and $13$ otherwise. `lower_step` verifies that the miss and hit inequalities above imply this condition at the parent. `upper_step` and `build` prove attainability from the initial state. Scan if the first alternative holds, use a pair when the second holds, and otherwise use a triple. Following a hit, scan all but one of the queried labels. If all scans miss, the last label is marked. Otherwise it remains a label with one use. This accounts for at least one mark in either case. The strategy can treat an already identified last label as a known negative in the continuation and restore it in the output. Setting $x=n$, $b=d$ and $s=0$ and rounding gives the displayed formulas for $A_K$.

## A small integer calculation for larger pools

For each cap $K\ge2$ set $C_b(0)=0$ for $b\ge2$. At step $t+1$ put $m=C_b(t)$. Take the maximum of $m+1$ and all the following terms for $2\le k\le\min(K,t)$,

$$
k+\begin{cases}
m & b=2,\\
\min\{m,C_{b-1}(t-k)\} & b>2.
\end{cases}
$$

This defines $C_b(t+1)$. The necessary condition for a strategy of cost $h$ is $n\le C_d(h)$ for every $d\ge2$. It is **also sufficient when $d\ge K+2$**. Below that range it is used only as a lower bound on cost. Computing the table takes $O(dh\min(K,h))$ integer operations.

Necessity follows from the fresh-pool branches above, dropping the last hit condition when $b=2$ (`necessary_recurrence` and `Feasible.seated`). A direct consequence, `unrestricted_lower`, is that at least one of

$$
n\le h,\quad n+4d\le2h+6,\quad n+9d\le3h+13,\quad 5d\le h+5
$$

holds regardless of $K$. For $n\le6d-6$ and $d\ge4$ these force $h\ge A_2$, proving the assertion about arbitrary pool sizes.

For sufficiency, open a pool realizing the chosen term and use the all-but-one scan on a hit. The only issue is the omitted last hit condition. With at most one mark remaining and $g$ one-use labels, a budget of $g+t$ handles $t+W(g+t)$ fresh labels, where

$$
W(j)=\sum_{i=0}^{j-1}\min(K-1,i).
$$

Use a one-use label as pivot when possible and otherwise a fresh one. With $i$ tests to follow, include up to $\min(K-1,i)$ fresh companions. A hit is resolved by checking companions individually. A miss removes the whole pool. In the $b=2$ step the miss condition gives $x-k\le t+W(t-1)$. On the hit branch $g=d-1\ge K+1$, so $g+t-k\ge t+1$. Since $W(t+1)-W(t-1)\ge k$, the continuation fits. See `last_wide`, `terminal_room` and `exact_table`.

**Example.** For 96 labels and at most eight marks, 49 tests have capacity at most 92 even for $K=96$. At 50 tests, $K=4$ has capacity 95 while $K=5$ has capacity 96. Because $8\ge5+2$, the last number has a matching construction. Hence **50 is optimal with arbitrary pools, and five is the smallest cap attaining it**. The third script reproduces these figures and the following table. Each lower bound uses the necessary recurrence with $K=96$ and each upper bound uses it in its proved sufficient range.

| Mark ceiling $d$ on 96 labels | Optimal cost with unrestricted pool size | Smallest sufficient pool cap |
|---|---:|---:|
| 7, 8, 9 | 46, 50, 54 respectively | 5 |
| 10 through 16 | $3d+28$ | 3 |
| 17 through 25 | $2d+45$ | 2 |

For the minimal-cap comparison, a cap of one requires all 96 tests on the empty input. Any skipped label could itself be the only mark.

## How many rounds attain the adaptive optimum?

Let $h=A_K$ and $P=\lceil n/2\rceil+2d-3$, with $d\ge4$ and $K=2,3$. A batch below means a round. Each row is one test.

### Construction

If $h=n$, scan individually. Otherwise use blocks of size $k=2$ when
$h=P$, and $k=3$ in the remaining case. In batch 1 test $f=h-k(d-1)$
disjoint blocks. The $u=n-kf$ untouched labels number one or two for
pairs, and one to four for triples. Four occurs only for $d\ge5$.
The remaining budget is $k(d-1)$.

Here $f$ is nonnegative. Indeed $P<n$ implies $n\ge4d-4$, and the triple choice uses $f=\lceil n/3\rceil-1-\delta$.

Write $m$ for the number of positive blocks. Reading a positive block
means testing its first $k-1$ members individually. If they all miss,
the last is marked. Otherwise the last is unresolved. Thus each read
accounts for at least one mark and leaves at most one unresolved label.

For a last batch with at most one further mark, use $z$ rows. Give each
of at most $z$ unresolved old labels a different singleton signature.
Give fresh labels different two-row signatures, using disjoint edges
for cap two or edges of a cycle for cap three. A row pools all labels
assigned to it. The zero signature means no further mark. Omit empty
rows. Old labels use at most one more test, fresh labels at most two.

* If $m=d$, read all positive blocks. Each has exactly one mark and
  $d(k-1)\le k(d-1)$.
* If $m\le d-2$ and $km+u\le k(d-1)$, scan the positive blocks and
  untouched labels.
* If $m=d-1=z$, read all positive blocks in batch 2, then use the
  $z$-row code in batch 3. For cap three there are enough cycle edges
  since $z\ge3$ and $u=4$ requires $z\ge4$. For cap two the matching
  suffices unless $z=3$ and $u=2$.
* The only remaining shortfall for $m\le d-2$ is $k=3$, $u=4$,
  $m=d-2\ge3$. In batch 2 read all $m$ positive triples and pool two
  of the four fresh labels together. A miss leaves at most $m+2$
  labels to scan. A hit leaves at most one further mark outside that
  pair. In batch 3 scan **both** members of the new pair and in parallel
  use the $m$-row code for the unresolved triple members and the other
  two fresh labels. Two distinct cycle edges exist even for $m=3$.
  The cost after batch 1 is at most $2m+1+m+2=3(d-1)$.

In the cap-two exception $z=3,u=2$, batch 2 reads two positive pairs.
Batch 3 reads the third and simultaneously pools one unresolved label
from batch 2 with the first fresh label, using that fresh label alone
if none is unresolved. On a mixed hit the sole spare mark is in that
test. Retest the fresh label alone to locate it. On a mixed miss at
most two old labels remain unresolved and the second fresh label is
untouched. Use the two-row code with one edge. The total after batch 1
is at most $2+2+2=6$. This exceptional schedule can arise only in the
family stated above.

## Why three batches fail in the exception

Fix $K=2,d=4$ and even $n\ge12$. Suppose a three-batch strategy has
cost at most $n/2+5$. Shorter paths may use empty batches. Ignore
known-negative labels and empty tests.

In batch 1 a label in two nonsingleton tests and no singleton would
be exhausted. Mark its two partners, then compare with adding that
label. All answers agree, which is impossible. Thus we may retain
singleton tests and remove their labels from other pools, simulating
the original answers from the revised batch. Discard duplicates. We
obtain $p$ disjoint pairs, $s$ singletons and $u=n-2p-s$ untouched
labels. Give negative answers to all singletons. The budget left is

$$
H=5+(u-s)/2.
$$

Call members of positive pairs old and the $u$ untouched labels fresh.
A baseline uses exactly one mark in each positive pair and none
elsewhere.

### At least three first-batch pairs

Answer positive on exactly three pairs. No batch-2 row can contain
two old labels. One can be baseline-marked while the other is omitted,
so adding the omitted label would be undetectable after its last use.

Suppose batch 2 probes both old labels in $t$ pairs and one in $j$
pairs, for $c=2t+j$ old rows, with $f$ other rows. Of the $u$ fresh
labels, let $u_0$ avoid all $f$ other rows, so $u_0\ge u-2f$. Write

$$
L=H-f-6\le u_0/2-1.
$$

Of these $u_0$ labels, let $v$ occur alongside an old label. None can
occur in two such rows. If its two partners belong to different pairs,
mark both in a baseline to mask it. If they are the two members of one
pair, mark the fresh label and vary which partner is marked. Both rows
stay positive and both partners are exhausted.

Choose the baseline mark on the probed member in every singly probed
pair. In each doubly probed pair, prefer a member sharing its row with
one of these $v$ labels. Of the $v$, let $w$ have a marked partner and
$\lambda=v-w$ an unmarked one. Every loss comes from a doubly probed
pair with two such companions. Hence $\lambda\le t$ and $\lambda\le w$.

In batch 3, the $6-c$ unprobed old labels and the $w$ surviving
companions all have only one use left. They need distinct rows.
Indeed, one may freely choose the mark in any unprobed pair without
changing batch 2. A row shared with a member of such a pair could
mask the other label by choosing this member as marked. Two optional
labels sharing a row could be interchanged. Each label must occur
since it can be added to some baseline. Thus $6-c+w\le H-f-c$, or
$w\le L$.

Fix one baseline. Delete the final rows positive on it, at least
$3-t-j$ distinct rows for the unprobed pairs. At most $3-t+L$ rows
remain. Each of the $3-t$ addable old labels and $u_0-\lambda$ live
fresh labels must have a distinct nonzero column on these rows.
Adding any one preserves batches 1 and 2. The old columns are
singletons, leaving at most $L$ singleton columns for fresh labels.
Counting incidences under cap two gives

$$
3-t+2(u_0-\lambda)-L\le2(3-t+L).
$$

Since $t\ge\lambda$, this implies
$2u_0-\lambda\le3+3L\le3u_0/2$, contradicting
$\lambda\le w\le L<u_0/2$.

### Fewer than three first-batch pairs

This argument also covers $n=12,14$. Answer positive on all $p\le2$
pairs. Since at least two extra marks are possible, every old label
tested in batch 2 must be tested alone. Otherwise choose a baseline
omitting it, mark its partner in the test if necessary, and compare
with adding the old label. Let $c$ old labels be tested, and choose
the baseline on a tested member whenever possible. This leaves $2p-c$
old labels, in unprobed positive pairs or as optional mates of known
marks. At most $p$ are optional.

Let $f$ batch-2 rows concern only fresh labels and $w$ fresh labels
avoid those rows. When $p\le1$ at least three spare marks are possible,
so the batch-1 normalization applies to the fresh rows as well.
An isolated pair is a two-label test neither of whose members appears
in another test of this batch.

If at least $3-p$ isolated pairs exist, answer positive on exactly
that many and negative on the other fresh rows. The last batch must
serve $6-c$ old labels, now including the new pairs, and $w$ untouched
ones. The old labels require distinct rows by the baseline argument.
Each untouched label needs a row outside these rows, with at most
one exception. Indeed, if all its tests contain old partners and one
such partner belongs to a still-unprobed positive pair, choose that
partner marked and the other, if present, unmarked. Adding the fresh
label is invisible or indistinguishable from adding the other partner.
A single optional partner also creates ambiguity. The only remaining
possibility uses two distinct optional partners. At most two optional
labels exist, each with just one spare position in its row. Thus the
cost after batch 1 is at least

$$
f+6+\lfloor w/2\rfloor\ge6+\lfloor u/2\rfloor>H,
$$

where $2f+w\ge u$ and $u+s$ is even.

Otherwise, first note a final-batch fact when at least two extra marks
are possible. Each live label needs two occurrences or a singleton.
A sole shared occurrence is masked by marking its partner, then adding
the label. Therefore at least one row per live label is needed in
total, by counting singleton rows and the remaining capacity-two rows.

* For $p\le1$ let $q<3-p$ be the number of normalized fresh pairs.
  Make all $q$ positive and all fresh singletons negative. At least
  two spare marks remain. The cost after batch 1 is at least
  $c+f+(2p-c+2q+w)=u+2p+q>H$, using $n\ge12$.
* For $p=2$ there is no isolated fresh pair. Make all fresh rows
  negative. Regard the fresh pairs as edges on the tested labels.
  A component of one or two vertices needs at least as many tests
  as vertices, counting singleton tests, since no isolated pair
  exists. A larger connected component saves at most one test.
  Thus $f+w\ge u-\lfloor u/3\rfloor$. Two spare marks remain, so
  the cost after batch 1 is at least $4+f+w>H$. Indeed the excess
  is at least $(u+s)/6-1>0$ since $u+s=n-4\ge8$.

All first batches lead to a contradiction.

## Closest work and the gap

* [İnan, Kairouz and Özgür, Proposition 2](https://arxiv.org/abs/1711.05403) give the low-column-weight obstruction for disjunct matrices. Separating all sets of size at most $d$ implies $(d-1)$-disjunctness by comparing a set with and without one extra label. The one-round result above is a known baseline.
* [Tan and Scarlett, Theorem 7](https://arxiv.org/abs/2004.03119) give an adaptive zero-error construction with limited uses and asymptotic bounds. [Gebhard et al., p. 2](https://arxiv.org/abs/2004.11860) discuss pool size and finite divisibility separately and flag their simultaneous imposition. [Aldridge](https://arxiv.org/abs/2005.06617) studies conservative two-stage screening with individual confirmation under a prevalence model.
* [Fischer, Klasner and Wegener](https://doi.org/10.1016/S0166-218X%2898%2900119-X), [pphy96826-coder's bounded-pool work](https://github.com/pphy96826-coder/A-Boundary-Problem-for-Group-Testing/tree/691f04eb53d89697f09d95dbe44bd94de744cc76/supplements/sparse), and [CrossAI's pair results](https://github.com/orangebird806/CrossAI/tree/main/group-testing) are important related results on allowed pool sizes, exact counts and interval counts. The [96-well designs from RoaminS](https://github.com/RoaminS/group-testing-plate96-lean4) concern nonadaptive matrices and a different set of constraints.
* The tree representation is from [#55](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/55) and [#1390](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1390). For earlier positive-pool arguments see [Leu](https://doi.org/10.1017/S1446181108000175), [Wu and Peng](https://doi.org/10.5281/zenodo.25121706), Darby Bailey's biology desk notes 13160 and 13972, and the context in [candidate 22021](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/529d30505825d537161daf68b53ed8b74f861c13/proofs/group-testing-hu-hwang-wang-cutoff.lean).

The proposed contribution is an **exact finite comparison** of two rounds with unrestricted feedback under *simultaneous* limits on pool size and sample use, together with the round counts needed to reach the optimum. The sources above do not give these formulas under these assumptions. Literature coverage is incomplete. A prior theorem with the same guarantees would change the novelty assessment. The proofs do not depend on a priority claim.

## How to check the note

The appendix contains three Python programs and one Lean file. The [biology repository](https://github.com/lefttosolve-bio/left-to-solve-biology) pins Lean 4.33.1 and Mathlib. Only the reviewed statement module is imported. No other submission is needed. In a checkout containing this note, run the following from the repository root with Python 3.10+ and Lean installed. For a new checkout, fetch the matching cache with `lake exe cache get` first. Review the code before running it.

```sh
set -eu
work=$(mktemp -d)
python3 -I - "$work" <<'PY'
from pathlib import Path
import re, sys
p = Path("notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-3.md")
s = p.read_text(encoding="utf-8")
code = re.findall(r"^```(lean|python)\n(.*?)^```$", s, re.M | re.S)
assert [language for language, _ in code] == ["python"]*3 + ["lean"]
for name, (_, source) in zip(("batch.py","rounds.py","table.py","Twice.lean"),code):
    (Path(sys.argv[1])/name).write_text(source, encoding="utf-8")
PY
lake build 'Statements.«group-testing-hu-hwang-wang-cutoff»'
lake env lean -s 65536 -DautoImplicit=false -DrelaxedAutoImplicit=false "$work/Twice.lean"
python3 -I "$work/table.py"
python3 -I "$work/rounds.py"
python3 -I "$work/batch.py"
```

The Lean file has 24 axiom reports, each with only `propext`, `Classical.choice` and `Quot.sound`. In particular check `Twice.exact_cost`, `Twice.cutoff`, `Twice.exact_table`, `Twice.Round.exact_pair`, `Twice.Round.exact_triple` and `Twice.Round.penalty`. The biology note checker checks Markdown format only. The supplemental theorems require the explicit Lean replay above.

The batch program should report 3,469,497 inputs per schedule, with 535,680 taking 41 tests in the two-round schedule and 797,940 taking 40 in the three-round schedule. Those frequencies count subsets and have no prevalence interpretation. The general program checks 119,421 ordered local inputs after removing negative first-round blocks, for the shapes occurring with $1\le n\le96$ and $4\le d\le7$. The table program uses only integers. Each program checks its own claims with assertions.

**Review priorities.** Check the clear-column argument with one spare mark, the no-extra-test endpoint for $d=4$, and the three-round impossibility argument for pairs. Check that the formal definitions restrict each realized input path and that the third-round code never retests a label that has already appeared twice.

<details>
<summary>1. Exhaustive two- and three-round replay for 96 samples</summary>

```python
"""Exhaust the noiseless at-most-4 inputs. Run with assertions enabled."""
from collections import Counter
from itertools import combinations
from math import comb

assert __debug__
S = tuple(1 << i for i in range(96))
blocks = tuple(S[i:i+3] for i in range(0, 96, 3))
first = tuple(sum(B) for B in blocks)

def run(D, stages):
    used, twice, count = 0, 0, 0

    def test(pools):
        nonlocal used, twice, count
        pools = tuple(pools)  # commit the whole round before any answers
        ans = []
        for Q in pools:
            assert 1 <= Q.bit_count() <= 3 and Q >> 96 == 0
            assert not Q & twice
            twice |= Q & used
            used |= Q
            count += 1
            ans.append(bool(D & Q))
        return ans

    def singles(L):
        return sum(x for x, hit in zip(L, test(L)) if hit)

    m = 32 if stages == 2 else 31
    P = [B for B, hit in zip(blocks, test(first[:m])) if hit]
    if len(P) < 3 or (len(P) == 3 and stages == 2):
        return singles([x for B in P for x in B] + list(S[3*m:])), count
    known = singles([x for B in P for x in B[:2]])
    for a, b, c in P:
        if not known & (a | b):
            known |= c
    if known.bit_count() == 4:
        return known, count

    assert stages == 3 and len(P) == 3 and known.bit_count() == 3
    # Three single-bit words for unresolved labels, three two-bit words
    # for untouched labels. The zero word means no further mark.
    words = {1 << j: B[2] for j, B in enumerate(P) if not known & B[2]}
    words.update(dict(zip((3, 5, 6), S[93:])))
    Q = [sum(x for w, x in words.items() if w & bit) for bit in (1, 2, 4)]
    w = sum(bit for bit, hit in zip((1, 2, 4), test(Q)) if hit)
    return known | (words[w] if w else 0), count

for stages in (2, 3):
    counts = Counter()
    for j in range(5):
        for labels in combinations(S, j):
            D = sum(labels)
            result, cost = run(D, stages)
            assert D == result
            counts[cost] += 1
    assert sum(counts.values()) == sum(comb(96, j) for j in range(5))
    assert max(counts) == 43 - stages
    print(stages, sum(counts.values()), sorted(counts.items()), flush=True)
```

</details>

<details>
<summary>2. General schedules and local checks for both pool caps</summary>

```python
"""Exact checks of the capped, at-most-d, two-use batching construction.

Reduce each nonscan first batch to its m positive blocks in order and u
untouched items. Negative blocks contain no marks and never recur. Exhaust
all ordered local inputs through d=7 for each shape. No random sampling.
"""

assert __debug__


def shape(n, d, K):
    # Compare the construction to Twice.optimum, using integer arithmetic.
    pair = (n + 1)//2 + 2*d - 3
    triple = (n + 2)//3 + 3*d - 4 - int(d >= 5 and n % 3 == 1)
    k = 3 if K == 3 and triple < pair else 2
    h = min(n, triple if k == 3 else pair)
    assert h == min(n, (n+4*d-5)//2, (n+9*d-(10 if d == 4 else 11))//3 if K == 3 else n)
    if h == n:
        return None  # one round of individual tests
    f = h - k*(d-1)
    u = n-k*f
    assert f >= 0 and 1 <= u <= k + int(k == 3 and d >= 5)
    return k, u, min(f, d)


def check(K, d, k, u, m, D):
    bits = [1 << i for i in range(m*k + u)]
    blocks = [bits[i:i+k] for i in range(0, m*k, k)]
    free = bits[m*k:]
    used, twice = (1 << (m*k))-1, 0
    batches, cost = 1, 0  # first tests paid separately

    def ask(pools):
        nonlocal used, twice, batches, cost
        pools = tuple(pools)  # commit before seeing any responses
        for q in pools:
            assert 1 <= q.bit_count() <= K and q >> len(bits) == 0
            assert not q & twice
            twice |= used & q
            used |= q
        batches += 1
        cost += len(pools)
        return [bool(D & q) for q in pools]

    def singles(items):
        return sum(i for i, hit in zip(items, ask(items)) if hit)

    def read(groups, extra=()):
        tests = [i for B in groups for i in B[:-1]]
        ans = ask(tests + list(extra))
        known = sum(i for i, hit in zip(tests, ans) if hit)
        old = []
        for B in groups:
            if known & sum(B):
                old.append(B[-1])
            else:
                known |= B[-1]
        return known, old, ans[len(tests):]

    def code(old, fresh, z, parallel=()):
        # At most one mark outside the separately scanned parallel pair.
        words = {1 << j: i for j, i in enumerate(old)}
        for j, i in enumerate(fresh):
            a = 2*j if K == 2 else j
            b = a + 1 if K == 2 else (a+1) % z
            assert a < z and b < z
            words[(1 << a) | (1 << b)] = i
        assert len(old) <= z and len(words) == len(old) + len(fresh)
        rows = [sum(i for w, i in words.items() if w >> j & 1) for j in range(z)]
        ans = iter(ask([r for r in rows if r] + list(parallel)))
        out = sum(1 << j for j, r in enumerate(rows) if r and next(ans))
        return (words[out] if out else 0) | sum(i for i in parallel if next(ans))

    if m == d:
        result = read(blocks)[0]
    elif m == d-1 and (K, d, u) == (2, 4, 2):
        known, old, _ = read(blocks[:2])
        pivot = old.pop() if old else 0
        a, b = blocks[2]
        first, mixed = ask([a, pivot | free[0]])
        known |= a if first else b
        if first:
            old.append(b)
        if mixed:
            result = known | (singles(free[:1]) or pivot)
        else:
            result = known | code(old, free[1:], 2)
    elif m == d-1:
        known, old, _ = read(blocks)
        result = known | code(old, free, m)
    elif m == d-2 and u == 4:
        pair = free[:2]
        known, old, (hit,) = read(blocks, [sum(pair)])
        if hit:
            result = known | code(old, free[2:], m, parallel=pair)
        else:
            result = known | singles(old + free[2:])
    else:
        result = singles(bits)
    assert result == D and cost <= k*(d-1)
    assert batches <= (4 if (K, d, u) == (2, 4, 2) else 3)
    return batches, cost


def inputs(k, d, u, m):
    # Every positive block is nonempty. All ordered choices, no permutations dropped.
    def fill(i, left, D):
        if i == m:
            for x in range(1 << u):
                if x.bit_count() <= left:
                    yield D | (x << (k*m))
            return
        for x in range(1, 1 << k):
            c = x.bit_count()
            if c + (m-i-1) <= left:
                yield from fill(i+1, left-c, D | (x << (k*i)))
    yield from fill(0, d, 0)


if __name__ == '__main__':
    for K in (2, 3):
        for d in range(4, 8):
            shapes = {shape(n, d, K) for n in range(1, 97)} - {None}
            total = worst = 0
            for k, u in {(k, u) for k, u, _ in shapes}:
                peak = 0
                for m in range(d+1):
                    for D in inputs(k, d, u, m):
                        batches, cost = check(K, d, k, u, m, D)
                        total += 1
                        worst = max(worst, batches)
                        peak = max(peak, cost)
                assert peak == k*(d-1)
            print(f'K={K} d={d}: {total} local inputs, at most {worst} batches')
```

</details>

<details>
<summary>3. Integer recurrence and checks of the pool-size comparison</summary>

```python
"""Use only integers. Run with Python 3.10+ and assertions enabled."""
assert __debug__

def table(K, d, H):
    M = [[0]*(H+1) for _ in range(d+1)]
    for h in range(1,H+1):
        for b in range(2,d+1):
            m = M[b][h-1]
            best = m+1
            for k in range(2, min(h-1,K)+1):
                left = m if b == 2 else min(m, M[b-1][h-1-k])
                best = max(best,k+left)
            M[b][h] = best
    return M

N = 96
T = {K: table(K,26,N) for K in (2,3,4,5,N)}

def needed(K, d):
    return next(h for h,v in enumerate(T[K][d]) if v >= N)

claim = (T[N][8][49], T[4][8][50], T[5][8][50])
assert claim == (92, 95, 96)
print("Capacities at ceiling 8, (cap,tests)=(96,49),(4,50),(5,50):", claim)
for d in range(7,26):
    best = needed(N,d)
    smallest = next(K for K in (2,3,4,5) if needed(K,d) == best)
    assert d >= smallest+2
    assert T[N][d][best-1] < N <= T[smallest][d][best]
    assert smallest == 2 or T[smallest-1][d][best] < N
    expected = ((4*d+18,5) if d < 10 else
                (3*d+28,3) if d < 17 else (2*d+45,2))
    assert (best,smallest) == expected
    print(d, best, smallest)

# Check the two closed forms wherever the general recurrence is exact.
for d in range(4,27):
    for n in range(N+1):
        pair = min(n,(n+4*d-5)//2)
        assert next(h for h,v in enumerate(T[2][d]) if v>=n) == pair
        if d >= 5:
            triple = min(pair,(n+9*d-11)//3)
            assert next(h for h,v in enumerate(T[3][d]) if v>=n) == triple
```

</details>

<details>
<summary>4. Lean proofs and axiom reports to run against the reviewed tree model</summary>

```lean
import Statements.«group-testing-hu-hwang-wang-cutoff»

namespace Twice
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Hard resource constraints on every branch, including unreachable ones. -/
def Legal {n : ℕ} (K : ℕ) (r : Fin n → ℕ) : Tree n → Prop
  | .leaf _ => True
  | .node Q Y N =>
      Q.card ≤ K ∧ (∀ a ∈ Q, 0 < r a) ∧
      Legal K (fun a => if a ∈ Q then r a - 1 else r a) Y ∧
      Legal K (fun a => if a ∈ Q then r a - 1 else r a) N

/-- Capacity in terms of slack b and extra budget t. -/
def Fits (K d b x t : ℕ) : Prop :=
  x ≤ t ∨ x + 4*b ≤ 2*t+6 ∨ (K = 3 ∧ x + 9*b ≤ 3*t + (if d = 4 then 12 else 13))

/-- When only one mark beyond the required ones can remain, g slots
and t extra tests can handle this many untouched labels. -/
def Space (K g x t : ℕ) : Prop :=
  x ≤ t ∨ x+1 ≤ g+2*t ∨ (K = 3 ∧ x+3 ≤ 2*g+3*t)

end Twice

namespace Twice
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

def budget {n : ℕ} (X A : Finset (Fin n)) (i : Fin n) : ℕ :=
  if i ∈ X then 2 else if i ∈ A then 1 else 0

/-- X has two uses left, A one, at most b marks possible. -/
def Solve {n : ℕ} (K : ℕ) (X A : Finset (Fin n)) (b h : ℕ) : Prop :=
  ∃ T : Tree n, Legal K (budget X A) T ∧ T.depth ≤ h ∧
    ∀ D, D ⊆ X ∪ A → D.card ≤ b → T.run D = D

theorem Legal.mono {n K : ℕ} {T : Tree n} {r s : Fin n → ℕ} (h : Legal K r T)
    (le : ∀ i, r i ≤ s i) : Legal K s T := by
  induction T generalizing r s with
  | leaf => trivial
  | node q y z hy hz =>
    obtain ⟨cap,pos,a,b⟩ := h
    exact ⟨cap,fun i hi => (pos i hi).trans_le (le i),hy a (fun i => by
      have := le i; split <;> omega), hz b (fun i => by have := le i; split <;> omega)⟩

theorem Solve.weaken {n K b h b' h' : ℕ} {X A : Finset (Fin n)}
    (s : Solve K X A b h) (small : b' ≤ b) (lots : h ≤ h') : Solve K X A b' h' := by
  obtain ⟨T,c,d,ok⟩ := s
  exact ⟨T,c,d.trans lots,fun D sub cnt => ok D sub (cnt.trans small)⟩

end Twice

namespace Twice

/-- A miss covers the untouched labels with the same slack. For a query
of size at least two, a hit also leaves a smaller budget and less slack. -/
theorem lower_step {K d b x t k : ℕ}
    (cap : K = 2 ∨ K = 3) (hd : 4 ≤ d) (hb : 2 ≤ b) (bd : b ≤ d)
    (kx : k ≤ x) (kc : k ≤ K) (neg : Fits K d b (x-k) t)
    (pos : 2 ≤ k → k ≤ t ∧ (2 < b → Fits K d (b-1) (x-k) (t-k)) ∧
      (b = 2 → d = 4 → k = t → x-k ≤ 3)) :
    Fits K d b x (t+1) := by
  replace hd := max_le hd bd
  by_cases tiny : k < 2
  · unfold Fits at neg ⊢
    omega
  obtain ⟨time,hit,last⟩ := pos (by omega)
  by_cases edge : b = 2
  · have small := last edge
    unfold Fits at neg ⊢
    by_cases four : d = 4
    · have endpoint := small four
      simp only [if_pos four] at neg ⊢
      omega
    · simp only [if_neg four] at neg ⊢
      omega
  · have reduced := hit (by omega)
    unfold Fits at neg reduced ⊢
    have extra : (if d = 4 then 12 else 13) ≤ 13 := by split <;> decide
    omega

/-- Use a pair whenever its capacity suffices. A triple is needed only
when the third term gives a strictly larger capacity. -/
theorem upper_step {K d b x t : ℕ}
    (cap : K = 2 ∨ K = 3) (hd : 4 ≤ d) (hb : 2 ≤ b) (bd : b ≤ d)
    (hard : t+1 < x) (fit : Fits K d b x (t+1)) :
    ∃ k : ℕ, 2 ≤ k ∧ k ≤ K ∧ k ≤ x ∧ k ≤ t ∧ Fits K d b (x-k) t ∧
      (2 < b → Fits K d (b-1) (x-k) (t-k)) ∧
      (b = 2 → Space K (d-1) (x-k) (t-k)) := by
  replace hd := max_le hd bd
  by_cases two : x + 4*b ≤ 2*(t+1)+6
  · refine ⟨2, le_rfl, by omega, by omega, by omega, ?_, ?_, ?_⟩
    · exact Or.inr (Or.inl (by omega))
    · intro _
      exact Or.inr (Or.inl (by omega))
    · intro edge
      exact Or.inr (Or.inl (by omega))
  · obtain ⟨three, bound⟩ :=
      (Or.resolve_left fit (Nat.not_le.mpr hard)).resolve_left two
    have extra : (if d = 4 then 12 else 13) ≤ 13 := by split <;> decide
    refine ⟨3, by decide, by omega, by omega, by omega, ?_, ?_, ?_⟩
    · exact Or.inr (Or.inr ⟨three, by omega⟩)
    · intro _
      exact Or.inr (Or.inr ⟨three, by omega⟩)
    · intro edge
      refine Or.inr (Or.inr ⟨three, ?_⟩)
      split at bound <;> omega

end Twice

namespace Twice
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Spare positions available when each test reserves one label.
At most j other labels fit if only j tests remain afterwards. -/
def width (K : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => width K j + min (K-1) j

theorem width_mono {K i j : ℕ} (le : i ≤ j) : width K i ≤ width K j := by
  induction le with
  | refl => exact le_rfl
  | step h ih => rw [width]; omega

namespace Last

/-- A hit guarantees a unique mark. Test each fresh member at most once,
    leaving the pivot as the answer if all those tests miss. -/
private theorem locate {n K : ℕ} (hk : 0 < K) (a : Fin n) (B : Finset (Fin n))
    (r : Fin n → ℕ) (ready : ∀ i ∈ B, 0 < r i) :
    ∃ T : Tree n, Legal K r T ∧ T.depth ≤ B.card ∧
      ∀ D : Finset (Fin n), (insert a B ∩ D).Nonempty → D.card ≤ 1 → T.run D = D := by
  induction B using Finset.induction_on generalizing r with
  | empty =>
    refine ⟨.leaf {a}, trivial, by simp [Tree.depth], ?_⟩
    rintro D ⟨x,hx⟩ hd
    obtain ⟨ha,dx⟩ := mem_inter.mp hx
    have mem : a ∈ D := by simpa [show x = a by simpa using ha] using dx
    exact eq_of_subset_of_card_le (singleton_subset_iff.mpr mem) (by simpa [Tree.run] using hd)
  | @insert i B hi ih =>
    let next := fun j => if j ∈ ({i} : Finset (Fin n)) then r j - 1 else r j
    have avail : ∀ j ∈ B, 0 < next j := by
      intro j hj
      have ne : j ≠ i := fun e => hi (e ▸ hj)
      simpa [next, ne] using ready j (mem_insert_of_mem hj)
    obtain ⟨T,legal,depth,run⟩ := ih next avail
    refine ⟨.node {i} (.leaf {i}) T, ⟨by rw [card_singleton]; omega, ?_, trivial, legal⟩,
      by rw [Tree.depth, Tree.depth, card_insert_of_notMem hi]; omega, ?_⟩
    · intro j hj
      obtain rfl := mem_singleton.mp hj
      exact ready _ (mem_insert_self _ _)
    · rintro D ⟨x,hx⟩ hd
      rw [Tree.run]
      split
      next miss =>
        obtain ⟨ha,dx⟩ := mem_inter.mp hx
        apply run D _ hd
        refine ⟨x, mem_inter.mpr ⟨?_, dx⟩⟩
        rcases mem_insert.mp ha with eq | rest
        · exact mem_insert.mpr (Or.inl eq)
        rcases mem_insert.mp rest with eq | mem
        · have contra : x ∈ ({i} : Finset (Fin n)) ∩ D :=
            mem_inter.mpr ⟨mem_singleton.mpr eq, dx⟩
          rw [miss] at contra
          exact False.elim (notMem_empty _ contra)
        · exact mem_insert_of_mem mem
      next hit =>
        obtain ⟨j,hj⟩ := nonempty_iff_ne_empty.mpr hit
        obtain ⟨ji,jd⟩ := mem_inter.mp hj
        have mem : i ∈ D := mem_singleton.mp ji ▸ jd
        exact eq_of_subset_of_card_le (singleton_subset_iff.mpr mem) (by simpa [Tree.run] using hd)

/-- The pivot uses its final aliquot. Only fresh companions need to be
    individually available on the hit branch. -/
private theorem test {n K h : ℕ} {X A B : Finset (Fin n)} {a : Fin n}
    (pivot : a ∈ X ∪ A) (fresh : B ⊆ X) (size : B.card < K) (time : B.card ≤ h)
    (miss : Solve K (X \ insert a B) (A \ insert a B) 1 h) :
    Solve K X A 1 (h+1) := by
  let Q := insert a B
  let left := fun i => if i ∈ Q then budget X A i - 1 else budget X A i
  have sub : Q ⊆ X ∪ A := insert_subset pivot (fresh.trans subset_union_left)
  have pos : ∀ i ∈ Q, 0 < budget X A i := by
    intro i hi
    rcases mem_union.mp (sub hi) with x | y
    · simp [budget, x]
    · simp [budget, y]; split <;> decide
  obtain ⟨Y,ly,dy,ry⟩ := locate (by omega : 0 < K) a B left (by
    intro i hi
    have mem : i ∈ Q := mem_insert_of_mem hi
    simp [left, budget, mem, fresh hi])
  obtain ⟨N,ln,dn,rn⟩ := miss
  have ln' : Legal K left N := ln.mono (by
    intro i
    change budget (X \ Q) (A \ Q) i ≤ left i
    by_cases hu : i ∈ Q <;> simp [budget, left, mem_sdiff, hu])
  refine ⟨.node Q Y N, ⟨(card_insert_le _ _).trans size, pos, ly, ln'⟩,
    by rw [Tree.depth]; omega, ?_⟩
  intro D hd c
  rw [Tree.run]
  split
  next empty =>
    apply rn D _ c
    intro i hi
    have out : i ∉ Q := by
      intro inside
      have both : i ∈ Q ∩ D := mem_inter.mpr ⟨inside, hi⟩
      rw [empty] at both
      exact notMem_empty _ both
    rcases mem_union.mp (hd hi) with x | y
    · exact mem_union.mpr (Or.inl (mem_sdiff.mpr ⟨x, out⟩))
    · exact mem_union.mpr (Or.inr (mem_sdiff.mpr ⟨y, out⟩))
  next hit => exact ry D (nonempty_iff_ne_empty.mpr hit) c

private theorem take_some {n : ℕ} (S : Finset (Fin n)) (K h : ℕ) :
    ∃ B ⊆ S, B.card = min S.card (min (K-1) h) := by
  obtain ⟨B,_,sub,sz⟩ := exists_subsuperset_card_eq (empty_subset S)
    (by simp) (min_le_left S.card (min (K-1) h))
  exact ⟨B,sub,sz⟩

private theorem exhausted {n K h : ℕ} : Solve K (∅ : Finset (Fin n)) ∅ 1 h := by
  refine ⟨.leaf ∅, trivial, by simp [Tree.depth], ?_⟩
  intro D sub _
  have null : D = ∅ := by simpa using sub
  simp [Tree.run, null]

private theorem by_height {n K t h : ℕ} {X A : Finset (Fin n)}
    (cap : 1 ≤ K) (dis : Disjoint X A)
    (fit : X.card ≤ t + width K h) (depth : A.card + t = h) : Solve K X A 1 h := by
  induction h generalizing A X t with
  | zero =>
    rw [width] at fit
    have ha : A = ∅ := card_eq_zero.mp (by omega)
    have hx : X = ∅ := card_eq_zero.mp (by omega)
    subst X; subst A
    exact exhausted
  | succ h ih =>
    by_cases emptyA : A = ∅
    · subst A
      by_cases emptyX : X = ∅
      · subst X; exact exhausted
      obtain ⟨a,ha⟩ := nonempty_iff_ne_empty.mpr emptyX
      obtain ⟨B,sub,sz⟩ := take_some (X.erase a) K h
      have xB : B ⊆ X := sub.trans (erase_subset _ _)
      have aB : a ∉ B := fun mem => notMem_erase _ _ (sub mem)
      apply test (a := a) (mem_union.mpr (Or.inl ha)) xB (by omega) (by omega)
      rw [empty_sdiff]
      apply ih (t := h) (dis.mono_left sdiff_subset) _ (by simp)
      rw [card_sdiff_of_subset (insert_subset ha xB), card_insert_of_notMem aB]
      rw [card_erase_of_mem ha] at sz
      rw [card_empty] at depth
      rw [width] at fit
      omega
    · obtain ⟨a,ha⟩ := nonempty_iff_ne_empty.mpr emptyA
      obtain ⟨B,sub,sz⟩ := take_some X K h
      have ax : a ∉ X := disjoint_right.mp dis ha
      have ab : Disjoint A B := dis.symm.mono_right sub
      apply test (a := a) (mem_union.mpr (Or.inr ha)) sub (by omega) (by omega)
      rw [sdiff_insert_of_notMem ax, sdiff_insert, sdiff_eq_self_of_disjoint ab]
      have hp := card_pos.mpr (nonempty_iff_ne_empty.mpr emptyA)
      apply ih (t := t) (dis.mono sdiff_subset (erase_subset _ _)) _
        (by rw [card_erase_of_mem ha]; omega)
      rw [card_sdiff_of_subset sub]
      rw [width] at fit
      omega

end Last

/-- With at most one mark, prioritize the labels with one remaining use.
    A fresh label can serve as pivot once these are exhausted. -/
theorem last_wide {n K t : ℕ} {X A : Finset (Fin n)}
    (cap : 1 ≤ K) (dis : Disjoint X A) (fit : X.card ≤ t + width K (A.card + t)) :
    Solve K X A 1 (A.card+t) :=
  Last.by_height cap dis fit rfl

theorem last_slot {n K t : ℕ} {X A : Finset (Fin n)}
    (cap : K = 2 ∨ K = 3) (dis : Disjoint X A) (fit : Space K A.card X.card t) :
    Solve K X A 1 (A.card+t) := by
  have wh (j : ℕ) : j ≤ width K j + 1 ∧ (K = 3 → 2*j ≤ width K j + 3) := by
    induction j with
    | zero => simp [width]
    | succ j ih =>
      rw [width]
      have z : j = 0 → width K j = 0 := fun e => by rw [e,width]
      omega
  apply last_wide (by omega) dis
  have := wh (A.card + t)
  unfold Space at fit
  omega

end Twice

namespace Twice

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

namespace Pool

private def spend {n : ℕ} (Q : Finset (Fin n)) (r : Fin n → ℕ) (i : Fin n) :=
  if i ∈ Q then r i - 1 else r i

/-- Remove already identified marks from every remaining test and return
them as part of the answer at each leaf. -/
private def restore {n : ℕ} (C : Finset (Fin n)) : Tree n → Tree n
  | .leaf E => .leaf (C ∪ E)
  | .node Q Y N => .node (Q \ C) (restore C Y) (restore C N)

private theorem restore_run {n : ℕ} (C : Finset (Fin n)) (T : Tree n) (D : Finset (Fin n)) :
    (restore C T).run D = C ∪ T.run (D \ C) := by
  induction T with
  | leaf => rfl
  | node Q Y N iy ino =>
    have same : (Q \ C) ∩ D = Q ∩ (D \ C) := by
      rw [inter_comm, inter_sdiff_left_comm]
    rw [restore, Tree.run, Tree.run, same]
    split <;> assumption

private theorem restore_depth {n : ℕ} (C : Finset (Fin n)) (T : Tree n) :
    (restore C T).depth = T.depth := by
  induction T with
  | leaf => rfl
  | node Q Y N iy ino => rw [restore, Tree.depth, Tree.depth, iy, ino]

private theorem restore_legal {n K : ℕ} (C : Finset (Fin n)) {T : Tree n}
    {r : Fin n → ℕ} (legal : Legal K r T) : Legal K r (restore C T) := by
  induction T generalizing r with
  | leaf => trivial
  | node Q Y N iy ino =>
    obtain ⟨cap,live,ly,ln⟩ := legal
    have rem : ∀ i, spend Q r i ≤ spend (Q \ C) r i := by
      intro i
      by_cases h : i ∈ Q
      · simp only [spend,if_pos h]
        split <;> omega
      · simp [spend,h]
    exact ⟨(card_le_card sdiff_subset).trans cap,fun i hi => live i (mem_sdiff.mp hi).1,
      (iy ly).mono rem,(ino ln).mono rem⟩

/-- Read every label in R once, then continue according to the set B
of positive singleton answers. The continuation has a hard depth bound
even when B is inconsistent with the previous answers. -/
private theorem scan {n K h : ℕ} (R : Finset (Fin n)) (r : Fin n → ℕ)
    (P : Finset (Fin n) → Prop) (cap : 1 ≤ K) (live : ∀ i ∈ R, 0 < r i)
    (next : ∀ B : Finset (Fin n), ∃ T : Tree n, Legal K (spend R r) T ∧ T.depth ≤ h ∧
      ∀ D, P D → R ∩ D = B → T.run D = D) :
    ∃ T : Tree n, Legal K r T ∧ T.depth ≤ h + R.card ∧ ∀ D, P D → T.run D = D := by
  induction R using Finset.induction_on generalizing r P with
  | empty =>
    obtain ⟨T,lt,dt,ok⟩ := next ∅
    have same : spend (∅ : Finset (Fin n)) r = r := by funext i; simp [spend]
    rw [same] at lt
    exact ⟨T,lt,by simpa using dt,fun D hd => ok D hd (empty_inter _)⟩
  | @insert a R fresh ih =>
    let s := spend {a} r
    have left : ∀ i ∈ R, 0 < s i := by
      intro i hi
      have ne : i ≠ a := fun e => fresh (e ▸ hi)
      simpa [s,spend,ne] using live i (mem_insert_of_mem hi)
    have same : spend (insert a R) r = spend R s := by
      funext i
      by_cases e : i = a
      · subst i
        simp [spend,s,fresh]
      · simp [spend,s,e]
    rw [same] at next
    have yes : ∃ Y : Tree n, Legal K s Y ∧ Y.depth ≤ h + R.card ∧
        ∀ D, P D ∧ a ∈ D → Y.run D = D := by
      refine ih s (fun D => P D ∧ a ∈ D) left ?_
      intro B
      obtain ⟨T,lt,dt,ok⟩ := next (insert a B)
      exact ⟨T,lt,dt,fun D hd eq => ok D hd.1 (by rw [insert_inter_of_mem hd.2,eq])⟩
    have no : ∃ N : Tree n, Legal K s N ∧ N.depth ≤ h + R.card ∧
        ∀ D, P D ∧ a ∉ D → N.run D = D := by
      refine ih s (fun D => P D ∧ a ∉ D) left ?_
      intro B
      obtain ⟨T,lt,dt,ok⟩ := next B
      exact ⟨T,lt,dt,fun D hd eq => ok D hd.1 (by rw [insert_inter_of_notMem hd.2,eq])⟩
    obtain ⟨Y,ly,dy,oy⟩ := yes
    obtain ⟨N,ln,dn,on⟩ := no
    refine ⟨.node {a} Y N,⟨by simpa using cap,?_,ly,ln⟩,?_,?_⟩
    · intro i hi
      exact live i (mem_insert.mpr (.inl (mem_singleton.mp hi)))
    · rw [Tree.depth,card_insert_of_notMem fresh]
      omega
    · intro D hd
      rw [Tree.run]
      by_cases ad : a ∈ D
      · rw [singleton_inter_of_mem ad,if_neg (singleton_ne_empty a)]
        exact oy D ⟨hd,ad⟩
      · rw [singleton_inter_of_notMem ad,if_pos rfl]
        exact on D ⟨hd,ad⟩

/-- If the scan found no marks, the opening hit certifies p. Otherwise
p stays available for the continuation, with its single use left. -/
private theorem positive {n K b h : ℕ} {X A S : Finset (Fin n)} {p : Fin n}
    (pS : p ∈ S) (cap : S.card ≤ K) (dis : Disjoint S (X ∪ A))
    (pos : Solve K X (insert p A) (b-1) h) :
    ∃ Y : Tree n, Legal K (spend S (budget (X ∪ S) A)) Y ∧
      Y.depth ≤ h + (S.erase p).card ∧
      ∀ D, D ⊆ (X ∪ S) ∪ A ∧ D.card ≤ b ∧ (S ∩ D).Nonempty → Y.run D = D := by
  let r := spend S (budget (X ∪ S) A)
  have one : 1 ≤ K := (card_pos.mpr ⟨p,pS⟩).trans_le cap
  have pay : ∀ i ∈ S.erase p, 0 < r i := by
    intro i hi
    have hiS := (mem_erase.mp hi).2
    simp [r,spend,budget,hiS]
  have left : ∀ i, budget X (insert p A) i ≤ spend (S.erase p) r i := by
    intro i
    by_cases hi : i ∈ S
    · have out := disjoint_left.mp dis hi
      have nx : i ∉ X := fun hx => out (mem_union_left _ hx)
      have na : i ∉ A := fun ha => out (mem_union_right _ ha)
      by_cases e : i = p
      · subst i
        simp [r,spend,budget,hi,nx]
      · simp [r,spend,budget,hi,nx,na,e]
    · have ne : i ≠ p := fun e => hi (e.symm ▸ pS)
      simp [r,spend,budget,hi,ne]
  obtain ⟨T,lt,dt,ok⟩ := pos
  refine scan (S.erase p) r _ one pay ?_
  intro B
  let C := if B = ∅ then ({p} : Finset (Fin n)) else B
  refine ⟨restore C T, (restore_legal C lt).mono left, by rw [restore_depth]; exact dt, ?_⟩
  rintro D ⟨sub,small,hit⟩ seen
  have known : C ⊆ D ∧ C.Nonempty := by
    by_cases empty : B = ∅
    · obtain ⟨z,hz⟩ := hit
      obtain ⟨zs,zd⟩ := mem_inter.mp hz
      have eq : z = p := by
        by_contra ne
        have mem : z ∈ S.erase p ∩ D := mem_inter.mpr ⟨mem_erase.mpr ⟨ne,zs⟩,zd⟩
        rw [seen,empty] at mem
        exact notMem_empty _ mem
      subst z
      simp [C,empty,zd]
    · rw [show C = B from if_neg empty]
      exact ⟨seen ▸ inter_subset_right,nonempty_iff_ne_empty.mpr empty⟩
  have remaining : D \ C ⊆ X ∪ insert p A := by
    have bc : B ⊆ C := by by_cases e : B = ∅ <;> simp [C,e]
    intro i hi
    obtain ⟨id',ic⟩ := mem_sdiff.mp hi
    rcases mem_union.mp (sub id') with xs | ia
    · rcases mem_union.mp xs with ix | is
      · exact mem_union_left _ ix
      · by_cases e : i = p
        · exact mem_union_right _ (mem_insert.mpr (.inl e))
        have ib : i ∈ S.erase p ∩ D := mem_inter.mpr ⟨mem_erase.mpr ⟨e,is⟩,id'⟩
        exact False.elim (ic (bc (seen ▸ ib)))
    · exact mem_union_right _ (mem_insert_of_mem ia)
  have count : (D \ C).card ≤ b-1 := by
    rw [card_sdiff_of_subset known.1]
    have := card_pos.mpr known.2
    omega
  rw [restore_run,ok _ remaining count,union_sdiff_of_subset known.1]

end Pool

/-- Open a fresh pool with one test. A miss discards the whole pool.
A hit costs at most one further test per label other than p before the
smaller mark budget takes effect. -/
theorem open_pool {n K b h : ℕ} {X A S : Finset (Fin n)} {p : Fin n}
    (pS : p ∈ S) (cap : S.card ≤ K) (dis : Disjoint S (X ∪ A))
    (neg : Solve K X A b (h + S.card - 1))
    (pos : Solve K X (insert p A) (b-1) h) :
    Solve K (X ∪ S) A b (h + S.card) := by
  obtain ⟨Y,ly,dy,oy⟩ := Pool.positive pS cap dis pos
  obtain ⟨N,ln,dn,on⟩ := neg
  have left : ∀ i, budget X A i ≤ Pool.spend S (budget (X ∪ S) A) i := by
    intro i
    by_cases hi : i ∈ S
    · have out := disjoint_left.mp dis hi
      have nx : i ∉ X := fun hx => out (mem_union_left _ hx)
      have na : i ∉ A := fun ha => out (mem_union_right _ ha)
      simp [budget,Pool.spend,hi,nx,na]
    · simp [budget,Pool.spend,hi]
  refine ⟨.node S Y N,⟨cap,?_,ly,ln.mono left⟩,?_,?_⟩
  · intro i hi
    simp [budget,hi]
  · rw [Tree.depth]
    have := card_erase_add_one pS
    omega
  · intro D sub small
    rw [Tree.run]
    split
    · rename_i miss
      have disD := disjoint_iff_inter_eq_empty.mpr miss
      refine on D ?_ small
      intro i hi
      rcases mem_union.mp (sub hi) with xs | ia
      · exact mem_union_left _ ((mem_union.mp xs).resolve_right
          (fun is => disjoint_left.mp disD is hi))
      · exact mem_union_right _ ia
    · exact oy D ⟨sub,small,nonempty_iff_ne_empty.mpr ‹_›⟩

end Twice

namespace Twice
open Finset
/-- A singleton can always be read before following an unchanged plan
on the other inputs, regardless of its answer. -/
theorem prepend {n K b h : ℕ} {X A : Finset (Fin n)} {p : Fin n}
    (fresh : p ∉ X ∪ A) (cap : 1 ≤ K) (ok : Solve K X A b h) :
    Solve K (insert p X) A b (h+1) := by
  obtain ⟨T,leg,dep,run⟩ := ok
  have next : ∀ i, budget X A i ≤
      if i ∈ ({p} : Finset (Fin n)) then budget (insert p X) A i - 1
      else budget (insert p X) A i := by
    intro i
    by_cases e : i = p
    · subst i
      simp only [mem_union,not_or] at fresh
      simp [budget,fresh.1,fresh.2]
    simp [budget,e]
  have new := leg.mono next
  refine ⟨.node {p} (Pool.restore {p} T) T,
    ⟨by simpa,?_,Pool.restore_legal _ new,new⟩,?_,?_⟩
  · intro i hi
    obtain rfl := mem_singleton.mp hi
    simp [budget]
  · rw [Bio.group_testing_hu_hwang_wang_cutoff.Tree.depth,Pool.restore_depth]
    omega
  intro D sub card
  rw [insert_union] at sub
  have sd : D.erase p ⊆ X ∪ A := by
    intro i hi
    exact (mem_insert.mp (sub (mem_erase.mp hi).2)).resolve_left (mem_erase.mp hi).1
  have rr := run (D.erase p) sd (card_erase_le.trans card)
  rw [Bio.group_testing_hu_hwang_wang_cutoff.Tree.run]
  by_cases mem : p ∈ D
  · rw [singleton_inter_of_mem mem,if_neg (singleton_ne_empty _),Pool.restore_run,
      sdiff_singleton_eq_erase,rr,singleton_union,insert_erase mem]
  rw [singleton_inter_of_notMem mem, if_pos rfl]
  rwa [erase_eq_of_notMem mem] at rr

end Twice

namespace Twice

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

namespace Upper

/-- Read the remaining labels once each, carrying the marked labels
    already encountered to the leaves. -/
private theorem individual {n K : ℕ} (hk : 1 ≤ K) (R C : Finset (Fin n))
    (r : Fin n → ℕ) (live : ∀ i ∈ R, 0 < r i) :
    ∃ T : Tree n, Legal K r T ∧ T.depth ≤ R.card ∧
      ∀ D, T.run D = C ∪ (R ∩ D) := by
  induction R using Finset.induction_on generalizing C r with
  | empty => exact ⟨.leaf C, trivial, by simp [Tree.depth], by simp [Tree.run]⟩
  | @insert a R fresh ih =>
    let left := fun i => if i ∈ ({a} : Finset (Fin n)) then r i - 1 else r i
    have rest : ∀ i ∈ R, 0 < left i := by
      intro i hi
      have ne : i ≠ a := fun e => fresh (e ▸ hi)
      simpa [left,ne] using live i (mem_insert_of_mem hi)
    obtain ⟨Y,ly,dy,yes⟩ := ih (insert a C) left rest
    obtain ⟨N,ln,dn,no⟩ := ih C left rest
    refine ⟨.node {a} Y N, ⟨by simpa using hk, ?_, ly, ln⟩, ?_, ?_⟩
    · intro i hi
      exact live i (mem_insert.mpr (Or.inl (mem_singleton.mp hi)))
    · rw [Tree.depth, card_insert_of_notMem fresh]
      omega
    · intro D
      rw [Tree.run]
      by_cases ad : a ∈ D
      · rw [singleton_inter_of_mem ad, if_neg (singleton_ne_empty a), yes,
          insert_inter_of_mem ad, insert_union, union_insert]
      · rw [singleton_inter_of_notMem ad, if_pos rfl, no, insert_inter_of_notMem ad]

theorem scan_all {n K b t : ℕ} {X A : Finset (Fin n)}
    (hk : 1 ≤ K) (small : X.card ≤ t) : Solve K X A b (A.card+t) := by
  have live : ∀ i ∈ X ∪ A, 0 < budget X A i := by
    intro i hi
    rcases mem_union.mp hi with x | a
    · simp [budget,x]
    · simp [budget,a]; split <;> decide
  obtain ⟨T,lt,dt,ok⟩ := individual hk (X ∪ A) ∅ _ live
  refine ⟨T,lt,dt.trans ((card_union_le X A).trans (by omega)),?_⟩
  intro D sub _
  rw [ok, inter_eq_right.mpr sub, empty_union]

end Upper

/-- Whenever scanning does not fit, open a fresh pair or triple. A hit
    transfers one label to the one-use set and decreases the mark bound. -/
theorem build {n K d b t : ℕ} {X A : Finset (Fin n)}
    (cap : K = 2 ∨ K = 3) (hd : 4 ≤ d) (hb : 2 ≤ b) (count : A.card + b = d)
    (dis : Disjoint X A) (fit : Fits K d b X.card t) : Solve K X A b (A.card+t) := by
  induction t using Nat.strong_induction_on generalizing X A b with
  | h t ih =>
    by_cases small : X.card ≤ t
    · exact Upper.scan_all (by omega) small
    cases t with
    | zero =>
      unfold Fits at fit
      split at fit <;> omega
    | succ t =>
      obtain ⟨k,k2,kc,kx,kt,miss,hit,last⟩ :=
        upper_step cap hd hb (by omega) (Nat.lt_of_not_ge small) fit
      obtain ⟨S,_,sub,sz⟩ := exists_subsuperset_card_eq (empty_subset X) (by simp) kx
      obtain ⟨p,hp⟩ := card_pos.mp (show 0 < S.card by omega)
      have outside : Disjoint S (X \ S ∪ A) :=
        disjoint_union_right.mpr ⟨disjoint_right.mpr (fun _ h => (mem_sdiff.mp h).2),
          dis.mono_left sub⟩
      have free : Disjoint (X \ S) A := dis.mono_left sdiff_subset
      have after : Disjoint (X \ S) (insert p A) :=
        disjoint_insert_right.mpr ⟨fun h => (mem_sdiff.mp h).2 hp, free⟩
      have xc : (X \ S).card = X.card - k := by rw [card_sdiff_of_subset sub, sz]
      have ac : (insert p A).card = A.card + 1 :=
        card_insert_of_notMem (disjoint_left.mp dis (sub hp))
      have neg := ih t (by omega) hb count free (by rw [xc]; exact miss)
      have pos : Solve K (X \ S) (insert p A) (b-1) ((insert p A).card + (t-k)) := by
        by_cases edge : b = 2
        · rw [show b-1 = 1 by omega]
          apply last_slot cap after
          rw [show (insert p A).card = d-1 by omega, xc]
          exact last edge
        · exact ih (t-k) (by omega) (by omega) (by omega) after
            (by rw [xc]; exact hit (by omega))
      have total : (insert p A).card + (t-k) + S.card = A.card + (t+1) := by omega
      have tree := open_pool (h := (insert p A).card + (t-k)) hp (by omega)
        outside (by rw [total, Nat.add_succ, Nat.succ_sub_one]; exact neg) pos
      rwa [sdiff_union_of_subset sub, total] at tree

end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- X is untouched. Labels in A have one use left. Each group in G
is a disjoint pair or triple in A known to contain a mark. -/
structure State {n : ℕ} (X A : Finset (Fin n)) (G : Finset (Finset (Fin n))) : Prop where
  sep : Disjoint X A
  sub : ∀ H ∈ G, H ⊆ A
  sizes : ∀ H ∈ G, H.card = 2 ∨ H.card = 3
  apart : ∀ H ∈ G, ∀ L ∈ G, H ≠ L → Disjoint H L

def free {n : ℕ} (A : Finset (Fin n)) (G : Finset (Finset (Fin n))) : Finset (Fin n) :=
  A.filter fun a => ∀ H ∈ G, a ∉ H

def slots {n : ℕ} (A : Finset (Fin n)) (G : Finset (Finset (Fin n))) : ℕ :=
  G.card + (free A G).card

def Allowed {n : ℕ} (X A : Finset (Fin n)) (G : Finset (Finset (Fin n))) (b : ℕ)
    (D : Finset (Fin n)) : Prop :=
  D ⊆ X ∪ A ∧ D.card ≤ G.card + b ∧ ∀ H ∈ G, (H ∩ D).Nonempty

structure Works {n : ℕ} (K : ℕ) (T : Tree n) (X A : Finset (Fin n))
    (G : Finset (Finset (Fin n))) (b : ℕ) : Prop extends State X A G where
  fair : Legal K (budget X A) T
  separates : ∀ D E, Allowed X A G b D → Allowed X A G b E → T.run D = T.run E → D = E

theorem no_use {n K : ℕ} {T : Tree n} {r : Fin n → ℕ} (fair : Legal K r T)
    (D E : Finset (Fin n)) (agree : ∀ a, 0 < r a → (a ∈ D ↔ a ∈ E)) :
    T.run D = T.run E := by
  induction T generalizing r with
  | leaf => rfl
  | node Q Y N hy hn =>
    obtain ⟨_,pos,f,g⟩ := fair
    have eq : Q ∩ D = Q ∩ E := by
      ext a
      by_cases h : a ∈ Q
      · simp [h,agree a (pos a h)]
      · simp [h]
    have left : ∀ a : Fin n, 0 < (if a ∈ Q then r a - 1 else r a) → (a ∈ D ↔ a ∈ E) := by
      intro a hi
      apply agree
      split at hi <;> omega
    rw [Tree.run,Tree.run,eq]
    split
    · exact hn g left
    · exact hy f left

theorem small_cover {n : ℕ} {G : Finset (Finset (Fin n))} {R : Finset (Fin n)} (ok : ∀ H ∈ G, (H ∩ R).Nonempty) :
    ∃ D ⊆ R, D.card ≤ G.card ∧ ∀ H ∈ G, (H ∩ D).Nonempty := by
  induction G using Finset.induction_on with
  | empty => exact ⟨∅, empty_subset _,by simp,by simp⟩
  | @insert H G fresh ih =>
    obtain ⟨a,ha⟩ := ok H (mem_insert_self _ _)
    obtain ⟨ha,ar⟩ := mem_inter.mp ha
    obtain ⟨D,sub,card,all⟩ := ih (fun L h => ok L (mem_insert_of_mem h))
    refine ⟨insert a D, insert_subset ar sub, ?_, ?_⟩
    · rw [card_insert_of_notMem fresh]
      exact (card_insert_le _ _).trans (by omega)
    intro L h
    rcases mem_insert.mp h with rfl|h
    · exact ⟨a,mem_inter.mpr ⟨ha,mem_insert_self _ _⟩⟩
    obtain ⟨i,hi⟩ := all L h
    exact ⟨i,mem_inter.mpr ⟨(mem_inter.mp hi).1, mem_insert_of_mem (mem_inter.mp hi).2⟩⟩

theorem State.avoid {n : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))}
    (s : State X A G) (i : Fin n) :
    ∃ D ⊆ A.erase i, D.card ≤ G.card ∧ ∀ H ∈ G, (H ∩ D).Nonempty := by
  apply small_cover
  intro H h
  have sz := s.sizes H h
  have hl : (H.erase i).Nonempty := by
    rw [← card_pos]
    have := pred_card_le_card_erase (s := H) (a := i)
    omega
  obtain ⟨a,ha⟩ := hl
  obtain ⟨ne,mem⟩ := mem_erase.mp ha
  exact ⟨a,mem_inter.mpr ⟨mem,mem_erase.mpr ⟨ne,s.sub H h mem⟩⟩⟩

theorem plus_allowed {n b : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))}
    {D : Finset (Fin n)}
    (small : D ⊆ X ∪ A) (c : D.card < G.card+b) (cover : ∀ H ∈ G, (H ∩ D).Nonempty)
    {i : Fin n} (live : i ∈ X ∪ A) : Allowed X A G b (insert i D) := by
  refine ⟨insert_subset live small,(card_insert_le i D).trans c,?_⟩
  intro H h
  obtain ⟨a,ha⟩ := cover H h
  exact ⟨a,mem_inter.mpr ⟨(mem_inter.mp ha).1,mem_insert_of_mem (mem_inter.mp ha).2⟩⟩

theorem Works.uncertain {n K b : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))} {T : Tree n}
    (s : Works K T X A G b) (one : 1 ≤ b)
    {i : Fin n} (live : i ∈ X ∪ A) : 0 < T.depth := by
  obtain ⟨D,sub,c,cover⟩ := s.toState.avoid i
  have small : D ⊆ X ∪ A := fun _ ha => mem_union_right _ (mem_erase.mp (sub ha)).2
  have dif : insert i D ≠ D := by
    intro e
    have h : i ∈ D := e ▸ mem_insert_self i D
    exact (mem_erase.mp (sub h)).1 rfl
  have ad : Allowed X A G b D := ⟨small,by omega,cover⟩
  have ae : Allowed X A G b (insert i D) := plus_allowed small (by omega) cover live
  cases T with
  | leaf L => exact (dif (s.separates _ _ ae ad rfl)).elim
  | node Q Y N => simp only [Tree.depth]; omega

end Lower
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset


theorem Works.pool {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n}
    (s : Works K (.node Q Y N) X A G b) : Q ⊆ X ∪ A := by
  intro i hi
  have := s.fair.2.1 i hi
  unfold budget at this
  by_contra outside
  simp only [mem_union, not_or] at outside
  simp [outside.1,outside.2] at this

theorem Works.after {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n}
    {D E : Finset (Fin n)} (s : Works K (.node Q Y N) X A G b)
    (yes : (Q ∩ D).Nonempty) (other : (Q ∩ E).Nonempty)
    (eq : ∀ i, i ∉ Q ∩ A → (i ∈ D ↔ i ∈ E)) :
    (.node Q Y N : Tree n).run D = (.node Q Y N : Tree n).run E := by
  rw [Tree.run, Tree.run, if_neg yes.ne_empty, if_neg other.ne_empty]
  apply no_use s.fair.2.2.1
  intro i pi
  apply eq
  intro hi
  obtain ⟨iq, ia⟩ := mem_inter.mp hi
  have nx : i ∉ X := disjoint_right.mp s.sep ia
  simp [budget,iq,ia,nx] at pi

/-- A final use cannot share a pool with a second final use.
Even a fresh companion is impossible with two spare marks. -/
theorem Works.mask {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n} {a j : Fin n}
    (s : Works K (.node Q Y N) X A G b) (one : 1 ≤ b)
    (qa : a ∈ Q) (aa : a ∈ A) (qj : j ∈ Q) (ne : j ≠ a) :
    j ∉ A ∧ b = 1 := by
  obtain ⟨D,sub,c,cover⟩ := s.toState.avoid a
  have small : D ⊆ X ∪ A := fun _ ha => mem_union_right _ (mem_erase.mp (sub ha)).2
  have ja := s.pool qj
  have alive : a ∈ X ∪ A := mem_union_right _ aa
  have na : a ∉ D := fun h => (mem_erase.mp (sub h)).1 rfl
  have maskj : (Q ∩ insert j D).Nonempty := ⟨j,mem_inter.mpr ⟨qj,mem_insert_self _ _⟩⟩
  have maska (R : Finset (Fin n)) : (Q ∩ insert a R).Nonempty :=
    ⟨a,mem_inter.mpr ⟨qa,mem_insert_self _ _⟩⟩
  have aj : Allowed X A G b (insert j D) := plus_allowed small (by omega) cover ja
  constructor
  · intro old
    have ad : Allowed X A G b (insert a D) := plus_allowed small (by omega) cover alive
    have e := s.separates _ _ ad aj (s.after (maska D) maskj (by
      intro i out
      have ia : i ≠ a := fun h => out (h ▸ mem_inter.mpr ⟨qa,aa⟩)
      have ij : i ≠ j := fun h => out (h ▸ mem_inter.mpr ⟨qj,old⟩)
      simp [ia,ij]))
    have ha : a ∈ insert j D := e ▸ mem_insert_self a D
    exact na ((mem_insert.mp ha).resolve_left ne.symm)
  · by_contra bad
    have big : Allowed X A G b (insert a (insert j D)) :=
      plus_allowed aj.1 ((card_insert_le j D).trans_lt (by omega)) aj.2.2 alive
    have e := s.separates _ _ big aj (s.after (maska _) maskj (by
      intro i out
      have ia : i ≠ a := fun h => out (h ▸ mem_inter.mpr ⟨qa,aa⟩)
      simp [ia]))
    have ha : a ∈ insert j D := e ▸ mem_insert_self a _
    exact na ((mem_insert.mp ha).resolve_left ne.symm)

theorem Works.unique_old {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n} {a : Fin n}
    (s : Works K (.node Q Y N) X A G b) (one : 1 ≤ b)
    (qa : a ∈ Q) (aa : a ∈ A) : ∀ j ∈ Q, j ∈ A → j = a := by
  intro j h h'
  exact Classical.byContradiction fun ne => (s.mask one qa aa h ne).1 h'

theorem Works.alone {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n} {a : Fin n}
    (s : Works K (.node Q Y N) X A G b) (two : 2 ≤ b)
    (qa : a ∈ Q) (aa : a ∈ A) : Q = {a} := by
  apply eq_singleton_iff_unique_mem.mpr
  refine ⟨qa,fun j qj => ?_⟩
  by_contra ne
  have := (s.mask (by omega) qa aa qj ne).2
  omega

end Lower
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- In a negative subtree the queried labels are known clean. Erase
them from all further tests, keeping the shape of the subtree. -/
theorem omit_clean {n K : ℕ} (r : Fin n → ℕ) (T : Tree n) (fair : Legal K r T) (Q : Finset (Fin n)) :
    ∃ R : Tree n, R.depth = T.depth ∧ Legal K (fun i => if i ∈ Q then 0 else r i) R ∧
      ∀ D, Disjoint Q D → R.run D = T.run D := by
  induction T generalizing r with
  | leaf D => exact ⟨.leaf D,rfl,trivial,fun _ _ => rfl⟩
  | node S Y N iy ino =>
    obtain ⟨cap,p,c,d⟩ := fair
    obtain ⟨P,hP,cp,rp⟩ := iy _ c
    obtain ⟨M,hM,cm,rm⟩ := ino _ d
    refine ⟨.node (S \ Q) P M,by rw [Tree.depth,Tree.depth,hP,hM],?_,?_⟩
    · have same : (fun i => if i ∈ S \ Q then (if i ∈ Q then 0 else r i) - 1
              else (if i ∈ Q then 0 else r i)) =
          (fun i => if i ∈ Q then 0 else if i ∈ S then r i - 1 else r i) := by
        funext i
        by_cases hi : i ∈ Q <;> simp [hi]
      refine ⟨(card_le_card sdiff_subset).trans cap,?_,by rw [same]; exact cp,
        by rw [same]; exact cm⟩
      intro i hi
      obtain ⟨is,nq⟩ := mem_sdiff.mp hi
      simp [nq,p i is]
    intro D sep
    have eq : (S \ Q) ∩ D = S ∩ D := by
      ext i
      by_cases h : i ∈ D
      · simp [h,disjoint_right.mp sep h]
      · simp [h]
    rw [Tree.run,Tree.run,eq,rp _ sep,rm _ sep]

theorem Works.miss {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n}
    (s : Works K (.node Q Y N) X A G b)
    {R : Finset (Finset (Fin n))} (st : State (X \ Q) (A \ Q) R)
    (cr : R.card = G.card)
    (imp : ∀ D : Finset (Fin n), (∀ L ∈ R, (L ∩ D).Nonempty) → ∀ L ∈ G, (L ∩ D).Nonempty) :
    ∃ T, T.depth = N.depth ∧ Works K T (X \ Q) (A \ Q) R b := by
  obtain ⟨T,len,fair,run⟩ := omit_clean _ N s.fair.2.2.2 Q
  refine ⟨T,len,st,fair.mono ?_,?_⟩
  · intro i
    by_cases hi : i ∈ Q <;> simp [budget,hi]
  have recover : ∀ D, Allowed (X \ Q) (A \ Q) R b D →
      Allowed X A G b D ∧ (.node Q Y N : Tree n).run D = T.run D := by
    rintro D ⟨sub,c,h⟩
    rw [cr] at c
    rw [← union_sdiff_distrib] at sub
    have dis : Disjoint Q D := disjoint_left.mpr fun _ hi hd => (mem_sdiff.mp (sub hd)).2 hi
    refine ⟨⟨sub.trans sdiff_subset,c,imp _ h⟩,?_⟩
    rw [Tree.run,if_pos (disjoint_iff_inter_eq_empty.mp dis),run _ dis]
  intro D E hd he eq
  obtain ⟨ad,rd⟩ := recover _ hd
  obtain ⟨ae,re⟩ := recover _ he
  exact s.separates _ _ ad ae (by rw [rd,re,eq])

end Lower
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset


theorem State.other {n : ℕ} {X A H : Finset (Fin n)} {G : Finset (Finset (Fin n))} {a : Fin n}
    (s : State X A G)
    (hg : H ∈ G) (ah : a ∈ H) {L : Finset (Fin n)} (hl : L ∈ G.erase H) :
    L ⊆ A.erase a := by
  obtain ⟨ne,mem⟩ := mem_erase.mp hl
  intro i hi
  exact mem_erase.mpr ⟨fun e => disjoint_left.mp (s.apart _ mem _ hg ne) hi (e ▸ ah),
    s.sub _ mem hi⟩

/-- If the query touches a pending group at a, place a mark at a.
Any untouched companions now have one use left. -/
theorem Works.active {n K b : ℕ} {X A Q H : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n} {a : Fin n}
    (s : Works K (.node Q Y N) X A G b) (one : 1 ≤ b)
    (hg : H ∈ G) (ah : a ∈ H) (qa : a ∈ Q) :
    Works K Y (X \ Q) (A.erase a ∪ (Q ∩ X)) (G.erase H) b := by
  have aa := s.sub _ hg ah
  have ax := disjoint_right.mp s.sep aa
  let U := X \ Q
  let V := A.erase a ∪ (Q ∩ X)
  have va : a ∉ U ∪ V := by simp [U,V,qa,ax]
  have st : State U V (G.erase H) := by
    constructor
    · apply disjoint_left.mpr
      intro i iu iv
      obtain ⟨ix,nq⟩ := mem_sdiff.mp iu
      rcases mem_union.mp iv with ia|iq
      · exact disjoint_left.mp s.sep ix (mem_erase.mp ia).2
      exact nq (mem_inter.mp iq).1
    · exact fun _ hl _ h => mem_union_left _ (s.toState.other hg ah hl h)
    · exact fun _ hl => s.sizes _ (mem_erase.mp hl).2
    · exact fun _ hl _ hm => s.apart _ (mem_erase.mp hl).2 _ (mem_erase.mp hm).2
  have zero : (if a ∈ Q then budget X A a - 1 else budget X A a) = 0 := by
    simp [budget,qa,ax,aa]
  have lift : ∀ D, Allowed U V (G.erase H) b D →
      Allowed X A G b (insert a D) ∧ (.node Q Y N : Tree n).run (insert a D) = Y.run D := by
    rintro D ⟨sub,c,hits⟩
    refine ⟨⟨insert_subset (mem_union_right _ aa) ?_,?_,?_⟩,?_⟩
    · intro i hi
      rcases mem_union.mp (sub hi) with iu|iv
      · exact mem_union_left _ (mem_sdiff.mp iu).1
      rcases mem_union.mp iv with ia|iq
      · exact mem_union_right _ (mem_erase.mp ia).2
      exact mem_union_left _ (mem_inter.mp iq).2
    · have := card_erase_add_one hg
      exact (card_insert_le a D).trans (by omega)
    · intro L hl
      by_cases e : L = H
      · subst L
        exact ⟨a,mem_inter.mpr ⟨ah,mem_insert_self _ _⟩⟩
      obtain ⟨i,hi⟩ := hits _ (mem_erase.mpr ⟨e,hl⟩)
      obtain ⟨il,id⟩ := mem_inter.mp hi
      exact ⟨i,mem_inter.mpr ⟨il,mem_insert_of_mem id⟩⟩
    · have yes : (Q ∩ insert a D).Nonempty := ⟨a,mem_inter.mpr ⟨qa,mem_insert_self _ _⟩⟩
      rw [Tree.run,if_neg yes.ne_empty]
      apply no_use s.fair.2.2.1
      intro i p
      have ne : i ≠ a := fun e => by subst i; omega
      simp [ne]
  refine ⟨st,s.fair.2.2.1.mono ?_,?_⟩
  · intro i
    by_cases hi : i ∈ Q
    · by_cases ix : i ∈ X
      · simp [budget,hi,ix]
      by_cases ia : i ∈ A
      · have e := s.unique_old one qa aa i hi ia
        subst i
        simp [budget,ax,qa,aa]
      simp [budget,ix,ia,hi]
    · have ne : i ≠ a := fun e => hi (e ▸ qa)
      simp [budget,hi,ne]
  · intro D E ad ae eq
    obtain ⟨d,rd⟩ := lift D ad
    obtain ⟨e,re⟩ := lift E ae
    have h := s.separates _ _ d e (by rw [rd,re,eq])
    have nd : a ∉ D := fun hd => va (ad.1 hd)
    have ne : a ∉ E := fun he => va (ae.1 he)
    simpa [nd,ne] using congrArg (fun L : Finset (Fin n) => L.erase a) h

end Lower
end Twice

namespace Twice.Lower

open Finset

-- Removing a group frees precisely its surviving members.
private theorem State.freed {n : ℕ} {X A H : Finset (Fin n)} {G : Finset (Finset (Fin n))}
    {a : Fin n} (s : State X A G) (hg : H ∈ G) (ah : a ∈ H) :
    free (A.erase a) (G.erase H) = free A G ∪ H.erase a := by
  ext i
  constructor
  · intro h
    obtain ⟨ia,out⟩ := mem_filter.mp h
    obtain ⟨ne,mem⟩ := mem_erase.mp ia
    by_cases ih : i ∈ H
    · exact mem_union_right _ (mem_erase.mpr ⟨ne,ih⟩)
    refine mem_union_left _ (mem_filter.mpr ⟨mem,?_⟩)
    intro L hl
    by_cases eq : L = H
    · exact eq.symm ▸ ih
    exact out L (mem_erase.mpr ⟨eq,hl⟩)
  · intro h
    rcases mem_union.mp h with old | new
    · obtain ⟨ia,out⟩ := mem_filter.mp old
      have ne : i ≠ a := fun eq => out H hg (eq.symm ▸ ah)
      exact mem_filter.mpr ⟨mem_erase.mpr ⟨ne,ia⟩,fun L hl => out L (mem_of_mem_erase hl)⟩
    refine mem_filter.mpr ⟨erase_subset_erase a (s.sub H hg) new,?_⟩
    intro L hl
    obtain ⟨ne,lg⟩ := mem_erase.mp hl
    exact disjoint_left.mp (s.apart H hg L lg ne.symm) (mem_of_mem_erase new)

/-- After removing a member of a triple, the remaining pair still
represents the original group. -/
theorem State.trim {n : ℕ} {X A H : Finset (Fin n)} {G : Finset (Finset (Fin n))}
    {a : Fin n} (s : State X A G) (hg : H ∈ G) (ah : a ∈ H) (three : H.card = 3) :
    ∃ R : Finset (Finset (Fin n)), State X (A.erase a) R ∧ R.card = G.card ∧
      slots (A.erase a) R ≤ slots A G ∧
      ∀ D : Finset (Fin n), (∀ L ∈ R, (L ∩ D).Nonempty) → ∀ L ∈ G, (L ∩ D).Nonempty := by
  let R := insert (H.erase a) (G.erase H)
  have size : (H.erase a).card = 2 := by rw [card_erase_of_mem ah,three]
  have apart : ∀ L ∈ G.erase H, Disjoint H L := by
    intro L hl
    obtain ⟨ne,mem⟩ := mem_erase.mp hl
    exact s.apart H hg L mem ne.symm
  have small : ∀ L ∈ G.erase H, Disjoint (H.erase a) L :=
    fun L hl => (apart L hl).mono_left (erase_subset _ _)
  have fresh : H.erase a ∉ G.erase H := by
    intro h
    have ne : (H.erase a).Nonempty := card_pos.mp (by omega)
    exact ne.ne_empty (disjoint_self.mp (small _ h))
  have same : R.card = G.card := by
    unfold R
    rw [card_insert_of_notMem fresh,card_erase_of_mem hg]
    have := card_pos.mpr (show G.Nonempty from ⟨H,hg⟩)
    omega
  refine ⟨R, ⟨s.sep.mono_right (erase_subset _ _), ?_, ?_, ?_⟩, same, ?_, ?_⟩
  · intro L hl
    rcases mem_insert.mp hl with rfl | old
    · exact erase_subset_erase _ (s.sub H hg)
    exact subset_erase.mpr ⟨s.sub L (mem_of_mem_erase old),disjoint_left.mp (apart L old) ah⟩
  · intro L hl
    rcases mem_insert.mp hl with rfl | old
    · exact Or.inl size
    exact s.sizes L (mem_of_mem_erase old)
  · intro L hl M hm ne
    rcases mem_insert.mp hl with rfl | old
    · exact small M ((mem_insert.mp hm).resolve_left ne.symm)
    rcases mem_insert.mp hm with rfl | other
    · exact (small L old).symm
    exact s.apart L (mem_of_mem_erase old) M (mem_of_mem_erase other) ne
  · unfold slots
    rw [same]
    apply Nat.add_le_add_left
    apply card_le_card
    intro i h
    obtain ⟨ia,out⟩ := mem_filter.mp h
    have old : i ∈ free (A.erase a) (G.erase H) :=
      mem_filter.mpr ⟨ia,fun L hl => out L (mem_insert_of_mem hl)⟩
    rw [s.freed hg ah] at old
    exact (mem_union.mp old).resolve_right (out _ (mem_insert_self _ _))
  · intro D cover L hl
    by_cases eq : L = H
    · subst L
      exact (cover _ (mem_insert_self _ _)).mono (inter_subset_inter (erase_subset _ _) (Subset.refl _))
    exact cover L (mem_insert_of_mem (mem_erase.mpr ⟨eq,hl⟩))

/-- Deleting a pair after removing one of its members introduces just
one free label, paid for by the removed group's slot. -/
theorem State.slot_pair {n : ℕ} {X A H : Finset (Fin n)} {G : Finset (Finset (Fin n))}
    {a : Fin n} (s : State X A G) (hg : H ∈ G) (ah : a ∈ H) (two : H.card = 2) :
    slots (A.erase a) (G.erase H) ≤ slots A G := by
  unfold slots
  rw [s.freed hg ah,card_erase_of_mem hg]
  have bound := card_union_le (free A G) (H.erase a)
  rw [card_erase_of_mem ah,two] at bound
  have := card_pos.mpr (show G.Nonempty from ⟨H,hg⟩)
  omega

end Twice.Lower

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset


theorem Works.fresh_miss {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n}
    (s : Works K (.node Q Y N) X A G b) (clear : Disjoint Q A) :
    ∃ T, T.depth = N.depth ∧ Works K T (X \ Q) A G b := by
  have dif : A \ Q = A := sdiff_eq_self_of_disjoint clear.symm
  have st : State (X \ Q) (A \ Q) G := by
    rw [dif]
    exact ⟨s.sep.mono_left sdiff_subset,s.sub,s.sizes,s.apart⟩
  simpa only [dif] using s.miss st rfl (fun _ h => h)

theorem Works.free_miss {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n} {a : Fin n}
    (s : Works K (.node Q Y N) X A G b) (one : 1 ≤ b)
    (qa : a ∈ Q) (fa : a ∈ free A G) :
    slots (A.erase a) G + 1 = slots A G ∧
      ∃ T, T.depth = N.depth ∧ Works K T (X \ Q) (A.erase a) G b := by
  obtain ⟨aa,out⟩ := mem_filter.mp fa
  have dif : A \ Q = A.erase a := by
    ext i
    rw [mem_sdiff,mem_erase]
    exact ⟨fun ⟨h,hi⟩ => ⟨fun e => hi (e ▸ qa),h⟩,
      fun ⟨e,h⟩ => ⟨h,fun q => e (s.unique_old one qa aa i q h)⟩⟩
  have st : State (X \ Q) (A \ Q) G := by
    rw [dif]
    refine ⟨(s.sep.mono_left sdiff_subset).mono_right (erase_subset _ _),?_,s.sizes,s.apart⟩
    intro H h i hi
    exact mem_erase.mpr ⟨fun e => out H h (e ▸ hi),s.sub _ h hi⟩
  refine ⟨?_,by simpa only [dif] using s.miss st rfl (fun _ h => h)⟩
  have same : free (A.erase a) G = (free A G).erase a := by
    ext
    simp only [free,mem_filter,mem_erase,and_assoc]
  unfold slots
  rw [same,add_assoc,card_erase_add_one fa]

theorem Works.solo {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n} {a : Fin n}
    (s : Works K (.node Q Y N) X A G b) (one : 1 ≤ b)
    (qa : a ∈ Q) (aa : a ∈ A) (alone : Q = {a}) :
    ∃ T R, T.depth ≤ max Y.depth N.depth ∧ Works K T X (A.erase a) R b ∧
      slots (A.erase a) R ≤ slots A G := by
  have ax := disjoint_right.mp s.sep aa
  have dx : X \ Q = X := by rw [alone,sdiff_singleton_eq_erase,erase_eq_of_notMem ax]
  by_cases cover : ∃ H ∈ G, a ∈ H
  · obtain ⟨H,hg,ah⟩ := cover
    rcases s.sizes H hg with two|three
    · have w := s.active one hg ah qa
      have empty : Q ∩ X = ∅ := by rw [alone,singleton_inter_of_notMem ax]
      rw [dx,empty,union_empty] at w
      exact ⟨Y,_,le_max_left _ _,w,s.toState.slot_pair hg ah two⟩
    · obtain ⟨R,st,card,sl,imp⟩ := s.toState.trim hg ah three
      have da : A \ Q = A.erase a := by rw [alone,sdiff_singleton_eq_erase]
      obtain ⟨T,depth,w⟩ := s.miss (show State (X \ Q) (A \ Q) R by rwa [dx,da]) card imp
      rw [dx,da] at w
      exact ⟨T,R,depth.le.trans (le_max_right _ _),w,sl⟩
  · have fa : a ∈ free A G := mem_filter.mpr ⟨aa, fun H h ah => cover ⟨H,h,ah⟩⟩
    obtain ⟨sl,T,depth,w⟩ := s.free_miss one qa fa
    rw [dx] at w
    exact ⟨T,G,depth.le.trans (le_max_right _ _),w,by omega⟩

end Lower
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

theorem Works.fresh_hit {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n}
    (s : Works K (.node Q Y N) X A G b)
    (clear : Disjoint Q A) (one : 1 ≤ b) (two : 2 ≤ Q.card) (three : Q.card ≤ 3) :
    slots (A ∪ Q) (insert Q G) = slots A G + 1 ∧
    Works K Y (X \ Q) (A ∪ Q) (insert Q G) (b-1) := by
  have qx : Q ⊆ X := fun i hi =>
    (mem_union.mp (s.pool hi)).resolve_right (disjoint_left.mp clear hi)
  have fresh : Q ∉ G := by
    intro q
    obtain ⟨i,hi⟩ := card_pos.mp (show 0 < Q.card by omega)
    exact disjoint_left.mp clear hi (s.sub _ q hi)
  have card := card_insert_of_notMem fresh
  have sf : free (A ∪ Q) (insert Q G) = free A G := by
    ext i
    by_cases qi : i ∈ Q
    · simp [free,qi,disjoint_left.mp clear qi]
    · simp [free,qi]
  refine ⟨by unfold slots; rw [sf,card]; omega,?_,s.fair.2.2.1.mono ?_,?_⟩
  · refine ⟨disjoint_union_right.mpr ⟨s.sep.mono_left sdiff_subset,sdiff_disjoint⟩,?_,?_,?_⟩
    · intro H hg
      rcases mem_insert.mp hg with rfl | hold
      · exact subset_union_right
      exact (s.sub _ hold).trans subset_union_left
    · intro H h
      rcases mem_insert.mp h with rfl | h
      · omega
      exact s.sizes _ h
    · intro H h L l ne
      rcases mem_insert.mp h with rfl | h <;> rcases mem_insert.mp l with eq | l
      · exact (ne eq.symm).elim
      · exact clear.mono_right (s.sub _ l)
      · subst L
        exact clear.symm.mono_left (s.sub _ h)
      · exact s.apart _ h _ l ne
  · intro i
    by_cases h : i ∈ Q
    · simp [budget,h,qx h]
    · simp [budget,h]
  have valid : ∀ D, Allowed (X \ Q) (A ∪ Q) (insert Q G) (b-1) D →
      Allowed X A G b D ∧ (Q ∩ D).Nonempty := by
    rintro D ⟨sub,c,g⟩
    refine ⟨⟨sub.trans ?_,by omega,fun _ h => g _ (mem_insert_of_mem h)⟩,
      g Q (mem_insert_self _ _)⟩
    exact union_subset (sdiff_subset.trans subset_union_left)
      (union_subset subset_union_right (qx.trans subset_union_left))
  intro D E hd he eq
  obtain ⟨ad,d⟩ := valid D hd
  obtain ⟨ae,e⟩ := valid E he
  exact s.separates D E ad ae (by rw [Tree.run,Tree.run,if_neg d.ne_empty,if_neg e.ne_empty,eq])

end Lower
end Twice

namespace Twice.Lower

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A tree separating an indexed family has at least one leaf per index. -/
private theorem index_bound {n : ℕ} {α : Type} (T : Tree n) (I : Finset α)
    (f : α → Finset (Fin n))
    (sep : ∀ i ∈ I, ∀ j ∈ I, T.run (f i) = T.run (f j) → i = j) :
    I.card ≤ 2 ^ T.depth := by
  classical
  induction T generalizing I with
  | leaf =>
    rw [Tree.depth,pow_zero]
    exact card_le_one.mpr (fun i hi j hj => sep i hi j hj rfl)
  | node Q Y N iy ino =>
    let miss (i : α) := Q ∩ f i = ∅
    have no : (I.filter miss).card ≤ 2 ^ N.depth := by
      apply ino
      intro i hi j hj eq
      obtain ⟨hi,mi⟩ := mem_filter.mp hi
      obtain ⟨hj,mj⟩ := mem_filter.mp hj
      apply sep i hi j hj
      rwa [Tree.run,Tree.run,if_pos mi,if_pos mj]
    have yes : (I.filter (fun i => ¬ miss i)).card ≤ 2 ^ Y.depth := by
      apply iy
      intro i hi j hj eq
      obtain ⟨hi,mi⟩ := mem_filter.mp hi
      obtain ⟨hj,mj⟩ := mem_filter.mp hj
      apply sep i hi j hj
      rwa [Tree.run,Tree.run,if_neg mi,if_neg mj]
    have sum := card_filter_add_card_filter_not (s := I) miss
    have left := yes.trans (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ N.depth))
    have right := no.trans (Nat.pow_le_pow_right (by decide) (Nat.le_max_right Y.depth _))
    rw [Tree.depth,Nat.add_comm 1,Nat.pow_succ]
    omega

private theorem positive_indices {n K b : ℕ} {Q X A : Finset (Fin n)}
    {G : Finset (Finset (Fin n))} {Y N : Tree n} {α : Type}
    (s : Works K (.node Q Y N) X A G b) (I : Finset α) (f : α → Finset (Fin n))
    (ok : ∀ i ∈ I, Allowed X A G b (f i) ∧ (Q ∩ f i).Nonempty)
    (distinct : ∀ i ∈ I, ∀ j ∈ I, f i = f j → i = j) :
    I.card ≤ 2 ^ Y.depth := by
  apply index_bound Y I f
  intro i hi j hj eq
  obtain ⟨ai,pi⟩ := ok i hi
  obtain ⟨aj,pj⟩ := ok j hj
  apply distinct i hi j hj
  apply s.separates _ _ ai aj
  rwa [Tree.run,Tree.run,if_neg pi.ne_empty,if_neg pj.ne_empty]

/-- In at most two slots, mixing a free old label with fresh labels
already forces many distinguishable inputs down the positive branch. -/
theorem Works.free_mix {n K b : ℕ} {Q X A : Finset (Fin n)}
    {G : Finset (Finset (Fin n))} {Y N : Tree n} {a : Fin n}
    (s : Works K (.node Q Y N) X A G b) (one : 1 ≤ b) (small : slots A G ≤ 2)
    (fa : a ∈ free A G) (aq : a ∈ Q) (time : 1 + Y.depth ≤ A.card) :
    (Q ∩ X).card + 1 ≤ slots A G := by
  let J := insert a (Q ∩ X)
  have aa := (mem_filter.mp fa).1
  have ax := disjoint_left.mp s.sep.symm aa
  have size : J.card = (Q ∩ X).card + 1 :=
    card_insert_of_notMem (fun h => ax (mem_inter.mp h).2)
  have live : J ⊆ X ∪ A :=
    insert_subset (mem_union_right _ aa) (inter_subset_right.trans subset_union_left)
  have tested : J ⊆ Q := insert_subset aq inter_subset_left
  have fp : 1 ≤ (free A G).card := card_pos.mpr ⟨a,fa⟩
  unfold slots at small ⊢
  by_cases empty : G = ∅
  · subst G
    have all : free A ∅ = A := by simp [free]
    rw [all,card_empty] at small ⊢
    have bound : J.card ≤ 2 ^ Y.depth := by
      refine positive_indices s J (fun i => {i}) ?_ ?_
      · intro i hi
        exact ⟨⟨singleton_subset_iff.mpr (live hi),by simpa using one,by simp⟩,
          ⟨i,mem_inter.mpr ⟨tested hi,mem_singleton_self _⟩⟩⟩
      · exact fun _ _ _ _ eq => singleton_inj.mp eq
    have cases : Y.depth = 0 ∨ Y.depth = 1 := by omega
    rcases cases with e | e <;> rw [e] at bound <;> norm_num at bound <;> omega
  have count : G.card = 1 := by
    have := card_pos.mpr (nonempty_iff_ne_empty.mpr empty)
    omega
  obtain ⟨H,rfl⟩ := card_eq_one.mp count
  have three := s.sizes H (mem_singleton_self _)
  have ha := s.sub H (mem_singleton_self _)
  have old : free A {H} = A \ H := by ext i; simp [free]
  have fin := card_sdiff_add_card_eq_card ha
  rw [old] at small fp ⊢
  rw [card_singleton] at small ⊢
  have separate : ∀ i ∈ J, i ∉ H := by
    intro i hi
    rcases mem_insert.mp hi with rfl | hx
    · exact (mem_filter.mp fa).2 H (mem_singleton_self _)
    · exact fun mem => disjoint_left.mp s.sep (mem_inter.mp hx).2 (ha mem)
  -- Each incidence of an index in J and a mark in the one old group
  -- gives a different allowed two-mark input.
  have bound : J.card * H.card ≤ 2 ^ H.card := by
    rw [← card_product]
    refine le_trans (positive_indices s (J ×ˢ H) (fun ij => {ij.1,ij.2}) ?_ ?_)
      (Nat.pow_le_pow_right (by decide) (by omega))
    · rintro ⟨i,j⟩ h
      obtain ⟨hi,hj⟩ := mem_product.mp h
      refine ⟨plus_allowed (D := {j}) (singleton_subset_iff.mpr (mem_union_right _ (ha hj)))
        (by rw [card_singleton,card_singleton]; omega) ?_ (live hi),
        ⟨i,mem_inter.mpr ⟨tested hi,mem_insert_self _ _⟩⟩⟩
      intro L hL
      have e := mem_singleton.mp hL
      subst L
      exact ⟨j,mem_inter.mpr ⟨hj,mem_singleton_self _⟩⟩
    · rintro ⟨i,j⟩ h ⟨k,l⟩ h' eq
      obtain ⟨hi,hj⟩ := mem_product.mp h
      obtain ⟨hk,hl⟩ := mem_product.mp h'
      change ({i,j} : Finset (Fin n)) = {k,l} at eq
      have mem : i ∈ ({k,l} : Finset (Fin n)) := eq ▸ mem_insert_self i {j}
      have e : i = k := (mem_insert.mp mem).resolve_right fun il =>
        separate i hi ((mem_singleton.mp il).symm ▸ hl)
      subst k
      rw [pair_comm i j,pair_comm i l] at eq
      have ne : j ∉ ({i} : Finset (Fin n)) := fun ji =>
        separate i hi (mem_singleton.mp ji ▸ hj)
      exact Prod.ext rfl ((insert_inj ne).mp eq)
  rcases three with e | e <;> rw [e] at bound <;> norm_num at bound <;> omega

end Twice.Lower

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset


/-- Each label with one use left costs one more test in the worst case.
Answer an unresolved group positively on its first member tested. -/
theorem Works.debt {n K b : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))} {T : Tree n}
    (s : Works K T X A G b) (one : 1 ≤ b) :
    A.card ≤ T.depth := by
  suffices ∀ u : ℕ, T.depth ≤ u → A.card ≤ u from this _ le_rfl
  intro u
  induction u using Nat.strong_induction_on generalizing T X A G with
  | h u ih =>
    intro bound
    by_cases done : A = ∅
    · simp [done]
    obtain ⟨i,hi⟩ := nonempty_iff_ne_empty.mpr done
    have pos := s.uncertain one (mem_union_right X hi)
    cases T with
    | leaf L => simp [Tree.depth] at pos
    | node Q Y N =>
      rw [Tree.depth] at bound
      by_cases clean : Disjoint Q A
      · obtain ⟨R,dep,w⟩ := s.fresh_miss clean
        exact (ih R.depth (by omega) w le_rfl).trans (by omega)
      obtain ⟨a,qa,aa⟩ := not_disjoint_iff.mp clean
      have pay := card_erase_add_one aa
      by_cases act : ∃ H ∈ G, a ∈ H
      · obtain ⟨H,hg,ah⟩ := act
        have w := s.active one hg ah qa
        have lower := ih Y.depth (by omega) w le_rfl
        have small : (A.erase a).card ≤ Y.depth := (card_le_card subset_union_left).trans lower
        omega
      · have fa : a ∈ free A G := mem_filter.mpr ⟨aa,fun H h ah => act ⟨H,h,ah⟩⟩
        obtain ⟨_,R,dep,w⟩ := s.free_miss one qa fa
        have lower := ih R.depth (by omega) w le_rfl
        omega

end Lower
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- With no tests beyond the old labels and at most three slots,
there is room for zero, zero, one, or three fresh labels respectively. -/
theorem Works.tight {n K b : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))} {T : Tree n}
    (s : Works K T X A G b) (one : 1 ≤ b) (cap3 : K ≤ 3) (small : slots A G ≤ 3)
    (time : T.depth ≤ A.card) : X.card ≤ 2 * slots A G - 3 := by
  generalize eq : A.card = u at time
  induction u using Nat.strong_induction_on generalizing T X A G with
  | h u ih =>
    by_cases done : X = ∅
    · simp [done]
    obtain ⟨i,hi⟩ := nonempty_iff_ne_empty.mpr done
    have pos := s.uncertain one (mem_union_left A hi)
    cases T with
    | leaf L => simp [Tree.depth] at pos
    | node Q Y N =>
      rw [Tree.depth] at time
      by_cases clean : Disjoint Q A
      · obtain ⟨R,dep,w⟩ := s.fresh_miss clean
        have low := w.debt one
        omega
      obtain ⟨a,qa,aa⟩ := not_disjoint_iff.mp clean
      have pay := card_erase_add_one aa
      by_cases act : ∃ H ∈ G, a ∈ H
      · obtain ⟨H,hg,ah⟩ := act
        have w := s.active one hg ah qa
        have low := w.debt one
        have sep : Disjoint (A.erase a) (Q ∩ X) :=
          (s.sep.symm.mono_left (erase_subset _ _)).mono_right inter_subset_right
        rw [card_union_of_disjoint sep] at low
        have cleanX : Disjoint Q X := disjoint_iff_inter_eq_empty.mpr (card_eq_zero.mp (by omega))
        have alone : Q = {a} := by
          apply eq_singleton_iff_unique_mem.mpr
          exact ⟨qa,fun j qj => s.unique_old one qa aa j qj
            ((mem_union.mp (s.pool qj)).resolve_left (disjoint_left.mp cleanX qj))⟩
        obtain ⟨P,R,depth,ok,sl⟩ := s.solo one qa aa alone
        have prev := ih (A.erase a).card (by omega) ok (by omega) rfl (by omega)
        omega
      · have fa : a ∈ free A G := mem_filter.mpr ⟨aa,fun H h ah => act ⟨H,h,ah⟩⟩
        obtain ⟨sl,R,depth,w⟩ := s.free_miss one qa fa
        have prev := ih (A.erase a).card (by omega) w (by omega) rfl (by omega)
        have cnt : (X \ Q).card + (Q ∩ X).card = X.card := by
          rw [inter_comm]
          exact card_sdiff_add_card_inter _ _
        by_cases tiny : slots A G ≤ 2
        · have bound := s.free_mix one tiny fa qa (by omega)
          omega
        have ax := disjoint_right.mp s.sep aa
        have few : (Q ∩ X).card + 1 ≤ Q.card := by
          have na : a ∉ Q ∩ X := fun h => ax (mem_inter.mp h).2
          rw [← card_insert_of_notMem na]
          exact card_le_card (insert_subset qa inter_subset_left)
        have cap := s.fair.1
        omega

end Lower
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A general necessary condition. One test per old label is already
committed. A fresh positive pool uses up one spare mark and adds
all its labels to this commitment. -/
theorem Works.necessary {n K b : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))} {T : Tree n}
    {d t : ℕ} (s : Works K T X A G b)
    (cap : K = 2 ∨ K = 3) (hd : 4 ≤ d) (hb : 2 ≤ b)
    (slots_ok : slots A G + b ≤ d) (time : T.depth ≤ A.card + t) :
    Fits K d b X.card t := by
  suffices ∀ u : ℕ, T.depth ≤ u → Fits K d b X.card t from this T.depth le_rfl
  intro u
  induction u using Nat.strong_induction_on generalizing X A G T b t with
  | h u ih =>
    intro bound
    by_cases done : X = ∅
    · exact Or.inl (by simp [done])
    obtain ⟨i,hi⟩ := nonempty_iff_ne_empty.mpr done
    have pos := s.uncertain (by omega) (mem_union_left A hi)
    cases T with
    | leaf L => simp [Tree.depth] at pos
    | node Q Y N =>
      rw [Tree.depth] at time bound
      by_cases clean : Disjoint Q A
      · have qx : Q ⊆ X := fun j hj =>
          (mem_union.mp (s.pool hj)).resolve_right (disjoint_left.mp clean hj)
        have rest := card_sdiff_of_subset qx
        obtain ⟨R,dep,miss⟩ := s.fresh_miss clean
        have low := miss.debt (by omega)
        cases t with
        | zero => omega
        | succ t =>
          have neg := ih R.depth (by omega) miss hb slots_ok
            (show R.depth ≤ A.card + t by omega) le_rfl
          rw [rest] at neg
          have kc := s.fair.1
          refine lower_step cap hd hb (by omega) (card_le_card qx) kc neg ?_
          intro large
          obtain ⟨sl,yes⟩ := s.fresh_hit clean (by omega) large (by omega)
          have old := yes.debt (by omega)
          have sz := card_union_of_disjoint clean.symm
          refine ⟨by omega,?_,?_⟩
          · intro more
            rw [← rest]
            exact ih Y.depth (by omega) yes (by omega) (by omega) (by omega) le_rfl
          · intro edge four same
            have stop := yes.tight (by omega) (by omega) (by omega) (by omega)
            omega
      · obtain ⟨a,qa,aa⟩ := not_disjoint_iff.mp clean
        obtain ⟨R,H,dep,works,sl⟩ := s.solo (by omega) qa aa (s.alone hb qa aa)
        have := card_erase_add_one aa
        exact ih R.depth (by omega) works hb (by omega) (by omega) le_rfl

end Lower
end Twice

namespace Twice
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- The restrictions on a single input path. Unused branches need not
satisfy any bound. -/
def PathOK {n : ℕ} (K : ℕ) (D : Finset (Fin n)) (h : ℕ) (r : Fin n → ℕ) : Tree n → Prop
  | .leaf _ => True
  | .node Q Y N =>
      0 < h ∧ Q.card ≤ K ∧ (∀ i ∈ Q, 0 < r i) ∧
        PathOK K D (h-1) (fun i => if i ∈ Q then r i - 1 else r i)
          (if Q ∩ D = ∅ then N else Y)
termination_by T => sizeOf T
decreasing_by split <;> simp_wf; omega

theorem Legal.path {n K h : ℕ} {T : Tree n} {r : Fin n → ℕ} (ok : Legal K r T)
    (time : T.depth ≤ h) (D : Finset (Fin n)) : PathOK K D h r T := by
  induction T generalizing r h with
  | leaf => rw [PathOK]; trivial
  | node Q Y N iy ino =>
    rw [Tree.depth] at time
    obtain ⟨cap,use,p,m⟩ := ok
    rw [PathOK]
    refine ⟨by omega,cap,use,?_⟩
    split
    · exact ino m (by omega)
    · exact iy p (by omega)

/-- Cut off unreachable subtrees. -/
theorem prune {n K h : ℕ} {T : Tree n} {r : Fin n → ℕ} (P : Finset (Fin n) → Prop)
    (ok : ∀ D, P D → PathOK K D h r T) :
    ∃ R : Tree n, Legal K r R ∧ R.depth ≤ h ∧ ∀ D, P D → R.run D = T.run D := by
  classical
  induction T generalizing P h r with
  | leaf D => exact ⟨.leaf D,trivial,Nat.zero_le _,fun _ _ => rfl⟩
  | node Q Y N iy ino =>
    by_cases live : ∃ D, P D
    · obtain ⟨D,hd⟩ := live
      have w := ok D hd
      rw [PathOK] at w
      let left := fun i => if i ∈ Q then r i - 1 else r i
      obtain ⟨L,cl,dl,rl⟩ := iy (h := h-1) (r := left) (fun E => P E ∧ Q ∩ E ≠ ∅) (by
        rintro E ⟨p,e⟩
        have he := ok E p
        rw [PathOK, if_neg e] at he
        exact he.2.2.2)
      obtain ⟨R,cr,dr,rr⟩ := ino (h := h-1) (r := left) (fun E => P E ∧ Q ∩ E = ∅) (by
        rintro E ⟨p,e⟩
        have he := ok E p
        rw [PathOK, if_pos e] at he
        exact he.2.2.2)
      refine ⟨.node Q L R,⟨w.2.1,w.2.2.1,cl,cr⟩,?_,?_⟩
      · rw [Tree.depth]
        have := w.1
        omega
      intro E he
      rw [Tree.run, Tree.run]
      split
      · exact rr E ⟨he,‹_›⟩
      · exact rl E ⟨he,‹_›⟩
    · exact ⟨.leaf ∅,trivial,Nat.zero_le _,fun D hd => (live ⟨D,hd⟩).elim⟩

def Achievable (K d n h : ℕ) : Prop :=
  ∃ T : Tree n, ∀ D : Finset (Fin n), D.card ≤ d →
    T.run D = D ∧ PathOK K D h (fun _ => 2) T

theorem capacity {n K d h : ℕ} (cap : K = 2 ∨ K = 3) (hd : 4 ≤ d) :
    Achievable K d n h ↔ Fits K d d n h := by
  have eq : budget (univ : Finset (Fin n)) ∅ = fun _ => 2 := by funext; simp [budget]
  constructor
  · rintro ⟨T,yes⟩
    obtain ⟨R,good,dep,run⟩ := prune (T := T) (r := fun _ => 2) (K := K) (h := h)
      (fun D => D.card ≤ d) (fun D hd => (yes D hd).2)
    have w : Lower.Works K R univ ∅ ∅ d := by
      refine ⟨⟨by simp,by simp,by simp,by simp⟩,by rwa [eq],?_⟩
      intro D E a b e
      have ad : D.card ≤ d := by simpa using a.2.1
      have be : E.card ≤ d := by simpa using b.2.1
      rwa [run D ad,run E be,(yes D ad).1,(yes E be).1] at e
    simpa using w.necessary cap hd (by omega) (by simp [Lower.slots,Lower.free])
      (t := h) (by simpa using dep)
  · intro f
    obtain ⟨T,le,dep,run⟩ := build (n := n) (X := univ) (A := ∅) (t := h) (b := d)
      cap hd (by omega) (by simp) (by simp) (by simpa using f)
    rw [eq] at le
    exact ⟨T,fun D a => ⟨run D (by simp) a, le.path (by simpa using dep) D⟩⟩

/-- Exact minimax cost for d ≥ 4 and a cap of two or three. -/
def optimum (K d n : ℕ) : ℕ :=
  let p := min n ((n + 4*d - 5) / 2)
  if K = 3 then min p ((n + 9*d - (if d = 4 then 10 else 11)) / 3) else p

theorem exact_cost {n K d h : ℕ} (cap : K = 2 ∨ K = 3) (hd : 4 ≤ d) :
    Achievable K d n h ↔ optimum K d n ≤ h := by
  rw [capacity cap hd]
  unfold Fits optimum
  by_cases four : d = 4 <;> by_cases triple : K = 3 <;>
    simp only [four, triple, ↓reduceIte, true_and, false_and, or_false, min_le_iff] <;> omega

/-- Matching upper and lower bounds on the same sample size. -/
theorem batch (h : ℕ) :
    (Achievable 2 4 96 h ↔ 53 ≤ h) ∧ (Achievable 3 4 96 h ↔ 40 ≤ h) := by
  exact ⟨exact_cost (Or.inl rfl) (by decide),exact_cost (Or.inr rfl) (by decide)⟩

end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A positive query, no matter how large, can be witnessed by
a positive pair within it. All the members consume their first use. -/
theorem Works.big_hit {n K b : ℕ} {X A Q : Finset (Fin n)} {G : Finset (Finset (Fin n))} {Y N : Tree n}
    (s : Works K (.node Q Y N) X A G b)
    (clear : Disjoint Q A) (one : 1 ≤ b) (two : 2 ≤ Q.card) :
    ∃ R, Works K Y (X \ Q) (A ∪ Q) R (b-1) := by
  obtain ⟨S,_,sq,ss⟩ := exists_subsuperset_card_eq (empty_subset Q) (by simp) two
  have qx : Q ⊆ X := fun i hi =>
    (mem_union.mp (s.pool hi)).resolve_right (disjoint_left.mp clear hi)
  have fresh : S ∉ G := by
    intro sg
    obtain ⟨i,hi⟩ := card_pos.mp (show 0 < S.card by omega)
    exact disjoint_left.mp clear (sq hi) (s.sub _ sg hi)
  have card := card_insert_of_notMem fresh
  refine ⟨insert S G,?_,s.fair.2.2.1.mono ?_,?_⟩
  · refine ⟨disjoint_union_right.mpr ⟨s.sep.mono_left sdiff_subset,sdiff_disjoint⟩,?_,?_,?_⟩
    · intro H hg
      rcases mem_insert.mp hg with rfl | hold
      · exact sq.trans subset_union_right
      exact (s.sub _ hold).trans subset_union_left
    · intro H h
      rcases mem_insert.mp h with rfl | h
      · omega
      exact s.sizes _ h
    · intro H h L l ne
      rcases mem_insert.mp h with rfl | h <;> rcases mem_insert.mp l with eq | l
      · exact (ne eq.symm).elim
      · exact (clear.mono_left sq).mono_right (s.sub _ l)
      · subst L
        exact (clear.symm.mono_right sq).mono_left (s.sub _ h)
      · exact s.apart _ h _ l ne
  · intro i
    by_cases h : i ∈ Q
    · simp [budget,h,qx h]
    · simp [budget,h]
  have valid : ∀ D, Allowed (X \ Q) (A ∪ Q) (insert S G) (b-1) D →
      Allowed X A G b D ∧ (Q ∩ D).Nonempty := by
    rintro D ⟨sub,c,g⟩
    obtain ⟨i,hi⟩ := g S (mem_insert_self _ _)
    refine ⟨⟨sub.trans ?_,by omega,fun _ h => g _ (mem_insert_of_mem h)⟩,
      i,mem_inter.mpr ⟨sq (mem_inter.mp hi).1,(mem_inter.mp hi).2⟩⟩
    exact union_subset (sdiff_subset.trans subset_union_left)
      (union_subset subset_union_right (qx.trans subset_union_left))
  intro D E hd he eq
  obtain ⟨ad,d⟩ := valid D hd
  obtain ⟨ae,e⟩ := valid E he
  exact s.separates D E ad ae (by rw [Tree.run,Tree.run,if_neg d.ne_empty,if_neg e.ne_empty,eq])

def Room (b x t : ℕ) : Prop :=
  x ≤ t ∨ x + 4*b ≤ 2*t + 6 ∨ x + 9*b ≤ 3*t + 13 ∨ 5*b ≤ t+5

theorem unlimited_step {b : ℕ} {x t k : ℕ} (hb : 2 ≤ b) (kx : k ≤ x)
    (neg : Room b (x-k) t)
    (pos : 2 ≤ k → k ≤ t ∧ (2 < b → Room (b-1) (x-k) (t-k))) :
    Room b x (t+1) := by
  unfold Room at neg pos ⊢
  by_cases tiny : k ≤ 1
  · omega
  obtain ⟨pay,next⟩ := pos (by omega)
  by_cases edge : b = 2
  · omega
  have := next (by omega)
  omega

end Lower
end Twice

namespace Twice

/-- An arithmetic recurrence. With x fresh labels, b spare marks
and t tests left after accounting for old labels, either scan or
choose k fresh labels. A hit costs a further k in the budget and
consumes one spare mark. At b = 2 we drop the last hit condition. -/
inductive Feasible (K : ℕ) : ℕ → ℕ → ℕ → Prop
  | scan {b x t : ℕ} (small : x ≤ t) : Feasible K b x t
  | ask {b x k t : ℕ} (kx : k ≤ x) (kc : k ≤ K)
      (miss : Feasible K b (x-k) t)
      (pay : 2 ≤ k → k ≤ t)
      (hit : 2 ≤ k → 2 < b → Feasible K (b-1) (x-k) (t-k)) :
      Feasible K b x (t+1)

theorem Feasible.two_max {K b x t : ℕ} (f : Feasible K b x t) (low : b = 2) :
    x ≤ t + width K (t-1) := by
  induction f with
  | scan small => omega
  | @ask b x k t kx kc miss pay hit ih _ =>
    have c := ih low
    rw [Nat.add_sub_cancel]
    cases t with
    | zero =>
      by_cases two : 2 ≤ k
      · have := pay two; omega
      simp only [Nat.zero_sub,width] at c ⊢
      omega
    | succ u =>
      rw [Nat.add_sub_cancel] at c
      rw [width]
      by_cases two : 2 ≤ k
      · have := pay two; omega
      omega

theorem Feasible.bound {K b x t : ℕ} (f : Feasible K b x t) (hb : 2 ≤ b) :
    Lower.Room b x t := by
  induction f with
  | scan small => exact Or.inl small
  | @ask b x k t kx kc miss pay hit ih ip =>
    refine Lower.unlimited_step hb kx (ih hb) ?_
    intro two
    exact ⟨pay two, fun more => ip two more (by omega)⟩
end Twice

namespace Twice
namespace Lower
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Necessary capacity inequality independent of the pool cap. -/
theorem Works.feasible {n K b : ℕ} {X A : Finset (Fin n)} {G : Finset (Finset (Fin n))} {T : Tree n}
    {t : ℕ} (s : Works K T X A G b) (hb : 2 ≤ b)
    (time : T.depth ≤ A.card+t) : Feasible K b X.card t := by
  suffices ∀ u : ℕ, T.depth ≤ u → Feasible K b X.card t from this T.depth le_rfl
  intro u
  induction u using Nat.strong_induction_on generalizing X A G T b t with
  | h u ih =>
    intro bound
    by_cases done : X = ∅
    · exact .scan (by simp [done])
    obtain ⟨i,hi⟩ := nonempty_iff_ne_empty.mpr done
    have pos := s.uncertain (by omega) (mem_union_left A hi)
    cases T with
    | leaf L => simp [Tree.depth] at pos
    | node Q Y N =>
      rw [Tree.depth] at time bound
      by_cases clean : Disjoint Q A
      · have qx : Q ⊆ X := fun j hj =>
          (mem_union.mp (s.pool hj)).resolve_right (disjoint_left.mp clean hj)
        have rest := card_sdiff_of_subset qx
        obtain ⟨R,dep,miss⟩ := s.fresh_miss clean
        have low := miss.debt (by omega)
        cases t with
        | zero => omega
        | succ t =>
          have neg := ih R.depth (by omega) miss hb (show R.depth ≤ A.card + t by omega) le_rfl
          rw [rest] at neg
          have extra : ∀ _ : 2 ≤ Q.card, ∃ L, Works K Y (X \ Q) (A ∪ Q) L (b-1) := s.big_hit clean (by omega)
          have sz := card_union_of_disjoint clean.symm
          refine .ask (card_le_card qx) s.fair.1 neg ?_ ?_
          · intro large
            obtain ⟨L,yes⟩ := extra large
            have := yes.debt (by omega)
            omega
          intro large
          obtain ⟨L,yes⟩ := s.big_hit clean (by omega) large
          have old := yes.debt (by omega)
          intro more
          rw [← rest]
          exact ih Y.depth (by omega) yes (by omega) (by omega) le_rfl
      · obtain ⟨a,qa,aa⟩ := not_disjoint_iff.mp clean
        obtain ⟨R,H,dep,works,_⟩ := s.solo (by omega) qa aa (s.alone hb qa aa)
        have := card_erase_add_one aa
        exact ih R.depth (by omega) works hb (by omega) le_rfl
end Lower

open Finset
open Bio.group_testing_hu_hwang_wang_cutoff

theorem necessary_recurrence {n K d h : ℕ} (hd : 2 ≤ d) (yes : Achievable K d n h) :
    Feasible K d n h := by
  obtain ⟨T,ok⟩ := yes
  obtain ⟨R,good,dep,run⟩ := prune (T := T) (r := fun _ => 2) (K := K) (h := h)
    (fun D => D.card ≤ d) (fun D hd => (ok D hd).2)
  have w : Lower.Works K R univ ∅ ∅ d := by
    refine ⟨⟨by simp,by simp,by simp,by simp⟩,?_,?_⟩
    · have eq : budget (univ : Finset (Fin n)) ∅ = fun _ => 2 := by funext; simp [budget]
      rwa [eq]
    intro D E a b e
    have ad : D.card ≤ d := by simpa using a.2.1
    have be : E.card ≤ d := by simpa using b.2.1
    rwa [run D ad,run E be,(ok D ad).1,(ok E be).1] at e
  simpa using w.feasible hd (t := h) (by simpa using dep)

theorem unrestricted_lower {n K d h : ℕ} (hd : 2 ≤ d) (yes : Achievable K d n h) :
    Lower.Room d n h :=
  (necessary_recurrence hd yes).bound hd

theorem expand {n K L d h : ℕ} (kl : K ≤ L) (s : Achievable K d n h) :
    Achievable L d n h := by
  obtain ⟨T,ok⟩ := s
  obtain ⟨R,leg,dep,run⟩ := prune (T := T) (r := fun _ => 2) (K := K) (h := h)
    (fun E => E.card ≤ d) (fun E he => (ok E he).2)
  have wk : ∀ (V : Tree n) (r : Fin n → ℕ), Legal K r V → Legal L r V := by
    intro V
    induction V with
    | leaf => exact fun _ _ => trivial
    | node Q P M iy im =>
      rintro r ⟨c,p,a,b⟩
      exact ⟨c.trans kl,p,iy _ a,im _ b⟩
  exact ⟨R,fun D a => ⟨(run D a).trans (ok D a).1,(wk _ _ leg).path dep D⟩⟩
end Twice

namespace Twice

/-- For n through 6d−6, arbitrary pools afford no saving over pairs. -/
theorem pairs_suffice {n d K h : ℕ} (hd : 4 ≤ d) (hk : 2 ≤ K) (small : n+6 ≤ 6*d) :
    Achievable K d n h ↔ min n ((n+4*d-5)/2) ≤ h := by
  have pair : Achievable 2 d n h ↔ min n ((n+4*d-5)/2) ≤ h := by
    simpa [optimum] using (exact_cost (n := n) (h := h) (K := 2) (by decide) hd)
  refine ⟨fun p => ?_,fun low => expand hk (pair.mpr low)⟩
  have low := unrestricted_lower (by omega) p
  unfold Lower.Room at low
  omega

/-- The first saving with two uses per label is at n = 4d−4.
No restriction on pool size beyond allowing pairs is needed. -/
theorem cutoff {n d K : ℕ} (hd : 4 ≤ d) (hk : 2 ≤ K) :
    (∃ h < n, Achievable K d n h) ↔ 4*d ≤ n+4 := by
  constructor
  · rintro ⟨h,lt,p⟩
    by_contra small
    have := (pairs_suffice hd hk (by omega) (n := n)).mp p
    omega
  · intro large
    refine ⟨n-1,by omega,expand hk ?_⟩
    rw [exact_cost (by decide) hd]
    simp [optimum]
    omega

/-- Checking an endpoint on 96 items. An arbitrary pool cannot
save a test with a bound of 26. A pair strategy can with 25. -/
theorem crossing (h : ℕ) :
    (Achievable 96 26 96 h ↔ 96 ≤ h) ∧ (Achievable 2 25 96 h ↔ 95 ≤ h) := by
  exact ⟨pairs_suffice (by decide) (by decide) (by decide),
    pairs_suffice (by decide) (by decide) (by decide)⟩

end Twice

namespace Twice
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

theorem terminal_room {K k x t g : ℕ} (f : Feasible K 2 (x-k) t)
    (two : 2 ≤ k) (time : k ≤ t) (cap : k ≤ K) (large : K+1 ≤ g) :
    x-k ≤ (t-k) + width K (g+(t-k)) := by
  have small := f.two_max rfl
  have fits : t+1 ≤ g+(t-k) := by omega
  have step : width K (t+1) = width K (t-1) + min (K-1) (t-1) + min (K-1) t := by
    conv => lhs; rw [width]
    congr 1
    cases t with
    | zero => omega
    | succ t => simp only [Nat.add_sub_cancel,width]
  have := width_mono (K := K) fits
  omega

/-- A recurrence with no tree search. The upper bound assumes that
the count ceiling exceeds the pool cap by at least two. -/
theorem Feasible.solve {n K b d t x : ℕ} (f : Feasible K b x t)
    (hk : 2 ≤ K) (hd : K+2 ≤ d) (hb : 2 ≤ b)
    {X A : Finset (Fin n)} (cx : X.card = x) (count : A.card + b = d)
    (dis : Disjoint X A) : Solve K X A b (A.card+t) := by
  induction f generalizing X A with
  | scan small => exact Upper.scan_all (by omega) (by omega)
  | @ask b x k t kx kc miss pay hit ih ip =>
    by_cases empty : k = 0
    · have prev := ih hb (X := X) (A := A) (by omega) count dis
      exact prev.weaken le_rfl (by omega)
    obtain ⟨S,_,sub,sz⟩ := exists_subsuperset_card_eq (empty_subset X)
      (by simp) (show k ≤ X.card by omega)
    obtain ⟨p,hp⟩ := card_pos.mp (show 0 < S.card by omega)
    have outside : Disjoint S (X \ S ∪ A) :=
      disjoint_union_right.mpr ⟨disjoint_right.mpr (fun _ h => (mem_sdiff.mp h).2),
        dis.mono_left sub⟩
    have free : Disjoint (X \ S) A := dis.mono_left sdiff_subset
    have xc : (X \ S).card = x - k := by rw [card_sdiff_of_subset sub,sz,cx]
    have neg := ih hb xc count free
    have kt : k = 1 ∨ (2 ≤ k ∧ k ≤ t) := by
      by_cases two : 2 ≤ k
      · exact Or.inr ⟨two,pay two⟩
      omega
    rcases kt with only | ⟨two,kt⟩
    · have e : S = {p} := eq_of_subset_of_card_le (singleton_subset_iff.mpr hp)
        (by simp [sz,only]) |>.symm
      have z := prepend (disjoint_left.mp outside hp) (by omega) neg
      rw [← singleton_union,← e,union_comm,sdiff_union_of_subset sub] at z
      exact z
    have after : Disjoint (X \ S) (insert p A) :=
      disjoint_insert_right.mpr ⟨fun h => (mem_sdiff.mp h).2 hp, free⟩
    have ac : (insert p A).card = A.card + 1 :=
      card_insert_of_notMem (disjoint_left.mp dis (sub hp))
    have pos : Solve K (X \ S) (insert p A) (b-1) ((insert p A).card + (t-k)) := by
      by_cases edge : b = 2
      · subst b
        apply last_wide (by omega) after
        rw [xc]
        exact terminal_room miss two kt kc (by omega)
      exact ip two (by omega) (by omega) xc (by omega) after
    have total : (insert p A).card + (t-k) + S.card = A.card + (t+1) := by omega
    have tree := open_pool (h := (insert p A).card + (t-k)) hp (by omega)
      outside (by rw [total, Nat.add_succ, Nat.succ_sub_one]; exact neg) pos
    rwa [sdiff_union_of_subset sub, total] at tree

theorem full_recurrence {n K d h : ℕ} (hk : 2 ≤ K) (hd : K+2 ≤ d) :
    Achievable K d n h ↔ Feasible K d n h := by
  refine ⟨necessary_recurrence (by omega),fun f => ?_⟩
  obtain ⟨T,le,dep,run⟩ := f.solve hk hd (by omega) (X := (univ : Finset (Fin n)))
      (A := ∅) (by simp) (by simp) (by simp)
  have eq : budget (univ : Finset (Fin n)) ∅ = fun _ => 2 := by funext; simp [budget]
  rw [eq] at le
  exact ⟨T,fun D a => ⟨run D (by simp) a, le.path (by simpa using dep) D⟩⟩

end Twice

namespace Twice
open Finset

/-- Largest population allowed by the necessary recurrence. For
K+2 ≤ d this is also the largest population one can always solve.
Use memoized rows to evaluate this recurrence. -/
def seats (K b : ℕ) (h : ℕ) : ℕ :=
  match h with
  | 0 => 0
  | t+1 =>
    let m := seats K b t
    max (m+1) ((range (min t K + 1)).sup fun k =>
      if 2 ≤ k then k + (if b = 2 then m else min m (seats K (b-1) (t-k))) else 0)
termination_by h
decreasing_by all_goals omega

theorem seats_basic (K b t : ℕ) : t ≤ seats K b t := by
  induction t with
  | zero => omega
  | succ t ih =>
    rw [seats]
    exact le_max_of_le_left (by omega)

theorem Feasible.seated {K b x t : ℕ} (f : Feasible K b x t) (hb : 2 ≤ b) :
    x ≤ seats K b t := by
  induction f with
  | scan small => exact small.trans (seats_basic _ _ _)
  | @ask b x k t kx kc miss pay hit ih ip =>
    have prev := ih hb
    rw [seats]
    by_cases two : 2 ≤ k
    · apply le_max_of_le_right
      have time := pay two
      apply le_sup_of_le (b := k) (mem_range.mpr (by omega))
      rw [if_pos two]
      by_cases low : b = 2
      · rw [if_pos low]
        omega
      rw [if_neg low]
      have := ip two (by omega) (by omega)
      omega
    exact le_max_of_le_left (by omega)

theorem seats_suffice {K b x h : ℕ} (hk : 2 ≤ K) (hb : 2 ≤ b) (room : x ≤ seats K b h) :
    Feasible K b x h := by
  induction h using Nat.strong_induction_on generalizing x b with
  | h h ih =>
    by_cases easy : x ≤ h
    · exact .scan easy
    cases h with
    | zero => rw [seats] at room; omega
    | succ t =>
      rw [seats] at room
      rcases le_max_iff.mp room with single | pool
      · exact .ask (k := 1) (by omega) (by omega)
          (ih t (by omega) hb (show x-1 ≤ seats K b t by omega)) (by omega) (by omega)
      obtain ⟨k,mem,step⟩ := (Finset.le_sup_iff (show (⊥ : ℕ) < x from Nat.pos_of_ne_zero (by omega))).mp pool
      have := mem_range.mp mem
      have two : 2 ≤ k := by
        by_contra bad
        rw [if_neg bad] at step
        omega
      rw [if_pos two] at step
      refine .ask (k := k) (by omega) (by omega) (ih t (by omega) hb ?_) (by omega) ?_
      · split at step <;> omega
      intro _ more
      rw [if_neg (by omega : b ≠ 2)] at step
      exact ih (t-k) (by omega) (by omega) (by omega)

theorem exact_table {K d n h : ℕ} (hk : 2 ≤ K) (hd : K+2 ≤ d) :
    Achievable K d n h ↔ n ≤ seats K d h := by
  rw [full_recurrence hk hd]
  exact ⟨fun f => f.seated (by omega),seats_suffice hk (by omega)⟩

end Twice

namespace Twice.Round
open Finset

abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def seen {n : ℕ} (F : Family n) (D : Finset (Fin n)) : Family n :=
  F.filter fun Q => (Q ∩ D).Nonempty

def tests {n : ℕ} (F : Family n) (a : Fin n) : Family n :=
  F.filter fun Q => a ∈ Q

def unused {n : ℕ} (F : Family n) : Finset (Fin n) :=
  univ.filter fun a => ∀ Q ∈ F, a ∉ Q

/-- The second batch may depend on all the first answers.
Identical pools within one batch carry only one bit and can be deduplicated. -/
structure Two {n : ℕ} (F : Family n) (R : Family n → Family n) (d h : ℕ) : Prop where
  cap : ∀ Q ∈ F, Q.card ≤ 3
  capR : ∀ D : Finset (Fin n), D.card ≤ d → ∀ Q ∈ R (seen F D), Q.card ≤ 3
  time : ∀ D : Finset (Fin n), D.card ≤ d → F.card + (R (seen F D)).card ≤ h
  twice : ∀ D : Finset (Fin n), D.card ≤ d → ∀ a : Fin n,
    (tests F a).card + (tests (R (seen F D)) a).card ≤ 2
  sep : ∀ D E : Finset (Fin n), D.card ≤ d → E.card ≤ d → seen F D = seen F E →
    seen (R (seen F D)) D = seen (R (seen F D)) E → D = E

/-- The chosen first-batch pools G are isolated pairs or triples. -/
structure Isolated {n : ℕ} (F G : Family n) : Prop where
  sub : G ⊆ F
  size : ∀ Q ∈ G, Q.card = 2 ∨ Q.card = 3
  old : ∀ Q ∈ G, ∀ a ∈ Q, ∀ P ∈ F, a ∈ P → P = Q

/-- Every label of a selected group appears exactly once in batch two,
and no two such labels occur together. -/
structure Separate {n : ℕ} (G Z : Family n) : Prop where
  each : ∀ a ∈ G.biUnion id, ∃! Q : Finset (Fin n), Q ∈ Z ∧ a ∈ Q
  split : ∀ Q ∈ Z, ∀ a ∈ G.biUnion id, ∀ j ∈ G.biUnion id, a ∈ Q → j ∈ Q → a = j

end Twice.Round

namespace Twice.Round
open Finset

theorem Two.compare {n d h : ℕ} {F G : Family n} {R : Family n → Family n} (ok : Two F R d h)
    {D E : Finset (Fin n)} (cd : D.card ≤ d) (ce : E.card ≤ d)
    (sd : seen F D = G) (se : seen F E = G) (same : seen (R G) D = seen (R G) E) : D = E :=
  ok.sep D E cd ce (sd.trans se.symm) (by rwa [sd])

theorem Isolated.mark {n : ℕ} {F G : Family n} (iso : Isolated F G)
    {D : Finset (Fin n)} (seenD : seen F D = G)
    {a : Fin n} (ha : a ∈ G.biUnion id ∪ unused F) : seen F (insert a D) = G := by
  apply Subset.antisymm
  · intro Q h
    obtain ⟨qf,i,hi⟩ := mem_filter.mp h
    obtain ⟨iq,id'⟩ := mem_inter.mp hi
    rcases mem_insert.mp id' with rfl | mem
    · rcases mem_union.mp ha with act | out
      · obtain ⟨H,hg,ih⟩ := mem_biUnion.mp act
        rwa [iso.old H hg i ih Q qf iq]
      exact ((mem_filter.mp out).2 Q qf iq).elim
    rw [← seenD]
    exact mem_filter.mpr ⟨qf,i,mem_inter.mpr ⟨iq,mem⟩⟩
  · rw [← seenD]
    intro Q h
    obtain ⟨qf,i,hi⟩ := mem_filter.mp h
    exact mem_filter.mpr ⟨qf,i,mem_inter.mpr ⟨(mem_inter.mp hi).1,
      mem_insert_of_mem (mem_inter.mp hi).2⟩⟩

theorem Isolated.cover {n : ℕ} {F G : Family n} (iso : Isolated F G) (a : Fin n) :
    ∃ D : Finset (Fin n), D.card ≤ G.card ∧ seen F D = G ∧ a ∉ D := by
  have state : Lower.State ∅ (G.biUnion id) G := by
    refine ⟨by simp,fun H h i hi => mem_biUnion.mpr ⟨H,h,hi⟩,
      iso.size,?_⟩
    intro H hg L lg ne
    apply disjoint_left.mpr
    intro i hi li
    exact ne (iso.old _ hg _ hi L (iso.sub lg) li).symm
  obtain ⟨D,sub,c,hit⟩ := state.avoid a
  refine ⟨D,c,?_,fun h => (mem_erase.mp (sub h)).1 rfl⟩
  apply Subset.antisymm
  · intro Q h
    obtain ⟨f,i,t⟩ := mem_filter.mp h
    obtain ⟨iq,id'⟩ := mem_inter.mp t
    obtain ⟨H,hg,ih⟩ := mem_biUnion.mp (mem_erase.mp (sub id')).2
    rwa [iso.old H hg _ ih Q f iq]
  exact fun H h => mem_filter.mpr ⟨iso.sub h,hit H h⟩

/-- Complete a partial selection to one label from each isolated pool. -/
theorem Isolated.select_sub {n : ℕ} {F G : Family n} (iso : Isolated F G)
    {B : Finset (Fin n)} (sub : B ⊆ G.biUnion id)
    (part : ∀ H ∈ G, ∀ i ∈ H, i ∈ B → ∀ j ∈ H, j ∈ B → i = j) :
    ∃ D, D ⊆ G.biUnion id ∧ B ⊆ D ∧ D.card ≤ G.card ∧ seen F D = G ∧
        ∀ H ∈ G, ∀ i ∈ H, i ∈ D → ∀ j ∈ H, j ∈ D → i = j := by
  classical
  have choice : ∀ H : ↥G, ∃ i ∈ H.val, ∀ j ∈ H.val, j ∈ B → i = j := by
    intro H
    by_cases pos : ∃ j ∈ H.val, j ∈ B
    · obtain ⟨i,hi,ib⟩ := pos
      exact ⟨i,hi,part H.val H.property i hi ib⟩
    have non : H.val.Nonempty := card_pos.mp (by have := iso.size _ H.property; omega)
    obtain ⟨i,hi⟩ := non
    exact ⟨i,hi,fun j jh jb => (pos ⟨j,jh,jb⟩).elim⟩
  choose f hf using choice
  let D := G.attach.image f
  have pick (H : ↥G) : f H ∈ D := mem_image_of_mem f (mem_attach _ H)
  have which {H : Finset (Fin n)} (hg : H ∈ G) (i : Fin n) (hi : i ∈ H) (di : i ∈ D) :
      i = f ⟨H,hg⟩ := by
    obtain ⟨L,_,e⟩ := mem_image.mp di
    subst i
    have same := iso.old _ L.property _ (hf L).1 _ (iso.sub hg) hi
    exact congrArg f (Subtype.ext same.symm)
  refine ⟨D,?_,?_,?_,?_,?_⟩
  · intro i hi
    obtain ⟨H,_,e⟩ := mem_image.mp hi
    subst i
    exact mem_biUnion.mpr ⟨H.val,H.property,(hf H).1⟩
  · intro i hi
    obtain ⟨H,hg,ih⟩ := mem_biUnion.mp (sub hi)
    rw [← (hf ⟨H,hg⟩).2 i ih hi]
    exact pick _
  · exact card_image_le.trans (by simp)
  · apply Subset.antisymm
    · intro Q h
      obtain ⟨qf,i,hi⟩ := mem_filter.mp h
      obtain ⟨iq,id'⟩ := mem_inter.mp hi
      obtain ⟨H,_,e⟩ := mem_image.mp id'
      subst i
      rw [iso.old _ H.property _ (hf H).1 _ qf iq]
      exact H.property
    · intro H hg
      let L : ↥G := ⟨H,hg⟩
      exact mem_filter.mpr ⟨iso.sub hg, f L,mem_inter.mpr ⟨(hf L).1,pick L⟩⟩
  · exact fun H hg i hi di j hj dj => (which hg _ hi di).trans (which hg _ hj dj).symm

theorem Isolated.select {n : ℕ} {F G : Family n} (iso : Isolated F G)
    {B : Finset (Fin n)} (sub : B ⊆ G.biUnion id)
    (part : ∀ H ∈ G, ∀ i ∈ H, i ∈ B → ∀ j ∈ H, j ∈ B → i = j) :
    ∃ D, B ⊆ D ∧ D.card ≤ G.card ∧ seen F D = G ∧
        ∀ H ∈ G, ∀ i ∈ H, i ∈ D → ∀ j ∈ H, j ∈ D → i = j := by
  obtain ⟨D,_,rest⟩ := iso.select_sub sub part
  exact ⟨D,rest⟩

end Twice.Round

namespace Twice.Round
open Finset

-- Adding a mark changes no answer if every pool containing the label
-- already meets the proposed marked set.
private theorem seen_blocked {n : ℕ} {F : Family n} {a : Fin n} {D : Finset (Fin n)}
    (hit : ∀ Q ∈ tests F a, (Q ∩ D).Nonempty) :
    seen F D = seen F (insert a D) := by
  ext Q
  simp only [seen,mem_filter]
  constructor
  · rintro ⟨q,i,hi⟩
    obtain ⟨iq,id⟩ := mem_inter.mp hi
    exact ⟨q,i,mem_inter.mpr ⟨iq,mem_insert_of_mem id⟩⟩
  · rintro ⟨q,i,hi⟩
    obtain ⟨iq,mem⟩ := mem_inter.mp hi
    refine ⟨q,?_⟩
    rcases mem_insert.mp mem with rfl | id
    · exact hit Q (mem_filter.mpr ⟨q,iq⟩)
    · exact ⟨i,mem_inter.mpr ⟨iq,id⟩⟩

/-- Two first-round uses leave no opportunity to query the label again.
Without a singleton, two other marks suffice to hide its value. -/
theorem Two.repeated {n d h : ℕ} {F : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (hd : 3 ≤ d) {a : Fin n} (heavy : 2 ≤ (tests F a).card) :
    ({a} : Finset (Fin n)) ∈ F := by
  by_contra missing
  have others : ∀ Q ∈ tests F a, (Q ∩ univ.erase a).Nonempty := by
    intro Q q
    obtain ⟨qf,aq⟩ := mem_filter.mp q
    have big : 1 < Q.card := by
      by_contra small
      have unique := card_le_one.mp (Nat.le_of_not_gt small)
      have eq : Q = {a} := eq_singleton_iff_unique_mem.mpr ⟨aq,fun i hi => unique i hi a aq⟩
      exact missing (eq ▸ qf)
    obtain ⟨i,iq,ne⟩ := exists_mem_ne big a
    exact ⟨i,mem_inter.mpr ⟨iq,mem_erase.mpr ⟨ne,mem_univ i⟩⟩⟩
  obtain ⟨D,sub,size,cover⟩ := Twice.Lower.small_cover others
  have initial := ok.twice ∅ (by simp) a
  have small : D.card ≤ d := by omega
  have larger : (insert a D).card ≤ d := (card_insert_le _ _).trans (by omega)
  have budget := ok.twice D small a
  have exhausted : tests (R (seen F D)) a = ∅ := card_eq_zero.mp (by omega)
  have eq := ok.sep D (insert a D) small larger (seen_blocked cover)
    (seen_blocked (by simp [exhausted]))
  exact notMem_erase a univ (sub (by rw [eq]; exact mem_insert_self _ _))

-- Count a label at its singleton whenever that singleton exists.
def representatives {n : ℕ} (F : Family n) (Q : Finset (Fin n)) : Finset (Fin n) :=
  Q.filter fun a => Q = {a} ∨ ({a} : Finset (Fin n)) ∉ F

end Twice.Round

namespace Twice.Round
open Finset

/-- Without adaptation each possible label must have a private test.
Otherwise at most two other marks can hide its addition. -/
theorem one_round {n : ℕ} {F : Family n} {U : Finset (Fin n)}
    (usage : ∀ i, (tests F i).card ≤ 2)
    (sep : ∀ D E : Finset (Fin n), D ⊆ U → E ⊆ U → D.card ≤ 3 → E.card ≤ 3 →
      seen F D = seen F E → D = E) : U.card ≤ F.card := by
  classical
  have choose : ∀ i ∈ U, ∃ Q ∈ F, Q ∩ U = {i} := by
    intro i hi
    by_contra absent
    have covers : ∀ Q ∈ tests F i, (Q ∩ U.erase i).Nonempty := by
      intro Q q
      obtain ⟨qf,iq⟩ := mem_filter.mp q
      by_contra empty
      apply absent
      refine ⟨Q,qf,eq_singleton_iff_unique_mem.mpr ⟨mem_inter.mpr ⟨iq,hi⟩,?_⟩⟩
      intro j hj
      by_contra ne
      obtain ⟨jq,ju⟩ := mem_inter.mp hj
      exact empty ⟨j,mem_inter.mpr ⟨jq,mem_erase.mpr ⟨ne,ju⟩⟩⟩
    obtain ⟨D,sub,c,hit⟩ := Lower.small_cover covers
    have small := c.trans (usage i)
    have du : D ⊆ U := sub.trans (erase_subset _ _)
    have eq : seen F D = seen F (insert i D) := by
      ext Q
      simp only [seen,mem_filter]
      constructor
      · rintro ⟨q,j,hj⟩
        exact ⟨q,j,mem_inter.mpr ⟨(mem_inter.mp hj).1,mem_insert_of_mem (mem_inter.mp hj).2⟩⟩
      · rintro ⟨q,j,hj⟩
        obtain ⟨jq,jd⟩ := mem_inter.mp hj
        refine ⟨q,?_⟩
        rcases mem_insert.mp jd with rfl|jd
        · exact hit Q (mem_filter.mpr ⟨q,jq⟩)
        exact ⟨j,mem_inter.mpr ⟨jq,jd⟩⟩
    have e := sep D _ du (insert_subset hi du) (by omega)
      ((card_insert_le i D).trans (by omega)) eq
    have id' : i ∈ D := e.symm ▸ mem_insert_self i D
    exact (mem_erase.mp (sub id')).1 rfl
  have sub : U.image (fun i => ({i} : Finset (Fin n))) ⊆ F.image (fun Q => Q ∩ U) := by
    intro B hb
    obtain ⟨i,hi,e⟩ := mem_image.mp hb
    subst B
    exact mem_image.mpr (choose i hi)
  have c := card_le_card sub
  rw [card_image_of_injective _ (fun i j e => singleton_injective e)] at c
  exact c.trans card_image_le

end Twice.Round

namespace Twice.Round
open Finset

/-- Inserting a mark adds precisely its incident pools to the positive answers. -/
theorem seen_extra {n : ℕ} (Y : Family n) (D : Finset (Fin n)) (a : Fin n) :
    seen Y (insert a D) = tests Y a ∪ seen Y D := by
  ext Q
  simp only [seen, tests, mem_filter, mem_union]
  by_cases hit : a ∈ Q
  · have nonempty : (insert a (Q ∩ D)).Nonempty := ⟨a, mem_insert_self _ _⟩
    rw [inter_insert_of_mem hit]
    simp [hit, nonempty]
    exact fun h _ => h
  · simp [inter_insert_of_notMem hit, hit]

/-- An old label has at most one test left. If it were absent, adding
    it to a cover that omits it would preserve both rounds of answers. -/
private theorem exactly_one {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 1 ≤ d)
    {a : Fin n} (ha : a ∈ G.biUnion id) : (tests (R G) a).card = 1 := by
  obtain ⟨D,cd,sd,absent⟩ := iso.cover a
  obtain ⟨Q,qg,aq⟩ := mem_biUnion.mp ha
  have first : 0 < (tests F a).card :=
    card_pos.mpr ⟨Q, mem_filter.mpr ⟨iso.sub qg, aq⟩⟩
  have limit := ok.twice D (by omega) a
  rw [sd] at limit
  by_contra ne
  have none : tests (R G) a = ∅ := card_eq_zero.mp (by omega)
  have extD := iso.mark sd (mem_union_left _ ha)
  have eq : insert a D = D := ok.compare
    ((card_insert_le a D).trans (by omega)) (by omega) extD sd
    (by rw [seen_extra, none, empty_union])
  exact absent (eq ▸ mem_insert_self a D)

/-- Two labels sharing their unique second test would produce the same
    transcript when either is added to a cover omitting the first. -/
theorem Two.isolate {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 1 ≤ d) :
    Separate G (R G) := by
  have singleton : ∀ a ∈ G.biUnion id, ∀ Q ∈ R G, a ∈ Q → tests (R G) a = {Q} := by
    intro a ha Q qg aq
    symm
    apply eq_of_subset_of_card_le
    · exact singleton_subset_iff.mpr (mem_filter.mpr ⟨qg, aq⟩)
    rw [exactly_one ok iso cnt ha, card_singleton]
  constructor
  · intro a ha
    obtain ⟨Q,hQ⟩ := card_pos.mp (show 0 < (tests (R G) a).card by
      rw [exactly_one ok iso cnt ha]; decide)
    obtain ⟨qg,aq⟩ := mem_filter.mp hQ
    refine ⟨Q, ⟨qg, aq⟩, ?_⟩
    rintro P ⟨pg,ap⟩
    exact singleton_injective ((singleton a ha P pg ap).symm.trans (singleton a ha Q qg aq))
  · intro Q qg a ha j hj aq jq
    obtain ⟨D,cd,sd,absent⟩ := iso.cover a
    have eq : insert a D = insert j D := ok.compare
      ((card_insert_le a D).trans (by omega)) ((card_insert_le j D).trans (by omega))
      (iso.mark sd (mem_union_left _ ha)) (iso.mark sd (mem_union_left _ hj))
      (by rw [seen_extra, seen_extra, singleton a ha Q qg aq, singleton j hj Q qg jq])
    have mem : a ∈ insert j D := eq ▸ mem_insert_self a D
    exact (mem_insert.mp mem).resolve_right absent

end Twice.Round

namespace Twice.Round
open Finset

/-- An untouched label must occur in the second batch. Otherwise adding
it to a cover of the selected pools changes neither round of answers. -/
theorem fresh_tests {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 1 ≤ d)
    {a : Fin n} (fresh : a ∈ unused F) :
    (tests (R G) a).Nonempty ∧ (tests (R G) a).card ≤ 2 := by
  obtain ⟨D,cd,sd,absent⟩ := iso.cover a
  have bound := ok.twice D (by omega) a
  rw [sd] at bound
  refine ⟨?_,by omega⟩
  by_contra none
  have same : seen (R G) (insert a D) = seen (R G) D := by
    ext P
    simp only [seen,mem_filter]
    apply and_congr_right
    intro hp
    have ha : a ∉ P := fun e => none ⟨P,mem_filter.mpr ⟨hp,e⟩⟩
    rw [inter_insert_of_notMem ha]
  have eq := ok.compare ((card_insert_le a D).trans (by omega)) (by omega)
    (iso.mark sd (mem_union_right _ fresh)) sd same
  exact absent (eq ▸ mem_insert_self a D)

/-- Reserve one test Q of a. At most one other test needs to be covered.
If all its tests meet old labels, a single old label suffices. -/
private theorem cover_other {n : ℕ} {Z : Family n} {Q U : Finset (Fin n)} {a : Fin n}
    (q : Q ∈ tests Z a) (two : (tests Z a).card ≤ 2)
    (shared : ∀ P ∈ tests Z a, ∃ x ∈ P, x ∈ U) :
    ∃ x ∈ U, ∀ P ∈ (tests Z a).erase Q, x ∈ P := by
  have one : ((tests Z a).erase Q).card ≤ 1 := by
    rw [card_erase_of_mem q]
    omega
  rcases eq_empty_or_nonempty ((tests Z a).erase Q) with empty | ⟨P,hp⟩
  · obtain ⟨x,_,hu⟩ := shared Q q
    exact ⟨x,hu,by simp [empty]⟩
  obtain ⟨x,hx,hu⟩ := shared P (mem_erase.mp hp).2
  exact ⟨x,hu,fun L hl => (card_le_one.mp one P hp L hl) ▸ hx⟩

/-- A new label needs a test clear of all selected pools. If Q contains
an old y, choose a cover D that hits the other test of a, if there is one.
Then D with a added and D with y added produce identical answers, including
when D already contains y. -/
theorem Two.outside {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 1 ≤ d)
    (sep : Separate G (R G)) (a : Fin n) (fresh : a ∈ unused F) :
    ∃ Q ∈ R G, a ∈ Q ∧ Disjoint Q (G.biUnion id) := by
  by_contra none
  have shared : ∀ P ∈ tests (R G) a, ∃ x ∈ P, x ∈ G.biUnion id := by
    intro P hp
    obtain ⟨hP,ha⟩ := mem_filter.mp hp
    exact not_disjoint_iff.mp (fun dis => none ⟨P,hP,ha,dis⟩)
  obtain ⟨⟨Q,q⟩,two⟩ := fresh_tests ok iso cnt fresh
  obtain ⟨qR,aq⟩ := mem_filter.mp q
  obtain ⟨y,yq,old⟩ := shared Q q
  obtain ⟨x,active,other⟩ := cover_other q two shared
  obtain ⟨D,sub,xd,cd,sd,_⟩ := iso.select_sub (singleton_subset_iff.mpr active)
    (fun _ _ i _ hi j _ hj => (mem_singleton.mp hi).trans (mem_singleton.mp hj).symm)
  have dx : x ∈ D := xd (mem_singleton_self _)
  have same : seen (R G) (insert a D) = seen (R G) (insert y D) := by
    ext P
    simp only [seen,mem_filter]
    apply and_congr_right
    intro pr
    by_cases eq : P = Q
    · subst P
      exact iff_of_true ⟨a,mem_inter.mpr ⟨aq,mem_insert_self _ _⟩⟩
        ⟨y,mem_inter.mpr ⟨yq,mem_insert_self _ _⟩⟩
    have noY : y ∉ P := fun yp =>
      eq ((sep.each y old).unique ⟨pr,yp⟩ ⟨qR,yq⟩)
    rw [inter_insert_of_notMem noY]
    by_cases ap : a ∈ P
    · have xp := other P (mem_erase.mpr ⟨eq,mem_filter.mpr ⟨pr,ap⟩⟩)
      exact iff_of_true ⟨x,mem_inter.mpr ⟨xp,mem_insert_of_mem dx⟩⟩
        ⟨x,mem_inter.mpr ⟨xp,dx⟩⟩
    rw [inter_insert_of_notMem ap]
  have eq := ok.compare ((card_insert_le a D).trans (by omega))
    ((card_insert_le y D).trans (by omega))
    (iso.mark sd (mem_union_right _ fresh)) (iso.mark sd (mem_union_left _ old)) same
  have inside : a ∈ G.biUnion id := insert_subset old sub (eq ▸ mem_insert_self a D)
  obtain ⟨P,hp,ap⟩ := mem_biUnion.mp inside
  exact (mem_filter.mp fresh).2 P (iso.sub hp) ap

end Twice.Round

namespace Twice.Round
open Finset


theorem Isolated.count {n : ℕ} {F G : Family n} (iso : Isolated F G) :
    (G.biUnion id).card = 2 * G.card + (G.filter fun Q => Q.card = 3).card := by
  have pair : (G : Set (Finset (Fin n))).PairwiseDisjoint id := by
    intro H hg J jg ne
    apply disjoint_left.mpr
    intro i ih ij
    exact ne (iso.old H hg i ih J (iso.sub jg) ij).symm
  rw [card_biUnion pair]
  change ∑ H ∈ G, H.card = _
  calc
    _ = ∑ Q ∈ G, (2 + if Q.card = 3 then 1 else 0 : ℕ) := by
      apply sum_congr rfl
      intro Q q
      have := iso.size _ q
      split <;> omega
    _ = _ := by rw [sum_add_distrib,sum_const,sum_boole,smul_eq_mul,Nat.mul_comm]; simp

theorem cover_count {n k : ℕ} {U : Finset (Fin n)} {F : Family n}
    (cover : ∀ i ∈ U, ∃ Q ∈ F, i ∈ Q)
    (small : ∀ Q ∈ F, (Q ∩ U).card ≤ k) :
    U.card ≤ k * F.card := by
  have sub : U ⊆ F.biUnion (fun Q => Q ∩ U) := by
    intro i hi
    obtain ⟨Q,q,iq⟩ := cover _ hi
    exact mem_biUnion.mpr ⟨Q,q,mem_inter.mpr ⟨iq,hi⟩⟩
  calc
    U.card ≤ _ := card_le_card sub
    _ ≤ ∑ Q ∈ F, (Q ∩ U).card := card_biUnion_le
    _ ≤ ∑ _Q ∈ F, k := sum_le_sum small
    _ = k * F.card := by rw [sum_const,smul_eq_mul,Nat.mul_comm]

end Twice.Round

namespace Twice.Round
open Finset

def Partitioned {n : ℕ} (F : Family n) : Prop :=
  ∀ Q ∈ F, ∀ a ∈ Q, ∀ P ∈ F, a ∈ P → P = Q

/-- Replace each first test by its subset of representatives. The singleton
results suffice to recover the original answers for all removed incidences. -/
theorem Two.normalize {n d h : ℕ} {F : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (hd : 3 ≤ d) :
    ∃ (B : Family n) (S : Family n → Family n), Two B S d h ∧ (∀ Q ∈ B, ∃ P ∈ F, Q ⊆ P) ∧ Partitioned B := by
  let B := F.image (representatives F)
  let recover := fun H : Family n => F.filter fun Q => ∃ P ∈ H, P ⊆ Q
  have sub (Q : Finset (Fin n)) : representatives F Q ⊆ Q := filter_subset _ _
  have alone (a : Fin n) (alone : ({a} : Finset (Fin n)) ∈ F) :
      ({a} : Finset (Fin n)) ∈ B := by
    have self : representatives F {a} = {a} :=
      eq_singleton_iff_unique_mem.mpr
        ⟨mem_filter.mpr ⟨mem_singleton_self _,Or.inl rfl⟩,fun _ h => mem_singleton.mp (sub _ h)⟩
    exact mem_image.mpr ⟨_,alone,self⟩
  have recov (D : Finset (Fin n)) : recover (seen B D) = seen F D := by
    ext Q
    simp only [recover,seen,mem_filter]
    constructor
    · rintro ⟨q,P,⟨_,i,hi⟩,le⟩
      exact ⟨q,i,mem_inter.mpr ⟨le (mem_inter.mp hi).1,(mem_inter.mp hi).2⟩⟩
    rintro ⟨q,i,hi⟩
    obtain ⟨iq,id'⟩ := mem_inter.mp hi
    refine ⟨q,?_⟩
    by_cases one : ({i} : Finset (Fin n)) ∈ F
    · exact ⟨{i},⟨alone i one,i,mem_inter.mpr ⟨mem_singleton_self i,id'⟩⟩,
        singleton_subset_iff.mpr iq⟩
    exact ⟨_,⟨mem_image_of_mem _ q,i,mem_inter.mpr
      ⟨mem_filter.mpr ⟨iq,Or.inr one⟩,id'⟩⟩,sub _⟩
  refine ⟨B,fun H => R (recover H),?_,?_,?_⟩
  · constructor
    · intro Q h
      obtain ⟨P,p,rfl⟩ := mem_image.mp h
      exact (card_le_card (sub P)).trans (ok.cap _ p)
    · intro D cd
      rw [recov]
      exact ok.capR D cd
    · intro D cd
      rw [recov]
      exact (Nat.add_le_add_right (show B.card ≤ F.card from card_image_le) _).trans (ok.time D cd)
    · intro D cd i
      rw [recov]
      have inc : tests B i ⊆ (tests F i).image (representatives F) := by
        intro P h
        obtain ⟨p,ip⟩ := mem_filter.mp h
        obtain ⟨Q,q,rfl⟩ := mem_image.mp p
        exact mem_image_of_mem _ (mem_filter.mpr ⟨q,sub _ ip⟩)
      exact (Nat.add_le_add_right ((card_le_card inc).trans card_image_le) _).trans (ok.twice D cd i)
    · intro D E cd ce eq eq'
      rw [recov] at eq'
      exact ok.sep D E cd ce (by rw [← recov D,← recov E,eq]) eq'
  · intro Q q
    obtain ⟨P,p,rfl⟩ := mem_image.mp q
    exact ⟨P,p,sub P⟩
  intro Q q a aq P p ap
  obtain ⟨M,m,rfl⟩ := mem_image.mp q
  obtain ⟨N,v,rfl⟩ := mem_image.mp p
  obtain ⟨am,sm⟩ := mem_filter.mp aq
  obtain ⟨an,sn⟩ := mem_filter.mp ap
  by_contra ne
  have diff : N ≠ M := fun e => ne (congrArg _ e)
  have heavy : 1 < (tests F a).card :=
    one_lt_card.mpr ⟨N,mem_filter.mpr ⟨v,an⟩,M,mem_filter.mpr ⟨m,am⟩,diff⟩
  have once := not_not.mpr (ok.repeated hd heavy)
  exact diff ((sn.resolve_right once).trans (sm.resolve_right once).symm)

end Twice.Round

namespace Twice.Round
open Finset

def clearTests {n : ℕ} (G Z : Family n) : Family n :=
  Z.filter fun Q => Disjoint Q (G.biUnion id)

theorem seen_union {n : ℕ} (F : Family n) (D E : Finset (Fin n)) :
    seen F (D ∪ E) = seen F D ∪ seen F E := by
  ext Q
  simp only [seen,mem_filter,mem_union,inter_union_distrib_left,union_nonempty]
  tauto

theorem Isolated.union {n : ℕ} {F G : Family n} (iso : Isolated F G)
    {D : Finset (Fin n)} (seenD : seen F D = G)
    {B : Finset (Fin n)} (sub : B ⊆ G.biUnion id ∪ unused F) : seen F (D ∪ B) = G := by
  induction B using Finset.induction_on with
  | empty => simpa using seenD
  | @insert i B hi ih =>
    rw [union_insert]
    exact iso.mark (ih ((subset_insert _ _).trans sub)) (sub (mem_insert_self _ _))

theorem Isolated.not_old {n : ℕ} {F G : Family n} (iso : Isolated F G)
    {a : Fin n} (fresh : a ∈ unused F) : a ∉ G.biUnion id := by
  intro here
  obtain ⟨H,hg,ah⟩ := mem_biUnion.mp here
  exact (mem_filter.mp fresh).2 H (iso.sub hg) ah

/-- The part of an untouched column outside the clear tests can be
represented by at most one old label. -/
theorem Separate.tag {n : ℕ} {Z G : Family n} (sep : Separate G Z)
    {a : Fin n} (two : (tests Z a).card ≤ 2) (clear : (tests (clearTests G Z) a).Nonempty) :
    ∃ A ⊆ G.biUnion id, A.card ≤ 1 ∧
      tests Z a = tests (clearTests G Z) a ∪ seen Z A := by
  let C := tests (clearTests G Z) a
  have sub : C ⊆ tests Z a :=
    fun _ h => mem_filter.mpr ⟨(mem_filter.mp (mem_filter.mp h).1).1,(mem_filter.mp h).2⟩
  have small : (tests Z a \ C).card ≤ 1 := by
    rw [card_sdiff_of_subset sub]
    have pos : 0 < C.card := card_pos.mpr clear
    omega
  rcases eq_empty_or_nonempty (tests Z a \ C) with none|⟨Q,hq⟩
  · refine ⟨∅,empty_subset _,by simp,?_⟩
    have eq := Subset.antisymm (sdiff_eq_empty_iff_subset.mp none) sub
    simpa [seen] using eq
  obtain ⟨q,nc⟩ := mem_sdiff.mp hq
  obtain ⟨z,aq⟩ := mem_filter.mp q
  have nd : ¬Disjoint Q (G.biUnion id) :=
    fun yes => nc (mem_filter.mpr ⟨mem_filter.mpr ⟨z,yes⟩,aq⟩)
  obtain ⟨j,jq,old⟩ := not_disjoint_iff.mp nd
  refine ⟨{j},singleton_subset_iff.mpr old,by simp,?_⟩
  apply Subset.antisymm
  · intro P hp
    by_cases pc : P ∈ C
    · exact mem_union_left _ pc
    have e := card_le_one.mp small P (mem_sdiff.mpr ⟨hp,pc⟩) Q hq
    subst P
    exact mem_union_right _ (mem_filter.mpr ⟨z,j,mem_inter.mpr ⟨jq,mem_singleton_self j⟩⟩)
  apply union_subset sub
  intro P hp
  obtain ⟨p,i,hi⟩ := mem_filter.mp hp
  obtain ⟨ip,ij⟩ := mem_inter.mp hi
  have jp : j ∈ P := mem_singleton.mp ij ▸ ip
  exact ((sep.each j old).unique ⟨z,jq⟩ ⟨p,jp⟩) ▸ q

end Twice.Round

namespace Twice.Round
open Finset

/-- For each pool choose a representative from each tag set if present.
With the oppositely chosen representatives, the two unions coincide. -/
theorem Isolated.balance {n : ℕ} {F G : Family n} (iso : Isolated F G)
    {A B : Finset (Fin n)} (subA : A ⊆ G.biUnion id) (subB : B ⊆ G.biUnion id)
    (ca : A.card ≤ 1) (cb : B.card ≤ 1) :
    ∃ D E, D ⊆ G.biUnion id ∧ E ⊆ G.biUnion id ∧ D.card ≤ G.card ∧ E.card ≤ G.card ∧
      seen F D = G ∧ seen F E = G ∧ A ∪ D = B ∪ E := by
  have pick (H : ↥G) : ∃ p : Fin n × Fin n, p.1 ∈ H.val ∧ p.2 ∈ H.val ∧
      (∀ i ∈ H.val, i ∈ A → i = p.2) ∧ (∀ i ∈ H.val, i ∈ B → i = p.1) ∧
      (p.1 = p.2 ∨ p.1 ∈ B ∧ p.2 ∈ A) := by
    rcases (H.val ∩ A).eq_empty_or_nonempty with noA|⟨a,ha⟩ <;>
      rcases (H.val ∩ B).eq_empty_or_nonempty with noB|⟨b,hb⟩
    · have non : H.val.Nonempty := card_pos.mp (by have := iso.size _ H.property; omega)
      obtain ⟨i,ih⟩ := non
      exact ⟨(i,i),ih,ih,fun j jh ja => (notMem_empty _ (noA ▸ mem_inter.mpr ⟨jh,ja⟩)).elim,
        fun j jh jb => (notMem_empty _ (noB ▸ mem_inter.mpr ⟨jh,jb⟩)).elim,Or.inl rfl⟩
    · obtain ⟨bh,bb⟩ := mem_inter.mp hb
      exact ⟨(b,b),bh,bh,fun j jh ja => (notMem_empty _ (noA ▸ mem_inter.mpr ⟨jh,ja⟩)).elim,
        fun j _ jb => card_le_one.mp cb j jb b bb,Or.inl rfl⟩
    · obtain ⟨ah,aa⟩ := mem_inter.mp ha
      exact ⟨(a,a),ah,ah,fun j _ ja => card_le_one.mp ca j ja a aa,
        fun j jh jb => (notMem_empty _ (noB ▸ mem_inter.mpr ⟨jh,jb⟩)).elim,Or.inl rfl⟩
    · obtain ⟨bh,bb⟩ := mem_inter.mp hb
      obtain ⟨ah,aa⟩ := mem_inter.mp ha
      exact ⟨(b,a),bh,ah,fun j _ ja => card_le_one.mp ca j ja a aa,
        fun j _ jb => card_le_one.mp cb j jb b bb,Or.inr ⟨bb,aa⟩⟩
  choose f hf using pick
  let D := G.attach.image fun H => (f H).1
  let E := G.attach.image fun H => (f H).2
  have mp (p : ↥G → Fin n) (hp : ∀ H, p H ∈ H.val) :
      G.attach.image p ⊆ G.biUnion id ∧ seen F (G.attach.image p) = G := by
    constructor
    · intro i hi
      obtain ⟨H,_,rfl⟩ := mem_image.mp hi
      exact mem_biUnion.mpr ⟨_,H.property,hp H⟩
    apply Subset.antisymm
    · intro Q h
      obtain ⟨q,i,hi⟩ := mem_filter.mp h
      obtain ⟨iq,id'⟩ := mem_inter.mp hi
      obtain ⟨H,_,rfl⟩ := mem_image.mp id'
      rw [iso.old _ H.property _ (hp H) _ q iq]
      exact H.property
    · intro H h
      let J : ↥G := ⟨H,h⟩
      exact mem_filter.mpr ⟨iso.sub h,p J,mem_inter.mpr ⟨hp J,mem_image_of_mem p (mem_attach _ J)⟩⟩
  obtain ⟨sd,vd⟩ := mp (fun H => (f H).1) (fun H => (hf H).1)
  obtain ⟨se,ve⟩ := mp (fun H => (f H).2) (fun H => (hf H).2.1)
  refine ⟨D,E,sd,se,card_image_le.trans (by simp),card_image_le.trans (by simp),vd,ve,?_⟩
  apply Subset.antisymm
  · intro i hi
    rcases mem_union.mp hi with ia | id'
    · obtain ⟨H,h,ih⟩ := mem_biUnion.mp (subA ia)
      exact mem_union_right _ (mem_image.mpr ⟨⟨H,h⟩,mem_attach _ _,((hf ⟨H,h⟩).2.2.1 _ ih ia).symm⟩)
    obtain ⟨H,h,rfl⟩ := mem_image.mp id'
    rcases (hf H).2.2.2.2 with eq | pair
    · exact mem_union_right _ (mem_image.mpr ⟨H,h,eq.symm⟩)
    exact mem_union_left _ pair.1
  · intro i hi
    rcases mem_union.mp hi with ib | ie
    · obtain ⟨H,h,ih⟩ := mem_biUnion.mp (subB ib)
      exact mem_union_right _ (mem_image.mpr ⟨⟨H,h⟩,mem_attach _ _,((hf ⟨H,h⟩).2.2.2.1 _ ih ib).symm⟩)
    obtain ⟨H,h,rfl⟩ := mem_image.mp ie
    rcases (hf H).2.2.2.2 with eq | pair
    · exact mem_union_right _ (mem_image.mpr ⟨H,h,eq⟩)
    exact mem_union_left _ pair.2

end Twice.Round

namespace Twice.Round
open Finset

/-- One spare mark forces distinct nonzero columns on the clear tests.
An old label in a mixed query can be offset by choosing a different
representative for that first-round pool. -/
theorem Two.signatures {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 1 ≤ d)
    (sep : Separate G (R G)) :
    Set.InjOn (tests (clearTests G (R G))) (unused F : Set (Fin n)) := by
  intro a ha b hb same
  have tags (x : Fin n) (hx : x ∈ unused F) := sep.tag (fresh_tests ok iso cnt hx).2
    (show (tests (clearTests G (R G)) x).Nonempty from by
      obtain ⟨Q,z,xq,dis⟩ := ok.outside iso cnt sep x hx
      exact ⟨Q,mem_filter.mpr ⟨mem_filter.mpr ⟨z,dis⟩,xq⟩⟩)
  obtain ⟨A,aa,ca,ta⟩ := tags a ha
  obtain ⟨B,bb,cb,tb⟩ := tags b hb
  obtain ⟨D,E,_,es,dc,ec,dg,eg,bal⟩ := iso.balance aa bb ca cb
  have eq : insert a D = insert b E := ok.compare
    ((card_insert_le a D).trans (by omega)) ((card_insert_le b E).trans (by omega))
    (iso.mark dg (mem_union_right _ ha)) (iso.mark eg (mem_union_right _ hb)) (by
      rw [seen_extra,seen_extra,ta,tb,same,union_assoc,union_assoc,← seen_union,← seen_union,bal])
  have mem : a ∈ insert b E := eq ▸ mem_insert_self _ _
  exact (mem_insert.mp mem).resolve_right (fun h => iso.not_old ha (es h))

theorem incidences {n : ℕ} {W : Family n} {U : Finset (Fin n)}
    (cap : ∀ Q ∈ W, Q.card ≤ 3) :
    ∑ i ∈ U, (tests W i).card ≤ 3 * W.card := by
  calc
    _ = ∑ i ∈ U, ∑ Q ∈ W, (if i ∈ Q then 1 else 0 : ℕ) := by simp [tests,sum_boole]
    _ = ∑ Q ∈ W, ∑ i ∈ U, (if i ∈ Q then 1 else 0 : ℕ) := sum_comm
    _ ≤ ∑ _Q ∈ W, 3 := by
      apply sum_le_sum
      intro Q q
      rw [sum_boole,Nat.cast_id]
      exact (card_le_card (show U.filter (fun i => i ∈ Q) ⊆ Q from
        fun _ h => (mem_filter.mp h).2)).trans (cap _ q)
    _ = _ := by rw [sum_const,smul_eq_mul,Nat.mul_comm]

def simpleCols {n : ℕ} (W : Family n) (U : Finset (Fin n)) :=
  U.filter fun i => (tests W i).card = 1

def singles {n : ℕ} (W : Family n) (U : Finset (Fin n)) :=
  (simpleCols W U).biUnion (tests W)

theorem simple_count {n : ℕ} {W : Family n} {U : Finset (Fin n)}
    (inj : Set.InjOn (tests W) (U : Set (Fin n))) :
    singles W U ⊆ W ∧ (singles W U).card = (simpleCols W U).card := by
  refine ⟨?_,?_⟩
  · intro Q h
    obtain ⟨_,_,t⟩ := mem_biUnion.mp h
    exact (mem_filter.mp t).1
  have pair : (simpleCols W U : Set (Fin n)).PairwiseDisjoint (tests W) := by
    intro i hi j hj ne
    apply disjoint_left.mpr
    intro Q qi qj
    have one (a : Fin n) (ha : a ∈ simpleCols W U) (q : Q ∈ tests W a) : tests W a = {Q} :=
      eq_singleton_iff_unique_mem.mpr
        ⟨q,fun P p => card_le_one.mp (mem_filter.mp ha).2.le P p Q q⟩
    exact ne (inj (mem_filter.mp hi).1 (mem_filter.mp hj).1 ((one i hi qi).trans (one j hj qj).symm))
  unfold singles
  rw [card_biUnion pair,card_eq_sum_ones (simpleCols W U)]
  exact sum_congr rfl (fun i h => (mem_filter.mp h).2)

theorem half {n : ℕ} {W : Family n} {U : Finset (Fin n)}
    (cap : ∀ Q ∈ W, Q.card ≤ 3) (pos : ∀ i ∈ U, (tests W i).Nonempty)
    (inj : Set.InjOn (tests W) (U : Set (Fin n))) : U.card ≤ 2 * W.card := by
  obtain ⟨s,e⟩ := simple_count inj
  have bound := card_le_card s
  have total := incidences (U := U) cap
  have low : ∑ _i ∈ U, 2 ≤ ∑ i ∈ U, ((tests W i).card + if (tests W i).card = 1 then 1 else 0) := by
    apply sum_le_sum
    intro i iu
    have := card_pos.mpr (pos i iu)
    split <;> omega
  rw [sum_const,smul_eq_mul,sum_add_distrib,sum_boole,Nat.cast_id] at low
  unfold simpleCols at e
  omega

end Twice.Round

namespace Twice.Round
open Finset

/-- A pair that shares a pool is charged to that pool. Every remaining
    pair has four positive answers, and those answers identify the pair. -/
theorem double_pairs {n : ℕ} {W : Family n} {U : Finset (Fin n)}
    (cap : ∀ Q ∈ W, Q.card ≤ 3) (deg : ∀ i ∈ U, (tests W i).card = 2)
    (sep : ∀ D E : Finset (Fin n), D ⊆ U → E ⊆ U → D.card ≤ 2 → E.card ≤ 2 →
      seen W D = seen W E → D = E) :
    U.card.choose 2 ≤ 3 * W.card + W.card.choose 4 := by
  let P := W.biUnion fun Q => Q.powersetCard 2
  have shared : P.card ≤ 3 * W.card := by
    calc
      _ ≤ ∑ Q ∈ W, (Q.powersetCard 2).card := card_biUnion_le
      _ ≤ W.card • (3 : ℕ) := by
        apply sum_le_card_nsmul
        intro Q hQ
        rw [card_powersetCard]
        exact (_root_.Nat.choose_le_choose 2 (cap Q hQ)).trans (by decide)
      _ = _ := by simp [Nat.mul_comm]
  have separate : (U.powersetCard 2 \ P).card ≤ (W.powersetCard 4).card := by
    apply card_le_card_of_injOn (seen W)
    · intro D hD
      obtain ⟨hd,out⟩ := mem_sdiff.mp hD
      obtain ⟨sub,size⟩ := mem_powersetCard.mp hd
      apply mem_powersetCard.mpr
      refine ⟨filter_subset _ _, ?_⟩
      obtain ⟨a,b,_,rfl⟩ := card_eq_two.mp size
      have dis : Disjoint (tests W a) (tests W b) := by
        apply disjoint_left.mpr
        intro Q qa qb
        obtain ⟨hq,aq⟩ := mem_filter.mp qa
        have bq := (mem_filter.mp qb).2
        exact out (mem_biUnion.mpr ⟨Q,hq,mem_powersetCard.mpr
          ⟨insert_subset aq (singleton_subset_iff.mpr bq), size⟩⟩)
      have eq : seen W {a,b} = tests W a ∪ tests W b := by
        change seen W (insert a (insert b ∅)) = _
        rw [seen_extra, seen_extra]
        simp [seen]
      rw [eq, card_union_of_disjoint dis, deg a (sub (mem_insert_self _ _)),
        deg b (sub (mem_insert_of_mem (mem_singleton_self _)))]
    · intro D hd E he same
      obtain ⟨du,ds⟩ := mem_powersetCard.mp (mem_sdiff.mp hd).1
      obtain ⟨eu,es⟩ := mem_powersetCard.mp (mem_sdiff.mp he).1
      exact sep D E du eu ds.le es.le same
  have total := card_le_card (show U.powersetCard 2 ⊆ U.powersetCard 2 ∪ P from
    subset_union_left)
  rw [← card_sdiff_add_card, card_powersetCard] at total
  rw [card_powersetCard] at separate
  omega

end Twice.Round

namespace Twice.Round
open Finset

def Decodes {n : ℕ} (W : Family n) (U : Finset (Fin n)) (s : ℕ) : Prop :=
  ∀ D E : Finset (Fin n), D ⊆ U → E ⊆ U → D.card ≤ s → E.card ≤ s →
    seen W D = seen W E → D = E

theorem Decodes.shrink {n : ℕ} {W : Family n} {U : Finset (Fin n)} (sep : Decodes W U 2)
    (cap : ∀ Q ∈ W, Q.card ≤ 3) (two : ∀ a, (tests W a).card ≤ 2) :
    ∃ p w l : ℕ, U.card = p+w ∧ W.card = p+l ∧ 2*w ≤ 3*l ∧ w.choose 2 ≤ 3*l + l.choose 4 := by
  have inj : Set.InjOn (tests W) (U : Set (Fin n)) := by
    intro i hi j hj eq
    apply singleton_injective
    exact sep {i} {j} (singleton_subset_iff.mpr hi) (singleton_subset_iff.mpr hj) (by simp) (by simp)
      (by change seen W (insert i ∅) = seen W (insert j ∅); rw [seen_extra,seen_extra,eq])
  obtain ⟨sub,count⟩ := simple_count inj
  let V := U \ simpleCols W U
  let T := W \ singles W U
  have small : simpleCols W U ⊆ U := filter_subset _ _
  have vt : ∀ i ∈ V, i ∈ U := fun _ hi => (mem_sdiff.mp hi).1
  have exclusive (i : Fin n) (hi : i ∈ V) (Q : Finset (Fin n)) (q : Q ∈ singles W U) : i ∉ Q := by
    intro iq
    obtain ⟨j,jc,t⟩ := mem_biUnion.mp q
    obtain ⟨ju,one⟩ := mem_filter.mp jc
    have sub : tests W j ⊆ seen W {i} := by
      intro P p
      rw [card_le_one.mp one.le P p Q t]
      exact mem_filter.mpr ⟨(mem_filter.mp t).1,i,mem_inter.mpr ⟨iq,mem_singleton_self _⟩⟩
    have eq := sep (insert j {i}) {i} (insert_subset ju (singleton_subset_iff.mpr (vt i hi)))
      (singleton_subset_iff.mpr (vt i hi)) ((card_insert_le j {i}).trans (by simp))
      (by simp) (by rw [seen_extra,union_eq_right.mpr sub])
    have e : j = i := mem_singleton.mp (show j ∈ ({i} : Finset (Fin n)) from eq ▸ mem_insert_self _ _)
    exact (mem_sdiff.mp hi).2 (e ▸ jc)
  have keep (D : Finset (Fin n)) (sd : D ⊆ V) : seen T D = seen W D := by
    ext Q
    simp only [seen,T,mem_filter,mem_sdiff]
    constructor
    · exact fun h => ⟨h.1.1,h.2⟩
    rintro ⟨q,i,h⟩
    exact ⟨⟨q,fun qs => exclusive i (sd (mem_inter.mp h).2) Q qs (mem_inter.mp h).1⟩,i,h⟩
  have deg (i : Fin n) (hi : i ∈ V) : (tests T i).card = 2 := by
    have same : tests T i = tests W i := by
      ext Q
      simp only [tests,T,mem_filter,mem_sdiff]
      exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,fun q => exclusive i hi Q q h.2⟩,h.2⟩⟩
    rw [same]
    have ne : (tests W i).card ≠ 1 :=
      fun e => (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨vt i hi,e⟩)
    have pos : 0 < (tests W i).card := by
      by_contra bad
      have zero := card_eq_zero.mp (Nat.eq_zero_of_not_pos bad)
      have eq := sep {i} ∅ (singleton_subset_iff.mpr (vt i hi)) (empty_subset _) (by simp)
        (by simp) (by change seen W (insert i ∅) = _; rw [seen_extra,zero,empty_union])
      exact notMem_empty _ (eq ▸ mem_singleton_self i)
    have := two i
    omega
  have lim : ∀ Q ∈ T, Q.card ≤ 3 := fun Q q => cap _ (mem_sdiff.mp q).1
  refine ⟨(simpleCols W U).card,V.card,T.card,?_,?_,?_,double_pairs lim deg ?_⟩
  · unfold V
    rw [card_sdiff_of_subset small]
    have := card_le_card small
    omega
  · unfold T
    rw [card_sdiff_of_subset sub]
    have := card_le_card sub
    omega
  · have total := incidences (U := V) lim
    rw [sum_congr rfl deg,sum_const,smul_eq_mul,Nat.mul_comm] at total
    exact total
  intro D E dd ee cd ce eq
  rw [keep D dd,keep E ee] at eq
  exact sep D E (dd.trans sdiff_subset) (ee.trans sdiff_subset) cd ce eq

end Twice.Round

namespace Twice.Round
open Finset

/-- With two spare marks, no unused label can share a second-round
query with an old one. Place a mark in the unused column and toggle
the old one, whose only remaining occurrence would be masked. -/
theorem Two.no_mix {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 2 ≤ d)
    (sep : Separate G (R G)) {Q : Finset (Fin n)} (q : Q ∈ R G)
    {i : Fin n} (iq : i ∈ Q) (iu : i ∈ unused F) : Disjoint Q (G.biUnion id) := by
  rw [disjoint_left]
  intro a aq old
  obtain ⟨B,cb,seenB,avoid⟩ := iso.cover a
  have sd := iso.mark seenB (mem_union_right _ iu)
  have same : tests (R G) a ⊆ seen (R G) (insert i B) := by
    intro P p
    rw [(sep.each a old).unique (mem_filter.mp p) ⟨q,aq⟩]
    exact mem_filter.mpr ⟨q,i,mem_inter.mpr ⟨iq,mem_insert_self _ _⟩⟩
  have c := card_insert_le i B
  have eq := ok.compare ((card_insert_le a (insert i B)).trans (by omega)) (by omega)
    (iso.mark sd (mem_union_left _ old)) sd (by rw [seen_extra,union_eq_right.mpr same])
  have ai := (mem_insert.mp (show a ∈ insert i B from eq ▸ mem_insert_self _ _)).resolve_right avoid
  exact iso.not_old iu (ai ▸ old)

/-- Clear tests by themselves must distinguish every subset of the
untouched labels with size at most the number of spare marks. -/
theorem Two.clear_decode {n d h b : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + b ≤ d) (two : 2 ≤ b)
    (sep : Separate G (R G)) :
    Decodes (clearTests G (R G)) (unused F) b := by
  obtain ⟨B,sub,_,cb,sb,_⟩ := iso.select_sub (empty_subset _) (by simp)
  have sweeps (D : Finset (Fin n)) (u : D ⊆ unused F) :
      seen (clearTests G (R G)) D = seen (R G) D := by
    ext Q
    simp only [seen,clearTests,mem_filter]
    constructor
    · exact fun h => ⟨h.1.1,h.2⟩
    rintro ⟨q,i,t⟩
    obtain ⟨iq,id'⟩ := mem_inter.mp t
    exact ⟨⟨q,ok.no_mix iso (by omega) sep q iq (u id')⟩,i,t⟩
  intro D E du eu cd ce same
  rw [sweeps _ du,sweeps _ eu] at same
  have eq := ok.compare ((card_union_le B D).trans (by omega))
    ((card_union_le B E).trans (by omega)) (iso.union sb (du.trans subset_union_right))
    (iso.union sb (eu.trans subset_union_right)) (by rw [seen_union,seen_union,same])
  ext i
  constructor
  · intro id'
    have ie : i ∈ B ∪ E := eq ▸ mem_union_right B id'
    exact (mem_union.mp ie).resolve_left (fun ib => iso.not_old (du id') (sub ib))
  · intro ie
    have id' : i ∈ B ∪ D := eq.symm ▸ mem_union_right B ie
    exact (mem_union.mp id').resolve_left (fun ib => iso.not_old (eu ie) (sub ib))

end Twice.Round

namespace Twice.Round
open Finset

theorem Two.branch {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (iso : Isolated F G) (cnt : G.card + 1 ≤ d) :
    ∃ c : ℕ, F.card + (G.biUnion id).card + c ≤ h ∧
      (unused F).card ≤ 2*c ∧ (G.card+3 ≤ d → (unused F).card ≤ c) ∧
      (G.card+2 ≤ d → ∃ p w l : ℕ, (unused F).card = p+w ∧ c = p+l ∧
        2*w ≤ 3*l ∧ w.choose 2 ≤ 3*l + l.choose 4) := by
  let W := clearTests G (R G)
  obtain ⟨D,_,cd,sd,_⟩ := iso.select (empty_subset _) (by simp)
  have cap := ok.capR D (by omega)
  have time := ok.time D (by omega)
  have two := ok.twice D (by omega)
  rw [sd] at cap time two
  have sep := ok.isolate iso cnt
  have sub : W ⊆ R G := filter_subset _ _
  have cost : (G.biUnion id).card ≤ 1 * (R G \ W).card := by
    refine cover_count ?_ ?_
    · intro i hi
      obtain ⟨Q,⟨hz,iq⟩,_⟩ := sep.each i hi
      have out : Q ∉ W := fun h => disjoint_left.mp (mem_filter.mp h).2 iq hi
      exact ⟨Q,mem_sdiff.mpr ⟨hz,out⟩,iq⟩
    intro Q h
    apply card_le_one.mpr
    intro i hi j hj
    exact sep.split Q (mem_sdiff.mp h).1 i (mem_inter.mp hi).2 j
      (mem_inter.mp hj).2 (mem_inter.mp hi).1 (mem_inter.mp hj).1
  rw [one_mul,card_sdiff_of_subset sub] at cost
  have wc : ∀ Q ∈ W, Q.card ≤ 3 := fun _ h => cap _ (sub h)
  have wt (i : Fin n) : (tests W i).card ≤ 2 := by
    have st : tests W i ⊆ tests (R G) i :=
      fun _ h => mem_filter.mpr ⟨sub (mem_filter.mp h).1,(mem_filter.mp h).2⟩
    exact (card_le_card st).trans ((Nat.le_add_left _ _).trans (two i))
  have := card_le_card sub
  refine ⟨W.card,by omega,half wc ?_ (ok.signatures iso cnt sep),?_,?_⟩
  · intro a ha
    obtain ⟨Q,z,aq,dis⟩ := ok.outside iso cnt sep a ha
    exact ⟨Q,mem_filter.mpr ⟨mem_filter.mpr ⟨z,dis⟩,aq⟩⟩
  · intro many
    exact one_round wt (ok.clear_decode iso many (by decide) sep)
  intro enough
  exact (ok.clear_decode iso enough (by decide) sep).shrink wc wt

end Twice.Round

namespace Twice.Round
open Finset

/-- With two spare marks the only possible exceptions to these
linear bounds have (w,l) = (6,4), (7,5) or (9,6). The pair count
excludes all three. -/
theorem density {w l : ℕ} (load : 2*w ≤ 3*l)
    (pairs : w.choose 2 ≤ 3*l + l.choose 4) : w ≤ l+1 ∨ w+4 ≤ 2*l := by
  by_contra fail
  have cases : (w = 6 ∧ l = 4) ∨ (w = 7 ∧ l = 5) ∨ (w = 9 ∧ l = 6) := by omega
  rcases cases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> norm_num [Nat.choose] at pairs

def groups {n : ℕ} (F : Family n) := F.filter (fun Q => 2 ≤ Q.card)

theorem groups_sub {n : ℕ} {F : Family n} : groups F ⊆ F := filter_subset _ _

theorem Two.pick {n d h : ℕ} {F G : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (part : Partitioned F) (sub : G ⊆ groups F) :
    Isolated F G := by
  refine ⟨sub.trans groups_sub,?_,fun Q q => part _ (groups_sub (sub q))⟩
  intro Q q
  obtain ⟨f,s⟩ := mem_filter.mp (sub q)
  have bound := ok.cap Q f
  omega

/-- Charge one place per test, one more per nonsingleton and a third
per triple. This permits empty first-round tests. -/
theorem Two.places {n d h : ℕ} {F : Family n} {R : Family n → Family n} (ok : Two F R d h) :
    n ≤ F.card + (groups F).card + ((groups F).filter fun Q => Q.card = 3).card +
      (unused F).card := by
  have cover : univ ⊆ F.biUnion id ∪ unused F := by
    intro i _
    by_cases mem : ∃ Q ∈ F, i ∈ Q
    · exact mem_union_left _ (mem_biUnion.mpr mem)
    exact mem_union_right _ (mem_filter.mpr ⟨mem_univ _,fun Q q iq => mem ⟨Q,q,iq⟩⟩)
  have bound := (card_le_card cover).trans (card_union_le _ _)
  rw [card_univ,Fintype.card_fin] at bound
  apply bound.trans
  apply Nat.add_le_add_right
  calc
    _ ≤ ∑ Q ∈ F, Q.card := card_biUnion_le
    _ ≤ ∑ Q ∈ F, (1 + (if 2 ≤ Q.card then 1 else 0) +
        (if Q.card = 3 then 1 else 0) : ℕ) := by
      apply sum_le_sum
      intro Q q
      have := ok.cap Q q
      split <;> split <;> omega
    _ = _ := by
      have eq : (groups F).filter (fun Q => Q.card = 3) = F.filter (fun Q => Q.card = 3) := by
        ext Q
        simp only [groups,mem_filter]
        grind
      rw [eq,sum_add_distrib,sum_add_distrib,sum_const,smul_eq_mul,mul_one,
        sum_boole,sum_boole,Nat.cast_id,Nat.cast_id]
      rfl

end Twice.Round

namespace Twice.Round
open Finset

/-- Choose as many triples as possible among d-1 nonsingleton tests.
If there are fewer than d-1 nonsingletons, declare all of them positive. -/
theorem Two.structural {n d h : ℕ} {F : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (hd : 3 ≤ d) :
    n ≤ h ∨ (n+1)/2 + 2*(d-1) ≤ h ∨
      ((n+2)/3 + 3*(d-1) ≤ h ∧ ∃ Q ∈ F, Q.card = 3) := by
  obtain ⟨B,S,good,pull,part⟩ := ok.normalize hd
  let L := groups B
  let A := L.filter (fun Q => Q.card = 3)
  have place : n ≤ B.card + L.card + A.card + (unused B).card := good.places
  have lb : L ⊆ B := groups_sub
  have al : A ⊆ L := filter_subset _ _
  have lc := card_le_card lb
  have ac := card_le_card al
  by_cases full : d-1 ≤ A.card
  · right; right
    obtain ⟨G,_,ga,c⟩ := exists_subsuperset_card_eq (empty_subset A) (by simp) full
    have iso := good.pick part (ga.trans al)
    have eq : G.filter (fun Q => Q.card = 3) = G :=
      filter_true_of_mem fun _ q => (mem_filter.mp (ga q)).2
    obtain ⟨w,budget,load,_⟩ := good.branch iso (by omega)
    rw [iso.count,eq] at budget
    obtain ⟨Q,q⟩ := card_pos.mp (show 0 < A.card by omega)
    obtain ⟨P,p,sub⟩ := pull Q (lb (al q))
    have le := card_le_card sub
    have := (mem_filter.mp q).2
    have := ok.cap P p
    exact ⟨by omega,P,p,by omega⟩
  by_cases many : d-1 ≤ L.card
  · obtain ⟨G,ag,gl,c⟩ := exists_subsuperset_card_eq al (by omega) many
    have iso := good.pick part gl
    have bound := card_le_card (show A ⊆ G.filter (fun Q => Q.card = 3) from
      fun _ q => mem_filter.mpr ⟨ag q,(mem_filter.mp q).2⟩)
    obtain ⟨w,budget,load,_⟩ := good.branch iso (by omega)
    rw [iso.count] at budget
    exact Or.inr (Or.inl (by omega))
  have iso := good.pick part (show L ⊆ groups B from Subset.rfl)
  obtain ⟨c,budget,_,three,two⟩ := good.branch iso (by omega)
  have sizes : (L.biUnion id).card = 2*L.card + A.card := iso.count
  by_cases few : L.card+3 ≤ d
  · have := three few
    exact Or.inl (by omega)
  obtain ⟨p,w,l,nu,nc,limit,edges⟩ := two (by omega)
  rcases density limit edges with small|high
  · exact Or.inl (by omega)
  exact Or.inr (Or.inl (by omega))

end Twice.Round

namespace Twice.Round
open Finset

private structure Batches {n : ℕ} (U : Finset (Fin n)) (F : Family n) (k : ℕ) : Prop where
  cover : ∀ i ∈ U, ∃ Q ∈ F, i ∈ Q
  small : ∀ Q ∈ F, Q ⊆ U ∧ Q.card ≤ k
  once : ∀ i : Fin n, (tests F i).card ≤ 1

-- Take at most k labels at a time. The last pool can be shorter.
private theorem bundle {n k m : ℕ} (U : Finset (Fin n)) (room : U.card ≤ m*k) :
    ∃ F : Family n, Batches U F k ∧ F.card ≤ m := by
  induction m generalizing U with
  | zero =>
    have h : U = ∅ := card_eq_zero.mp (by simpa using room)
    exact ⟨∅,⟨by simp [h],by simp,by simp [tests]⟩,by simp⟩
  | succ m ih =>
    obtain ⟨S,_,sub,sz⟩ := exists_subsuperset_card_eq (empty_subset U)
      (by simp) (min_le_right k U.card)
    rw [Nat.succ_mul] at room
    obtain ⟨F,b,ct⟩ := ih (U \ S) (by rw [card_sdiff_of_subset sub]; omega)
    refine ⟨insert S F,⟨?_,?_,?_⟩,(card_insert_le S F).trans (by omega)⟩
    · intro i hi
      by_cases inside : i ∈ S
      · exact ⟨S,mem_insert_self _ _,inside⟩
      obtain ⟨Q,q,iq⟩ := b.cover i (mem_sdiff.mpr ⟨hi,inside⟩)
      exact ⟨Q,mem_insert_of_mem q,iq⟩
    · intro Q q
      rcases mem_insert.mp q with rfl|q
      · exact ⟨sub,by omega⟩
      exact ⟨(b.small _ q).1.trans sdiff_subset,(b.small _ q).2⟩
    intro i
    apply card_le_one.mpr
    intro Q q P p
    obtain ⟨q,iq⟩ := mem_filter.mp q
    obtain ⟨p,ip⟩ := mem_filter.mp p
    rcases mem_insert.mp q with rfl|qf <;> rcases mem_insert.mp p with rfl|pf
    · rfl
    · exact ((mem_sdiff.mp ((b.small _ pf).1 ip)).2 iq).elim
    · exact ((mem_sdiff.mp ((b.small _ qf).1 iq)).2 ip).elim
    exact card_le_one.mp (b.once i) Q (mem_filter.mpr ⟨qf,iq⟩) P (mem_filter.mpr ⟨pf,ip⟩)

private theorem Batches.hits {n k : ℕ} {U : Finset (Fin n)} {F : Family n}
    (b : Batches U F k) (D : Finset (Fin n)) : (seen F D).card ≤ D.card := by
  have sub : seen F D ⊆ D.biUnion (tests F) := by
    intro Q h
    obtain ⟨q,i,hi⟩ := mem_filter.mp h
    obtain ⟨iq,id⟩ := mem_inter.mp hi
    exact mem_biUnion.mpr ⟨i,id,mem_filter.mpr ⟨q,iq⟩⟩
  calc
    _ ≤ _ := card_le_card sub
    _ ≤ ∑ i ∈ D, (tests F i).card := card_biUnion_le
    _ ≤ ∑ _i ∈ D, (1 : ℕ) := sum_le_sum (fun i _ => b.once i)
    _ = _ := by simp

-- With as many hit pools as allowed marks, each positive pool
-- contains just one mark. Otherwise deleting a mark preserves all hits.
private theorem Batches.saturated {n k d : ℕ} {U : Finset (Fin n)} {F : Family n}
    (b : Batches U F k) {D : Finset (Fin n)} (size : D.card ≤ d) (full : (seen F D).card = d)
    {Q : Finset (Fin n)} (q : Q ∈ F) {i j : Fin n} (iq : i ∈ Q) (id : i ∈ D)
    (jq : j ∈ Q) (jd : j ∈ D) : j = i := by
  by_contra ne
  have sub : seen F D ⊆ seen F (D.erase i) := by
    intro P h
    obtain ⟨p,x,hx⟩ := mem_filter.mp h
    obtain ⟨xp,xd⟩ := mem_inter.mp hx
    refine mem_filter.mpr ⟨p,?_⟩
    by_cases xi : x = i
    · subst x
      have eq := card_le_one.mp (b.once i) P (mem_filter.mpr ⟨p,xp⟩)
        Q (mem_filter.mpr ⟨q,iq⟩)
      exact ⟨j,mem_inter.mpr ⟨eq.symm ▸ jq,mem_erase.mpr ⟨ne,jd⟩⟩⟩
    exact ⟨x,mem_inter.mpr ⟨xp,mem_erase.mpr ⟨xi,xd⟩⟩⟩
  have keep := (card_le_card sub).trans (b.hits _)
  have less := card_erase_lt_of_mem id
  omega

private def probeEach {n : ℕ} (X : Finset (Fin n)) : Family n :=
  X.image fun a => {a}

private theorem probeEach_small {n : ℕ} (X : Finset (Fin n)) :
    ∀ Q ∈ probeEach X, Q.card ≤ 1 := by
  intro Q q
  obtain ⟨i,_,rfl⟩ := mem_image.mp q
  simp

private theorem probeEach_once {n : ℕ} (X : Finset (Fin n)) (i : Fin n) :
    (tests (probeEach X) i).card ≤ 1 := by
  have only : ∀ Q ∈ tests (probeEach X) i, Q = {i} := by
    intro Q q
    obtain ⟨s,h⟩ := mem_filter.mp q
    obtain ⟨j,_,rfl⟩ := mem_image.mp s
    rw [mem_singleton.mp h]
  exact card_le_one.mpr fun Q q P p => (only Q q).trans (only P p).symm

private theorem probeEach_read {n : ℕ} {X D E : Finset (Fin n)}
    (same : seen (probeEach X) D = seen (probeEach X) E) {i : Fin n} (ix : i ∈ X) :
    i ∈ D ↔ i ∈ E := by
  have q : ({i} : Finset (Fin n)) ∈ probeEach X := mem_image.mpr ⟨i,ix,rfl⟩
  have iff_mem (A : Finset (Fin n)) : i ∈ A ↔ ({i} : Finset (Fin n)) ∈ seen (probeEach X) A := by
    constructor
    · exact fun h => mem_filter.mpr ⟨q,i,mem_inter.mpr ⟨mem_singleton_self i,h⟩⟩
    intro h
    obtain ⟨j,hj⟩ := (mem_filter.mp h).2
    obtain ⟨ji,ja⟩ := mem_inter.mp hj
    exact mem_singleton.mp ji ▸ ja
  rw [iff_mem D,iff_mem E,same]

-- Read every label in every positive pool, skipping the least label
-- in each pool when the first batch has exactly d positive answers.
private def readPool {n d : ℕ} (G : Family n) (Q : Finset (Fin n)) : Finset (Fin n) :=
  if h : G.card = d ∧ Q.Nonempty then Q.erase (Q.min' h.2) else Q

private theorem Batches.review_size {n k d : ℕ} {F : Family n}
    (b : Batches univ F k) (kd : k ≤ d) (D : Finset (Fin n)) (sz : D.card ≤ d) :
    (probeEach ((seen F D).biUnion (readPool (d := d) (seen F D)))).card ≤ k*(d-1) := by
  let G := seen F D
  let skip := if G.card = d then 1 else 0
  have small : ∀ Q ∈ G, (readPool (d := d) G Q).card ≤ k - skip := by
    intro Q q
    obtain ⟨f,i,hi⟩ := mem_filter.mp q
    have ne : Q.Nonempty := ⟨i,(mem_inter.mp hi).1⟩
    have cap := (b.small _ f).2
    unfold readPool skip
    by_cases full : G.card = d
    · rw [dif_pos ⟨full,ne⟩,if_pos full,card_erase_of_mem (min'_mem Q ne)]
      omega
    rw [dif_neg (fun h => full h.1),if_neg full]
    exact cap
  calc
    _ ≤ (G.biUnion (readPool (d := d) G)).card := card_image_le
    _ ≤ ∑ Q ∈ G, (readPool (d := d) G Q).card := card_biUnion_le
    _ ≤ ∑ _Q ∈ G, (k-skip) := sum_le_sum small
    _ = G.card * (k-skip) := by rw [sum_const,smul_eq_mul]
    _ ≤ k*(d-1) := by
      have few : G.card ≤ d := (b.hits D).trans sz
      unfold skip
      by_cases full : G.card = d
      · rw [if_pos full,full,Nat.mul_sub,Nat.mul_sub,Nat.mul_one,Nat.mul_one,Nat.mul_comm d k]
        omega
      rw [if_neg full,Nat.sub_zero,Nat.mul_comm k]
      exact Nat.mul_le_mul_right _ (by omega)

private theorem Batches.review_subset {n k d : ℕ} {F : Family n}
    (b : Batches univ F k) {D E : Finset (Fin n)} (sz : D.card ≤ d)
    (same : seen F D = seen F E)
    (second : let G := seen F D
              let Z := probeEach (G.biUnion (readPool (d := d) G))
              seen Z D = seen Z E) : D ⊆ E := by
  intro i id
  obtain ⟨Q,q,iq⟩ := b.cover i (mem_univ i)
  have hit : Q ∈ seen F D := mem_filter.mpr ⟨q,i,mem_inter.mpr ⟨iq,id⟩⟩
  have read_eq (j : Fin n) (r : j ∈ readPool (d := d) (seen F D) Q) : j ∈ D ↔ j ∈ E :=
    probeEach_read second (mem_biUnion.mpr ⟨Q,hit,r⟩)
  by_cases readi : i ∈ readPool (d := d) (seen F D) Q
  · exact (read_eq i readi).mp id
  unfold readPool at readi
  split at readi
  next full =>
    have omitted : i = Q.min' full.2 := by
      by_contra ne
      exact readi (mem_erase.mpr ⟨ne,iq⟩)
    rw [same] at hit
    obtain ⟨j,hj⟩ := (mem_filter.mp hit).2
    obtain ⟨jq,je⟩ := mem_inter.mp hj
    by_contra no
    have ne : j ≠ i := fun e => no (e ▸ je)
    have jd := (read_eq j (by
      rw [readPool,dif_pos full,← omitted]
      exact mem_erase.mpr ⟨ne,jq⟩)).mpr je
    exact ne (b.saturated sz full.1 q iq id jq jd)
  exact (readi iq).elim

def Capped {n : ℕ} (F : Family n) (R : Family n → Family n) (k : ℕ) : Prop :=
  (∀ Q ∈ F, Q.card ≤ k) ∧ (∀ G, ∀ Q ∈ R G, Q.card ≤ k)

private theorem disjointBatches {n k d m h : ℕ} (pos : 1 ≤ k) (cap : k ≤ 3) (hd : 3 ≤ d)
    (room : n ≤ m*k) (cost : m + k*(d-1) ≤ h) :
    ∃ (F : Family n) (R : Family n → Family n), Two F R d h ∧ Capped F R k := by
  obtain ⟨F,b,fc⟩ := bundle (univ : Finset (Fin n)) (k := k) (m := m) (by simpa using room)
  let R : Family n → Family n := fun G => probeEach (G.biUnion (readPool (d := d) G))
  refine ⟨F,R,?_,fun Q q => (b.small Q q).2,fun _ Q q => (probeEach_small _ Q q).trans pos⟩
  refine ⟨fun Q q => (b.small Q q).2.trans cap,
    fun _ _ Q q => (probeEach_small _ Q q).trans (by decide),?_,?_,?_⟩
  · intro D sz
    exact (Nat.add_le_add fc (b.review_size (cap.trans hd) D sz)).trans cost
  · intro D _ i
    exact Nat.add_le_add (b.once i) (probeEach_once _ i)
  intro D E sd se same second
  apply Subset.antisymm (b.review_subset sd same second)
  rw [same] at second
  exact b.review_subset se same.symm second.symm

private theorem eachAlone {n d h : ℕ} (cost : n ≤ h) :
    ∃ (F : Family n) (R : Family n → Family n), Two F R d h ∧ Capped F R 2 := by
  refine ⟨probeEach univ,fun _ => ∅,?_,fun Q q => (probeEach_small _ Q q).trans (by decide),by simp⟩
  refine ⟨fun Q q => (probeEach_small _ Q q).trans (by decide),by simp,?_,?_,?_⟩
  · intro D _
    simp only [card_empty,add_zero]
    exact card_image_le.trans (by simpa using cost)
  · intro D _ i
    exact Nat.add_le_add (probeEach_once univ i)
      (show (tests (∅ : Family n) i).card ≤ 1 by simp [tests])
  intro D E _ _ same _
  ext i
  exact probeEach_read same (mem_univ i)

theorem pair_attainable {n d h : ℕ} (hd : 3 ≤ d)
    (cost : min n ((n+1)/2+2*(d-1)) ≤ h) :
    ∃ (F : Family n) (R : Family n → Family n), Two F R d h ∧ Capped F R 2 := by
  rcases min_le_iff.mp cost with cheap|pairs
  · exact eachAlone cheap
  exact disjointBatches (m := (n+1)/2) (by decide) (by decide) hd (by omega) pairs

/-- Select individual tests, disjoint pairs or disjoint triples.
All follow-up tests are individual and use only the first batch's answers. -/
theorem attainable {n d h : ℕ} (hd : 3 ≤ d)
    (cost : min n (min ((n+1)/2+2*(d-1)) ((n+2)/3+3*(d-1))) ≤ h) :
    ∃ (F : Family n) (R : Family n → Family n), Two F R d h := by
  by_cases cheap : min n ((n+1)/2+2*(d-1)) ≤ h
  · obtain ⟨F,R,ok,_⟩ := pair_attainable hd cheap
    exact ⟨F,R,ok⟩
  obtain ⟨F,R,ok,_⟩ := disjointBatches (n := n) (h := h) (m := (n+2)/3) (k := 3)
    (by decide) (by decide) hd (by omega) (by omega)
  exact ⟨F,R,ok⟩

end Twice.Round

namespace Twice.Round

/-- The exact two-round costs, allowing arbitrary overlap in either batch. -/
theorem exact_pair {n d h : ℕ} (hd : 3 ≤ d) :
    (∃ (F : Family n) (R : Family n → Family n), Two F R d h ∧ Capped F R 2) ↔
      min n ((n+1)/2+2*(d-1)) ≤ h := by
  refine ⟨?_,pair_attainable hd⟩
  rintro ⟨F,R,ok,cap⟩
  rcases ok.structural hd with a|b|⟨_,Q,q,e⟩
  · exact min_le_iff.mpr (Or.inl a)
  · exact min_le_iff.mpr (Or.inr b)
  have := cap.1 Q q
  omega

theorem exact_triple {n d h : ℕ} (hd : 3 ≤ d) :
    (∃ (F : Family n) (R : Family n → Family n), Two F R d h) ↔
      min n (min ((n+1)/2+2*(d-1)) ((n+2)/3+3*(d-1))) ≤ h := by
  refine ⟨?_,attainable hd⟩
  rintro ⟨F,R,ok⟩
  have := ok.structural hd
  rw [min_le_iff,min_le_iff]
  tauto

theorem Two.lower {n d h : ℕ} {F : Family n} {R : Family n → Family n}
    (ok : Two F R d h) (hd : 3 ≤ d) (large : 6*d ≤ n+6) :
    (n+2)/3 + 3*(d-1) ≤ h := by
  have := (exact_triple hd).mp ⟨F,R,ok⟩
  omega

theorem Two.batch (h : ℕ) :
    (∃ (F : Family 96) (R : Family 96 → Family 96), Two F R 4 h) ↔ 41 ≤ h :=
  exact_triple (by decide)

end Twice.Round

namespace Twice.Round

theorem cutoff {n d : ℕ} (hd : 3 ≤ d) :
    (∃ h < n, ∃ (F : Family n) (R : Family n → Family n), Two F R d h) ↔ 4*d ≤ n+2 := by
  constructor
  · rintro ⟨h,lt,w⟩
    have := (exact_triple hd).mp w
    omega
  intro fits
  refine ⟨n-1,by omega,(exact_triple hd).mpr ?_⟩
  omega

/-- The two-round penalty compared to unrestricted feedback is
at most one test under cap two and at most two under cap three. -/
theorem penalty {n d h : ℕ} (hd : 4 ≤ d) :
    (Achievable 2 d n h → ∃ (F : Family n) (R : Family n → Family n),
      Two F R d (h+1) ∧ Capped F R 2) ∧
    (Achievable 3 d n h → ∃ (F : Family n) (R : Family n → Family n),
      Two F R d (h+2)) := by
  rw [exact_cost (by decide) hd,exact_cost (by decide) hd,
      exact_pair (by omega),exact_triple (by omega)]
  by_cases four : d = 4 <;> simp only [optimum,four,↓reduceIte,show (2:ℕ) ≠ 3 by decide] <;> omega

/-- Both gaps are attained. -/
theorem sharp (h : ℕ) :
    (Achievable 2 4 96 h ↔ 53 ≤ h) ∧
    ((∃ (F : Family 96) (R : Family 96 → Family 96), Two F R 4 h ∧ Capped F R 2) ↔ 54 ≤ h) ∧
    (Achievable 3 5 97 h ↔ 43 ≤ h) ∧
    ((∃ (F : Family 97) (R : Family 97 → Family 97), Two F R 5 h) ↔ 45 ≤ h) := by
  exact ⟨(batch h).1,exact_pair (by decide),exact_cost (by decide) (by decide),exact_triple (by decide)⟩

end Twice.Round

#print axioms Twice.capacity
#print axioms Twice.exact_cost
#print axioms Twice.batch
#print axioms Twice.Lower.Works.mask
#print axioms Twice.Lower.Works.tight
#print axioms Twice.Lower.Works.necessary
#print axioms Twice.build
#print axioms Twice.prune
#print axioms Twice.necessary_recurrence
#print axioms Twice.full_recurrence
#print axioms Twice.exact_table
#print axioms Twice.Feasible.seated
#print axioms Twice.cutoff
#print axioms Twice.pairs_suffice
#print axioms Twice.crossing
#print axioms Twice.Round.one_round
#print axioms Twice.Round.Two.lower
#print axioms Twice.Round.Two.batch
#print axioms Twice.Round.Two.structural
#print axioms Twice.Round.exact_pair
#print axioms Twice.Round.exact_triple
#print axioms Twice.Round.cutoff
#print axioms Twice.Round.penalty
#print axioms Twice.Round.sharp
```

</details>

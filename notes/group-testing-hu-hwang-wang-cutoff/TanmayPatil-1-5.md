# How many rounds does it take to save the last test?

**Group testing with at most four marks, pools of up to six and at most two appearances per label**

Research note for [Left to Solve Biology](https://lefttosolve.com/biology/p/group-testing-hu-hwang-wang-cutoff) · TanmayPatil-1 · developed with OpenAI Codex (GPT-6). Candidate for independent review.

For 96 samples, four rounds suffice for 33 tests. **Saving one more test requires ten rounds.** This is a statement about exact identification in a noiseless mathematical model. The number 96 is an illustration of a capacity formula that applies at every test budget from 32 upward.

## Model and result

Any subset of the $n$ labels with size 0, 1, 2, 3 or 4 can be marked. A test is an OR on at most six distinct labels. Each label can occur at most twice along any realized path, including repeats within a round. Singletons count as tests. A round is a batch of tests all chosen before receiving any answer from that batch. Future rounds may depend on every earlier answer. There is no bound on tests per batch beyond the total budget. The decoder must return the entire marked set correctly on every input.

Let $C_R(T)$ be the largest $n$ for which at most $R$ rounds and $T$ tests suffice on every path. Both budgets are hard limits. A sample that can be inferred need never be individually confirmed.

**Theorem.** For every integer $T\ge32$ the following capacities are exact.

| Rounds allowed $R$ | Capacity $C_R(T)$ | At 32 tests | Fewest tests for 96 labels |
| --- | ---: | ---: | ---: |
| 1 | $T$ | 32 | 96 |
| 2 | $\max(5T-79,6T-117)$ | 81 | 35 |
| 3 | $6T-103$ | 89 | 34 |
| 4 | $6T-100$ | 92 | 33 |
| 5 | $6T-98$ | 94 | 33 |
| 6 through 9 | $6T-97$ | 95 | 33 |
| 10 or more | $6T-96$ | 96 | 32 |

At 31 tests even unrestricted feedback covers at most 90 labels, as shown below. For instance, six rounds and 32 tests suffice for 95 labels. The 96th label costs four extra rounds at that same budget. At two rounds and 35 tests, a simple optimal strategy uses 19 disjoint groups of five, leaving one label untested. With four positive groups, individually test four members of each and infer the fifth. With fewer hits, individually test all members of the positive groups and the untouched label. The maximum is $19+16=35$.

**Interpretation.** If the objective is to reserve as few tests as possible within four feedback rounds, the 96-label answer is 33. If turnaround has a cost, the ten-round strategy might be less attractive. The result concerns worst-case counts only. A prevalence estimate does not guarantee the four-mark ceiling. There is no model of assay errors, dilution, handling losses, patient outcomes or actual elapsed time here.

## Relationship to earlier work

* [Tan and Scarlett, Theorem 7, Section II-B2 and (36)](https://arxiv.org/abs/2004.03119) give zero-error adaptive splitting with limited appearances and allow an upper bound on the number of marks. Taking 16 pools of six and individually reading every member of every positive pool gives 40 tests in two rounds here. Inferring one member per pool when four hit gives 36. The two-round example above saves another test.
* [Inan, Kairouz and Ozgur, Proposition 2](https://doi.org/10.1109/TIT.2019.2951703) give the individual-testing obstruction for a nonadaptive disjunct matrix with column weight at most the defect bound. The one-round obstruction here is elementary. [Vorobyev (2020)](https://doi.org/10.1109/ISIT44484.2020.9173966) addresses a different multistage regime, achieving asymptotically optimal test count for three defectives in five stages. [Cheng, Yang and Du (2019)](https://doi.org/10.1016/j.dam.2019.06.012) also study limited item participation.
* [Gebhard et al.](https://arxiv.org/abs/2004.11860) study group testing with resource constraints. [Vakil, Parnes and Raghavarao (1990)](https://api.zbmath.org/v1/document/4192920) consider nonadaptive testing with at most two marks and exactly two appearances. Graph methods in two-defective search have a long history, including [Andreae (1991)](https://doi.org/10.1016/0012-365X%2891%2990003-K).
* My [earlier note on small pools](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/735718ffb69b4d6af47817bca1dec4e328ea2af8/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-3.md) studies rounds at smaller caps. My [note on sequential optimization](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/37d0695eb63ff7f53109b981eb9e6b4110fd52d1/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-4.md) gives 32 for 96 with unrestricted feedback. It supplies the one-use lemma and the idea of tracking possible extra pairs. The proof here is self-contained.
* The [Hu–Hwang–Wang target](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1390) assumes an exactly known count and allows unlimited reuse. This note studies a related constrained variant. It makes no claim to settle that target.

The proposed contribution is the complete round dependence **at the stated caps and budgets**, in particular the nine-versus-ten-round separation. I found no matching formula in the sources checked. The search cannot establish priority.

## Why a finite calculation is enough

For any fixed round limit,

$$ C_R(T+1)\le C_R(T)+6. $$

Fix all members of a first-round test negative. Omit the test, remove those labels from every other test, and simulate known answers, including empty rows. This gives a valid strategy on all subsets of the remaining population, with one fewer test and at most the original number of rounds. The same argument works with unrestricted feedback.

Consequently all the slope-six upper bounds follow from a single budget, 32, except in the two-round case. There we check 32 through 38 directly. The two lines meet at 38. At 32 tests we need only check up to 32 rounds since empty rounds can be skipped. For the matching lower bounds on capacity we can add arbitrarily many disjoint initial pools without changing the continuation used after the answers. At most four initial pools can hit.

We first bound what **any** strategy can cover, allowing arbitrary overlaps. We then exhibit strategies meeting those bounds. The first Python listing evaluates necessary inequalities with integers. The second checks actual OR transcripts independently of those inequalities.

## Bounds for unresolved labels

A **fresh** label has two uses left. An **old** label has one. Known labels can be removed, simulating their contribution to each answer. While proving a necessary condition we may restrict to any subfamily of possible inputs. We may also expose tests of the same batch one at a time in any order. Their choices were fixed already. Granting the strategy additional freedom to redesign the unexposed part can only make an impossibility bound weaker.

### A one-use lemma

Suppose all remaining labels have one use. There is exactly one mark in each of several disjoint groups of sizes $r_i$ and at most one mark among $f$ optional labels, in all combinations. The optimal worst-case number of tests even with arbitrary feedback is

$$ f+\sum_i(r_i-1). $$

Reading all optional labels and all but one member of each group attains this. For necessity, remove known labels. Two optional labels in a test can be interchanged invisibly. A queried group member can hide an optional mark in its row. Two members of one group can be interchanged invisibly. In each case, the row exhausts the labels on which the inputs differ, so later tests cannot help.

An optional singleton miss or a miss on one member of one group decreases the displayed quantity by one. For a row taking one member from each of two or more groups choose a hit. Keep the inputs where every queried member is marked and the original optional choice is free, together with those in which just one such mark moves to a groupmate and there is no optional mark. After removing the queried labels, the unqueried members of the touched groups join the optional set, with at most one mark in that enlarged set. Its choice determines the removed marks. The quantity does not decrease. With zero tests the family must already have size one, giving zero in the formula. Induction on the remaining tests proves the lemma.

### The basic family and the cost of old labels

There are $x$ fresh and $s$ old labels. Among the old labels are $g$ disjoint required groups, each of size 2 through 6, and $q$ optional labels. Every assignment meeting each group with at most $g+b$ total marks is possible, where $b\ge1$ counts spare marks. Write $w=g+q$ and let $s+t$ tests remain. A baseline chooses one mark per group and nothing else. The one-use cost of just the groups with exactly one each is $L_0=s-w$.

* No test can include two old labels. Choose a baseline avoiding the first. If the second is marked, adding the first is invisible. Otherwise adding either gives the same answers. Both old labels are exhausted.
* If $b\ge2$, any test touching an old label must be a singleton. A marked fresh companion would hide the addition of that old label to a baseline avoiding it.
* At least $s$ tests are necessary. Fix fresh labels negative. On an optional probe take a miss. On a group member take a hit and fix that member marked. The remaining members of its group become optional. Either choice leaves a basic family with one fewer old label and the same spare count. Tests touching none of them do not help. Induct on $s$.

We call $t$ the surplus. When using `limit` below, $w\le4-b$. This width bound will follow from the chosen branches. Some auxiliary arguments with one spare apply to larger widths too.

### One last round

With $b=1$ and surplus $z$, every old label must occur, by adding it to a baseline avoiding it. Delete the rows containing required-group members, leaving at most $z+q$ rows. Each optional old label occupies a distinct singleton column among those rows. The fresh and optional columns **after deletion** must all be nonzero and distinct.

To see nonvanishing, a fresh label occurring only in deleted rows has at most two required partners. If one baseline covers them, adding the label is invisible. If they are different members of the same group, choose one on the baseline, then compare adding the fresh label with adding the second partner. Both rows hit in both inputs. For equality of two nonzero projected columns, each label has at most one deleted partner. Cover the partners together on a baseline and compare adding either label. If the partners are different members of one group, use the opposite partner as that group's baseline member in each input. Again both partner rows hit. Distinct optional columns were already forced.

At most $z$ fresh columns can now be singletons. Counting distinct columns and counting at most six entries per remaining row give respectively

$$ x\le z+\binom{z+q}{2},\qquad 2x\le 7z+5q. $$

For $b\ge2$ all old labels have their own singleton tests. At $b\ge3$ each fresh label must have a singleton row too. Otherwise mark one companion in each of its at most two rows and compare adding it to this input. For $b=2$, any label occurring just once must have a singleton row by the same argument. Remove the $i$ such labels and rows. All remaining fresh labels occur twice. Regard each as an edge between its two rows.

The graph is simple. Two equal columns cannot be distinguished. It has no triangle and no four-cycle, since distinct pairs of edges would light the same vertices. With $m$ vertices, at most one length-two path can join each nonadjacent pair, and none can join adjacent vertices. Hence $\sum_v \deg(v)^2\le m(m-1)$. Cauchy–Schwarz and the degree cap give

$$ E(m)=\min\left(3m,\left\lfloor m\sqrt{m-1}/2\right\rfloor\right) $$

as an edge upper bound for $m\ge1$, with $E(0)=0$. Thus the last-round bound for two spares is the maximum of $i+E(t-i)$ for $0\le i\le t$. The same graph argument applies to columns already exhausted within an earlier batch, by fixing everything else to a baseline.

### One spare and zero surplus

Allow also a graph on the optional old labels. In addition to the basic family with one spare, allow exactly one marked endpoint pair of an edge, with exactly one mark per required group and no further marks. For $t=0$ we claim

$$ x\le \binom{w}{2}-\lvert E_{\rm opt}\rvert. $$

Induct on remaining tests. A fresh-only miss leaves too few tests for the old labels. A required member mixed with any fresh labels is impossible. Fixing the member marked turns its groupmates and those fresh companions into optional old labels in the basic family. Their count, together with other old labels, exceeds the remaining tests. On a required singleton take a miss if its size exceeds two, and otherwise a hit, turning its mate into an isolated optional label. This preserves $w$ and the graph.

For a probe of optional $v$ together with $k$ fresh labels, take a hit. Keep exactly one mark per required group and at most one among the $k$ companions and the $\deg(v)$ neighbors. All those choices are possible. The exhausted $v$ was absent exactly when a companion was marked. The one-use lemma forces $L_0+k+\deg(v)\le s-1$. On a miss delete $v$, its incident edges and the $k$ fresh companions. Applying induction at width $w-1$ and adding $k\le w-1-\deg(v)$ proves the claim. The empty state is immediate.

### One spare and one surplus test

The function `one(R,G)` bounds $x$ from above for $b=t=1$, initially with no optional edges. The sorted tuple $G$ contains group sizes and one entry 1 per optional old label. Its length is $w$. At $R=1$ use the projection bound. For $R\ge2$ maximize over these possibilities.

1. **Old singleton.** Expose it first, with the same choices as in the zero-surplus proof. This reduces one tuple entry by one, dropping zero. We allow the same number of rounds for the rest. This relaxation implies that `one(R,(6,6,6))` dominates all widths at most three when $R\ge2$.
2. **Fresh-only row.** Expose it first. On a hit the row has exactly one mark and all required groups have exactly one each. The one-use lemma forces its size to be at most $w+1$. On a miss apply the zero-surplus bound. Together these allow at most $1+\binom{w+1}{2}$ fresh labels.
3. **Mixed rows only.** First expose the $a$ rows on optional labels, taking misses. At current width $W$, a hit would leave a one-use problem with exactly one mark per group and at most one among the newly seen companions. There are at most $W$ such companions since $s$ tests would remain and $L_0=s-W$, using current values. Already missed companions are known negatives. With $z=w-a$ the union of fresh labels touched this way has size at most

   $$ k=\binom{w+1}{2}-\binom{z+1}{2}. $$

   Delete the $a$ ones to give $H$. With no remaining probes, add $k$ to `one(R-1,H)`.

For the remaining mixed rows the following restrictions matter. A fresh label shared by an optional and a required probe would make adding the optional label indistinguishable from adding that fresh label on a baseline selecting the required pivot. Sharing between distinct groups lets a baseline mask the fresh label. Sharing within a group lets the fresh label mask the choice of either queried member as the group's mark. In each comparison the differing labels are exhausted in the batch.

No required probe can take two fresh companions, and required probes can involve only one group. Otherwise expose one probe with two or more companions, or one probe in each of two groups. Fix the queried old members marked. Their other groupmates become optional and at least two fresh companions become optional old labels. This exceeds the remaining tests by the basic old-label bound, since the surplus was just one. This argument exposes only the indicated probes, even if other rows in the batch were already planned.

So let $p$ members of one group of size $r$ be probed with one distinct companion each, and let $u=r-p$. For exactly one positive probe, the hit companion becomes an optional center and the $u$ unprobed members become optional leaves. Every choice in the basic one-spare family is possible with the hit old pivot marked. Every center-leaf pair is also possible when that pivot was absent. The new width is $z+u$ and the surplus is zero. Thus at most $\binom{z+u}{2}-u$ fresh labels can remain. When $u\ge2$, the all-miss outcome also requires the bound `one(R-1,H')` replacing $r$ by $u$ and sorting. We may ignore this constraint for smaller $u$.

Finally, if $p\ge2$, consider exactly two hits. Both old pivots can be marked, or one pivot can be replaced by its companion. This leaves the other groups with one each and at most one mark among those two companions. If $L'$ is the sum of size minus one over the other groups, there are $L'+z+u$ tests left. Therefore $z+u\ge2$ by the one-use lemma. The code takes $k+p$ plus the smaller applicable bound on the untouched labels. The recursion decreases the round count or decreases the old-label count at the same round count.

### Two or more spare marks

`limit(R,b,t)` is a uniform **upper bound** on $x$ for any basic family with $w\le4-b$ and $b\in\{2,3,4\}$. At the root $s=0$, $b=4$ and $t=T$. The last-round bounds start the induction. For more rounds we use necessary conditions on selected answers. We do not need to assert that the relaxed intermediate bounds are achievable.

All probes of old labels must be singletons. Expose these first. Take optional misses. Within each required group take all misses if at least two members remain unqueried. Otherwise fix one probed member marked, the other probed members negative, and leave any unqueried member optional. For $c$ probes this leaves $s-c$ old labels, the same surplus $t$ and spare count $b$, and no larger width. All assignments of the resulting basic family extend to the chosen answers. In particular $w\le4-b$ is preserved.

Let $m$ fresh-only rows be in the batch, leaving $v$ fresh labels untouched. If they all miss, the remaining surplus $L=t-m$ must be nonnegative and

$$ v\le \text{limit}(R-1,b,L). $$

The following additional constraints may tighten this bound on the **same** $v$.

**Two spares.** Labels occurring twice among these $m$ rows form the simple graph discussed above. Let $D_i$ count the private labels occurring only in row $i$ in this batch. These have one use left. Write $d=\max_i D_i$, taking zero for an empty batch.

* If $D_i\ge2$, choose only row $i$ positive via a private mark. The private labels there form a new required group, with one spare mark left. Hence $D_i\le L$. Use the one-spare bounds below with surplus $L-d$ for the largest such group.
* For an edge $ij$, mark that edge label. The two sets of private labels are now optional old labels, with one spare. The old-label bound forces $D_i+D_j\le L$. Consequently the degree of $i$ is at most the smaller of $6-D_i$ and the number of eligible other vertices $j$.
* For any two rows with private labels, choose one private mark per row, and exactly one per previous required group. The one-use lemma costs $s'-w'+D_i+D_j-2$ after the batch, with $s',w'$ taken just after exposing the old probes. There are $s'+L$ tests remaining and $w'\le2$. Hence $D_i+D_j\le L+4$. If a row has no private labels the inequality follows from the first bound or $d\le1$.

`covers` enumerates sorted private counts. It bounds the edge count by $E(m)$ and half the sum of the degree bounds, rounded down. For each $d$ it keeps the largest resulting bound on touched labels, since the constraint we use on $v$ depends only on $d$ at fixed $m,L,R$. For $t>17$ in this two-spare case with more than one round, we deliberately use the loose bound $6(t+12)$. There are at most 12 old labels, and every fresh label must occur on the path of a fixed baseline, or adding that label would be invisible.

**Three or four spares.** Fresh-only rows may be taken disjoint. If a fresh label occurs twice without a singleton, mark one companion per row and compare adding the repeated label, which is exhausted. Otherwise keep a singleton for each repeated label and remove it from its other row, dropping empty rows. The original batch can be reconstructed after seeing the new answers, since the removed labels have known singleton results. This normalization cannot increase tests, appearances or rounds.

Record the largest $\min(m,b)$ row sizes as a sorted tuple $D$. Each other row has size at most the smallest recorded size. For $a=1,\ldots,b$, when available, take precisely the $a$ largest **nonsingleton** rows positive. Their total size $S$ adds $S$ old labels in $a$ required groups. Put $z=L-S$.

* For $a=b$ no spare remains. All required groups have exactly one mark. The one-use lemma forces $z\ge-w'-a\ge-4$. Impose only $z\ge-4$ on this branch. The untouched labels are already known negative.
* Otherwise $z\ge0$ is necessary. The new width is at most $4-b+a$. If $b-a\ge2$ impose $v\le\text{limit}(R-1,b-a,z)$. If $b-a=1$ use the following one-spare bounds, with at most $4-b$ previous optional labels.

**Calling a one-spare bound.** The newly positive private or disjoint group sizes are at most six, the new width is at most three and there are no optional edges. If just one round remains, use both projection inequalities with the stated upper bound on $q$. With more rounds and $z=0$, use $v\le\binom32=3$. With $z=1$ use `one` on three sixes. For $b=4$ and $z=1$, no old labels predated this batch, so we can in addition apply `one` to the actual three largest group sizes, also when one round remains. With more surplus and more than one round we need no further restriction.

In each case add the bound on touched labels to the tightest bound retained on $v$, then maximize over batches. These relaxations follow every necessary branch used by the program. In particular neither arbitrary within-round overlaps nor early testing of old labels are silently excluded.

### Numerical checkpoints

The first listing below gives these upper bounds.

| Tests | Rounds, in order | Maximum labels allowed by the bound |
| ---: | --- | --- |
| 32 | 1 through 10 | 32, 81, 89, 92, 94, 95, 95, 95, 95, 96 |
| 32 | 32 | 96 |
| 31 | 31 | 90 |
| 32 through 38 | 2 each | 81, 86, 91, 96, 101, 106, 111 |

The one-spare, one-surplus bound on three groups of six for one through eight rounds is $1,10,13,15,17,17,17,18$. Keeping the actual group sizes matters too. In two rounds `one(2,(5,5,5))` gives 9 instead of 10.

## Strategies that meet the bounds

Use $f$ disjoint first-round pools of size $k$, leaving $x$ labels untouched. Reserve $h$ tests for all later rounds combined, so $T=f+h$. The continuation is the same for all $f\ge4$ at a given row of the table.

| Round budget | $k$ | $x$ | $h$ | Labels covered |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 5 | 1 | 16 | $5T-79$ |
| 2 | 6 | 3 | 20 | $6T-117$ |
| 3 | 6 | 17 | 20 | $6T-103$ |
| 4 | 6 | 20 | 20 | $6T-100$ |
| 5 | 6 | 22 | 20 | $6T-98$ |
| 6 | 6 | 23 | 20 | $6T-97$ |
| 10 | 6 | 24 | 20 | $6T-96$ |

One round is immediate by individual testing. For the table, only the ordered list $H$ of positive first-round pools and the untouched labels $Y$ enter `tail`. There are at most four positive pools. Every input after seeing those answers is represented, up to relabeling, by **four** initial pools, adding negative pools as needed. Extra negative pools never enter later tests. Thus checking $f=4$ suffices for every $f\ge4$. Deleting labels to reach a smaller population is always valid by simulating known negatives.

### How to read the schedules

The second Python listing specifies the strategies completely. A node consists of one batch of rows and a function of that batch's answers returning the next node. A terminal batch has no such function. The strategy never sees the actual input. Row masks use one bit per label. A set bit in answer position $i$ means the row with zero-based index $i$ hit.

**Reading a group** means testing all but its last member individually. When exactly one mark is known this determines it. When only a lower bound of one is known, a miss on all tested members forces the last mark. Otherwise the last member can be kept as optional. A zero placeholder reserves its place in a code when the last member is already forced.

**A final code** handles at most one optional mark, with possible specified pairs as additional alternatives. Give optional old labels distinct singleton signatures on the last batch of rows. Give untouched labels unused singletons or distinct two-row signatures. Reserve the two-row signature of every allowed pair of old labels, so their joint answer cannot be mistaken for a fresh mark. The all-negative answer represents no optional mark. The code prunes row pairs until there are at most five incident pairs per row, leaving room for a singleton. Any empty rows can be omitted.

**A mixed probe** puts one member of a required group with one or two fresh companions. In the one-spare case, if none of a group's probes hits, keep only its untested members. A sole remaining member is forced. If exactly one probe hits, the untested members and the hit companions become optional. An extra pair may consist of a companion and an untested member. Exactly in that case the probed old pivot was absent. This is why `code` excludes every cross pair of these two sets. With two hits in one group both marks in that block are committed. Reading the companions in both hit rows resolves the pivots, and every other group has exactly one mark. In a previously mixed group with a single hit, this forces its old pivot to be marked.

Here are the main branches.

* Four positive pools require only reading them. In the two-round strategies, fewer positives are handled by individual tests, except for three hit pools of six with three untouched labels. Then scan the 18 old labels and give the three fresh ones the signatures $10,01,11$. There can be at most one fresh mark.
* With zero or one positive pool in the longer strategies, scan all its members and test untouched labels in groups of at most three. Scan each new positive group, saving the last member of each if the number of positive groups has reached four.
* With two positive pools, `two` chooses new disjoint pools by the number of fresh labels. For example the ten-round strategy tries sizes 6, 5, 4 in successive rounds while they miss, then two triples together. A third positive group leaves one spare. For a short deadline, some group readings share the same round as the new pools.
* With three positive pools, `extra` implements a short plan. A positive integer $p$ probes $p$ members of the largest group, with one distinct companion each. In the four-round case with three positive pools, for instance, we probe four members in each of two pools at once, using eight fresh companions. The answers determine what must be read and which pairs to reserve for the last batch. A miss continues the plan and a hit normally goes to final encoding. The tagged steps specify both continuations. `wide` gives five probes two companions each. `double` probes four members in each of two groups. `double5` probes five each and reads the third group at the same time. `fuse` uses five probes and reads the other groups at the same time. A $-5$ asks one fresh-only five-set. A hit there fixes exactly one mark per group.
* In the ten-round plan $(4,-5,3,4,1)$ a single hit at its first step gives a possible pair between the companion and either of the two remaining group members. The `pivots` branch probes the companion then those two members in order, adding 3, 4, 3 fresh labels respectively while answers are negative. On a hit, scan its fresh companions, both possible partners if this was the center probe, and read the other groups. If all three miss, continue with $(3,5)$.

The replay checks the budgets, the per-label use cap, the pool size cap and exact identification. Within each transcript prefix it partitions all remaining inputs by the next batch of actual OR answers. At a terminal batch it checks injectivity of the answers within that prefix. Singleton answers can be packed into a mask because their label positions are known. Thus no decoding heuristic is needed to certify the schedules. The proof uses the exhaustive finite replay in conjunction with the relabeling argument.

## Reproduction

Save the two Python blocks below as `bounds.py` and `schedules.py`. Use Python 3.10 or newer with assertions enabled. No third-party packages, network access or random seeds are needed.

```sh
python3 -I bounds.py
python3 -I schedules.py
python3 -I schedules.py --full
```

The default schedule run checks four initial pools for each of the seven rows. The input counts in order are 7,547, 20,854, 112,792, 149,986, 179,447, 195,709 and 213,053. The optional `--full` run repeats these checks and directly tests the 96-label example, padding the three- and four-round constructions with known negatives. It checks $\sum_{j=0}^4\binom{96}{j}=3{,}469{,}497$ inputs **per schedule**.

| Rounds | Maximum tests observed | Inputs reaching that maximum |
| ---: | ---: | ---: |
| 2 | 35 | 3,391,500 |
| 3 | 34 | 2,088,996 |
| 4 | 33 | 2,665,728 |
| 10 | 32 | 2,978,412 |

The counts describe these particular schedules. They assign no probabilities to real cases. Replay checks achievability. The universal lower bounds on tests also require the mathematical arguments above.

### Listing 1. Necessary bounds

```python
"""Upper bounds on the number of fresh labels, cap 6 and at most 4 marks."""
from functools import cache
from itertools import combinations_with_replacement
from math import comb, isqrt

assert __debug__


@cache
def one(R, G):
    # One spare mark, exactly one test beyond the old-label count.
    # A size 1 denotes an optional old label.
    w = len(G)
    q = G.count(1)
    if R == 1:
        return 1 + comb(q+1, 2)
    ans = 1 + comb(w+1, 2)  # fresh-only query
    for r in set(G):
        L = list(G)
        L.remove(r)
        if r > 1:
            L.append(r-1)
        ans = max(ans, one(R, tuple(sorted(L))))
    for a in range(q+1):
        z = w-a
        k = comb(w+1, 2) - comb(z+1, 2)
        H = G[a:]
        ans = max(ans, k + one(R-1,H))
        for r in set(H):
            if r < 2:
                continue
            for p in range(1,r+1):
                u = r-p
                if p >= 2 and z+u < 2:
                    continue
                left = comb(z+u, 2)-u
                if u >= 2:
                    L = list(H)
                    L.remove(r)
                    L.append(u)
                    left = min(left, one(R-1, tuple(sorted(L))))
                ans = max(ans, k+p+left)
    return ans


def edge_bound(m):
    return min(3*m, isqrt(m*m*max(0,m-1))//2)


@cache
def covers(m, L):
    # For each maximum private count, upper bound the fresh labels
    # touched by m rows. Caps are independent of the remaining rounds.
    result = {}
    for D in combinations_with_replacement(range(min(6,max(1,L))+1),m):
        if m >= 2 and D[-1]+D[-2] > L+4:
            continue
        deg_sum = 0
        for x in D:
            legal = sum(x+y <= L for y in D) - int(2*x <= L)
            deg_sum += min(6-x,legal)
        e = min(edge_bound(m), deg_sum//2)
        d = D[-1] if D else 0
        result[d] = max(result.get(d,0), sum(D)+e)
    return tuple(sorted(result.items()))


def spare(v, R, z, q):
    # At most q previously optional old labels and one spare mark.
    if R == 1:
        return min(v, z+comb(z+q,2), (7*z+5*q)//2)
    if z == 0:
        return min(v, 3)
    if z == 1:
        return min(v, one(R,(6,6,6)))
    return v


@cache
def limit(R,b,t):
    # b = 2, 3 or 4 spare marks. R rounds. t tests beyond old labels.
    assert t >= 0 and 2 <= b <= 4 and R >= 1
    if R == 1:
        if b >= 3:
            return t
        return max(i+edge_bound(t-i) for i in range(t+1))
    if b == 2 and t > 17:
        # Cheap relaxation. At most two groups of six old labels.
        return 6*(t+12)
    best = 0
    for m in range(t+1):
        L = t-m
        miss = limit(R-1,b,L)
        if b == 2:
            for d, touched in covers(m,L):
                v = miss if d < 2 else spare(miss,R-1,L-d,2)
                best = max(best,touched+v)
            continue
        for D in combinations_with_replacement(range(1,7),min(m,b)):
            touched = sum(D) + ((m-b)*D[0] if m>b else 0)
            v = miss
            z = L
            for a,k in enumerate(reversed(D),1):
                if k == 1:
                    break
                z -= k
                if a == b:
                    if z < -4:
                        v = -1
                    break
                if z < 0:
                    v = -1
                    break
                if a == b-1:
                    v = spare(v,R-1,z,4-b)
                    if b == 4 and z == 1:
                        # No previous old labels. Retain the actual top three sizes.
                        v = min(v, one(R-1,D[-3:]))
                else:
                    v = min(v,limit(R-1,b-a,z))
            if v >= 0:
                best = max(best,touched+v)
    return best


def lower():
    assert [one(R,(6,6,6)) for R in range(1,9)] == [1,10,13,15,17,17,17,18]
    assert one(2,(5,5,5)) == 9
    two = [limit(2,4,t) for t in range(32,39)]
    print("Two rounds at budgets 32 through 38:",two)
    assert two == [5*t-79 for t in range(32,39)]
    vals = [limit(R,4,32) for R in range(1,11)]
    print("32 tests, one through ten rounds:",vals)
    assert vals == [32,81,89,92,94,95,95,95,95,96]
    print("Unrestricted rounds at budgets 31,32:",limit(31,4,31),limit(32,4,32))
    assert limit(31,4,31) == 90 and limit(32,4,32) == 96


if __name__=="__main__":
    lower()
```

### Listing 2. Strategies and replay

```python
"""Deterministic schedules and transcript replay. Python 3.10+ without -O."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb

assert __debug__


def chunks(Y,k):
    return tuple(Y[j:j+k] for j in range(0,len(Y),k))


def join(H):
    return sum(H,())


def read(H):
    return join(tuple(g[:-1] for g in H))


def active(H,out):
    return tuple(g for j,g in enumerate(H) if (out>>j)&1)


def terminal(rows):
    return tuple(q for q in rows if q),None


def code(Q,Y,h):
    # Q consists of pairs of sides of forbidden complete bipartite blocks.
    # Each optional, including a placeholder zero, occupies a singleton column.
    rows = []
    forbidden = set()
    for A,B in Q:
        i = len(rows)
        rows.extend(A+B)
        forbidden.update((j,k) for j in range(i,i+len(A))
                         for k in range(i+len(A),len(rows)))
    assert len(rows) <= h
    pairs = [p for p in combinations(range(h),2) if p not in forbidden]
    # Keep the degree at most five, even when every row has a singleton.
    while True:
        deg = [sum(i in p for p in pairs) for i in range(h)]
        if max(deg,default=0) <= 5:
            break
        pairs.remove(max(pairs,key=lambda p: (max(deg[i] for i in p),
                                               sum(deg[i] for i in p))))
    sig = [(i,) for i in range(len(rows),h)]+pairs
    assert len(Y) <= len(sig), (h,Q,len(Y),len(sig))
    rows.extend([0]*(h-len(rows)))
    for a,indices in zip(Y,sig):
        for i in indices:
            rows[i] |= a
    return terminal(rows)


def leftovers(H,out):
    Q = ()
    for g in H:
        m = len(g)-1
        last = g[-1] if out & ((1<<m)-1) else 0
        Q += (((last,),()),)
        out >>= m
    return Q


def encode(H,Y,h,Q=()):
    if not H:
        return code(Q,Y,h)
    rows = read(H)
    return rows,lambda out: code(Q+leftovers(H,out),Y,h-len(rows))


def pivots(H,Y,h,L):
    if not L:
        return extra(H,Y,h,(3,5))
    p = {3:3,2:4,1:3}[len(L)]
    def after(out):
        if out:
            return terminal(read(H)+Y[:p]+(L[1:] if len(L)==3 else ()))
        return pivots(H,Y[p:],h-1,L[1:])
    return (L[0]|sum(Y[:p]),),after


def extra(H,Y,h,plan=(),Q=()):
    # One spare mark. H required groups, Y untouched labels, h remaining tests.
    if not plan:
        return encode(H,Y,h,Q)
    tag = plan[0]
    a = tag[0] if isinstance(tag,tuple) else tag
    if a == -5:
        def after(out):
            if out:
                return terminal(read(H)+Y[:4])
            return extra(H,Y[5:],h-1,plan[1:],Q)
        return (sum(Y[:5]),),after
    # The action 'double' uses two groups. 'wide' uses two fresh companions
    # per probe. 'fuse' reads the other groups in this same round.
    c = 2 if a in ('double','double5') else 1
    k = 2 if a=='wide' else 1
    p = a if isinstance(a,int) else (4 if a=='double' else 5)
    H = tuple(sorted(H,key=len,reverse=True))
    J,U = H[:c],H[c:]
    assert len(J)==c and all(p<len(g) for g in J)
    W = chunks(Y[:p*c*k],k)
    assert len(W)==p*c and len(W[-1])==k
    V = Y[p*c*k:]
    rows = tuple(J[i//p][i%p] | sum(w) for i,w in enumerate(W))
    if a in ('fuse','double5'):
        rows += read(U)

    def after(out):
        T = () if a in ('fuse','double5') else U
        B = Q + (leftovers(U,out>>(p*c)) if a in ('fuse','double5') else ())
        hits = []
        for i,g in enumerate(J):
            pos = active(W[i*p:(i+1)*p],out>>(p*i))
            if not pos:
                if len(g)-p>1:
                    T += (g[p:],)
            elif len(pos)==1:
                B += ((pos[0],g[p:]),)
            else:
                hits.extend(pos)
        if hits:
            assert len(hits)==2
            return terminal(read(T)+join(hits))
        rem = h-len(rows)
        hit = bool(out & ((1<<(p*c))-1))
        if plan==(4,-5,3,4,1) and hit:
            return pivots(T,V,rem,B[0][0]+B[0][1])
        if isinstance(tag,tuple):
            # Entries are tagged with separate continuations on miss and hit.
            follow = tag[1+int(hit)]
        else:
            follow = () if hit else plan[1:]
        return extra(T,V,rem,follow,B)
    return rows,after


def two(H,Y,h):
    n = len(Y)
    c,p = {24:(1,6),18:(1,5),13:(1,4),9:(2,3),
           23:(2,5),22:(2,5),20:(2,5),12:(3,3),
           17:(4,4),10:(3,3)}[n]
    J = chunks(Y[:c*p],p)
    V = Y[c*p:]
    fuse = n in (17,10)
    rows = tuple(map(sum,J))+(read(H) if fuse else ())
    def after(out):
        P = active(J,out)
        if len(P)==2:
            return terminal(read(P if fuse else H+P))
        if fuse:
            if not P:
                return terminal(tuple(g[-1] for g in H)+V)
            Q = leftovers(H,out>>c)
            return terminal(P[0]+tuple(A[0]|V[0] for A,_ in Q))
        if P:
            plan = {18:(2,2,3,1,2,1),13:(3,5),12:(3,'fuse'),
                    10:('fuse',),9:(5,),3:()}[len(V)]
            return extra(H+P,V,h-c,plan)
        if len(V)==3:
            return terminal(join(H)+V)
        return two(H,V,h-c)
    return rows,after


def tail(H,Y,h):
    g = len(H)
    n = len(Y)
    if g==4:
        return terminal(read(H))
    if n==1 or (n==3 and g<3):
        return terminal(join(H)+Y)
    if n==3:
        a,b,c = Y
        return terminal(join(H)+(a|c,b|c))
    if g<=1:
        J = chunks(Y,3)
        rows = tuple(map(sum,J))+join(H)
        def after(out):
            P = active(J,out)
            return terminal(read(P) if len(P)==4-g else join(P))
        return rows,after
    if g==2:
        return two(H,Y,h)
    plan = {17:('double5',),20:('double',),
            22:((4,('wide',),(4,)),),
            23:((4,((5,('wide',),(4,)),),((4,(5,),()),)),),
            24:(4,-5,3,4,1)}[n]
    return extra(H,Y,h,plan)


def check(R,k,x,f,N=None):
    h = 16 if k==5 else 20
    t = f+h
    full = k*f+x
    if N is None:
        N = full
    assert k*f <= N <= full
    # Last full-N labels, if any, are permanently negative placeholders.
    labels = tuple(1<<i for i in range(full))
    G = chunks(labels[:k*f],k)
    Y = labels[k*f:]
    hist = Counter()

    def walk(A,st,node):
        rows,after = node
        used,r,seen,twice = st
        assert all(0 < q < 1<<full for q in rows)
        rows = tuple(q & ((1<<N)-1) for q in rows)
        for q in rows:
            assert q.bit_count() <= 6 and not q & twice
            twice |= q & seen
            seen |= q
        st = (used+sum(map(bool,rows)),r+any(rows),seen,twice)
        assert st[0]<=t and st[1]<=R, (R,x,st[:2])
        if after is None:
            mask,other = 0,[]
            for q in rows:
                if q.bit_count()==1:
                    mask |= q
                elif q:
                    other.append(q)
            answers = ({(d&mask,tuple(bool(d&q) for q in other)) for d in A}
                       if other else {d&mask for d in A})
            assert len(answers)==len(A), (R,x,st[:2],len(A),len(answers))
            hist[st[:2]] += len(A)
        else:
            groups = defaultdict(list)
            for d in A:
                out = sum(1<<i for i,q in enumerate(rows) if d&q)
                groups[out].append(d)
            for out,B in groups.items():
                walk(B,st,after(out))

    inputs = [sum(D) for d in range(5) for D in combinations(labels[:N],d)]
    assert len(inputs)==sum(comb(N,d) for d in range(5))
    walk(inputs,(0,0,0,0),(tuple(map(sum,G)),lambda out: tail(active(G,out),Y,h)))
    total = sum(comb(N,d) for d in range(5))
    assert sum(hist.values())==total
    assert max(i for i,j in hist)==t and max(j for i,j in hist)==R
    print(R,k,x,f,N,t,total,sum(m for (i,j),m in hist.items() if i==t))


if __name__=="__main__":
    print("rounds, pool size, fresh, initial pools, labels, tests, cases, worst-test cases")
    for R,k,x in [(2,5,1),(2,6,3),(3,6,17),(4,6,20),(5,6,22),(6,6,23),(10,6,24)]:
        check(R,k,x,4)
    # Optional direct checks on the 96-label example.
    import sys
    if "--full" in sys.argv:
        for R,k,x,f in [(2,5,1,19),(3,6,17,14),(4,6,20,13),(10,6,24,12)]:
            check(R,k,x,f,96)
```

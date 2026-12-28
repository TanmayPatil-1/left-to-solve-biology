# How much does it cost to know when a pooling assumption fails?

**Identify up to four positives in 96 labels and always flag five or more**

Research note for [Left to Solve Biology](https://lefttosolve.com/biology/p/group-testing-hu-hwang-wang-cutoff) · TanmayPatil-1 · developed with OpenAI Codex (GPT-6) · candidate for independent review.

Suppose a pooled testing strategy is designed to identify up to four positive samples. What should happen if the batch contains five? A valid strategy for the original promise can return a plausible list of four and miss the fifth. In the model below, **35 tests in four rounds suffice to identify every set of up to four and to flag every larger set. No amount of feedback can reduce 35.**

## Model and result

There are 96 labels. A subset of **any** size may be marked. Each test reports without error whether its pool contains a marked label. Each pool has at most six labels. Each label may occur in at most two tests overall and only once in a round. All pools for a round are chosen before receiving any results from that round. A singleton costs one test. Choices may depend on all earlier answers.

If there are zero through four marks, output the exact marked set. Otherwise output `OVER`. The maximum number of tests and rounds is taken over **all** inputs, including those that require the warning. No individual confirmation of an inferred mark is required.

**Theorem.** In this model the optimal worst-case test counts are as follows.

| Rounds allowed | 1 | 2 | 3 | 4 or more |
| --- | ---: | ---: | ---: | ---: |
| Tests needed | 96 | 39 | 36 | 35 |

For comparison, when it is guaranteed in advance that there are at most four marks, 35 tests are optimal in two rounds and 32 are optimal with sufficiently many rounds under the same disjointness rule, by the two linked companion notes below. Requiring a warning costs four more tests with two rounds and three more with unrestricted feedback. The proof of the warning theorem is self-contained.

**Why the distinction matters.** In the original 32-test example, the first round tests twelve disjoint sixes covering labels 1 through 72. If four of those groups hit, the strategy reads five members of each and stops. Inputs $\{1,7,13,19\}$ and $\{1,7,13,19,73\}$ give identical answers. The second input breaks the promise. Its extra mark is invisible. A prevalence estimate alone cannot rule that out.

The warning is a mathematical guarantee under noiseless OR answers. The model omits measurement errors, dilution, sample volumes, verification costs and what happens after a warning. It gives no estimate of clinical performance.

## The certificate and its converse

Let $N$ be the union of every pool that tested negative along a path. On an input $D$ of size at most four we must have

$$ [96]\setminus N = D. $$

Any unmarked label missing from $N$ can be added without changing a single answer. The same tests are then chosen along the whole path, although the correct output changes, possibly to `OVER`. Conversely, suppose the equality holds for all inputs of size at most four. Output the complement of $N$ when it has size at most four, and `OVER` otherwise. Every marked label lies outside $N$, so any input with at least five marks necessarily gives the warning.

For a strategy specified only on histories of small inputs, stop with `OVER` as soon as no set of size at most four is consistent with the completed batches. Every batch actually administered then starts at a feasible prefix. Test, round and appearance budgets verified on the small inputs also bound the path up to and including this first impossible outcome. This rule makes the finite check sufficient without enumerating $2^{96}$ sets. The schedules below also have explicit early exits.

## Matching strategies

One round can test everyone individually. For each other schedule start with 18 disjoint groups of five, leaving six labels fresh. Let $g$ be the number of positive groups. More than four implies `OVER`. For $g\le2$, individually test every member of those groups and all six fresh labels. This takes at most $18+10+6=34$ tests.

### Two rounds

For $g=3$ scan all 15 members and all six untouched labels individually. For $g=4$ scan all 20 members and test the untouched six together. With at most four marks, every positive group in this latter case has exactly one, and the six must all be negative. Both costs are 39.

### Three or four rounds when four groups hit

Probe the first four members of each positive group in 16 different rows. Pair the first six of those 16 probes with the six fresh labels, one per probe. Use a fixed order, so the first four companions are in one group and the last two in a second group.

On every small input the companions are negative. If two probes in one group hit, report `OVER`. Where no probe hits, the group's fifth member is marked. Where one hits, put the fifth member on a list of labels still needing a negative answer. Include also the companions of hit probes. There are at most four listed fifth members and at most two listed companions. One last pool of at most six clears the list, or a positive answer signals `OVER`. The cost is at most $18+16+1=35$.

### Three or four rounds when three groups hit

Test the six fresh labels as two triples. If both hit, report `OVER`.

* **Three rounds.** Alongside the two triples, probe the first four members in each of the three old groups individually. If neither triple hits, scan the three fifth members. If one triple hits, scan its three members. In that case each old group has exactly one mark on a small input. Pool the fifth members from groups where an individual probe hit, using at most one more test to clear them. The maximum is $18+2+12+4=36$.
* **Four rounds.** Await the triple results first. If neither hits, scan all 15 old members. If one hits, there are now four required groups of sizes $5,5,5,3$. In the next batch test all but one member of each individually. For each group in which a probe hit, include the remaining member in one final joint test. On a small input all included labels must be negative. The maximum is $18+2+14+1=35$.

In each case apply the complement rule above. In particular, an unexpectedly positive final clearing test never licenses guessing a marked set of size four.

## Why fewer tests cannot work

This section derives a finite upper bound on the number of labels that any strategy can cover. It uses necessary conditions. The relaxed intermediate capacities need not be achievable.

### Unresolved labels

A fresh label has not been tested. An old label has appeared once, in a positive test. Fix previously determined statuses and suppress them. In the subfamilies we use, the old labels comprise $g$ disjoint required groups of sizes 2 through 6, plus $q$ optional labels. All assignments meeting every group with at most $g+b$ total marks among the remaining labels are possible. The spare count is $b\ge1$ and the width $w=g+q$ satisfies $w\le4-b$ at the calls to the recurrence. Let $s$ count all old labels and let $x$ count fresh labels. There are $s+t$ tests remaining.

**A probe of an old label must be a singleton while a spare remains.** For an old label and a fresh companion, choose one mark per group avoiding the old label, and mark the companion. The old label is negative yet its last test is positive. This violates the certificate. For two old labels choose one marked and the other absent. This is possible within a group, across groups or for optional labels using a spare. Known negative companions can simply be deleted.

At least $s$ tests are necessary. Fix fresh labels negative. Take misses on optional probes and hits on probes of required members, making the other members of a hit group optional. Each such probe leaves one fewer old label and the same spare count. This induction uses no width restriction. Tests touching none of the old labels do not help. Consequently $t$, the surplus, is nonnegative.

With one round left, $x\le t$. All old labels need their own test. Every fresh label must occur, and two fresh labels sharing a row could be interchanged as the extra mark since rows in the last round are disjoint.

### One batch

Let `limit(R,b,t)` bound $x$ from above uniformly over these states with at most $R$ remaining rounds. At the start $s=0,b=4,t=T$, the total test budget.

For $R>1$ expose the old singleton probes in the next batch first. Choose optional misses. In any required group where two or more members will be unqueried, take all misses. Otherwise mark exactly one probed member, leaving at most one unqueried optional label in the group. If $c$ old probes were made, $s'=s-c$ old labels remain with width $w'\le4-b$ and the same surplus. All assignments of this resulting subfamily extend to the chosen old answers. This exposure does not change any tests in the batch.

Let $m$ be the number of fresh-only rows in the batch, $L=t-m$ and $v$ the number of untouched fresh labels. These rows are disjoint. If all miss, the old-label bound gives $L\ge0$ and

$$ v\le \text{limit}(R-1,b,L). $$

Sort the largest $\min(m,b)$ row sizes into a tuple. Each further row has size at most its smallest entry. This bounds how many fresh labels can be touched for each tuple. For each $a$ from one to $b$ for which there are at least $a$ nonsingleton rows, consider exactly the $a$ largest ones positive. Denote their total size by $S$ and put $z=L-S$.

If $a<b$, there are $s'+S$ old labels, with $a$ new groups and $b-a$ spares. The width is at most $4-b+a$. Thus $z\ge0$ and $v\le\text{limit}(R-1,b-a,z)$. We ignore response constraints involving positive singletons. This can only loosen the bound.

### When the last spare is used

For $a=b$ we have exactly one mark per required group on the chosen small inputs. Optional old labels and untouched fresh labels are negative. Their status still needs to be certified by negative tests to exclude a larger set. The following two bounds are the key differences from assuming a hard ceiling.

1. **At least one extra test.** Write $r_i$ for the sizes of all remaining required groups, including the new ones. While a group is unresolved, a test of a possible marked member cannot include any other old label. There is a feasible choice making that member positive and the other old label negative, hiding the latter in its last appearance. This argument allows a test to include fresh labels. Give misses on the first $r_i-2$ probes in each group and a hit on the next. These choices are consistent across the groups. Each group forces at least $r_i-1$ separate probes. The last member left by the hit is negative and still needs a negative test. In particular the last group to reach this point forces at least one more row, even if it was scheduled in the same batch. A row shared with another compulsory group probe would violate the masking argument. At least one nonsingleton group exists on this branch. The cost is at least
   $$ 1+\sum_i(r_i-1)=1+s'+S-w'-b\ge s'+S-3. $$
   Since $s'+L$ tests remain, we require $z\ge-3$.
2. **Only one round left.** Let $q'$ be the number of optional old labels just after exposing the old probes. Each required member can be negative, so each must be tested. Its row cannot contain any other unresolved label, even an untouched fresh one. The latter would have no other chance in this disjoint final batch to obtain a negative answer when the member is marked. Each of the $q'+v$ labels left over also needs a negative test. Hence
   $$ s'+S-q'+\left\lceil (q'+v)/6\right\rceil\le s'+L,\qquad v\le6z+5q'\le6z+5(4-b). $$

For each tuple use every applicable inequality on the same $v$, add the bound on touched labels, and maximize over tuples and $m$. This is the entire recursion. At 34 tests there can be at most 34 nonempty rounds, so the last row of the following integer calculation excludes every adaptive 34-test strategy.

| Allowed rounds | Tests | Upper bound on number of labels |
| ---: | ---: | ---: |
| 1 | 95 | 95 |
| 2 | 38 | 91 |
| 3 | 35 | 94 |
| 4 | 34 | 91 |
| 34 | 34 | 94 |

All five bounds are below 96. Together with the schedules this proves the stated table.

## Prior work and scope

* Negative-test elimination is the familiar COMP principle. See [Aldridge, Johnson and Scarlett, *Group Testing: An Information Theory Perspective*](https://doi.org/10.1561/0100000099). In a fixed nonadaptive design the requirement that each unmarked label be separated from every set of at most four marks is the standard disjunctness property. [Inan, Kairouz and Ozgur](https://doi.org/10.1109/TIT.2019.2951703) study sparse test matrices.
* [Tan and Scarlett](https://arxiv.org/abs/2004.03119) give adaptive splitting with a use cap and a bound on the number of marked items. [Aldridge](https://arxiv.org/abs/2005.06617) studies two-stage testing with individual confirmation under a prevalence model. Our rule permits inference and requires correct rejection of **all** sets above the ceiling.
* The related [round-dependent result](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/422071c195cf470162dc64719ecb168b9da8a522/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-5.md) and [disjoint-round companion](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/9507d2089797ecff0291ff7165c7c8fc7e0478de/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-6.md) assume the ceiling holds. The original Hu–Hwang–Wang question specifies an exactly known count and unrestricted reuse. This is a related research note, separate from its Lean target.

The proposed contribution is the exact finite cost of the warning under these simultaneous constraints, with matching schedules and a lower bound. I found no matching result in the sources checked. This is a limited priority search.

## Reproduction

Save the block as `warning.py` and run `python3 -I warning.py --full` under Python 3.10 or later with assertions enabled. It uses the standard library and no network. Without `--full` it checks the bounds and the smaller instances with four initial pools. These suffice by relabeling, since at most four initial pools can hit on a small input and the continuation uses just the ordered positive pools and six untouched labels.

The full replay checks all $\sum_{i=0}^4\binom{96}{i}=3{,}469{,}497$ small inputs for each schedule. It checks actual OR answers, disjointness, pool sizes, appearances, budgets and the exact union of negative rows. The counts reaching the maximum test budget are 3,238,500 for two rounds, 607,104 for three rounds and 3,233,808 for four rounds. The proof about negative rows handles larger sets. The program does not enumerate those sets.

```python
"""Exact integer bounds and exhaustive replay for the overflow requirement."""
from collections import Counter,defaultdict
from functools import cache
from itertools import combinations,combinations_with_replacement
from math import comb

assert __debug__


@cache
def limit(R,b,t):
    assert R>=1 and 1<=b<=4 and t>=0
    if R==1:
        return t
    best = 0
    for m in range(t+1):
        L = t-m
        miss = limit(R-1,b,L)
        for D in combinations_with_replacement(range(1,7),min(m,b)):
            seen = sum(D)+((m-b)*D[0] if m>b else 0)
            v,z = miss,L
            for a,k in enumerate(reversed(D),1):
                if k==1:
                    break
                z -= k
                if a==b:
                    if z < -3:
                        v = -1
                    if R==2:
                        v = min(v,6*z+5*(4-b))
                    break
                if z<0:
                    v = -1
                    break
                v = min(v,limit(R-1,b-a,z))
            if v>=0:
                best = max(best,seen+v)
    return best


def bounds():
    for R,T,value in [(1,95,95),(2,38,91),(3,35,94),(4,34,91),(34,34,94)]:
        print(R,T,limit(R,4,T))
        assert limit(R,4,T)==value<96


def active(H,out):
    return tuple(g for j,g in enumerate(H) if out>>j & 1)


def read(H):
    return sum((g[:-1] for g in H),())


def finish(rows):
    return tuple(q for q in rows if q),None


def remaining(H,out):
    # Group readings are consecutive runs of len(g)-1 singleton results.
    last = []
    for g in H:
        k = len(g)-1
        if out & ((1<<k)-1):
            last.append(g[-1])
        out >>= k
    return tuple(last)


def schedule(R,H,Y):
    g = len(H)
    old = sum(H,())
    if g>4:
        return finish(())
    if g<=2 or (g==3 and R==2):
        return finish(old+Y)
    if g==4:
        if R==2:
            return finish(old+(sum(Y),))
        # Four hit groups. Pair the six untouched labels with
        # the first six probes across the first two groups.
        rows = tuple(q|(Y[i] if i<len(Y) else 0) for i,q in enumerate(read(H)))
        def after(out):
            if any(((out>>(4*i))&15).bit_count()>1 for i in range(4)):
                return finish(())
            tail = remaining(H,out)+active(Y,out)
            return finish((sum(tail),))
        return rows,after
    J = Y[:3],Y[3:]
    if R==3:
        def after(out):
            P = active(J,out)
            if len(P)==2:
                return finish(())
            if not P:
                return finish(tuple(h[-1] for h in H))
            return finish(P[0]+(sum(remaining(H,out>>2)),))
        return tuple(map(sum,J))+read(H),after
    def after(out):
        P = active(J,out)
        if len(P)==2:
            return finish(())
        if not P:
            return finish(old)
        G = H+P
        return read(G),lambda bits:finish((sum(remaining(G,bits)),))
    return tuple(map(sum,J)),after


def replay(R,f):
    N = 5*f+6
    labels = tuple(1<<i for i in range(N))
    full = (1<<N)-1
    H = tuple(labels[i:i+5] for i in range(0,5*f,5))
    Y = labels[-6:]
    budget = f+{2:21,3:18,4:17}[R]
    hist = Counter()

    def walk(A,node,t,r,used,twice,cleared):
        rows,after = node
        union = 0
        for q in rows:
            assert 0<q<=full and q.bit_count()<=6 and not q & (twice|union)
            union |= q
        twice |= union & used
        used |= union
        t += len(rows)
        r += bool(rows)
        assert t<=budget and r<=R
        if after is None:
            single = 0
            other = []
            for q in rows:
                if q.bit_count()==1:
                    single |= q
                else:
                    other.append(q)
            for d in A:
                neg = cleared | (single & ~d)
                for q in other:
                    if not q&d:
                        neg |= q
                assert full ^ neg == d
            hist[t,r] += len(A)
            return
        bins = defaultdict(list)
        for d in A:
            bits = sum(1<<i for i,q in enumerate(rows) if q&d)
            bins[bits].append(d)
        for bits,B in bins.items():
            neg = cleared | (union ^ sum(active(rows,bits)))
            walk(B,after(bits),t,r,used,twice,neg)

    # Inputs with at most four marks. For all other inputs use the
    # negative-row argument and the prefix stopping rule in the text.
    A = [sum(D) for i in range(5) for D in combinations(labels,i)]
    root = tuple(map(sum,H)),lambda bits:schedule(R,active(H,bits),Y)
    walk(A,root,0,0,0,0,0)
    assert sum(hist.values())==sum(comb(N,i) for i in range(5))
    assert max(t for t,r in hist)==budget and max(r for t,r in hist)==R
    print(N,R,budget,len(A),sum(v for (t,r),v in hist.items() if t==budget))


if __name__=="__main__":
    import sys
    bounds()
    for f in ((4,18) if "--full" in sys.argv else (4,)):
        for R in (2,3,4):
            replay(R,f)
```

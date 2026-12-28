# What if a label can occur only once in a round?

**One extra round or one extra test for 96 labels**

Companion to [Left to Solve Biology candidate #22098](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/422071c195cf470162dc64719ecb168b9da8a522/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-5.md) · TanmayPatil-1 · developed with OpenAI Codex (GPT-6). Proposed result for independent review.

A model may allow two uses of a sample overall but require waiting for the first result before allocating its second use. How much does that restriction cost? For 96 labels, 32 tests and at most four marks, the minimum rises from **10 rounds to 11**. Holding the deadline at ten rounds instead raises the minimum from **32 tests to 33**.

Use the noiseless OR model of the linked note. Every subset of zero to four marked labels is possible. Each row contains at most six distinct labels. Each label occurs at most twice along any path. Within each round the rows are fixed before any answers are received. Here we additionally require **pairwise disjoint rows within each round**. A singleton costs one test. All marked labels must be identified correctly on every allowed input.

Let $D_R(T)$ denote the largest achievable population under these rules with at most $T$ tests in at most $R$ rounds. For every integer $T\ge32$,

| Round budget | Capacity under the disjointness rule |
| --- | ---: |
| 9 or 10 | $6T-97$ |
| 11 or more | $6T-96$ |

This leaves the disjoint tradeoff at smaller round budgets outside the theorem. This is a related mathematical variant of the [group-testing problem](https://lefttosolve.com/biology/p/group-testing-hu-hwang-wang-cutoff). The count ceiling is a promise and tests are noiseless. There is no patient validation or evidence that a particular workflow satisfies the assumptions.

## What changes in the lower bound on tests

The linked note permits overlaps, obtaining $C_{10}(32)=96$ and $C_9(32)=95$. It provides all the necessary inequalities used below, including the proof that fixing the members of a first-round test negative gives a slope bound of six. That operation preserves disjointness too. It suffices to prove $D_{10}(32)\le95$. A single extra term in the one-spare recursion suffices.

### Counting pairs of probes across rounds

Recall the zero-surplus state. There are $s$ old labels with one use left and $x$ fresh labels with two uses left. The $s$ tests remaining equal the number of old labels. There are disjoint required groups of size at least two, and optional old labels. All assignments with one or more marks per required group and at most one extra mark are possible. We may also have an optional graph. Each edge permits its two endpoints marked together with exactly one mark per required group and nothing else. Width $w$ counts required groups plus optional labels.

By the old-label and zero-surplus lemmas of #22098, no fresh-only row is possible, two old labels cannot share a row, and a required member must be tested alone. All these restrictions use just the basic family. Drop known labels throughout. Take the following path, exposing pure group probes first in each round.

* On a group of size greater than two take a miss. At size two take a hit, turning its mate into an isolated optional label. These responses keep the surplus zero and preserve the width. If the mate has a test in this round, count it as an optional probe with no companions.
* On an optional probe take a miss, deleting its vertex and the fresh companions. Include optional singletons in this rule. The surplus stays zero and the width drops by one.

These responses always preserve the indicated subfamily, including every surviving optional edge. Probes of old labels cannot be skipped on this path since a basic family with any such labels still needs at least their number of tests. Every fresh label must also be touched, since adding an untouched one to the baseline would change no answer. Each fresh label is counted only at first touch, as a miss fixes it negative.

Call the $w$ optional probes on this path **slots**, one for each original optional label or required group. The latter corresponds to the last member after shrinking. Extend the initial graph to these slots by giving group slots degree zero.

In a round at width $W$ let $a$ slots be probed. For a slot $v$ among them let $k_v$ be its number of new fresh companions and $d_v$ its number of graph neighbors in later rounds of the chosen path. Then

$$ k_v+d_v\le W-a. $$

Indeed, keep the current round's pure group answers, and change only slot $v$ to a hit. Disjointness means that none of its fresh companions is also tested in another row of the round. The other $a-1$ slots remain negative. A subfamily of possibilities consists of exactly one mark per remaining required group and at most one among the $k_v$ companions and the $d_v$ later neighbors. The hit slot was absent precisely for a marked companion. All these choices are possible, including the no-extra case. Future tests must distinguish them. If $s'$ old labels remained just before the $a$ slots, this subfamily costs at least $(s'-W)+k_v+d_v$ tests by the one-use lemma. Only $s'-a$ tests remain, proving the inequality.

Sum over the slots. Each pair of slots in different rounds is counted once on the right and each graph edge across rounds is subtracted once. Thus $x$ is bounded by the number of **nonedges across different rounds**. Relative to the unrestricted bound $\binom{w}{2}-\lvert E\rvert$, at least one unit is lost for every same-round nonedge.

### Applying this to the earlier calculation

In `one(R,G)` of #22098, after a single positive result among the $p$ mixed probes of one group, the remaining zero-surplus state has width $w=z+u$ and $u$ edges. They form a star with the hit companion at the center, $u$ untested leaves and possible isolated vertices. All $w-1$ noncenter slots are mutually nonadjacent. They have at most $R-1$ rounds left. If $w>R$, two have to share a round. Hence it is valid to replace just the following line in Listing 1 of #22098.

```text
left = comb(z+u, 2)-u
```

Use this stronger bound.

```text
left = comb(z+u, 2)-u-int(z+u>R)
```

All other bounds can stay relaxed. In particular we do not have to remove the other possibilities of overlapping rows from the computation. Exposing pure singleton probes and allowing the rest of that same round to be redesigned in `one` remains a relaxation. The actual strategy on which the bound is invoked obeys disjointness.

This changes `one(8,(6,6,6))` from 18 to 17 and `limit(10,4,32)` from 96 to 95. The test-budget slope bound gives $D_{10}(T)\le6T-97$ for every $T\ge32$. The unrestricted bound already gives $D_R(T)\le6T-96$ for the larger round budgets.

## Matching schedules

Start with $f=T-20$ disjoint pools of six, leaving 23 or 24 labels fresh. The earlier schedules with these numbers of fresh labels use overlap only in terminal batches. Divide each such batch into disjoint parts in the order specified below, keeping all its rows fixed. The extra feedback can be ignored. This changes neither the tests nor the information.

With 23 fresh labels, this suffices for nine rounds. With 24, splitting alone can take 13 rounds. A new continuation is needed for the slow branch. The code replaces the suffix `(2,1)` of the plan `(2,2,3,1,2,1)`. At that point $G,A,B$ are required groups of sizes $4,3,3$. Ten fresh labels, eleven tests, five rounds and one spare mark remain.

1. Probe two members of $G$ separately with one fresh companion each. In the same round test the first two members of $A$ individually. The last member of $A$ is either known marked or optional. In the first case omit it from all later rows. With both mixed rows positive, read their companions and the first two of $B$ and finish.
2. With one mixed hit, consider five positions, numbered from zero. They are the hit companion, the two untested members of $G$, the last member of $A$ and the last member of $B$. Assign the eight untouched labels the eight row pairs other than $(0,1)$ and $(0,2)$. These two exceptions are the possible pairs that indicate the old pivot was absent. Rows 0 and 1 are disjoint. Run them with the first two individual tests of $B$. These readings determine whether to include the last member of $B$ in row 4. Run rows 2, 3 and 4 in separate rounds. This gives a four-round continuation using seven tests.
3. With no mixed hit, probe the optional last member of $A$ with three fresh labels, the first of $B$ with one fresh label, and one remaining member of $G$ individually. Four fresh labels and four tests remain. If the first row hit, read its three companions and, if the second missed, one more member of $B$. If only the second of the first two rows hit, encode the four fresh labels by the four row pairs avoiding the two possible companion-leaf pairs. If both missed, probe the possible last member of $G$ with two fresh labels and a member of the remaining pair of $B$ separately. A hit of the mixed row calls for both companions to be read. On a miss, the two fresh labels and at most one optional old label fit in two rows by giving the optional label a singleton signature, one fresh label the other singleton and the last fresh label the pair.

The exhaustive transcript checks below include these branches. As in #22098 only the ordered positive initial pools enter the continuation. Four representative initial pools therefore suffice for every $f\ge4$. For 96 labels and a ten-round deadline, 33 tests suffice by the 20-fresh-label schedule in the same replay, using 13 initial pools and deleting two labels from its 98-label construction. That schedule finishes within eight rounds. The ten-round lower bound of 33 now follows from $D_{10}(32)=95$. The unrestricted 31-test ceiling in #22098 also applies here.

## Reproduction

Use the two Python listings from [the pinned parent note](https://github.com/TanmayPatil-1/left-to-solve-biology/blob/422071c195cf470162dc64719ecb168b9da8a522/notes/group-testing-hu-hwang-wang-cutoff/TanmayPatil-1-5.md), saved as `bounds.py` and `schedules.py`. Their SHA-256 digests including the trailing newline are respectively `6fa9c94c97525d7d102b1401fa8ececd74868c43be7be40bbd3274bcf4aaed81` and `4d56f9e259d213ed899926411d7fba270e1e364a777103f35d40160c968e7100`. Use Python 3.10 or later without optimization. No network or third-party packages are required after getting the source.

The first block below generates the stronger bound from the pinned code. The old regression checks describe the old model and are replaced. Inspect the source before running. Save as `check_bounds.py` and run `python3 -I check_bounds.py` in the directory with the two files. Save the second block as `apart.py` and run `python3 apart.py`, optionally with `--full`.

| Labels | Rounds reached | Tests reached | Inputs checked | Inputs reaching round limit |
| ---: | ---: | ---: | ---: | ---: |
| 44 | 8 | 24 | 149,986 | 1,584 |
| 47 | 9 | 24 | 195,709 | 1,200 |
| 48 | 11 | 24 | 213,053 | 9,214 |
| 95 | 9 | 32 | 3,326,521 | 66,000 |
| 96 | 11 | 32 | 3,469,497 | 336,490 |

All budgets are maxima. The counts only describe these particular strategies. The lower bound needs the argument about slots as well as the numerical checks.

### Bound check

```python
"""Check the pinned earlier source, then apply the one-line change."""
import hashlib
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

assert __debug__
src = Path("bounds.py").read_text(encoding="utf-8")
assert hashlib.sha256(src.encode()).hexdigest()==(
    "6fa9c94c97525d7d102b1401fa8ececd74868c43be7be40bbd3274bcf4aaed81")
old = "left = comb(z+u, 2)-u"
assert src.count(old)==1
src = src[:src.index("def lower():")].replace(old,old+"-int(z+u>R)")
src += """
seq = [one(R,(6,6,6)) for R in range(1,10)]
print(seq)
assert seq==[1,10,13,15,16,16,17,17,18]
print(limit(10,4,32),limit(11,4,32))
assert limit(10,4,32)==95 and limit(11,4,32)==96
"""
with TemporaryDirectory() as d:
    p = Path(d)/"disjoint.py"
    p.write_text(src,encoding="utf-8")
    subprocess.run([sys.executable,"-I",str(p)],check=True)
```

### Disjoint schedules and replay

```python
"""Run with Listing 2 saved as schedules.py in this directory, e.g. python3 apart.py."""
import schedules as S
from itertools import combinations
from collections import Counter, defaultdict
from math import comb

assert __debug__
regular = S.extra


def replacement(H,Y,h,plan=(),Q=()):
    if plan != (2,1):
        return regular(H,Y,h,plan,Q)
    G,A,B = sorted(H,key=len,reverse=True)
    assert not Q and (len(G),len(A),len(B),len(Y),h)==(4,3,3,10,11)
    rows = (G[0]|Y[0], G[1]|Y[1], A[0], A[1])
    def after(out):
        a = A[2] if out & 12 else 0
        pos = out & 3
        if pos==3:
            return S.terminal(Y[:2]+B[:2])
        if pos==0:
            return eight(a,G[2:],B,Y[2:])
        # Vertex order: hit companion, two leaves, last A and last B.
        # The only special pairs are 01 and 02.
        r = [Y[pos-1],G[2],G[3],a,0]
        pairs = [(i,j) for i,j in combinations(range(5),2)
                 if (i,j) not in [(0,1),(0,2)]]
        for z,(i,j) in zip(Y[2:],pairs):
            r[i] |= z
            r[j] |= z
        def complete(o):
            b = B[2] if o & 3 else 0
            return S.terminal((r[2],r[3],r[4]|b))
        return B[:2]+(r[0],r[1]),complete
    return rows,after


def eight(a,U,B,Y):
    assert (len(U),len(B),len(Y))==(2,3,8)
    def after(out):
        u = U[1] if out & 4 else 0
        if out & 1:
            return S.terminal(Y[:3]+(() if out & 2 else (B[1],)))
        if out & 2:
            return S.code((((Y[3],),B[1:]),((u,),())),Y[4:],4)
        def done(o):
            if o & 1:
                return S.terminal(Y[4:6])
            b = B[2] if o & 2 else 0
            return S.code((((b,),()),),Y[6:],2)
        return (u|sum(Y[4:6]),B[1]),done
    return (a|sum(Y[:3]), B[0]|Y[3], U[0]),after


def batches(rows):
    # Pack the final rows in their given order, first fit.
    bins = []
    for q in rows:
        for batch in bins:
            if all(not z & q for z in batch):
                batch.append(q)
                break
        else:
            bins.append([q])
    return tuple(map(tuple,bins))


def audit(f,x,maxrounds):
    S.extra = replacement
    N = 6*f+x
    labels = tuple(1<<i for i in range(N))
    groups = S.chunks(labels[:6*f],6)
    Y = labels[6*f:]
    hist = Counter()
    def walk(cases,node,uses,twice,t,r):
        rows,after = node
        parts = batches(rows) if after is None else (rows,)
        for batch in parts:
            seen = 0
            for q in batch:
                assert 0<q<1<<N and q.bit_count()<=6
                assert not (q & seen or q & twice)
                seen |= q
            twice |= seen & uses
            uses |= seen
            t += len(batch)
            r += bool(batch)
        assert r<=maxrounds and t<=f+20
        if after is None:
            # The same labeled rows in any order have the same injectivity.
            singles = 0
            other = []
            for q in rows:
                if q.bit_count()==1:
                    singles |= q
                else:
                    other.append(q)
            answers = ({(d&singles,tuple(bool(d&q) for q in other)) for d in cases}
                       if other else {d&singles for d in cases})
            assert len(answers)==len(cases)
            hist[t,r] += len(cases)
            return
        table = defaultdict(list)
        for d in cases:
            val = sum(1<<j for j,q in enumerate(rows) if d&q)
            table[val].append(d)
        for val,part in table.items():
            walk(part,after(val),uses,twice,t,r)
    A = [sum(D) for i in range(5) for D in combinations(labels,i)]
    root = (tuple(map(sum,groups)),lambda o:S.tail(S.active(groups,o),Y,20))
    walk(A,root,0,0,0,0)
    assert sum(hist.values())==sum(comb(N,i) for i in range(5))
    assert max(t for t,r in hist)==f+20 and max(r for t,r in hist)==maxrounds
    print(N, sum(hist.values()), sum(c for (t,r),c in hist.items() if r==maxrounds),
          sum(c for (t,r),c in hist.items() if t==f+20))


if __name__=="__main__":
    import sys
    audit(4,20,8)
    audit(4,23,9)
    audit(4,24,11)
    if "--full" in sys.argv:
        audit(12,23,9)
        audit(12,24,11)
```

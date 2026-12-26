# Three successive cherry extensions at a Fibonacci threshold

For [ranked SPR diameter](https://lefttosolve.com/biology/p/ranked-spr-hspr-diameter), this submission concerns fixed-rank HSPR. The interval **[38,38]** is the exact distance between the two labelled 24-leaf trees printed by `run.py`. The catalogue formula gives 33. Smaller counterexamples already exist.

The new question is whether a third extra leaf can continue the two-moves-per-leaf growth of [#465](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/465). **The maximum is 38 over the entire class of three successive inverse cherry alignments of the 21-leaf Fibonacci construction.** TheBeems [#434](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/434) already gives the lower bound 38 for a different pair. The contribution at 24 leaves is the matching upper bound for this extension family. It leaves the unrestricted diameter open.

More generally let $F_0=0,F_1=1,F_{i+2}=F_{i+1}+F_i$. For each $t\ge6$, put $N=F_{t+1}$. Use the level-$t$ pair defined in Section 2, with any rank order within each level. An alignment makes the lowest cherries equal using the minimum number of moves at that rank on the two endpoints combined, then contracts them. Allow simultaneous leaf relabelling and reversal of the pair.

1. For $n=N+3$, the maximum HSPR distance among pairs admitting three alignments down to the level-$t$ pair is **$2n-3-t$**. In particular any longer sequence down to that pair, on $n\ge N+3$ leaves, gives distance at most $2n-3-t$.
2. For the particular extra vertices called locks in #465, use any $j$ distinct available sites in any order, $0\le j\le F_{t-2}$. For $n=N+j$ the exact distance is
   $$2n-2-t-\max(0,j-2).$$
   Thus starting with the third lock each adds exactly one move. An optimal path can use many moves at a low rank even when the corresponding cherries can be aligned in two.

The first claim is proved in Section 7 using the second. Sections 1–3 and the printed labelled path suffice to check the numerical interval independently of the general upper bounds.

## 1. Moves and an unrestricted lower bound

A nontrivial HSPR move at $v$ promotes its child $u$ to $h=p(v)$, grafting the other child beside $y$ whose edge spans the rank of $v$. Write $k=p(y)$. The new parents of $u,v,y$ are $h,k,v$. See [Collienne, Whidden and Gavryushkin, Theorem 2](https://pmc.ncbi.nlm.nih.gov/articles/PMC10830682/). The root has no nontrivial move.

Fix an auxiliary circular order cut anywhere. Write $C(i,j)=[i<j]$ for precedence in it. The score of a tree is the sum of $C(u,p(u))$ over nonroot vertices. Put
$$B(u,v,h)=C(u,v)+C(v,h)-C(u,h).$$
This is either zero or one and invariant under rotation. The move drops the score by $B(u,v,h)-B(y,v,k)$. Its slack is $1-B(u,v,h)+B(y,v,k)\ge0$. Path length equals endpoint score gap plus total slack.

A vertex is locked if its parent immediately precedes it on the circle. A move at a locked vertex or promoting it costs at least one slack unit from the first bracket. Grafting beside a locked vertex costs one from the second. Cut the order at that vertex to see these assertions.

Here is a version of the two-lock argument of #465 allowing higher-rank moves interspersed arbitrarily. Denote the two lowest ranks by $r,x$ respectively. Suppose both start locked with different parents, neither the other vertex, and cut the order at $r$. Let $H$ mark positions at or after $x$. Assume the two initial children of $r$ are high leaves ($H=1$), its two final children are low leaves, and the two initial children of $x$ are low leaves belonging to neither final cherry.

Suppose total slack is at most one. There must be a first move at $r$ or changing its parent, since its children change. This spends the unit. There can be no move at $x$ or changing its parent. Indeed each first such event would spend a unit. A common first event at a higher rank would have to promote one locked vertex and graft beside the other, spending two. A move at $x$ cannot initially promote $r$, and grafting at $r$ while moving at $x$ also spends two. A move at $r$ cannot change the parent of $x$.

Consequently both original children of $x$ must depart by grafts in moves at $r$. Higher moves cannot change those child edges. List just the moves at $r$ in chronological order $1,\ldots,m$, with notation $u_i,y_i,h_i,k_i$ as above. The second bracket is zero even in the first such move, since the unit was already spent or its first bracket is zero. Thus $y_i<k_i$. Between successive listed moves the position of the parent of $r$ can only increase or stay fixed. A zero-slack promotion of $r$ from $v$ to $h$ requires $B(r,v,h)=1$, so $v<h$. A zero-slack graft beside $r$ from $k$ to $v$ requires $B(r,v,k)=0$, so $k<v$. Hence
$$ y_i<k_i\le h_{i+1}<u_{i+1}\quad(i<m), $$
using the first bracket of the next move. Each of the two first departures from $x$ has $k_i=x$ and $H(y_i)=0$. Neither is last since $y_m$ remains a child of $r$. These give two strict rises. Yet the net loss of high children gives
$$2=\sum_i (H(u_i)-H(y_i))
=H(u_1)-H(y_m)+\sum_{i<m}(H(u_{i+1})-H(y_i))\ge 1+2.$$
This contradiction forces at least two slack units. With just one locked lowest rank whose children must change, the first event already forces one.

## 2. Trees and wires

Use reverse internal indices starting at 1 for the root. An index $v$ has rank $n-v$. Call an internal vertex with free child slots an active site. It is single or double according as it has one or two free places in each tree. A wire $a\to b$ denotes one labelled leaf with target parent $a$ and source parent $b$. Parallel wires are distinct.

Start level 2 with one double root. To pass to the next level, list the old active parents $b_i$ in circular order. Immediately after each $b_i$ insert a new vertex $D_i$ with target parent $b_i$ and source parent $b_{i+1}$, subscripts cyclic. These vertices have the next indices in any order. Each spends one slot per side at the corresponding old parent. Every $D_i$ is double. An old double survives as a single and an old single becomes inactive. Thus doubles and singles change from $(d,s)$ to $(d+s,d)$, giving $(F_{t-1},F_{t-2})$ and $N$ leaves at level $t$.

Finish with one bypass wire $D_{i-1}\to D_i$ for each $i$. At an old single there is a second parallel copy. At an old double there are instead two short wires $D_{i-1}\to b_i\to D_i$. Equivalently repeat each active site in a cyclic list once per free slot, and draw a wire from each list entry to the entry two steps forward. At level 2 use two loops at the root.

To add a lock at a surviving single $b_i$, insert a new youngest vertex $w_i$ immediately after it, with both parents $b_i$. Replace the two short wires and the bypass there by two copies each of $D_{i-1}\to w_i$ and $w_i\to D_i$. Different insertions use separate wires. Place every leaf just after its target parent in the final circular order, breaking ties arbitrarily. Each $w_i$ is locked since $b_i$ has no remaining leaf slots. Distinct insertions have at least one ordinary double between them. Consequently the two youngest satisfy exactly the high and low conditions of Section 1.

## 3. Score count and alignments

Draw clockwise arcs from each target parent to its child and from each child to its source parent. A leaf gives its wire, taking a full turn for coincident parents. The load across the cut equals $2n-2$ minus the score gap since a child $u$ contributes $C(u,q(u))+1-C(u,p(u))$. Balance makes the load constant.

An ordinary level adds one turn. Use the bypass wires through all $D_i$ for that turn. The others, concatenated with the two new internal arcs incident at each $D_i$, give exactly the previous wires. More explicitly, the two short wires at an old double extend to $b_{i-1}\to b_i$ and $b_i\to b_{i+1}$. The spare parallel wire at an old single extends to $b_{i-1}\to b_{i+1}$. These paths preserve the clockwise lengths of the old wires. A lock adds just the turn $b_i\to w_i\to b_i$, since the local wires still traverse the segment twice. Starting with two turns gives gap $2n-2-t-j$. The lower bound follows by Section 1.

For upper bounds, one alignment costs at most two moves and the contracted path lifts by treating the aligned cherry as a subtree. To describe many alignments at once use a directed graph on copies $T_i,S_i$ of the internal indices. Target edges point down, source edges up, and each wire goes from $T_a$ to $S_b$. Add a cross arc $S_i\to T_i$ at each nonroot index. We keep the two root copies separate. Each other copy has two inputs and two outputs.

At the youngest index, prescribe any bijection of inputs to outputs on each copy. Bypass both copies, concatenating paths and removing circuits that close there. The resulting leaf records can be realized at cost at most two, saving at least one move for each circuit closed. Here are the local details, writing each record in code order (source parent, target parent). Let $v$ have parents $h,k$.

* For disjoint cherries, order the four special records as $(v,a),(v,c),(b,v),(d,v)$ according to the bijections. Promote the first two in order, grafting at the last two in order. Contraction leaves $(h,a),(b,c),(d,k)$.
* For one common child and other records $(v,a),(b,v)$, a circuit through the common child and cross gives $(h,a),(b,k)$ in one move. Any pairing gives either this record multiset or $(h,k),(b,a)$. For the latter use two moves, promoting the common child first and grafting it back second. In that case no circuit closes.
* For identical cherries contract directly. The sole new record is $(h,k)$ and at most one circuit can close, since each needs the cross.

Slot identities can be assigned within parallel records. Thus any specified disjoint directed circuits and paths through a block of youngest indices can be bypassed in rank order. The relevant disjointness is of arcs. At a shared vertex prescribe the two indicated pairings. After each contraction any unremoved path through the eliminated vertices becomes one active wire. Distinct remaining wire occurrences can always be distinguished, since they stand for distinct active leaves. Circuits may close only when their last vertex disappears. Count savings relative to two moves per index, with $2(n-2)$ as the initial allowance. An isolated identical cherry gives two savings directly.

## 4. Two ways of routing an ordinary level

In the first routing take the circuit through all newest doubles using the bypasses and their crosses. The remaining paths give the preceding level as in Section 3. This saves one per level, hence $t-2$ altogether. An extra lock can always be undone in two moves by routing one incoming wire to its old parent, the other across the cross and the old target-parent input to the other outgoing wire. This recovers the two shorts and bypass. These observations prove equality for $j\le2$.

The second routing uses the circuit through **all active sites**, taking one wire between each consecutive pair and using their crosses. We need a precise description of the remainder. Write $W_h(p)$ for the level-$h$ internal trees with final cyclic slot list matched $p$ positions forward. Thus the ordinary pair is $W_h(2)$.

* In $W_h(2)$ remove the all-active circuit, for $h\ge5$. Every remaining wire is a bypass $D_{i-1}\to D_i$. Suppressing the newest doubles extends these to $b_{i-1}\to b_{i+1}$. The doubles of level $h-1$ have also lost their crosses, as these were the surviving singles of level $h$. Suppress those doubles too. The result is $W_{h-2}(3)$.
* To verify the last projection, the active list of level $h-1$ consists of blocks indexed by level-$h-2$ sites $c_i$. Each block contains $c_i$ if it had two slots, then the new double in the gap after $c_i$. Project target endpoints of this double to $c_i$ and source endpoints to $c_{i+1}$. Surviving sites project to themselves. The target list is exactly the old slot list. The source list is that list shifted one forward. Hence the two-site jump becomes a three-slot jump.
* In $W_h(3)$ for $h\ge4$, the wires consist of one from each double to the next double and one from each active site to the site two active positions ahead. To see this, a single is followed by a double. A double followed by a double reaches that double and the following site. A double followed by a single reaches the next double twice. Remove the circuit on the doubles and suppress them. The same projection gives $W_{h-1}(3)$. At level 3 the two trees of $W_3(3)$ are identical, saving two. Therefore $W_h(3)$ saves at least $h-1$.

The second routing at $h$ thus saves $1+(h-3)=h-2$. Its terminal two-move saving matters.

## 5. Jointly processing many locks

Let $j=m+2$, $m\ge1$. Call the two youngest insertions the acting vertices and the $m$ others skipped. Write $L_i=D_{i-1}$ and $R_i=D_i$. At each acting vertex $v=w_a$, in increasing rank order, traverse the skipped sites in reverse circular order starting just before $a$. At each such $i$, list one still missing target child of $w_i$ followed by one of its original children still there. Append both target children of $v$. Use this list as the graft sites. Promote the two old children of $v$ followed by all but the final two listed leaves, in order.

Every promotion after the first two removes the leaf acquired two moves earlier. Every listed graft site is outside the current cherry and has a higher parent. Each skipped site exchanges one original child for one desired child in each pass. After both passes all extra cherries match and can be contracted. The cost is $4m+4$.

Here is the resulting wire list. At each skipped site there is a loop at $b_i$, at each acting site its ordinary two shorts, and elsewhere the original wires. In addition each pass contributes the wires
$$ L_i\longrightarrow R_{\pi(i)} $$
for $i$ in the set consisting of all skipped sites and that pass's acting site, with $\pi$ cyclic predecessor on this set. Indeed the first promotion leaves $L_a\to b_a$. The other promotion of an original child of $v$, and each promotion of a displaced original child from a skipped site, land at the source parent of the next desired leaf in the traversal. The final contracted root gives $b_a\to R_a$. At a skipped site both desired leaves end below their correct parent, giving the stated loop after contraction.

## 6. Saving three per skipped site in the remaining pair

We now work on $N$ leaves. We will save $t-2+3m$ moves from the allowance $2(N-2)$. First use the $m$ loops with their crosses. Split the old level-$(t-1)$ active sites into cyclic intervals between consecutive skipped sites. The sole interval goes once around if $m=1$. The following construction is checked arc by arc in `check_intervals`.

Number one interval locally as $b_0,b_1,\dots,b_k,b_{k+1}$, with skipped endpoints and no skipped interior site. Its newest doubles are $D_0,\dots,D_k$. We suppress the copy letters on wires. A passage through a vertex uses its cross from source to target. Write
$$ \alpha_i=T_{b_i}\to T_{D_i},\qquad \beta_i=S_{D_i}\to S_{b_{i+1}}. $$
For a surviving single at $b_i$, write $l_i$ for $D_{i-1}\to b_i$ and $r_i$ for $b_i\to D_i$. Ordinary bypasses are $D_{i-1}\to D_i$.

For $k\ge1$ use two kinds of directed path.

* A path on doubles from $D_a$ to $D_b$ goes through all their crosses, using the bypasses between them. It starts on the source side and ends on the target side.
* The path on the old sites starts at $S_{D_0}$, takes $\beta_0$, passes through the crosses of $b_1,\ldots,b_k$, and ends by taking $\alpha_k$ to $T_{D_k}$. Between $b_i$ and $b_{i+1}$ take $r_i\beta_i$ when $b_i$ was an old double and $\alpha_i l_{i+1}$ otherwise. The latter exists since old singles are isolated. This selects one immediate-neighbor wire in the projected ordinary graph.

Use the following circuits, closing paths with the indicated reverse wires from Section 5.

* **No acting site inside ($k\ge1$).** There are two $D_k\to D_0$ wires. Close the path on all doubles with one and the old path with the other.
* **One acting site $p$.** Close the paths on doubles $[0,p-1]$ and $[p,k]$ with $D_{p-1}\to D_0$ and $D_k\to D_p$. Close the old path with $D_k\to D_0$.
* **Two acting sites $p<q$.** Close the paths on doubles $[0,p-1]$ and $[q,k]$ similarly. The old path goes through $S_{D_p}$ using $r_p\beta_p$. Cut it at this point. Continue its initial part along the doubles $[p,q-1]$ and close with $D_{q-1}\to D_0$. Close its final part with $D_k\to D_p$.
* **No interior site ($k=0$).** Both wires loop at $D_0$. It is an identical cherry. Save two directly and retain $b_0\to b_1$ after contraction.

Thus each interval gives two savings plus one per acting site. The construction uses each newest cross once except for identical cherries, and uses exactly the bypasses available at the ordinary interior sites. Together with the loops the savings so far are $3m+2$.

For clarity, suppress any remaining ends of the newest doubles. The graph left on the previous level is exactly its ordinary graph minus its all-active circuit. To see this, every old active cross was consumed. Between neighboring old sites inside an interval the old path used one of the ordinary immediate wires. At an interval endpoint its incident immediate wire was omitted in making the skipped insertion, since one short from that site would have supplied it. When both endpoints are adjacent skipped sites, the identical cherry leaves one of the two ordinary parallel wires. The spare wire across each old single is unchanged. This accounts for all arcs by the expansion in Section 3.

The circuit and path prescriptions are made together before eliminating vertices in increasing rank order, so a cross used at an older vertex imposes no change in the order of moves. By Section 4 the remainder reduces to $W_{t-3}(3)$ and saves another $t-4$. This proves the required $3m+t-2$ savings. Adding the $4m+4$ initial moves gives
$$ 4m+4+2(N-2)-(3m+t-2)=2n-2-t-m, $$
matching the lower bound.

## 7. Why other attachments cannot improve the third step

First consider an ordinary level $t\ge6$. Exchange the ends of **any two wires with distinct starts and distinct ends**. There is a path saving at least $t-1$, one more than the ordinary guarantee. Indeed if both wires lie on one designated circuit, the exchange splits that circuit in two while all residual paths are preserved. We can arrange this in each case.

* Two bypasses use the first routing of Section 4. A spare parallel copy may be designated the bypass.
* Two shorts use the all-active circuit. A spare parallel copy can also serve as the direct link between neighboring doubles on that circuit.
* For a short at $b_i$ and a bypass at a different surviving single, take the first routing through the two shorts and cross at $b_i$ instead of its bypass. The two marks now lie on this circuit. In the projected preceding level the unused bypass becomes $b_{i-1}\to b_{i+1}$ in place of the two immediate wires through $b_i$ and its cross. Use this shortcut on the preceding level's all-active circuit. The remainder is unchanged, so we save two from splitting the first circuit, one on the shortened second circuit and $t-4$ on $W_{t-3}(3)$.

A short and a bypass at the same surviving single would share an endpoint and need not be considered.

The same improvement applies after adding locks. When undoing each lock, assign any marked incoming and outgoing wire to the two routes recovering the old shorts, using the unmarked copies for the bypass. At most one incoming and one outgoing wire at any lock are marked. The two marked routes are distinct. Exchanging the marked ends just exchanges their suffixes. Upon contraction the projected marks still have distinct starts and ends, since the active lock is replaced by its own former single. Apply the ordinary result. This uses the local pairing rule and thus also works if an exchange creates a common child.

Now take one inverse alignment above an ordinary pair or one with one or two locks. If the cherries share a leaf, at most one move is needed and we have saved the desired move. Otherwise every inverse comes from three distinct records of the contracted pair,
$$ A=(h,a),\quad B=(b,c),\quad C=(d,k), $$
replaced by $(v,a),(v,c),(b,v),(d,v)$ with new parents $h,k$ at $v$. This follows from Section 3. One move at each endpoint yields the same description, since the common cherry then consists of one child from each endpoint and the two displaced leaves go to the old parents.

Reversing just the promotions or just the grafts gives the exchanges on $A,B$ or $B,C$. Either saves a move if both respective coordinates differ. Otherwise $B$ shares a coordinate with each of $A,C$. At most two wires can use any given start or end, so the shared coordinates must differ in kind. If $h=b$ and $c=k$, reversing both orders gives the exchange on $A,C$, which works. The remaining case is $a=c$ and $b=d$.

In wire order this last case requires $a\to h,a\to b,k\to b$ with $h\ne b$ and $k\ne a$. By the explicit wire list the middle wire must be the bypass of an unmodified surviving single. Indeed a parallel pair cannot qualify, and each short has a single at one end. The outer two wires are precisely its two shorts, so $h=k$ is this single and the inverse is exactly a new lock.

Starting from the ordinary pair, any first deviation in three inverse alignments therefore saves at least one move. The saving persists since each further step costs at most two. Three successive locks also save one by Sections 5–6, and attain equality by Section 1. There are at least three available singles for $t\ge6$. This proves the maximum and the longer-sequence upper bound.

## 8. Reproduction and error analysis

Run `python3 -I run.py` under Python 3.12. No input files, floating point, sampling or external packages are used. Optimization is refused because checks use assertions. The two arrays printed for the witness have sentinel zeroes at positions 0 and 1. Internal indices $1,\ldots,n-1$ have ranks $n-i$. Leaf index $n+i$ has label $i+1$. Each path triple is $(v,u,y)$ from Section 1. The verifier checks the precise lower-bound hypotheses on the labelled arrays and replays all moves independently from the source. It checks that the path ends at the target.

The catalogue's full labelled BFS prescription is impractical at 24 leaves. The argument above proves the lower bound for arbitrary paths. For the printed pair the endpoint scores are 39 and 3, so the two forced units raise the lower bound from 36 to 38. As a second check, `ordered_check` uses [Theorem 8 of Collienne et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC10830682/) for rooted binary trees with identical leaf labels, distinct increasing internal ranks and fixed-rank HSPR. Some shortest path has nondecreasing move ranks. Enumerate rank-one moves by BFS under budget 37, even after matching that rank. Only the current parent of rank one and the multiset of leaf records matter, as a bijection matching records preserves every future move and comparison. Retain a key at its earliest visit.

At each state, keep the printed internal order and place every active leaf immediately after its target parent. Its score gap contribution is the indicator that its target parent precedes its current parent. A move changes the internal contribution at its own rank and the two contributions of the affected leaves. `successors` computes this exact change and prunes only when the resulting gap exceeds the remaining budget. At every rank-one match, contract and test rank two similarly, now treating rank one as a movable leaf in the auxiliary order. The search reaches 82,496 rank-one keys with 3,200 matches. None already matches rank two and none permits an affordable first move there. Higher moves cannot repair rank two later.

For the small-size control, the program generates every labelled tree by merging active roots, compares every neighbor set with a separate child-list implementation of the [reference cut and graft rules](https://github.com/bioDS/treeOclock/blob/9610046ef9ce43c253879aa978b542547d512b4a/spr.c), and runs simultaneous full BFS using one bit per source shape. Equal internal parents leave equal numbers of leaf slots at each rank, so one representative suffices per internal parent list. The diameters from two through seven leaves are 0, 1, 3, 4, 6, 7.

Additional checks directly seek short routes, independently of the general upper proof. `within` only needs successful paths. It uses the exact record operations of Section 3. Sorting records only forgets simultaneous leaf labels. The inverse enumeration tests all choices of up to two original lock sites in order. Within each initial pair it deduplicates disjoint lifts by joint records and the two new parents. All ordered triples of distinct record positions are included before deduplication. Some other orders of the new children can give a different contracted pair.

| Level | Earlier locks | Other disjoint lifts | New locks |
|---|---|---|---|
| 6 | 0 | 993 | 3 |
| 6 | 1 | 2,382 | 6 |
| 6 | 2 | 3,798 | 6 |
| 7 | 0 | 4,884 | 5 |
| 7 | 1 | 20,980 | 20 |
| 7 | 2 | 71,760 | 60 |

For every other lift the program finds a two-move alignment and a short contracted path. For three or more locks it checks every older subset and both ordered acting sites at levels 6–8, totaling 3,674 arrangements. The relative ages of skipped vertices are immaterial since none of them acts. It checks the interval circuits by subtracting directed arcs with multiplicities, comparing the remainder to the prescribed projected graph. At levels 6 and 7 it also finds independent paths. The slot identities are tested at levels 4 through 12. The general arguments require mathematical review.

## Prior work and credit

* [Collienne, Whidden and Gavryushkin (2024)](https://doi.org/10.1007/s11538-023-01244-2) give the move rules, ordered paths and original small values. The [December 2026 preprint](https://doi.org/10.5281/zenodo.25528448) and jaykobdetar [#31](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/31), [#39](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/39) and [#57](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/57) address smaller instances.
* The score, circuits, frozen edges and inverse alignments build on woud420 [#298](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/298) and [#296](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/296), and TheBeems [#232](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/232). The separate shared-leaf calculation [#1224](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1224) concerns the 15-leaf pair of #296.
* TheBeems [#434](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/434) gives Fibonacci capacity. The ordinary levels, lock construction and threshold argument come from mrcoven94 [#465](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/465), which covers up to two extra leaves. The work here adds the unrestricted slack proof, joint routing of arbitrarily many locks and the three-step maximum. No prior submission or unpublished computation is needed as an input.
* At $t=6$ the first claim gives 23 on 16 leaves. This special case also follows from the conditional unrestricted upper bound by mettavector ([desk 18618](https://lefttosolve.com/api/desk/board?problem=ranked-spr-hspr-diameter&since=18617)), which relies on the [reduction by tylerclarkson92-prog](https://github.com/tylerclarkson92-prog/left-to-solve-biology/tree/3916109beb3c5307758f3f7f1321982c0f4d373b/hspr-16) in [desk 18091](https://lefttosolve.com/api/desk/board?problem=ranked-spr-hspr-diameter&since=18090). The family argument here is independent of that reduction and applies to all $t\ge6$.

Prepared with OpenAI Codex for independent review.

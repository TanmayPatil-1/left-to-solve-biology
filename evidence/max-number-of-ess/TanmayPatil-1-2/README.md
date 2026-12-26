# Four marked cells improve the ESS growth bound

For the [maximum ESS problem](https://lefttosolve.com/biology/p/max-number-of-ess), an explicit symmetric integer matrix $A$ of order $n=265{,}086$ has at least

$$
N=4909\,[t^{30397}]\,W(t)V(t)^{4908}
$$

strict local maxima on the simplex. Here $[t^d]$ denotes coefficient extraction. The polynomials $W$ and $V$ have degrees 15 and 20 respectively. Exact integer comparisons give

$$
1.498355528692 < N^{1/n} < 1.498355528693.
$$

Thus $\gamma>1.498355528692$. The interval in `claim.json` encloses the score $N^{1/n}$. The support list proves $U(A)\ge N$. There could be additional ESSs.

The construction uses 4,909 copies of a 54-strategy block. A single equation couples them. The gain over independent copies satisfies

$$
1.648784 < N / 3{,}041{,}998{,}489^{4909} < 1.648785.
$$

## Reproduction and scope

Run `python3 -I run.py` with Python 3.12 and its standard library. The computation uses integer arithmetic. It prints the two coefficient lists in ascending order, computes $N$ exactly, checks the score by powering integers, and checks $N^{24}>15120^n$. The count has 46,554 digits and starts with `11083206438675758065`.

An independent check enumerated sets of four distinct column labels first and then the three possible row pairs for each. It computed the split flows directly from the two components of each edge cut. It reproduced all 37 entries of the coefficient lists below, including the zero. A separate check of the final coefficient in three finite fields also agreed. The calculations in `run.py` are self-contained.

The certificate groups supports with the same local tests. Sections below give a rational solution of every active system and a lower bound for every leading principal minor of its negative projected Hessian. The program checks the hypotheses for the entire list. It also eliminates one full active system separately using its permutation symmetries. An individual numerical solve for each of the $N$ supports would be infeasible.

The following Python calls access the matrix and the list without a dense allocation. Indices are zero based. Every yielded tuple contains 107,999 distinct indices.

```python
from runpy import run_path
game = run_path("run.py")
a = game["payoff"](0, 54)
first = next(game["supports"]())
v, w = game["histograms"]()
N = game["coefficient"](v, w)
```

## Construction and credit

The masks and the use of a transportation polytope follow the line of [PR 993](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/993), [PR 1063](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1063), [PR 1108](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1108) and [PR 1257](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1257). The 54-strategy game of [PR 1278](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1278) has 3,035,843,831 ESSs. Two subsequent certificates reach 3,041,998,489, with score below 1.498352702311. See [ess-54](https://github.com/TanmayPatil-1/left-to-solve-biology/tree/f7526f65924cab11465668c648f3c3320e5df280/evidence/max-number-of-ess/TanmayPatil-1-1) and [ess-54-stable-mixtures](https://github.com/TanmayPatil-1/left-to-solve-biology/tree/4984daa8aca77caa2ef527b9a8f130bbdf76303d/evidence/max-number-of-ess/TanmayPatil-1-1). I use the latter's local data.

The shared constraint, one exceptional block and a uniform penalty argument build on [woud420-4](https://github.com/woud420/left-to-solve-biology/tree/929e7abf9369c30654d80e0c55f222e38e0baea8/evidence/max-number-of-ess/woud420-4). Its general theorem already implies a strict improvement for suitable convex quadratic problems. Here the aim is an explicit numerical gain from the much larger 54-strategy block.

The difficulty is that the local row and column corrections displace the attainable charges slightly away from a regular lattice. The displacements accumulate across copies. I found four cells where extra quadratic rewards centered at one tenth of a column preserve the 3,041,998,489 ordinary choices over a wide interval of shared multipliers. The weights $1,1,6,36$ let the larger terms decide some otherwise conflicting signs. An exceptional block absorbs the entire accumulated error. Testing its two extreme displacements leaves 694,630,734 exceptional choices. All calculations below use the finite parameters.

## Matrix

Set $k=4909$, $d=30397$, $L=10^{30}$, $K=10^{17}$, $T=10^{180}$, and $S=k(18L+10)$. The strategy order is block, then column, then increasing retained row. The 18 column masks in a block are

```
7 7 11 11 13 14 14 21 21 22 22 25 26 26 26 28 28 28
```

Each set bit $i$ retains row $i$ in the column. The arrays `TYPE` and `PARAMS` in `run.py` specify the mask, linear coefficients $u_i^c$ in increasing row order and pair corrections $h^c_{ij}$ in lexicographic pair order $i<j$. Column types repeating in the data have identical parameters. The four marked cells, written as **column, row** using column labels, are $(0,2),(2,3),(7,2),(8,2)$. In this order their weights are $1,1,6,36$. Put $Z_e=1$ on marks and zero elsewhere. Put $D_e=K$ times the weight on marks and zero elsewhere.

Let $Q$ have diagonal $D$ and, between distinct cells in the same column of the same block, entries $-(L+h^c_{ij})=-P^c_{ij}$ symmetrically. All other entries vanish. Set $f_{ci}=Lu_i^c-D_{ci}L/10$ in every block.

The matrix $C$ has $r=22k+1$ rows. In every block it records the 18 column sums and row sums 0 through 3. The right sides for columns and rows are

$$
B_c=L+10[c=11],\qquad R_i=(q_i+4/5)L+\Delta_i,
$$

$$
q=(2,3,3,3,3),\qquad \Delta=(614,74,-454,-298,74).
$$

The column sums imply the omitted row 4. The last equation records the shared charge $Z^\top x$, the total mass on all marked cells, with right side $(2d+1)L/10$. Write $b$ for these right sides. The payoff matrix accessed by `payoff` is

$$
A=S^2 Q + S(f\mathbf1^\top+\mathbf1 f^\top)
   -T(SC-b\mathbf1^\top)^\top(SC-b\mathbf1^\top).
$$

For a probability vector $p$ and $x=Sp$, the quadratic payoff is $x^\top Qx+2f^\top x-T\|Cx-b\|^2$.

## Reference trees and the support list

For each five-row tree assign distinct labeled columns to its four edges. Each such column must retain both endpoint rows. Occupy those two cells. Every other column occupies one cell, with exactly $q_i$ such columns on row $i$. There are 22 occupied cells in each local tree. Subdividing the four edges by their column nodes and attaching the singleton columns gives a tree on the 23 row and column nodes. Deleting the equation for row 4 makes the local constraint matrix on these cells square and invertible. In fact a unit change to one retained equation propagates as alternating unit changes on a path to the omitted node, so inverse entries have magnitude at most one.

Let $y$ be the unique flow on this tree satisfying the stated local margins. The routine `flow` subtracts singleton masses first, so the only singleton label affecting the remaining row demands is column 11, of type 9. It then removes leaves. Its first pass has no extra cell. For every split cell it checks mass at least $L/20$. The other occupied cells have mass $B_c$.

Assign the tree its integer degree $a$ by rounding its charge to multiples of $L/5$. The program checks

$$
\left| Z^\top y - a L/5\right| \le E,\qquad E=10^4.
$$

Here $Z$ denotes the marks of just this block. Each marked singleton contributes exactly $L$ when occupied, so contributes five to $a$ and zero to the error. This is why `classes` can first check the split part alone.

**Ordinary choices.** Keep $y$ and its tree when all outside tests below pass at both $\mu=\pm 10^{12} L$. Each gap is affine in $\mu$. The potential range test is equivalent to the upper bound on every ordered potential difference. These checks thus hold throughout that interval.

**Exceptional choices.** Start with any of the reference trees, including ones that fail the ordinary tests. Add an absent marked cell $e$. Put $\tau$ units there, correcting the tree flow to preserve the local margins. This gives $y(\tau)=y+\tau D'$ where $D'_e=1$ and $D'$ alternates signs around the unique cycle. Keep only choices with $Z^\top D'=1$. The test `z == charge + tau` checks that identity. It omits equal contributions from unchanged singleton marks.

At both endpoints of

$$
L/10-kE\ \le \tau \le\ L/10+kE
$$

require occupied masses at least $L/20$, the outside tests below and a multiplier within the ordinary interval. The added cell has mass $\tau$ and if its original column was a singleton the previous cell now holds $B_c-\tau$. Both exceed the required lower bound. For split columns `flow` directly checks both masses after reserving $\tau$ where necessary. The degree of the exceptional choice is the degree of its starting tree.

## Checking the active and outside equations on the slice

Given a local array $x$ on one of these supports, set $g=Qx+f-\mu Z$. Compute row potentials $v_i$ so that $g_{ci}+v_i$ is constant on the occupied **tree** cells of each column. Working in reverse leaf order gives $v_a=v_b+g_{cb}-g_{ca}$ for an edge $(a,b)$ assigned column $c$. These equations determine $v$ up to translation.

For a cell $j$ outside the tree in column $c$, let its gap be $g_{cj}+v_j-g_{ca}-v_a$ using an occupied tree row $a$. In an exceptional block the gap for $e$ is $(Qx+f)^\top D'-\mu$ because $D'$ preserves margins and $Z^\top D'=1$. Thus its value at $\mu=0$ determines the unique multiplier that makes its gap vanish. The program recomputes the gaps with this multiplier, checks zero at $e$ and requires every other gap strictly negative. The resulting multiplier and each gap are affine in $\tau$, so testing the two endpoints suffices.

The routine `gaps` checks all split columns explicitly. If $e$ is in a formerly singleton column, the routine also tests both of that column's non-tree cells explicitly. The final entry in the returned list tests the potential range for the other singleton gaps. Indeed the program requires $\max v-\min v<0.97L^2$. For a regular singleton the inactive gradient includes $-P_{ij}^c B_c\le-0.99L^2$. The occupied diagonal contribution is nonnegative. Since $|f_{ci}|,|\mu|\le 0.001 L^2$, all such gaps are strictly negative.

## Counting and coupling the choices

The code groups equal column types. For the four ordered tree edges, `grouped` multiplies the number of remaining labels of the specified type at each assignment. Column 11's row is fixed separately when it is a singleton. In an exceptional choice whose added cell is in a singleton column, its previous row is fixed too. For each remaining labeled column `singles` tries its allowed rows, decrementing the quotas. The recursion stores a polynomial in $t$ and contributes a factor $t^5$ for an occupied mark. This counts exactly the remaining assignments by degree.

Let $V$ count ordinary choices and $W$ exceptional choices. Their coefficients in ascending degree are

```
V   324029680 151078054 99929289 76956995 152957712 748096554
    285860334 146942038 108595504 180852379 427388656 122265038
    46149357 33572943 48147446 68911990 11041938 2768348
    1959034 2590236 1904964
W   113397932 64626095 19669712 2287734 14611501 234004916
    77729430 16727326 889250 16161104 103701576 16127928
    2561084 0 2254232 9880914
```

Take all ordered $k$-tuples with exactly one exceptional choice and degree sum $d$. The program's `supports` iterates this list, expanding each type into its labeled columns and each local cell index $i$ in block $b$ into $54b+i$. The starting flows have total charge within $kE$ of $dL/5$. There is a unique $\tau$ in the tested interval making the shared charge exactly $(2d+1)L/10$, since its slope is one. Use the exceptional multiplier in every block. This gives an integer vector $u$ on the global support $I$, satisfying $Cu=b$ and all local tests. In particular $\tau$ and $\mu$ are integers. The adjusted gradients are constant per column after adding row potentials. Translating the potentials to set row 4 to zero gives a vector of constraint multipliers $\lambda$ with

$$
(C^\top\lambda)_i=(Qu+f)_i\quad(i\in I),\qquad
(C^\top\lambda)_i-(Qu+f)_i\ge1\quad(i\notin I).
$$

The unit gap follows from integrality.

**Distinctness.** Support sizes identify the exceptional block. An ordinary support reveals its tree, split labels and singleton assignment. In an exceptional support the local margin kernel is one-dimensional. Any admissible deleted cell $e$ gives a generator $D'$ with $Z^\top D'=1$ and $D'_e=1$. If two different deletions were possible, the normalized generators would agree. The two starting flows differ by a multiple of this generator. Their difference would have opposite signs on the two deleted cells since each starting flow is positive on its tree, whereas the generator is $+1$ at both. This proves uniqueness.

Hence $N=k[t^d]WV^{k-1}$. For $P(t)=V(t)^{k-1}=\sum_m p_m t^m$, differentiation gives $VP'=(k-1)V'P$ and therefore

$$
p_0=V_0^{k-1},\qquad m V_0 p_m=\sum_{i=1}^{20}(ki-m)V_i p_{m-i}
$$

with $p_j=0$ for $j<0$. The checker uses this recurrence through $m=d$, verifying exact divisions, then multiplies by $W$ at degree $d$.

## Exact face systems for the finite payoff matrix

Let $H=C_I^{-1}$. To see that this inverse exists, first solve the local tree systems. Then correct the shared charge by the exceptional cycle, of charge one. For a unit right side the local tree changes have magnitudes at most one, all within a single block. They change its charge by at most four. Correcting this by the cycle gives entries of magnitude at most five. Thus the operator norm satisfies $\|H\|_2\le h=5r$ by the Frobenius bound.

Use $q_* = 3L$ to bound $\|Q\|_2$ by absolute row sums and $f_* = 54k\max_i |f_i|$ to bound $\|f\|_2$. Write $c$ for the selector of all column equations, so $c^\top C=\mathbf 1^\top$ and $c^\top b=S$. Put $\Pi=I_r-cc^\top/(c^\top c)$. In the coordinates $x_I=u_I+Hw$ with $c^\top w=0$, the payoff on the face differs from a constant by

$$
2\lambda^\top w + w^\top H^\top Q_{II}H w - T\|w\|^2.
$$

By `bounds`, $\beta=T-h^2q_*>0$. For every support in the list the unique exact stationary solution is

$$
w=(TI_r-\Pi H^\top Q_{II}H\Pi)^{-1}\Pi\lambda,\qquad
p_I=(u_I+Hw)/S,\qquad p_{I^c}=0.
$$

The matrix in parentheses is positive definite, its inverse is rational and $c^\top w=0$. Hence $A_{II}p_I=v\mathbf1$ with $v=p^\top A p$ and $\mathbf1^\top p_I=1$.

For a direct leading-minor certificate let $J$ be the matrix of differences between the first $r-1$ occupied coordinate vectors and the last one. Take its first $j$ columns $J_j$ and let $F_j=C_I J_j$. Then

$$
\det(-J_j^\top A_{II}J_j)
\ \ge\ (S^2\beta)^j\det(F_j^\top F_j)>0
\qquad(1\le j<r).
$$

Indeed $F_j$ has full column rank and the negative quadratic form in $w$ dominates $\beta I_r$. Orthonormalizing the columns of $F_j$ gives the determinant bound. This certifies strict negative definiteness of $A_{II}$ on the mass-zero subspace for all the supports at once.

Since $\lambda=H^\top(Qu+f)_I$ and $\|u\|_2\le S$, the displacement obeys

$$
\|x-u\|_2\le D_0=\frac{h^2(q_* S+f_*)}{\beta},\qquad
(2h+1)q_* D_0<1.
$$

The checker verifies the last inequality by integer multiplication. In particular $D_0<1<L/20$, proving positivity. For an outside cell $a$, add one unit at $a$ and subtract $HC_a$ on the active cells. This direction preserves all constraints and mass. Its norm is at most $1+2h$ since every column $C_a$ has at most three ones. At $u$ the half derivative in this direction is at most $-1$. Moving to $x$ changes it by at most $(1+2h)q_*D_0<1$. The penalty derivative in this direction vanishes identically. Active stationarity therefore gives $(Ap)_a<v$.

These conditions imply strict local maximality. For example, normalize feasible nonzero displacements to unit vectors. Their linear coefficients are nonpositive, and a zero coefficient for a feasible direction forces that direction into the active face, where the quadratic coefficient is strictly negative. Compactness gives a common sufficiently small radius for the strict decrease.

## A direct check on one full support

`direct_check` independently uses entries returned by `payoff`. It takes the first local support in each of the following three lists.

| Block kind | Degree | Copies | Local support size |
|---|---:|---:|---:|
| Exceptional | 0 | 1 | 23 |
| Ordinary | 6 | 3,959 | 22 |
| Ordinary | 7 | 949 | 22 |

The degree sum is 30,397. Write $A_s$ for the $54\times54$ same-block matrix and $A_o$ for a cross-block matrix. Within each group of identical supports, split a tangent vector into its mean across the copies and deviations summing to zero. The two parts have zero cross term by permutation symmetry. On the deviations, only $A_s-A_o$ contributes, once per copy. The program checks positive leading principal minors of $(A_o-A_s)/S^2$ restricted to each repeated local support.

On the group means use the total mass vector of each group. The reduced matrix has $A_o$ off the group diagonal and $A_o+(A_s-A_o)/m$ on a group of multiplicity $m$. It gives the payoff of each cell in any one copy at an equal allocation within a group. The program multiplies it by $3959\cdot949$ to give an integer matrix $B$. There are 67 active group coordinates. With $J$ the difference basis relative to the last one, the code solves

$$
(-J^\top B J/S^2)t=J^\top B e_{\rm last}/S
$$

on the active indices. Fraction-free elimination checks positive leading principal minors and exact divisions, then checks the positivity of $e_{\rm last}+Jt/S$. Multiplication by all $3\cdot54$ representative rows verifies that the active payoffs agree and exceed every inactive payoff. This checks one full face of the same 265,086-strategy matrix.

## From this game to the growth constant

For any number of copies of $A$, fill the off-block entries with an integer $B_0$ larger than every entry of $A$. Choose a listed maximum $p_i$ of value $v_i$ in each copy and give it block mass proportional to $1/(B_0-v_i)$. Active payoffs agree and outside inequalities remain strict. Decompose a supported tangent vector by block as $a_i p_i+z_i$, with $\mathbf1^\top z_i=0$ and $\sum_i a_i=0$. The quadratic form becomes $\sum_i z_i^\top A z_i+\sum_i(v_i-B_0)a_i^2$, strictly negative on nonzero such vectors. Thus $U_{mn}\ge N^m$ for every positive integer $m$, giving $\gamma\ge N^{1/n}$.

Prepared with OpenAI Codex for independent review.

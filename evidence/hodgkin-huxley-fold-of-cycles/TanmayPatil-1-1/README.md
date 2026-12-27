# What a single sinusoid misses at the Hodgkin–Huxley firing fold

**Candidate computer-assisted proof for review.** At the lower fold of repetitive firing in this model, how accurately can a sine wave capture the timing sensitivity to a brief voltage perturbation? Even with a free offset, amplitude and phase, the smallest possible worst-case error in the limiting waveform is **between 55.719% and 55.720% of its absolute peak**. Four alternating errors certify the lower bound. A check over the entire period certifies the upper bound.

A second local calculation locates a change in the shape of the response. Two small turning points merge during the rising spike while the firing orbit is still attracting. The two sign changes of the response persist. This separates a change in sensitivity from a change in the stability of firing.

Run `python3 -I run.py` with Python 3.12 and assertions enabled. The program needs only the standard library. The last line gives the current enclosure required by the problem. The proof comprises the integer and rational checks in the program and the estimates below. There are no fitted patient data. All results concern the space-clamped 1952 model.

## Findings and scope

Time is in ms, voltage in mV relative to rest and applied current density $J$ in µA/cm². Define $W$ by rescaling the voltage component of the infinitesimal phase response to have time average one. At the fold $W$ means its limit from the stable side. Ordinary phase normalization becomes singular there.

| Local event | Period enclosure | Current enclosure, rounded outward |
|---|---|---|
| Fold of firing cycles | [19.895240712521, 19.895240712522] | [6.26032127451372, 6.26032127451373] |
| Merger of two extrema of $W$ | [19.569228782682, 19.569228782683] | [6.26596935694868, 6.26596935694869] |

The full enclosure for the first current $J_*$ is

```text
[6.260321274513722572174476265528493568279575,
 6.260321274513722572174476265528493568279576].
```

* The first event is a nondegenerate fold, with $0.09532<J''(T_*)<0.09534$. Locally the shorter-period orbit is stable, the longer one unstable, both on the side $J>J_*$. An attracting rest state coexists with stable firing. The proof is local to the orbits. It leaves global continuation between the two events, uniqueness on a full current range, the upper Hopf point and chaos open here.
* At the fold, measure time from the upward $u=20$ crossing. The limiting $W$ has exactly two zeros, at $1.99744941$ and $12.28088744$ to within $0.0000002$ ms. It is negative between them and positive around the rest of the cycle. It has exactly the six simple stationary points below. These counts persist on nearby stable cycles. On those cycles a positive value means an **eventual time advance** to first order in an instantaneous positive voltage kick at fixed gates. The calculation does not predict the next spike time for a finite kick.
* At the second event the two merging extrema sit approximately $0.293281$ ms after the upward $u=20$ crossing, within $0.000002$ ms. Just below that current there are six extrema, just above there are four. At the critical current itself the remaining four extrema are simple and the extra stationary point is an inflection. This is a separate local result. No claim is made that these are the only changes between the two current windows.

| Fold time, within 0.0000002 ms | Type | Enclosure of $W$ |
|---|---|---|
| 0.23053021 | local min | (0.028548, 0.028549) |
| 0.34680262 | local max | (0.029909, 0.029910) |
| 0.79643187 | local min | (0.010997, 0.010998) |
| 1.54023162 | local max | (0.020662, 0.020663) |
| 10.52394405 | global min | (−16.467375, −16.467374) |
| 14.28981713 | global max | (21.920894, 21.920895) |

### Relation to prior work

[Brown, Moehlis and Holmes (2004)](https://doi.org/10.1162/089976604322860668), §§3.1–3.3 and Figs. 4–5, derive a sinusoidal response in the Bautin normal form, discuss its small-radius assumption and compare numerical Hodgkin–Huxley responses and peak scaling. Their analysis motivates the question. Previous work describes the sign-changing response, inverse-square-root growth and the [mean response and frequency–current slope relation](https://doi.org/10.1103/PhysRevE.83.031906). Changing only the leak reversal from 10.6 to 10.613 shifts the current coordinate by 0.0039. This shift has no bearing on the shape comparison.

The [problem](https://lefttosolve.com/biology/p/hodgkin-huxley-fold-of-cycles) cites [Hendrick](https://doi.org/10.5281/zenodo.23096223). Earlier submitted fold computations include [#176](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/176), [#388](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/388), [#1170](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1170) and [#1212](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/1212). Related extensions include [#269](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/269) on firing frequency and [#440](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/440) on charge. The search used the known approximate period from #176. The period parametrization, voltage rescaling, residual bounds, gate regularization and scalar preconditioner 10 have precedents, particularly #388. This self-contained implementation and write-up were developed with OpenAI Codex (GPT-6). The proposed additions are the uniform approximation obstruction for the full four-dimensional model, the complete limiting profile counts and a transversal merger of stationary points. Priority for the fold location or a record-width interval is outside the claim.

## Model and shooting coordinates

Set $x=(v,m,h,n)$ with $v=u/100$. Write $x'=f(x,J)$ and $e=f_J=(1/100,0,0,0)^t$. With capacitance 1 and the rate functions at 6.3 °C,

$$
v'=J/100+120m^3 h(1.15-v)-36n^4(v+0.12)+0.3(0.10613-v).
$$

Each gate $p$ obeys $p'=a(1-p)-bp$. With $R(z)=z/(\exp z-1)$ and $R(0)=1$ the pairs $(a,b)$ are

```text
m      R(2.5−10v)         4 exp(−50v/9)
h      0.07 exp(−5v)      1/(1+exp(3−10v))
n      R(1−10v)/10        exp(−5v/4)/8.
```

Fix a rising voltage section. Let $y=(m_0,h_0,n_0,J)$, $x_0$ the corresponding initial state, $X$ the flow and $F(y,T)=X(T;x_0,J)-x_0$. Put $M=X_{x_0}(T)$ and $b=X_J(T)$. At a periodic solution use

$$
B=F_y=[(M-I)_{:,2:4},b],\qquad
\ell=(0,0,0,1)B^{-1},\qquad
y'=-B^{-1}f_0,\qquad J'=-\ell f_0 ,
$$

where the first three columns are the gate columns, $f_0=f(x_0,J)$ and primes on branch variables refer to $T$. Invertibility of $B$ is proved below. Since $Mf_0=f_0$ and the voltage velocity is nonzero, $\ell M=\ell$ and $\ell b=1$.

Write $\Phi(s,t)$ for homogeneous linearized transport from $t$ to $s$. The row $w(t)=\ell\Phi(T,t)$ is periodic and obeys $\dot w=-w f_x$. Variation of constants gives

$$
\int_0^T w(t)e\,dt=1,\qquad w(t)f(x(t),J)=-J'(T),\qquad W(t)=T w_v(t)/100.
$$

Thus $W$ has mean one and is regular at the fold. On a hyperbolic attracting cycle the asymptotic time-phase covector is the periodic adjoint normalized to pair to 1 with the velocity. This also follows by decomposing a perturbation into the velocity and the stable subspace, which the periodic left eigenvector annihilates. Hence the response in ms per mV is $Z_u=W/(-TJ')$. Taking the infinitesimal-kick limit first, and comparing equal fractions of a cycle, on the shorter-period side

$$
\sqrt{J-J_*}\, Z_u \longrightarrow
\frac{W_*}{T_*\sqrt{2J''(T_*)}} .
$$

Its limiting maximum is in $(2.52,2.53)$ and minimum in $(-1.90,-1.89)$. The branch is smooth through the fold in period coordinates. This justifies taking the shape limit and preserving simple roots on a sufficiently short one-sided neighborhood.

## How the uniform approximation bound works

Use the dyadic shooting section as time origin and write $\theta=2\pi t/T_*$, with physical time $t$ corresponding to reference time $tT_-/T_*$. A change of origin rotates the two free harmonic coefficients. For the trial function

$$
H=0.7346102027+7.9210452542\cos\theta-11.2063637426\sin\theta
$$

the program bounds $|W_*-H|<12.21419$ everywhere. At four times in cyclic order, $6.396130$, $10.905805$, $14.013794$ and $18.123818$ in the reference period coordinates specified below, the signed errors exceed $12.21418$ in absolute value with signs $+,-,+,-$. Any affine first harmonic with uniform error at most $12.21418$ would differ from $H$ with these same four strict alternating signs. Its difference from $H$ would have at least four distinct zeros on the circle. Any nonzero affine first harmonic has at most two. The three-dimensional approximation space is closed and the minimum is attained.

Dividing by the absolute peak from the table gives a relative minimax error in $(0.55719,0.55720)$. This is a worst-case pointwise statement even after optimizing the constant term. It does not measure the error of a prediction averaged against a specific stimulus.

## Validation of the flow and branch

### 1. Arithmetic and local residuals

Use the max norm on states, the row-sum norm on matrices and the 1-norm on covectors. For time Taylor series use the sum of absolute coefficients entrywise, then the indicated vector or matrix norm. This algebra norm bounds the supremum on the closed complex unit disk. All series coefficients and radii are integers at scale $Q=2^{376}$. A unit in the last place (ulp) means $1/Q$. Degree $N=93$, length $L=94$. Assertions are mandatory.

Each step from $t_i$ to $t_{i+1}$ uses $t=t_i+hs$ with $h=33(t_{i+1}-t_i)/32$ and $0\le s\le\rho=32/33$. The dyadic mesh divisibilities are checked. $0.005\le h\le0.2$. The extra complex margin is used for time derivatives. The four untrusted seeds are two close periods for each event, with the same initial voltage in each pair. Approximate shooting and numerical phase-response calculations guide the seeds. The routine `trial` only proposes polynomials $p_i$ and is excluded from the error assumptions. The code checks the initial coefficients, the differential equations, the jumps and the terminal residual.

The following rules explain `Series`. All errors below are absolute.

* Addition is exact on centers. Scalar division includes up to $L$ ulps. A product includes $L$ ulps for the retained floors, the absolute convolution tail and the cross terms from both input radii. `tail(a,b)` sums $|a_i|\sum_{j\ge L-i}|b_j|$ for $i=1,\ldots,N$ in unshifted integer products.
* For a denominator $D$ the quantity $d=|D_0|-\sum_{k>0}|D_k|-r_D$ must be positive. Then $\|D^{-1}\|\le1/d$ by the geometric series. The trial quotient $p$ for $X/D$ has residual bounded by the tail of the center product, $r_X+r_D\|p\|$, and at most $L|D_0|$ ulps from integer division. Divide by $d$. This also covers `inv`.
* For the scalar exponential, $|x|\le12$. Evaluate at $x/32$ with Taylor terms through at most order 179. Each term has error at most $8/5$ ulps by the recurrence with factor at most $3/8$. If the computed magnitude reaches one ulp or less, the remaining exact tail is below one ulp by the next-term ratio at most $3/16$. Otherwise $2Q(3/8)^{180}/180!<1$. Allow 300 ulps before five squarings. Successive bounds for the exact factors being squared are $3,3,9,27,729$. Updating $D\gets(2U+1)D+1$ ulps at each such bound $U$ gives less than $10^{12}$ ulps.
* For the exponential of a center series $a$, the nonconstant norm is at most 2. Compute $p$ by the differential recurrence for $p'=a'p$. The low-degree residual costs at most $L^2$ ulps. The remaining terms are bounded by `tail([0]+d,p)` where $d$ lists the coefficients of $a'$. The prepended zero counts degrees starting at $N$ in $a'p$. Both $\exp(\pm(a-a_0))$ have norm below 8. Variation of constants gives error at most 8 times the initial error plus 64 times the differential residual. Finally multiply the resulting norm bound by $2r_a$ for the additional uncertainty in the exponent, since $r_a<0.1$.
* For $R$ and $R'$ use the ratio and $(1-R\exp z)/(\exp z-1)$ when the denominator test succeeds with margin. Otherwise form $g(z)=\int_0^1\exp(tz)\,dt$ and its derivative by degree-119 block Horner evaluation. For $g^{(r)}$, $r=0,1$, coefficient $k$ is $1/(k!(k+1+r))$. The remainder is at most $2\cdot4^{120}/120!$ since $\|z\|\le4$. Return $1/g,-g'/g^2$.

Write $A_i=h f_x(p_i,J_0)$, where $J_0$ denotes the trial current. `field` evaluates both the field and its arrow-shaped Jacobian. With $\epsilon=10^{-92}$, `polynomial_step` and `shooting` check on each unit disk

$$
\|p_i'-h f(p_i,J_0)\|<\epsilon,\qquad
\|A_i-\widehat A_i\|<\epsilon,\qquad
\|A_i\|<2.1 .
$$

Here $\widehat A_i$ is the polynomial center. Every Horner endpoint at $\rho$ has error below $33/Q$ per scalar by a geometric sum. Thus the state jumps cost less than $\epsilon$. The final stored state differs from the initial state by less than $\epsilon$.

`propagate` constructs a $4\times5$ polynomial $Y_i$ for

$$
Y_i'=\widehat A_i Y_i + [0_{4\times4},he],\qquad Y_i(0)=[I,0].
$$

Its norm is below 5 and its residual against the displayed equation is below $\epsilon$. `adjoint` uses the analogous recurrence $a'=-a\widehat A_i$. For either recurrence, coefficient $k+1$ comes from an integer dot sum divided by $(k+1)Q$ and floored. Below degree $N$ the sum of residuals per required row or covector is bounded by $10L^2$ ulps, including the extra floor of the source. The high tail of a product $uv$ from degree $N$ onward is bounded by shifting $u_0,\ldots,u_{N-1}$ up one slot for `tail` and adding $|u_N|\|v\|$. These are residual checks, independent of any assumption that Taylor truncation converges quickly.

### 2. A bound on transport without accumulating interval wrapping

Let the reference linear equation use the **exact** $A_i$ along the piecewise trial path. Within any real substep or radial complex segment from zero the transition has norm at most $\exp(2.1)<9$. Thus for the four homogeneous columns, the stored endpoint $U_i$ differs from the true local reference transition by less than $100\epsilon$, using the local residual $(1+5)\epsilon$, variation of constants and the Horner errors.

`gridgain` forms every consecutive product of stored $U_i$'s, with at most 350 factors, rounding each matrix dot to 90 fractional bits. If $g$ is the largest computed row norm and $G_0$ the true maximum for the stored factors, telescoping the local roundoff gives $G_0\le g+350\cdot4\cdot 2^{-90}G_0$. The code uses the actual mesh length in that bound and checks $G_0\le6000$. Replacing the factors by the exact reference transitions changes the bound to at most $6000/(1-6000\cdot350\cdot100\epsilon)<6001$ by the same telescoping argument. Allowing a partial step at each end gives the uniform bound $G=10^6$ for any forward transition and, by duality, any backward row transport along the real reference arc.

Let $D$ be the initial state derivative with respect to $y$, with three unit gate columns and a zero last column. Let $V$ solve the reference linearization from $D$ with source $e$ in its last column. The program updates a matrix of node values by applying the stored $4\times5$ endpoints to $R_i$, the current node value augmented by the row $(0,0,0,1)$. It checks $\|R_i\|<80$ and $\|Y_iR_i\|<90$ using absolute coefficient sums and four ulps for the nonnegative matrix product floors. The residual against the reference equation is at most $(80+90)\epsilon$ per step. Each endpoint jump is at most $(4+165\cdot80)/Q<\epsilon$. The total error including the last rounding is below $G\cdot350\cdot180\epsilon<10^{-81}$. Consequently $\|V\|<100$ everywhere, and $V(T_0)-D$ is within $10^{-81}$ of the stored shooting matrix $B_0$ at each trial period $T_0$.

### 3. Tube bounds and analytic continuation

On a complex max-norm tube of radius $10^{-3}$ about any trial polynomial on its disk we can use

$$
\|f_x\|\le2000,\qquad \|f_{xx}\|\le H=10^4 .
$$

Here the second bound uses the maximum over outputs of the sum of absolute ordered second partials. To see this, the program checks that the polynomial norms of all four states and of each one-minus-gate are below 0.99, the voltage real part is above $-0.11$ and the nonconstant voltage norm is below 0.035. On the enlarged tube the corresponding magnitudes are below 1, $\Re v>-0.12$ and $|\Im v|<0.04$. For the two trap arguments $\Re z\ge-9$, $|\Im z|<0.4$. Hence $|g(z)|\ge0.9g(\Re z)>0.09$ and $|g'|,|g''|\le g(\Re z)$. This gives $|R|<12$, $|R'|<14$, $|R''|<44$. For $\beta_h$ the same angle bound gives $|\beta_h|,|1-\beta_h|\le 1/0.9$. Its first two voltage derivatives are bounded by 13 and 400 using the logistic derivative. For $\beta_m$ the corresponding value and derivative bounds are 9, 50, 280. The remaining exponentials are smaller. Substitution gives the displayed bounds, including the factors of 10 for $R$. For example, the sodium and potassium contributions to the voltage Hessian sum are bounded by $120(12\cdot1.28+8)+36(12\cdot1.12+8)$.

For each of the three radii in the table below take an initial gate/current perturbation $\eta$ with norm at most $r$. Subtract $p$ and the reference linear response $V\eta$ from the exact IVP. While its distance from $p$ stays below $\delta=200r$, the distance itself is bounded by

$$
100r+G(350\cdot2\epsilon+10H\delta^2)<\delta .
$$

The coefficient 10 is half the maximum elapsed time 20, and current enters linearly. This continuation argument includes all jumps. For $r=0$ use $\delta=10^{-82}$ instead. If $a=20GH\delta$, the difference of the true initial-data derivative from $V$ is bounded by $100a/(1-a)$ by variation of constants. `analytic_margins` checks the following derivative errors, including the endpoint matrix error.

| $r$ | $\|F_y(y_0+\eta,T_0)-B_0\|$ below |
|---|---|
| $10^{-18}$ | 0.005 |
| $10^{-48}$ | $10^{-32}$ |
| $10^{-79}$ | $10^{-63}$ |

At the unperturbed seed the periodicity residual is below $2\cdot10^{-82}$. The velocity at the initial state is estimated from $p_0'(0)/h$ with error at most $\epsilon/h$ plus one ulp. Its norm is below 1 up to that error. At the terminal point the above state bounds therefore allow a further complex time disk of radius $R_T=10^{-20}$ with velocity below 2, by continuation using the bound 2000. The initial-data derivative stays below 102 by continuity, since its change up to first exit is below $(2000\cdot102+1)R_T<0.001$.

The rounded inverse $C$ of $B_0$ is computed by rational elimination. Its norm is below 5.2, its error at most $4/Q$ and $\|B_0\|<70$. Thus on the $10^{-18}$ box and time disk,

$$
\|I-CF_y\|<5.2\cdot0.006+280/Q<0.04 .
$$

The center correction is below $5.2(2\cdot10^{-82}+2R_T)$, strictly less than $0.96$ times the box radius. The map $y\mapsto y-CF(y,T)$ contracts the box into itself. Holomorphic dependence of the IVP on data and current applies on the certified tube. The fixed point is holomorphic in $T$ by uniform convergence, with $\|B^{-1}\|<6$ and $\|y'\|\le12$. At the trial period itself the fixed point is within $10^{-79}$ of the seed.

For each event the two trial periods $T_-<T_+$ have spacing $d$ between $1.999999\cdot10^{-50}$ and $2.000001\cdot10^{-50}$. Their seeds differ by less than $10^{-48}$ and the section is identical, so uniqueness puts the two endpoint solutions on the same graph. On the real segment the displacement from the lower seed is below $10^{-79}+12d<10^{-48}$. This justifies the outward current and period printouts. The tiny spacing controls differentiation error. It has no physiological interpretation.

### 4. Enclosing the adjoint and its derivatives

At either endpoint the last row of $C$ approximates $\ell$ within $10^{-61}$ in 1-norm by the $10^{-63}$ derivative estimate and the two inverse bounds. The computed $y'$ is within $10^{-60}$. In `section` the first adjoint polynomial starts at this row directly. Its residual against $\widehat A$ is at most $\epsilon$, with norm below 600.

Here are detailed bounds controlling the phase derivatives. For any first or interior slab, extend the true state from its true real value at the left node to the complex unit disk in $s$. On a radius use $p$ as reference and the homogeneous bound 9. If the left error is $E$, the current error is $D_J$ and the trial tube radius is $b$, an upper bound on the error up to first exit is

$$
9(E+\epsilon+0.2(D_J/100+Hb^2/2)).
$$

At an endpoint period use $(E,D_J,b)=(2\cdot10^{-77},10^{-79},10^{-74})$. For any period of the real segment, using the lower trial as reference, use $(2\cdot10^{-46},10^{-48},10^{-44})$. Both bounds are strictly below $b$. The scaled Jacobian error against $\widehat A$ is at most $\epsilon+0.2Hb$. An adjoint polynomial of norm at most 600, starting with error $E_w$, therefore gives error at most

$$
9\big(E_w+\epsilon+600(\epsilon+0.2Hb)\big)\exp(9\cdot0.2Hb)
$$

by variation of constants and Gronwall, using $A_i$ as linear reference. For `section` take $E_w=10^{-61}$. The disk error is below $10^{-59}$. At its center Cauchy's estimate with physical radius at least 0.005 gives errors below $10^{-55}$ and $10^{-52}$ in the computed first and second physical time derivatives of $w_v$, including the floors.

For full profiles `backward` starts at the lower trial's final row $C_{4,:}$ and transports back via the stored endpoints. Each resulting polynomial is checked directly, with norm below 600, residual below $\epsilon$ against $\widehat A$ and discrepancy below $\epsilon$ at its right endpoint against the next initial covector, including rounding. We use these residuals even if the backward initial approximations are inaccurate.

At any $T$ of the real segment the terminal $\ell(T)$ differs from $\ell(T_-)$ by at most $6d/(R_T-d)$ by Cauchy's series estimate. Transporting from $T$ to $T_-$ costs at most $6(\exp(2000d)-1)$. Thus the terminal error at $T_-$ is below $3\cdot10^{-29}$. Along the reference real arc the Jacobian discrepancy due to the state is at most $2\cdot10^{-42}$ in physical units. With at most 350 steps the supremum error $E$ of the backward row satisfies

$$
E\le G\left(3\cdot10^{-29}+20(600+E)\,2\cdot10^{-42}+350\cdot603\epsilon\right).
$$

This gives $E<4\cdot10^{-23}$. The preceding complex estimate with this $E_w$ and $b=10^{-44}$ gives disk error below $10^{-21}$.

On each slab the margin $h/33$ in physical time exceeds $0.00015$. For $0\le t\le T_-$ compare with the true value at $tT/T_-$. The shift is at most $d$. On the shifted disk Cauchy bounds for derivative order $k\le3$ use radius $10^{-4}$ and hence cost $k!10^{4k}$ times the disk error. The additional shift of the trial polynomial costs at most $600d(k+1)!10^{4(k+1)}$ by the same argument. Replacing the scale $T/100$ by $T_-/100$ adds at most $(d/100)600k!10^{4k}$. Coefficient rounding in `Dt` is negligible here, below $10^{-90}$ in function norm including the floor of $T_-/100$. Thus the errors for $W$ and its first three **physical** derivatives are strictly less than the pads $10^{-15},10^{-12},10^{-10},10^{-6}$ respectively, with more than a factor two to spare. The first two pads apply to voltage $v$ and its derivative as well.

### 5. Counting roots on a whole cycle

`cover` bounds a polynomial on a subinterval by the chord through its endpoints with deviation at most $\|p''\|(b-a)^2/8$. Horner evaluation on $[0,1]$ costs at most $L$ ulps. Subdivision continues until the inequalities hold everywhere. The code rounds the slab coordinates outwards. Internal decimal times are truncated to dyadics with error below one ulp each. The stated time windows include this, the time rescaling and the dyadic section approximation. The section for the fold differs from 20 mV by at most $4000/Q$ mV, with $\dot v>0.1$ around the seam. Changing the time origin to the exact crossing therefore shifts it by at most $400/Q$ ms. A phase shift leaves the minimax error invariant.

For each section, the voltage derivative is positive on the first and last 0.01 ms in reference time. There is a single strictly decreasing passage through the section elsewhere, with strict voltage separation on either side. Periodicity and the initial value then give exactly one rising passage per cycle. The period is least, and the local first-return map is smooth. For the second event the $u=20$ rising passage is additionally isolated between $0.293280$ and $0.293282$ ms before the section in reference coordinates.

`isolate` checks strict signs outside disjoint windows of half-width $10^{-7}$ ms. Inside each window it checks the strictly signed derivative of the tested quantity. The adjoining signs then prove existence and uniqueness, including simplicity. At the fold this covers both $W$ and $\dot W$ on the entire cycle. For the second event it covers all zeros of $W$ and the four stationary points away from a small neighborhood of the seam. The remaining neighborhood is treated below.

For the approximation test the first harmonic is generated by the rotation equations with angular frequency 0.3158134851429564 rounded down to scale $Q$. Its angle over $T_-$ differs from $2\pi$ by less than $2\cdot10^{-14}$, using $6.2831853071795864769<2\pi<6.2831853071795864770$ (also obtained by the alternating arctangent series for Machin's formula). Thus the trial function error from this frequency choice is below $4\cdot10^{-13}$ throughout. For each step the rotation angle coefficient is below 0.1. At degree $k$ the Euclidean rounding error in the coefficient is bounded by 0.1 times the preceding error plus $10/Q$, since the exact local coefficients from the stored starting pair have norm at most 3. The remaining exponential tail costs less than $6(0.1)^{94}/94!$ per step. Rotations preserve Euclidean norm, so including mesh Horner evaluations and rounding the amplitudes and offset adds less than $10^{-90}$ over the cycle. The error test uses a pad of $10^{-10}$.

## Nondegeneracy, stability and the second local event

### The firing fold

At the two endpoint periods `section` bounds $J'$ by values of opposite sign, negative then positive, of magnitude between $9.5328\cdot10^{-52}$ and $9.5329\cdot10^{-52}$ up to $10^{-60}$ error. On the holomorphic disk $|J'|\le12$. At each point of the real segment the disk of radius $R_T/2$ gives $|J'''|\le8\cdot12/R_T^2$. The secant of $J'$ thus gives a uniform enclosure of $J''$ after padding by $2\cdot10^{-60}/d+8\cdot12d/R_T^2$. `verify` obtains $(0.09532,0.09534)$.

For clarity, the reduced fold system consists of the periodicity equations and stationarity of current on their unique graph. Its scalar Krawczyk step uses preconditioner 10 and radius $r=d/2$. At the midpoint the magnitude of $J'$ is bounded by the maximum of $|J'_{\rm calc}(T_-)+rb|$ at the two curvature bounds $b$, plus $10^{-60}$. Ten times this bound plus $0.047r$ is less than $r$, since $|1-10J''|<0.047$. Together with the uniform four-variable contraction in §3 this proves an isolated solution of the fold system. The sign change and strict convexity also prove the local two-branch description.

Let $P$ now denote the first-return map on the three gates. Its linearization is the gate rows of $M$ restricted to the gate columns, minus $f_{0,g}/f_{0,v}$ times the corresponding voltage row. The same projection applies to $b$ for $P_J$. `section` computes its characteristic coefficients using the gate columns of $B_0$ and the initial velocity. Throughout either segment the gate columns differ from their lower trial values by at most $10^{-32}$ plus the time shift, below $2\cdot10^{-32}$ together. The velocity error is below $10^{-43}$ from the initial box of radius $10^{-48}$. The code bounds $f_{0,v}$ away from zero by 0.2 up to these errors, $\|B_0\|<70$, and the computed return norm by 100. The projection therefore gives entry errors below $10^{-27}$. The trace, sum of principal minors of order two and determinant errors are each below $10^{-20}$ by expanding their products, including integer floors.

At the fold let $v_g$ denote the initial gate derivative along the graph, $p=\ell_g$. The computed pairing $pv_g$ is in $(-0.054,-0.053)$ with error below $10^{-27}$ throughout the segment, by the same matrix and inverse bounds. In particular $v_g\ne0$. Differentiating the fixed-point equation gives $P_g v_g=v_g$. The relation $\ell f_0=0$ gives $pP_g=p$ and $pP_J=\ell b=1$. The trace of $P_g$ is within $10^{-8}$ of 1 and the determinant has magnitude below $10^{-8}$. The other two eigenvalues have both sum and product of magnitude below $10^{-8}$, hence both have modulus below 0.001. This proves simplicity of the section multiplier $+1$.

Differentiating the fixed-point equation twice and applying $p$ yields $pP_{gg}[v_g,v_g]=-J''\ne0$. Thus the unfolded fixed point has nonzero quadratic term and transverse current dependence. The simple multiplier has derivative $-J''/(pv_g)>0$ with respect to period, proving stability on the shorter-period side and instability on the longer one. Here the extra unit multiplier of the full autonomous flow is accounted for by the section.

### The two merging stationary points

The second section uses $u$ near 34.97367471 mV. The trace of the return derivative is within $10^{-6}$ of 0.578529 and both remaining characteristic coefficients have magnitude below $10^{-8}$. The cubic equation rules out $|\lambda|\ge0.6$ by dividing by $\lambda^2$ and taking absolute values. Thus this orbit is attracting. The endpoint tests and $|J''|\le24/R_T$ from the same Cauchy bound give $-0.03653<J'<-0.03651$ on the segment.

Set $q(T,t)=\partial_t w_v(T,t)$ in physical time from this section. For $|t|\le10^{-6}$ and the complex period disk we have $|q|\le20000$. Indeed the initial field has norm below 2, so the 2000 derivative bound keeps the complex point in the tube over that time, and $\|w\|_1\le6\exp(2000\cdot10^{-6})<7$. At $t=0$ the endpoint values of $q$ have signs minus and plus, with magnitudes between $3.2061\cdot10^{-51}$ and $3.2063\cdot10^{-51}$ up to $10^{-55}$ error. As for the fold secant, padding by $2\cdot10^{-55}/d+8\cdot20000d/R_T^2$ gives $0.3201<q_T(T,0)<0.3209$.

At both endpoints $|q_t(T,0)|<10^{-49}+10^{-52}$. Linear interpolation, with the second period derivative bounded by $8\cdot20000/(10^{-6}R_T^2)$ from Cauchy, gives $|q_t(T,0)|<3\cdot10^{-48}$ throughout. Around the seam `profiles` checks $-20<W_{ttt}<-6$ on each side for 0.01 ms in reference time, hence $-110<q_{tt}<-30$. There is a unique local maximum of $q$ there, at a smooth $t_c(T)$ with $|t_c|<10^{-45}$. Its value differs from $q(T,0)$ by less than $10^{-87}$ by Taylor's theorem. The derivative of that maximum is $q_T(T,t_c)$. Its change from $q_T(T,0)$ is below $4\cdot20000\cdot10^{-45}/(10^{-6}R_T)<0.0001$ by the mixed Cauchy bound. The maximum therefore crosses zero exactly once.

The signs at the edges are negative. Strict concavity now gives zero or two simple roots of $\dot W$ in the seam region according as the maximum is negative or positive. At equality, $\dot W=\ddot W=0$ and the tighter local profile test gives $-11.92<W_{ttt}<-11.90$. At this stationary inflection

$$
\partial_J\dot W=\frac{T q_T}{100J'}\in(-1.73,-1.70).
$$

This derivative is unchanged by any smooth shift of the phase origin because $\ddot W=0$ there. Increasing current decreases period, so the count of extrema drops from six to four.

### Resting equilibrium

For $6.260\le J\le6.266$, set the gates to $a/(a+b)$ at each voltage. `equilibrium` checks a positive voltage derivative at $u=3.882$ for the lowest current and a negative one at $u=3.886$ for the highest. The dependence on current is additive. Continuity gives a rest point inside. On that whole voltage interval the same series arithmetic with constant balls bounds the characteristic polynomial of the four-dimensional Jacobian using its arrow structure. For $\lambda^4+a\lambda^3+b\lambda^2+c\lambda+d$ the code checks positive coefficients, $ab-c>0$ and $c(ab-c)-a^2d>0$. The quartic Routh–Hurwitz test gives asymptotic stability. This supplies the local coexistence assertion.

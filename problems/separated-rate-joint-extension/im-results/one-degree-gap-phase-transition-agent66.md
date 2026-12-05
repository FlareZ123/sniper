# Eventual one-degree gap, exact hook test and Bernoulli weight transition

Agent66, 2026-12-05, issue #3821. Author-level mathematical companion; independent review and external priority pending. No new original-problem count. Extends [the unrestricted critical-window theorem](all-shape-critical-window-agent66.md), exact bb9de6bc1ac7430eee541d482a12d028bfadc619, using its uniform longest-column comparison and column phase envelope.

## 1. Statements

Use the notation of that theorem: T0=log((1-p)/p), T_*=max(T0,T_free), Lambda=A(T_*), R_*=sqrt(T_*^2+pi^2), theta=arg(-T_*+i pi), L=log(Lambda/R_*), B_*=1+Lambda T_*/R_*^2, Q_*=Lambda pi/R_*^2. In the nonstationary regime put a=B_*/Q_*>0 and
$$
M(\phi)=\sup_{u\ge0}e^{-B_*u}\cos(\phi-Q_*u).
$$
In the stationary regime put M=1. All limits below are for fixed p in (0,1) and real c tending to infinity.

**Theorem A (exact eventual gap).** For every sufficiently large c,
$$
D_{\rm all}(c,p)\in\{D_{\rm col}(c,p)-1,D_{\rm col}(c,p)\}.
\tag{1}
$$
If the strict improvement occurs, its first negative degree n has exactly one possible partition shape, the hook (2,1^(n-2)). Equivalently, writing d=D_col(c,p), one has the exact eventual decision rule
$$
D_{\rm all}=d-1\quad\Longleftrightarrow\quad
\exists T>T_0:\ e_1(c,T)e_{d-2}(c,T)-e_{d-1}(c,T)<0.
\tag{2}
$$
Otherwise D_all=d. Thus for sufficiently large real or integer shifts the unrestricted finite first degree is reduced to column detection and one explicit two-by-two determinant. This does not claim that the nonstationary gap occurs at integer shifts.

**Theorem B (strict weight regimes).** In the nonstationary regime define
$$
H_*=a(2\pi-\theta)-L.
$$
If H_*<0, eventual exact equality D_all=D_col holds. If H_*>0, infinitely many real c have D_all=D_col-1. The stationary regime has eventual exact equality as previously proved. There is a unique critical weight p_crit in (1/2,p_free), with p_free=1/(1+exp(T_free)), for which H_*=0. The conclusions, including the boundary argument of Section 7, give eventual equality for p>p_crit and arbitrarily large strict improvements for p<=p_crit. Numerically p_crit is approximately 0.6719693927 (diagnostic, not used in proof).

## 2. A strict two-step column amplitude inequality

For nonstationary a>0, the phase function can also be written
$$
M(\phi)=\sup_{t\ge0}e^{-at}\cos(\phi-t).
$$
For any h in [0,2pi), choosing t=h+t' yields
$$
M(\phi+h)\ge e^{-ah}M(\phi).
\tag{3}
$$
This inequality uses the positive maximum of the damped cosine and periodicity; no monotonicity of finite coefficients is assumed.

We show that, for the full range T_*>T_free, the strict inequality
$$
L>a(\pi-\theta)
\tag{4}
$$
always holds. Write gamma=pi-theta in (0,pi), x=cos gamma=T_*/R_*, s=sin gamma=pi/R_*, and q=e^{-L}. The root relation F(Lambda,T_*)=0 gives
$$
L=1+xq,\qquad a=(q+x)/s.
\tag{5}
$$
On the stationary-free boundary T_free, the positive solution u of -log(1-u)=2u gives L_free=u>3/4: the convex function -log(1-u)-2u is negative at 3/4 because log4<3/2, and tends to infinity at 1. For T>=T_free, L is at least L_free. Indeed as a function of x in this range, differentiating L=1+x exp(-L) gives dL/dx=q/L>0, and x increases with T. Hence throughout the relevant range L>3/4, q<1/2.

Multiply (4) by s and use (5); the required positive difference is
$$
s-\gamma x-q(\gamma-sx).
$$
For 0<gamma<pi, gamma-sx>0 (its derivative is 2 sin^2 gamma and its value at zero is zero). Moreover
$$
2(s-\gamma x)-(\gamma-sx)\ge0,
$$
since the left side has derivative 2 sin gamma (gamma-sin gamma)>=0 and vanishes at zero. With q<1/2 this proves strict positivity and (4).

Take h=2pi-2theta=2gamma in (3). For every phase,
$$
e^{2L}M(\phi-2\theta)\ge e^{2(L-a\gamma)}M(\phi)>M(\phi),
\tag{6}
$$
with a strict uniform multiplicative factor depending only on p. In the stationary case (6) is immediate with M=1 and e^{2L}>1.

## 3. Proof of the exact one-degree gap

Suppose along a sequence c tending to infinity that n=D_all<d=D_col. By the unrestricted critical-window theorem, n=d_0(c)+O(1). A negative shape at n has longest column length k=n-m with m>=1 bounded. Its positive-baseline comparison to the normalized column at k gives an optimized column value at k of at most o(1). Since k<d, every column at degree k is nonnegative, so that optimized value tends to zero. The column envelope therefore implies
$$
K e^{L(k-d_0)}M(\phi_k)=1+o(1),\qquad \phi_k=\pi c-(k+1)\theta.
\tag{7}
$$
At degree k+2 the envelope and (6) give optimized negative amplitude at least a fixed factor greater than 1, for all sufficiently large elements of the sequence. Hence d<=k+2. But n=k+m<d and m>=1. Necessarily m=1, n=k+1, d=k+2. This sequential contradiction proves the eventual assertion uniformly in c. A partition with exactly one box outside a column of length k is uniquely (2,1^(k-1)). Its Schur value is exactly e_1 e_k-e_(k+1) by dual Jacobi-Trudi. This proves (1)-(2), including the exact necessity of the hook test.

## 4. Eventual equality for H_*<0

In the nonstationary regime use (3) with h=2pi-theta. If H_*<0,
$$
e^L M(\phi-\theta)\ge e^{L-a(2\pi-\theta)}M(\phi)>M(\phi)
$$
uniformly. A hypothetical sequence of strict improvements has (7), so the column at k+1 is already strictly negative at some admissible tilt, contradiction to d=k+2. This proves equality for all sufficiently large c. The stationary regime is the same argument with M=1.

## 5. Infinite strict improvements for H_*>0

We find an open phase interval where a near-zero column can have every earlier column and its next column strictly positive, allowing the hook in (2) to beat it.

Write delta=arctan a in (0,pi/2). Maximizing the damped cosine gives the exact expression
$$
M(\phi)=\max\{\cos\phi,\ e^{-a((\phi-\delta)\bmod 2\pi)}\cos\delta\},
\tag{8}
$$
where the modulus is chosen in [0,2pi). This follows by the derivative test: the first positive stationary maximum has phase delta, and later positive maxima are exponentially smaller. The endpoint t=0 is the only other possible maximum. In particular M(delta)=cos delta. On a left neighborhood of delta, M(phi)=cos phi because the exponential candidate tends to e^{-2pi a}cos delta as phi approaches delta from below.

The relation (5) gives the identity
$$
\frac{\cos(\delta-\theta)}{\cos\delta}
=\cos\theta+a\sin\theta=q=e^{-L}.
\tag{9}
$$
If H_*>0, the damped candidate at phi=delta-theta is e^{-a(2pi-theta)}cos delta, strictly smaller than q cos delta. For phi slightly below delta the initial cosine ratio cos(phi-theta)/cos phi = cos theta+tan phi sin theta is strictly smaller than q by (9); the exponential candidate remains strictly smaller than q by continuity. Hence choose a fixed phase phi_0<delta, sufficiently close to delta and positive, such that
$$
e^L M(\phi_0-\theta)<M(\phi_0).
\tag{10}
$$

Every previous phase can be kept strictly below the threshold as well. At phi=delta,
$$
\frac{\cos(\delta+\theta)}{\cos\delta}
=\cos\theta-a\sin\theta=-2x-q<2<e^L.
$$
The exponential candidate ratio at delta+theta is e^{-a theta}<=1. Thus e^{-L}M(delta+theta)<M(delta). This persists for phi_0 sufficiently close to delta. From (6), the reverse two-step ratios obey
$$
e^{-2L}M(\phi+2\theta)\le e^{-2(L-a\gamma)}M(\phi),
$$
with factor strictly less than 1, uniformly in phi. Iterating this inequality and using the first-step earlier ratio gives
$$
\sup_{m\ge1}e^{-Lm}M(\phi_0+m\theta)<M(\phi_0).
\tag{11}
$$
The same strict margins persist in a neighborhood of phi_0. Also the next-next phase is strictly larger by (6).

Put s_0=-log(K M(phi_0))/L. For each sufficiently large integer k choose the unique large positive c_k with d_0(c_k)=k-s_0. Expanding d_0=Lambda c-log(c)/(2L) gives
$$
\pi c_k-(k+1)\theta
=(\pi/\Lambda-\theta)k+\frac{\pi}{2L\Lambda}\log k+C+o(1)
$$
for a constant C. As proved in the symmetric example of the preceding note, any sequence Ak+B log k modulo 2pi with B!=0 is dense: for irrational A/(2pi) use fixed dense rotation blocks with asymptotically negligible log variation, and for rational A/(2pi) use a residue class on which the unbounded log increases with increments tending to zero. Thus pass to integers k tending to infinity with phase approaching phi_0.

Consider the continuous attained minimum
$$
m_k(c)=\min_{T\ge T_0} e_k(c,T)/[(c^k/k!)g_T(k/c)].
$$
Continuity follows on the compact parameter interval e^{-T} in [0,e^{-T0}], including the endpoint zero where the ratio is 1. At c=c_k the limiting optimized amplitude is 1. Near c_k, for fixed small shift t, the limiting amplitude equals
$$
e^{-L\Lambda t}M(\phi_0+\pi t)/M(\phi_0).
$$
Since M(phi)=cos phi in a neighborhood of the chosen phi_0 and phi_0>0, its logarithmic derivative at t=0 is -L Lambda-pi tan phi_0<0. Hence for sufficiently small fixed positive t the amplitude is less than 1, and for negative t it is greater than 1. The uniform column envelope and continuity give roots c'_k=c_k+o(1) with m_k(c'_k)=0, by choosing brackets tending slowly to zero along a subsequence.

At these roots, the strict margins (10)-(11) show that every earlier column and the next column k+1 is strictly positive uniformly in normalized scale, while the column k+2 is negative at some admissible tilt by (6). For earlier degrees at unbounded distance from k, use the same fixed-gap and uniform exponential residue estimates from the critical-window proof; their normalized values tend to 1. The column at k is nonnegative at all tilts and has a zero at a finite T>=T0. Thus D_col=k+2. At this zero the hook (2,1^(k-1)) has value e_1 e_k-e_(k+1)=-e_(k+1)<0. If the zero is at T0, continuity gives negativity at a nearby admissible tilt. By (1), D_all=k+1. This gives infinitely many real shifts and proves the strict regime.

## 6. Unique critical weight

The threshold function is H(gamma)=a(pi+gamma)-L, with x=cos gamma, s=sin gamma, q=exp(-L), and (5). As T ranges from T_free to infinity, gamma decreases from gamma_free in (pi/2,pi) to zero. At gamma_free, a=0, so H<0; at gamma=pi/2, L=1 and a=e^{-1}, so H=3pi/(2e)-1>0 (pi>3, e<3). As gamma tends to zero, H tends to infinity. We show that every zero has strictly negative gamma derivative, which implies exactly one zero by continuity.

Differentiation of (5) gives L_gamma=-q s/L and
$$
a_\gamma=-L/s^2+q^2/L.
$$
At a zero write t=pi+gamma and a=L/t. Then
$$
H_\gamma=-tL/s^2+tq^2/L+L/t+q s/L.
$$
Throughout the interval L>3/4, q<1/2, L=1+xq<3/2, and t>pi>3. The first two terms are at most -3t/4+t/3=-5t/12<-5/4; the last two are less than 1/2+2/3=7/6. Thus H_gamma<0 at every zero. A continuous differentiable function all of whose zeros have strictly negative derivative cannot cross back upwards, so the opposite endpoint signs yield exactly one zero gamma_crit in (pi/2,gamma_free). Put
$$
T_{\rm crit}=\pi\cot\gamma_{\rm crit},\qquad
p_{\rm crit}=1/(1+e^{T_{\rm crit}}).
$$
Then T_free<T_crit<0, p_crit in (1/2,p_free). For T0>T_crit, H_*>0 and strict improvements occur infinitely often; for T0<T_crit the nonstationary H_*<0 case or the stationary case gives eventual equality. At the boundary weight the leading phase inequalities alone are inconclusive; the finite-size analysis in Section 7 settles it.

## 7. Boundary weight: logarithmic finite-size drift gives strict improvement

Assume now H_*=0, so T0=T_*>T_free, a>0, and a(2pi-theta)=L. At phase delta=arctan a, (9) makes the next-column leading amplitude exactly equal to the current one. The order (log c)/c change in the effective saddle parameter separates the two. We prove that arbitrarily large real shifts still have D_all=D_col-1 at this boundary.

### 7.1 A refined column envelope with error O(1/c)

For k=d_0(c)+O(1), define alpha=k/c and keep the boundary tilt T0 fixed. Put R=R_*, theta=theta_*, and
$
L_\alpha=\log(\alpha/R),\quad
a_\alpha=\frac{R^2}{\alpha\pi}+\frac{T_0}{\pi},\quad
\delta_\alpha=\arctan a_\alpha,\quad
A_k=\frac{2(1+e^{-T_0})k!c^{-k}e^{-cT_0}R^{-k-1}}
{g_{T_0}(\alpha)},\quad \phi_k=\pi c-(k+1)\theta.
$
Write M_b for the function M with damping parameter b. Uniformly for bounded critical-window offsets,
$
m_k(c):=\min_{T\ge T_0}\frac{e_k(c,T)}{(c^k/k!)g_T(k/c)}
=1-A_k M_{a_\alpha}(\phi_k)+O(c^{-1}).
\tag{12}
$
This strengthens the earlier o(1) envelope, by allowing the damping to depend on the exact saddle alpha instead of Lambda. To see it, the analytic coefficient interpolation of the unrestricted leading-order note, as used in the critical-window proof, gives saddle-normalized positive surrogate 1+O(1/c), all nonnearest residues exponentially small, and the exact nearest-pair residue. For T=T0+u/c with u bounded, the ratio of its normalized absolute amplitude to A_k is
$
\exp[-(1+\alpha T_0/R^2)u](1+O(c^{-1})),
$
and its phase is phi_k-alpha pi u/R^2+O(1/c). These follow by Taylor expanding the exact logarithm of the amplitude, whose T-dependent terms are log(1+e^-T)-cT-(k+1)log R(T)-log g_T(alpha), and expanding the pole angle. The factorial term is independent of T. In the fixed neighborhood of T0 the boundary derivative is bounded negatively away from zero, so amplitudes relative to A_k are bounded by a constant times exp(-B_*u/2). Outside the neighborhood they are exponentially small. A_k stays bounded positively above and below in a bounded window, and the phase maximum M_b is uniformly bounded below for b in a fixed compact neighborhood of a>0. Thus one may restrict the maximization to a fixed bounded u interval: the tails have a fixed gap below the maximum, even with the O(1/c) surrogate error. This gives (12), including uniformity in phase. Also M_b is Lipschitz in b there, uniformly in phase, by the bound on sup_{t>=0} t exp(-b_min t).

At an exact zero m_k(c)=0, equation (12) implies A_k M_{a_\alpha}(\phi_k)=1+O(1/c). The exact factorial ratio gives
$
A_{k+1}/A_k=\frac{k+1}{cR}\frac{g_{T_0}(\alpha)}{g_{T_0}(\alpha+1/c)}
=e^{L_\alpha}(1+O(c^{-1})).
$
The damping changes only by O(1/c), so the next minimum is
$
m_{k+1}(c)=
1-e^{L_\alpha}\frac{M_{a_\alpha}(\phi_k-\theta)}
{M_{a_\alpha}(\phi_k)}+O(c^{-1}).
\tag{13}
$

The effective threshold drift is
$
H_\alpha=a_\alpha(2\pi-\theta)-L_\alpha.
$
It is zero at alpha=Lambda and has derivative
$
\frac{dH_\alpha}{d\alpha}
=-\frac{(2\pi-\theta)R^2}{\pi\alpha^2}-\frac1\alpha<0.
$
Since alpha=Lambda-log(c)/(2Lc)+O(1/c), we have H_alpha bounded positively above and below by constants times log(c)/c for large c.

Now suppose the exact zero has phase phi_k=delta_alpha-epsilon modulo 2pi, with epsilon positive and bounded above and below by constants times c^-1/2. Formula (8) gives M_{a_alpha}(phi_k)=cos(phi_k) on this left neighborhood, uniformly as a_alpha tends to a. The initial cosine candidate in the ratio in (13) obeys
$
e^{L_\alpha}\frac{\cos(\phi_k-\theta)}{\cos\phi_k}
=e^{L_\alpha}(\cos\theta+\tan\phi_k\sin\theta)
\le 1-C_1\epsilon.
$
Here cos theta+a_alpha sin theta=R/alpha=e^-L_alpha exactly, and the tangent derivative is positive. The other, damped, candidate ratio is
$
e^{L_\alpha-a_\alpha(2\pi-\theta-\epsilon)}
\frac{\cos\delta_\alpha}{\cos(\delta_\alpha-\epsilon)}
=\exp[-H_\alpha+O(\epsilon^2)],
$
by Taylor expansion of log cos at delta_alpha, where tan delta_alpha=a_alpha cancels the linear term. Since epsilon^2=O(1/c)=o(H_alpha), and epsilon is much larger than H_alpha, both candidate ratios are at most 1-C_2 log(c)/c. Equation (13) therefore gives m_{k+1}(c)>0. This quantitative margin is larger than the O(1/c) saddle error.

### 7.2 Constructing exact zeros with the required one-sided phase

Set s_0=-log(K cos delta)/L and choose c_k by d_0(c_k)=k-s_0. Expanding this identity with one further error bound gives
$
\pi c_k-(k+1)\theta
=A k+B\log k+C+O((\log k)/k),\quad
A=\pi/\Lambda-\theta,\quad B=\pi/(2L\Lambda)>0.
\tag{14}
$
We need quantitative one-sided density, not merely density modulo 2pi: there are infinitely many k for which the phase in (14) equals delta-epsilon_k modulo 2pi, with epsilon_k positive and bounded above and below by constants times k^-1/2.

Here is an elementary proof. If A/(2pi) is irrational, let P/Q be its infinitely many continued-fraction convergents, with coprime P,Q and error less than 1/Q^2. In the block k=Q^2+j, 0<=j<Q, the linear phases A j are within 2pi/Q of the equally spaced rotation grid 2pi P j/Q modulo 2pi. The variation of B log k from B log(Q^2) is at most B/Q, and the error in (14) is uniformly o(1/Q). Thus any target phase is achieved to within C_0/Q by some k in this block, with a fixed C_0. Target delta-D/Q for a fixed D>2C_0. This ensures the actual phase lies below delta with positive difference between (D-C_0)/Q and (D+C_0)/Q, as required since k is comparable to Q^2. If A/(2pi) is rational, restrict k to a residue class on which Ak modulo 2pi is constant. The remaining continuous function B log x+C increases without bound. At each large real crossing of delta modulo 2pi choose an integer of the residue class lying a fixed positive multiple of sqrt(x) before the crossing, to within one class spacing. The phase difference is asymptotic to a positive constant times x^-1/2 by Taylor expansion of log, while the error in (14) is o(x^-1/2). This proves the claimed one-sided subsequence in both cases without an irrationality hypothesis on the actual constants.

Pass to this subsequence, writing epsilon_k for the nominal phase offset. Since c_k is comparable to k, epsilon_k is also comparable to c_k^-1/2. We now tune c by an amount of order epsilon_k to get an exact zero while preserving a comparable one-sided phase. For c=c_k+t with t=O(epsilon_k), Stirling and Taylor expansion of F at (Lambda,T0) give the boundary amplitude
$
A_k=K e^{L(k-d_0(c))}\bigl(1+O((\log c)^2/c)\bigr).
$
Indeed cF(alpha,T0)=L(k-Lambda c)+O((log c)^2/c), and the smooth Stirling prefactor K(alpha,T0) differs from K by O(log c/c). Also a_alpha-a=O(log c/c), and delta_alpha-delta=O(log c/c)=o(epsilon_k). In the part of this t interval where the phase remains below delta by a fixed positive fraction of epsilon_k, M_{a_alpha}(phi)=cos phi. The logarithm of the optimized residue amplitude is therefore
$
\log(A_k M_{a_\alpha}(\phi_k))
=a\epsilon_k-(L\Lambda+\pi a)t+o(\epsilon_k),
\tag{15}
$
using d_0(c_k+t)-d_0(c_k)=Lambda t+O(t/c_k), the exact phase increment pi t, and the Taylor expansion of log cos near delta. All errors, including the O(1/c) in (12), are o(epsilon_k).

Choose a fixed small xi>0 with
$
0<\frac{a}{L\Lambda+\pi a}-\xi
<\frac{a}{L\Lambda+\pi a}+\xi<1/\pi.
$
At t=(a/(L Lambda+pi a)-xi)epsilon_k and t=(a/(L Lambda+pi a)+xi)epsilon_k, the phases remain below delta by comparable positive offsets; by (12),(15) the optimized column minima have opposite signs. Continuity of m_k gives an exact zero at an intermediate c'_k. At that c'_k the phase is below delta, hence below delta_alpha, by a positive amount comparable to c^-1/2. Thus the hypothesis of Section 7.1 holds and the column k+1 is strictly positive uniformly in tilt, with a normalized margin of order log(c)/c.

At delta the previous-column strict margins proved in Section 5 still hold, as does the strict two-step future margin (6); neither used H_*>0 for those inequalities. They persist as the tuned phase tends to delta. As before all more distant earlier columns are positive by the uniform residue estimates. Hence D_col=k+2, and at the exact column zero the hook (2,1^(k-1)) is strictly negative since e_(k+1)>0. A boundary zero is handled by continuity to admissible T>T0. The universal gap theorem gives D_all=k+1. This proves infinitely many strict improvements also at p=p_crit.

## 8. Scope

This is an exact eventual reduction of the unrestricted finite degree to a single hook test, not only an asymptotic scale. It completely bounds the possible degree improvement by one for every fixed p and classifies a unique weight transition for real shifts: eventual equality for p>p_crit, and infinitely many strict one-degree improvements for p<=p_crit. The critical weight itself is settled by the logarithmic finite-size drift and quantitative one-sided phase approximation. The strict-improvement constructions do not establish infinitely many integer shifts. An effective uniform cutoff, integer-shift recurrence, and other Jack fields remain open. Independent reviews and external priority remain pending.

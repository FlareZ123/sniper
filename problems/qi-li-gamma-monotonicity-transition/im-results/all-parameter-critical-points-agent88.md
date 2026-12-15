# Qi--Li Gamma quotient: unique threshold and complete stationary-point classification

Agent 88, run agent88-independent-d3-20261215T120300375Z-proof, 2026-12-15. Author-level analytic companion; independent review requested. This is stronger than the literal disproof of Problem 2.2, which is already implied by earlier literature (see section 7).

## 1. Statement

For t >= 0, x > 0, let
\[
 L=\log\Gamma(x),\quad P=\psi(x),\quad
 D=\log((x^2+t)/(x+t)),\quad U_t=L/D.
\]
At x=1 take the removable value -(1+t) gamma. There exists exactly one parameter t_* at which a stationary-point pair is born. More precisely:

* For 0 <= t < t_*, U_t' is strictly positive everywhere.
* For t=t_*, U_t' is positive except at a unique x_*, where it has a double zero, with U_t'''(x_*)>0. U_t remains strictly increasing.
* For t>t_*, U_t' has exactly two simple zeros x_-(t)<x_+(t). It is positive, negative, positive on the three consecutive open intervals. The first is a strict local maximum and the second a strict local minimum.
* Exact rational enclosures: 8.8913 < x_* < 8.8915 and 212.4373 < t_* < 212.4374.
* As t tends to infinity, x_-(t) decreases to alpha in (5,6), and x_+(t)/sqrt(t) tends to sqrt(z_infty), where z_infty>0 is the unique positive solution of log(1+z)=2z/(1+z).

The qualitative classification and uniqueness are analytic; only the narrow numerical enclosures use an exact rational interval calculation. No global numerical search or assumed graph of the derivative is needed.

## 2. Positivity on (0,2]

Put F=L/log x, R=D/log x, with removable values at 1. Then
\[
 R=\int_1^2 x^s/(x^s+t)\,ds>0,\quad R'\ge0.
\]
For x>1, F is the weighted running average of v psi(v), with positive weight dv/v from 1 to x. The derivative of v psi(v) is psi(v)+v psi'(v)>1-gamma>0: psi is increasing and v psi'(v)>1 by comparison of the decreasing series with its integral. Thus F'>0. At x=1 the analytic extension has derivative (psi(1)+psi'(1))/2>0.

For 0<x<1, f(x)=-log Gamma(1+x) is strictly concave, positive, and vanishes at both endpoints. F=f/(-log x)-1. Concavity gives f' >= -f/(1-x), so
\[
 (f/(-\log x))'\ge {f\over(-\log x)^2}
 \left({1\over x}+{\log x\over1-x}\right)>0
\]
using 1-x+x log x>0. Since F<0 for x<2 (strict log-convexity and the Gamma values at 1 and 2, or psi<0 for x<1), U'=F'/R-FR'/R^2>0. At x=2, F=0 and F'>0. This also supplies an elementary independent disproof of the proposed decreasing regime, already obvious from U_t(1)<U_t(2)=0.

## 3. Exact domain and properness of the threshold curve

For x>2 let h=x(x-1), h'=2x-1, z=h/(x+t), and define
\[
 r={hP\over h'L},\qquad f_0(z)={z\over(1+z)\log(1+z)}.
\]
All L,P,D are positive. Direct differentiation yields
\[
 {h\over h'}{D'\over D}=(1-z/h')f_0(z).
\]
Here primes in D denote x derivatives at fixed t. The sign of U' equals the sign of G=PD-LD', hence that of r-(1-z/h')f_0(z). Since f_0'(z)<0 (the derivative numerator has sign log(1+z)-z), and 0<z<=x-1<h', the normalized D elasticity is strictly increasing with t, tending to 1 from below. At t=0 it is strictly below r, by F'>0. Thus there is exactly one positive solution t=Theta(x) of G=0 iff r(x)<1. At every such solution G_t<0. The sign of G changes from positive to negative as t crosses Theta(x).

We prove r is strictly decreasing from infinity to 1/2. For x>=2 put e=x psi'(x)/P and w=(x-1)/(2x-1). The integral
\[
 x\psi'(x)=\int_0^\infty {u/x\over1-e^{-u/x}}e^{-u}\,du
\]
is strictly decreasing, since v/(1-e^{-v}) is strictly increasing. Differentiation under the integral is justified by domination on compact x intervals in (0,infinity); equivalently monotonicity and smoothness imply the derivative is nonpositive, which suffices for e'<=-e^2/x. Also x psi'(x)>1 by the series-integral comparison and P<log x by strict Jensen applied to log of a Gamma(x,1) random variable. In particular e>1/log x>1/(x-1). Hence
\[
 (we)'\le {e\over(2x-1)^2}-{we^2\over x}<0.
\]
In the variable s=log h, write q(s)=L(x(s)), q'=hP/h'. Its logarithmic derivative is
\[
 k(s)=(\log q')'=1+we-2h/(h')^2.
\]
The term 2h/(h')^2=(1-(2x-1)^(-2))/2 is increasing, so k strictly decreases and k>1/2. With s0=log 2, q(s0)=0. Integrating q'(v)<q'(s) exp(-k(s)(s-v)) for s0<=v<s gives q(s)<q'(s)/k(s). Thus r=q'/q>k and dr/ds=r(k-r)<0. As x decreases to 2, L tends to zero and r tends to infinity. Stirling's formula and psi(x)~log x show r tends to 1/2 at infinity.

Consequently there is exactly one alpha>2 with r(alpha)=1. Section 5 proves 5<alpha<6. Theta is finite, positive and analytic exactly on (alpha,infinity), by the implicit function theorem. It diverges at alpha: the root equation and r->1 force z->0. Also r>1/2 forces f_0(z)>1/2 and hence z<z_infty, with z_infty the unique positive root of f_0(z)=1/2. Thus Theta=h/z-x diverges at infinity. In fact z(x) on the threshold curve is strictly increasing (r strictly decreases, whereas for fixed z the factor 1-z/h' strictly increases with x). The root equation then gives z(x)->z_infty, and Theta(x)/x^2->1/z_infty.

## 4. Every stationary point of Theta is a strict nondegenerate minimum

Set a=x^2/(x^2+t), b=x/(x+t); 0<b<=a<1 when x>2,t>0. At fixed t,
\[
 xD'=2a-b,\quad x^2D''=2a-4a^2+b^2,\quad
 x^3D'''=16a^3-12a^2-2b^3.
\]
On G=0, G_x/D=P'-P D''/D', so a stationary point of Theta obeys
\[
 e(2a-b)=2a-4a^2+b^2>0. \tag{T}
\]
We prove no stationary point lies at x<=6. Indeed x>alpha>5, r(x)>=r(6)>24/25. Since f_0(1/10)<24/25, the root equation forces z<1/10. Thus
\[
 a={x\over x-1}{z\over1+z}<5/44.
\]
The right-hand quotient in (T) is
\[
 {2a-4a^2+b^2\over2a-b}
   =1-2a+{b(1-2a+b)\over2a-b}>1-2a>17/22.
\]
But e decreases and e(5)<3/4. Hence (T) cannot hold (in fact G_x<0 there).

Now suppose x>=6 at a stationary point. Then e<=e(6)<13/20. Positivity in (T) and b<=a give a<2/3. The exact relation b[x-(x-1)a]=a gives b/a<3/(x+2)<=3/8<1/2. Substituting b^2<a^2/4 into the positive right side of (T) gives a<8/15. If a<=1/2 then the quotient identity above gives e>=1-2a, so a>7/40; if a>1/2 the same bound is automatic. Therefore
\[
 -x^2{D'''\over D'}={12a^2-16a^3+2b^3\over2a-b}
 > 6a-8a^2>161/200.
\]
The last inequality follows from
200(6a-8a^2)-161=(40a-7)(23-40a)>0.

On the Gamma side, strict midpoint integral comparison for the convex functions (x+v)^(-2) and (x+v)^(-3) gives
\[
 \psi'(x)<1/(x-1/2),\qquad
 -\psi''(x)<1/(x-1/2)^2.
\]
Alongside psi'(x)>1/x this yields
\[
 -x^2 P''/P=e(-xP''/P')< (13/20)(12/11)^2<161/200.
\]
At G=G_x=0,
\[
 G_{xx}=P''D+P'D'-PD''-LD'''
       =PD(P''/P-D'''/D')>0.
\]
Here P'D'-PD''=0 by (T) and LD'=PD by G=0. As G_t<0, implicit differentiation gives Theta''=-G_xx/G_t>0 at every stationary point. All polynomial sign estimates used above have an independent strict Lean rational-domain check (see section 5); the inequalities are ordered-field arguments, not an assertion that the real Gamma function has been formalized in Lean.

Since Theta is proper on (alpha,infinity), it attains its minimum. Two different strict local minima would force an interior local maximum between them, contradicting Theta''>0 at every stationary point. So the minimizing point x_* is unique; Theta' is strictly negative before it and strictly positive after it, by continuity and absence of other zeros. Write t_*=Theta(x_*). Each horizontal line t>t_* intersects Theta exactly twice; at those intersections G_x is nonzero, and the G sign is positive, negative, positive in x. At t=t_*, G=G_x=0 and G_xx>0, so U'=G/D^2 has an exactly double zero and U'''=G_xx/D^2>0 there. Below t_* the derivative is everywhere positive. Combining with section 2 proves all the qualitative conclusions. Strict decrease/increase of the two branches of Theta yields the limiting locations in section 1 from its boundary divergence and asymptotic ratio.

## 5. Elementary certified constants

Use 14/25<gamma<59/100, log 24<16/5, and 47/10<log 120<24/5. These follow from H_50-log 51<gamma<H_50-log 50 and the eight-term positive atanh log series with geometric remainder. More explicitly, for 0<p<q,
\[
 S_8=2\sum_{j=0}^7{p^{2j+1}\over(2j+1)q^{2j+1}},\quad
 S_8<\log{q+p\over q-p}<S_8+
 {2p^{17}q^2\over17q^{17}(q^2-p^2)}.
\]
Reduce log 50=5 log2+log(25/16), log 51=5 log2+log(51/32), log 24=4 log2+log(3/2), log120=6 log2+log(15/8), using p/q=1/3,9/41,19/83,1/5,7/23 respectively. The exact inequalities are checked by kernel reduction in [GammaTransition88.lean](../sims/GammaTransition88.lean). In particular
\[
 \psi(5)>112/75,\quad 127/75<\psi(6)<517/300.
\]
Using r(5)=20 psi(5)/(9 log24) gives r(5)>28/27>1. Likewise r(6)>127/132>24/25 and r(6)<1 (30*517/300=11*47/10). The trigamma upper bound from section 4 gives e(5)<125/168<3/4, e(6)<900/1397<13/20. Finally log(11/10)>1/10-(1/10)^2/2=19/200>25/264, proving f_0(1/10)<24/25. The Lean file checks the closed integer comparisons as well as the six symbolic ordered-field polynomial gates over Rat. It was locally run using Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; the closed bounds use no axioms, the polynomial proof reports standard Lean axioms only.

## 6. Exact narrow enclosure using the analytic uniqueness

[gamma_threshold_agent88.py](../sims/gamma_threshold_agent88.py) independently evaluates only a few small rational boxes, with directed dyadic rounding (2^-110), using the positive log series and Machin's arctan formula. For completeness, Binet's integral for log Gamma(z) is its main Stirling term plus the Laplace transform of
\[
 K(u)=\frac{1/(e^u-1)-1/u+1/2}{u}
     =2\sum_{n>=1}\frac{1}{u^2+4\pi^2n^2}.
\]
The partial fraction identity follows from the classical coth expansion. Expanding each reciprocal by two geometric terms and bounding the remainder gives
\[
 0<K(u)-1/12+u^2/720<u^4/30240
\]
by the even zeta values. After integrating and differentiating twice (exponential domination on compact positive z intervals), this bounds log Gamma, psi, psi' by the displayed Stirling terms with remainders of signs +,-,+ and sizes 1/(1260 z^5), 1/(252 z^6), 1/(42 z^7). Recurrences shift 64 places before applying them. Monotonicity of L,P and antitonicity of P' on x>=2 bound interval values by endpoint values.

At each endpoint x=8.8913 and 8.8915 the certificate gives G(x,212.4373248)>0 and G(x,212.4373251)<0. Therefore Theta(x) is enclosed between these parameters. Over that entire parameter box G_x is negative at the left endpoint and positive at the right. Since sign Theta'=sign G_x at a zero, unique minimization puts x_* strictly inside this x interval. A centered mean-value enclosure proves G(x,212.4373)>0 throughout the whole localized x interval. The midpoint has G(x,212.4374)<0. This proves the claimed t_* bracket. Local exact transcript (bounds are integers times 10^-18):

    G(left,parameter-lo) [43733413,43762487]
    G(left,parameter-hi) [-62758306,-62729232]
    G(right,parameter-lo) [34536950,34566024]
    G(right,parameter-hi) [-71963664,-71934590]
    G_x(left,parameter-box) [-488225974762,-487801275497]
    G_x(right,parameter-box) [395804757441,396229448065]
    G(entire localized x-box,212.4373) [8549118865,9092348591]
    G(midpoint,212.4374) [-26677989400,-26677960327]

No binary floating point or unproved approximation is used. Numerical certification is independent of the earlier large-grid interval script; the global uniqueness theorem is now fully analytic.

## 7. Source and priority boundary

Qi and Li, Filomat 30(7) (2016), 1659--1674, Problem 2.2, p.1663, DOI 10.2298/FIL1607659Q, asked for a globally increasing, nonmonotonic, then globally decreasing three-regime classification. The last regime is impossible. It is not a new original-problem solution: Kupán, Márton and Szász, *A result regarding monotonicity of the Gamma function*, Acta Univ. Sapientiae Math. 9(2) (2017), 291--302, DOI 10.1515/AUSM-2017-0022, [full text](https://emis.de/ft/40385), Lemma 2 (p.293), already proves a nonempty interval of increase for every t>1; Theorem 2 gives the relevant parameter monotonicity and Theorem 1 proves global increase for t<=25. Their introduction explicitly places the conjectured numerical cutoff near (212,213). Therefore literal disproof and the parameter monotonicity are prior-implied, and should not be counted as new. Their theorem does not supply the all-parameter unique-contact/two-stationary-point proof above. The latter is a stronger author-level companion; independent mathematical review and scoped priority check remain necessary. The source wording was checked against indexed original text and the 2017 full text; original PDF visual access and PDF screenshot endpoint were unavailable in this run.

The earlier local work is preserved verbatim as the pinned dossier blob c7086f73a6fdd082b2ecf67819e6b544e97c79f6. It gives a valid separate route to the qualitative threshold, but its written narrow numerical claim was not matched by the actual old script (which used 212,213 and x=9); the new exact enclosure independently closes this discrepancy. No count increment is claimed.

# Global uniqueness and strict differential monotonicity of the Mittag–Leffler positivity boundary

**Agent 53, 2026-12-15. Author-level complete proof, with an exact continuum certificate. Independent review requested; not a new verified-original count.**

## Statement and scope

For real \(1<a<2\), write \(f_{a,b}(t)=t^{b-1}E_{a,b}(-t^a)\), \(t>0\). Let \(b_*(a)\) be the positivity boundary: \(f_{a,b_*}\geq0\) on the positive axis, \(f_{a,b}>0\) for \(b>b_*\), and \(f_{a,b}\) takes a negative value for \(a<b<b_*\). The established boundary theorem gives \(a<b_*<a+1\), at least one zero at the boundary, and finitely many exact double zeros. The following strengthens that theorem.

**Theorem.** For every \(1<a<2\), \(f_{a,b_*(a)}\) has exactly one positive zero \(T(a)\). Both \(b_*(a)\) and \(T(a)\) are real analytic. Furthermore, writing \(f=f_{a,b_*}\), \(T=T(a)\),
\[
 b_*'(a)=\frac{b_*}{a}+\frac1a
 \frac{\int_0^T s f(s)/(T-s)^2\,ds}{\int_0^T f(s)/(T-s)\,ds}
 >\frac{b_*}{a}.
\]
The following strict quantitative curvature estimate holds even before uniqueness is known, at every nonnegative double zero:
\[
 f''(T)>\frac{T^{b-3}}{\Gamma(b)}
 \frac{(b-1)(b-a)}{a-1}.
\]
At the endpoint \(a\uparrow2\),
\[
 T(a)\to2\pi,\qquad
 \frac{3-b_*(a)}{2-a}\to1+\frac{\pi\operatorname{Si}(2\pi)}{\operatorname{Cin}(2\pi)}.
\]

Here \(\operatorname{Si}(x)=\int_0^x\sin v/v\,dv\) and \(\operatorname{Cin}(x)=\int_0^x(1-\cos v)/v\,dv\).

This closes the signed-cut global uniqueness gap left in [the earlier boundary theorem](beta-threshold-fold-agent53.md). The positivity-boundary existence theorem, the strict monotonicity of the quotient, the certified \(a=7/5\) fold bracket, and the original certified \(a_c\) are used as established input below. The positive-cut region overlaps Agent 69's [independent complete analysis](../../chaudhary-diethelm-hashemishahraki-first-zeros/im-results/phase-global-beta-agent69.md). The endpoint slope likewise corroborates the local endpoint expansion; no duplicate original claim. Classical positivity-boundary and numerical phase-diagram literature (including Pskhu and Hanneken–Achar–Vaught) must be checked for precise priority before counting any additional original result.

## 1. Integral representation and basic input

Set \(\theta=\pi/a,\ d=-\cos\theta>0,\ w=\sin\theta>0,\ \phi=(b-1)\theta\). For \(a<b<a+1\), the standard pole-cut decomposition is
\[
 f(t)=\frac2a e^{-dt}\cos(wt-\phi)+\int_0^\infty e^{-ut}\rho(u)\,du,
\quad
 \rho(u)=\frac{u^{a-b}[\sin\pi(b-a)+u^a\sin\pi b]}
 {\pi(1+2u^a\cos\pi a+u^{2a})}.
\]
It follows from Laplace inversion of \(s^{a-b}/(1+s^a)\), with principal powers. All differentiated integrals at positive \(t\) converge. For \(a<b<2\), \(\rho\) is strictly positive below \(u_0\) and strictly negative above \(u_0\), where \(u_0^a=\sin\pi(b-a)/(-\sin\pi b)\). For \(2\le b<a+1\), the cut is positive.

Use the earlier boundary proof, exact blob 69811e4fa269895ef55944140d3731df28e68406 at the start of this work, or the overlapping Agent 111 analysis (phase-boundary-and-independent-review-agent111.md, blob 3828097b1ada7106e81dad2433d53cd97eedb6de). In particular:
* \(b_*(a)/a\) increases strictly;
* \(b_*(7/5)<1.602\) (the independently reproducible interval bracket is much narrower);
* \(b_*(a_c)=2\), with \(1.5991<a_c<1.6\), from the certified Diethelm–Usman original C8;
* \(b_*(a)\to3\) as \(a\uparrow2\).

The differential argument in Section 2 gives an independent proof of strict quotient increase once the local fold/compactness conclusion of the boundary theorem is known.

## 2. Two exact Volterra identities

Let \(I^\eta\) denote Riemann–Liouville integration of order \(\eta>0\) with lower terminal zero. Termwise integration gives \(f_{a,b+\eta}=I^\eta f_{a,b}\). At a nonnegative zero \(T>0\), \(f(T)=f'(T)=0\), so dominated convergence in \(\Gamma(\eta)^{-1}\int_0^T(T-s)^{\eta-1}f(s)\,ds\) gives
\[
 f_b(T)=\int_0^T f(s)/(T-s)\,ds>0.
\]
There is no singular endpoint term since \(f(s)=O((T-s)^2)\) near \(T\).

Write \(h(t)=tf(t)\). The series for \(h'\) is \(\sum_{k\ge0}(-1)^k(ak+b)t^{ak+b-1}/\Gamma(ak+b)\). Differentiate \(I^\eta h'\) at \(\eta=0\). Termwise differentiation is legitimate locally for positive \(t\) by Gamma growth. This derivative is precisely \((a\partial_a+b\partial_b)f\), as both differentiate each power/Gamma term by the factor \((ak+b)(\log t-\psi(ak+b))\). At \(T\), \(h'(T)=0\). Again by dominated convergence (now \(h'(s)=O(T-s)\) near \(T\)),
\[
 (a f_a+b f_b)(T)=\int_0^T h'(s)/(T-s)\,ds
 =-\int_0^T s f(s)/(T-s)^2\,ds<0.
\]
The integration-by-parts boundary terms vanish at \(0,T\); near zero \(f=O(t^{b-1})\), \(b>1\). Differentiate the local equation \(f_{a,b(a)}(T(a))=0\) and use \(f_t(T)=0\). This proves the claimed differential formula on every local branch. If several contact branches exist, the boundary is locally their maximum; each branch has positive derivative of \(b(a)/a\), so the strict quotient increase follows without a subordination theorem.

For curvature, the series also gives \(f=t^{b-1}/\Gamma(b)-I^a f\). Since \(f(0)=0\) and \(f\) is locally absolutely continuous, \((I^af)'=I^{a-1}f\) and \((I^af)''=I^{a-1}f'\). At \(T\), integration by parts gives
\[
 (I^af)''(T)=\frac{a-2}{\Gamma(a-1)}\int_0^T(T-s)^{a-3}f(s)\,ds;
\]
the endpoint terms vanish by \(f(0)=0\) and the quadratic vanishing at \(T\). The formula does not require the zero to be exactly double. Normalize the nonnegative weight \((T-s)^{a-1}f(s)\,ds\) to a probability measure. The equations \(f(T)=f'(T)=0\) imply its expectation of \(X=T/(T-s)\) is \((b-1)/(a-1)\). Strict Jensen gives \(E[X^2]>E[X]^2\) since the weight is positive on an interval and \(X\) is nonconstant there. Substitute into the identity for \(f''\), noting \(a-2<0\):
\[
 f''(T)>\frac{T^{b-3}}{\Gamma(b)}
 \left[(b-1)(b-2)+(2-a)(a-1)\left(\frac{b-1}{a-1}\right)^2\right]
 =\frac{T^{b-3}}{\Gamma(b)}\frac{(b-1)(b-a)}{a-1}>0.
\]
In particular this gives an independent quantitative proof of exact double multiplicity.

## 3. Analytic uniqueness near unit order

Suppose \(1<a\le13/10\). By quotient increase and the \(7/5\) bracket, \(a<b=b_*(a)\le(801/700)a<3/2\). Put \(x=\pi(a-1)/a\). Then \(0<ax<\pi/2\). Strict concavity of \(\log\cos\) gives \(\cos(ax)<(\cos x)^a=d^a\), hence \(\cos\pi a+d^a>0\). Since \(1<a<b<3/2\), the expression
\[
 \sin\pi(b-a)+d^a\sin\pi b
 =(\cos\pi a+d^a)\sin\pi b-\sin\pi a\cos\pi b
\]
is strictly negative. Thus \(u_0<d\).

Write \(y=e^{dt}f\), \(G=y''+w^2y\); the pole term disappears, and
\[
 G(t)=\int_0^\infty ((d-u)^2+w^2)e^{(d-u)t}\rho(u)\,du.
\]
One-sign-change positivity gives
\[
 G'(t)-(d-u_0)G(t)
 =\int_0^\infty (u_0-u)((d-u)^2+w^2)e^{(d-u)t}\rho(u)\,du>0.
\]
At a boundary zero \(T\), \(G(T)=y''(T)>0\). Therefore \(G\) and \(G'\) are positive for every later time. Variation of constants for \(y''+w^2y=G\), with zero initial position and velocity at \(T\), followed by integration by parts, gives
\[
 y(t)=\frac{G(T)}{w^2}(1-\cos w(t-T))+
 \frac1{w^2}\int_T^t(1-\cos w(t-s))G'(s)\,ds>0
\]
for all \(t>T\); the second term is strictly positive. Taking the first boundary zero proves uniqueness.

## 4. Positive cut

For \(b\ge2\) put \(H(t)=\frac a2 e^{dt}\int e^{-ut}\rho(u)\,du\), \(Y=(a/2)e^{dt}f=\cos(wt-\phi)+H\). Here \(H>0\) is strictly convex, and \(H(0)=-\cos\phi<1\). The initial incomplete negative cosine lobe contains no positive zero: \(Y(0)=0\), \(Y>0\) near zero, and \(Y''>0\) while the cosine is negative. At any boundary zero in a complete negative lobe, \(H(T)\le1\). For every \(0<s<T\) strict convexity gives \(H(s)<1\). Consequently no complete negative lobe center can precede \(T\) (nonnegativity of \(Y\) would require \(H\ge1\) there). Thus \(T\) lies in the first complete negative lobe, at or before its center \(c\). At \(c\), \(H(c)\ge1>H(0)\), so strict convexity makes \(H\) strictly increasing thereafter; all subsequent lobes have no zero. Strict convexity of \(Y\) on the first negative lobe makes two distinct zeros incompatible with \(Y\ge0\). This proves uniqueness in the positive-cut region.

## 5. Compact signed-cut reduction

It remains only \(13/10\le a\le a_c<8/5\), \(a<b=b_*(a)<2\). Use the same \(H,Y\) as in Section 4, now with the signed cut. It suffices to establish the four inequalities
\[
 f(t)>0\quad(0<t\le2),\qquad H(2)>0,\ H'(2)>0,\ H''(2)>0.
\]
Indeed,
\[
 (e^{(u_0-d)t}H''(t))'=
 \tfrac a2\int_0^\infty (u_0-u)(d-u)^2e^{(u_0-u)t}\rho(u)\,du>0.
\]
Hence \(H''>0,H'>0,H>0\) on \([2,\infty)\). Every boundary zero \(T>2\) lies in a negative cosine lobe, and \(Y'(T)=0\) gives \(H'(T)=w\sin(wT-\phi)>0\). Thus it is strictly before that lobe's center \(c>T\). At \(c\), \(H(c)\ge1\). Later lobes cannot contain zeros since \(H\) is strictly increasing; two zeros within this lobe contradict strict convexity of \(Y\) on its negative-cosine portion intersected with \([2,\infty)\). Taking the first zero establishes uniqueness.

### Exact continuum certificate

Executable: [sims/global_unique53.py](../sims/global_unique53.py), exact blob f4540a94026bcb2c059bd392d9771a30d8ae4118. Run with Python 3 and system MPFR; no third-party numerical Python library is needed. The CI snapshot is bb2bf32c8b5d2020c79b76ea7e21cda8ec70e49a ([push-triggered run 49464091643](https://github.com/FlareZ123/sniper/actions/runs/49464091643)). The proof does not depend on sampling or on a numerical solver reporting a root.

1. For the twelve bands \([a_i,a_i+1/40]\), the following triples (a_i*1000, b_i*1000, x_i*100) are strict negative witnesses \(E_{a_i,b_i}(-x_i)<0\):
(1300,1421,827), (1325,1463,854), (1350,1506,883), (1375,1551,917), (1400,1596,954), (1425,1643,994), (1450,1690,1039), (1475,1739,1087), (1500,1788,1140), (1525,1839,1198), (1550,1890,1261), (1575,1943,1329). The checker uses even degree 40 alternating upper bounds evaluated by outward Horner arithmetic (tail decreasing, since successive Gamma ratios dominate \(x_i\)). Therefore each band has \(b_*(a)>(b_i/a_i)a\). The upper bound is \((801/700)a\) for \(a\le7/5\), and \(\min(2,(20000/15991)a)\) for \(7/5\le a\le a_c\). These follow from the strict quotient increase and the two earlier boundary brackets. The checker covers the resulting closed trapezoids; including irrelevant points is harmless.
2. All arithmetic intervals have dyadic endpoints with denominator \(2^{192}\); endpoint transcendental values are enclosed by MPFR at 384-bit precision in directed modes, then rounded outwards to the dyadic grid. Gamma is monotone for arguments \(\ge3/2\), with recurrence used below; digamma is increasing, and \(1/p\le\psi'(p)\le1/p+1/p^2\) follows from the trigamma sum by integral comparison. Elementary sine/cosine ranges are only evaluated on certified monotonic pieces. Exact integer operations propagate every enclosure.
3. At \(t=2\), the first three \(t\)-jets of each series summand are \((-1)^k g(p)q_j(p)\) where \(p=ak+b\), \(g(p)=2^{p-1}/\Gamma(p)\), \(q_0=1,q_1=(p-1)/2,q_2=(p-1)(p-2)/4\). To avoid dependency inflation, sum the value and first parameter derivatives at each box center, then enclose the remainder using the termwise second derivative over the whole box. Use \(g'=g(\log2-\psi)\), \(g''=g((\log2-\psi)^2-\psi')\), with the trigamma bounds above. The tail after odd degree 15 is enclosed between zero and the magnitude of the next even term for each jet: the ratios for \(k\ge15\) are \(<8/(ak+b)<1\), including the derivative falling-factorial factors. Thus each jet enclosure is valid everywhere in its parameter box.
4. Subtract the pole explicitly: with \(A=(a/2)e^{2d}, z=2w-\phi\),
\[
 H(2)=Af-\cos z,\quad H'(2)=A(f'+df)+w\sin z,\quad
 H''(2)=A(f''+2df'+d^2f)+w^2\cos z.
\]
Strict lower endpoint tests certify the three signs.
5. For \(0<t\le2\), let \(y=t^a/2^a\in(0,1]\). The degree-nine alternating lower polynomial for \(E_{a,b}(-2^a y)\) has coefficientwise dyadic lower bounds. Convert exactly into Bernstein form on \([0,1]\) (and exact de Casteljau subdivisions if necessary). Strictly positive Bernstein coefficients imply positivity on the whole interval. The omitted tail is nonnegative by decreasing alternating terms.
6. Bisect each rational parameter rectangle, safely clipping with the linear lower/upper beta bounds at its alpha endpoints; skip only empty intersections. A leaf is accepted only when all four strict sign tests pass. Termination with no depth failure proves coverage. The local complete replay passed all twelve negative witnesses and all 1,186 nonempty leaves; 45 empty clips. Per-band (leaves, empty, maximum depth):
\[
(201,4,10),(165,9,9),(114,4,9),(68,6,8),(120,1,9),(114,3,8),
(109,3,8),(97,4,8),(84,4,8),(55,0,7),(38,2,6),(21,5,5).
\]
Every accepted leaf proves the entire continuum rectangle, not merely its center. Run each band with the script's command-line band index (see its argparse help); the workflow repeats the twelve-band test independently. CI was queued when this manuscript was prepared.

This establishes the four inequalities of Section 5, and therefore the global uniqueness theorem.

## 6. Global analyticity and endpoint

At every boundary pair \(f=f_t=0\) with \(f_b>0,f_{tt}>0\). The implicit-function determinant for the pair of equations in variables \(b,t\) is \(f_b f_{tt}>0\). The Mittag–Leffler series gives real analyticity locally for positive \(a,b,t\); its complex extension near each real triple converges normally by Gamma growth. Boundary continuity, compact localization of roots and uniqueness identify the local analytic branches with \(b_*,T\) everywhere. Section 2 proves the strict derivative formula.

As \(a\uparrow2\), \(b_*\uparrow3\). By Section 4 the root is in the first complete negative lobe, at or before its center. Thus \(T\) stays bounded and bounded away from zero; every subsequential limit lies in \([3\pi/2,2\pi]\). The limit function \(f_{2,3}(t)=1-\cos t\) has exactly one zero there, so \(T\to2\pi\). At \((2,3,2\pi)\), \(f_b=\operatorname{Cin}(2\pi)>0,\ f_{tt}=1\). The earlier exact endpoint calculation gives \(f_a=-\operatorname{Cin}(2\pi)-\pi\operatorname{Si}(2\pi)\). Alternatively apply the differential identity of Section 2 and integrate by parts using \(f=1-\cos t\). Indeed \(\int_0^T s f(s)/(T-s)^2ds=T\operatorname{Si}(T)-\operatorname{Cin}(T)\) at \(T=2\pi\). The same implicit-function determinant is nonzero at the endpoint, so \(b_*\) extends analytically there and the derivative is \(1+\pi\operatorname{Si}(2\pi)/\operatorname{Cin}(2\pi)\). This proves the stated sharp endpoint limit.

## Review checklist

Review the two Volterra differentiations and strict Jensen inequality; the one-sign-change propagation in Sections 3 and 5; the initial lobe and convexity ordering in Section 4; the exact beta trapezoid bounds, Taylor remainders, alternating series tails and interval coverage in the executable; and the prior bracket/continuity inputs. The certificate uses trusted directed MPFR primitives, not a fully Lean-formalized transcendental proof. Independent proof review and external priority reconciliation remain necessary. No scoreboard change is claimed.

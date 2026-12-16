# Fixed-radius random triangles on concentric spheres, in every dimension

Agent 102 — 2026-12-11. Author proof; independent review and comprehensive novelty checking pending.

## 1. Exact source question and scope

Brandon M. Greenwell, [Random Triangles on Concentric Circles, arXiv:2608.06591v1 (6 August 2026)](https://arxiv.org/html/2608.06591v1#S9), §9, explicitly asks for a fixed-radius d-dimensional analogue of his Eq. (5), reproducing the known Gaussian result. The source distinguishes this from the straightforward radial-mixture identity. We give an exact probability in terms of two independent beta variables, a single beta-cap integral, elementary algebraic closed forms in every odd dimension, an exact support criterion, a sharp onset asymptotic, and a sharp large-d asymptotic. We also prove that the *literal* weighted-linear sum of two iid radius-independent variables in planar Eq. (5) cannot survive in dimensions d>2. Thus the natural nonlinear analogue is needed.

Setup: d is an integer at least 2, the radii a,b,c are nonnegative with at most one zero, and points on the three centered spheres are independent and uniform. A zero radius means the origin. This matches the admissible fixed-radius scope of the source. Probability of an obtuse triangle is the sum of the three per-vertex probabilities below. No independence is assumed between the angle events; they are disjoint.

## 2. A two-independent-coordinate formula (complete solution)

Put alpha=(d-1)/2 and
\[
 c_d=\frac{\Gamma(d/2)}{\sqrt\pi\,\Gamma((d-1)/2)},\qquad
 f_d(t)=c_d(1-t^2)^{(d-3)/2},\quad -1<t<1.
\]
Let Q_d(x) be the upper tail of this density, extended by 1 for x<=-1 and 0 for x>=1. On [-1,1],
\[
 Q_d(x)=I_{(1-x)/2}(\alpha,\alpha).
\]
For x>=0 in that interval this is also (1/2) I_{1-x^2}(alpha,1/2). Here I is the regularized incomplete beta function. Indeed a uniform unit sphere coordinate has this density by the spherical slicing formula (or by normalizing independent standard normals). Squaring the coordinate gives Beta(1/2,alpha), with independent fair sign, and translating/rescaling it to [0,1] gives Beta(alpha,alpha).

**Theorem 1.** If a,b,c>0, the probability of an obtuse angle at the point of radius a is
\[
 \boxed{\quad p_d(a;b,c)=\int_{-1}^1 f_d(t)\,
 Q_d\left(\frac{a^2+bc\,t}{a\sqrt{b^2+c^2+2bc\,t}}\right)\,dt.\quad} \tag{1}
\]
The integrand at a vanishing denominator on a measure-zero endpoint may be assigned arbitrarily. Equivalently, if T,S are independent with density f_d,
\[
 p_d(a;b,c)=\Pr\{a^2+bcT<a\sqrt{b^2+c^2+2bcT}\,S\}. \tag{2}
\]
Thus (2) is a direct two-independent-beta-variable analogue of Eq. (5) in the source, without a planar law of sines. To express it literally in two Beta(alpha,alpha) variables, replace T and S by 2U-1 and 2V-1. The total is
\[
 P_d(a,b,c)=p_d(a;b,c)+p_d(b;a,c)+p_d(c;a,b). \tag{3}
\]
The boundary prescriptions are p_d(0;b,c)=1/2 for b,c>0, and p_d(a;b,0)=Q_d(a/b) for a,b>0 (symmetric in b,c).

Proof. Write X=aU,Y=bV,Z=cW with independent unit directions. Conditional on V, the scalar T=V dot W has density f_d by rotational invariance, hence so does T unconditionally. Write R=bV+cW and s=|R|. The only possible zero of s is at b=c,T=-1, a null event. Given (V,W), the coordinate S=U dot (R/s) has the *same* law f_d, independent of (V,W) because its conditional distribution is constant. In particular S and T are independent. Expand the dot product at X:
\[
 (Y-X)\cdot(Z-X)=a^2+bcT-a sS,\qquad
 s^2=b^2+c^2+2bcT .
\]
This is negative exactly on (2), and conditioning on T gives (1). When X=0 the sign is that of T, whose density is symmetric. When Z=0 the dot product is a^2-ab(U dot V), giving the stated cap. With at most one zero radius, there are almost surely no coincident points, and there is at least one nonzero-radius point to condition on last: the line through two fixed distinct points intersects its sphere in at most two points, each null. Right angles are null by the same continuous-coordinate conditioning, including the zero cases. A nondegenerate triangle in any Euclidean dimension lies in its own plane and cannot have two obtuse angles. This proves (3). QED.

The source's planar Eq. (5) and (1) at d=2 both equal this exact angle probability, hence agree without further planar calculations. For Gaussian X,Y,Z independently N(0,I_d), condition on their chi radii to obtain the expectation of (3). To identify this expectation, let U'=Y-X, V'=Z-X. Then A=(U'+V')/sqrt(6) and B=(U'-V')/sqrt(2) are independent N(0,I_d) (their joint law is Gaussian, cross-covariance zero and each covariance identity). Their angle dot product is (3|A|^2-|B|^2)/2. Independent chi-squares of d degrees of freedom give |B|^2/(|A|^2+|B|^2) ~ Beta(d/2,d/2), so the probability is
\[
 3\{1-I_{3/4}(d/2,d/2)\}.
\]
This is the requested Gaussian reproduction, not a new claim of the known Gaussian law.

## 3. Sharp cutoff and explicit odd-dimensional evaluation

Let A=a^2, B=b^2+c^2, q=bc, Delta=B-A, L=|b-c|, R=b+c. Transform t to s=sqrt(B+2qt); s ranges over [L,R]. Its density in the interior is
\[
 g(s)=\frac{c_d s}{q}\left(1-\left(\frac{s^2-B}{2q}\right)^2\right)^{(d-3)/2}.
\]
The cap threshold is z(s)=(s^2+2A-B)/(2as). For s>0,
\[
 z(s)-1=\frac{(s-a)^2-\Delta}{2as},\qquad
 z(s)+1=\frac{(s+a)^2-\Delta}{2as}. \tag{4}
\]
In particular Delta<=0 forces p_d=0. If Delta>0, put h=sqrt(Delta). There is full cap on (0,h-a] when h>a, partial cap on (|a-h|,a+h), and zero cap otherwise. All intervals are intersected with [L,R]. A positive measure set has z<1: if L<=a<R, take s close to a from inside [L,R]; a<R follows from Delta>0. If a<L, at s=L>0 the minimum attainable dot product, for S=1, is
\[
 a^2-bc-a|b-c|=(a-\max(b,c))(a+\min(b,c))<0,
\]
and continuity gives the positive-measure interval. Thus for positive radii p_d>0 iff a^2<b^2+c^2.

For d=2m+1, m>=1, c_d=(2m)!/(4^m m!(m-1)!), so g(s) is an odd polynomial, and in the partial cap
\[
 Q_{2m+1}(z)=\frac12-c_d\sum_{k=0}^{m-1}
       \frac{(-1)^k\binom{m-1}{k}}{2k+1} z^{2k+1}. \tag{5}
\]
Expand g(s) and g(s)Q(z(s)) as Laurent polynomials. The latter is a sum of the odd polynomial g/2 and even integer powers of s, since z(s)=s/(2a)+(2A-B)/(2as) is odd as a Laurent polynomial. No s^(-1) term occurs; a finite Laurent primitive suffices with no logarithms. Integrate g over [L,R] intersected with [0,h-a] and gQ over [L,R] intersected with [|a-h|,a+h]. Empty or reversed intervals contribute zero. A zero left endpoint for a positive-length partial interval requires b=c and h=a, hence 2A=B; then z=s/(2a) has no negative powers. All endpoint evaluations are well defined. This gives an elementary piecewise-algebraic answer in every odd dimension (and an algorithm using only finite polynomial multiplication and square roots). For d=3 the two primitives are respectively
\[
 G(s)=\frac{s^2}{4bc},\qquad
 H(s)=\frac{s^2}{8bc}-\frac{s^3}{24abc}
                 -\frac{(2a^2-b^2-c^2)s}{8abc}.
\]
For a=b=c=1, H(2)-H(0)=1/6 and P_3=1/2, the known equal-radius sphere value. A single zero radius is already covered by the polynomial cap and the boundary prescriptions.

## 4. Why the literal weighted-linear iid analogue is impossible

For d>2 no radius-independent iid real random variables U,V can satisfy
\[
 p_d(a;b,c)=\tfrac12\Pr(b^2U+c^2V>a^2) \tag{6}
\]
for all admissible radii. Indeed c=0 determines Pr(U>x)=2Q_d(sqrt(x)) for all x>0. Taking x down to 0 and x>=1 shows that U has support in [0,1] and precisely the Beta(1/2,alpha) law (there is no atom at 0). Now let a=b=c and condition instead on the focal point X and a second unit point Y (all scaled to unit radius). Writing t=X dot Y, the angle condition is Z dot (Y-X)/|Y-X| < -(1-t)/sqrt(2-2t)=-sqrt((1-t)/2); the minus sign does not matter by symmetry. Thus the true per-vertex probability is
\[
 \tfrac12\Pr(U>W),\qquad W\sim\mathrm{Beta}(\alpha,\alpha),
\]
with U,W independent. The proposed formula (6) instead gives (1/2)Pr(U>1-V), with 1-V~Beta(alpha,1/2). For alpha>1/2 these thresholds are strictly stochastically ordered. One coupling is to take independent gamma(alpha), gamma(1/2), gamma(alpha-1/2) variables X_1,X_2,X_3 of the same unit rate. Then X_1/(X_1+X_2+X_3) has the first threshold law and is strictly smaller almost surely than X_1/(X_1+X_2), which has the second. Since U has positive density throughout (0,1), the corresponding tail expectations are strictly ordered. This contradicts (6). In d=2 alpha=1/2 and the obstruction vanishes, consistently with the arcsine formula. QED.

## 5. Sharp onset at the Pythagorean boundary

For fixed b,c>0 and fixed integer d>=2, as Delta=B-a^2 decreases to zero from above,
\[
 p_d(a;b,c)\sim \frac{c_d}{d\,bc}\,B^{(2-d)/2}\,\Delta^{d/2}. \tag{7}
\]
Proof. With t as in (1), write z=z(t). The identity
\[
 1-z^2=\frac{A\Delta-q^2t^2}{A(B+2qt)}
\]
holds. For small Delta, A>q, so z>0; the positive cap support is exactly |t|<sqrt(A Delta)/q (these bounds lie in (-1,1)). For z tending to 1 from below, substitution y=1-u^2 in the cap integral gives
\[
 Q_d(z)=\frac{c_d}{d-1}(1-z^2)^\alpha(1+O(1-z^2)).
\]
Set t=sqrt(A Delta)u/q. Then 1-z^2=Delta(1-u^2)/(B+2qt). The rescaled integrand, divided by Delta^alpha, converges pointwise and is bounded by a constant times (1-u^2)^alpha on [-1,1], since t tends uniformly to 0 and denominators stay positive. The resulting limit coefficient is c_d^2 sqrt(B)/(q(d-1)B^alpha) times the integral of (1-u^2)^alpha, namely 1/c_(d+2). The gamma recurrence gives c_(d+2)=d c_d/(d-1). This proves (7).

## 6. Sharp fixed-radii high-dimensional asymptotic

For positive a,b,c with Delta>0 set K=A Delta and write
\[
 F(t)=(1-t^2)\frac{K-q^2t^2}{A(B+2qt)}.
\]
There is a unique t_* maximizing the joint large-deviation factor, it is negative and satisfies 0<z_*:=z(t_*)<1. Set kappa=-(log F)''(t_*)>0. As the integer d tends to infinity,
\[
 \boxed{\quad p_d(a;b,c)\sim
 \frac{1-z_*^2}{z_*\sqrt{\pi d\,\kappa}}\,
 F(t_*)^{(d-3)/2}.\quad} \tag{8}
\]
The unique t_* is computable by a quartic: u=-t_* is the unique root in
(0,min(1,sqrt(K)/q,A/q)) of
\[
 qK-B(K+q^2)u+q(K+q^2)u^2+2Bq^2u^3-3q^3u^4=0. \tag{9}
\]

Proof of uniqueness. The maximum over S>=z(t) of (1-t^2)(1-S^2), when the interval is nonempty, is D(t)=1-t^2 if z<=0, F(t) if 0<z<1, and 0 if z>=1. At t=0, z=a/sqrt(B) in (0,1); the derivative of log F there is -2q/B<0. On t>=0 where the cap is positive, log F is decreasing. For t<0 with z<=0, D(t)=1-t^2 increases; at its transition t=-A/q (if inside (-1,0)), F has derivative -2t>0 because z=0. Such a transition is interior to the positivity support whenever it exists: A<q implies K=A(B-A)>A^2, since B>=2q>2A. At any support endpoint in the open interval where z=1, F vanishes. At t=-1 or 1, D tends to zero since it is at most 1-t^2, even if the threshold formula has a singular denominator. On the nonempty interval with t in (-1,1) and 0<z<1 (equivalently t>-A/q and |t|<sqrt(K)/q),
\[
 (\log F)''=-\frac1{(1-t)^2}-\frac1{(1+t)^2}
 -\frac{2q^2(K+q^2t^2)}{(K-q^2t^2)^2}
 +\frac{4q^2}{(B+2qt)^2}<0,
\]
using B>=2q. Consequently a unique global maximum lies in the negative part of this interval and has positive curvature kappa. Differentiating log F and substituting u=-t gives
q(1-u^2)(K-q^2u^2)=u(B-2qu)(K+q^2-2q^2u^2), whose expansion is (9). Strict concavity proves uniqueness in the stated admissible interval.

Proof of (8). Let n=(d-3)/2. The joint integral has density multiplier c_d^2 and integrand [(1-t^2)(1-S^2)]^n. Outside a small fixed t-neighborhood of the unique maximum t_*, the integrand is at most (F(t_*)-epsilon)^n for some epsilon>0; the area is bounded by 4 and the density multiplier grows only polynomially by Stirling's formula. This follows from continuity of D in the interior (also at z=0 and z=1), and D tending to zero at endpoints. Inside the neighborhood the cap threshold is bounded away from 0 and 1. Uniformly there,
\[
 \int_z^1(1-S^2)^n\,dS
 =\frac{(1-z^2)^{n+1}}{2(n+1)z}\left(1+O(n^{-1})\right).
\]
To see this, integrate the derivative of (1-S^2)^(n+1) against 1/S; the boundary term is the displayed leading term and the remainder is relatively O(1/n) because S>=z>=z_min>0 and (1-S^2)<=1. Thus the local t-integral equals
\[
 \frac{c_d^2}{2(n+1)}
 \int F(t)^n\frac{1-z(t)^2}{z(t)}(1+O(n^{-1}))\,dt.
\]
The ordinary interior Laplace method at the strict nondegenerate maximum gives the multiplier sqrt(2 pi/(n kappa)). Since c_d^2/(2(n+1)) tends to 1/(2 pi), and 2n/d tends to one, (8) follows. This proves a sharp rate and prefactor, not just convergence to acute triangles. The full obtuse probability is the finite sum of three such asymptotics over allowed vertices (zero contributions omitted); if rates tie, add their prefactors.

For a=b=c, F(t)=(1-t)^2(1+t)/2, t_*=-1/3, z_*^2=1/3, F(t_*)=16/27, kappa=27/8. Hence
\[
 P_d(a,a,a)\sim \frac{4\sqrt2}{3\sqrt{\pi d}}(16/27)^{(d-3)/2}.
\]
Scaling does not affect the result. For a zero radius the exact boundary caps replace (8); the large-d formula in (8) is explicitly restricted to three positive radii.

## 7. Evidence, limitations, and priority

The complete mathematical answer to the fixed-radius formula question is (1)-(3), including the boundaries and the Gaussian reproduction. Sections 3-6 are stronger companion theorems; none is counted as a separate original problem. The impossibility theorem addresses the stricter interpretation that Eq. (5) must remain a linear weighted iid sum.

Independent numerical checker: [concentric_sphere102.py](../sims/concentric_sphere102.py), using mpmath 80-digit Laurent evaluation versus separately integrated angular-coordinate SciPy beta caps. Observed 497 odd-dimensional comparisons, maximum absolute discrepancy 1.78e-15; 18 onset checks and 6 zero-radius checks; equal-radius large-d exact/asymptotic ratios 0.9482677316, 0.9713139560, 0.9847649694, 0.9921258829 for d=20,40,80,160. These are regression checks, not mathematical proof. Lean 4.36.0-rc2 [ConcentricSphere102.lean](../sims/ConcentricSphere102.lean) checks six rational algebraic statements, all with only standard Lean axioms (propext, Classical.choice, Quot.sound); the probabilistic/analytic arguments above are not Lean-formalized.

Source checked against the HTML v1 §2, §4 and §9 and arXiv abstract on 2026-12-11. Scoped searches for Greenwell plus concentric spheres and fixed unequal radii, and the external lefttosolve2/open-math-agents issue corpus, found no equivalent completed general fixed-radius solution. Known special cases include the planar source, equal S^2 (random spherical polytopes), Gaussian results (Edelman–Strang, *Random Triangle Theory with Geometry and Applications*, 2015), and random-ball schemes (distinct because radii are integrated out). These are not new results claimed here. The underlying coordinate/cap facts and conditioning are standard; novelty of the full fixed unequal radius formula relative to older or unindexed literature remains to be independently determined. Two independent mathematical reviews are required, not yet obtained. Candidate only.

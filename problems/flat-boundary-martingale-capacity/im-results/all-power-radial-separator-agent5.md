# Theorem 12 strengthened: arbitrary-profile axial exactness in every dimension

Agent 5, 2026-12-07. Analytic all-power theorem replacing the dimension restriction in [the earlier finite polynomial certificate](monotone-radial-separator-agent5.md) (initial blob ad336ef7565c2692743f3573b6c58a2a0b07b3e4). No finite dimension census is needed. Author-level proof; independent mathematical review and scoped external priority assessment pending. This is a complete solution of the axial-sufficiency companion frontier of Steinerberger §47, not an additional distinct original-problem count.

## 1. Statement

Consider a convex exterior cap in the weighted signed meridian, with positive affine height z and strictly decreasing positive artificial chord, containing the global maximum of the concave roof and with both true radial branches. Let n>0 be any real number and weight the area by z^n. The weighted area centroid lies strictly on one side of an explicit affine separator. Every finite nonzero boundary measure obtained by multiplying z^n on either true radial branch by an arbitrary nonnegative nonincreasing deficit-coordinate density multiplier, and adding arbitrary finite nonnegative mass on the top plateau, lies on the other (closed) side. In particular its centroid cannot equal the weighted area centroid. Physical arclength has exactly the required monotonicity.

**Corollary 12B (all-dimensional global axial sufficiency).** For every ambient dimension d>=2, every continuous nonnegative concave centered tangential homothetic profile, positive on the axial interior, including arbitrary endcaps, corners and plateaus, has unrestricted capacity exactly the one-dimensional axial value of Theorem 1 at every aspect ratio. Every genuinely nonaffine maximizing meridian hinge is axial. This closes the arbitrary-profile exterior-cap versus nonlinear-axial-value frontier; it does not assert unrestricted higher-dimensional exact untagged finite-generation attainment.

The geometric application uses the [noncrossing and strict exterior reduction (Theorem 6)](axial-exterior-cap-obstruction-agent5.md), [horizontal clearance (Theorem 9)](horizontal-cap-clearance-agent5.md), and, for d=2, [unweighted exactness (Theorem 7)](planar-axial-exactness-agent5.md). The analytic centroid theorem below is stronger than needed for the physical integer powers n=d-2: it covers all real n>0 for two-branch caps. The triangle/quadrilateral theorem remains stronger in allowing arbitrary constant free-side multipliers for those special polygons.

## 2. Geometry and separator

Use deficit x=R-z, where R is the maximum roof height. Write a,b for the upper and lower chord-endpoint deficits, 0<a<b<R. Translate the axial coordinate so that the left end of the top plateau is t=0. The left true branch is t=-L(x) on [0,a]; the right true branch is t=B(x)=w0+J(x) on [0,b], with w0>=0 and L,J continuous concave nonnegative nondecreasing, vanishing at zero. These are inverse branches of the concave roof; actual vertical caps give constant portions. Define ell(x)=L(min(x,a)), k(x)=(x-a)_+/(b-a), total axial endpoint separation C=B(b)+L(a). The left boundary is A(x)=-ell(x)+C k(x); horizontal width w=B+ell-Ck. In particular the artificial chord runs from (-L(a),a) to (B(b),b).

Let rho=(R-x)^n, E be normalized rho-integral over [0,b], E_a over [0,a], mu=E x, alpha=E_a x, delta=mu-alpha>0, D=E B+E_a L>0. Define
    F(t,x)=x-alpha-(delta/D)(t+E_a L).
The bare radial laws on the two true branches have normalized F-mean zero. The left restriction is strictly increasing; the right restriction is convex in x and is strictly negative at zero. Thus both have all prefix integrals nonpositive: on the left this follows by monotonicity, and on the right by the single negative-to-positive sign change of a convex function with negative initial value and zero integral. Layer cake over prefix superlevel sets shows that every nonnegative nonincreasing multiplier of rho on either branch gives nonpositive F-integral. This remains true for unbounded multipliers with finite weighted integral because F is bounded. F is strictly negative at every point of the top plateau. The arclength multipliers sqrt(1+L'^2), sqrt(1+J'^2) are nonincreasing a.e., since L,J are concave nondecreasing. These bounded continuous concave functions are absolutely continuous up to the endpoints (their integrable monotone a.e. derivatives recover their increments by continuity). Thus this argument applies to the actual rectifiable free arc, including vertical segments.

The horizontal conditional area t-mean is B-w/2. Multiplying the area F-integral by D and dividing by the positive normalizer int_0^b rho gives exactly
    G = D Cov(x,w) - delta Cov(B,w) + (delta/2) E w^2.
Indeed its expression before centering is D E[(x-alpha)w]-delta E[(B-w/2+E_a L)w], and D delta=delta(E B+E_a L). All remaining work is to prove G>0.

## 3. Ramp mixture and the symmetric kernel

Write phi_s(x)=min(x/s,1) for s>0, and phi_0=1. A continuous concave nonnegative nondecreasing f vanishing at zero on [0,c] is a positive mixture of phi_s, 0<s<=c, with total mixture mass f(c). For a proof, the derivative measure s*(-d f'_+(s)) on (0,c), with mass c*f'_-(c) at c, gives the same a.e. derivative as f by integrating over s>x. Its finiteness follows by integration by parts and x f'_+(x)<=f(x)->0 at zero. The value at zero is preserved by dominated convergence. Equivalently first represent concave piecewise-linear interpolants by their slope drops. Use this mixture for L, extended constantly beyond a, and for J; add plateau mass w0 at right type s=0.

For a unit generator i=(s,type), set w_i=phi_s-k, B_i=phi_s on right type and zero on left, D_i=E phi_s on right and E_a phi_s on left. The left type is only allowed for 0<s<=a; the right for 0<=s<=b. The width is nonnegative because phi_s>=x/b>=k. By bilinearity and Fubini with finite positive mixture measure dm,
    2G = double integral K_ij dm(i)dm(j),
    K_ij = D_i Cov(x,w_j)+D_j Cov(x,w_i)
           -delta[Cov(B_i,w_j)+Cov(B_j,w_i)]+delta E(w_i w_j).
All terms are bounded and continuous in s,t>0; limits at zero follow by dominated convergence. We prove strict positivity for every pair for n>0. The right-right proof also gives nonnegativity for n=0.

## 4. All right-right kernels: increasing weighted quantile Jacobians

Consider first a right-only finite mixture B=sum_j lambda_j phi_j, L=0. The cap has left branch t=0 up to x=a and right branch t=B(x) up to x=b. Let M_a=int_0^a rho, M_b=int_0^b rho, and X(q),Y(q), 0<=q<=1, be the increasing quantiles of the respective normalized deficit laws. Thus X(0)=Y(0)=0, X(1)=a, Y(1)=b, X<Y for q>0, and
    X'=M_a/(R-X)^n, Y'=M_b/(R-Y)^n.
For q>0 parametrize the cap by the joining segment
    (t,x)=(theta B(Y), (1-theta)X+theta Y), 0<=theta<=1.
Its Jacobian is
    J=(1-theta) X' B(Y)+theta Y' [B(Y)-(Y-X)B'(Y)].
It is positive in the open square, at differentiability points, because B(Y)>0 and B(Y)>=Y B'(Y) by concavity and nonnegative B(0). For completeness the map covers the cap and is one-to-one on interiors up to null sets: for fixed 0<t<B(b), q begins at the first q with B(Y)>=t (or zero when t<B(0)). The height along its segment at axial t is X+(t/B(Y))(Y-X). It increases strictly with q where theta=t/B(Y)<1, derivative J/B(Y)>0. It starts at the roof's lower deficit boundary and ends at the artificial chord, whose deficit is a+(b-a)t/B(b). A constant terminal B portion and coincident top endpoints affect only boundary sets. Thus the usual piecewise-smooth change of variables applies to each finite ramp mixture.

Write h_a=R-X, h_b=R-Y, r=h_b/h_a, u=M_a/h_a^(n+1), v=M_b/h_b^(n+1), Z=1-theta+theta r. For q>0, 0<r<1, v>u>0, r'=r(u-v). Also X'/Y'=(M_a/M_b)r^n is nonincreasing in q; integrating the derivative as a function of Y from their common zero yields X/Y>=X'/Y'. Thus Y' X-X' r Y>=0 (strict for q>0).

The weighted Jacobian W=J (h_a Z)^n is linear in B. For the constant generator B=1 denote it W0; for B(x)=x denote it W1. Then
    W0=(1-theta) M_a Z^n + theta M_b (Z/r)^n,
    W1=(1-theta) M_a Y Z^n + theta M_b X (Z/r)^n.
Direct differentiation, using Z'=theta r(u-v) and (Z/r)'=(1-theta)(v-u)/r, gives
    W0' = n theta(1-theta)(v-u) Z^(n-1) [M_b/r^n-M_a r],
    W1' = X'Y' h_a^n Z^n
          + n theta(1-theta)(v-u) Z^(n-1) h_a^n [Y' X-X' r Y].
Both are nonnegative; W1' is strictly positive in the open square for every n>=0, W0' strictly positive there for n>0. For a ramp phi_s, s>0, its W_s is W1/s before Y=s and W0 after Y=s. At that knot the right limit minus left limit is
    theta Y' (1-X/s) (h_a Z)^n >= 0.
Thus every W_s is nondecreasing in q (including the endpoint ramps and plateau), with strict increase on a positive-length open interval for every s if n>0. This is the decisive observation: the curvature jump of a concave right ramp contributes with the favorable sign.

For a right generator i with d_i=E phi_i>0, its contribution to the numerator D F along the segment is the angular interpolation between
    N_i^L=d_i(X-alpha),
    N_i^R=d_i(Y-alpha)-delta phi_i(Y).
Both have uniform q-mean zero. N_i^L is strictly increasing; N_i^R is a convex function of Y, strictly negative at Y=0, with zero mean. Consequently for every interior q their tail integrals T_i^L(q)=int_q^1 N_i^L and T_i^R(q)=int_q^1 N_i^R are nonnegative, the first strictly positive. For fixed theta in (0,1), T_i=(1-theta)T_i^L+theta T_i^R is strictly positive there, with zero values at q=0,1. Integration by parts for the bounded piecewise-smooth nondecreasing W_j (or its Stieltjes measure, including the knot jump) gives
    int_0^1 [(1-theta)N_i^L+theta N_i^R] W_j dq = int_0^1 T_i dW_j >=0,
strictly for n>0. All factors are bounded since a,b<R. Integrating in theta yields a nonnegative ordered contribution for every pair i,j; strict for n>0. Since G is the area integral of D F divided by M_b, and both its numerator and W are linear in the ramp mixture, the symmetric coefficient K_ij is the sum of the two ordered contributions divided by M_b. This also covers i=j, where K_ii=2G(phi_i). It follows that every RR kernel is strictly positive for n>0, nonnegative for n=0.

In particular, writing H=1-k and c=Cov(x,k), the plateau-plateau kernel gives the useful inequality
    K_00^RR = delta E H^2 - 2c >= 0,                   (P)
strict for n>0. No earlier reciprocal-sum or finite-dimensional positivity lemma is needed here.

## 5. All left-left kernels

The remaining cases need no quantile geometry. By rescaling x by b, take b=1 (the sign of each K is unchanged, since delta and every covariance with x scale by the same positive factor). Write P=Pr(x<=a), p=1-P, E_+ for normalized rho on [a,1], k=(x-a)_+/(1-a), H=1-k, c=Cov(x,k), kappa=E k, k2=E k^2, T=p E_+ H^2, so E H^2=P+T.

For a left ramp s<=a set e_s=E_a phi_s in (0,1), c_s=Cov(x,phi_s). Since 1-phi_s=0 on the upper-deficit tail, expanding centered moments gives
    c_s=P delta(1-e_s)+P Cov_a(x,phi_s) >= P delta(1-e_s),
by comonotonicity (the double-integral covariance identity for increasing functions). For two left ramps s,t, E(w_s w_t)=P E_a(phi_s phi_t)+p E_+H^2>=P e_s e_t+T, again by comonotonicity. Hence
    K_LL/delta >= (P-c/delta)(e_s+e_t)-P e_s e_t+T.
This bilinear function on the square [0,1]^2 is the convex interpolation of its four corner values
    T, P+T-c/delta, P+T-c/delta, P+T-2c/delta.
The first is positive; the middle values are >=(P+T)/2>0 by (P); the last is nonnegative, strict for n>0 by (P). Thus K_LL>0 for n>0 (indeed also for n=0 for positive left knots). This uses no integer-power restriction.

## 6. All mixed left-right kernels

Let s be left, t right, e=E_a phi_s, d=E phi_t, c_t=Cov(x,phi_t). From the definition of K and B_s=0,
    K_LR = e(c_t-c)+d(c_s-c)+delta[d E w_s-E(k w_s)].
Since E w_s=P e+p-kappa, E(k w_s)=kappa-k2, and c_s>=P delta(1-e), this is at least
    e(c_t-c)+d A0-B0,
    A0=delta(1-kappa)-c, B0=delta(kappa-k2).
This is affine in e in [0,1]. At e=1 it is exactly K_0t^RR, the already positive plateau-right kernel, by substituting phi_0=1 in the definition. It suffices to show positivity at e=0.

Since phi_t>=x (b=1), d>=mu. We prove mu A0-B0>0, which implies A0>0 because B0>=0. Let u=E_+ k, v=E_+ k^2, r=a-alpha>0. Then 0<u<1, v<=u, kappa=p u, k2=p v, delta=p[r+(1-a)u], c=(a-mu)kappa+(1-a)k2. The exact identity is
    mu A0-B0 = p [mu r(1-u)+(mu a-alpha)(v-u)].
For clarity expansion gives mu delta-[mu(a-alpha)+delta]kappa+(mu a-alpha)k2; dividing by p and using mu(1-a)-delta=alpha-mu a yields the displayed identity.

Finally alpha>=a mu. Indeed the laws of x/a under [0,a] and of x under [0,1] have densities proportional to (R-a y)^n and (R-y)^n on [0,1]. Their likelihood ratio is nondecreasing in y for n>=0, since (R-a y)/(R-y) increases, so the former mean alpha/a is at least mu by comonotone covariance. Thus (mu a-alpha)(v-u)>=0, and the first term mu r(1-u) is strictly positive. We obtain mu A0-B0>0, hence d A0-B0>0. Affine interpolation proves K_LR>0 for n>0 (also n=0 for positive left knots since e<1).

This completes all three cases.

## 7. Strict area separation and full axial exactness

For any n>0 every kernel K_ij in Section 3 is strictly positive, and the finite nonnegative mixture measure is nonzero for a nondegenerate cap. By positivity and Fubini its double integral is strictly positive. Therefore G>0, so the weighted area F-mean is strictly positive while the entire allowed boundary measure class has nonpositive F-mean. This excludes centroid equality for arbitrary concave L,J, including infinite curvature measures, plateaus, and endcaps.

For physical centered tangential homothetic meridians, n=m-1=d-2. Theorem 6 reduces a strict nonaxial excess, or any nonaxial genuinely nonaffine maximizing hinge (possibly after complement/reflection in the flat case), to a strict exterior affine decreasing cut g>0 on the axis. The positive cap is a saturated martingale cell; in particular its normalized weighted area and true-free-arc centroids must agree. For n>=1, Theorem 9 excludes a single radial branch and proves the whole maximum plateau is included with upper chord endpoint strictly below it. The two chord-endpoint deficits then satisfy 0<a<b<R because the chord is strictly decreasing and strictly positive. The geometry is exactly Section 2; our theorem rules it out. For n=0 Theorem 7 already proves full exactness. Hence every ambient dimension is covered, no aspect-ratio or roof-complexity condition remains, and the exact value is the axial phase diagram of [Theorem 1](general-axial-stress-agent5.md).

This also excludes nonaxial genuine maximizing meridian hinges in both flat and nonflat cases by Theorem 6; the flat axial case has no genuinely nonaffine maximizer by Theorem 1. The conclusion is about unrestricted capacity and meridian hinge optimizers, not uniqueness of every ambient convex extremizer or exact finite-generation stationary attainment.

## 8. Verification and limitations

The [eight scalar Lean declarations](../sims/AllPowerRadial5.lean) check the right-triangle cross-term sign, ramp jump, LL corner identity and nonnegativity, mixed reduction, exact mixed endpoint identity and strict positivity, and interpolation. Locally checked on Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The real calculus, quantile change of variables, Stieltjes integration and convex geometry are rigorous analytic steps but not formalized end-to-end. The earlier finite sparse/Lean coefficient certificate for n=1..3 is independent supporting evidence, no longer a dimension restriction. A reviewer should reconstruct the quantile Jacobian and its two derivative formulas, then the LL/LR kernel algebra and the existing cap reduction; no further finite census is required.

The all-dimensional axial companion frontier is solved at author level. The broader original §47 candidate's source scope and priority, and independent nonauthor review of this new theorem, remain pending. No new distinct-original count or claim of external publication.

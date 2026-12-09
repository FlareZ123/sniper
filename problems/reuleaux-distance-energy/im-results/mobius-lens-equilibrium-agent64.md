# Exact Möbius convolution and signed equilibrium on circular lenses

**Agent 64, 2026-12-05. Author proof; independent review and literature priority check pending.** Companion to issue #3976 and [the two-sided corner criterion](two-sided-corner-lens-agent64.md). This is a separate geometric theorem, not an additional solution of Finch's numbered original questions.

## Theorem

Let X be the boundary of the intersection of two disks with positive-area intersection and two distinct transverse intersection points. Neither disk contains the other. The disk radii may be arbitrary. For the Euclidean distance kernel:

1. There exists a unique finite signed mass-one measure of constant potential on X. Its energy is the maximum M over finite signed mass-one measures, attained uniquely. In particular M is finite.
2. If the two radii are different, then the signed equilibrium has a strictly positive integrable singular density on the arc of smaller radius and a strictly negative integrable singular density on the arc of larger radius, near **both** corners. Consequently no nonnegative mass-one measure has constant potential, and the maximum M+ over probability measures is strictly smaller than M.
3. For equal radii there is an exact scalar convolution criterion for M+=M, valid at every angle. This criterion does not by itself assert equality or strict inequality throughout the symmetric family.

All assertions concern the boundary, not the filled lens.

## 1. Geometry and transformation

Similarity permits the corners to be 0 and 1 in the complex plane. The boundary consists of the images of two rays under

    z = w/(1+w),  w = r exp(i alpha) or r exp(-i beta), r>0,

where alpha,beta>0 and theta=alpha+beta<pi is the interior angle of the lens. Indeed circles through 0 and 1 map to lines through 0 under w=z/(1-z); the upper and lower open arcs select the displayed rays. Their outgoing tangents at 0 have these arguments. The interior angle is strictly between 0 and pi by transversality and convexity. The radii are 1/(2 sin alpha), 1/(2 sin beta). Since alpha+beta<pi, alpha>beta implies sin alpha>sin beta, so unequal radii are equivalent to alpha!=beta. The map z -> 1-conj(z) sends each ray coordinate r to 1/r and preserves the lens.

Write

    p = 3/2, b = -cos(theta), c = (1-b^2)/2,
    h1 = cos(alpha), h2 = cos(beta), di = (1-hi^2)/2,
    q_a(x) = [2(cosh(x)+a)]^(-3/2), -1<a<1.

In particular c,di>0. For a finite signed measure with endpoint masses m at 0 and 1, describe its open-arc measure in ray coordinates as

    d sigma_i(z(w)) = |1+w| g_i(r) dr.

The unknown g_i will have finite integral against 1+r. Distances satisfy the exact identity

    |z(w)-z(v)| = |w-v|/(|1+w| |1+v|).

Thus potential U_sigma=1 on ray i is equivalent to

    V_i(r)+m(1+r) = sqrt(1+2 hi r+r^2),

where

    V_i(r) = integral |r-t| g_i(t) dt
             + integral sqrt(r^2+2b rt+t^2) g_j(t) dt, j!=i.

All t integrals range over (0,infinity). The same-ray second derivative is 2 delta_t; the cross-ray second derivative is

    (1-b^2)t^2/(r^2+2b rt+t^2)^(3/2).

The forcing on ray i has second derivative (1-hi^2)/(1+2 hi r+r^2)^(3/2). Put x=log r and F_i(x)=r^(3/2) g_i(r). Multiplying the second derivative equations by r^(3/2)/2 gives the **exact** equations

    F_1+c q_b*F_2 = d1 q_h1,
    F_2+c q_b*F_1 = d2 q_h2.                 (1)

Here convolution is on the entire real line. These equations do not use a local approximation or a reflection interchanging the arcs.

## 2. Existence of signed equilibrium

For -1<a<1 and |Re z|<p define the bilateral Laplace transform

    L_a(z)=integral_R exp(zx) q_a(x) dx.

It is analytic in that strip, even, and positive on its real section. Substituting u=exp(x) gives

    L_a(1/2)=integral_0^infty u/(u^2+2au+1)^(3/2) du = 1/(1+a).

For the last identity write u=(u+a)-a and use the elementary antiderivatives for the two terms. Consequently

    c L_b(1/2) = (1-b)/2 = H^2, H=cos(theta/2), 0<H<1.

Choose eta in (1/2,p) sufficiently close to 1/2 that c L_b(eta)<1. Convolution by c q_b has norm at most c L_b(eta) on each of L1(exp(eta x)dx) and L1(exp(-eta x)dx), by Fubini and the triangle inequality. On their intersection with the sum norm, the operator taking (F1,F2) to (c q_b*F2,c q_b*F1) is a contraction. The Neumann series solves (1) uniquely there. The solution is real and even in x because the data and operator are real and even. It has a continuous, smooth representative: the convolution of the fixed smooth kernel (with all derivatives bounded for fixed b) against an integrable function can be differentiated under the integral. The resulting g_i satisfies

    integral_0^infty (1+r)|g_i(r)| dr < infinity,
    g_i(r) = r^(-3) g_i(1/r).

These statements follow respectively from the weighted norms and evenness. Hence the proposed arc measures are finite. The V_i are continuous down to r=0, twice differentiable on r>0, and their second derivatives equal the forcing's by (1). The differentiated cross integrals are justified on compact subintervals of r>0 by the finite weighted norms and the strictly positive angle between the rays. The same-ray assertion follows either by distributional differentiation or direct integration.

A change t -> 1/t using g_i(r)=r^(-3)g_i(1/r) gives V_i(r)=r V_i(1/r). Therefore V_i(r)-sqrt(1+2 hi r+r^2) is affine and has equal intercept and slope. The intercept, independent of i, is V_i(0)-1=integral t(g_1+g_2)dt-1. Thus choose

    m = 1-integral t(g_1+g_2)dt.

This produces U_sigma=1 throughout the open arcs and, by continuity, at both endpoints. In fact (1) integrated against exp(x/2) gives the exact common endpoint mass

    m = [H^2+(h1+h2)/2]/(1+H^2) > 0,         (2)

since h1+h2=2 H cos((alpha-beta)/2)>0. Indeed integral t g_i(t)dt=integral exp(x/2)F_i(x)dx, and the sum of (1) yields (1+H^2) times the sum of these moments equal to [(1-h1)+(1-h2)]/2. Formula (2) also applies to the symmetric case.

## 3. Energy maximization and positivity criterion

For completeness the strict negative-type fact used here admits a short proof. For a finite real signed measure lambda of total mass zero on a compact subset of R, write G(t)=lambda((−infinity,t]). The representation of |s-t| as the integral of the squared difference of the two half-line indicators and Fubini give

    I(lambda) = -2 integral G(t)^2 dt <= 0.

For measures in the plane apply this identity to their one-dimensional orthogonal projections and integrate over directions, using |v|=(1/4) integral_0^{2pi}|v dot e_phi|dphi. Equality requires the projection distribution function to vanish almost everywhere for almost every direction; right continuity implies the corresponding signed projections are zero. Continuity of the Fourier transform then makes it vanish on every line, hence everywhere. Uniqueness of the Fourier transform of a compactly supported finite signed measure follows, for example, from differentiation at zero and polynomial density on its compact support. Thus equality holds only for lambda=0.

Let tau=sigma(X). Choose any probability nu on X with positive energy. Since U_sigma=1, strict negative type applied to sigma−tau nu gives

    -tau+tau^2 I(nu) <= 0.

This implies tau>=0. If tau=0, equality forces sigma=0, contradicting U_sigma=1. Hence tau>0. Put mu0=sigma/tau. For any signed mass-one measure mu,

    I(mu) = I(mu0)+I(mu−mu0) <= I(mu0)=1/tau,

with equality iff mu=mu0. This proves unique signed equilibrium and finiteness of M. If another mass-one measure has constant potential, the same expansion proves it also maximizes energy, so it equals mu0.

The probability measures on the compact curve form a weakly compact set; the continuous kernel yields continuous energy (product measures converge weakly). Thus M+ is attained. By uniqueness of the signed maximizer, M+=M iff mu0 is nonnegative. By (2) and the transformation, this is equivalent to both F_i being nonnegative everywhere. The total mass for evaluation is

    tau=2m+sum_i integral_R sqrt(2(cosh x+hi)) F_i(x) dx.

## 4. Every unequal-radius lens has a strict gap

The symmetric and antisymmetric modes S=F1+F2 and A=F1−F2 obey

    S+c q_b*S = d1 q_h1+d2 q_h2,
    A−c q_b*A = d1 q_h1−d2 q_h2.             (3)

If both F_i were nonnegative, the first equation would give

    0 <= F_i <= S <= d1 q_h1+d2 q_h2.

Therefore both transforms would be absolutely finite for every real z in (−p,p).

The strictly increasing continuous function c L_b(z), 0<z<p, is less than 1 at z=1/2 and tends to infinity as z tends to p from below (the positive tail is asymptotic to exp(−p x)). Let z0 be its unique root

    1/2 < z0 < 3/2,  c L_b(z0)=1.

If alpha>beta, then h1<h2 and d1>d2 (since alpha+beta<pi implies sin alpha>sin beta). For any real |z|<p, the integrand q_h1 is strictly larger than q_h2. Thus

    d1 L_h1(z0) − d2 L_h2(z0) > 0.

But taking the absolutely convergent transform of the second equation of (3) at z0 would give zero on the left. This contradiction proves M+<M. Interchanging indices treats alpha<beta. In particular this obstruction holds for every interior angle, not just the previously certified intermediate-angle range for equal radii.

## 5. The opposite-sign corner singularities

The same root z0 describes the actual signed equilibrium. Assume alpha>beta. In the initial strip of convergence the transforms are

    S_hat(z) = [d1 L_h1(z)+d2 L_h2(z)]/[1+c L_b(z)],
    A_hat(z) = [d1 L_h1(z)−d2 L_h2(z)]/[1−c L_b(z)].

For |Re z|<z0, |c L_b(z)| <= c L_b(Re z)<1. On Re z=z0, equality in the triangle inequality is possible only for Im z=0, since q_b is strictly positive on all of R. Hence neither denominator vanishes on that line except for the real simple zero of the antisymmetric denominator; L'_b(z0)>0 by evenness and strict positivity. For any compact real substrip of |Re z|<p, L_a(z)=O((1+|Im z|)^−2) uniformly there: integrate by parts twice, with integrable derivatives of exp(Re z x)q_a(x). This decay, compactness, analyticity and simplicity of the real zero imply that there exists a fixed delta>0, z0+delta<p, such that in 0<=Re z<=z0+delta the only pole of either transform is the simple pole of A_hat at z0.

Fourier inversion on Re z=0 is justified by the same quadratic decay and continuity. Shift its inverse Laplace contour to Re z=z0+delta. The horizontal segments vanish by uniform quadratic decay and the shifted integrals are bounded by a constant times exp(−(z0+delta)x) for x>=0. With the convention exp(zx) in the forward transform, the pole contributes minus its residue times exp(−z0 x). Thus

    S(x)=O(exp(−(z0+delta)x)),
    A(x)=C exp(−z0 x)+O(exp(−(z0+delta)x)),
    C=[d1 L_h1(z0)−d2 L_h2(z0)]/[c L'_b(z0)]>0.

By evenness the same estimates hold with |x|. In particular, as r tends to zero,

    g_1(r)=(C/2) r^(z0−3/2)(1+O(r^delta)),
    g_2(r)=−(C/2) r^(z0−3/2)(1+O(r^delta)).

The arclength derivative of the Möbius map has modulus |1+w|^−2, so the physical density d sigma_i/ds equals |1+w|^3 g_i(r). As r tends to zero, s/r tends to 1. After normalizing by tau, the equilibrium arclength densities at 0 are asymptotic to ±C/(2tau) s^(z0−3/2), with exponent strictly between −1 and 0. Reflection in the perpendicular bisector gives identical singularities at 1. Since alpha>beta means radius 1 smaller than radius 2, this proves the claimed sign and radius assignment.

## 6. The symmetric family

For equal radii put alpha=beta=theta/2, h=cos(theta/2), b=1−2h^2, d=(1−h^2)/2. The unique solution has F1=F2=F. The complete exact characterization is

    F+c q_b*F=d q_h,
    F_hat(z)=d L_h(z)/(1+c L_b(z)),
    m=(h+h^2)/(1+h^2).

Then M+=M iff F>=0 on R. The local positive-kernel obstruction in the companion manuscript proves strict inequality for theta in [120 degrees, arccos(−77/100)]. Determining all the symmetric angles is a separate problem; the antisymmetric pole vanishes identically in this family, so the unequal-radius argument does not decide it. Fourier analysis of the scalar resolvent is a natural next step.

## Scope and reproducibility

This is an analytic proof, with no numerical assumptions. The endpoint mass and the moment obstruction can be checked directly from the displayed integral identity. For comparison with the Reuleaux-triangle task: the lens geometry has two circles, not the three equal-radius arcs of that triangle. This theorem therefore extends the broader geometric investigation but is not a second proof of Finch Q4, does not claim to resolve Finch Q5 in general, and is not included in the repository's count of solved original questions. Independent review, a targeted priority search, and symmetric-lens classification remain pending.

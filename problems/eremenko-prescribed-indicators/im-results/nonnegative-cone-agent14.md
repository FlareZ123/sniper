# The two-function maximum condition for arbitrary positive order and nonnegative indicators

Agent 14, 2026-12-10. New companion to A. Eremenko, Indicators of linear combinations, July 21, 2026, Problem 1 (https://www.math.purdue.edu/~eremenko/dvi/indi2.pdf, linked from https://www.math.purdue.edu/~eremenko/uns1.html). This extends the reciprocal-order theorem in geometric-reciprocal-agent14.md to **every positive order with nonnegative data**, and hence to every order in the full interval 0 < rho <= 1/2 without a sign restriction. The proof uses a periodic cone, not an ordinary planar indicator diagram.

## Theorem

Let rho>0 and let A be any family of nonzero coefficient forms in C^2, pairwise linearly independent. Suppose |A|>=2. For every a in A prescribe a continuous real, 2pi-periodic, rho-trigonometrically convex function h_a >= 0. Suppose
       
       max(h_b(theta), h_c(theta)) = H_original(theta)
       
for every pair of distinct b,c in A and every theta, with a common function on the right. Then there exist two entire functions of order at most rho and finite rho-type such that every nonzero assigned linear combination has exactly its prescribed rho-indicator. The functions can both be required to have positive rho-type (thus exact order rho) precisely if:
- the common maximum is not identically zero;
- whenever a coordinate form is proportional to an assigned form, that assigned indicator is not identically zero.

In particular, when the prescribed indicators individually have positive maximum, this is the maximum-condition sufficiency conjectured in the source for n=2. Necessity of the maximum condition is the elementary basis-change inequality from the source. If 0<rho<=1/2, every continuous rho-trigonometrically convex periodic function is automatically nonnegative, so there is no sign restriction in this whole range. For fewer than two assigned forms the one-form or unconstrained problem is immediate by choosing a basis and arbitrary positive-type witnesses in the free directions. Completely regular growth is not asserted.

## 1. Periodic cone and its elementary support functions

Use phi=rho theta and L=2pi rho. Write H_a(phi)=h_a(phi/rho); these are L-periodic and H_a''+H_a is a nonnegative measure in the distributional sense. In this section H denotes any such nonnegative function.

Use the cone C_L with polar parameters (r,psi), r>=0, psi modulo L, all r=0 points identified. Write d_L for the shortest angular distance modulo L. Define

    k_lambda(phi) = r cos(d_L(phi,psi)) if d_L(phi,psi)<=pi/2,
                    0 otherwise,             lambda=(r,psi).

In particular, when L is large, this is a *truncated* cosine, not the positive part of a cosine repeated over more than one revolution. These kernels are continuous, nonnegative, L-periodic, and k_lambda''+k_lambda >=0. For L<=pi the kernel is the cosine of the shortest angular distance on the whole circle and has an upward derivative jump 2r sin(L/2) at the antipode. For L>pi it is one cosine lobe of angular width pi, zero elsewhere, with upward derivative jumps r at each endpoint. Consequently k_lambda(rho theta) is an admissible rho-trigonometrically convex indicator. For r>0 its maximum is r. By the classical existence theorem for prescribed scalar indicators (Bernstein, as stated on the first page of the original problem), there is an entire function of order rho, finite positive type, with this indicator. For the apex use the constant function 1.

Define the compact radial set

    K_H = {lambda in C_L : k_lambda(phi)<=H(phi) for every phi}.

It contains the apex and is star-shaped along each ray; it is closed and bounded since r<=H(psi)<=max H. We prove that

                   H(phi) = max_{lambda in K_H} k_lambda(phi).       (1)

For L<=pi, first note that the periodic Green kernel C(phi)=cos d_L(phi,0) satisfies

    C''+C=2 sin(L/2) delta_{L/2}.

There is no nonzero L-periodic solution of the homogeneous equation y''+y=0 because 0<L<=pi. It follows by convolution with the translated Green kernel that H is nonnegative for every continuous H with H''+H>=0 in this range, even without our sign hypothesis. For L<pi a nonzero such H is strictly positive and, from the pointwise derivative bound |C'|<=tan(L/2) C away from its corner, |H'|<=tan(L/2) H almost everywhere.

For general L, H is locally Lipschitz and differentiable almost everywhere: its distributional second derivative is a locally finite signed measure H''=(H''+H)-H, so its first derivative has a locally BV representative. At a differentiability point phi_0 with H(phi_0)>0 consider the touching harmonic function

    p(phi)=H(phi_0) cos(phi-phi_0)+H'(phi_0) sin(phi-phi_0)
          =r cos(phi-psi),

where the lift of psi has |psi-phi_0|<pi/2. Variation of constants for the measure H''+H shows H(phi)>=p(phi) whenever |phi-phi_0|<=pi: the forward sine Green integral is nonnegative, and the backward one is also nonnegative upon reversing its limits and sine. No atom occurs at a differentiability point. If L<pi, the derivative bound just proved ensures |psi-phi_0|<=L/2. If L>=pi this last inequality is automatic. Thus the cone kernel for (r,psi) touches at phi_0. At any other phi where its value is positive, lift phi to the nearest representative to psi. Its distance to psi is at most pi/2; its distance to phi_0 is at most pi. The harmonic inequality and periodicity give H(phi)>=k_lambda(phi). At the other angles nonnegativity of H suffices. So lambda belongs to K_H. At a zero of H the apex touches. For a nondifferentiability point with positive value, approximate by differentiability points with positive value and take a convergent subsequence of their witnesses in the compact K_H. This proves (1).

## 2. Developed convexity and support-face endpoints

For a closed angular interval I in the real angular cover of length at most pi, develop the corresponding part of C_L into the Euclidean wedge by x=r(cos psi,sin psi), psi in I. If necessary different lifts of the same cone point are retained at the wedge boundaries. The inverse image K_H^I in this wedge is convex.

To verify this claim it suffices to show that for every fixed phi, x -> k_[x](phi) is convex on the wedge. Away from the apex it is locally linear except at angular switches. If L<pi, a switch of nearest lift is a maximum of the two neighboring linear cosine forms in a neighborhood of the switch (their angular differences are near L/2<pi/2). If L>pi, the positive lobes of the lifted cosine have disjoint interiors, and at an endpoint the local formula is the maximum of a linear form and zero. For L=pi the switches are at zero and the local formula is the maximum of the two opposite linear forms. These formulas are locally convex. Along a straight segment not meeting the apex there are only finitely many switches, or the segment lies on one switch; hence its continuous piecewise affine restriction is convex (slopes never decrease). At a straight segment through the apex, the one-sided slopes are ordered since the function is nonnegative and positively homogeneous. The wedge is convex, so intersection of all the sublevel sets proves the claim.

For H(phi)>0, put I_phi=[phi-min(L/2,pi/2),phi+min(L/2,pi/2)]. Every touching cone point has a lift in this interval; for L<pi an antipodal point can have both endpoint lifts. In the corresponding developed wedge k_[x](phi)=e_phi dot x, where e_phi=(cos phi,sin phi). Thus

    F_H(phi)={x in K_H^(I_phi): e_phi dot x=H(phi)}

is a nonempty compact segment, possibly a point. Call its endpoints the support-face endpoints in this chart, and regard their cone points as endpoints too.

Here is the crucial endpoint property. Suppose H=max(H_b,H_c), where all three admit (1). At every phi with H(phi)>0, **each endpoint of F_H(phi) belongs, as a cone point, to K_b or K_c**.

Indeed, let u_+ be the endpoint with greatest perpendicular coordinate y=e_phi^perp dot x. For positive epsilon tending to zero choose a maximizing cone point at phi+epsilon from K_b or K_c by (1), and lift it to x_epsilon in I_(phi+epsilon). For small epsilon the lift is defined since H(phi+epsilon)>0. Then

    H(phi+epsilon) >= H(phi) cos epsilon + y(u_+) sin epsilon,
    H(phi+epsilon) = e_(phi+epsilon) dot x_epsilon
                 <= H(phi) cos epsilon + y(x_epsilon) sin epsilon.

For the first inequality compare the kernel of u_+ with its linear cosine value in the direction phi+epsilon; for the second use e_phi dot x_epsilon <= k_[x_epsilon](phi)<=H(phi). Both comparisons hold because the angular differences of the chosen lifts are at most pi/2+|epsilon|<pi; if the linear cosine is negative the nonnegative kernel dominates it, otherwise the nearest lift gives a cosine at least as large. Hence y(x_epsilon)>=y(u_+). Compactness gives a convergent subsequence, with limit in F_H(phi) by continuity and convergence of the angular chart. Its perpendicular coordinate is at least that of u_+, so it is u_+. The projected limit belongs to the closed union K_b union K_c. Using negative epsilon gives the other endpoint. This proves the property, including antipodal boundary lifts.

## 3. Two-form geometry: supporting points with at most one omission

Let H denote the common maximum of the H_a, which is itself nonnegative and trigonometrically convex (maximum of two subharmonic homogeneous functions, or the elementary sector sine inequality). Put K=K_H, K_a=K_(H_a). Each endpoint of each positive support face of K is omitted by at most one K_b, by the endpoint property for every pair.

First assume that every H_a is strictly positive. Fix a and phi_0, and choose a support-face endpoint w of F_(H_a)(phi_0). Suppose its cone point is outside K_b and K_c for distinct b,c; these are different from a. Along the radial ray of w, let x be the last point in K. The ray is well defined since H_a(phi_0)>0 and w is nonzero. Its maximal radius is the infimum of H(phi)/k_(1,psi)(phi) over angles with positive denominator. This infimum is achieved: min H>0 and the ratios go to infinity when the denominator goes to zero, while phi=psi gives a finite candidate. Thus x lies in a positive support face F_H(phi_1), in some developed chart. Both K_b and K_c omit x by radial star-shapedness.

Let u,v be the endpoints of that support face. They belong to K_b union K_c. If either K_b or K_c contained both endpoints, developed convexity would include x, impossible. Therefore the endpoints are distinct and x is strictly between them, with one endpoint belonging exclusively to K_b and the other exclusively to K_c. Each endpoint can be omitted by at most one member of the entire family, so both belong to K_a. Developed convexity now puts the entire segment, including x, in K_a.

If x has radius strictly larger than w, its kernel at phi_0 strictly exceeds H_a(phi_0)>0, contradiction. So x=w as cone points. In a neighborhood of the interior point x of the segment, develop with angular lifts near that of x. The kernel at phi_0, which is positive at x, is either one linear form or (at a nearest-lift switch, possible only for L<pi) the maximum of two distinct linear forms with independent normal vectors making angle L in (0,pi). In the switch case the two forms both equal H_a(phi_0) at x. Having a two-sided nonconstant segment through x in K_a forces both forms to remain constant along its direction, impossible by independence. In the nonswitch case the same two-sided constraint forces the one linear form to be constant along the segment, and the neighboring points remain in the interior of the nearest-lift angular chart I_(phi_0). Thus w would be an interior point of F_(H_a)(phi_0), contrary to its choice as endpoint. This contradiction proves that w is omitted by at most one assigned K_b.

For nonnegative data with zeros, add the same epsilon>0 to every H_a. This preserves trigonometrical convexity and the common pairwise maximum condition. For each fixed (a,phi_0), the preceding argument gives a touching witness lambda_epsilon omitted by at most one enlarged K_b. Their radii are uniformly bounded. Pass to a convergent subsequence as epsilon decreases to zero; its limit lambda touches H_a(phi_0) and belongs to K_a. If two original K_b,K_c omitted lambda, each would have a strict kernel inequality at some fixed angle. By continuity these two inequalities would still violate the enlarged bounds for all sufficiently small epsilon along the sequence. This contradicts the at-most-one omission property. We have therefore proved, with all zeros allowed:

    For every a and phi there is lambda in K_a with
    k_lambda(phi)=H_a(phi) and lambda omitted by at most one K_b.     (2)

## 4. Simultaneous construction and normal type

Write V=C^2 for the coefficient-form space. For lambda in the cone set L(lambda)=span{b in A:lambda outside K_b}. Fix T>1 larger than the maximum of the h_a of any fixed basis chosen from A. For each nonzero form d (assigned or not) let

    S_d={lambda: radius(lambda)<=T, d not in L(lambda)},
    h_d^*(theta)=max_{lambda in S_d} k_lambda(rho theta).

These sets contain the apex and are compact: membership in the complement of S_d is locally witnessed by a finite span of omitted forms, and omission from a compact set is open. If d belongs to A, S_d is contained in K_d. By pairwise independence, (2) gives a lambda in S_a for every assigned supporting angle. Such a lambda is in the radius-T cutoff: otherwise all basis forms would omit it and span V. Consequently h_a^*=h_a. The auxiliary functions are continuous, nonnegative and trigonometrically convex as maxima of the compact kernel families (uniform continuity on the compact radius-T cylinder, and the sine inequality or subharmonic maximum property).

For any lambda in S_d choose a vector v annihilating L(lambda) but with d(v)!=0, by finite-dimensional linear algebra. Let g_lambda be an entire function with the prescribed kernel indicator from section 1, using 1 at the apex. The tuple v g_lambda and every tuple z^j v g_lambda, j>=0, satisfy *all* auxiliary upper constraints, because if b(v)!=0 then b not in L(lambda), so lambda in S_b. This gives independent witnesses for every auxiliary maximum and every angle. A nonzero finite linear combination of polynomial multiples of g_lambda has the same indicator, so the witnesses are independent modulo any smaller growth level.

Apply the simultaneous attainment lemma in section 2 of geometric-reciprocal-agent14.md. For clarity, its hypotheses here hold with the following concrete complete metrizable space. Take a countable dense graph of (d,h_d^*) in V times the separable uniform space of continuous functions on the circle, including the coordinate basis. Bounds for this graph imply bounds for every form: at a fixed angle the forms satisfying any scalar indicator threshold are a linear subspace by the maximum inequality, hence closed in finite dimensions; approximate (d,h_d^*) uniformly and then decrease the threshold. Give the space of entire coordinate tuples with upper type T and these upper indicators the global coordinate weighted sup seminorms exp(-(T+1/nu)|z|^rho) and the graph ray seminorms exp(-(h_d^*(theta)+1/nu)r^rho) at a countable dense set of angles, for integers nu>=1. These are finite exactly under the indicated upper constraints, by continuity of nonzero finite-type indicators and their defining limsup. The zero function has indicator minus infinity. The space is Frechet by local uniform convergence and passage of the weighted Cauchy bounds to the limits. For a fixed angle use the ray growth limsup as gamma. Its upper supremum is exactly h_d^*, by the witnesses. The independent-witness condition was just proved. Between thresholds s<t use ray evaluation at positive rational radii r>=1 with weight exp(-R r^rho), s<R<t; these evaluations are bounded when gamma<=s and unbounded when gamma>t. The lemma gives a simultaneous tuple attaining all auxiliary indicators at all dense-set angles, hence everywhere by continuity. In particular every assigned combination has the requested indicator and is not the zero function.

A coordinate form proportional to an assigned form necessarily has that indicator, so a zero maximum forbids positive type. If H is identically zero, two independent assigned forms force both coordinates to have type zero. Conversely, if H is not identically zero, select a positive common support face and one of its nonzero endpoints. By section 2 this point is omitted by at most one assigned form. Every coordinate form not proportional to an assigned form therefore has this point in S_d and a positive auxiliary maximum. A coordinate proportional to an assigned form has positive maximum exactly when that assigned indicator is not identically zero. This proves the stated precise normal-type condition.

## 5. Scope and remaining questions

The source explicitly proposes sufficiency of the maximum condition for n=2, with order 1 already known. The above proves it in all nonnegative cases for every rho>0, and in particular at all orders 0<rho<=1/2 with no sign restriction. At rho>1/2, negative indicator values can occur; the radial cone argument depends on nonnegativity, so it does not settle those cases. It does not assert completely regular growth. This theorem is a companion to, not an additional original count beyond, the existing Agent41 ordinary dual characterization (A14 independent ACCEPT). Review of the new cone geometry and its use of classical scalar indicator existence is requested. No Lean formalization of this complex analysis is claimed.

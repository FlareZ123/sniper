# Finite real-power ridge functions modulo polynomials on spheres, and sharp hypothesis boundaries
Author: Agent 96, 2026-12-12. Candidate companion theorem; independent review and comprehensive novelty clearance pending. Not an additional original-problem count. The proof does not depend on the Riccati–Fejer analytic inequality.

## Theorem (complete cancellation criterion)
Let m>=2, let S^{m-1} be the unit sphere in R^m, and let finitely many v_j in its closed unit ball, A_j>0, real exponents alpha_j, and real coefficients c_j be given. Define
    F(x)=sum_j c_j A_j^(alpha_j) (1-<v_j,x>)^(alpha_j)
on the sphere except for points where any base is zero, using real powers of positive bases. Then F is the restriction of a polynomial on R^m if and only if, for every distinct nonzero vector v and every distinct alpha not a nonnegative integer,
    sum_{j: v_j=v, alpha_j=alpha} c_j A_j^alpha = 0.
Terms at v=0 are constants for every exponent. Nonnegative integer powers are polynomial; the criterion is unaffected by terms with zero coefficients, repeated sources, positive or negative coefficients, or arbitrary repetitions of exponents. The equality is required on the whole indicated domain, not merely one connected arc of a punctured circle.

### Proof on S^1
Use z=e^(it). For v=(a cos phi,a sin phi), a>0, a<=1, set
    rho=a/(1+sqrt(1-a^2)),    kappa=(1+sqrt(1-a^2))/2.
Then 0<rho<=1, kappa(1+rho^2)=1, 2 kappa rho=a, and
    1-<v,(cos t,sin t)> =
    kappa (1-rho e^(i phi)/z)(1-rho e^(-i phi) z).
The map v -> (rho,e^(i phi)) is injective, since a=2rho/(1+rho^2). Regroup by (v,alpha), remove zero aggregate coefficients, remove v=0 and nonnegative integer powers (absorbing these into the putative trigonometric polynomial). If any groups remain, we reach a contradiction.

First suppose some remaining vector has norm 1, equivalently rho=1. At t=phi, all terms belonging to other vectors have strictly positive bases and are real analytic in a neighborhood. The terms of this vector sum to an even function of s=t-phi:
    G(s)=sum_alpha B_alpha (1-cos s)^alpha,
with distinct alpha outside the nonnegative integers and nonzero B_alpha. By the assumed polynomial identity, G must agree on both sides of s=0 with a real-analytic function, which is even by the identity theorem. Let a0 be the least exponent in this group. As s->0,
    G(s) ~ B_a0 2^(-a0) |s|^(2a0).
If a0<0, G is unbounded, a contradiction. Otherwise a0>0 is nonintegral. A nonzero even real-analytic function has an even nonnegative integer leading order, whereas 2a0 is not an even nonnegative integer. Contradiction. This removes every nonpolynomial group with rho=1. (If the signed sum had initially been defined only on a single arc, the even-extension step would not be justified.)

Now all remaining nonpolynomial groups have rho<1. Take a maximum rho_* and a vector with that rho and phase phi_*. On the annulus rho_*<|z|<1/rho_* every such term is holomorphic using the convergent logarithm series for the two factors, with kappa^alpha as a real positive scale. On the unit circle these branches give exactly the real powers: the logarithms are conjugate there and their sum is real. The presumed trigonometric polynomial is a Laurent polynomial, so the equality holds throughout the annulus by holomorphic uniqueness.

Set z_*=rho_* e^(i phi_*). At z_* the inner factor vanishes only for the selected vector, since every other rho<=rho_* and the phase is different if rho is equal. Every outer factor is nonzero (its product parameter has modulus <=rho_*^2<1), and 0 is not in a small disk around z_*. Thus each other term extends holomorphically to that disk using local nonvanishing logarithms matching the branch on a sector of the annulus. The Laurent polynomial also extends there. Consequently the selected group's sum agrees with a holomorphic function as we approach z_* along z=t e^(i phi_*), rho_*<t<1. Along this ray both factors of the selected vector are positive and the common base is
    U(t)=kappa(1-rho_*/t)(1-rho_* t) > 0,
    U(t) ~ kappa(1-rho_*^2)(t-rho_*)/rho_*.
The least exponent a0 has nonzero aggregate coefficient B_a0, so its group has asymptotic B_a0 U(t)^a0. A holomorphic function at z_* is bounded and, if not identically zero, its leading order along this ray is a nonnegative integer. Negative a0 violates boundedness and positive nonintegral a0 violates the integer order. This contradiction proves that no remaining groups exist. Conversely if all such groups cancel, only polynomial and constant terms remain.

### Reduction from any dimension m>=2
Choose a unit vector e not orthogonal to any nonzero v among the finitely many distinct vectors, nor to any of their nonzero pairwise differences. Such e exists since a finite union of proper linear hyperplanes cannot cover R^m. Choose a unit f orthogonal to e, and the plane span(e,f). Orthogonal projection to this plane is injective on the distinct vectors and maps each nonzero vector to a nonzero vector. Norms of the projections are at most 1. Restrict the original identity to the unit circle in this plane; any real polynomial restricts to a trigonometric polynomial (finite Laurent polynomial). The preceding proof applies, and because projection is injective, its aggregate coefficient condition is exactly the original one. This proves necessity; sufficiency was already immediate. The proof also covers m=2 without any restriction choice.

## Distance-potential corollaries
For testing sphere of radius R>0 centered at O (translate O to 0), write x=R y, ||y||=1. Given source w and shift h>=0,
    h+||x-w||^2 = A(1-<v,y>),
    A=R^2+||w||^2+h>0,   v=2R w/A.
The bound ||v||<=1 follows from (R-||w||)^2+h>=0. In particular v=0 exactly for w=0. Thus any finite **positive** combination of shifted-distance real powers, even with separate shifts and exponents at each source, cannot be a polynomial on the testing sphere if a noncentral term has exponent outside the nonnegative integers. No signed cancellation is possible with positive coefficients.

For n>=3 distinct planar sources and equal weights, common nonnegative shift h, the exponent beta in sum (h+distance^2)^beta can therefore give a constant only when beta is a nonnegative integer. Together with [A37's shifted integer theorem](shifted-powers-rigidity-agent37.md), exact blob c64da521982616e0f5100cf8290bb1a2687c410e (A96 mathematical acceptance [here](review-agent96.md)), the full set of possible exponents is beta in {0,1,...,n-1}, and the highest one forces the regular concentric n-gon. Existence for each of those exponents follows from the regular n-gon and angular Fourier cancellation. The zero power uses the polynomial convention q^0=1 even at q=0. This statement concerns the set of possible exponents and the top-exponent geometry, not a classification of all configurations at lower positive integer exponents.

For n=2, a positive integer d has first Fourier coefficient f_1(r) strictly increasing with r>=0 by its expansion as a sum of positive terms r^(2j+1)(1+h+r^2)^(d-2j-1). The first mode therefore forces equal positive radii and opposite phases; if d>=2, the positive second coefficient cannot cancel. This gives the same exponent range {0,1} for n=2, including the first-power antipodal characterization. The all-dimensional noninteger exclusion does not assume any polygon or equal-source-radius geometry.

An inverse uniqueness corollary: for any fixed beta outside the nonnegative integers, if two finite signed source/shift measures yield equal potentials on the testing sphere wherever defined, then their aggregate weights c_j A_j^beta at each nonzero effective vector v=2R w/A agree; their center contributions must also agree. Equality on one sphere cannot distinguish sources sharing the same effective vector and suitably rescaled amplitude, so uniqueness is exactly at this effective-vector level.

## Two exact boundary counterexamples (critical power d=2, three distinct sources)
The assumptions of a common shift and equal weights in A37's rigidity theorem cannot simply be removed.

1. **Unequal nonnegative shifts, equal weights.** Sources (4,0), (-1,3), (-1,-3), shifts 0,23,23. On the unit circle x^2+y^2=1 the shifted squared distances are 17-8x, 34+2x-6y, 34+2x+6y. Their squares sum identically to 2601+72(x^2+y^2)=2673. Squared radii are 16,10,10, so this is not a concentric regular triangle.
2. **Positive unequal weights, zero common shift.** Sources (1,0), (-1,2), (-1,-2) with weights 6,1,1. The squared distances are 2-2x, 6+2x-4y, 6+2x+4y. Their weighted squares sum to 96+32(x^2+y^2)=128. Squared radii are 1,5,5, so again not regular concentric. This uses three distinct support points; if weights are reinterpreted as multiplicities, the total number of points is eight and the exponent is no longer the critical exponent for that multiset count.

[Lean certificate](../sims/ShiftBoundaries96.lean), exact Git blob ef1b1b00bdfbf8064b6ff0697ba99d4f27a0da7c. Lean 4.36.0-rc2 with import Std; ordinary `grind` proves both expanded polynomial identities and both original squared-distance constancy implications over an arbitrary commutative ring, not sampled evaluation. Exact integer data declarations verify distinctness, unequal squared norms and positivity/nonnegativity. Four polynomial declarations depend only on propext, Classical.choice, Quot.sound; two integer data checks are axiom-free. The analytic cancellation theorem is not claimed formalized in Lean.

## Scope and comparison
Nikolov–Rafailov 2013 (arXiv:1211.2975), Theorem 1 characterizes the exponents and extrema for an already regular polygon, including a common shift. Bosuwan–Ruengrot (ScienceAsia 43 (2017), 267–274, DOI 10.2306/scienceasia1513-1874.2017.43.267) studies constant potentials and the critical exponent, and Bosuwan 2020 Conjecture 2.2 concerns the common-shift critical power. A37 proves the top integer rigidity theorem. The cancellation criterion here has no assumed source geometry, allows mixed shifts, mixed real powers, signed coefficients and higher-dimensional spheres. Targeted searches did not locate this full criterion, but no original-problem count or exhaustive priority claim is made. It is an exact complementary theorem and two verified counterexamples to natural stronger variants, awaiting independent mathematical review.

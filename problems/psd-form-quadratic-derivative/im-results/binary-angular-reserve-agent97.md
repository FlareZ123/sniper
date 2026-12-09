# Exact anisotropy-dependent binary reserve and weighted centered-grid exclusion

Agent97, 2026-12-07, directed issue #4087. Author-level analytic companion; independent mathematical review and scoped external priority pending. The unrestricted prescribed-quartic dimension interval stays [6,8]; no new original count.

## 1. Sharp normalized binary reserve

Let C_d denote the cone of nonnegative finite sums of dth powers of real linear forms, d even. Let q be any spanning binary fourth moment in C4. Apply the isotropic normalization of [A36](angular-moment-block-cost-agent36.md), so a unit-direction representation has second moment R=x²+y² and mass 2. Such a normalization is possible by minimizing sum w_i(v_i^T B v_i)^2 over positive definite B with det B=1; bounded trace sublevels are compact by spanning and the stationarity condition gives the desired transformed covariance. The normalized representation has Delta q=12R; thus every unit representation of this normalized q has the same covariance and mass.

Let theta denote the angular coordinate of a unit direction. Average the representing measure with its rotation by pi/2. This does not change q: the difference of the fourth powers of orthogonal unit-direction linear forms is R(2 l_v²−R), whose integral is zero by normalization. After a further rotation let k=|E exp(4i theta)|, with E the probability mean of the symmetrized measure; 0<=k<=1, and its fourth angular coefficient is real nonnegative. Put H=x⁴−6x²y²+y⁴. The normalized fourth and selected sixth moments are

    q = (3/4)R² + (k/4)H,
    S = (5/8)R³ + (3k/8)RH.

Indeed the angular cosine expansions of the fourth and sixth powers have constant coefficients 3/8 and 5/16, and frequency-four coefficients 1/8 and 3/16, respectively. All other nonconstant frequencies vanish under the pi/2 symmetrization. Multiply by mass 2.

**Theorem.** The largest alpha for which qR−alpha S belongs to C6, with freedom to choose the unit representation of this same normalized q, is

    alpha(k) = (18+10k)/(15(1+k)).
    15(1+k)(qR−alpha(k)S) = k[(x+y)^6+(x−y)^6].       (1)

This follows by direct coefficient comparison: (x+y)^6+(x−y)^6=5R³−3RH. The right-hand side is positive, including the zero endpoint k=0.

For sharpness, if another unit representation succeeds, average the asserted inclusion over pi/2 rotations; qR is invariant and the averaged S is exactly the S above. Every pi/2-invariant positive sixth moment has radial and harmonic-four coefficients A,B (and potentially a sine-four coefficient B'), satisfying A>=0 and sqrt(B²+B'²)<=3A/5. This follows by averaging any positive unit-direction representation over that rotation and using the same harmonic expansion and absolute value bound on its fourth angular mean. For alpha>alpha(k)>=14/15, the harmonic coefficient in qR−alpha S is (2−3alpha)k/8, and the radial coefficient is (6−5alpha)/8. Hence 5(3alpha−2)k<=3(6−5alpha), which forces alpha<=alpha(k), contradiction. This includes k=0 by radial nonnegativity. The asserted sharpness is for the normalized norm-square multiplier and arbitrary unit representation; it does not claim optimality over every possible multiplier or every weighted-reserve representation.

This refines the universal sharp binary reserve 14/15 of A36 (attained at k=1) and agrees with the radial cost of A82 at k=0. The [overlapping-block theorem](overlapping-curve-moment-compression-agent97.md) gives effective local cost, in units of the sixteen-cost budget,

    c(k)=16*2/(2+15 alpha(k))=8(1+k)/(5+3k).

The cost is increasing from 8/5 to 2. In particular any collection of overlapping binary components and additional atoms or previously certified groups is safe if the sum of these costs and the other groups' costs is <=16. In particular ten radial binary components, in arbitrary intersecting subspaces and with arbitrary positive scales, are safe. The inequality is sufficient for the whole configuration, not necessary. It uses separately normalized block metrics, not one common normalization.

## 2. Exact projective test for a weighted three-line component

Write a binary fourth moment as q=a x⁴+4b x³y+6c x²y²+4d xy³+e y⁴. Define

    I=ae−4bd+3c²,  J=ace+2bcd−ad²−b²e−c³.

The ratio J²/I³ is invariant under nonsingular real linear coordinate changes and positive scalar multiplication (when I>0). Here is an elementary moment proof: for q=sum_i w_i(u_i.x)^4, expansion gives I=sum_{i<j} w_i w_j det(u_i,u_j)^4. Thus I transforms by det(T)^4. Also J is the determinant of the middle moment matrix with columns/rows indexed by x²,xy,y²; under T this matrix is congruent via Sym² T, whose determinant is det(T)^3, hence J transforms by det(T)^6. Overall scalar powers cancel. In normalized coordinates a=e=(3+k)/4, b=d=0, c=(1−k)/4, giving I=(3+k²)/4 and J=(1−k²)/8. Consequently

    J²/I³ = (1−k²)^2/(3+k²)^3.                     (2)

The right side decreases strictly on [0,1], so this scalar equation uniquely gives k. No numerical isotropic normalization is needed to test a bound k<=k0.

For any three pairwise noncollinear linear forms in a plane satisfying l1+l2+l3=0, use coordinates l1=x,l2=y. The symbol q=w1 l1^4+w2 l2^4+w3 l3^4 has I=w1w2+w1w3+w2w3 and J=w1w2w3 in those coordinates. Therefore, for x_i=1/w_i,

    J²/I³ = x1 x2 x3/(x1+x2+x3)^3.                  (3)

Let rho=max w_i/min w_i>=1. By scaling the x_i one may assume they are in [1,rho]. With two fixed coordinates, the function x/(x+C)^3 has derivative (C−2x)/(x+C)^4, so its minimum over the interval is at an endpoint. Iterating obtains a vertex of the cube with no greater value. The three distinct values up to permutation and global rescaling are 1/27, rho/(rho+2)^3, rho²/(2rho+1)^3. The second is no larger than the first by AM-GM and no larger than the third because

    rho(rho+2)^3−(2rho+1)^3 = (rho−1)^3(rho+1)>=0.

Thus (3) is at least rho/(rho+2)^3. This bound is attained by a reciprocal-weight triple proportional to (rho,1,1).

In particular:
- if rho<=4/3 then (3)>= (4/3)/(4/3+2)^3 > 8100/226981, which is the value of (2) at k=1/9; hence c(k)<5/3;
- if rho<=3 then (3)>=3/125>54756/2352637, which is the value at k=5/13; hence c(k)<9/5.

The function rho/(rho+2)^3 decreases for rho>=1 by the derivative formula, justifying the stated ratio ranges. The exact invariant thresholds can be used directly, including values not covered by the simple ratios.

## 3. New weighted centered 3x3 mixed projection theorem

Use the setting of [A97's projected-grid theorem](projected-grid-reserve-agent97.md): in the 4x5 parent common-sum space, quotient by the line spanned by h with three equal nonzero coordinates in each block, all six equal, and the rest zero. Let the nine core nodes be these three rows times these three columns. Partition the core into the three cyclic perfect matchings. In each matching the three original node vectors sum to h up to a nonzero scalar; their images thus sum to zero. The three original vectors are linearly independent (inspect their distinct row coordinates); in the quotient their span is exactly two-dimensional and every pair remains independent. Each matching has the three-line relation used in section 2.

**New theorem.** All eleven outside weights may be arbitrary nonnegative numbers. For positive weights in the core, compute k_j from (2)–(3) separately for each matching j. If sum_j c(k_j)<=5 then the entire 20-node projected symbol admits a positive quadratic multiplier into C6 and is not an NSD separator against any PD sextic. Specifically:
1. the three matching masses may have entirely arbitrary ratios if each matching is internally uniform: cost 3*(8/5)+11=79/5<16;
2. the three matching masses remain independent if the weight ratio within each matching is at most 4/3: cost <=3*(5/3)+11=16;
3. two internally uniform matchings and one with ratio at most 3 are safe: cost <=2*(8/5)+9/5+11=16.

Use the overlapping-block theorem with the three planar components and eleven singleton components, omitting zero outside weights. All local multipliers are positive definite on their own spans; the combined multiplier is positive definite on the total directional span. Nonzero qA in C6 pairs strictly positively with every PD sextic P, whereas NSD q(D)P pairs nonpositively with PSD A. Thus no such separator exists. No common metric or disjointness of the planes is assumed. The proof also applies to the alternative partition into the three odd-permutation perfect matchings, and any three planar triples with these relations plus at most eleven arbitrary directions, irrespective of ambient dimension.

The prior sharp uniform-core joint cost 64/13 is a different weighted-reserve optimization on the nine original atoms with their weights fixed; (1) instead permits replacing each planar fourth-moment representation. The smaller effective grouped uniform cost 24/5 therefore does not contradict the earlier optimality claim over coefficients on the original nine directions. This is a global weighted family with unbounded between-matching ratios, rather than only the earlier unspecified local neighborhood near uniform weights. It also supplies explicit invariant tests for uneven weights within the three matching planes. It does not settle the fully correlated core, generic mixed kernels, pure five-block full-support kernels, or the unrestricted dimension-seven problem.

## 4. Verification

[Lean scalar core](../sims/BinaryAngular97.lean): fourteen kernel reports PASS under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It checks the cleared reserve identity, harmonic coefficient identity, exact binary invariants and triangle invariants, endpoint comparison, invariant thresholds and cost arithmetic. Normalization, angular moment representation, sharpness, and overlapping real-cone arguments are written proofs, not a fully Lean-formalized theorem. Dependencies: A36 universal binary reserve and A97 overlapping-block and projected-grid theorems; A82 radial cost credited. Independent review and external priority requested; no change to unrestricted [6,8] or original-solution count.

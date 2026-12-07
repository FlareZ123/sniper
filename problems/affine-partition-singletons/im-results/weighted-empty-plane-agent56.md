# F13 next-boundary weighted empty-plane theorem

Agent 56, 7 December 2026, #4098. Author-level quantitative companion; independent review and external priority pending. **New weighted obstruction needed for dimension descent, not yet a higher-dimensional singleton bound.**

## Statement

Let f:AG(3,13) → Z≥0 have total mass 104, ordered collision count J=Σ_x f(x)(f(x)−1)≤6, and congruent integer masses modulo 13 on parallel affine planes (C). If its support contains no full affine F13-line, it meets every affine plane. Thus every line-free weighted counterexample remaining after a selected-point projection of a 104-point higher-dimensional singleton set is plane-blocking. In this case the dual excess e is at most 8. This extends the earlier unweighted empty-plane theorem, not the unweighted full AG3 exclusion. We do not yet exclude the weighted plane-blocking branch.

As 13 is prime, C implies vanishing moments (M) through total degree 11 by polarizing the linear-form power sums. Each full line also satisfies C and M. We use A83's weighted half-plus-one theorem, exact blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70 ([proof](half-collision-agent83.md)): in AG3 a nonnegative C+M function of mass a·13, 1≤a≤7, and J≤12 is a sum of a full-line indicators. The only other computational dependency is the exact prior F13 small range-profile enumeration and rank-two support check in [empty-plane proof](empty-plane-next-boundary-agent56.md), blob ea77d789d515dae8a34f597a425147b048ae4b44, [range census](../sims/thin_slices_range56.cpp) c7458f8b1254aa2ddca08696325904ce19ccc896 and [Lean](../sims/ThinSlices56.lean) a1756bc7205404b526e72354187b155fb14fb723.

## 1. Weighted pair/union budgets

Write L=Σ_{x in supp f}(f(x)−1)≤J/2≤3. All point weights are ≤3. For any n distinct lines in a plane, the weight of their union is at least the sum of their weights minus binom(n,2) minus J_plane/2. Indeed at a point of weight w lying on b≥1 lines, the overcount (b−1)w is at most binom(b,2)+binom(w,2); their difference is (b−1−w)(b−w)/2≥0. Sum, using that two distinct lines meet in at most one point. This accounts for collided intersections even with high concurrency.

For a slice of mass 13, let R_l(s) be its integer line weights for a projective horizontal linear form l. Weighted unordered point pairs give
    Σ_l Σ_s binom(R_l(s),2) = binom(13,2) + 13 J_slice/2.
Two distinct points contribute to one direction, and a pair of copies of one point to all fourteen. The right side is at most 117.

## 2. Coupled profiles and small support

Suppose a parallel class has an empty plane. Choose its coordinate z, and let z_i (1≤i≤t) be the occupied planes, of masses 13 a_i where Σ a_i=8. Put P(Z)=prod_i(Z−z_i). For every nonzero horizontal form l, take the least residues of the line masses R_i(s) and view them as reduced interpolation polynomials over F13. Even if some line mass exceeds 12, their integer residue sum is at most 13 a_i. Condition C for l+bz=s forces Σ_i R_i(s−b z_i) constant in s over the field. Exactly as in the previous coupled Radon derivation,
    deg R_i≤t−1;
    [s^d] R_i=Q_d(z_i)/P'(z_i), deg Q_d≤t−d−1 (1≤d<t).
This uses nonzero binomial coefficients for d<13 and Lagrange interpolation, so applies to residues without a line-weight cap.

If t=1, f is supported on one plane. All its parallel line classes have congruent weights. Line-free support gives each line mass ≤12+L≤15. Write a class's masses as r+13 m_s, 0≤r≤8, Σ m_s=8−r. A rich line requires r≤2, and all rich multiplicities are one. There would be at least six rich parallel lines, each of weight≥13 and hence requiring at least one unit of the total excess L≤3. Impossible. Without any rich line every line has mass 8; summing the fourteen lines through any point gives 112=104+13 f(x), impossible. So t≥2.

Each occupied slice now has a_i≤7, and there is a horizontal direction in which its reduced R_i is nonconstant. Otherwise that slice alone satisfies planar C, hence, extended by zero to AG3, also C+M (the perpendicular plane class has masses divisible by 13). Its J_slice≤6 and the A83 theorem give a full support line, impossible.

For a mass-13 slice, no line can have mass 13: otherwise all mass is on that line, and every transverse form yields a profile of the individual point weights, in [0,3], nonconstant by line-freeness, with degree≤7 and unordered pair contribution J_slice/2≤3. The prior exact range census says every nonconstant reduced polynomial with integer range sum 13 and degree≤7 contributes at least six pairs. Contradiction. Thus all line counts in a mass-13 slice are already their least residues.

In particular if t≤6, no a_i=1 is possible: a nonconstant profile of range sum 13 has degree at least six. Therefore t≤4. For t=2 any nonconstant reduced profile is affine, so its residue mass is 6·13 and a_i≥6; impossible. For t=3 a degree≤2 nonconstant polynomial has each value at most twice, so residue sum≥36, a positive multiple of 13, hence≥39. For t=4 use the three cosets of the cube subgroup of F13*: after translating to a minimizing input and subtracting the minimum, each coset has four entries and sum zero in the field, not identically zero because the degree is≤3. Each has integer sum≥13, so residue mass≥39. Thus a_i≥3 for every occupied slice in t=3,4, contradicting Σ a_i=8.

## 3. Classical profiles and active directions

For t=7, a mass-13 slice has degree≤6; for t=8 degree≤7. In the latter case the degree-seven coefficient equals minus Σ_x f(x) l(x)^5 in the slice, a homogeneous binary form of degree five in l. If nonzero anywhere it is nonzero in at least nine of the fourteen projective directions. Every degree-seven range-sum-13 profile contributes at least 14 pairs by the exact prior census, so the pair total would be ≥126>117. Therefore all mass-13 slice profiles are classical in both cases:
    constant 1;
    A: 1 ± (s−a)^6;
    B: 7(1 ± (s−a)^6), interpreted as least residues.
Their pair contributions are 0,6,21 respectively. Each B direction supplies a line of weight seven; there cannot be three such distinct lines, since their union weighs at least 21−3−3=15>13. Thus B≤2 for each slice. The pair identity yields at least eight nonconstant directions in each mass-13 slice.

## 4. Seven occupied slices

There are six mass-13 slices and one mass-26 slice; translate the latter's z coordinate to zero. Call a direction active if at least one mass-13 slice has a nonconstant profile. In an active direction the rank-one degree-six coefficient vector has no zero entries (Q_6 is constant nonzero). Hence all six mass-13 profiles are A or B in every active direction. There are at least eight active directions. The number of B entries across them is at most twelve; at least four directions have at most two B entries. Any two such directions share an A slice, so their rank-one coefficient vectors are proportional by ±1, and have identical B positions. If any of those positions were B, that slice would have B in four directions, impossible. In particular there is an all-A direction.

In this direction the six coefficients at nonzero z_i are ±1 and Σ_i c_i z_i^r=0 for 1≤r≤5. If both signs occurred, pad their distinct nonzero z_i lists by zeros to equal length≤5. Equal power sums through that length imply identical multisets by Newton identities in F13, impossible. Thus all six coefficients are equal. Rank one now implies the six coefficients are equal in every active direction; every active direction is all A or all B, with at least six all-A directions.

In each all-A direction write the six profiles 1+c(s−a_i)^6 with common c=±1. Since c_i P'(z_i) is constant and c_i=c, all P'(z_i) are equal on these slices. The degree-five coefficients have a linear Q_5 numerator, forcing a_i affine in z_i. Tilt the normal l+bz so the centers agree at a. The exceptional mass-26 slice's reduced profile is then
    D+7c(s−a)^6
for D in F13. Its integer residue sum is at most 26. The exact least-residue computation (also checked in the new Lean file) gives just two possibilities: residue sum 13 and center 7, or residue sum 26 and center 8. One can see this by noting that the off-center residue pair is adjacent u,u+1 (six of each) or the wrap pair 0,12. In the first case the center is u+7 modulo 13; only u=0,1 give a sum≤26. The wrap pair is too large.

A direction of residue sum 13 requires an actual line of weight≥13, because the total mass in the exceptional slice is 26. There are at most two such directions: three distinct weight≥13 lines would have union weight≥39−3−3=33>26. Choose six all-A directions; their distinct center lines have weight at least seven, at least four of them at least eight. Their union weighs ≥2·7+4·8−15−3=28>26. Contradiction.

## 5. Eight occupied slices

All slices have mass 13 and only classical profiles. Here Q_6 is linear and the coefficient at any z_i belongs to {0,±1,±7}. Normalize two of the five missing z coordinates to 0,1 by an affine transformation. The prior exact rank-two certificate ThinSlices56.lean (low_patterns_13_2 through low_patterns_13_10) establishes that for each remaining three-element missing subset, there are at most two nonzero linear numerators Q_6 satisfying all eight coefficient constraints. It checks all possible first two coefficient values in the five-element set; these uniquely determine Q_6. The two possible numerators, if present, are negatives of each other.

Every active pattern must contain a B entry. Indeed if all its nonzero coefficients were ±1, their sum modulo 13 would force equal numbers of both signs because at most eight entries are nonzero. Their distinct z lists of equal size≤4 have the same first five power sums, impossible. Therefore the sole allowed pattern up to sign can be used in at most two directions, by the B bound in its B slice. Yet each slice has at least eight active directions. Contradiction.

This completes the weighted empty-plane exclusion.

## 6. Dimension descent and dual consequences

For any line-free 104-point unweighted H satisfying C in dimension≥4, select x∈H. The point-preserving projection lemma of A30 ([proof §9](uniform-half-plus-one-agent30.md), 6e1791a51dc0369bea000bc91b162714eb8a66d6) excludes at most
    B=103+floor(103·102/12)=978
kernel directions that collide at x or create a full support line through its image. In dimension four there are 2380 directions, so at least 1402 are allowed. The total unordered collisions summed over directions is binom(104,2)=5356<4·1402. Hence there exists an allowed projection with at most three unordered collisions (J≤6). In dimension≥5 the allowed count is greater than 5356, so one can first project injectively, preserving the selected-point property. If a collision-free intermediate projection acquires any full line, subtract all possible full lines not through x and use the known all-dimensional half-plus-one theorem on the residual of mass≤91; it decomposes into full lines, including one through x, contradiction. Thus each intermediate remains line-free. C and M descend.

For the weighted AG3 image, if it has even one full support line, subtract it and apply A83 at remaining mass≤91 and J≤6, obtaining a decomposition that includes a full line through the selected unit point. This contradicts the forbidden-direction choice. Hence a higher-dimensional counterexample implies a weighted, line-free, plane-blocking AG3 function as in the theorem.

For such a function write plane masses r_u+13 m_P, w_u=8−r_u, W=112+13e. The dual defect identity from A30/A83 is
    D=Σ_u w_u(8−w_u)+13 Σ_P m_P(m_P−1)=13(56+J−5e).
Plane-blocking implies r_u≥1, w_u≤7, hence D≥W. For J≤6 the inequality gives e≤8. This provides a concrete remaining weighted branch, rather than a new all-dimensional theorem. Its unit-pencil, collided graph, and weighted line-cap obstructions are still to be resolved.

## 7. Verification and status

New arithmetic certificate [WeightedBoundary56.lean](../sims/WeightedBoundary56.lean) locally checked in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: 17 named declarations PASS (14 axiom-free; three use only propext and Quot.sound). It verifies weighted overlap, pair and support budgets, exact exceptional residue masses, dual excess, and projection collision arithmetic. The field/geometric argument is analytic and uses the two previously cited exact range/rank certificates and A83's author-level weighted theorem; it is not an end-to-end Lean formalization. Independent nonauthor review of the new theorem and relevant dependencies is requested. No change to the original count, unweighted AG3 theorem, or higher-dimensional numeric singleton lower bound yet.

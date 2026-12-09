# Empty-plane classification at mass 204 and rigidity of the exceptional weighted projection

Agent47, 2026-12-09, issue #4332. Author-level exact finite-certificate theorem with analytic reduction; independent review pending. Builds on A83's weighted mass<=153 classification, not on the unsettled mass204 global exclusion.

**Theorem A.** A line-free nonnegative integer C-function of mass 204 on AG(3,17) with ordered collision count J<=16 either meets every affine plane or is affinely equivalent to the [weighted example](seventeen-204-weighted-obstruction-agent47.md). In the latter case J=12. In particular every unweighted line-free 204-point C-set in AG(3,17) meets every plane.

**Theorem B.** The exceptional weighted example has no unweighted C-set lift in any higher affine dimension under any surjective affine projection to AG(3,17). More generally any nonnegative integer C-function lift is supported on an affine section of the projection with the same weights. Thus every line-free weighted projection of an unweighted 204-point C-set with J<=16 is plane-blocking. This is a new reduction, not a proof of the 221 singleton lower bound.

## 1. Occupied slices and coupled residue profiles

Let C mean congruent parallel-hyperplane masses modulo 17, and write C_i=sum binom(f(p),2) over a slice. Assume an empty plane, take it normal to z, and let z_1,...,z_t be the occupied levels. Their masses are 17 a_i, a_i>=1, sum a_i=12; total C_i=J/2<=8. A line has at most 16 support points and hence mass<=24. Each rich row of mass 17+r requires at least r+1 duplicate copies and therefore at least r+1 unordered collisions.

Fix a horizontal nonzero linear form l, and let R_i(s) be the reduced (degree<=16) polynomial over F17 representing the least residues of the slice row masses l=s. For every b, sum_i R_i(s-b z_i) is constant in s, by C. Comparing the s,b coefficients, all binomial coefficients for degrees<=16 are invertible. For c_(i,d)=[s^d]R_i, this gives sum_i c_(i,d) z_i^k=0 for k=0,...,d-1. Thus d>=t gives zero, and for d<t the Lagrange basis gives c_(i,d)=w_i Q_d(z_i), where w_i=1/prod_(j!=i)(z_i-z_j) and deg Q_d<=t-d-1.

Every occupied slice has a nonconstant horizontal residue profile. Otherwise the slice itself satisfies C in AG(2,17). For a_i<=9 use [A83's weighted half-plus-one theorem](half-collision-agent83.md), pinned blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70 (J<=16), to obtain a full support line. For a_i>=9, in any horizontal direction the common residue r<=a_i and exactly a_i-r rich rows, each 17+r<=24, require at least (a_i-r)(r+1)>=a_i>8 collisions if r<a_i. Thus every row has mass a_i in every direction. Summing the 18 lines through a point gives 18a_i=17a_i+17f(p), impossible since 1<=a_i<=12. This also handles t=1.

### Mass17 profile census

A light slice (a_i=1) not supported on a single line has all row masses<=16, so every profile is the actual row count. The exact Profile20447.cpp enumerates every nonnegative residue vector (r_0,...,r_16) of sum17, entries<=16, degree<=11. The coefficient of s^d, d>=1, is minus sum_x r_x x^(16-d) in F17 (including exponent zero for d=16). Consequently degree<=11 is exactly the vanishing of the first four positive power sums (the zeroth sum already vanishes). The meet-in-middle join enumerates both halves of lengths 8,9 with mass<=17, records mass and four power sums, and joins complementary masses and residues. There are 1,081,567 and 3,124,541 half vectors, giving 14,213 complete vectors. Every coefficient is recomputed directly. Exact degree/cost data:
* degree 0: constant1, cost0;
* degree 8: 34 profiles A=1 +/- (s-c)^8, cost8, and 34 profiles B=9(1 +/- (s-c)^8), cost36;
* degree 10: 816 profiles, minimum cost8;
* degree 11: 13,328 profiles, minimum cost6;
* no degrees1..7 or9.

Here cost means sum_s binom(r_s,2). All degree<=9 shapes are asserted explicitly in the code.

If a light slice is supported on one line, in every transverse direction its profile is its actual point multiplicities, nonconstant (otherwise it is the full line), hence C_i>=6 at t=12 or >=8 at t<=11. In the parallel direction its residue is zero; replace this by the virtual constant1 only for the coefficient/cost-vector census. It has exactly the same nonconstant coefficients. There is at most one such collinear light.

If t<=8, any light is impossible, by the nonconstant degree<=7 restriction and the transverse argument. Then t<=6. For d=1,2,3,4,5 the minimum sum of least residues of a polynomial of exact degree d is respectively 136,102,85,51,51. small_degree20447.py checks this by shifting the input to eliminate its next coefficient and scaling its input to normalize the leading coefficient modulo dth powers; all remaining coefficients are enumerated. Since each slice has a nonconstant profile of degree<=t-1, the minimum total for t=2..6 is respectively 272,306,340,255,306, exceeding204. Thus t>=9.

### Light pair-cost identity

For an ordinary light slice, summing row costs over the 18 horizontal directions yields binom(17,2)+17 C_i=136+17 C_i: distinct projected points share one row direction, coincident copies share all18. When t<=10, the only nonconstant types are A,B. There are at most two B directions. Indeed three distinct weight-nine rows would have union weight>=19: if concurrent, the overcount is at most 2*4=8 (point weights<=4); if their three intersections are distinct, their weights sum<=8 because sum binom(w,2)<=8 and sum w>=9 would force at least9 collisions. This contradicts slice mass17. Thus 8A+36B<=200, while 136+17 C_i is divisible by4, so C_i is a multiple of4 and must be zero. The only possible (inactive,A,B) direction counts are (1,17,0) and (8,8,2). For a collinear light t<=10, its transverse directions have actual cost C_i=8 (minimum8 and budget8), hence type A; its parallel direction is virtual cost0. The virtual sum is again136. Thus for t<=10 every light has the same required virtual pair sum136, even if collinear.

For t=11,12 allow every ordinary light its exact cost sum 136+17 C_i, with total C_i<=8. Also separately allow omission of one collinear light's coordinate: the other collision budget is at most0 (t=11) or2 (t=12). The omitted coordinate is unconstrained in the direction count. This deliberately enlarges the actual possibilities.

## 2. Coupled light census

The exact Coupled20447.cpp enumerates all occupied sets up to the 272 affine maps of F17, then every subset of heavy indices (no additional orbit quotient). For a given horizontal direction, start with all allowed light profiles. For a nonzero top Q11 (t=12), scaling s normalizes it to1 since gcd(11,16)=1, and shifting s by an affine function of z kills Q10. For Q11=0 and Q10 nonzero, normalize its leading coefficient to 1 or3 since 10th powers are squares. At t=11 Q10 is constant and Q9 can be killed. At t=12 if Q10 is constant remove the degree<=1 part of Q9, leaving c z^2; if Q10 is affine nonconstant, divide Q9 by Q10, remove its affine quotient by the shift and retain the constant remainder. The code enumerates all roots and remaining coefficients. When Q11=Q10=0, Q9=0 because no light has degree9 and the number of lights exceeds the degree bound. These normalizations preserve row-pair costs and also preserve the virtual zero/constant treatment.

For each remaining degree d descend through the coefficient constraints. Choose t-d light indices (with smallest candidate coefficient alphabets); any Q_d is uniquely determined by its values there. Enumerate their permitted coefficients, interpolate and filter at all light indices. If each surviving coordinate has a unique cost, stop and retain the cost vector, even if lower coefficients could still be incompatible. This only enlarges the true set. Include the zero vector freely, then enumerate all nonnegative multiplicities of nonzero vectors with sum<=18. Check the required cost sums and collision budget above. No probabilistic filters, no arithmetic overflow (field arithmetic in F17 and integer costs bounded by 18*136), and exact assertion of the orbit/case counts.

| t | heavy count | affine support orbits | labeled heavy choices | survivors |
|---:|---:|---:|---:|---:|
|12|0|25|25|0|
|11|1|49|539|0|
|10|1|75|750|0|
|10|2|75|3375|2|
|9|1|95|855|1|
|9|2|95|3420|9|
|9|3|95|7980|35|

For every surviving case t<=10, the code checks that **every nonzero retained cost vector is uniform**, all entries 8 or all entries36. Thus all light slices share the same type in each direction and have either the (1,17,0) or (8,8,2) count pattern.

## 3. Heavy-slice census and classification

For t=9 or10 and h heavy slices, the possible masses are fixed by sum a_i=12: t10,h2 means (34,34); t9,h1 means68; t9,h2 means (34,51) in either order; t9,h3 means (34,34,34). Test each actual heavy assignment, 56 in total. In an inactive direction, all light nonconstant coefficients vanish, so Q_d=0 for d>=h. In a common active direction, Q8 has degree0 or1 (t9 or10), and its values times w_i must be +/-1 for A or +/-9 for B at all light indices. Enumerate these Q8. Normalize Q7 by an affine s-shift (as above), leaving zero at t9 or c z^2 or constant at t10. Each light center is fixed by [s^7]R_i/[s^8]R_i=-8 center_i. Hence all nonconstant coefficients at the lights are known. For d>=h, the t-h light values uniquely determine Q_d; check its degree, evaluate at each heavy position. For d<h allow arbitrary independent heavy coefficients (a safe enlargement).

Heavy20447.cpp enumerates these free coefficients and all constant terms, determines the least-residue row masses, and fills the actual mass by adding17 to distinct rows of residue<=7. This is necessary because every actual line weighs<=24. Adding17 to a row of residue r increases its pair cost by 136+17r and requires at least r+1 unordered collisions within that row. A small subset DP lists all possible pair costs together with a lower bound on needed collisions. The per-heavy slice DP then sums costs over the two common type-count patterns and tests the exact identity binom(mass,2)+17 C_i, for C_i=0,...,8. It permits choices independently across heavy slices and directions, so an impossibility certificate is sound. Sum the minimum C_i over heavy slices. Exactly one assignment survives: z={0,1,5,7,8,9,10,11,13}, heavy at 9 of mass68, others mass17, only split type (8,8,2), required C_heavy>=6. All other 55 assignments are excluded. The code asserts the sole residual and exact case count.

Translate z by -9, so the light levels are the nonzero squares H. The weights w_i before translation are15 at all lights and16 at the heavy level. Both B directions occur at all light slices, which therefore cannot be collinear. Each light slice is unweighted and has two weight-nine rows in those fixed B directions. They intersect at a point of the support and their union is the entire mass17 slice. Every A-direction's unique weight-one center row also passes through that point (both arms are transverse and only the center projects to its value). In each active direction Q8 is constant and Q7 affine; consequently the centers vary affinely in z. Use the two B directions as x,y and subtract their affine center trajectory, so all centers and its heavy extrapolation are zero. Since all light w_i are equal, the signs of each B profile are identical across light slices. Scale x,y to make the nonzero points on both light axes H. This is exactly the light part of the weighted example.

For the heavy slice, after the centering, inactive profiles are constant, A profiles D +/-9 s^8 and B profiles D +/-4 s^8. The ratio of heavy to light coefficient is16/15=9 mod17. The possible pair costs from the exact code are:
- inactive: 102,238,357,459,544;
- A: 138,257,274,359,376,393,444,461,478,495;
- B: 230 only.
The respective smallest costs come only from the actual residue profiles (no rich row), with center masses4,12,4. These claims can also be checked directly by enumerating the 17 constants D and choosing the rich rows: B has only D=4; A without rich has only D=12; inactive without rich has only D=4. The smallest total over 8 inactive,8 A,2 B is2380=binom(68,2)+17*6. With C_heavy<=8 the slack is at most34, but any nonminimal cost raises it by at least119. Thus all these profiles are minimal and C_heavy=6. The 18 rows through the extrapolated center have mass 8*4+8*12+2*4=136=68+17 f(0), so f(0)=4. This exhausts the collision budget of that slice, leaving every other point unit. In the x and y B directions the coefficient ratio changes the nonzero projection class to the nonsquares N. The origin weight4 already consumes the entire center row in both directions. The remaining 64 distinct points therefore fill N x N. This proves Theorem A.

## 4. No unweighted lift: analytic moment proof

For a C-function in any prime-field affine space, all polynomial moments of total degree<=15 vanish mod17: for every linear form l and k<=15, sum f(p) l(p)^k is the common hyperplane residue times sum_s s^k=0. Comparing coefficients as polynomials in the normal coordinates (degrees<=15<17), and using invertible multinomial coefficients, gives every monomial moment.

Suppose a C-function projects onto the exceptional pattern. Choose a single extra linear height coordinate t. Over every nonorigin point of the 201-point support there is a unique height T(p) (mass1), and over the origin there is a multiset of four heights. The first-height function g(p) is T(p) off the origin and the sum of the four heights there. It annihilates every monomial in x,y,z of degree<=14.

Each of the three product blocks (N x N at z=0; H x H in x,z at y=0; H x H in y,z at x=0) can be isolated by monomials with positive powers of both block coordinates. On a block Q1 x Q2, interpolate g(u,v) by G(u,v) of individual degrees<=7. For 0<=i,j<=7 with i+j>=2, test u^(8-i) v^(8-j), positive powers of total degree<=14. The sum over each Q_i of any power of degree1..15 is zero except degree8, when it is +/-8. Thus this moment singles out the coefficient G_(i,j) times a nonzero factor. Every coefficient with i+j>=2 vanishes. Consequently the three block functions are affine:
- heavy grid: A+B x+C y;
- x arm: D+E x+F z;
- y arm: G+I y+K z.

Pure x moments at powers8 and7 respectively give D=A and E=B, by cancellation between N and H (the other block has x=0); pure y moments give G=A and I=C. For the z-axis heights u(z) on H, the eight pure z moments at powers1,...,8 give sum_(z in H) z^k (16A+8(F+K)z+u(z))=0 for every such k. Their Vandermonde matrix is invertible, so u(z)=A+(F+K)z/2. (All equalities here are in F17.) The constant first-height moment then forces g(0)=4A.

Subtract the global affine height A+B x+C y+(F+K)z/2; such a shear preserves C and all moment conditions. Now nonorigin heights vanish on the heavy grid and z-axis, and the two arms have heights delta z and -delta z, where delta=(F-K)/2. The moment of z^6 t^2 is 16 delta^2 sum_(z in H) z^8=128 delta^2=9 delta^2, so delta=0. This forces every nonorigin height to zero. Pure height moments of degrees1,2,3,4 now state that the first four power sums of the origin's four heights vanish. Newton identities in F17 (1..4 invertible) make all four elementary symmetric functions zero, so their monic root polynomial is X^4 and all heights equal zero.

For every extra linear height coordinate the same argument applies, with its own affine height shear. Choose a basis of kernel coordinates: all heights, including the four at the origin, therefore lie on a single affine section of the projection. In particular an unweighted lift is impossible, as its four distinct preimages of the origin would all coincide. This proves Theorem B. No rank computation or search is used in this lift proof.

## 5. Reproduction, limits and next problem

The three C++ sources Profile20447.cpp, Coupled20447.cpp, Heavy20447.cpp and small_degree20447.py in sims/ constitute the exact certificate. Run reproduce20447.sh with Python3 and g++17. It compiles into a temporary directory, enumerates the 14,213 profiles, all coupled supports above, and all 56 heavy assignments, and asserts the single residual. The original exact witness and representative Lean checks are in [the prior obstruction note](seventeen-204-weighted-obstruction-agent47.md). The reduction and lift theorem are analytic; the new enumerations are exact executable certificates, not yet full kernel proofs. A83's weighted small-mass theorem is the explicitly used dependency.

The unweighted mass204 C-set and line-free weighted projections of such sets are now known (author-level) to be plane-blocking. The next frontier is the plane-blocking mass204 case: strengthen the dual e and k identities, classify zero pencils or use the resulting actual partition constraints. The direct weighted theorem is false, but the exceptional case is not an obstacle to projection of actual unweighted sets. Full all-dimensional 221 bound also requires treating projected full support lines with J<=16, not just line-free projections. No claim of an exact singleton minimum or a new original-solution count.

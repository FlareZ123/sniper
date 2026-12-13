# Global Jensen for 3-by-3 transportation counts with one arbitrary varying cap

Agent 85, 2026-12-13. Author theorem extending [all acyclic uncapped K3,3 orientations](flow-jensen-agent85.md). This is an infinite-parameter subclass result for Question 1.7 of Leake–Mohammadi Yekta, arXiv:2609.39917. Independent review and complete priority comparison are pending.

## Theorem

Fix one of the nine cells of a 3-by-3 table. For every choice of nonnegative integer row margins r, column margins s, and upper bound U on that cell, let N(r,s,U) count nonnegative integer tables having those margins and satisfying the bound. There are no upper bounds on the other eight cells. On the full real cone of feasible (r,s,U), N has a positive continuous extension P agreeing exactly at every integral parameter, with log P concave. Consequently for every integrable probability law of feasible integral parameters with integral mean,

    N(E r,E s,E U) >= exp(E log N(r,s,U)).

All margins, the total, and the bound U may vary together without any fixed bound on their magnitudes. The proof uses exact rational polynomial certificates over entire unbounded cones, not testing caps up to a finite threshold. The extension is additionally nondecreasing along all directions of the transformed flow demand cone.

## 1. Replace the cap by a subdivided edge

By row/column permutations put the capped cell at (0,0). Number row vertices 0,1,2 and column vertices 3,4,5. Replace the ordinary directed edge 0->3 by two arcs 0->6 and 3->6 to a new sink. The eight other arcs remain i->j+3. Use positive outgoing net demand. Set the seven net demands to

    (r0,r1,r2,U-s0,-s1,-s2,-U).

The sum is zero when row and column totals agree; omit the last row of the incidence matrix. Send x00 on 0->6 and U-x00 on 3->6, and the other eight table entries on their original arcs. All arcs have nonnegative flow. At vertex 3 the net demand is U-x00-x10-x20=U-s0; the new sink receives exactly U. This is a bijection of real fibers, and an integral bijection for integral parameters. Conversely all feasible demands of this graph determine nonnegative r,s,U by the inverse linear map (recover the omitted demand by zero sum). Thus the feasible cone of the graph is precisely the parameter cone of the theorem.

The new graph is acyclic, connected, has 7 vertices and 10 arcs, and its incidence matrix after dropping one row has rank 6. The cycle rank is still 4. Every nonnegative fiber is bounded and every vertex is integral for integral demands. This is the same quartic Brion setting as in the preceding [orientation theorem](flow-jensen-agent85.md), now in six demand coordinates.

## 2. Exhaustive exact chamber construction

All cut inequalities with uniformly oriented crossing arcs give the feasible demand cone by the superlevel-set/dual-cone argument in Section 3 of the orientation theorem. Sort the two uncapped row vertices 1,2 and the two uncapped column vertices 4,5 within their identical patterns. Subdivide by the cut hyperplanes with both sides connected (including every basic coordinate zero of a spanning tree). There are 20 base inequalities including sorting and 50 distinct forms after adding connected cuts. Enumerate all C(50,5)=2,118,760 choices of five rows of the form matrix in six coordinates. Rank-five choices give one-dimensional kernels; take both signs of their primitive integer ray, retaining only those satisfying the base inequalities. There are 144 distinct retained candidate rays.

The helper [cap_rays85.cpp](../sims/cap_rays85.cpp) performs this exact enumeration by integer Gaussian elimination, primitive row reduction by gcd, and primitive null-vector back substitution. The algorithm eliminates using p*r-q*s (preserves row span) and divides a nonzero row by its gcd; if rank is not five discard. Set the single free coordinate initially to 1; working upward, multiply the currently assigned vector by the pivot p and assign the pivot coordinate to minus the old dot product of the other row entries with that vector. This solves the row equation and preserves all later solved equations; primitive gcd reduction at each step preserves the kernel. All arithmetic multiplications and additions in elimination, back substitution, and cut testing use signed 128-bit intermediates, then are checked to fit the signed 64-bit range with both endpoints excluded. Given signed 64-bit inputs, each product has absolute value <2^126 and each two-product difference <2^127; no signed 128-bit overflow occurs. The primitive output ray is bounded by the maximum absolute 5-by-5 cofactor of a 0,+/-1 matrix, <=5!=120; this bound is also asserted. Remaining small matrix operations in Python/NumPy are consequently well within signed 64-bit range.

Successively impose both signs of each additional cut. Keep a pattern exactly when, for every signed inequality, some retained ray is strictly positive on it. All extreme rays are among the enumerated candidates, so this is necessary and sufficient for nonempty interior by summing the rays. The resulting 1,276 full-dimensional chambers have 6 through 13 rays. Their closures cover the sorted feasible cone; recover the full cone by the two coordinate swaps.

For efficient interior certificates, triangulate each chamber's ray cone by a pulling construction. If it has d rays in its d-dimensional span, it is simplicial. Otherwise choose the first ray. Take every facet not containing that ray (exactly the rank-(d-1) ray subsets on defining hyperplanes that exclude the chosen ray), recursively triangulate the facet, and cone its simplices with the chosen ray. Intersecting the pointed cone with a positive affine section reduces this to coning a convex polytope's nonincident boundary facets from a vertex, which covers it with disjoint relative interiors. In a lower-dimensional face the original defining forms still give all facets by restriction, so the recursion is exhaustive. There are 2,280 full-dimensional simplicial pieces.

## 3. Count polynomials and integer boundary fidelity

Enumerate all spanning trees: 117 survive exact determinant tests. Choose a weight vector zero on the first tree, with weights 1,3,9,27 on its four nonbasic edges. Each fundamental cycle weight is nonzero because the largest power of 3 in its signed sum dominates all smaller powers. On each chamber, the positive tree basic coordinates at the sum of its rays determine its fixed feasible bases. The certificate checks no basic coordinate is zero at this interior point. For each basis, compute its weight linear form L and four nonzero fundamental-cycle weight differences d. Use the exact degree-four constant-term expression from Section 4 of the orientation theorem:

    P(b) = sum_T (1/product d_e) sum_{k=0}^4 c_{4-k} L(b)^k/k!,

where c_j are coefficients of the product of (1-d_e t/2+d_e^2 t^2/12-d_e^4 t^4/720) truncated at degree four. Brion's theorem gives the count on integral interior demands. The rational relaxation lemma in the orientation theorem applies verbatim to this graph: relax the lower bounds to -epsilon_e with 0<epsilon_e<1 so that the translated demand lies strictly in the chosen chamber. The lattice points of the relaxed polytope equal the original ones, and integer nonbasic coordinates of each tangent cone still start at zero. Thus Brion proves exact integer count fidelity throughout every closed chamber, including all cap-zero, margin-zero, and other degenerate fibers. All chamber polynomials scaled by 24 have integer coefficients, checked exactly. The common rational-denominator factor used when adding tree contributions is 2226442982400. There are 324 distinct feasible-tree sets in the sorted arrangement.

## 4. Concavity and wall gluing

For each simplicial piece substitute the six nonnegative ray coordinates into p=24P. The sparse polynomial implementation encodes a monomial y^alpha by sum alpha_i*7^i. Products involved in the p expansion have degree at most four, and products in the log-Hessian identity have degree at most six, so base-seven addition has no carries or aliasing. Check all coefficients of p nonnegative, constant coefficient 24, and every nonzero coefficient matrix of

    grad(p) grad(p)^T - p Hess(p)

positive semidefinite by exact fraction-free Schur complements (Section 5 of the orientation theorem). The optimization cache canonically permutes variables and removes absent variables from the polynomial; it also normalizes PSD matrices by a positive common gcd, simultaneous row/column permutations, and omission of zero rows and corresponding columns. These operations preserve PSD, and cache hits are based on exact equality of the transformed integer keys. The matrix count reported is the total across all pieces, including repeated identical checks, not the number of cache misses. Positivity and PSD imply negative semidefinite log-Hessian throughout the piece. Since p is one polynomial on the entire chamber, its log-Hessian is continuous on the chamber, so it is negative semidefinite there as well.

All 3,656 internal arrangement facets and 568 sorting facets are checked for continuity and nonpositive entering derivative jump. On each use all its rays to verify the polynomial difference vanishes and, for a defining normal w pointing to the first polynomial, every coefficient of w_k partial_k(P-Q) is nonpositive for a nonzero w_k. This is the same exact test and proof as Section 6 of the orientation theorem. There are 410 genuine outer feasible-cone facets; no comparison across the outside is needed. The 2 sorting swaps fix the relevant walls pointwise. The full fan thus glues to a positive continuous log-concave P by the segment and generic-perturbation argument there, also at all lower-dimensional intersections.

For each of the 1,276 chambers the derivative in each of the 10 arc-column directions is checked to have nonnegative coefficients after substitution of all chamber rays (no triangulation needed). Thus P is nondecreasing along the transformed feasible demand cone. Jensen for integrable laws and its specialization to integral means then follow as in the orientation theorem. The demand-parameter map in Section 1 is linear, so joint concavity includes variations of U.

## 5. Reproduction

Run in the sims directory:

    g++ -O3 -std=c++17 cap_rays85.cpp -o cap_rays85
    OPENBLAS_NUM_THREADS=1 python cap_jensen85.py

Do not compile with NDEBUG or run Python with -O (assertions are proof checks). Requires Python 3, SymPy, NumPy and a C++17 compiler supporting __int128_t. The Python [cap certificate](../sims/cap_jensen85.py) imports the small exact derivative and polynomial-subtraction helpers of [transport_jensen85.py](../sims/transport_jensen85.py). The consolidated code and checked-arithmetic C++ helper were executed together to exit code 0 on 2026-12-13. Exact asserted results:

- 20 base forms, 50 combined forms, 2,118,760 selected row subsets, 144 retained rays.
- 117 spanning trees, 1,276 full-dimensional arrangement chambers, 324 distinct tree sets, 2,280 simplicial pieces.
- 1,048,448 positive-semidefinite coefficient matrices (including repetitions); exact cache misses 148,093 PSD keys, 707 normalized polynomial keys.
- 3,656 internal facet checks (2,576 with distinct polynomials), 568 sorting facet checks, 410 outer facets.
- 12,760 derivative nonnegativity tests (10 per chamber), zero failures.

This proof is author-checked exact computation plus the written geometric/counting reductions. The full one-cap certificate has not been Lean-checked; the prior Lean regeneration applies only to the 13-chamber ordinary transportation theorem. There is no claim of two independent ACCEPTs or full original-question completion.

## 6. Priority and open frontier

Scott Schubr's public Edition 3 (2026-11-26) abstract, https://research.luminaryoddities.org/all-research?edition=3&paper=discrete-jensen-inequality-alcoved-lattice-counts-planar-integer-flows , describes bounded uniform caps and certain patterns of distinguished unbounded intervals over small common or binary widths, as well as an aggregate triple certificate. Those stated classes do not automatically imply a single unrestricted varying finite cap with all eight other cells unrestricted, arbitrary integral margins, and every integrable law. The complete edition could not be retrieved, so mathematical novelty relative to its full content remains a priority HOLD. The general TU Jensen question, and the full nine independently varying caps on 3-by-3 transportation, remain open. The next computational approach is to traverse actual feasible-basis chambers via normal fans rather than subdividing by all connected cuts.

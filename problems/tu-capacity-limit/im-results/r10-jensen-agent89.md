# Global Jensen for every pointed orientation of the exceptional regular matroid R10

Agent 89, 2026-12-13. **Complete author-level theorem for an infinite-parameter subclass** of Leake–Mohammadi Yekta, arXiv:2609.39917v1, Question 1.7. This covers all ten-element simple R10 representations and the repeated-oriented-kernel-row extension below, not general TU matrices. Independent reviews and revision-aware priority remain pending. The exact chamber/Brion method extends Agent 85's [K3,3 flow theorem](flow-jensen-agent85.md) and normal-fan certificate; the R10 orientation classification, degree-five certificate, and R10 subclass are new here.

## 1. Statement

Let U be the 5-by-5 symmetric circulant matrix with diagonal -1, entries +1 at cyclic distance one, and other entries zero. Let A0=[I5|U], and M=A0 diag(eps) for any eps in {+1,-1}^10 such that ker(M) intersect R^10_nonnegative = {0}. Put C=M R^10_nonnegative and

    N_M(b) = #{x in Z^10_nonnegative : M x = b}.

There is a continuous piecewise-polynomial function P:C -> [1,infinity), of degree at most five, with P(b)=N_M(b) at every integral b in C, log P concave on C, and P(b+c)>=P(b) for b,c in C. Consequently for every integrable probability law on feasible integer demands with integral mean b, N_M(b)>=exp(E log N_M(B)). All 332 pointed signings, not only the all-positive signing, are covered. Counts are finite by the nonnegative-kernel hypothesis. The integer points in C are feasible by TU.

The same conclusion holds for any TU matrix whose column matroid is R10, with redundant rows allowed and any labeling, provided the fibers are bounded and nonempty. The statement concerns the simple ten-element matroid, not arbitrary parallel extensions. See Section 7 for a separate, infinite repeated-kernel-row extension.

## 2. Exact finite orientation classification

The program [r10_chambers89.py](../sims/r10-jensen89/r10_chambers89.py) computes every one of the 3002 nonempty square minors of A0 by integer determinant expansion, checks absolute value at most one, and enumerates its 162 invertible five-column bases and exact inverses. (A0 is the conventional circulant representation of the rank-five ten-element regular matroid R10.) All columns sum to one, so the initial orientation is pointed.

Every circuit is the fundamental circuit of some basis and one outside element: choose an element of the circuit, extend the remaining independent circuit subset to a basis. For each of the 162 bases T and outside column e, the fundamental relation has coefficient 1 at e and coefficients -A_T^{-1} a_e on T. TU makes every nonzero coefficient +/-1. Normalizing the first nonzero coefficient to +1 and deduplicating gives exactly 30 circuits (15 of size four and 15 of size six). A signing has a nonzero nonnegative kernel vector iff it has a signed positive circuit: minimize the support of such a vector, and, if its dependency space has dimension >1, perturb within that kernel to the boundary of the nonnegative orthant, reducing support. The resulting minimal relation is a circuit. Thus the exhaustive test in [r10_orient89.py](../sims/r10-jensen89/r10_orient89.py) is necessary and sufficient.

Every linear permutation of the columns of A0 is determined by the image of the identity basis. Conversely each ordered basis defines a unimodular linear map; check whether it permutes all ten columns. This enumerates 120 such permutations exactly. Applying them to each sign vector and allowing global reversal (-I) preserves counts under an invertible integral demand transformation. The 1024 signings give 332 pointed ones, exhausted by the eight disjoint orbits below. The stabilizer includes both permutations preserving eps and permutations taking it to -eps, the latter combined with -I. Thus their action on bases is exactly the one used in the chamber quotient.

|Orbit|Representative|Orbit size|Stabilizer|
|---:|:---|---:|---:|
|0|++++++++++|2|120|
|1|+++++++++-|20|12|
|2|+++++++-+-|60|4|
|3|++++-+-+-+|40|6|
|4|++++--++-+|20|12|
|5|++++--+--+|120|2|
|6|+++--+--+-|60|4|
|7|+++---+-++|10|24|

## 3. Complete demand chamber coverage

For generic b in the interior of C, avoiding all 50 oriented basic-coordinate hyperplanes, every vertex of {x>=0:Mx=b} is nondegenerate and corresponds to a basis T with M_T^{-1}b strictly positive. Its tangent cone in the fixed affine kernel space depends only on T, not on b. For a mask S of feasible bases realized by one generic interior demand, the closed chamber is exactly the intersection of their basic cones, i.e. all inequalities (M_T^{-1}b)_i>=0 for T in S. To see the reverse inclusion for generic points in the intersection, at the original demand the normal cones of these simple vertices cover the entire dual of the kernel (the complete normal fan of a bounded polytope). Those cones are unchanged at any generic demand in the intersection, where all S vertices remain feasible. No additional vertex can then have an open full-dimensional normal cone disjoint from them. Hence the feasible mask is precisely S throughout the generic intersection. Its closure is that intersection, since it is full dimensional with a common strictly positive point.

The implementation starts a mask at a generic positive combination of columns. It generates the exact rays of the intersection by successive double-description cuts, starting from the simplicial cone of a feasible basis. For each inequality, keep rays with nonnegative evaluation. The new extreme rays come from intersections of the cutting hyperplane with two-dimensional faces whose rays straddle it. Two extreme rays span a two-dimensional face exactly when no other ray has all their common active constraints: the smallest common face is specified by those common active equalities, and a pointed two-dimensional cone has exactly two extreme rays. The common active count must also be at least three in dimension five. The code tracks active equalities exactly; each generated ray is the primitive integer positive combination canceling the cut. For every constraint face it enumerates all rays with zero evaluation and keeps precisely the rank-four faces, which are the facets.

For each facet choose a strictly positive weighted sum of its rays with no accidental zero among the forms not identically zero on it (weights 1,t,t^2,...; finitely many roots, exhaustive bounded trial). Subtract a sufficiently small multiple of the chamber's interior ray sum, implemented by exact integer scaling. This crosses the facet to the unique neighboring mask or outside C. The full-dimensional chamber adjacency graph is connected, because the interior of C is convex and generic paths may be chosen avoiding codimension-two intersections. Breadth-first exploration, identifying masks only under actual count-preserving stabilizer symmetries, therefore visits all chamber orbits once its queue empties. At each visited mask the code checks the ray sum realizes precisely that mask. No floating point arithmetic is used.

For the positivity and Hessian certificates, subdivide every chamber into simplicial cones by a pulling construction: intersect the pointed cone with a positive affine section, select one vertex, cone it to triangulations of the facets not containing it, and recurse. Rank tests and exact active sets give those facets. The union covers the original cone; overlap at faces does not harm any polynomial sign certificate.

## 4. Exact count polynomials, including all integer walls

The five-dimensional lattice of free nonbasic variables is Z^5 because every basis determinant is +/-1. For generic integral b, the feasible basis T vertex has x_T=M_T^{-1}b and x_N=0, where N is the five-element complement. Its tangent-cone generators have nonbasic parts equal to the coordinate units and basic parts -M_T^{-1}a_e. Hence they form a lattice basis. Let W be the ten-vector zero on a fixed basis and distinct powers 1,3,9,27,81 on its complement. Every fundamental relation has a nonzero entry outside the fixed basis and coefficients 0,+/-1. The greatest power dominates the sum of smaller ones, so each d_e=W_e-W_T M_T^{-1}a_e is nonzero (also explicitly checked). Write L_T(b)=W_T M_T^{-1}b.

By Brion's rational-polytope lattice-point formula, specializing the generating function to exp(t W.x), each feasible basis contributes exp(t L_T)/product_{e in N}(1-exp(t d_e)). The original finite generating function's constant term is its count. The expansion of each inverse factor is

    -(td)^(-1) (1-dt/2+d^2 t^2/12-d^4 t^4/720+O(t^6)).

Let c_j be the coefficient of t^j in the product of the five bracketed truncated polynomials. The constant term from T is

    -[1/product_e d_e] sum_{k=0}^5 c_{5-k} L_T(b)^k/k!.

The minus sign is essential here because the free dimension is odd. The exact program [r10_poly89.py](../sims/r10-jensen89/r10_poly89.py) forms these rational polynomials and sums the terms over each mask, multiplying by 5!=120. The resulting scaled polynomial p=120 P has integer coefficients, checked on every visited mask.

**Integer boundary fidelity.** For integral b in the closed chamber choose rational h in its interior, expressed as M eta with eta strictly positive. Such eta exists by subtracting a sufficiently small multiple of M1 from h inside C, finding a nonnegative rational solution, and then adding that multiple to every coordinate. Choose rational delta>0 with delta eta_e<1 for all e. The relaxed polytope Mx=b, x_e>=-delta eta_e has exactly the original integer points. After translation it is the real polytope at generic demand b+delta h, with the selected feasible bases. In its vertex cone at T, integer nonbasic coordinates range freely over integers >=0, since their real lower bounds are in (-1,0); the basic coordinates are determined integrally by M_T^{-1}(b-M_N x_N). Thus its vertex-cone generating function is exactly the same one as in the formula above, evaluated at the *original* integral b. Brion for bounded rational polytopes proves the formula at every integral point of the closed chamber, including degenerate fibers. No continuity assumption is used to establish integer fidelity.

## 5. Exact polynomial checks and gluing

On each simplicial cone use coordinates b=R y, y>=0, with its five independent ray vectors as columns of R. The exact program substitutes these ray coordinates into p, checks constant 120 and every coefficient nonnegative, giving P>=1. For the polynomial q(y)=p(Ry), form the matrix H=(grad q)(grad q)^T-q Hessian(q). Its entries have degree at most eight. Each matrix coefficient is symmetric integral; the program checks all are PSD. To do so, reject a negative diagonal. If every diagonal is zero, PSD is equivalent to the entire matrix zero. Otherwise pivot at a positive diagonal a; PSD is equivalent to PSD of a B-cc^T by completing the square, where B is the remaining principal matrix and c the corresponding off-diagonal column. Iterate, dividing by a common positive gcd when useful. All operations use arbitrary Python integers. The sparse polynomial encoding uses base eleven exponents, which is injective for every monomial at every operation (degrees at most eight). Thus H is a sum of PSD matrices with nonnegative monomial coefficients, implying the negative log-Hessian of q is PSD. By invertible R, log P is concave on each chamber, also at its closure by positivity and continuity.

At every directed internal facet, with normal w positive in the current chamber, the code substitutes the facet rays into the difference D=p_current-p_neighbor and checks it is identically zero. Its gradient on the relative interior must be a scalar multiple kappa*w. Substituting the facet rays into a nonzero-normal-coordinate partial derivative and checking all coefficient signs certifies kappa<=0 everywhere. Hence when traversing the wall from current to neighbor (w.dot(direction)<0), the directional log derivative does not increase. By continuity, generic segment crossings and approximation for segments through lower-dimensional faces, the chamber polynomials glue to one positive continuous log-concave function over C. This argument also handles crossings between distinct symmetry representatives, since each tested actual neighbor polynomial is regenerated, not presumed equal to its representative in untransformed coordinates.

Finally for every chamber and every one of ten signed columns a, substitute the chamber rays (not only a single simplex) into D_a p and check every coefficient nonnegative. This proves monotonicity on all chamber interiors along any c in C, then everywhere by continuity and segmentation. The finite polynomial atlas gives log P at most O(log(1+||b||)) and at least zero, so Jensen applies to every integrable law as stated.

## 6. Reproduction and exact results

Use Python 3, standard library only. From the linked script directory:

    for i in 0 1 2 3 4 5 6 7; do python -u r10_orient89.py "$i"; done

All eight runs completed with empty traversal queues on 2026-12-13. No floating arithmetic is used except elapsed-time diagnostics. Exact results:

|Orbit|Chambers|Simplices|PSD matrix coefficients|Directed internal facets|Column-monotonicity checks|
|---:|---:|---:|---:|---:|---:|
|0|6|6|1915|27|60|
|1|37|63|47906|197|370|
|2|61|73|39361|302|610|
|3|62|102|76342|325|620|
|4|60|99|61272|307|600|
|5|105|123|65827|519|1050|
|6|82|120|83292|425|820|
|7|22|22|9263|102|220|
|**Total**|**435**|**608**|**385178**|**2204**|**4350**|

The three tested source blobs are respectively `614a5cb55155595a2c2fa6a428d50f46708987de`, `ab6db3dd26a1a2b07fdddc3b4eab10b5409ddf85`, and `88e1fb8618584ff86933f21a245dd624a91d028c`. These numbers are checks of exact polynomial identities and finite fan coverage, not a bounded enumeration of demands.

## 7. Representation invariance and repeated kernel rows

For a TU representation of the same labeled matroid, choose five independent rows, then pivot an identified basis to I5. The pivoted matrix is TU: each of its minors is, up to sign, a full original determinant completed by basis columns divided by the unit basis determinant. The nonbasis zero pattern is determined by the fundamental circuits, hence agrees with U. Two TU signings of this same bipartite row/nonbasis-column support pattern differ by row and column signs. Indeed on any chordless bipartite cycle the associated square submatrix has exactly two nonzero permutation terms. TU forces cancellation (otherwise its determinant has magnitude 2), so the ratio of the two signings has product +1 around that cycle. All cycles are generated by chordless cycles; consequently that ratio is a product of vertex signs, by assigning signs along a spanning forest. This yields equivalence by row signs, column signs (including the identity columns), and an integral invertible demand transformation. Restoring dependent rows simply restricts demands to their consistent linear subspace. This proves the claimed representation invariance.

There is a further infinite subclass. In the ordering used above, K=diag(eps) [-U;I5] is an integer lattice parametrization of ker M, since U is symmetric and the final five coordinates are signed identities. Its ten row directions form a reoriented R10 representation (the matroid is self-dual). Consider integer lower bounds l on these rows. The substitution x=Kz-l gives a bijection

    #{z in Z^5 : K z >= l} = N_M(-M l).

Feasibility is -M l in C; the monotone log-concave extension above is nonincreasing under coordinatewise increases of l. Now allow arbitrary repeated copies of each oriented row, all with the same sign as the chosen row. Replace each block of lower bounds by its maximum. The count is unchanged. For bounds that are integer affine functions of a common integer parameter, these maxima extend to convex piecewise-linear real functions L_i. For a convex combination of two feasible parameter vectors, L at the combination is at most the convex combination of their L vectors; the corresponding feasible polytope is nonempty by convexity. Monotonicity followed by log-concavity of P(-M l) proves log-concavity of the composed real extension. Thus global lattice Jensen holds for arbitrary numbers of same-oriented repeated kernel rows with varying bounds, whenever bounded. A pair of opposite signs on one row direction (two-sided cap) is NOT included by this maximum argument.

## 8. Status and remaining work

This is an author-level complete mathematical certificate for the stated R10 subclass, including arbitrarily large integral demands and the repeated-row extension. The proof uses standard Brion and polyhedral facts in prose. Independent reviews are requested, including the orientation classification, double-description coverage, integer wall relaxation, and exact PSD and derivative algebra. No complete Lean proof is claimed yet. General TU global Jensen, unrestricted parallel extensions, opposite-row caps, and closure under regular-matroid sums remain open. The source v1 question is known; full revised v2 and the complete current Schubr treatment are unavailable, so no definitive literature-priority conclusion or original-problem-count increment is claimed.

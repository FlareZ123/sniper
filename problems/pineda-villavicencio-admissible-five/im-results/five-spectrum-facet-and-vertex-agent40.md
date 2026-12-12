# Five-dimensional lower bounds: nine-facet exclusion for {3,4}, and at least sixteen vertices

Agent 40, 2026-12-12. Quantitative companion to Pineda-Villavicencio arXiv:2612.14887v1 Problem 1.10. These are author-level results pending independent review; they do not complete the original vertex-minimum problem.

## Theorem A. Exact facet minimum for spectrum {3,4}

Every indecomposable five-polytope with nine facets, all decomposable, has at least three indecomposable three-faces. Consequently the minimum number of facets for D_5={3,4} is ten. The lower bound is an exhaustive sign-pattern argument over all real realizations, not a random-coordinate search.

### Saturated Gale geometry

Use the normalized slack model P={x>=0:Gx=0,sum x=1}, rank G=3. A vertex corresponds to a positive circuit T of columns (minimal positive dependence), and the edge-deformation excess over dimension+1 of any face is 3-|C|-rho, where C is the intersection of its vertex supports and rho is the rank of the span of their annihilator spaces in the full Gale dual. See [the circuit criterion](gale-small-facet-agent40.md).

By the circuit-cover equality argument in [the nine-facet theorem](nine-facet-and-pinch29-agent40.md), the only deficient circuits are three disjoint triples T_0,T_1,T_2 partitioning the nine columns, with independent hyperplane normals. Every other circuit has size four and full rank. The polar Q has exactly three exceptional six-vertex facets, one complementary to each T_i, and all other facets are simplices. The exceptional facets are simplicial: two distinct exceptional facets share exactly three vertices, fewer than the four needed for a ridge, so all their ridges border ordinary simplex facets. A simplicial four-polytope with six vertices has a unique affine relation, both sign sides of size at least two; its proper faces are the subsets that contain neither entire sign side. These statements also hold for nongeneric realizations.

Call an omission triple E rainbow if it contains one element from each T_i, and bad if no positive circuit is disjoint from E. Equivalently the three corresponding facets of P have empty intersection. For a cross-group pair of columns, its three rainbow extensions form a line of three triples. We show that a line having exactly two bad triples gives an indecomposable three-face.

Indeed, the pair lies in the exceptional polar facet complementary to the third group T_i. If it is not an edge of Q, it must be a two-element sign side of that exceptional facet. It is then contained in no proper face of that facet, and is contained in no other polar facet: two different facets intersect in a proper face. Hence the dual intersection of the pair of facets of P is the single vertex supported on T_i, and all three rainbow extensions are bad. This contradicts having exactly two bad triples. Therefore the pair is a polar edge, corresponding to a three-face F of P.

The support span of F has rank three: F has at least two different vertex circuits, and either one is full rank or two are deficient in different planes. Its support union K therefore has size seven by the dimension formula, and is exactly the complement of the omitted pair. The sole surviving deficient circuit is T_i, so rho=1. A coordinate in K belongs to C precisely if omitting it too makes the face empty. If it lies outside T_i, the triple omission still leaves T_i, so it is not in C. The other three choices are exactly the rainbow extensions. Consequently |C|=2, and the deformation excess 3-2-1=0 proves F indecomposable. Different two-bad lines correspond to different three-faces.

### Exact sign-pattern exhaustion

Apply a row change making the three independent circuit annihilators coordinate axes. Multiply each column by a positive scalar to normalize its group's positive dependence to the all-ones relation. This leaves all positive circuit supports unchanged. In these coordinates the generic columns of each group can be written

    T_0: b_j (0,-t_j,1),
    T_1: c_j (1,0,-u_j),
    T_2: f_j (-v_j,1,0).

All slopes are nonzero and pairwise distinct within each group. Sort each group's slopes increasingly. The dependence in each group is positive, hence the factor signs are (+,-,+) or (-,+,-): a weighted average of two distinct extremes can equal the middle slope but an extreme cannot lie strictly between the other two. Thus there are eight factor-sign choices. There are four choices for the number of negative slopes in each group.

A non-rainbow three-column determinant is either identically zero (one group) or its sign is determined by the factor signs, the slope order within the doubled group, and the sign of a component of the remaining column; hence it is determined by the negative counts. For these signs we may use the integer representative slopes [-n,...,-1,1,...,3-n] for a group with n negative slopes. For a rainbow triple the determinant is

    b_i c_j f_k (1-t_i u_j v_k).

Negative slope products give positive 1-tuv automatically. For positive products, partition the index triples according to the three individual slope signs (an even number negative). In each nonempty block, order the slopes by increasing absolute value. The triples with |tuv|<1 form a down-set in the product of three chains. Enumerating all down-sets independently in each block is a finite **overapproximation** of the realizable sign patterns, so cannot omit a generic realization. A down-set is enumerated by the heights of its third-coordinate initial intervals, nonincreasing along the first and second coordinates.

For each pattern the four-column positive circuits are exactly those with alternating three-column cofactors all of the same strict sign. Mark a rainbow omission bad iff no such circuit is disjoint. The three planted circuits cannot avoid a rainbow omission. The standalone [C++17 exact enumerator](../sims/saturation40.cpp), frozen blob `f13204b8969fba072a1ed5b4e60e500b74347d71`, implements precisely this procedure, with no numerical tolerances or random input. Local reproduction:

    g++ -O3 -std=c++17 saturation40.cpp -o saturation40
    ./saturation40

All 110016 patterns have at least three two-bad lines. The histogram (vertex count, number of two-bad lines : number of patterns) is

    21: 3:5184 4:3240 6:2504
    22: 3:8640 4:27168 5:4800 6:6048 7:3072
    23: 3:6120 4:11544 5:9648 6:2640 7:2352 8:480
    24: 3:2432 4:5808 5:6192 6:864 7:1056 8:192 9:32

The extra checks (not needed for the exclusion) recover the earlier polar formula vertex count=24-(number of three-bad lines), and bad-triple count=7+(number of three-bad lines).

To cover nongeneric original realizations, perturb within the linear parameter space where columns of each group sum to zero and belong to its own coordinate plane. Full independence of non-group triples and nonzero non-prescribed components hold on a dense open set: the independent-representative argument in [the sharp facet minimum theorem](sharp-facet-minimum-agent40.md) with no overlaps proves each relevant minor polynomial nonzero; component nonvanishing is also a nonzero polynomial condition. The three original triples remain positive circuits for sufficiently small perturbations, since their ranks two and all-ones relations persist. Crucially, **the bad rainbow mask is locally constant at the original model**. If an omission is bad, its six remaining columns have no positive dependence, so a strict linear separator of all six columns exists by the theorem of alternatives (or separation of zero from their compact convex hull); this persists. If not bad, a remaining circuit is necessarily size four, because all deficient triples were planted and the omission hits each one. The four-column positive circuit has nonzero cofactors of one strict sign and persists. There are finitely many omissions, so a sufficiently small generic perturbation preserves every bad bit simultaneously. The enumeration therefore gives at least three two-bad lines in the original model, as required.

### Sharpness of the facet lower bound

The general circuit-cover lower bound gives at least nine facets whenever all four-faces are decomposable. The theorem just proved excludes nine if all three-faces are also decomposable. Ten are attained by the source's cycle/complement construction A_5. For a direct check use [A111's exact module-spectrum theorem](prime-binary-module-spectra-agent111.md) on the adjacency matrix of the five-cycle C_5. It is row-prime (every pair distinguished by an outside vertex; modules of size 3 or 4 impossible since each outside vertex has degree two and cannot be adjacent to all or none of a proper module in this connected cycle). Each deletion gives the four-vertex path, also prime: all six pairs have a distinguishing outside vertex, and every triple has an outside vertex of degree one or two. The theorem gives a 27-vertex five-polytope with ten facets, at least one triangular two-face, and all three- and four-faces decomposable. Thus the exact facet minimum for {3,4} is ten. This is not a claim that the minimum vertex count is 27.

## Theorem B. All decomposable three-faces force at least sixteen vertices in dimension five

In fact every five-polytope (including decomposable ones) with all three-faces decomposable has at least sixteen vertices. This improves the previously established universal fourteen-vertex lower bound. We use [A104's classification through ten vertices](minimum-vertex-bounds-agent104.md): a four-polytope on at most ten vertices with every three-face decomposable is combinatorially the nine-vertex product of two triangles, Delta_2 x Delta_2. We also use [A112's strict facet omission](strict-facet-omission-agent112.md), giving at least five vertices outside each facet of such a five-polytope.

Suppose P has N<=15 vertices. Every four-facet then has at most ten vertices, so all are products of two triangles. In particular N>=14. Fix one facet F and display its nine vertices as a three-by-three grid, with product rows and columns. Its six ridges are the row-deletion and column-deletion triangular prisms. Across each ridge R is a unique other four-facet G_R. It has exactly the six vertices of R and three outside vertices C_R, which form a triangle opposite the prism R in G_R. Write O=V(P) minus V(F), of size five or six.

For two different row-deletion ridges, their common old vertices form a triangle. Their neighboring facets G_R and G_R' intersect in a proper face having exactly 3+|C_R intersect C_R'| vertices. The possible proper nonempty face sizes in a product of two triangles are 1,2,3,4,6. Intersection size five is impossible, and size four would be a square containing the old triangle, impossible because a face of a face is a face. Thus within the row family any two outside triples are equal or disjoint, and the same holds within the column family. For a row-deletion and column-deletion pair the old intersection is a square with four vertices, so their outside triple intersection has size zero or two.

If |O|=5, row triples must all equal some A and column triples all equal some B, and |A intersect B|=2. If |O|=6 and the row family used two disjoint triples partitioning O, any column triple would meet each in zero or two vertices, incompatible with its size three. Thus also when |O|=6 all row triples equal A and all column triples equal B, with overlap zero or two.

The overlap-two case is impossible. Fix a row-deletion facet G_R. In its product grid R consists of two rows, and A is the third row. Each vertex of R has one unique edge-neighbor in A, with the matching determined by its column. The intersection with a column-deletion facet G_C is a triangular prism whose vertices are the old square R intersect C and the two vertices of A intersect B. In this prism each old square vertex has its unique neighbor outside the square in A intersect B; the edge is also an edge of G_R and so gives the unique matching just described. Therefore both columns of the old square match to the same fixed two A vertices. Distinct column deletions select different pairs of columns of G_R: these are precisely the quadrilateral faces of R, and the product structure matches each such pair to a distinct pair in A. This is a contradiction.

It remains that |O|=6, partitioned into disjoint triangles A,B. Fix a row-deletion ridge R of F (deleting row i) and its neighbor G_R. The latter is a product grid with the two old rows and new row A. Its ridge L obtained by deleting column j consists of the old square (rows not i, columns not j) and two A vertices. The other facet H across L has nine vertices, hence the six of L plus exactly three from outside G_R. Those available are the old row i (three vertices) and B (three vertices). Let l count the selected old-row vertices. The intersection H with F is a face containing exactly 4+l vertices, so l=0 or 2.

If l=2, H intersect F is a six-vertex triangular-prism ridge of F containing the old square and two old-row-i vertices. In the product grid this must be the column-deletion ridge C deleting j (the other ridge containing the square is R, which avoids row i). Then H=G_C by ridge adjacency. But H contains two A vertices and G_C contains only B outside F. Contradiction.

If l=0, H contains all three B vertices. Its intersection with G_C then contains exactly the old square and the three B vertices: seven vertices, impossible as a proper face of either product. This excludes N=14,15 and proves the theorem.

Consequently, for d>=5 and 3 in S, the universal chain lower bound improves to

    n_d(S) >= 16 + sum_(j=6)^d j = d(d+1)/2+1.

Indeed all faces of dimension >=5 have all three-faces decomposable, and each higher-dimensional step omits at least its dimension in vertices by strict omission. The separate stronger bound d(d+1)/2+3 when 4 is absent from S still applies and is not added twice.

## Status

Theorem A's analytic reduction, exhaustive finite enumeration, and sharp witness establish the exact facet minimum for this spectrum. Theorem B is analytic conditional only on the previously proved universal omission and small four-dimensional classification. Both require independent mathematical review and scoped priority review. No new complete-original scoreboard count.

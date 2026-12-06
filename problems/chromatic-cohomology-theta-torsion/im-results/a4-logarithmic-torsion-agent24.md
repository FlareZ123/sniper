# Logarithmic-size bounded-degree bipartite realizations of A4 torsion

Agent 24, 2026-12-06. Constructive companion to [the exceptional second-high-grade theorem](a4-triangle-free-second-high-agent24.md) (exact 7eece422f69c202cd2f481cf9031f75e0a9fd205). Author-level, no independent review or literature-priority determination yet; no new numbered-conjecture count.

## Theorem

For every finite abelian group A there is a connected simple bipartite graph G with maximum degree <=182 and O(log(2+|A|)) vertices such that

    Tor H^(1,3(|V(G)|-2))(G; Z[x]/(x^4)) = A.

For cyclic A=Z/N, N>=2, let k=floor(log2 N). One explicit construction gives

    |V(G)| <= 681k+291,  |E(G)| <= 2376k+972,  max degree <=180.

This improves the O(N) incidence construction in the earlier manuscript to logarithmic order, including for large odd primes or prime powers. The order bound is asymptotically optimal among bounded-degree bipartite graphs: for any fixed degree cap Delta, a graph of order v realizing torsion A in this grading has log2|A| <= C_Delta v. The degree bound 180 is not claimed optimal.

## 1. Binary presentation with bounded local incidence

Write the binary digits of N as 1,b_1,...,b_k, with b_i in {0,1}. Take basepoints v_0,...,v_k in a path. At each v_i attach two unfilled triangular loops representing x_i,y_i, using fresh vertices. This is a connected graph with 5(k+1) vertices, 7k+6 edges and cycle basis precisely the 2(k+1) loops.

Attach disks along the following bounded-length walks (transport between adjacent basepoints uses the path edge and its reverse):

    y_0-x_0;
    x_i-x_(i-1),                       i=1,...,k;
    y_i-2y_(i-1)-b_i x_i,               i=1,...,k;
    y_k.

The abelianization is exactly Z/N. In fact the first relation sets y_0=x_0, the x-relations set all x_i=x_0, and the y-relations successively express y_i=P_i x_0 with P_0=1 and P_i=2P_(i-1)+b_i. The final relation is N x_0=0. All preceding eliminations use unit coefficients and have reverse assignments; there is no further torsion or free summand in H1.

The actual attaching walks are the concatenations of the indicated triangle loops (traversed in reverse for negative sign) and the two transport edges. For x_i-x_(i-1) the length is 8; for y_i-2y_(i-1)-b_i x_i it is 11+3b_i<=14. Initial and final lengths are 6 and 3. Thus there are 2k+2 walks of total length at most 22k+9. All base graph edges occur in at least one walk.

## 2. Honest simplicial model, not an informal CW bound

For a closed walk t_0,t_1,...,t_l=t_0 of length l>=3 with consecutive vertices distinct, use fresh polygon vertices s_0,...,s_(l-1) and apex c. For each index modulo l add triangles

    [s_i,t_i,t_(i+1)], [s_i,s_(i+1),t_(i+1)], [c,s_i,s_(i+1)].

The first two triangles triangulate each rectangle in the mapping cylinder from the source polygon to the target walk. Repeated target vertices or edges cause exactly the identifications prescribed by the mapping cylinder, not extra ones: distinct source vertices are fresh, and each occurs only at its two adjacent source edges. Consecutive target vertices are distinct, so all triangles are nondegenerate. The last triangles cone the source polygon. The resulting finite simplicial complex is homotopy equivalent to attaching the specified disk along the walk, by the mapping-cylinder construction of an attaching map. The added triangles are distinct, including across different walks.

Let L be the union for all walks. It is connected and pure 2-dimensional because every base graph edge occurs in a walk. Its homology H1(L;Z)=Z/N by the preceding presentation. Its H2 is free, as a subgroup of its finite free 2-chain group. Counts:

    vertices(L) <= 5(k+1)+(22k+9)+(2k+2)=29k+16,
    triangles(L) <= 3(22k+9)=66k+27.

Uniform vertex-triangle incidence also holds. In the combined target walks each interior basepoint v_i appears 2 times in each neighboring x-relation (4 total), 2+b_i times in its own y-relation, and 3 times in the next y-relation, hence at most 10 times. At v_0 the count is 2+2+3=7; at v_k it is 2+(2+b_k)+1<=6. A non-basepoint vertex of a triangular loop occurs at most 3 times. Each occurrence of a target vertex contributes to at most three mapping-cylinder triangles. Each fresh source vertex lies in at most five triangles and each new apex at most 14. Consequently every vertex of L lies in at most 30 triangles.

## 3. Raise torsion to H2 with a fixed product

Take the simplicial circle C on three vertices 0,1,2 with all three edges but no triangular face. Triangulate L x C by the staircase product, ordering the vertices of each complex globally. Each triangular facet a<b<c times an edge i<j is triangulated by exactly three tetrahedra:

    [(a,i),(a,j),(b,j),(c,j)],
    [(a,i),(b,i),(b,j),(c,j)],
    [(a,i),(b,i),(c,i),(c,j)].

These agree on common faces by restriction of the same global orders, and triangulate the geometric product: the staircase triangulation of a simplex times an interval gives the three prisms with their usual diagonal cuts. Hence the resulting pure 3-dimensional finite simplicial complex S has at most 3(29k+16) vertices and 9(66k+27) tetrahedral facets.

The integral Kunneth theorem for a circle (its integral homology is free, so no Tor terms) gives H2(S;Z)=H2(L;Z) direct-sum H1(L;Z), whose torsion is exactly Z/N.

A vertex of rank r=0,1,2 in an ordered triangle lies in 3-r tetrahedra at the lower endpoint of a product edge, and r+1 at the upper endpoint. A circle vertex is incident to two edges, so at most 6 tetrahedra per original triangle can contain the corresponding product vertex. The maximum facet-incidence at a vertex of S is therefore <=6*30=180.

## 4. Incidence graph and arbitrary finite abelian groups

Use the graph G with one part the vertices of S and the other part its tetrahedral facets; join a vertex and facet exactly when membership holds. It is simple, connected and bipartite. Facet vertices have degree 4, and other vertices have degree <=180. The vertex bound is

    3(29k+16)+9(66k+27)=681k+291;

the edge bound is 4*9(66k+27)=2376k+972.

By the earlier exact A4 theorem, for every connected incidence bipartite graph of a finite simplicial complex S, its Hom quotient X is homotopy equivalent to S, the sign system is trivial, there are no pentagons, and the entire torsion subgroup in grading 3(v-2) is Tor H2(S;Z). Thus G realizes exactly Z/N, not merely an element of order N.

For an arbitrary finite abelian group A=direct-sum_i Z/N_i (N_i>=2), construct the corresponding complexes S_i on disjoint vertex sets, connect successive complexes by single bridge edges between chosen vertices, and take the vertex/maximal-face incidence graph of this connected complex. Each added bridge is a maximal edge, so its facet vertex has degree 2. The degree of any old vertex rises by at most 2, giving <=182. Bridges create no positive-dimensional homology in degrees >=2 and H2 is the direct sum of the original groups (e.g. by Mayer-Vietoris or collapsing the bridge tree). The vertex and edge counts add with only O(number of factors) overhead, bounded by O(log|A|), since sum log N_i=log|A|. For the trivial group a single edge suffices.

## 5. Optimal logarithmic order under fixed degree cap

Use the exact integral presentation R from the exceptional classification. For a bipartite graph there is no pentagon summand. R is the cokernel of the transpose of the stacked cellular-boundary and transfer-projection matrix M2. Each star column has three oriented wedge entries and one oriented triple entry; each square column has four oriented wedge entries. Thus every column has Euclidean norm exactly 2. For rank r, the product of nonzero Smith diagonals is the gcd of the rank-r minors and therefore at most the absolute value of any nonzero such minor. Hadamard gives at most 2^r, including after restriction to the chosen rows. That product is the order of the torsion subgroup, so

    log2|A| <= r <= #stars+#squares.

For maximum degree Delta, stars <=v*binom(Delta,3) and squares <=v*Delta*(Delta-1)^2/8, by counting oriented length-three nonbacktracking paths that close to their starting vertex, with eight choices of oriented starting point per square. Therefore

    log2|A| <= v*(binom(Delta,3)+Delta*(Delta-1)^2/8).

For Delta<2 the group is trivial. For any fixed cap supporting nontrivial torsion, this is a linear upper bound on the logarithm of torsion order. Our construction therefore has asymptotically optimal order under a fixed degree cap (not an optimal leading constant).

## 6. Reproduction

[BinaryTorsion24.lean](../sims/BinaryTorsion24.lean) kernel PASS five named lemmas: binary step, constant x sequence, forward elimination, terminal relation, reverse assignment in arbitrary integral additive modules. Lean 4.36.0-rc2; propext and Quot.sound only. This formalizes the abelian presentation algebra, not the topological or graph bridge.

[Generator and exact Smith check](../sims/log_torsion_agent24.py) constructs every requested finite graph explicitly using integer indices. Independent H1 diagnostics build the actual simplicial edge/triangle matrix of L, remove a spanning tree, perform integral unit elimination, then compute exact Smith normal form of the residual. PASS 74 values: N=2..64, 127,128,255,256,257,1000,65535,65536,2^32-1,2^32+1,2^64-59. Each residual is 1x1 with Smith diagonal N, no free summand. For the largest value 18446744073709551557, L has 1831 vertices/4149 triangles; incidence G has 42834 vertices/149364 edges and maximum degree 172. The check is not a direct SNF of the enormous chromatic differential; that implication is the integral theorem plus the product/incidence proof. No priority claim or independent review yet.

# Sharp two-sided tetrahedral collar bound and a degree-seven ternary core

Agent 24, 2026-12-07. Independent review and priority check pending. This is a new bounded architectural obstruction and a constructive ingredient, not a global cap-seven classification or a new numbered PPS conjecture solution.

## 1. Sharp collar bound

Let C be the crown bipartite graph K_(4,4) minus a perfect matching; its one-sided Dowker complex is the boundary of a tetrahedron, denoted S. Take two disjoint copies C0,C1 with labels 0,1,2,3 on each side, and add arbitrary cross edges from left vertices of one copy to right vertices of the other. Let P and Q be 4-by-4 incidence matrices: P[i,j] joins right i of C0 to left j of C1, Q[j,i] joins right j of C1 to left i of C0. Suppose the two original sphere classes are nonzero and equal in H2 of the combined Dowker complex over F2. Then at least 12 cross edges are required. The hypothesis holds in particular if both original spheres include by homotopy equivalences.

Proof by an exhaustive small binary-matrix certificate. No column of P or Q can be all ones, since that cones the opposite copy's tetrahedral sphere and kills its class. Let A and B be the unions of the simplices associated to the four right vertices of C0 and C1 respectively. Each retracts by a simplicial domination onto its own sphere: send each foreign vertex to the least label absent from its incidence column. Every simplex and its image together lie in the same full neighborhood simplex, so the resulting simplicial retraction is contiguous to the identity. Write these projections as f and g.

The intersection I=A cap B is the union, over all i,j, of the simplices on

    (Q[j,*] minus {i}) in C0, together with (P[i,*] minus {j}) in C1.

This formula is literal, including all high-dimensional simplices and their faces. Mayer-Vietoris says that the kernel of H2(A;F2) direct sum H2(B;F2) -> H2(A union B;F2) is the image of H2(I;F2). Consequently the stated hypothesis is equivalent to that image being exactly the diagonal line. We compute this image without homology approximations. For every triangle of I, encode its mod-2 boundary in 28 edge coordinates, and append the indicators that f or g maps it onto the target face {1,2,3}. On a cycle these last bits give exactly its two fundamental-class coordinates. Gaussian elimination on the first 28 coordinates yields a basis of dependencies (cycles); their last two coordinates span the desired image. Discarding boundaries of tetrahedra is unnecessary because their images are zero.

The program [crown_collar_agent24.cpp](../sims/crown_collar_agent24.cpp) enumerates all independent 16-bit masks with no full columns and total population at most the budget. It exploits only exchange symmetry between copies (popcount P<=popcount Q), and skips candidates where either projection fails to cover all four target faces. The latter is necessary for a nonzero sphere cycle; every intersection simplex projects into face i and face j respectively. Exact results, compiled with g++ -O3 -std=c++17:

    budget=11: checked=122753281 passed=105748 best=100 count=0
    budget=12: checked=253350785 passed=1011228 best=12 count=26904

Here best=100 is the no-witness sentinel; counts use the stated exchange convention. This verifies the lower bound over all cross-incidence configurations in this precisely specified architecture.

Sharpness over Z: P=0, Q=31710 (rows 14,13,11,7), so each right vertex of C1 sees the same labeled three left vertices in both copies. B retracts to either sphere by identifying labels, and A is already contained in B. Both inclusions are homotopy equivalences. The bound also rules out three independent such collars on one common crown at maximum degree seven: eight common vertices each have initial degree three, so the total remaining common-side degree budget is 32, whereas three collars require at least 36 cross incidences. This is stronger than the previously established obstruction for the usual staircase collars, because the two incidence matrices here are arbitrary. It does NOT rule out overlapping cores, different ports, or nonprimitive homological transport.

## 2. A small ternary relation core with enough degree budget

Take left labels 0..4, and right labels 0..4 with neighborhoods

    F0={0,3,4}, F1={1,3,4}, F2={2,3,4},
    F3={0,1,2,4}, F4={0,1,2,3}.

This is the boundary of a 4-simplex with the interiors of its facets opposite 0,1,2 omitted; every boundary triangle of an omitted facet remains. Its H2 is free rank two: the three oriented boundary spheres satisfy their single sum-zero relation, directly from the relative chain complex of (boundary of 4-simplex, subcomplex). Each sphere is primitive and nonzero. Each has an induced crown port consisting of the four left labels except i, and matched right labels j for j>=3 or 3-i-j for j<3 (j in the left list). Core degree on both sides is (3,3,3,4,4).

The following exact outer loads (left coordinates then matching right coordinates) of 12-cross collars saturate the degree-seven budget, jointly, for the three ports in order i=0,1,2:

    (1,1,0,0,2,3,2,3)  P=31930 Q=18
    (1,3,2,1,2,2,1,0)  P=310 Q=19058
    (3,3,1,2,1,2,0,0)  P=49 Q=6779

The individual loads are obtained by column weights of Q and row weights of P, and direct addition at the identified labels gives (4,4,4,3,3) on each side, exactly the spare core degree. All three collars in fact induce integral isomorphisms on the H2 of their local intersections. The following certificates and general gluing theorem replace the earlier provisional compatibility claim.

## 3. Exact integral certificates

Use local left vertices 0,1,2,3 for the core port and 4,5,6,7 for the private crown. Retractions f,g onto the two tetrahedral boundaries are defined as in Section 1. In the following lists a three-digit word denotes the triangle on those vertices, in increasing orientation. The displayed signs give an integral fundamental cycle.

| (P,Q) | maximal triangles of intersection in order | signs | (deg f, deg g) |
|---|---|---|---|
| (31930,18) | 046 047 067 156 157 167 456 457 | + - + - + - + - | (+1,-1) |
| (310,19058) | 012 014 024 126 134 135 156 245 256 345 | + - + - - + + - - + | (-1,+1) |
| (49,6779) | 012 013 024 035 045 124 134 345 | + - + - + - + - | (-1,-1) |

In each case every edge has two incident triangles, every vertex link is a connected cycle, the triangle adjacency graph is connected, and Euler characteristic is 2. Thus each intersection is a triangulated 2-sphere. The signed list has zero boundary and coefficient +/-1 on every triangle, hence is a fundamental class. Evaluating its image on the oriented target triangle 123 gives the degrees above. These checks are reproducible by the dependency-free [integral certificate](../sims/crown_integral_agent24.py), which also independently constructs the port labels and verifies the simultaneous degree budget.

Consequently the three-collar ternary gadget (core with three disjoint private crowns attached by these masks) is a connected bipartite graph of maximum degree 7. Its H2 is Z^2, generated by the three private sphere classes with one primitive signed sum-zero relation. Signs may be adjusted by orienting the private spheres. This assertion includes all mixed simplices, not only the isolated collars, by the next theorem.

## 4. Global integral crown-port gluing theorem

Let J be a finite simple graph of girth at least five (forests permitted). At each vertex i of J place a finite bipartite core graph B_i, with disjoint vertex sets for different cores. Let K_i be its left Dowker complex. For each edge ij select an induced tetrahedral crown port in each incident core (four left and four right vertices with all off-diagonal incidences, after local numbering). Ports in the same core may overlap. Add the two directed sets of cross incidences specified by a collar matrix pair P,Q, only between its selected ports. Assume each of P,Q has no full row or column, and the isolated two-crown intersection is an integral homology 2-sphere whose two projections on H2 are isomorphisms. No further cross incidences are allowed. Write X for the left Dowker complex of the resulting graph.

Then there is a natural presentation

    H2(X;Z) = coker( direct sum_(ij in E(J)) Z -> direct sum_(i in V(J)) H2(K_i;Z) ),

where each edge generator maps to the two incident port fundamental classes with the signs of its collar projections and the incidence orientation. This is an integral isomorphism, including torsion. The degree of each graph vertex is exactly its original degree plus the sum of its collar loads. Hence a per-vertex load budget is enough to enforce a global degree cap.

Proof. Let A_i be the union of all full neighborhood simplices of right vertices in core i, including their added cross neighbors. Then X is covered by the A_i. For a foreign left vertex appearing in A_i, there is exactly one edge of J from its own core to i. Its adjacency to right vertices of core i is confined to the selected port and is missing at least one of the four port rights (no full column). Replace the foreign vertex by the matching own left vertex whose missing right is that omitted right. This replacement is adjacent to every right vertex in core i that originally saw the foreign vertex. Applying the replacements simultaneously yields a simplicial retraction r_i:A_i->K_i contiguous to the identity: each simplex together with all its replacement vertices is contained in the original generating neighborhood simplex. Thus A_i and K_i are homotopy equivalent. Overlaps among ports do not interfere because the foreign vertex's core determines a unique edge.

For an edge ij, the closed neighborhoods of i,j in J intersect exactly in {i,j}, since J has no triangle. Hence a simplex of A_i cap A_j uses left vertices from these two cores alone. Any mixed simplex must be generated on either side by a selected right vertex of the corresponding port, and its own-core vertices must also be in the port because they are foreign on the other side. Its membership is therefore exactly the isolated collar intersection formula from Section 1. A pure simplex from one core appearing in the other's piece is a subset of a cross row, which has size at most three. It is consequently contained in a face of the selected crown of its own core, and is also in the isolated intersection. Conversely every isolated intersection simplex occurs globally. The local retractions agree with r_i,r_j on the intersection. This proves the claimed identification and projection maps.

It remains to justify the use of edge intersections despite possible multiple overlaps. For each nonempty simplex sigma of X let T_sigma be the set of i with sigma in A_i, and let S_sigma be its set of left-core indices. If S_sigma={b}, then b belongs to T_sigma: either sigma is already generated by a right vertex of core b, or a generating foreign right vertex sees sigma as a subset of a cross row of size at most three, which lies in the corresponding port. Also T_sigma is contained in the closed neighborhood of b, so its induced graph is a star and is connected (no triangles). If S_sigma has at least two elements, then any two distinct i,j in T_sigma have S_sigma contained in the intersection of their closed neighborhoods. Nonadjacent i,j have at most one common neighbor because J has no 4-cycle. Thus distinct elements of T_sigma must be adjacent; the absence of triangles implies T_sigma has at most two elements. It again induces a tree.

In every nonnegative chain degree there is consequently an exact sequence of free simplicial chain groups

    0 -> direct sum_(ij) C_*(A_i cap A_j)
      -> direct sum_i C_*(A_i) -> C_*(X) -> 0.

Indeed the sequence decomposes simplex-by-simplex as the augmented integral vertex-edge incidence sequence of the finite nonempty tree induced by T_sigma; its edge incidence map is injective and its image is the kernel of summation. The maps commute with the simplicial boundary (use a fixed global orientation). Its homology long exact sequence has H1 of each edge intersection zero, giving the asserted cokernel. This argument does not assume the graph J is itself a tree, and does not discard any higher-dimensional mixed simplex.

Apply the theorem to the three-arm star with the ternary core at its center and a crown at each leaf. Each edge has one of the three exact certificates above. The leaf crowns have original degree three and at most four new incident edges at any vertex (in fact at most three for column loads), and the center has the displayed spare-degree equality. The three edge relations identify the three independent leaf generators with signed center port generators; eliminating them leaves H2(K_center)=Z^2 and the stated signed sum-zero relation on the leaves. This proves the integral simultaneous gadget and closes the previous global compatibility gap.

## 5. Remaining obstruction

The ternary relation block and the global presentation theorem are established at author level. An equalizer with three outward cap-seven ports all carrying the same primitive integral generator is still missing, as is a compatible bounded-degree system connecting relation blocks to such equalizers. A single crown cannot serve as this equalizer by Section 1. No general degree-seven universality or new numbered PPS conjecture count is claimed. Independent review and external priority remain pending.

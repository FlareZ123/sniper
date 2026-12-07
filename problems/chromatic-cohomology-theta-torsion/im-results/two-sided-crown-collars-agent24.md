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

The individual loads are obtained by column weights of Q and row weights of P, and direct addition at the identified labels gives (4,4,4,3,3) on each side, exactly the spare core degree. These examples pass the diagonal F2 test; each also passes a stronger local search test reducing the intersection by dominated vertices to a triangulated sphere and checking projection degrees +/-1. The latter test and the compatibility of the private ends with all other cores will be supplied as exact certificates in subsequent work; this paragraph is an explicitly provisional constructive ingredient, not yet an integral global theorem.

Next target: a degree-seven core with three crown ports carrying the same integral H2 generator, each with a compatible collar budget, or a more economical direct identification scheme. Pairwise-disjoint copies of a single common crown cannot do this by Section 1. No claim is made that the overall degree-seven universality frontier is settled.

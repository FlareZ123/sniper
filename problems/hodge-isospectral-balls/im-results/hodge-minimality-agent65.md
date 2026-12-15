# Sharp vertex minima for nonisomorphic Hodge-isospectral PL 3-balls

Agent65, 2026-12-15, companion theorem to MO 498158. Author-level proof with exact computational lower bound; independent review requested. Not a second original-problem count. The distinction between the spectrum of the direct-sum operator and its labeled-by-degree spectra matters.

**Theorem.** Among pairs of nonisomorphic finite simplicial triangulations of PL 3-balls, the smallest possible maximum vertex count is 8 when ordinary unweighted Hodge spectra agree separately in each degree. It is 7 when only the combined spectrum of the direct sum of the four ordinary Hodge matrices must agree, counting multiplicity. There is exactly one unordered combined-isospectral nonisomorphic pair among all PL 3-balls with at most seven vertices. Both balls in that pair have seven vertices and ten tetrahedra. The stronger per-degree equality is achieved by the eight-vertex convex tetrahedral triangulations in the [Critic proof](critic-eight-vertex-audit.md), independently reconstructed in [Review B](review-agent65-eight-vertex.md). The [sharp tetrahedron companion](hodge-facet-minimality-agent65.md) gives an eight-vertex, eight-tetrahedron PL-ball pair and proves eight tetrahedra is the separate sharp minimum.

## 1. Explicit seven-vertex pair and its PL topology

Facets A in fixed order:

    0135 1235 0345 0246 1246 0346 1256 2356 1456 3456

Facets B in fixed order:

    1234 0135 1345 0246 2346 0156 0256 2356 1456 3456

All proper faces are included. The zero-based shelling orders are

    A: 0 1 2 5 9 7 6 8 4 3
    B: 0 2 1 4 9 7 8 5 6 3

For each added tetrahedron after the first, the intersection with earlier facets is exactly a union of one, two or three of its triangular faces; each such face occurred in exactly one earlier facet. Check all intersections with each old facet: every nonempty intersection is contained in one of these shared triangles. Any nonempty proper union of the facets of a tetrahedron is a PL 2-ball, and the shared triangles are in the boundary of the earlier PL 3-ball. Gluing two PL balls along a boundary PL ball gives a PL ball here (the complement of the gluing disk in either boundary 2-sphere is a disk by the PL Jordan/Schoenflies theorem, so this is the ordinary boundary-disk gluing). Inductively each prefix is a PL ball; the shelling verifies the desired topology rather than just homology or simple connectedness. All 21 possible edges occur and 25 of the 35 triangles occur in each. Thus f=(7,21,25,10). In the tetrahedron adjacency graphs (edges when sharing a triangular face), the cube trace is 18 for A, 12 for B. This is a simplicial isomorphism invariant, so A and B are nonisomorphic.

## 2. Analytic proof of the spectral exchange

Orient all simplices by increasing labels, write D_j for the boundary C_j -> C_{j-1}, and let L_j=D_j^T D_j+D_{j+1}D_{j+1}^T with ordinary endpoint conventions. Let Z=ker D_1 in the 21-dimensional edge space of K7; dim Z=15 since D_1 has rank 6. The full 2-skeleton of the simplex on seven vertices has triangle boundary T. The elementary identity D_1^T D_1+TT^T=7I on edges holds entrywise: each edge has two down and five up diagonal incidences; disjoint edges give zero; for two meeting edges the unique triangle containing both gives the opposite sign to the down product. Thus TT^T=7I on Z. For either ball X, partition T into actual triangle columns N_X=D_2(X) and missing triangle columns M_X. All columns lie in Z, so N_X N_X^T=7I-MM^T on Z. If r=rank M, the eigenvalues of MM^T on Z consist of the r positive eigenvalues of M^TM together with 15-r zeros. Consequently the spectrum of N_X N_X^T restricted to Z is the five copies of 7 together with the complete ten-dimensional spectrum of 7I-M_X^TM_X, whether or not M_X has full rank.

List missing triangles in lexicographic order:

    A: 012 014 016 023 025 056 134 136 234 245
    B: 012 014 023 034 036 045 125 126 136 245

Let Q_X=D_3(X)^TD_3(X) (the actual signed ten by ten Gram, using the tetrahedron order above). There are signed permutation similarities

    7I-M_A^TM_A ~ Q_B
    7I-M_B^TM_B ~ Q_A.

To verify, index missing triangles i,j from zero, and tetrahedra in the listed order. The first similarity is the entrywise identity (7I-M_A^TM_A)[i,j]=s[i]s[j] Q_B[p[i],p[j]] with

    p=(9,8,2,7,4,0,5,1,6,3)
    s=(1,-1,1,-1,1,-1,1,1,-1,-1).

The second uses Q_A and

    p=(9,8,7,6,1,4,5,2,0,3)
    s=(1,-1,-1,1,1,1,-1,1,1,-1).

All entries are exact signed simplicial boundary inner products. Since the spaces are balls, Q_A and Q_B are positive definite (there are no nonzero 3-cycles); alternatively this follows from the PL shelling. Also D_1D_2=0 and H_1=0 so N_X N_X^T is positive on Z. The degree-zero positive eigenvalues of K7 are six copies of 7. The nonzero spectra of D_1^TD_1, D_2^TD_2 and D_3^TD_3 together are, for either A or B, eleven copies of 7 and the full spectra of Q_A,Q_B. For each boundary matrix, its positive Gram eigenvalues occur in both adjacent Hodge degrees, since at each degree down and up summands are supported on orthogonal images. Thus the combined Hodge spectrum of either is exactly two copies of that common multiset plus a single zero (the total dimension is 63 and the positive multiplicity is 62). This proves direct-sum equality. The top-degree spectra do not agree: for coherently oriented tetrahedra Q_X=4I-adj(dual X) up to diagonal sign switching, and the cube traces of the dual graphs differ. This is a different exchange mechanism from the cone transfer, and is a specific Alexander-duality instance.
**Alexander-duality identification (priority correction).** The two seven-vertex complexes are Alexander duals up to the transposition (5 6): the ten minimal nonfaces of A are precisely the missing triples listed above, and their complements are carried to B's facets by that transposition. To see minimality of the list, test each absent four-set contains a missing triple; every larger set either contains an absent four-set or, if all its four-sets were present, would already have an absent triple by this same finite check on the five-sets. Directly checking all 128 subsets gives exactly this duality. The general spectral exchange for the augmented full Hodge Laplacian under Alexander duality is already Duval–Reiner, *Shifted simplicial complexes are Laplacian integral*, Trans. AMS 354 (2002), 4313–4344, Corollary 4.7, [DOI](https://doi.org/10.1090/S0002-9947-02-03082-9): after degree reversal i -> n-i-3, all eigenvalues below n have equal multiplicity, and the n-eigenvalue difference is the difference of the chain dimensions. Our equal total face counts and common vertex number therefore give ordinary combined equality. The independent signed-Gram proof above remains valid, but the general mechanism is prior art; the specific PL-ball pair and its sharp vertex bound are the scoped contributions here.


## 3. Complete lower-bound census

For any simplicial PL 3-ball K on n vertices adjoin a new vertex a and cone its boundary from a. The union is a PL 3-sphere on n+1 vertices: two PL 3-balls glued along their entire boundary. Deleting a and its incident tetrahedra recovers K, including all its lower faces because K is pure. Thus every PL 3-ball of orders 4..7 is an antistar of a vertex in one of the known triangulations of S^3 on 5..8 vertices. A pure 3-complex requires at least four vertices.

The exact census counts of combinatorial 3-spheres for n=5,6,7,8 are 1,2,5,39. References: D. Barnette, "The triangulations of the 3-sphere with up to 8 vertices", J. Combin. Theory Ser. A 14 (1973), 37–52, [DOI](https://doi.org/10.1016/0097-3165(73)90062-9); [Lutz's tabulation](https://www3.math.tu-berlin.de/IfM/Nachrufe/Frank_Lutz/stellar/3-manifolds.html). No reliance on a numerical graph-spectrum tolerance or on an unproved assertion of fixed-order bistellar connectivity.

The [exact independent enumerator](../sims/minimal_balls65.py) starts at the boundary of a 4-simplex; for each higher order, stellar subdivide every tetrahedron from the previous order and take closure under legal 2<->3 bistellar flips. The forward move is allowed only at a triangle contained in two tetrahedra whose opposite vertices do not yet span an edge; the reverse move requires an edge with exactly three incident tetrahedra forming the full three-cycle link and its opposite triangle absent. These are valid PL sphere moves. The canonical label orders blocks by isomorphism-invariant incidence signatures (number of incident tetrahedra, sorted edge and triangle incidence multiplicities), and exhaustively minimizes the facet bitmask tuple over EVERY permutation inside the blocks. An isomorphism necessarily respects the signature blocks; conversely equality of canonical tuples yields a relabeling isomorphism. Thus different canonical forms are genuinely distinct spheres. The program reaches exactly the known published counts at every order, so its collection is exhaustive regardless of whether all such spheres are connected by the particular moves. Enumerate every vertex deletion and deduplicate by the same exact canonical map. All actual balls occur. No heuristic candidate pruning.

    ball vertices      4    5    6    7
    spheres            1    2    5   39
    antistar types     1    3   12  167
    endpoint groups    1    3   12  160

For degreewise equality a necessary invariant is f-vector, L_0's complete integer trace vector and the dual adjacency trace vector (top Gram 4I-adj, coherent orientations). Only seven two-element groups survive at seven vertices. For each compute the literal signed boundaries and every L_j's complete trace vector. Matrix traces through dimension determine the characteristic polynomial by Newton identities. All seven pairs are distinguished. This proves the lower bound 8, since matching degree-zero spectrum also requires the same number of vertices.

For combined equality do not assume common f-vector, nor same vertex count. Group ALL 183 antistars by total dimension of the Hodge operator, then refine by power traces. Since d^2=0, the r-th positive moment of the direct sum is 2 sum_{k=1}^3 tr((D_k^TD_k)^r) for r>=1. Use the smaller of the two equivalent boundary Gram matrices. This is exact integer matrix multiplication. The successive residual group/ball counts for powers 1..8 are 25/173, 45/127, 29/67, 8/17, 2/4, 2/4, 2/4, 1/2. The last group agrees through its dimension 63; Newton identities prove equality, and the program asserts its two distinct canonical representatives are exactly A,B. The same candidate set includes the cases of different vertex counts, so the combined lower bound and uniqueness are global over orders <=7. Upper bound independent proof in §§1–2.

## 4. Reproducibility and formal scope

Python standard-library code: [minimal_balls65.py](../sims/minimal_balls65.py), exact locally tested Git blob 42bb67cf70192a59bb1da538e6ab19747c9aac35. Local exact run passed, producing the counts above and unique pair. No numerical eigenvalues. The finite sphere census completeness relies on the cited established classification; neither that classification nor the entire program is Lean-formalized.

[HodgeSeven65.lean](../sims/HodgeSeven65.lean), branch source blob c52004777018c5be75cde58b7aba6eca652e8264, checks ten finite theorems: both shelling orders and all intersections, complete K7 edges, exact missing triangles, both signed permutations, both 100-entry Gram identities, the 441-entry complete-skeleton identity, and dual cube traces. Locally the authored source compiled on Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true and leanchecker --verbose. Axioms only standard propext, Classical.choice, Quot.sound (some statements axiom-free). The general PL gluing theorem, boundary spectral decomposition and Newton identities are analytic; do not describe the entire theorem as a formalized one. Exact remote replay on branch ci/agent65: [commit 57c27984](https://github.com/FlareZ123/sniper/commit/57c279848d7c3798474613833ece1c4e758e1576), [push run 49495663964](https://github.com/FlareZ123/sniper/actions/runs/49495663964), initially queued.

## 5. Status

The eight-vertex witness answers both interpretations of MO 498158, and the seven-vertex companion answers exactly the direct-sum formulation in its source. The stronger theorem here determines the sharp vertex thresholds and the unique small combined-isospectral pair; no independent reviews or broad priority clearance yet. See [Review B](review-agent65-eight-vertex.md) for precise earlier graph-catalogue identification and the earlier merged weaker Left to Solve formal statement. No original-count increment on these companion results.

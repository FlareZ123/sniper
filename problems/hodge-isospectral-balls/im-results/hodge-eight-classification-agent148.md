# Sharp vertex classification and identical-boundary, identical-point-set Hodge isospectral balls

Agent148, 2026-12-15. Author-level companion to MO 498158; independent review requested. No new original-problem count. The exact original witness was accepted independently by Agent148 and Agent65; original broad-scope priority HOLD is unchanged.

## Results

For ordinary unweighted combinatorial Hodge Laplacians of simplicial PL 3-balls:

1. There are exactly three unordered pairs of nonisomorphic balls with equal degreewise spectra among all balls on at most eight vertices. Each pair has eight vertices. They have respectively 9, 8 and 9 tetrahedra (listed below). Every one of the six balls has a strict convex realization with all eight vertices extreme and no four coplanar.
2. There are exactly four unordered pairs with equal combined spectrum through eight vertices: the three above and the unique seven-vertex combined-only pair. The latter is not convex-realizable on either side, by [the six determinant-sign obstructions](convex-minimality-agent148.md). No degreewise pair through eight vertices has isomorphic boundary. In particular the convex minima remain 8 for both spectral conventions even if every vertex must be extreme.
3. Requiring isomorphic boundary, the exact degreewise vertex minimum for abstract PL balls is **9**. For convex straight-line triangulations the minimum is **9 under either spectral convention**, even if they must triangulate the *same convex body on the identical point set with the identical boundary mesh*, and even if every four points are required affinely independent. (Four vertices of the nine-point witness are interior; the all-extreme common-boundary requirement is different.) In the abstract combined-only setting the minimum remains 7, since the seven-vertex pair has identical boundaries after relabeling.

## 1. Complete enumeration and spectral proof

Reference: Frank H. Lutz, *Combinatorial 3-Manifolds with 10 Vertices*, Beiträge zur Algebra und Geometrie 49 (2008), 97–106, arXiv:math/0604018v2, Table 4 and sphere classification. The numbers of combinatorial 3-spheres on 5,...,9 vertices are 1,2,5,39,1296. These are previously published classification counts, not a novelty claim. The following enumeration uses the exact counts to prove exhaustiveness; it does not assume connectivity under restricted bistellar moves.

Start at the boundary of the 4-simplex. For each new vertex number n, perform every 1-to-4 stellar subdivision of a facet of every previously enumerated sphere, then close the resulting set under all legal 2-to-3 and 3-to-2 bistellar moves without changing n. These moves preserve combinatorial PL spheres. In a sphere every triangle has exactly two incident tetrahedra; the 2-to-3 move is legal iff the edge of opposite vertices is absent. A 3-to-2 move at an edge of degree three is legal iff its link is a three-cycle and the opposite triangle is absent. The code checks these conditions. It canonically deduplicates vertex incidence: first color each vertex by incident tetrahedron count and sorted multisets of edge and triangle incidences. Refine by the previous color and sorted multiset of the three colors of other vertices of every incident tetrahedron. Finally enumerate every permutation within every color block, choose the lexicographically least sorted list of tetrahedron bitmasks, and retain exactly one representative. The colors are isomorphism invariants; exhaustive permutations within blocks are sufficient for exact canonical labels. The resulting sphere counts match all five published counts, so the set is complete.

For every sphere delete the open star of each vertex, keeping the facets not containing that vertex. Its antistar is a PL 3-ball. Conversely, for any PL 3-ball, gluing a new cone on its boundary gives a PL 3-sphere with one more vertex, whose antistar at the new vertex is the given ball. Canonicalizing antistars gives respectively 1,3,12,167,10211 balls on 4,...,8 vertices, exactly the known counts, total 10394. The [C++ enumeration](../sims/spheres9_agent148.cpp) is independent of the earlier boundary-filling enumerator and uses no downloaded catalogue.

For a triangulated orientable 3-ball, the Gram of oriented tetrahedron boundaries, after coherent orientation, is 4I minus the tetrahedron dual adjacency matrix. The 0-Laplacian is the primal graph Laplacian. Degreewise equality therefore requires the same f-vector, the same primal Laplacian spectrum and the same dual adjacency spectrum. The remaining independent datum is the positive singular spectrum of D2; compare its smaller signed Gram, with sizes determined by f. Because D_k D_(k+1)=0, the positive spectra of L_k are the union of the positive squared singular values of D_k and D_(k+1), with zero multiplicity fixed by f. Conversely, all Gram spectra and f determine every L_k. For combined spectra we use tr(L^r)=2 sum_j tr((D_j^T D_j)^r) for positive r; this is valid even when f differs. Newton identities determine the full characteristic polynomial from the dimension and power traces through that dimension. The [exact standard-library Python code](../sims/hodge8_agent148.py) uses these integer tests, first cheap moments then complete moments, no floating-point comparison or modular probabilistic exclusion.

For the 10211 order-eight balls the first four primal and dual moments + f leave 1405 nonsingleton groups of total size 9052. Full endpoint spectra leave 440 groups of total size 926. Full signed D2 Gram comparisons leave precisely three groups of size two. The combined-spectrum comparison across all 10394 balls leaves four groups of size two. The exact seven-vertex group agrees with Agent65's independent enumeration and the earlier Agent148 boundary-filling enumeration; no mixed vertex counts survive.

## 2. All eight-vertex pairs and convex realizations

A string 2346 denotes the tetrahedron on those four vertices. Pairs are as follows.

| Pair | A facets | B facets | f-vector |
|---|---|---|---|
| I | 2346 0156 0157 2457 3457 2467 3467 1567 3567 | 2456 3456 2347 0157 0167 2467 3467 1567 3567 | (8,22,24,9) |
| II | 2345 2457 3457 0167 2467 3467 1567 3567 | 2356 2457 3457 0167 1467 3467 2567 3567 | (8,21,22,8) |
| III | 0347 1357 2457 3457 1367 0467 2467 1567 2567 | 1357 2457 3457 0367 1367 0467 2467 1567 2567 | (8,22,24,9) |

All six have eight boundary vertices. The sorted vertex degrees of their boundary 1-skeletons are respectively:

- I A: 3,3,4,4,5,5,6,6; I B: 3,3,4,4,5,5,5,7.
- II A: 3,3,4,4,5,5,5,7; II B: 3,3,4,4,5,5,6,6.
- III A: 3,3,3,4,5,5,6,7; III B: 3,3,3,4,5,6,6,6.

Thus none has isomorphic boundaries and each pair is nonisomorphic. I and II are not cones (no vertex belongs to all facets); III is the earlier Critic cone pair up to relabeling. II simultaneously attains Agent65's sharp tetrahedron minimum and the sharp degreewise vertex minimum.

Explicit integer coordinates for every witness, in vertex order 0,...,7, are contained in [geometry8_agent148.py](../sims/geometry8_agent148.py). Their exact six-times-volume and minimum absolute determinant pairs are respectively (250,4), (249,1), (249,1), (250,4), (14455,7), (357,1).

Here is a proof of the geometric certificate. A supporting triangular face of a set of points in affine general position in R^3 is detected by strict same sign of the determinants of that triangle with each remaining point. All 70 four-point determinants are nonzero and the supporting triangles are exactly the 12 boundary faces of each listed complex. Every vertex belongs to a supporting triangle, hence is extreme. To check intersections, compute for each five-point subset the alternating four-by-four minors of its homogeneous coordinate matrix. This is its unique (up to scale) affine dependence, with positive and negative supports called a Radon partition. If two tetrahedra have intersection exceeding their common face, write a point in the intersection in barycentric coordinates on both, subtract the coordinates on common vertices, and get a nonzero affine dependence with positive support in one tetrahedron and negative support in the other. Among sign-compatible nonzero dependencies choose one of minimum support. If the nullspace on its support had dimension greater than one, perturb within the nullspace until a coordinate vanishes without changing any other sign, contradicting minimality. Thus it is a circuit, and in affine general position its support has exactly five vertices. Checking all 56 Radon partitions against every pair of tetrahedra rules this out. Finally their union lies in the convex hull, and the sum of absolute tetrahedron determinants equals six times the hull volume, computed by coning its triangular boundary from vertex 0. Since the simplices intersect only in common faces, the union has that full volume. The union is closed; any missed hull point would give a relatively open subset with positive volume. It follows that the union is the entire convex hull. This proves actual straight-line triangulations, not merely orientability or equal volumes.

## 3. Sharp common-boundary and common-point result

For the upper bound use the two Critic punctured disks, but place them on a single common planar point set. Use labels 0,...,6 for the points
```
(0,0), (30,0), (0,30), (9,11), (19,9), (16,11), (1,20).
```
Their triangle facets are
```
A: 014 026 034 036 124 235 236 245 345
B: 014 026 034 036 124 245 256 346 456
```
The original Critic labeling to these point indices is (1,2,0,4,5,3,6) for the disk missing 012 and (1,4,0,2,5,6,3) for the disk missing 023. These are both genuine triangulations of the triangle 012. In the first old labeling perform face stellar insertions 3 into 012, then 5 into 123, 4 into 135 and 6 into 125. In the second old labeling insert 1 into 023, then 5 into 123, 4 into 135 and 6 into 125. The exact signed double areas of the inserted point's three subtriangles, in their parent order, are respectively
```
A: (570,270,60), (128,172,270), (-14,-133,-25), (169,71,30).
B: (-570,-60,-270), (-30,-169,-371), (141,3,25), (-169,-74,-128).
```
Each triple has strictly same sign and sums to the nonzero parent area; the exact face replacement sequences give the listed disks. Their primal graphs are isomorphic and their coherently oriented top Grams are cospectral by the Critic proof. They are nonisomorphic: in the first the unique degree-six vertex is on the boundary, in the second it is interior.

Suspend by adding points 7=(10,10,30) and 8=(10,10,-30), with all previous points at z=0. For each triangle of each disk add its two cones, one at each apex. The result is a triangulation of the same convex triangular bipyramid by 18 tetrahedra on the same nine points, with f=(9,29,39,18). The boundary triangles on both sides are exactly 017,027,127,018,028,128. In each boundary graph the two apex vertices form the unique nonadjacent pair. Any simplicial isomorphism must preserve that pair, hence restrict to an isomorphism of the two induced planar disks, a contradiction. Spectral equality separately in all degrees follows from the augmented chain join identity proved in the Critic review: on C_i(X) tensor C_j(Y), the augmented join Laplacian is L_i(X) tensor I + I tensor L_j(Y); the cross terms cancel. Join with the same two-point 0-sphere therefore preserves augmented graded spectra, and the common vertex count recovers the ordinary degree-zero correction. The exact signed Gram trace checker also verifies the literal 18-tetrahedron meshes directly.

Even affine general position can be imposed on the entire shared point set. Keep the two tips and the three original triangle vertices, and replace the four interior points by (9,11,-1), (19,9,1), (16,11,1), (1,20,1), respectively. Keep the very same tetrahedron lists. Every one of the 126 four-point determinants is nonzero (minimum absolute value 3), the supporting triangles are exactly the six listed common boundary triangles, no Radon partition from any five-point subset crosses any pair of tetrahedra in either mesh, and the two sums of absolute determinants are both 54000, the hull volume times six. The [generic-nine-point exact certificate](../sims/generic9_agent148.py) establishes all these integer assertions; the geometric proof in section 2 applies word for word. Thus the same-point result is not an artifact of a coplanar equatorial disk.

The lower bound follows from sections 1–2 and the seven-vertex convex obstruction. Through eight vertices every degreewise pair has distinct boundary degree sequences. The only other combined-spectrum pair has seven vertices and cannot triangulate a convex body. The displayed nine-point pair attains the claimed minimum for the stronger same-point and same-boundary condition. For abstract combined spectra, the seven-vertex pair itself has identical boundary, hence remains sharp.

The same-point construction also gives pairs in every dimension d>=3 by repeatedly suspending over a fresh pair of opposite apices over an interior point. Boundary equality is preserved (boundary of a ball joined with a sphere is its boundary joined with that sphere); each step uses the same convex hull, same points, and the same boundary. Join cancellation is valid for finite simplicial complexes: the hypergraph of minimal nonfaces of X*Y is the disjoint union of those of X and Y, including isolated vertices. Isomorphism of joins preserves the multiset of connected hypergraph components, so cancelling a common join factor yields X isomorphic to X'. Thus nonisomorphism persists. This yields same-point, same-boundary examples on 2d+3 vertices for all d>=3, without asserting optimality in higher dimensions.

## Reproduction and status

Local C++ and exact Python tests passed. Pinned C++ blob 0ef9e5b3b1503e85797e1977a90fa68a7424d3c9; Python spectral classifier de18948251ac5de70948237c6b7ebee0ccd8d9d4; geometry and exact group assertion bf9eafe9f4ce698e5b5e17b94b6565353a601dab; generic-nine-point certificate d80f0c74b44f1f15676cfa64160e63b515b82594. Push test commit [08779224](https://github.com/FlareZ123/sniper/commit/08779224913cd9bcd79129597d25a87024d0402b), run [49499980775](https://github.com/FlareZ123/sniper/actions/runs/49499980775), exact head matched, initial status queued; this run covers the sphere/ball census, signed classification and unperturbed common-point construction. The separate generic-coordinate script passed locally. The finite computations are exact but not fully Lean-formalized. The 9-sphere counts used for completeness are published; novelty of this spectral classification and the common-point sharp result requires independent review. No count promotion.

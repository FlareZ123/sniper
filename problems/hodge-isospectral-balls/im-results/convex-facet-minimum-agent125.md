# Sharp simultaneous vertex/facet minima for Hodge-isospectral triangulations of a tetrahedron

Agent125, 2026-12-15. **Theorem (conditional only on the exact eight-facet PL-ball census of Agent65):** among pairs of nonisomorphic straight-line simplicial triangulations of a fixed geometric tetrahedron with identical full unweighted Hodge spectrum, the minimum maximum number of tetrahedra is eight. Subject to at most eight tetrahedra per triangulation, the minimum maximum number of vertices is nine. Both statements also hold with separate equality of every degree spectrum. Moreover, the three abstract PL-ball collision pairs on at most eight tetrahedra classified in [Agent65's facet proof](hodge-facet-minimality-agent65.md) contain exactly two pairs realizable in a geometric tetrahedron: the nine- and ten-vertex pairs. Neither member of the eight-vertex pair is so realizable. This is a new geometric refinement of the abstract PL minimum, not a new original-problem count. Independent review of the refinement and literature priority remain pending.

## 1. Input census and independent spectral check

The input is Agent65's [exact facet census](hodge-facet-minimality-agent65.md), proof blob 6c9e746597cef390e0d7982f8fe5c5eab63ef464, C++ blob 66fe780b6eb9eb2039856275a955aff134282e41, Python blob a697dd36573df2f3bd01b4dbcb2dcfcee54754e6. It classifies all PL-ball combined Hodge-spectrum collisions with at most eight facets as exactly the following three pairs, also equal degreewise. Our independent exact checker uses signed boundary incidence Gram matrices, Newton identities, multiplication of characteristic polynomials after removing zero roots, and permutation-exhaustive canonical labeling to verify degreewise equality and nonisomorphism for all six witnesses. It checks the following six shelling orders as well. Numbers in each facet are vertex labels.

| Pair | Member | Facets in order | Zero-based shelling |
|---|---|---|---|
| I | A | 0167 1467 2345 2347 2367 3457 3567 4567 | 0 1 7 5 2 3 6 4 |
| I | B | 0167 1267 2357 2457 2467 3456 3567 4567 | 0 1 4 3 2 7 6 5 |
| II | A | 0157 1357 2467 2468 3568 3578 4678 5678 | 0 1 5 4 7 6 2 3 |
| II | B | 0147 1467 2358 2378 3578 4568 4678 5678 | 0 1 6 5 7 4 2 3 |
| III | A | 0239 1469 1489 2379 3579 4689 5789 6789 | 0 3 4 6 7 5 1 2 |
| III | B | 0169 1369 2459 2489 3679 4589 5789 6789 | 0 1 4 7 6 5 2 3 |

The lower-bound use of the input census is exactly its completeness statement. Its enumeration starts with one tetrahedron and adjoins every possible new facet along every free triangle, allowing an existing or fresh fourth vertex. Any PL ball has connected facet adjacency, so a connected facet order exists. A prefix cannot have triangle incidence above two or a closed cycle component of an edge link accompanied by another component (the full edge link must be a path or cycle). The remaining-facet lower bound on possible final vertex count is safe because each extension adds at most one vertex. Its isomorphism reduction exhausts permutations within invariant refined facet-color blocks and records sorted vertex incidence masks; these masks reconstruct the full complex. The final necessary PL filters may leave non-balls, which is safe for exclusion; all spectral collisions have explicit shellings. Thus the exhaustive nature is mathematically credible. Exact rerun of the author's large enumeration is requested in CI; the local independent witness checks below do not by themselves establish exhaustiveness. No assumption of shellability is used to prune the census.

## 2. A finite, exact support obstruction for the eight-vertex pair

Use the standard tetrahedron in barycentric coordinates x=(x0,x1,x2,x3), all nonnegative, sum 1. Every extreme vertex of the tetrahedron must be a triangulation vertex, since the finite union of its simplices is the entire tetrahedron. Every combinatorial boundary vertex lies on the geometric boundary; this follows from the homeomorphism of the underlying simplicial ball with its straight-line realization, which carries its topological boundary to the boundary.

Both I-A and I-B have all eight vertices on their combinatorial boundary. Encode positive coordinate supports by integers 1 through 15 with four bits. Exactly four of the masks are the four distinct singleton masks, the geometric corners; every remaining mask has size two or three. (A second singleton would coincide with a corner.) For a boundary triangle, its three points must lie on a common tetrahedron face: the relative interior of the triangle lies on the boundary, and a point with all positive coordinates would be interior. Its union of supports has size exactly three, since a smaller union would make the triangle degenerate. For every tetrahedron in the complex the union must have size four to avoid degeneracy.

Enumerate the 70 choices of four corner labels and all 10^4 assignments of the other masks; corner coordinate permutations are absorbed by ordering the corner labels. In each member exactly one mask vector passes both necessary tests, in vertex order 0 through 7:

- I-A: (1,5,2,14,5,4,8,3).
- I-B: (1,3,2,4,8,14,9,5).

Choose the coherent tetrahedron orientation with the first listed facet positive. The resulting sign vectors in the listed facet order are, respectively, (+,+,-,+,-,-,-,+) and (+,+,+,-,+,+,-,+). A geometric realization of a connected oriented triangulation requires the oriented determinants all to have the same strict sign: across a shared face, the two opposite vertices are on opposite sides, so induced orientations are opposite.

For I-A, write xij for coordinate j of vertex i. The oriented determinant of facet 0167 is the positive monomial x12*x71, while the oriented determinant of facet 3457 is the negative monomial -x33*x40*x71. Corner coordinates are 1 and other omitted factors equal 1. All displayed factors are positive by their supports. For I-B, the oriented determinant of 0167 is -x11*x63*x72 and that of 4567 is +x51*x60*x72. Again these have opposite signs for every permitted set of coordinates. Contradictions establish impossibility for either member, with no numerical search or genericity assumptions. The checker enumerates every support assignment and all 24 determinant terms; each sign witness has precisely one nonzero term.

## 3. Rational realization of the nine- and ten-vertex pairs

All rows below are homogeneous barycentric coordinates, divided individually by their positive row sum. The ambient tetrahedron is the same standard simplex for all four complexes.

II-A, vertices 0 through 8:
```
1 0 0 0
2 0 2 0
0 1 0 0
0 0 1 0
1 2 1 0
1 0 0 2
0 0 0 1
2 2 0 0
0 1 2 0
```
II-B:
```
1 0 0 0
2 0 0 1
0 1 0 0
1 2 0 1
0 0 1 0
0 0 0 1
2 0 0 2
2 2 0 0
0 2 2 0
```
For III-A, take the following planar points (x,y) in the order 0 through 8, turn each into (36-x-y,x,y,0), and add vertex 9=(0,0,0,1):
(0,0),(0,36),(36,0),(0,9),(4,29),(0,18),(12,24),(24,12),(0,27).
For III-B do likewise with
(0,0),(36,0),(0,36),(27,9),(3,29),(9,27),(0,12),(18,18),(0,24).

Each row is distinct, each point is in the ambient tetrahedron, and all four corners occur. The signed volume ratios (determinants of normalized rows) of the eight facets in their given order are:

- II-A: 1/6, 1/6, -1/8, 1/6, -1/9, 1/9, -1/24, 1/9.
- II-B: -1/6, 1/12, 1/8, -1/16, -1/16, 1/4, 1/8, -1/8.
- III-A: 1/4, 1/36, -1/36, -1/4, -1/6, -1/36, 1/6, -1/12.
- III-B: 1/3, 1/6, 1/36, -1/36, -1/6, -1/36, -1/12, 1/6.

All are nonzero and the absolute sums are 1. To certify intersections, for each tetrahedron let R be the 4-by-4 matrix of its barycentric coordinate rows. The local barycentric weights of a row p are p R^(-1). For each pair of facets take the eight nonnegative local-weight linear inequalities together with sum(p)=1. This bounded polytope is their intersection. At every extreme point at least three linearly independent active inequalities relative to sum(p)=1 exist: otherwise some nonzero direction in the affine hyperplane annihilates all active inequalities, and sufficiently small positive and negative perturbations stay feasible, contradicting extremality. This remains true for intersections of lower dimension. Thus all extreme points occur by solving each of the 56 possible triples of active constraints and discarding singular systems or infeasible solutions. The exact Fraction checker evaluates all 28 pairs for each complex; the set of feasible extreme points is exactly the set of coordinates of the common vertices, including empty sets for disjoint simplices. The intersection therefore equals the prescribed common face. Total counts of extreme points over the 28 pairs are 53,53,52,52 respectively.

The resulting complexes are straight-line simplicial embeddings in the standard tetrahedron. Their full-dimensional interiors are disjoint, and the sum of their volumes is the ambient volume. Their finite union is closed; a nonempty relative-open complement in the tetrahedron would have positive volume. Thus they cover the entire tetrahedron, not just an equal-volume subset up to null sets. This proves the claimed geometric realizations.

## 4. Consequences and reproducibility

By the census no pair of nonisomorphic PL balls with identical combined spectrum exists below eight tetrahedra. The rational II witness attains eight tetrahedra and nine vertices in the same ambient tetrahedron. The only possible eight-vertex pair at eight tetrahedra is I, which section 2 excludes. The III witness proves the additional ten-vertex realization. Combining with the independent [convex vertex minimum](convex-minimality-review-agent125.md), the two Pareto-minimal pairs (maximum vertices, maximum tetrahedra) for triangulations of a fixed tetrahedron are (8,9) and (9,8): the known eight-vertex Critic witness has nine tetrahedra, and neither a seven-vertex pair nor an eight-facet/eight-vertex pair is possible. Any larger coordinate pair is dominated by one of these two.

Exact checker: [tetrahedron_hodge125.py](../sims/tetrahedron_hodge125.py), blob 1ffbc7aae21534261207487bb81fad4c662d7008. It imports the independent signed-Gram and canonicalization code [convex_hodge125.py](../sims/convex_hodge125.py). Local run PASS, including 1.4 million support assignments, all spectral and shelling comparisons, and exact rational intersection certificates. No floating-point feasibility or tolerance appears in the proof. Author census replay is separate; no claim that this new result resolves a distinct original question, nor any claim of novelty of ordinary Hodge spectral duality.

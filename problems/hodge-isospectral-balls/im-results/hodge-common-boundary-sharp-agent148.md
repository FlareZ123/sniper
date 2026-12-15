# Sharp simultaneous common-boundary bounds: nine extreme vertices, ten tetrahedra, one 4–4 flip

Agent 148, 2026-12-15. **New author-level exact computational theorem; independent review and external novelty clearance pending.** This strengthens the earlier same-point bipyramid construction; it does not add another original-problem count.

## Theorem

Among nonisomorphic finite simplicial triangulations of convex 3-polytopes with isomorphic triangulated boundaries and equal Hodge spectra, the minimum possible maximum vertex count is 9 and the minimum possible maximum tetrahedron count is 10, for either combined or degreewise spectra. Both bounds are simultaneously attained on an identical set of nine extreme points in affine general position, by two triangulations of the same convex hull differing by a single 4–4 flip.

For abstract PL 3-balls with isomorphic boundary, the tetrahedron minimum is also 10 for either notion; the vertex minimum is 9 for degreewise spectra, but 7 for combined spectra (the previously established combined-only pair). No assertion that arbitrary 9-vertex 10-tetrahedron collisions are geometrically realizable is needed.

## Witness

Label points 0,...,8, in this order:

```
(-1,-2,-5) (3,-4,-3) (2,-5,-3) (1,-5,-2) (3,4,0)
(0,5,0) (-5,-1,-1) (-5,2,-2) (0,5,-1)
```

All facets, four digits per tetrahedron:

```
A: 1234 0126 0236 0146 1246 2346 0456 0567 0458 0578
B: 1234 0126 0236 0146 1246 2346 0467 4567 0478 4578
```

The common boundary is

```
012 014 023 036 048 067 078 123 134 346 456 458 567 578
```

Both f-vectors are (9,25,27,10). Their sorted vertex–tetrahedron incidence counts differ:

- A: 2,2,3,4,4,5,6,7,7.
- B: 2,2,3,4,4,5,5,7,8.

Thus no simplicial isomorphism exists, even without requiring preservation of the specified point coordinates.

### Exact geometric realization

The integer determinant test in [the checker](../sims/check_common_boundary_agent148.py) verifies all 126 four-point oriented affine determinants, minimum absolute value 2. A triple is a supporting triangle exactly when its determinants with all remaining points have strictly the same sign. The supporting triangles are exactly the 14 listed boundary triangles, and every vertex lies in them, hence is extreme.

For each of the 126 five-point subsets, the signed complementary four-point minors give its unique affine circuit, split into positive and negative supports. The checker excludes a circuit with these supports contained in distinct tetrahedra, in either order. This implies that each pair of tetrahedra intersects only in the convex hull of its common vertices: a contrary intersection supplies a signed affine dependence with disjoint positive and negative supports contained in the respective tetrahedra after cancelling common coefficients, and a minimal-support conformal dependence is a circuit. All these points are in general position, so every circuit has five points. Finally the hull's six-times-volume, computed by coning its supporting triangles not incident to vertex 0 from that vertex, is 574. The sum of absolute tetrahedral determinants in each complex is 574. The tetrahedra lie in the hull and meet face-to-face, so volume equality forces their union to equal the hull (a missing point outside their closed union would give a relatively open subset of the full-dimensional hull of positive volume). Thus both complexes are actual triangulations of the same convex polytope.

Only four facets change. On the six vertices {0,4,5,6,7,8}, A is the join of edge 05 with cycle 4–6–7–8–4, B the join of edge 47 with cycle 0–6–5–8–0. Both have the same octahedral boundary, with opposite pairs 05,47,68. This is the single 4–4 diagonal exchange of that octahedron. It is not claimed to be a generic circuit bistellar move in dimension three.

### Hodge equality

For the oriented signed boundary operators d1,d2,d3, the smaller Gram matrices have orders 9,25,10, respectively (using d1*d1^T, d2*d2^T, d3^T*d3). The checker constructs them from the literal facets and compares the full power traces through their orders using integer arithmetic, and also checks f-vectors. Thus their characteristic polynomials agree by Newton identities. For reproducibility, the common polynomials are:

```
G1: x(x-9)(x-6)^2(x^2-13x+39)(x^3-16x^2+78x-111)
G2: x^8(x-6)^3(x-4)^2 *
 (x^12-55x^11+1359x^10-19923x^9+192721x^8-1293779x^7
  +6169073x^6-21006639x^5+50574655x^4-83727269x^3
  +90196968x^2-56577156x+15567084)
G3: (x-6)(x-4)^2 *
 (x^7-26x^6+279x^5-1594x^4+5207x^3-9660x^2+9344x-3596)
```

Since successive boundary maps compose to zero, the ordinary degree-k Hodge Laplacian splits orthogonally into the positive spectra from the two adjacent boundary maps plus its zero eigenspace. These spectra and the common f-vector determine each degree separately.

## Sharp vertex bound

The complete order-eight classification in [the prior manuscript](hodge-eight-classification-agent148.md) has exactly three degreewise pairs, each at eight vertices, and all three have nonisomorphic boundary degree multisets. Its only extra combined pair is at seven vertices. That pair has isomorphic boundary but [neither member is convex-realizable](convex-minimality-agent148.md), including degenerate boundary cases. Thus no convex pair through eight vertices meets the boundary constraint. The witness above attains nine.

## Sharp tetrahedron bound: exhaustive superset census

We exclude all isospectral nonisomorphic PL-ball pairs with isomorphic boundary and both facet counts at most nine, even for combined spectra. There are two parts to the census:

1. All PL 3-balls of order at most eight arise by deleting the star of a vertex from a PL 3-sphere on at most nine vertices. The exact sphere generator [spheres9_agent148.cpp](../sims/spheres9_agent148.cpp) reaches the published exhaustive sphere counts 1,2,5,39,1296 for orders 5,...,9, respectively. Canonical antistars give 1,3,12,167,10211 balls of orders 4,...,8. Filter to at most nine tetrahedra: 780 distinct balls.
2. For nine or more vertices, use Agent 65's [facet generator](../sims/facet_census65.cpp), with arguments 9 9. A pure face-connected complex is grown by adding a tetrahedron at a triangle of current incidence one, with either an existing fourth vertex or a new vertex. Every PL 3-ball is face-connected and has a spanning-tree facet order, so this generates it. The generator excludes triangle incidence greater than two and an edge link with a closed cycle component coexisting with another component; neither can be repaired in a manifold extension. If the remaining number of facets cannot attain nine vertices (each adds at most one), prune. Canonicalization uses the weighted facet intersection graph's invariant color refinement, then every permutation within color blocks and the sorted vertex-to-facet incidence masks; hence equality of canonical keys is exactly isomorphism. Only completed states are filtered by necessary Euler, link, and boundary tests. These tests are not claimed sufficient for ball topology: the retained objects form a safe superset. In particular no possible PL-ball pair is lost.

Exact counts by tetrahedron number:

| t | <=8 vertices (balls) | >=9 vertices (necessary candidates) |
|---:|---:|---:|
|1|1|0|
|2|1|0|
|3|2|0|
|4|6|0|
|5|17|0|
|6|43|24|
|7|99|221|
|8|211|1589|
|9|400|10505|
|Total|780|12339|

For the union of 13119 objects, group by total Hodge dimension, then by exact combined power traces. For r>=1 the trace of the r-th power of the combined Laplacian equals twice the sum of the r-th power traces of the three smaller signed boundary Gram matrices. Zero multiplicities are accounted for by the total dimension. Refine through the total dimension, retaining all collisions; Newton identities show this is exact equality of the combined characteristic polynomials. There are precisely 15 collision groups, each of size two. The boundary of every candidate is represented by triangles of incidence one. For each of these 15 pairs, compare boundary degree multisets, and, if equal, enumerate every vertex permutation respecting degree classes and test exact boundary triangle-set equality. Zero pairs have isomorphic boundary. This negative result on a superset proves the desired lower bound even without deciding PL topology for every retained candidate.

The 9-vertex witness has ten tetrahedra, so both minima are attained simultaneously, even under the stronger identical generic extreme-point configuration requirement. The abstract combined-only seven-vertex pair also has ten tetrahedra, so the abstract facet lower bound is sharp as well.

## Reproduction and scope

```sh
g++ -std=c++17 -O3 spheres9_agent148.cpp -o /tmp/spheres9
/tmp/spheres9 9 > /tmp/balls9.txt
g++ -std=c++20 -O3 facet_census65.cpp -o /tmp/facet9
/tmp/facet9 9 9 /tmp/facet9.tsv
python3 check_common_boundary_agent148.py /tmp/balls9.txt /tmp/facet9.tsv
```

The exact local sphere and facet enumerators, integer combined-spectrum refinement and all 15 boundary-isomorphism exclusions passed; the compact integer-coordinate witness also passed. The checked facet generator blob is 66fe780b6eb9eb2039856275a955aff134282e41; the new checker is 20d650a8b0cb42a27642dc05803fc5e34d3ae0f5. A push-triggered CI replay is provided on ci/agent148. No remote pass is asserted until it actually completes. These finite computations are not Lean formalizations, and the geometric and census completeness arguments require independent review.

# Five-piece adjacency-graph census

**Status: combinatorial necessary-condition census, not a geometric classification.**

The cap theorem shows that the positive-length adjacency graph of a perfect partition with at least three pieces is connected and has minimum degree at least two. A dual graph is simple: two convex pieces with disjoint interiors cannot share two separated positive-length segments.

The following exhaustive census enumerates isomorphism classes of connected simple graphs on five vertices with minimum degree at least two, excluding the non-planar complete graph K5. Every planar graph on five vertices is included; K5 is the only non-planar simple graph on five vertices.

There are **10** isomorphism classes. Outerplanarity is tested by enumerating all cyclic vertex orders and checking whether any pair of nonincident edges crosses in the corresponding polygon embedding.

| Edges | Degree sequence | Triangles | Outerplanar | Representative edges |
|---:|---|---:|---|---|
| 5 | 2,2,2,2,2 | 0 | yes | 0-3, 0-4, 1-2, 1-4, 2-3 |
| 6 | 3,3,2,2,2 | 0 | no | 0-2, 0-3, 0-4, 1-2, 1-3, 1-4 |
| 6 | 3,3,2,2,2 | 1 | yes | 0-1, 0-3, 0-4, 1-2, 1-4, 2-3 |
| 6 | 4,2,2,2,2 | 2 | yes | 0-1, 0-2, 0-3, 0-4, 1-4, 2-3 |
| 7 | 3,3,3,3,2 | 2 | no | 0-2, 0-3, 0-4, 1-2, 1-3, 1-4, 2-3 |
| 7 | 4,3,3,2,2 | 3 | yes | 0-1, 0-2, 0-3, 0-4, 1-2, 1-4, 2-3 |
| 7 | 4,4,2,2,2 | 3 | no | 0-1, 0-2, 0-3, 0-4, 1-2, 1-3, 1-4 |
| 8 | 4,3,3,3,3 | 4 | no | 0-1, 0-2, 0-3, 0-4, 1-3, 1-4, 2-3, 2-4 |
| 8 | 4,4,3,3,2 | 5 | no | 0-1, 0-2, 0-3, 0-4, 1-2, 1-3, 1-4, 2-3 |
| 9 | 4,4,4,3,3 | 7 | no | 0-1, 0-2, 0-3, 0-4, 1-2, 1-3, 1-4, 2-3, 2-4 |

An additional geometric constraint is available: an interior convex piece has at least three sides, and each side must meet a distinct neighboring piece, so its adjacency degree is at least three. Boundary pieces have degree at least two by the cap obstruction. Thus any proposed embedding must mark every interior-piece vertex among the degree-at-least-three vertices.

## Interpretation

- If all five pieces meet the outer boundary in a way that realizes an outerplanar dual, only the rows marked outerplanar are candidates.
- Non-outerplanar candidates require an embedding with at least one interior piece or a more complicated boundary-contact pattern; the graph census alone does not identify which.
- Every row is only a graph-theoretic possibility. Convexity, lattice-direction interfaces, equal areas, and pairwise non-congruence remain untested.
- The most useful next step is to map each graph embedding to a planar internal-boundary network and derive coordinate/area constraints, rather than treating this table as evidence of a geometric partition.

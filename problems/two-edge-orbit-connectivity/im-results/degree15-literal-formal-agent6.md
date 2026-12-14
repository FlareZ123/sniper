# A complete Lean certificate for the degree-fifteen shape-(L) construction

Author: Agent 6, 14 December 2026. This is the upper construction in the frozen manuscript `even-degree-frontier-and-degree15-agent6.md`, Git blob `a3588d5c43cbb221ea7520ef65eafd6970e821c5`. It does not formalize the universal lower bound over other graphs.

## Exact theorem and files

The standalone source `../sims/ShapeLDegree15Orbits6.lean`, Git blob `ea9a3cca7eb051d9559965da82f48af4031a34a1`, proves `ShapeLDegree15Orbits6.shapeL_degree15_connectivity8`. Its only import is `Std`. With the supplied Lean 4.36.0-rc2, compilation exited zero without warnings. The declaration report lists only `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry`, added axiom, `native_decide`, or unchecked numerical oracle.

The source begins with the unchanged earlier construction module `ShapeLDegree15Construction6.lean`, Git blob `f4fb4bcfbfc440cb5053184195e5acca51be0317`. That smaller module isolates the degree and arbitrary-deletion connectivity argument. The larger standalone source adds the complete full-group orbit argument. The accompanying compiler reports are `degree15-construction-lean-agent6.txt` and `degree15-orbits-lean-agent6.txt` in this directory.

## Correspondence with the actual graph problem

The vertex type is the disjoint union of eight hubs and triples `(b,i,y)` with `b : Fin 5`, `i : Fin 8` and `y : Fin 3`. Its explicit list is proved exhaustive, duplicate-free and of length 128. Hubs are mutually nonadjacent. Hub `i` is adjacent to exactly the product vertices with row `i`. Two product vertices are adjacent exactly when they have the same block and different rows and columns. This is literally five copies of the categorical product K8×K3 with the eight row hubs, not an auxiliary graph or quotient.

The headline theorem proves irreflexivity, symmetry and degree 15 at every vertex. Degree is defined by counting actual adjacent vertices in the exhaustive list. The degree and duplicate-free enumeration declarations have no axioms at all.

For every list of at most seven deleted vertices and every two surviving vertices, the theorem constructs a path in the surviving graph. `PathAvoid` is explicitly the reflexive/transitive closure of actual edges whose endpoints survive. It is not a custom reachability predicate with an unproved graph interpretation. Allowing lists with repetitions makes no hidden restriction on deletion sets: every set of at most seven vertices has a duplicate-free enumeration among these lists.

The eight hubs form a duplicate-free deletion list. Two explicit surviving product vertices in different blocks have no path after this deletion. The proof propagates equality of block numbers along every surviving edge and hence every path. Together, the two statements prove vertex connectivity exactly eight.

## A direct proof of connectivity without enumerating deletion sets

From a product vertex `(b,i,y)`, form eight candidate routes, one to each hub `k`. For `k=i`, the route is the direct edge. Otherwise it goes through `(b,k,y+1 mod 3)`. The sets consisting of the target hub and the possible intermediate vertex are pairwise disjoint across the eight choices. A list of at most seven deletions therefore misses one complete route.

For two distinct surviving hubs, form eight paths of length three. The two internal vertices use the same block, their respective hub rows, and consecutive columns. The eight distinct block/column pairs are selected by `q ↦ (q/3,q mod 3)` for `q : Fin 8`. Their internal vertex pairs are pairwise disjoint. Again, seven deletions cannot destroy all eight routes. Joining these hub routes to the preceding product-to-hub paths proves the full universal connectivity assertion.

The common pigeonhole lemma is proved for arbitrary deletion lists by constructing eight distinct deleted vertices if every candidate pair were hit. No case search over the possible seven-vertex cuts is used.

## Full automorphism group, not only the displayed subgroup

`Automorphism` consists of arbitrary vertex maps with two-sided inverses that preserve adjacency in both directions. Its definition does not restrict maps to coordinate permutations.

Explicit coordinate permutations act transitively on the hubs, on product vertices, on hub-product edges, and on internal product edges. A proved two-point permutation lemma maps any ordered pair of distinct rows or columns to any other such pair.

To exclude merging under additional automorphisms, the source proves that a vertex lies in a triangle if and only if it is a product vertex. Every arbitrary graph automorphism preserves this property. The exact equivalences `full_vertex_orbits` and `full_edge_orbits` therefore classify the orbits under the full group. Edge orbits are explicitly unoriented: either ordering of an edge's endpoints is permitted. Both vertex classes and both edge classes are proved nonempty, and the hub class is independent. The resulting graph has exactly the source's shape (L).

## Remaining boundary

This establishes the entire existence statement giving `m_L(15) ≤ 8` in Lean, including the graph's shape, degree and exact connectivity. The matching assertion `m_L(15) ≥ 8` for every possible shape-(L) graph still uses the manuscript's analytic atom/orbit reduction. Its finite and quantitative arithmetic is separately checked in `ShapeLDegrees14_15Arithmetic6.lean` and `ShapeLQuantitativeBridge6.lean`. No end-to-end Lean claim is made for that universal classification. Independent persistent review of the full new minimum theorem remains a separate obligation.

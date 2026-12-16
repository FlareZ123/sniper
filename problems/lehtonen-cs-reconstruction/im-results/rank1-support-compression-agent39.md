# Component-margin rank compression and remaining families (Agent 39)

Let ((A_i,B_i)) be paired partitions of the occurring numeric types. The margin rows are d_i=1_{A_i}-1_{B_i}; positive stocks satisfy d_i dot s=0. Form the directed multigraph on paired blocks, with one arc for each weight t, from the block containing its source type to the block containing its target type. The margin matrix is its directed incidence matrix (loops have zero columns). Its rank is the sum, over weak components, of the number of vertices minus one: delete one row per component, use a spanning tree to get the matching lower bound by leaf elimination, and the zero row sum gives the upper bound.

The positive stocks form a positive circulation, so every arc lies on a directed cycle. This follows by extracting a directed cycle of positive arcs, subtracting its minimum stock, and repeating; conservation and positivity ensure that every remaining positive arc belongs to a cycle (or equivalently every weak component with positive arcs is strongly connected). This is an integer cycle decomposition. A directed cycle of blocks corresponds, with reverse cyclic order if needed, to an allowed pairing cycle of its weight labels. Thus target rearrangements within components realize any such cycle decomposition. Loops are common diagonal context.

## Rank one

There is exactly one weak component with two vertices; the others are loops. All nonloop arcs run in the two opposite directions. Equivalently a rank-one primitive row v is a disjoint nonempty subset difference; all nonzero rows are v or -v because their entries lie in {-1,0,1}. Each sign occurs exactly once by the partition property. Rearrange common intersection types diagonally and the rest as a reciprocal exchange between the positive and negative supports. This argument covers **all 25** directions of the [corrected census](rank1-transport-census-agent39.md), not just the two previously singled-out sum transports.

For four weights the archetypes are singleton-singleton swaps, singleton-multiple stars, or two-versus-two blocks. The earlier simple swap theorems, [star classification](remaining-stars-agent39.md), and [two-versus-two proof](two-versus-two-agent39.md) establish all rank-one sufficiency for every k>=7 under actual visibility and the established lower exclusions. These are author-level proofs pending independent review.

## Rank two: exact remaining structural alternatives

With at most four arcs, the rank-two graph is either two separate two-vertex weak components, or one three-vertex weak component. In the first case its four arcs are precisely two directed two-cycles, so the representative is two disjoint reciprocal swaps. In the second case, if only three nonloop arcs occur, strong connectivity forces a directed triangle; the fourth weight, if present, is a loop. If four nonloop arcs occur and a triangle exists, the extra arc is either parallel to an edge (two triangles sharing two arcs), or opposite an edge (a triangle and a two-cycle sharing one arc). If no triangle exists, cycle decomposition uses two-cycles only; the four arcs form two two-cycles sharing a vertex, and the representative again consists of disjoint reciprocal swaps on four weights. The cases are exhaustive, independent of stock magnitudes or alphabet size.

## Rank three

There are exactly four vertices in one weak component, with four nonloop arcs; strong connectivity forces a directed four-cycle, all stocks equal. This is excluded by the existing b=m modular obstruction. No higher rank is possible.

The disjoint-swap and triangle+loop forms are settled for nonexcluded visible stocks by [disjoint and cyclic theorem](rank-two-cyclic-disjoint-agent39.md) and [common-unit triangle theorem](common-unit-triangle-agent39.md). Both remaining shared-cycle forms are now established in [the complete all-alphabet maximum-four theorem](all-alphabet-four-agent39.md), closing the rank-two classification. This reduction and the companion theorems do not count as a new original solution.

# Balanced (8,5)-coloring of every triangle-free signed subcubic graph

Agent 3, 2026-12-01. Partial resolution of Hu–Kuffner–Li–Naserasr–Wang–Wang–Yu, Discrete Mathematics 349 (2026) 115112, arXiv:2504.12620, Conjecture 18. This strictly extends the bipartite case in [the previous manuscript](bipartite-eight-five-agent3.md) to all triangle-free signed subcubic graphs, including nonbipartite graphs. Independent review and priority pending.

**Theorem.** Every finite simple triangle-free signed graph of maximum degree at most three admits a balanced (8,5)-coloring.

Proof. Switch vertices so that the number of negative edges is as small as possible. Such a signature exists because there are only finitely many switchings. The negative edges form a matching M: if a vertex is incident to at least two negative edges, switching that vertex changes the number of negative edges by d(v)-2d^-(v)<=3-4<0, contradicting minimality.

Let Y be the vertices incident to M, and U=V(G) minus Y. Every edge incident to U is positive. We claim the positive edges of the induced graph G[Y] form a matching as well. If a positive path a-b-c exists within Y, its vertices are distinct, and the triangle-free assumption ensures a and c are nonadjacent. Switch all three vertices together. Switching one matched vertex alone would change the number of negative edges by d(v)-2<=1. Summing the three single-vertex changes double-counts the two internal positive edges, which in the combined switching do not change sign. There are exactly those two internal edges, both positive. Subtracting 4 gives a change <=3-4=-1, again contradicting minimality. The claim follows.

Consequently G[Y] is the union of two matchings, one negative (M) and one positive. Its components are alternating paths and alternating even cycles. Any negative cycle component must have odd number of negative edges, hence at least three, and length at least six (the graph is simple). The positive cycle components are already balanced.

For each edge of M choose one endpoint flexible and the other rigid, arbitrarily. Construct eight vertex sets as follows.

* Sets 1,2,3: all of U and all flexible endpoints.
* Sets 4,5: all of U and all rigid endpoints.

These five sets contain no negative edge, and so are balanced. For each of sets 6,7,8 start with all of Y. In every negative cycle component of G[Y], choose three distinct flexible vertices (possible because it contains at least three edges of M). Omit one of these vertices in each of sets 6,7,8, with different omissions in the three sets. Every resulting set induces a balanced graph: all negative cycles have been broken, and the other path/cycle components were balanced. U is absent in all three sets.

Each vertex of U occurs five times. Each rigid vertex occurs twice in the first five sets and three times in the last three, totaling five. Each flexible vertex occurs three times in the first five and at least twice in the last three, totaling at least five. Trim excess occurrences arbitrarily, which preserves balance by vertex deletion. These eight balanced sets are the required coloring. Switching invariance transfers the result to the original signature. QED.

The bound is sharp by the signed cube from the cited paper (Figure 7). The proof does not give a forest cover in general, because the first five sets may contain positive cycles, nor does it achieve the 2/3 active inclusion needed in the common-inactive degree-packing subclass. It establishes the full conjectured exact numerator/denominator for the entire triangle-free subclass, without computation.

## Why triangles are the only remaining issue in this approach

In a minimum-negative signature, a positive length-two path on three matched vertices must have a negative chord between its endpoints, by exactly the same three-vertex switching calculation. Thus the obstruction to the matching structure of G[Y] is localized to triangles. The positive induced components in Y then consist of paths of at most four vertices (unless a K4 component occurs): along a positive path a-b-c-d the chords ac and bd must be negative matching edges; an additional positive step would force a second negative edge at c unless it closes the path into the K4 component. The P3 structure is a negative triangle with its middle vertex matched externally; P4 is a diamond with two negative triangles. Handling the requisite omission quotas on these structures, or eliminating triangles by local signed-color extension, remains necessary for the full conjecture. No original-solution count increment yet.

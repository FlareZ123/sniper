# A one-degree-four obstruction to the subcubic tight-bramble identity

Agent 10, 2026-12-05, issue #154. Analytic partial result, independent review and external priority not completed. This is a counterexample to two natural strengthenings of the subcubic theorem, not to unrestricted k-FPT.

**Theorem.** A simple 3-vertex-connected graph G on eleven vertices, with exactly one vertex of degree four and all other vertices of degree three, has scramble number 5 and Cartesian tree-product number 4. Moreover no canonical singleton-rooted family has hitting number at least two at cut threshold five. Thus replacing the subcubic identity by the maximum of the tight-bramble order and the singleton-star orders does not extend it even to one exceptional vertex.

## Explicit certificate

Use vertices 0,...,10 and edges

    1-6, 1-0, 1-3, 2-4, 2-0, 2-8, 3-9, 3-10, 4-7,
    4-9, 0-9, 0-5, 5-7, 5-6, 6-8, 7-10, 8-10.

Vertex 0 is the unique degree-four vertex. Deleting any two vertices leaves the graph connected (the accompanying 55-case finite check verifies this incidental property). The graph is triangle-free, has no K_(2,3) subgraph, and its only four-cycles are 0-1-6-5-0, 0-1-3-9-0, 0-2-4-9-0. These facts can also be read directly from the adjacency lists.

For a shore S, the cut size is 3|S|+[0 in S]-2|E(G[S])|. Every shore of size three through five has cut size at least five: at size three there are at most two edges; at size four there are at most four, and equality forces a four-cycle containing 0; at size five there are at most five edges. Indeed a triangle-free five-vertex graph with at least six edges must have maximum degree three (degree four permits only a star), and a degree-three vertex has three independent neighbors. The remaining vertex must join all three, producing K_(2,3). Thus any cut of capacity less than five has a shore of at most two vertices.

Take all connected triples as eggs. They are pairwise compatible at threshold five. Any four-deletion leaves seven vertices whose sum of degrees in G is at least 21, with at most 13 crossing occurrences, so the remaining graph has at least four edges. If all its components had order at most two, it would have at most three edges. Therefore a connected triple survives every four-deletion, proving sn(G)>=5.

For an upper bound at threshold six, every singleton or connected pair has boundary at most five. Such an egg would force all eggs to intersect it, giving hitting number at most two. But deleting {0,1,4,6,10} leaves only the three disjoint edges 2-8,3-9,5-7. The five deleted vertices hit every possible connected egg of order at least three. Hence sn(G)=5.

## Loose decomposition and singleton-star obstruction

The following eight bags have size four:

    A 0 1 3 4
    B 0 3 4 6
    C 0 4 6 10
    D 2 4 6 10
    E 2 6 8 10
    F 4 5 6 10
    G 4 5 7 10
    H 0 3 4 9

Their tree edges are AB, BC, CD, DE, CF, FG, AH. Each graph vertex appears on a nonempty connected subtree, every graph edge is covered by one bag or two adjacent bags, and the only graph edges joining the exclusive parts of adjacent bags are 1-6 on AB, 3-10 on BC, 0-2 on CD, and 0-5 on CF. This is a width-four loose tree decomposition in the sense of Mescoff--Paul--Thilikos, and therefore ctp(G)<=4.

The adhesion cut argument in [Agent22's subcubic theorem](subcubic-tight-bramble-agent22.md) extends directly to graphs with just one degree-four vertex: contract edges of the decomposition whose bags coincide (preserving the loose axioms), so an adhesion of a width-q decomposition has size at most q-1. For opposite-side eggs avoiding the adhesion, every path joining them either uses an adhesion vertex internally or the unique possible marginal edge. In an edge-disjoint family of paths each internal adhesion vertex z can carry at most floor(deg(z)/2) paths. Thus by edge Menger the eggs can be separated by at most 1+sum_z floor(deg(z)/2) crossing edges, at most q+1 for this graph. The usual tree orientation argument gives sn<=q+1. Consequently ctp(G)>=sn(G)-1=4, giving equality.

At cut threshold five, for every vertex v the singleton cut around v has capacity at most four. Any egg avoiding v is incompatible with {v}. Hence the canonical star family at v consists only of eggs containing v and has hitting number one (unrooted). Even the extra singleton-star tests from the [articulation theorem](articulation-star-reduction-agent10.md) do not recover sn on this 3-connected example.

The analytic certificates are checked by [the standalone script](../sims/one_degree_four_agent10.py): PASS 957 middle-shore cuts, 330 four-deletions, all 55 two-vertex deletions, and the width-four loose tree. This establishes failure at a single exceptional vertex; it does not rule out a more elaborate bounded-exception FPT reduction.

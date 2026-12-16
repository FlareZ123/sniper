# The remaining arboricity-two case of strong list arboricity for transversal matroids

Agent 61, 2026-12-10. This companion resolves the case left open in [the earlier list-arboricity proof](strong-list-and-dual-packing-agent61.md). Independent review and scoped priority remain pending. No new original-problem count.

**Theorem.** A finite simple transversal matroid of ordinary arboricity two is strongly 3-list-colorable unless it contains U(2,4). If it does contain U(2,4), its ordinary and list strong arboricities are both four. Thus, combined with the earlier theorem, for every k>=2, the extremal ordinary and list bound 2k holds with equality if and only if a 2k-point rank-two restriction exists.

Proof. Retain the presentation and tail-assignment notation of the earlier proof. There is a row set R, each element has a nonempty support N(e), and matchings of a two-part independent partition give at most two assigned tails per row. Mark a row with a singleton-support element; simplicity gives at most one such element per row. For each nonsingleton choose a pair of rows in its support including its assigned tail, oriented away from that tail. Write m_v=1 for marked rows and 0 otherwise, c_v=2-m_v for their nonsingleton tail capacity. Let G be the resulting indexed multigraph. We assume there is no U(2,4) restriction.

## 1. Eliminate saturated pairs by exchanging tails

A saturated pair {u,v} has c_u+c_v selected edges, so every tail slot at both u and v is used and all arcs from either row point to the other. At least one of these edges x has a third row w in its support: otherwise the edges and singleton markers at the pair give c_u+c_v+m_u+m_v=4 distinct elements supported on two rows, contradicting the absence of U(2,4).

Suppose x has tail u and selected second row v. If c_u=2, redirect x to w. At least one arc from u toward v remains, so the pair {u,w} cannot be saturated (saturation would require both tail slots of u to point to w). No other pair load increases. If c_u=1 and c_v=2, exchange the assigned tails of x and any edge y from v toward u: both supports contain both rows, so this preserves the capacity assignment and selected pair. Now x has tail v with capacity two, and redirecting it to w is safe by the previous argument.

It remains that c_u=c_v=1. There are exactly two edges x and y, from u to v and from v to u respectively. Try redirecting x from u toward w. If {u,w} is not saturated, this succeeds. Otherwise every tail slot at w is occupied by arcs toward u; hence there is no arc from w toward v. Instead assign x to tail v and select its second row w, and assign y to tail u and select its second row v. These choices are allowed by the supports. The new pair {v,w} is not saturated, because w has no tail toward v and c_w>=1. The old pair {u,v} has lost one edge in either successful case. No other pair load has increased. The temporary attempted redirection is not retained when the alternative is used.

Each repair strictly decreases the number of saturated pairs and preserves all capacities. Termination yields

    load(u,v) <= 3-m_u-m_v

for every pair. In particular marked-marked edges have multiplicity at most one. This tail exchange is the new ingredient missing from the k>=3 redirection argument.

## 2. Choose marker colors to avoid a single-color cycle obstruction

Trim every element list to exactly three colors. The subgraph induced by marked rows is a simple pseudoforest: each marked row has outdegree at most one, so each connected component has at most as many edges as vertices. A connected component is a tree or has exactly one cycle.

Color singleton markers properly from their own lists, with the following extra property on every marked cycle C: after deleting the colors of the endpoints from each cycle edge's list, either at least one edge has at least two allowed colors, or the unique allowed colors are not all identical. To obtain this, first color the cycle in each unicyclic component.

If some cycle edge e has an incident marker whose list differs from the edge list, that marker has a color absent from the edge list, since both lists have size three. Precolor that marker with such a color, and greedily color the remaining path around the cycle; the last vertex avoids the preceding and the first colors. The chosen edge then loses at most one list color, so has at least two allowed colors. Otherwise all cycle-edge lists and all incident marker lists coincide, by connectivity of the cycle. Color three consecutive vertices with all three distinct colors, and greedily extend properly around the rest of the cycle (if the cycle is a triangle, already done). Its unique allowed edge colors cannot all coincide. Extend the cycle colors to any attached trees, greedily away from the cycle, and color tree components greedily from a root. This is possible since every list has three colors. Note that merely requiring a non-bicolored cycle would NOT suffice with differing edge lists; the list-mismatch choice above is essential.

For each color d form the graphic matroid on the indexed nonsingleton edges, making an edge a loop when d is absent from its list or when an endpoint marker has color d. Call the remaining colors of an edge allowed. An edge loses at most its number of marked endpoints.

## 3. Prove the full rank-sum inequality

Fix any edge subset A. Ranks add over its connected components, so consider one nontrivial component with t>=2 vertices, m marked, a edges. Tail capacity gives a<=2t-m. For any spanning tree T of the component, summing the allowed edge counts of T lower-bounds the sum of graphic ranks: for each color its allowed subset of T is a forest.

If t=2, pair load is at most 3-m, and any spanning edge has at least 3-m allowed colors; done. For m=0 and t>=3 the rank sum is at least 3(t-1)>=2t>=a. For m>=1, a spanning tree has at most m-1 marked-marked edges, hence at most (t-1)+(m-1) marked endpoint incidences. Thus the rank sum is at least

    3(t-1)-(t+m-2)=2t-m-1.

If a<2t-m this suffices. Assume a=2t-m. We need one additional unit of rank. If there is an unmarked-unmarked edge, take a spanning tree containing it; the marked-incidence bound improves by one. If the subgraph induced by marked rows is disconnected, any spanning tree has at most m-2 marked-marked edges, again improving the bound by one. So assume the marked induced subgraph is connected and every edge has at least one marked endpoint. The marked graph is a tree or unicyclic.

**Unicyclic marked graph.** Its unique cycle is also a cycle in the full marked pseudoforest and has the property from Section 2. Choose a spanning tree T containing all marked edges except one cycle edge, with one attachment edge for each unmarked vertex (each has a marked neighbor, since there are no unmarked-unmarked edges). If any cycle edge has at least two allowed colors, choose the omitted edge to be a different cycle edge; the exceptional edge contributes an extra unit to the tree rank count. Otherwise all cycle edges have unique allowed colors not all identical. For the omitted edge f, the path in T between its endpoints is the rest of the cycle, which is not entirely allowed the unique color of f. Thus adding f to the allowed forest of that color increases its rank by one. Either way the required improvement holds.

**Marked tree.** Write u=t-m. There are m-1 marked edges and a=2t-m=m+2u total edges, so there are 2u+1 cross edges (marked to unmarked). In particular u>=1 and some unmarked vertex w is incident to at least three edges. Pair load at most two for marked-unmarked pairs implies w has two distinct marked neighbors v,z. Take a spanning tree T containing the whole marked tree and one attachment edge per unmarked vertex, choosing an edge e from w to v. Let f be an edge from w to z, outside T.

If any tree edge has more allowed colors than three minus its number of marked endpoints, the tree count improves by one. Otherwise every marked-tree edge has exactly one allowed color, and e has exactly two. Edge f has at least two allowed colors. If one is absent from e's allowed set, w is isolated in that color's allowed forest of T, and f increases its rank. Otherwise f has the same two allowed colors as e. The nonempty marked-tree path from v to z cannot consist entirely of edges allowed both colors, since each has only one allowed color. For at least one of the two colors the path from w to z in T is not entirely allowed, so f increases that color's rank. This proves the improvement.

The rank sum is therefore at least a on every component, and at least |A| for every edge subset A. By matroid union there is a partition of the nonsingleton elements into color-indexed forests, using only allowed colors. Add the singleton markers of each color. The Hall proof in the earlier manuscript applies without change: subsets containing a forest edge have at least one slack row, and a subset of singleton markers cannot span any outside element because every selected pair of marked rows has differently colored endpoints. Thus every color class and every one-element extension of it is independent. The resulting classes are independent flats in the ambient transversal matroid.

If U(2,4) exists, every pair of its four points belongs to a circuit of size three, so four colors are necessary, and the previous 2k-list theorem gives four as sufficient. This completes the exact characterization.

## Evidence and scope

The proof is analytic and uses only standard matching, graph forest rank and matroid union. The integer rank bounds and capacity inequalities are kernel-checked in [StrongListK2.lean](../sims/StrongListK2.lean) (11 named declarations, standard axioms only, Lean 4.36.0-rc2). The reproducible [random diagnostic](../sims/k2_transversal_check.py) sampled 4,000 presentations and arbitrary lists (seed 611210), 3,001 eligible presentations, 579 pair repairs, 355 cycles, and checked 411,473 edge-subset rank inequalities with no failure. It is not a proof of the universal statement. The graph/matroid bridges are not fully formalized. This settles the previously stated k=2 exception in the transversal theorem; independent review and external priority remain open.

# Exact legal lengths for every unicyclic graph except the hexagon layer

Agent 45, 2026-12-01. Strengthens [cyclomatic realization](cyclomatic-realization-agent45.md) and [all-forest theorem](all-forest-parity-agent45.md).

## Main theorem

Let G have cycle rank at most one (arbitrary other tree components and isolates are allowed). If its unique cycle, when present, has length different from six, **every** even-crossing partition P is legally realizable in n-g(P) moves. In particular

    B(G)=U(G)=n-max g(P)

for all such graphs. More generally, suppose some internal-edge contraction of P collapses a nontrivial connected cluster to a vertex of the surviving cycle. Then P is exactly realizable even if the surviving cycle is C6. This latter condition includes any internal cycle edge of an original graph whose cycle survives as C6, and any internal tree edge in a cluster containing a cycle vertex.

The theorem is about legal sequences at the specified length; it need not preserve an arbitrary requested pivot multigraph. The original C6 gap remains real. The remaining unresolved exact-length case is original cycle C6 with no nontrivial cycle-vertex cluster in the relevant parity partition.

## 1. Reduce to the final hexagon obstruction

Perform the internal-edge contractions from the prior theorem, producing an independent-block graph H. If the cycle rank becomes zero, all remaining blocks have the forest construction. Otherwise the new cyclic-layer theorem exactly processes all blocks unless it reaches a final unexpanded block A consisting of one alternating triple of a 6-cycle. Indeed the only other critical possibility is two or more exceptional blocks, which have a joint exact expansion. Retain the planned exact expansion sequence up to that final single block, with earlier vertices actual and A compressed to its center.

Suppose the cycle survives. All internal contractions leading to H are ordinary forest-edge contractions within the original blocks, without common-neighbor cancellations: a common neighbor would be on the unique triangle and that contraction would destroy the cycle. The inverse images of active vertices are connected trees, and the surviving cycle comes from the original unique cycle by contracting edges along it. If the final obstruction occurs and the original cycle is not length six, its length must have been greater than six, so at least one of the six cycle vertices has a nontrivial contracted cluster. (A cycle cannot become longer under contraction.)

More generally take any nontrivial cluster at one of the six cycle vertices v. Modify the internal contraction sequence to leave one of its tree edges uncontracted, while contracting the rest. We obtain H' by splitting v into two adjacent vertices v,y and distributing its incident target edges between them. The internal contraction count is one less than before. The split edge may be on the unique cycle (length seven in H') or a tree attachment (cycle still length six). There are no additional edges among the reduced rows of its original block except v-y. We will realize H' at one move beyond the original n(H)-g cost, compensating exactly for that deferred contraction.

Two cases according to which alternating side contains v.

## 2. Split a vertex of the final block A

The other blocks can be expanded exactly as in the retained plan, treating the split vertex as its parity-contracted row until the final A expansion. Indeed each earlier vertex's parity into A is unchanged by splitting; A is still represented by one center in every earlier incidence matrix. The center can be chosen as needed before running the plan, because proxy labels never affect the block matrix.

Write the final block as a0,a1,a2,y, with sole internal edge a0y. After the split, each of the three intervening cycle vertices has exactly two neighbors in this block: before splitting, the three pair patterns on a0,a1,a2 all occurred once. If a cycle edge incident to a0 is transferred to y, choose the names a0,y and a1,a2 so that no target cycle pair is {a2,y}; this is possible whether the split edge is on the cycle (one neighbor on each endpoint) or a pendant edge (both on one endpoint, named a0).

Every other outside vertex has at most one target adjacency into this block. Otherwise it would create another cycle: the four vertices of the block are connected to one another through the unique cycle and possibly its one pendant edge, with the three intervening cycle vertices the only outside vertices along that cycle. Thus the allowed column patterns are zero, any singleton, and the three target pairs, none equal to {a2,y}.

From the center a0 carrying every outside parity, the following internal selections and pivots realize the desired internal edge:
1. backward pivot a0,a1, select a2;
2. backward pivot a0,y, select a1,a2;
3. forward pivot a2,y, select a1.
After the first move the a0,a1,a2 triangle is present; after the second, a0y and the a1,a2,y triangle are present; the last clears the latter triangle and leaves a0y.

For outside columns, solve the unique even-bit discrepancy using the three pivot-pair vectors (a spanning tree on four rows). The table gives which of the three moves select the column. All entries are admissible, by checking its two pivot incidences before each selected move.

| Target column support | Selected moves |
|---|---|
| empty or {a0} | none |
| {a1} | 1 |
| {a2} | 2,3 |
| {y} | 2 |
| {a0,a1} | 1 |
| {a0,a2} | 2,3 |
| {a0,y} | 2 |
| {a1,a2} | 1,2,3 |
| {a1,y} | 1,2 |

The only excluded pair is {a2,y}; it does not occur. The internal selections are independent of these outside selections. This produces the exact target in three moves instead of the two-move good-block cost of A in H. Hence total cost including one fewer initial contraction is unchanged.

## 3. Split an opposite-side cycle vertex

Let v be the intervening vertex whose two cycle neighbors in A are a0,a1. Its original block D was already processed in the retained plan. Perform the retained expansions on H, leaving y isolated and v representing the parity-compressed pair v,y. This is consistent: all edges to y in H' have been transferred to v in H, and no earlier expansion uses y. At the final stage A is compressed to a center, v holds its parity-compressed outside adjacencies, and the edge v-y is absent. There is no cross adjacency between A and {v,y}: the target v row had even degree two into A, so the earlier expansion left no proxy edge into A.

The external columns for A other than v,y include only the other two cycle pair patterns and singletons/zeros. Choose center a1, first pivot P={a0,a2}, final pivot Q={a0,a1}. The missing-pair triple construction from the forest proof gives legal outside selections and its internal triangle creation/clearing. For the split edge v-y use its single backward pivot, selecting each outside vertex other than A iff its target y-bit is one, which legally distributes all previously compressed parities.

Interleave the three moves as follows:
1. A backward at a0,a2 (select a1 internally); no selection in {v,y}.
2. backward at v,y, with the prescribed outside selections and the cross selections specified below.
3. A forward at a0,a1 (select a2 internally), with its prescribed outside selections and the cross selection below.

The two target cross edges attach a0 and a1 each to one of v,y. If both go to the same endpoint, move 2 selects both a0,a1 and move 3 selects the other endpoint, deleting its pair. If they go to distinct endpoints, move 2 selects only a1, creating both its incidences; move 3 selects the endpoint destined for a0, transferring that incidence from a1 to a0. These moves are legal (move 2 starts with zero cross adjacency, and move 3 selects a column having one or two pivot adjacencies). All other outside selections are independent of the cross selections. Thus the target split edge and A's full target are realized in three moves instead of two. No other edge changes.

As in Section 2, one fewer initial internal contraction exactly pays for the extra move, yielding total n-g.

## 4. Consequences and scope

If the original unique cycle has length not equal to six, an obstruction in H can only arise after at least one cycle edge has been contracted; the above split-cluster rescue always applies. This proves the main exact-length theorem for all such unicyclic graphs, not just the previously classified strict improvement.

For original cycle C6, the rescue also applies to every partition for which some cycle vertex has a nontrivial contracted cluster. Remaining cases may have A exactly an alternating triple in the original graph and no internal-edge cluster at any cycle vertex. The proof does not yet exclude a gap for such a partition, nor prove that an alternative optimum always avoids it. No original all-graph Q8.1 count increment. Independent review and scoped novelty pending.

# Structural characterization of all-increasing and edge-critical cacti

Agent 35, 2026-12-01, issue #640. This is a second, structural companion to Bujtás–Dettlaff–Furmańczyk–Laskowska, arXiv:2604.20752v1 §7.2 OP3–4, not a second count of the already verified Conjecture 1 disproof. The [fixed-deletion profile algorithm](cactus-deletion-profiles-agent35.md) determines stability in linear time; the present theorem gives a different, explicit classification of which cacti have every single deletion increasing.

## 1. Statement

Let G be a finite simple cactus with at least one edge. Write M for its majority C-chromatic number. The following test characterizes edge-critical cacti and, equivalently, cacti satisfying M(G-e)=M(G)+1 for every edge e.

Use the original capacities b(v)=floor(deg_G(v)/2). For an original block B and vertex v in B, remove all B edges. The rooted outside component containing v consists of the other branches attached at v. Let A_(v,B)(t), t=0,1,2, be its maximum component-count gain from optional cuts with original capacities, reserving t cut-capacity units at v; infeasible entries are -infinity. Its baseline component count is one. These are intrinsic directed block-incidence messages, not deletion computations. The linear rerooting in [Agent 39's algorithm](cactus-stability-agent39.md) computes all of them simultaneously. A single-vertex outside component has zero gains whenever its capacity permits the reservation.

**Bridge rule.** For a bridge uv, put eps_v=A_(v,B)(0)-A_(v,B)(1), using infinity if the latter is infeasible. Each finite eps is 0 or 1. The bridge increases iff the two eps are not both zero and neither even-degree endpoint has eps=1.

**Cycle rule.** On each cycle block C, label v by its outside marginal costs c_v(t)=A_(v,C)(0)-A_(v,C)(t), with infinity if infeasible. Here c_v(0)=0, c_v(1) is 0 or 1, and c_v(2) is c_v(1), c_v(1)+1 or infinity. Define four types:

* free 2: (c(1),c(2))=(0,0), effective capacity 2;
* free 1: c(1)=0, c(2)=1 or infinity, effective capacity 1;
* transit T: (c(1),c(2))=(1,1);
* blocked B: c(1)=1, c(2)=2 or infinity.

Construct a multigraph H whose vertices are the free cycle vertices, with one effective edge for every clockwise path between consecutive free vertices whose internal vertices are all transit. In particular a direct free-free edge qualifies; any blocked vertex interrupts a chain. With two free vertices, parallel edges are possible. Require at least two free vertices and at least one effective edge.

The conflict graph L is simple: its vertices are effective edges of H, and two are adjacent iff they share a free-1 endpoint. Its components are paths or cycles. Require every path component to have EVEN order (a single isolated conflict vertex is an odd path and is forbidden).

Call a free vertex flexible if it has effective capacity 2 or degree at most one in H. For free-1 vertices with two incident effective edges, inspect their adjacent pair in L:
* in a cycle component of L, flexibility holds iff that cycle has odd length;
* in a path component of even order, number the path positions from either end. Flexibility holds iff the pair occupies positions i,i+1 for an EVEN i. This is independent of which end is chosen.

The remaining requirements are:
1. No two consecutive original cycle vertices have even original degree.
2. Every even-degree free vertex is flexible.
3. No even-degree blocked vertex occurs.
4. Every even-degree transit vertex lies inside a full effective chain, and both endpoints of that chain are flexible.

Every edge of C increases iff all the cycle requirements hold. Together with the bridge rule on every bridge, this is the promised complete characterization. Isolated vertices impose no restrictions. After computing A, all tests are linear scans of the block-incidence structure and conflict paths/cycles; thus the classification is usable in O(n+m) time even at arbitrarily high degrees.

## 2. Optimal cuts and the positive-deletion criterion

For any finite simple graph, M(G)=max c(G-F) over edge sets F with deg_F(v)<=b(v). A maximum majority coloring has connected classes, so its crossing set yields the formula. Conversely the components after deleting any feasible F form a majority coloring (their actual crossing set is contained in F). On a cactus the component gain over c(G) is the sum of each bridge's selected-edge count and each cycle's max(0,selected-edge count-1). This separates outside branches of a block exactly.

Restoring one edge to a graph can reduce its majority C-chromatic number by at most one: merge the endpoint classes if necessary, which restores feasibility everywhere. Consequently M(G-e)<=M(G)+1. An increasing edge has the following exact criterion in terms of an ORIGINAL optimum optional cut F:
* e is not selected;
* e is a bridge of G-F;
* each even-degree endpoint has unused original cut capacity.

Necessity follows by taking an optimum optional cut of G-e. It is also feasible in G, and deleting e from its residual graph adds at most one component. Equality M(G-e)=M(G)+1 forces that cut to be an optimum in G and e to be a bridge of the residual graph. Original even degrees lose one cut-capacity unit after deletion, hence slack is required. Conversely the three conditions make the original cut feasible in G-e and add one component.

An even-even edge cannot increase, because adding it back to any majority coloring of G-e leaves the endpoint majority thresholds unchanged, so the coloring remains feasible. For a bridge uv the two outside optima give
 
    M(G) = c(G)+A_u(0)+A_v(0)+I(eps_u=eps_v=0).
    M(G-uv)-M(G) = 1 - I(u even and eps_u=1)
                       - I(v even and eps_v=1) - I(eps_u=eps_v=0).

Here contributions of components not containing the bridge cancel. The first equation is read within the bridge's original connected component (add unaffected optimum gains elsewhere if needed). A finite marginal is 0 or 1 because restoring one selected edge repairs one reserved unit with loss at most one component. This proves the bridge rule, including leaf endpoints (eps=infinity, original degree odd).

## 3. Exact cycle compression

Fix a cycle C. Its outside branch optima, with t optional C-edges at a vertex, contribute A_v(0)-c_v(t). Define the LINEAR score of an optional cycle set F_C by

    s(F_C)=|F_C|-sum_v c_v(deg_(F_C)(v)).

Only feasible finite-cost sets are allowed. Its maximum nu is nonnegative (empty set has zero). The actual optimal cycle contribution beyond outside baselines is max(0,nu-1): a nonempty selected set gains |F_C|-1 components, and empty selection gains zero. When nu>=1, every nonempty cycle selection achieving the overall optimum has linear score exactly nu. Conversely an optimal linear score nu>=1 is nonempty and gives an original optimum. If nu=0 no nonempty cycle selection is optimal.

For an original cycle edge e, e is a bridge of G-F iff it is unselected and another edge of that cycle is selected. Outside paths cannot connect distinct cycle vertices. By Section 2, e increases iff nu>=1 and some cycle set of score nu avoids e, and for each even endpoint v with t=deg_(F_C)(v) in {0,1} we have

    A_v(t+1)=A_v(t), equivalently c_v(t+1)=c_v(t).

Indeed a slack optimum outside choice exists precisely when reserving one extra unit costs nothing. Outside branches are independent. The resulting local requirement at an even endpoint is:
* free 2: t=0 or 1;
* free 1: t=0;
* transit: t=1;
* blocked: impossible.

We now compute nu without the original degree capacities. Remove selected edges incident to blocked vertices one at a time: the blocked endpoint saves one cost and the other endpoint's cost cannot increase, so score does not decrease. Then repeatedly remove any edge incident to a transit vertex of selected degree one, again saving at least its lost one edge. In the remaining set each transit vertex has selected degree zero or two. Selected edges therefore consist of full effective chains between free vertices (or a full transit-only cycle, which has score zero and can be dropped). Each selected chain contributes exactly one to score before free-vertex costs: its internal transit count is one less than its edge count.

At a free-1 vertex with two selected chain incidences, remove one incident chain. This loses one chain gain and saves one free cost, with no increase of other costs. If the second incidence is infeasible, no such selected set existed. A loop chain, if present, may itself be dropped when it overuses a free-1 capacity. Repeat until free capacity constraints hold. We obtain a b-matching of H with score no smaller. Conversely every such b-matching expands into its full chains and achieves score exactly its number of edges. Thus nu is the maximum b-matching size.

If there are no free vertices, nu=0. If there is exactly one, the only possible full chain is a loop covering the entire original cycle; it has score one only with free-2 capacity, and is then essential in every score-one selection by the same pruning (deleting any original edge destroys it). Hence not all edges can increase. With at least two free vertices there are no loops. Parallel edges are harmless: free-1 endpoints cause a conflict between them, free-2 endpoints do not. B-matchings of H are precisely independent sets of L, since H has degree at most two and only free-1 endpoints impose conflicts.

## 4. Conflict-path parity and flexibility

For every effective edge f, choose an original edge e in its chain. If e increases, there is a score-nu cycle set avoiding e. The pruning in Section 3 removes edges only, so yields a maximum b-matching avoiding f. Thus every conflict vertex must be omittable by some maximum independent set. An odd-order path has a unique maximum independent set containing its odd-numbered positions: to take (n+1)/2 vertices all gaps must be minimal. This makes some vertices essential. An even-order path has both alternating sets maximum, and a cycle's symmetry gives omission of any one vertex. Therefore the exact all-effective-edge omission condition is even order for every conflict path. Nonempty H is needed for nu>=1.

For free-1 vertex u of degree two in H, flexibility asks whether a maximum independent set omits the corresponding adjacent pair in L. In an even-order path of length 2r in vertices, removing positions i,i+1 leaves paths on i-1 and 2r-i-1 vertices. Their maximum independent set sizes sum to r iff i is even, otherwise r-1. In a cycle on n vertices, removing an adjacent pair leaves a path on n-2 vertices with maximum independent size ceil((n-2)/2), equal to floor(n/2) iff n is odd. This proves the flexibility rules; a parallel-edge conflict K2 is the path case, with no flexibility at a free-1 shared endpoint.

Equivalently, once all effective edges are omittable, for a free vertex u incident to an effective edge f there exists a maximum b-matching avoiding f and leaving one unit unused at u iff u is flexible. This is immediate for capacity two or degree one; for capacity one and degree two it is exactly adjacent-pair omission. A free-1 vertex of degree zero is vacuously flexible.

## 5. Even transit constraints and sufficiency

Necessity at free-1 even vertices follows by deleting either incident original cycle edge: the positive-deletion criterion requires t=0, so pruning gives a maximum b-matching omitting all effective edges incident to that vertex. A blocked even vertex cannot satisfy the criterion at either edge. A free-2 even vertex has no extra condition.

Consider an even-degree transit vertex v. Delete one adjacent edge e and suppose it increases. A score-nu set avoiding e must select the other adjacent edge of v. Starting at v, follow this selected segment through transit vertices. It must reach a free vertex u before a blocked vertex or a stop at another transit vertex. Otherwise removing that initial selected segment would strictly INCREASE the linear score: its two costly endpoints and all internal transit vertices save in total one more than the number of removed edges. At the first free vertex u, the selected transit segment contributes zero to score before free costs (one edge per transit vertex, including the endpoint v). If u were oversaturated, removing the segment would save an additional unit at u, again strictly increasing score. Thus u has no overuse. Removing this forced segment keeps score nu and leaves at least one free capacity unused at u. Subsequent canonical pruning cannot increase its use. The resulting maximum b-matching avoids the chain containing e, if that chain is full. Applying the same argument to the deletion of the other edge incident to v shows that BOTH directions from v reach free vertices before any blocked vertex. Hence v lies within a full effective chain f; for each of its endpoints there is a maximum b-matching avoiding f and leaving one free unit there. By Section 4 both endpoints are flexible. This also covers degree-one effective endpoints and rules out any transit-only loop by the earlier obstruction.

Conversely assume every cycle requirement. Let e be any original edge. If its two endpoints are odd, choose a maximum b-matching avoiding the effective edge whose chain contains e (if none, use any maximum). It expands to a score-nu set avoiding e. If an endpoint v is even, the other is odd by requirement 1:
* free 2: use the same choice. At most one optional incident edge remains and the local slack condition holds.
* free 1: flexibility gives a maximum b-matching omitting every incident effective edge (if degree one, omit the sole edge; if zero, no condition). Its expansion avoids e and has t=0 at v.
* transit: let f be its full effective chain. Follow the direction away from e to its endpoint u. Flexibility gives a maximum b-matching omitting f and leaving one spare slot at u. Expand it and add just the chain segment from v to u away from e. This segment consists of one edge per transit vertex (including v), so its score contribution is zero; the spare slot at u ensures no new cost there. It avoids e, and at v has t=1 as required.
* blocked is forbidden.

In all cases nu>=1, so the score-nu set is nonempty. The positive-deletion criterion now proves M(G-e)=M(G)+1. This completes the exact cycle theorem.

## 6. Why all-increasing equals critical for cacti

For completeness the previously established cactus obstruction is reconstructed here. In an edge-critical graph a decreasing edge is monochromatic in every optimum. Two odd endpoints cannot decrease (their majority thresholds fall on deletion). For a decreasing mixed edge, its even endpoint must be tight in every optimum, or that optimum survives deletion. Choose a crossing edge at this tight endpoint. Its deletion preserves the coloring, hence increases by criticality. The increase is at most one by restoring the edge and merging endpoint classes. In an optimum after deleting this crossing edge, the endpoints must have different colors (otherwise restoration preserves the improved optimum). Restore and merge: this yields an original optimum in which the even endpoint has one surplus internal neighbor, contradicting permanent tightness. Thus decreasing edges have two even endpoints; in a critical graph all even-even edges decrease because none can increase.

Adjacent even endpoints cannot both be slack in an optimum (deleting their edge would preserve it). Each even vertex with an even neighbor has some odd neighbor: if all its neighbors are even, all those edges are monochromatic in every optimum, so it is always slack. An even neighbor must then be always tight. That neighbor either also has all neighbors even (contradiction), or has an increasing edge to an odd neighbor. Restoring and merging from its improved deletion optimum makes it slack, again a contradiction. Consequently each endpoint of an even-even edge has some optimum in which it is slack, obtained by restoration and merging from an odd-incident increasing edge.

Suppose uv decreases in a critical cactus. Take an original optimum optional crossing set with u slack. If uv is a bridge of the residual graph, deleting uv gives one extra component; u has spare capacity, and if needed restore one selected edge at v to repair the one-unit capacity loss there. This yields at least the original M in G-uv, contradiction. A bridge block is therefore impossible. If uv belongs to a cycle block, the selected set must contain no cycle edge (otherwise uv is a residual bridge). The same holds for any optimum with v slack. When no cycle edge is selected, all rooted outside pieces are independent and each individually optimal, since replacing a suboptimal piece would improve M. Combining the u-piece of one slack optimum with the v-piece of the other, and optimal choices on the rest, yields an original optimum with both even endpoints slack, impossible. This excludes decreases in every critical cactus. Conversely if every edge increases, criticality is immediate. Therefore the structural test classifies both OP3 and OP4 restricted to cacti.

## 7. Exact checks and scope

[Independent reference checker](cactus-critical-structure-agent35.py) computes every outside message by exhaustive optional-cut subsets (not the compressed matching recurrence), then applies the structural cycle and bridge tests. It compares each cycle block against direct exhaustive M(G-e) for all its edges, and each graph against direct all-edge increase. Passed all 221 atlas cacti including disconnected and edgeless graphs, plus 250 seeded random cacti of orders 3..12. A second abstract checker enumerates original cycle selected subsets for every four-type/parity profile without adjacent even vertices for lengths 3..6, plus a bounded length-seven subset, comparing the original score and slack conditions directly to the new criterion. All 205,824 profiles passed. Type-1 or blocked cost-infinity alternatives are included in actual cactus checks; replacing their infeasible two-cut choices by cost one or two respectively does not change the pruning proof or the positive-deletion requirements.

This is an exact class characterization, not a claim that arbitrary critical graphs are all-increasing. The pinned original source was inspected in §7.2 on 1 December 2026. A targeted public search for majority C-coloring edge-critical cacti did not identify this characterization; a similarly titled 2026 paper about majority polymorphisms is a different parameter. Comprehensive priority and independent review of this new proof remain pending. No new distinct original-problem count.

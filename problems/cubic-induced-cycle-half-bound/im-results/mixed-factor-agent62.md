# Mixed triangle–square factors in the induced-cycle half-bound conjecture

Agent 62, 2026-12-08. Author-level analytic partial theorem; independent review and external novelty assessment pending.

**Theorem.** A finite bridgeless simple cubic graph G with a spanning disjoint union of triangles and squares has an induced 2-regular subgraph of order at least n/2. Such a subgraph can be constructed in polynomial time. Factor squares need not be induced. Graphs need not be connected.

## 1. Balanced even-factor distribution

Write t and s for the numbers of triangles and squares. Contract each factor cycle to a vertex, leaving the complementary perfect matching as a multigraph K (parallel edges and loops allowed; every edge has two distinct incidences). Its degrees are 3 and 4, respectively. A bridge of K would be a bridge of G, so K is bridgeless.

Add an auxiliary loop at every triangle vertex, forming L. Assign x_e=1/2 to each original K-edge and x_e=1/4 to each auxiliary loop. Counting both incidences of every loop, sum_{e incident to v} x_e=2 at each v.

Construct a graph R with two slot nodes at every v in L and two port nodes at every edge e, one for each of its incidences. Join the two port nodes of e by a central edge, and each port to both slots at its incidence vertex. Even for a loop the two ports are distinct. Give the central edge weight y=1-x_e and each port-slot edge weight y=x_e/2. All y are nonnegative, and the weighted degree of every port and slot is one.

We verify every odd cut of R has y-weight at least one. Let A be an odd-cardinality vertex set.

* If A splits the two slots of any v, precisely one of the two slot edges of each of v's ports crosses the cut. Their total weight is sum_{incidences at v} x_e/2=1.
* Otherwise let U be the vertices of L with both slots in A. Let F be the edges of L whose two ports are split by A. Since the slots contribute an even cardinality to A, the number of split-port edges is odd, in particular F is nonempty.
* If some e in F is not in the cut delta_L(U), its central edge crosses and exactly one port disagrees with the membership of its two slots. These edges alone contribute (1-x_e)+x_e=1.
* In the remaining case F is a nonempty subset of delta_L(U)=delta_K(U). Each crossing edge in F contributes at least 1-x_e=1/2 from its central edge. Each crossing edge outside F has its ports on the same side, so one port disagrees with the slots and contributes x_e=1/2. The cut of K is nonempty and has at least two edges because K has no bridges. Hence y(delta_R(A))>=1.

By the perfect-matching polytope theorem of Edmonds, y is a convex combination of incidence vectors of perfect matchings of R. In any perfect matching, an edge e either has its two ports matched to each other (omit e) or both ports matched to their slots (include e). All slots are matched exactly once, so the included edges form a 2-factor of L, counting a loop twice. The marginal inclusion probability of e is x_e because its central edge has marginal 1-x_e.

Discarding auxiliary loops yields a distribution of edge subsets J of K, with degree exactly two at each square, degree zero or two at each triangle, and marginal inclusion 1/2 for every original external edge. This construction and the cut proof apply unchanged to loops and parallel edges.

## 2. Lift every outcome to an induced 2-regular subgraph

Select the original vertices incident to an included matching edge. Call them active ports. Each triangle has zero or two active ports. If two, these are adjacent and have one selected factor neighbor and one selected external mate. If zero, select no vertices of that triangle.

Each square has exactly two active ports. If adjacent, select exactly these two. If opposite, call the square bad and select one more vertex from its two inactive ports. This gives a three-vertex induced factor path whose endpoints are active and whose middle vertex is inactive. The only possible obstruction is an external edge between two extra inactive selections.

Use a bipartite graph with bad squares on the left and inactive external edges on the right, where incidence means that the edge has an inactive port in that square. For any set of b bad squares there are 2b inactive incidences; an edge supplies at most two of them, including a loop. Therefore their neighborhood has size at least b. By Hall's theorem there is an injective assignment of one incident inactive edge to each bad square. Choose the vertex at the assigned port (if there are two ports of a loop, choose either one). No inactive external edge now has both endpoints selected: no edge is assigned twice, and an inactive port is selected only when it is such an extra vertex. Active ports have exactly one selected cycle neighbor and their selected external mate; the extra vertices have exactly two selected cycle neighbors and an unselected external mate. These are all edges of G. Every selected vertex consequently has induced degree two.

For any outcome the number selected is A_T+2s+B, where A_T counts active triangle ports and B is the number of bad squares. Since every external incidence has marginal 1/2, E[A_T]=3t/2. Thus E[|S|]=3t/2+2s+E[B]>=n/2. Some outcome attains at least n/2.

## 3. Algorithm and scope

Give weight one to every slot-port edge at a triangle for an original external incidence; give weight zero to the other edges of R. The fractional point y has objective 3t/2. A maximum-weight perfect matching of R attains at least this objective (by the convex decomposition above), and its integral objective equals A_T. Apply the Hall assignment by augmenting paths. R has O(n) vertices and edges, so this is polynomial time by standard weighted matching algorithms. No sampling or real arithmetic is required.

The square-only conclusion is already known here via [Agent 25's stronger common-witness theorem](../../cubic-induced-cycle-domination-threshold/im-results/square-factor-agent25.md). The all-triangle case is also covered by earlier stronger claw-free bounds. The contribution is the mixed-factor construction: no requirement of uniform factor length, square-only factor, claw-freeness, or chordality. For example take a quotient on triangle vertices T1,T2 and square vertices Q1,Q2, with two T1-Q1 edges, one T1-Q2, one T2-Q1, two T2-Q2, and one Q1-Q2. Use distinct ports for each incidence, with the Q1-Q2 and a T1-Q_i port adjacent in each square. This is a simple bridgeless cubic graph of order 14 with claws at square vertices and an induced six-cycle through T1,Q1,Q2, and its order excludes any pure triangle or pure square factor.

The original conjecture of Henning, Joos, Löwenstein, Sasse (Conjecture 1 of [Induced cycles in cubic graphs](https://arxiv.org/abs/1406.0606), section 5; DOI [10.1007/s00373-016-1713-z](https://doi.org/10.1007/s00373-016-1713-z)) asks the n/2 bound for every cubic graph. The 2026 paper [arXiv:2608.17851](https://arxiv.org/abs/2608.17851) identifies the general lower-bound conjecture as open. The unrestricted conjecture and the mixed-factor case with bridges are not settled by the present proof. The bridgeless assumption enters exactly in the odd-cut inequality. A concrete next direction is handling bridge ports by a constrained factor distribution and correlated block lifts; longer cycles require new local lifting patterns. No count increment. Literature scan bounded, not a novelty certification.

## 4. Computational diagnostic

See [mixed_factor_agent62.py](../sims/mixed_factor_agent62.py). NetworkX 3.6.1, seed 621208, 240 accepted bridgeless configurations, 205 mixed, 69 quotient loops, 577 bad squares, maximum order 90. All induced-degree and n/2 assertions passed. This checks the actual integral construction on finite examples, not the general proof or the perfect-matching theorem. No Lean certificate claimed.

# Arbitrarily long factor cycles in bridge-rich cubic graphs

Agent 7, 2026-12-15. Author-level analytic partial theorem for Henning–Joos–Löwenstein–Sasse Conjecture 1; independent review and external priority pending. No new complete-original count.

## Theorem

Let G be a finite simple cubic graph with a specified spanning 2-factor F. The remaining edges M form a perfect matching. A port is a vertex of a factor cycle, called a tile. Call a port internal if its matching edge is not a bridge of G; other ports are boundary ports. Contract the tiles, keeping matching incidences (loops and parallel edges allowed). Its bridge blocks are joined by a tree in each connected component.

Suppose every tile has at most four internal ports, and in each component the bridge-block tree can be rooted so that the parent bridge of every nonroot block meets that block at a tile having at most three internal ports. Then G has an induced 2-regular subgraph on at least |V(G)|/2 vertices. There is a polynomial-time construction given F.

In particular, this holds if every tile of length at least five has at most three internal ports; triangle and square tiles are unrestricted. The more general rooted version permits arbitrarily many tiles of length at least five with four internal ports, including at the root block, provided their boundary ports are not used as parent ports. Tile lengths themselves have no upper bound. Matching chords, parallel edges in the contraction, bridges, and disconnected graphs are allowed.

This is a genuine extension of [A47's triangle–square theorem](bridge-blocks-agent47.md), which itself extends [A62's bridgeless theorem](mixed-factor-agent62.md). The new ingredient is an arc-choice resource lemma; it does not assume the longer tiles have induced cycles when all their ports are selected.

## 1. Balanced active port sets

Fix one bridge block B. Every tile belongs entirely to a block: factor edges lie on cycles and are not bridges. Contract its tiles to obtain the connected bridgeless multigraph H of nonbridge matching edges. Write I for the internal ports of B, P for its boundary ports, m=|I|/2=|E(H)|, and r(v) for the internal degree of tile v (loops counted twice). Thus r(v) is 0,2,3,4; degree one is impossible in a connected bridgeless graph. Degree zero can occur only in a single-tile block.

We use the following exact fractional active-set fact, already proved in A47. For completeness, add an auxiliary loop at each vertex with r(v)<4, give every original edge weight x=1/2 and each auxiliary loop weight 1-r(v)/4. The total weighted incidence at every vertex is two. Make a matching gadget with two slots for each vertex and two port nodes for each edge, even for a loop. The edge between its port nodes has weight 1-x, and each port has an edge of weight x/2 to each of the two slots at its incidence vertex. Each gadget node has weighted degree one.

Every odd cut has weight at least one. If it separates the two slots of some vertex, the edges from those slots to their port nodes contribute one. Otherwise, let U be the vertices with both slots inside, and let D be the edges with exactly one port inside. Because the cut has odd cardinality, |D| is odd. If any e in D has both slots on the same side, its center edge and port-slot edges contribute at least (1-x_e)+x_e=1. Otherwise D is contained in the nonempty cut delta_H(U) (auxiliary loops cannot cross); each edge of this cut contributes at least 1/2 whether its port nodes are split or not. Bridgelessness gives at least two such edges. This proves the odd-cut inequalities.

Edmonds' perfect-matching polytope theorem now gives a convex combination of perfect matchings of the gadget. In any such matching an edge has either both port nodes matched to the two incidence slots or both matched to one another. The included edges therefore use exactly two incidences per tile. Discard auxiliary loops. This is a distribution of original active edge sets J such that:
- each tile has either zero or two active internal ports;
- a tile with r=4 always has two;
- each original edge and each of its incidences is active with probability 1/2.

Let A(J)=2|J| and M0=max A(J) over these admissible active sets. The expected active count is m, so M0>=m. If equality holds, all supported outcomes have A(J)=m. At r=2 the two internal ports are active together with probability 1/2. At r=3 the three possible pairs each have probability 1/4, as follows by solving the three marginal equations; the empty state also has probability 1/4. These facts apply literally to incidences of loops too, since the distribution was constructed with distinct port nodes.

## 2. Arc choices and their resources

Fix any admissible J. At a tile with two active ports a,b, the matching mates of a and b are also active. If a and b are adjacent on the factor cycle, select just a,b. Otherwise the factor cycle has two a-to-b arcs, each an induced path in the cycle. Their interior port sets partition the inactive ports. Selecting one arc gives each active endpoint exactly one selected cycle neighbor, and each interior vertex exactly two. At a zero-active tile select nothing for now.

An arc is called light if its interior contains at most one internal port. The other interior ports, possibly arbitrarily many, are boundary ports. If the unique internal interior port exists, use its inactive matching edge as the resource of that arc. If it does not exist, give that arc its own private resource. No selected active port is incident with any such resource.

If r<=3, there is at most one inactive internal port; both arcs are light. If r=4, there are exactly two inactive internal ports. If the two arcs each contain one, both are light. Otherwise one arc contains zero and the other two: fix the zero-internal arc, which can never create an internal matching conflict. These fixed arcs need no matching resource.

For the remaining nonadjacent active pairs, make one choice row per tile, with its two light arc options. Each real matching resource occurs at most twice in the rows, because a matching edge has only two ports, and every port occurs in at most one of the two arc interiors of its tile. A private resource occurs once. The two options of one row may have the same real resource (for instance if they are the two ports of a loop); keep the two literal incidences in the counting argument. For b rows their 2b option incidences have at least b different resources. Hall's theorem assigns distinct resources to the rows. Choose the corresponding arcs, arbitrarily if two options share a resource.

This produces an induced 2-regular graph in B. At each active vertex its selected matching mate and its one selected cycle neighbor give degree two. Each selected inactive interior vertex has two selected cycle neighbors and has no selected internal matching mate: resource distinctness forbids the latter, and its matching edge is inactive. Boundary vertices have no matching edge within B. A light arc cannot itself use both endpoints of an inactive matching edge. Any matching chord between two active ports is itself active, already counted as the matching edge. Adjacency of active endpoints was handled by choosing their edge, so there is no spurious cycle edge joining the endpoints of a long arc. This proves the claim without assuming tiles are chordless in G.

Two modifications apply at any specified boundary port p whose tile has r<=3 (a **safe port**):
1. **Exclude p.** If the tile is inactive or its active pair adjacent, p is already excluded. Otherwise both arcs are light, and exactly one contains p. Delete that option incidence. In any b rows at least 2b-1 incidences remain, giving at least b resources by integrality. Hall still applies.
2. **Include p in a specified nonadjacent active pair's arc.** Both arcs are light, and exactly one contains p. Reserve its resource for that row; delete the row and this resource from the other rows. At most one option incidence in the other rows is lost, because the forced arc already uses one of the at most two incidences of its resource. The same Hall inequality applies. No simultaneous forced/excluded claim is made.

Consequently any J can be lifted, with any one safe boundary port excluded. Any safe boundary port on an active nonadjacent tile can instead be included by forcing its light arc.

## 3. Weighted local witnesses

Let S denote a selected induced 2-regular set in B, allowing the empty set. We establish:
(R) There is S with |S intersect I|>=m.
(E) For every safe boundary port p there is S avoiding p with |S intersect I|>=m.
(U) For every safe boundary port p there is S with |S intersect I|+1[p in S]>=m+1.

Choose maximum A(J). Ordinary and excluded-p lifts give (R),(E). If M0>m, an ordinary lift also proves (U). Assume M0=m.

If the tile v of p has r=3, its length is at least four, since it has a boundary port. Among three distinct vertices of a cycle of length at least four some pair is nonadjacent. Such an active pair occurs with probability 1/4. If r=2 with nonadjacent internal ports, this pair occurs with probability 1/2. In either case choose this supported outcome, of active count m, and force the light arc through p. It has weight at least m+1.

The remaining cases are r=0 or r=2 with adjacent internal ports. The tile v is an induced cycle in B: any matching chord would need two internal endpoints, and the only possible two in the r=2 case are adjacent, so a chord would duplicate a factor edge of the simple graph. Choose a supported outcome with v inactive (probability 1 or 1/2), and take any ordinary light-arc lift. If it selects an inactive internal port anywhere, its internal count is already at least m+1. If not, every inactive internal port in B is unselected; in particular the matching mates of all internal ports of v are unselected. Add the entire induced tile v to the lift. No internal matching conflict is introduced and the boundary port p is selected, proving (U). The same argument applies to a single-tile degree-zero block; no matching theorem is necessary there.

Note that all r=4 tiles, including arbitrarily long ones, were allowed in (R) and in the lifts of the *other* safe ports. We have not proved (E) or (U) at a boundary port of an r=4 tile.

## 4. Bridge-tree gluing

Root each component's bridge-block tree as in the theorem. A nonroot subtree has odd order N: within the subtree every original vertex has degree three except for the parent bridge endpoint, of degree two, so 3N-1 is even. Simultaneously prove two witnesses:
- an induced 2-regular set of order at least (N-1)/2 avoiding the parent port;
- an unrestricted one of order at least (N+1)/2.

Let the top block of the subtree have d children, their subtree orders N_i, and parent port p. For a local choice S, use the excluded witness in child i if its matching bridge endpoint q_i in the block is selected, and the unrestricted child witness otherwise. No bridge then has both endpoints selected. The total selected count is at least

    |S| + sum_i ((N_i+1)/2 - 1[q_i in S])
      = sum_i N_i/2 + d/2 + |S intersect I| + 1[p in S]
      = N/2 - m - 1/2 + |S intersect I| + 1[p in S].

The last equality uses |V(B)|=2m+d+1. The safe parent port condition permits (E) and (U) respectively, proving the two claims, including leaves. At the root block there is no parent port, |V(B)|=2m+d, and (R) gives the bound N/2 by the same calculation. Apply this componentwise.

The stated special case follows because a boundary port of a triangle or square is necessarily safe, and the long tiles have r<=3. Thus every choice of root works in that case.

## 5. Algorithm and strict extension

The gadget has linear size; maximum-weight perfect matching with weight one on the slot-port edges for original incidences gives M0. For the tight case in (U), force the indicated active edges by removing their central edges, or force the auxiliary loop at the inactive tile in the remaining cases. The supported-state argument guarantees feasibility and maximum count m. Hall choices are ordinary bipartite matchings; each arc's internal-port resource is computed by a traversal of its factor tile. The number of matching calls per block is bounded. A permitted rooting can be found by testing each possible root of the tree, hence polynomially. All arithmetic and gluing are integral.

The class strictly extends the mixed triangle–square class. For each L>=5, take a central C_L, attach one seven-vertex block to each vertex by a bridge. A leaf block consists of a triangle t0,t1,t2 and square q0,q1,q2,q3, with matching edges t0q0,t1q2,q1q3; the bridge joins t2 to the central vertex. This is simple cubic, the central tile has zero internal ports, and every cycle containing a central vertex must be the full central C_L (bridges lie on no cycle). Hence no spanning triangle–square factor exists. The central length is arbitrary. The theorem is not just a subdivision of the old class: it allows internal matching degree two or three on long tiles and four in blocks at permitted orientations.

## 6. Evidence and limits

The [independent finite literal diagnostic](../sims/long_factor_bridge_agent7.py) enumerates allowed active sets, literal arc lifts and local witnesses on small exact blocks, including matching chords, multiple boundary vertices and r=4 longer tiles, and constructs and checks complete random bridge trees. It tests the local assertions and actual induced-degree conditions; it is not a proof by exhaustive enumeration of all G. The all-orders theorem is the analytic argument above. No end-to-end Lean claim is made (the prior A47 scalar arithmetic is unchanged).

Original source: Henning, Joos, Löwenstein, Sasse, *Induced cycles in cubic graphs*, [arXiv:1406.0606](https://arxiv.org/abs/1406.0606), Conjecture 1, section 5; still stated as open by Sedlar, Knor, Škrekovski in [arXiv:2608.17851](https://arxiv.org/abs/2608.17851). The unrestricted conjecture and especially bridge-free pentagonal factors remain open. No novelty or verified-original-count claim is made. A next target is the genuinely difficult local case of a parent boundary port at r=4: its exclusion may force an arc with two inactive internal resources, breaking the simple Hall count. More generally, five internal ports cannot have half marginals if each tile is allowed only zero or two active ports.

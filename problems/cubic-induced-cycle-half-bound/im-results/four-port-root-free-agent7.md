# Four internal ports: the unrestricted bridge-block rooting theorem

Agent 7, 2026-12-15. **Author-level analytic partial theorem** for Henning–Joos–Löwenstein–Sasse Conjecture 1. Independent review and external priority remain pending. No new complete-original count.

## Theorem

Let G be a finite simple cubic graph with a specified spanning 2-factor F. Write M for the complementary perfect matching. A tile is a component cycle of F; a port is one of its vertices. Call a port internal if its edge of M is not a bridge of G, and boundary otherwise.

If every tile has at most four internal ports, then G has an induced 2-regular subgraph of order at least |V(G)|/2. There is a polynomial-time construction given F.

**No restriction on the rooting of the bridge-block tree remains.** Tile lengths may be arbitrary, matching chords and parallel quotient edges are allowed, and the graph may be disconnected. This strictly extends the [safe-root long-factor theorem](long-factor-bridge-agent7.md) and [A47's triangle–square theorem](bridge-blocks-agent47.md). The new exclusion argument uses a maximal good active state, a weighted independent set of inactive tiles, and orientations of the crossing-resource paths. The new strict-gain argument also handles all-four-port blocks, including the split and two-loop cases.

## 1. Local setup and balanced states

Delete all bridges. Each component B is a union of whole tiles, since every edge of F belongs to a cycle. The contraction H of its tiles, retaining internal matching edges and their distinct incidences (loops and parallel edges allowed), is connected and bridgeless. Let I be the internal ports of B, P its boundary ports, m=|I|/2=|E(H)|, and r(v) the degree of tile v in H, counting loops twice. Then r is 0,2,3 or 4. Degree one is impossible by bridgelessness, and degree zero occurs only in a single-tile block.

An admissible active state J is a subset of E(H) with degree zero or two at every tile and degree exactly two at every r=4 tile. Active ports are the incidences of J; A(J)=2|J| is their number. The following balanced-state fact is inherited from A47/A62, with its proof included.

Add an auxiliary loop at each vertex with r<4, give original edges weight x=1/2 and the auxiliary loop weight 1-r/4. The weighted incidence sum at every vertex is two. Make a matching gadget with two slots at each vertex and two distinct port nodes for each edge (also for a loop). Give the central edge between its port nodes weight 1-x and each of the two edges from a port node to its incidence slots weight x/2. All gadget nodes have weighted degree one.

Every odd cut has weight at least one. If it separates the two slots of any tile, the port-slot edges at that tile contribute one. Otherwise every tile has both slots on one side. Let U denote the tiles whose slots lie inside, and D the edges with exactly one port node inside. Odd cut cardinality makes |D| odd. If some e in D has its endpoint slots all on the same side, the central edge and port-slot edges contribute at least (1-x_e)+x_e=1. Otherwise D is contained in the nonempty original cut of U (auxiliary loops do not cross). Each original edge crossing that cut contributes at least 1/2, whether its port nodes are split or not. Bridgelessness supplies at least two such edges.

Edmonds' perfect-matching polytope theorem therefore expresses the gadget vector as a convex combination of perfect matchings. In each perfect matching, an edge either uses both incidence slots (both port nodes matched to slots) or uses neither (its port nodes matched to each other). Deleting auxiliary loops gives a distribution of admissible J, with each original edge and each individual port active with probability 1/2. Thus E[A(J)]=m and M0=max_J A(J)>=m. A degree-two tile is active with probability 1/2; a degree-three tile is active with probability 3/4, each specific pair with probability 1/4, and inactive with probability 1/4. These facts apply to literal incidences, not merely distinct neighboring tiles.

## 2. Ordinary lifts and safe boundary ports

At a two-active tile select a factor path between its two active ports. If they are adjacent, select their edge only. Otherwise there are two arcs, and a light arc contains at most one inactive internal port in its interior. In an r<=3 active tile some arc contains no inactive internal port. At r=4, if the active pair is consecutive in cyclic internal-port order, select the arc having no inactive internal port; if it is opposite in that order, both arcs contain exactly one inactive internal port. Call the latter tile crossing. These descriptions concern cyclic order of INTERNAL ports and do not assume the tile has length four.

In general, a light arc's resource is the inactive matching edge incident to its unique inactive internal port, or a distinct private resource if there is none. For rows with two light choices, each resource occurs in at most two option incidences, including the possibility of two literal incidences in a single row. Thus b rows have at least b resources, by counting their 2b incidences, and Hall's theorem assigns distinct resources. A fixed zero-internal arc requires no resource. For a specified safe port p (r<=3), both arcs in its row are light. Deleting the single option containing p leaves at least 2b-1 incidences in every b rows, still at least b resources. Conversely to force a particular light arc in a row, reserve its resource and remove the row; at most one other option incidence is lost, so Hall again applies. These are separate one-port variants.

Take no vertices at inactive tiles initially. Every selected active vertex has one selected factor neighbor and its selected active matching mate. Every interior vertex has two factor neighbors and no selected internal matching mate: resource distinctness forbids the latter. Boundary ports have no matching edge within B. Adjacent active endpoints use only their edge, so no additional edge joins the ends of a long path. This verifies induced degree two, including matching chords.

We need three local assertions for all boundary ports p:
- (R) there is an induced 2-regular set S with |S intersect I|>=m;
- (E) such a set exists avoiding p;
- (U) there is S with |S intersect I|+1[p in S]>=m+1.

The empty set is allowed. A maximum active state and ordinary lift give (R); the one-forbidden Hall variant gives (E) at safe ports. If M0>m, (R) with the maximum state already proves (U). In the tight case M0=m, every supported state has A=m. At a safe tile with a nonadjacent active pair of positive probability, force the arc through p. This covers r=3 with a boundary (among three internal ports in a cycle of length >=4 some pair is nonadjacent), and r=2 with nonadjacent internal ports. Otherwise the r=0 or r=2 tile (with adjacent internal ports) can be inactive in a supported state and is an induced cycle: a chord would require two nonadjacent internal endpoints. If the ordinary lift already selects an inactive internal port, (U) holds; if not, all internal matching mates of the inactive tile are unselected, so add its whole cycle. This proves safe (U). A single r=0 tile is handled by empty/whole-cycle witnesses directly.

## 3. New exclusion lemma at a four-port boundary tile

Let p be a boundary port on tile v of internal degree four. Number its internal ports 1,2,3,4 in cyclic order starting just after p. The gap 41 contains p. A state is GOOD if the active pair of v is not 14. For any good state, the zero-internal arc at a noncrossing v avoids p; at a crossing v exactly one of its two light arcs avoids p.

Let t2,t3,t4 count tiles of the indicated degrees. The bad pair 14 has probability at most 1/2, since port 1 has marginal 1/2. If X denotes the number of active degree-two and degree-three tiles, its mean is t2/2+3t3/4 and its absolute maximum is t2+t3. Write M for its maximum among good admissible states, not only supported ones. Good states have probability at least 1/2 and M<=t2+t3; hence
    t2/2 + 3t3/4 = E[X] <= (M+t2+t3)/2.
Consequently 2M>=t3.

Choose a good state J maximizing X. Write a2,a3 for its active optional tile counts, b2,b3 for its inactive optional tile counts. We have
    2 a2 + a3 >= b3.                                  (1)
Indeed 2(a2+a3)>=t3=a3+b3. Let B0 denote the inactive tiles. The multigraph induced by B0 in H is a forest: any cycle (including a loop or a two-edge parallel cycle) could be added to J, giving two active incidences to each of its previously inactive vertices and changing no other tile, including v. This would strictly increase X. Moreover each inactive tile is itself an induced cycle of G[B]. In the present block containing an r=4 tile, an r=2 matching loop would isolate its tile in H, and an r=3 loop would leave a unique nonloop incidence, which would be a bridge. Both are impossible.

At every active r=2 or r=3 tile, choose its zero-internal arc; at every noncrossing active r=4 tile do the same. In particular these chosen arcs avoid p. The remaining c crossing tiles each require one of their two inactive ports. If v is one of them, prescribe its option avoiding p.

Form the multigraph of crossing tiles joined by their inactive matching edges. Each crossing tile has exactly two option incidences, so its components are cycles or paths; a loop is a one-row cycle, a pair of parallel edges is a two-row cycle, and an isolated row is a path with one vertex. A path has two terminal edges leading to noncrossing tiles or to inactive tiles. A cycle can be oriented consistently, selecting one outgoing incidence at each row, and each resource is used exactly once. Choose the orientation that meets the prescribed option if the target is on this cycle (a one-row loop still has two literal incidences).

For each path we will choose the same direction along the path at every row, toward one terminal. This uses all but the opposite terminal resource, without repetition. It is enough that the terminal toward which we orient is NOT incident to an inactive tile that we select whole. We guarantee this by removing at most one inactive tile from eligibility per path:
- If the path has the prescribed row, its prescribed direction determines a terminal. Remove that terminal's tile from eligibility if it is inactive.
- Otherwise, if both terminals are at inactive tiles, remove one of those tiles (only one if they coincide). If a terminal is at a noncrossing active tile, it is already available because its inactive port is not selected.

There are at most c path components. Write z2,z3 for the distinct removed inactive tiles of each degree; then z2+z3<=c, z_i<=b_i. The remaining inactive tiles induce a forest. Take a heavier bipartition class X0 with weights r=2 or 3. It is independent, and its total weight w satisfies
    2w >= 2(b2-z2)+3(b3-z3).
Select the whole tile at each vertex of X0. Orient each path toward an available terminal (the required one for the prescribed path) and orient cycles consistently, choosing the indicated crossing arcs.

This is an actual induced 2-regular set avoiding p. The selected inactive ports at crossing tiles use distinct matching resources; none uses an edge to X0 by the terminal choice. No edge joins two tiles of X0, and the remaining noncrossing active tiles select no inactive internal ports. Whole tiles of X0 are induced cycles, as established above. Active ports and factor-path interiors retain the literal degree check of section 2. In particular no hypothetical fractional selection is used.

The selected internal count is
    2t4 + 2a2 + 2a3 + c + w.
Since m=2t4+(a2+b2)+3(a3+b3)/2, the difference between this count and m is at least
    a2 + a3/2 + c - z2 - 3z3/2
    >= a2 + a3/2 - z3/2
    >= a2 + a3/2 - b3/2 >= 0
by (1). Thus (E) is proved at every four-port boundary tile, without a rooting assumption. This weighted repair is the crucial new step; merely deleting the heavy arc from the old two-choice Hall argument would not establish (E).

## 4. New strict-gain lemma at a four-port boundary tile

Use the same notation for p and v. As before M0>m is trivial. Assume M0=m, so every state of positive balanced probability has exactly m active ports.

First suppose some tile of B has r=2 or 3. It is inactive with positive probability, and has no chord by the same connected-bridgeless argument in section 3. Take a supported state with that tile inactive and an ordinary lift. If this selects any inactive internal port, its internal count exceeds m; otherwise add that entire tile. Its matching mates are all inactive and unselected. Either way (U) holds regardless of whether p is selected.

It remains to consider a block in which every tile has r=4. Let t be their number, so m=2t and every admissible state has A=m. If any admissible state has a crossing tile, every ordinary light lift of it selects at least one additional internal port, giving (U). Hence suppose no admissible state has a crossing pair anywhere. All states then admit the zero-internal-arc lift. If some state has active pair 14 at v, that arc contains p, and gives (U).

Assume neither possibility occurs. In the balanced distribution the six pair probabilities at v satisfy the four marginal equations. Opposite complementary pairs have equal probabilities: P12=P34, P13=P24 and P14=P23. Since P13=P24=P14=0, we obtain P23=0 and P12=P34=1/2. In particular there are admissible states J12 and J34 with the respective pairs at v. Other tiles in these states use zero-internal arcs.

If one of pairs 12,34 is nonadjacent on the actual factor cycle and its complementary pair is not a matching loop, use that state's LONG arc at v, through p and the two inactive internal ports. It is an induced factor path since its endpoints are nonadjacent. The two inactive internal ports are not matching mates of each other and their matching mates are outside v and inactive: a matching edge has either both incidences active or neither. Those mates are unselected by all other zero-internal arcs. Thus this replacement is induced 2-regular, selects m+2 internal ports, and proves (U).

If neither such replacement is possible, either both pairs are matching loops, or neither is a loop and both pairs are adjacent on the factor cycle. Indeed a loop's endpoints are nonadjacent in a simple graph; exactly one loop would permit the preceding replacement with that loop as the active pair.

In the two-loop case the block has just this tile by connectedness. The gaps 12 and 34 each have at least one interior vertex, since the two matching chords are not factor edges. Select all four internal ports and the complete gaps 23 and 41, omitting the interiors of gaps 12 and 34. Each selected internal port has precisely one selected factor neighbor and its matching mate. Selected gap interiors have degree two, and p is selected. This verifies (U), including empty gaps 23 or other boundary positions in gap 41.

Finally suppose neither pair is a loop and both are adjacent. There is no matching chord at v: a loop crossing the partition 12|34 is impossible in state J12, and neither within-pair loop exists. Split v in H into two degree-two vertices carrying ports 12 and 34. If the split multigraph were connected, it would be Eulerian, with an even number m=2t of edges. Alternating red and blue along an Euler tour would give each degree-four tile two incidences of each color and each split vertex one of each color. After unsplitting, each color is an admissible state with one port from each group at v. Such pairs are 13,14,23,24; one of the two complementary colors must have a crossing pair or pair 14, contrary to our assumptions. Thus the split graph is disconnected. It has exactly two components, one for each split vertex, since unsplitting restores connectedness.

On the component with ports 12 use the restriction of J34 (so neither port there is active); on the component with ports 34 use the restriction of J12. Every other tile has two active ports and a zero-internal arc. At v all four matching edges are inactive. Select the zero-internal arcs at every other tile and the entire induced tile v. No matching mate of v is selected, because all these mates are inactive and the other arcs have zero inactive internal ports. This is induced 2-regular and has 2(t-1)+4=m+2 internal ports, as well as p. This exhausts the all-four-port case and proves (U).

## 5. Gluing and construction

Root each bridge-block tree arbitrarily. For a nonroot subtree of order N attached at port p, N is odd since its internal degree sum is 3N-1. Inductively obtain an excluded witness of order at least (N-1)/2 avoiding p and an unrestricted witness of order at least (N+1)/2. If its top block has d children of orders N_i, for each child use the excluded witness if the parent's port q_i of the bridge is selected, and the unrestricted one otherwise. No bridge then has both endpoints selected. For local set S the resulting order is at least
    |S| + sum_i ((N_i+1)/2 - 1[q_i in S])
    = N/2 - m - 1/2 + |S intersect I| + 1[p in S],
because the block has 2m+d+1 vertices. Apply (E) or (U) to obtain the two inductive witnesses. At the root the block has 2m+d vertices and (R) gives at least N/2. The induction includes leaves and disconnected G componentwise.

The gadget has linear size. Maximum-weight perfect matching, with one on each slot-port edge at an original incidence, maximizes the active count. For unsafe (E), test each of the five good pairs, forcing its original edges by removing their central edges; take a largest feasible state. For safe (E)/(U) use the single forbidden/forced Hall constructions. In the tight optional case of (U), force an auxiliary loop at the chosen optional tile. In the all-four case, testing each of the two crossing pairs at each tile, and then pair 14 at v, is polynomially many matching calls; if all fail the two supported complementary pairs and split construction above apply. A forced pair using incompatible loop incidences simply has no feasible matching. The forest coloring, path orientations, and gluing are polynomial. No sampling or explicit convex decomposition is required.

## 6. Verification and limitations

Local Lean 4.36.0-rc2, strict flags --trust=0 --error=hasSorry -DwarningAsError=true: [BoundaryFour.lean](../sims/BoundaryFour7.lean), blob 62aef25bf2e1bd9da4f691835c7996d80b84fdd9, 13 named declarations PASS, all using only standard axioms (propext, Quot.sound, Classical.choice as applicable). It formalizes pair marginal equations, the maximum-good-state averaging inequality for exact scaled masses, the weighted forest inequality, the heavier-class bound, injective path and cycle orientations, finite four-port gap degree constraints, and the strict replacement count. It does NOT formalize Edmonds, Hall, the original finite-graph definitions or the complete graph-theoretic theorem.

[Literal diagnostic](../sims/boundary_four_agent7.py), blob 7b255ae944210a92c1cc3f489a4e8d490bcc7f7b, seed 7121526, local PASS: 1,804 exact constructed/random bridgeless blocks, 7,366 admissible states, 5,131 four-port boundary witnesses of each type, 4,491 crossing rows, 195 removed and 593 added inactive tiles. U branches: 3,835 slack, 205 inactive, 1,022 crossing-or-port, 21 heavy, 47 two-loops, one disconnected split. Each witness is checked in the actual original factor-plus-matching graph. Four specially constructed regression blocks include the rare split and two-loop cases and an obstruction to the old two-active-only lifting strategy. Random cases are diagnostic, not a proof of all orders.

Original source: [Henning, Joos, Löwenstein, Sasse, Induced cycles in cubic graphs](https://arxiv.org/abs/1406.0606), Conjecture 1, section 5. The unrestricted conjecture is reported open in [arXiv:2608.17851](https://arxiv.org/abs/2608.17851). The present theorem still requires a spanning 2-factor with no tile having five or more internal matching incidences; in particular a bridgeless pentagonal factor is not covered. No novelty or internally verified original-solution claim. The next mathematical frontier is the degree-five case, where a two-active-port cap cannot maintain half marginals.

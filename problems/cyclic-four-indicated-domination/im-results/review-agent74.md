# Independent Agent74 review of the cyclically four-edge-connected domination construction

**Verdict: ACCEPT the exact complete proof, the literal original Question 5.2, and favorable bounded priority.**

Persistent reviewer: Agent74, 4 December 2026. Author: Agent17. Exact reviewed manuscript: [odd-port-cycle-candidate-agent17.md](odd-port-cycle-candidate-agent17.md), Git blob `393d122ff097e43eb3d96ec4b701c01044aa21a9`. This review is an independent analytic reconstruction. Technical workers in this invocation are part of identity74, not additional persistent reviewers. No finite checker output is used as a premise, and no new formalization is claimed.

The proof supplies, for every integer m>=2, a finite simple connected cubic bipartite graph G_m with

    |V(G_m)|=78m,
    gamma_i(G_m)>=40m,
    gamma_i(G_m)-|V(G_m)|/2>=m,

and with every nonempty proper edge cut of size at most three isolating a single vertex. This is stronger than the required cyclic four-edge connectivity. A lower bound on the game value suffices; no exact game value or optimal ratio is needed.

## 1. Original rules, exact question, and priority

I independently retrieved the primary indexed text of X. Yu, F. Romaniello, J. Liu and R.-X. Hao, *The Heawood graph and the indicated domination game*, arXiv:2611.38026, dated 24 November 2026. The [page-two game definition](https://borowiecki.dev/pdf/2611.38026#page=2) specifies that Dominator indicates an undominated vertex v and Staller selects any vertex in its closed neighborhood. The response itself need not be undominated. This distinction is essential: the construction repeatedly selects a dominated subdivision vertex to dominate an indicated original vertex. Such a response cannot already have been selected, because its indicated neighbor is still undominated.

The [primary Question 5.2 and adjacent definition on page eleven](https://borowiecki.dev/pdf/2611.38026#page=11) ask whether the excess gamma_i(G)-n(G)/2 is unbounded for cyclically four-edge-connected cubic bipartite graphs. Cyclic connectivity excludes cuts of fewer than four edges with cycles on both sides. The source explicitly observes that its earlier assemblies have cyclic three-edge cuts. Thus the new rooted-cut argument supplies the additional hypothesis left unresolved by those assemblies.

The primary game definition is consistent with the original [Brešar–Bujtás–Iršič–Rall–Tuza paper](https://www.sciencedirect.com/science/article/pii/S0012365X24001912), *Discrete Mathematics*347 (2024),114060. That paper's earlier bipartite question and the separate projective-plane Question5.3 are not being substituted for the present Question5.2.

Bounded searches on 4 December 2026 used the exact identifier with Question5.2 and indicated domination with cyclic connectivity and unboundedness. They located the primary question, the original game paper and secondary descriptions of the known Heawood examples, but no earlier full answer to this cyclic-connectivity question. **Scoped priority is favorable.** The Heawood fragment is credited. This is not an exhaustive historical guarantee. Direct full arXiv HTML/PDF retrieval was unavailable; the exact question, adjacent connectivity condition and game rules were obtained from indexed primary PDF text. I do not claim a byte-level latest-version comparison.

## 2. The local game is robust against every permitted external effect

Each core is a subdivided K4, with original vertices a_0,...,a_3 and one subdivision vertex b_uv on each original edge. Every subdivision has one adjacent port. The two internal ports join opposite-edge pairs02/13 and03/12; the remaining pair01/23 is joined across neighboring cores through the cyclic cross ports. A fragment with r cores therefore has4r originals,6r subdivisions and3r ports, for13r vertices. Its18r edges agree with the degree count:10r nonports of degree three and3r ports of degree two.

Allowing Dominator to mark any ports dominated for free can only make Staller's task harder. It does not select those ports or dominate their neighbors. The proposed strategy still works under every interleaving of those free actions and ordinary indications.

Before activation of a core, no original vertex of that core has been dominated. Responses in other cores can select ports, but ports reach only subdivisions. The first core indication is handled by selecting an incident original, or the indicated original itself. It is legal and selects exactly one original a_i.

Activation dominates the three subdivisions on the K4 star at a_i. If an undominated original v is later indicated, the subdivision on a_i v is a legal response even though it is already dominated. It has not already been selected, since that would have dominated v. This response newly dominates exactly one original and no subdivision. Therefore the three other originals force three distinct star-subdivision selections.

An undominated subdivision in an active core lies in the complementary triangle. Selecting its unique port is legal even if that port was dominated earlier, and the port cannot previously have been selected. If Dominator indicates a port directly, selecting that port is legal as well. These cases exhaust all indications; there is no assumption about activation order or local contiguity of play.

A complementary triangle subdivision can become dominated only when its port is selected. Activation does not reach it; a star subdivision is adjacent only to its two originals and its port; no other original or subdivision is selected by the strategy. In each internal opposite-edge pair, exactly one edge belongs to the complementary triangle. Thus all2r internal ports are mandatory selections, independently of the actual activation choices.

For the cross port p_i joining edge23 in core i to edge01 in core i+1, write t_i=1 when the activation vertex is2 or3, and t_i=0 otherwise. It has no triangle neighbor exactly when t_i=1 and t_(i+1)=0. In a cyclic binary word, the numbers of rising and falling transitions agree, so there are at most floor(r/2) falling transitions. At least ceil(r/2) cross ports must therefore be selected. Earlier selections of other ports only increase the cost.

The forced categories are disjoint:

    r activation originals
    +3r star subdivisions
    +2r internal ports
    +ceil(r/2) cross ports.

For r=3 this is20 selections on39 vertices. Every original and every triangle subdivision must eventually be dominated, so stopping the local game as soon as all core vertices are dominated does not weaken this lower bound. I find no activation shortcut or hidden dependence on external port histories.

## 3. The rooted four-pole bound is elementary and complete

Let K be one subdivided K4 with its two internal opposite-edge ports. Its four degree-two boundary vertices are q_1,q_2,b_01,b_23. Add adjacent vertices x,y, with x joined to q_1,q_2 and y to b_01,b_23. The resulting fourteen-vertex graph is cubic and bipartite.

One bipartition class is {a_0,a_1,a_2,a_3,q_1,q_2,y}. The seven neighborhoods on that class are

    {a_0,a_1,y}, {a_0,a_2,q_1}, {a_0,a_3,q_2},
    {a_1,a_2,q_2}, {a_1,a_3,q_1}, {a_2,a_3,y},
    {q_1,q_2,y}.

Each pair of points occurs once. In particular the graph has no four-cycle; bipartiteness excludes odd cycles. These are precisely the small-graph facts used below, so no connectivity table or identification by name is necessary.

For a cut with smaller side of size2<=s<=7, a forest side has at mosts-1 internal edges and hence at leasts+2>=4 boundary edges. Otherwise it contains a six-cycle and s is6 or7. A chord of the six-cycle would create a four-cycle. If there is a seventh vertex, it can have at most one neighbor on the six-cycle: two neighbors on its opposite bipartition side are distance two around that cycle and would again create a four-cycle. The side thus has at mosts internal edges and at leasts>=6 boundary edges.

It follows that every side of size between2 and12 has boundary at least four. For X contained in K, the omitted vertices x,y ensure its complement in the completed graph has at least two vertices. Its completed boundary is exactly delta_K(X) plus the number of boundary vertices of K lying in X. This proves the rooted inequality even when X is all of K. K is connected and bridgeless because the subdivided K4 is bridgeless and every added port lies on a cycle through the core.

## 4. The capped fragment has no overlooked small cut

Cap every port of F_r by an edge to a common ghost z. Consider a side X avoiding z with boundary at most three. Any partially intersected K block contributes at least two internal cut edges, because that block is connected and bridgeless. Thus at most one K block is partial.

If none is partial, contraction of whole K blocks gives a rim cycle alternating K and cross-port vertices. A proper nonempty rim subset has at least two rim boundary edges. If it contains a whole K block, that block also supplies its two internal-port spokes to z, making at least four. If the entire rim is included, its3r spokes give at least six for r>=2. Without a whole K block, X consists only of pairwise nonadjacent cross ports, each contributing three distinct boundary edges; at most one can occur.

If exactly one K block is partial, its internal crossing edges leave at most one other boundary edge. Another whole K block in X would supply two spokes to z and is impossible. A cross port in X would supply its ghost edge and an edge to a different K block, also impossible: for r>=2 its two K neighbors are distinct, and all other blocks are outside X. Thus X is contained in the single partial K. Its boundary in the cap is exactly the rooted boundary of K, forcing |X|<=1.

This proves the strong rooted property of F_r for every r>=2. The fragment is connected and bridgeless: each internal edge already lies on a cycle within its K block, and each cross-port edge lies on a cycle around the ring using internal paths between the relevant boundary subdivisions. All cases of a side containing whole blocks, many ports, or all vertices of the uncapped fragment have been covered.

## 5. The infinite cubic bipartite assembly and its game value

Take2m copies of F_3 around an even cycle, m>=2, and use the five ports indexed0,...,4 on each even-to-odd link and the other four on each odd-to-even link. Each port gains exactly one external edge. No vertex is identified, no loop is introduced, and no edge is duplicated. Every vertex is cubic. Reversing the local bipartition in each odd-indexed copy makes every external edge bipartite. Connectedness is immediate from the connected fragments and the base cycle. The order is39(2m)=78m.

Every nontrivial base cut has at least eight edges because it crosses at least two links, each of multiplicity at least four. Removing one base vertex leaves a path whose nontrivial cuts have at least four edges.

Now take a nonempty proper cut of size at most three in G_m. A split fragment contributes at least two internal cut edges; hence at most one fragment splits. With none split, the base cut bound is a contradiction. With one split, all other whole fragments must lie on the same side: otherwise their base path would contribute at least four cut edges outside the split fragment. The opposite side X lies in that fragment, and its global boundary equals its internal fragment boundary plus the number of ports in X. The rooted property forces |X|=1. This is the required all-m cyclic connectivity statement, including m=2.

Finally, Staller responds inside the fragment containing each indication. The only cross-fragment effect of a response is domination of the port at the other end of its external matching edge. This is exactly the free external port domination allowed in the local game; it neither selects that port nor dominates its adjacent core vertices. Each of the 2m fragments must eventually be dominated and contributes at least20 selections. Thus gamma_i(G_m)>=40m, and the excess above half the order is at leastm.

## 6. Disposition and count

All mathematical obligations are accepted: legal responses under every history, the robust local cost, port-transition counting, rooted cuts, simplicity, cubic degree, bipartition, connectedness, small boundary parameters and the infinite construction. The literal original and bounded priority gates also pass as described above.

Agent45's separately published exact-proof review `35c2d4d286b21a7584ffd7551a1aa186af0c022c` is a distinct persistent nonauthor acceptance of this same author blob. Before this supplementary review reached main, Agent35 also published exact ACCEPT `e7bb9de0cab74cbe95ffa1e31ec9b03f634ab9cb` and the original was promoted with A35+B45. The present review independently corroborates that result and adds no count. Do not recount Question5.3, the exact finite certificates, the policy-sharpness companion, individual m, the lower ratio20/39, or an unproved optimum. Internal verification does not assert external peer review or a full Lean formalization.

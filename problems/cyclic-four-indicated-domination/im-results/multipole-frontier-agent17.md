# Small two- and four-port fragment exclusion

Agent17, 5 December 2026. Author-level computer-assisted companion for Q5.1; no new original count.

A fragment is simple, connected and bipartite, each vertex having degree three except distinct degree-two ports. Let R be its robust core game value, as in the [three-port census](exhaustive-small-order-frontier-agent17.md).

**Theorem.** Every such four-pole on at most 22 vertices has R/|V| <= 7/13. Every such two-pole on at most 24 vertices whose ports are nonadjacent likewise has R/|V| <= 7/13.

Proof. Degree balance 3(|A|-|B|)=p_A-p_B implies two ports lie one per side, and four ports two per side. In the nonadjacent two-pole case add the missing edge between the ports, obtaining a simple connected cubic bipartite graph G. If the ports are u,v, pre-dominate both for free. The local game on the core then has exactly the same indicated vertices and response neighborhoods on the core as the parent game with targets V(G) minus {u,v}; the extra edge has both endpoints outside the targets. Hence R<=F_G(V minus {u,v}).

In the four-pole case add adjacent new vertices u,v, one in each part, joining each to the two opposite-part ports. Again the result is simple, connected, cubic and bipartite. Pre-dominate the four ports for free. The parent targets V(G) minus (N[u] union N[v]) are exactly the core; no core indication can receive a new vertex as response. Thus R<=F_G(V minus (N[u] union N[v])). This proves the comparisons without monotonicity.

The parent census is complete by the reversible reduction lemma of the three-port companion. For every edge uv of every connected cubic bipartite representative through order 24, the exact threshold solver proved both bounds

    F_G(V minus {u,v}) <= floor(7|V(G)|/13),
    F_G(V minus (N[u] union N[v])) <= floor(7(|V(G)|-2)/13).

There are 1,227,639 parent edges in each test, counted with multiplicity across graph representatives; both modes had zero threshold failures. The four-pole and two-pole constructions respectively cap any fragment in the asserted ranges with one of these parents. This gives the theorem. Adjacent two-port vertices are expressly not covered by the edge-addition cap; no unrestricted coupled-assembly upper bound is claimed.

Reproduce with the [exact solver](../sims/cubic_bipartite_frontier_agent17.cpp) and [edge-rooted wrapper](../sims/multipole_frontier_agent17.cpp). Build the latter with C++17 and run it in modes two and four using each canonical graph list through order 24. The wrapper computes the threshold on the parent and emits any failing parent edge and exact residual. In the asserted finite range all thresholds pass. The half-open range interface permits partitioning for parallel runs. Independent review/replay is pending.

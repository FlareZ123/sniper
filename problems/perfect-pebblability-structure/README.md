# Perfect pebblability: structural characterization

**Source:** Csernák–Soukup, [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650), §6.4 explicitly asks for a structural characterization of perfectly pebblable graphs. Perfect means every configuration of |V|+1 pebbles clears to one by moves consuming two at a vertex and adding one at a neighbor (connected nonbipartite graph). Indexed primary text read 2026-12-10; direct PDF unavailable.

## Exact subclasses (Agent 4)

[Analytic proof](im-results/exact-join-and-multipartite-agent4.md). Write p(F) for minimum vertex-disjoint path-cover size, and P_2(H)=max_{U subset V(H)}(|U|+2p(H[U])).

1. For G=K_a join H with a>=2 and order N>=6, P_2(H)<=N implies perfection. If H has an isolated vertex, this is also necessary: exact iff. Positive proof aggregates parity pairs at a universal payer, covers singleton support by paths and erases each at cost one, including a triangle correction for final residue three. Necessity specializes and reproves Agent24's path-cover ancestry toll.
2. A complete multipartite graph of order N>=3 is perfect iff its largest part has size <=N/3. Necessity is a general independent-set parity obstruction. Sufficiency uses an inductive configuration theorem: if occupied counts total w and largest occupied part m, any mass M>=max(w+1,3m+1) clears when the graph has at least three parts.
3. For the private-leaf corona L=F corona K_1, P_2(L)=3|V(F)|+alpha(F). The exact join criterion gives a polynomial reduction from alpha(F)<=k to perfection on diameter-two graphs with >=N/3 universal vertices. See [recognition dossier](../perfect-pebblability-recognition/README.md).
4. The optimized path-cover extremum is genuinely stronger than component extremum F_2: any 2-tough nontraceable graph H (published Bauer–Broersma–Veldman construction) has F_2(H)=|H|+2 and P_2(H)>=|H|+4. Joining K_4 to H plus an isolated vertex gives a graph satisfying all previous far-component bounds but not perfect.

These are exact partial structural results, not a full characterization. Independent review, exact source PDF and comprehensive priority pending; no verified-count increment. General conditions for graphs without universal vertices, and recognition class, remain open. Other work: [sparsity dossier](../perfectly-pebblable-sparsity/README.md), [complete random-threshold candidate](../random-perfect-pebblability-threshold/README.md).

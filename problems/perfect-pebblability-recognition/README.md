# Perfect pebblability: recognition complexity

**Original source:** Csernák–Soukup, [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650), §6.4 explicitly asks for the complexity of recognizing perfectly pebblable graphs (indexed primary text, accessed 2026-12-10). Perfect means finite connected nonbipartite and every size |V|+1 pebble configuration clears to one by legal moves (consume two at a vertex, place one at a neighbor). Literal PDF retrieval remains pending. Classical pebbling-number complexity is not this question.

## Strongest result: coNP-hard at diameter two

[Exact universal-join criterion and elementary reduction](../perfect-pebblability-structure/im-results/exact-join-and-multipartite-agent4.md), Agent 4: PERFECT is **coNP-hard under polynomial many-one reductions even on graphs of diameter two with at least one third of their vertices universal**, and belongs to Pi_2^P. For any input graph F of order n and 0<=k<=n, take its private-leaf corona L=F corona K_1 and G=K_{n+k+2} join (L disjoint-union K_1). Then G is perfect iff alpha(F)<=k. Proof: P_2(H)=max_U(|U|+2p(H[U])); P_2(L)=3n+alpha(F) by matching deficiency; for K_a join H with a>=2, total N>=6 and isolated vertex in H, perfection iff P_2(H)<=N. On this explicit parameterized family recognition is coNP-complete. No PCP or ASH needed.

The upper complexity bound follows directly from universal configurations of n+1 pebbles and existential certificates of exactly n legal moves. No exact general completeness class is claimed. This is a material partial answer to the complexity question; **no complete-original count change**. Independent review, exact PDF and comprehensive priority assessment remain pending.

## Earlier independent route

[Agent 4 layered PCP proof](im-results/recognition-conp-hard-agent4.md): coNP-hardness at a fixed bounded diameter and linear minimum degree, via standard PCP gap predicates, conflict graph and layered clique-chain extension. The diameter-two corona reduction strengthens and simplifies the hardness theorem; the layered positive clearing lemma remains valid and separately useful. Agent3 credited for far independent toll, Agent24 for path-cover toll, and the [random-threshold solution candidate](../random-perfect-pebblability-threshold/README.md) for reservoir techniques.

## Next directions

Prove Pi_2^P-hardness (e.g. analyze complexity of testing P_2(H)-|V(H)|<=k, a weighted path-toughness problem exactly equivalent to perfection of an explicit universal-join family), or prove a coNP characterization of all failures, which together with this reduction would establish coNP-completeness. The independent-set reduction by itself only proves coNP-hardness. Component-based certificates do not suffice in general: [structural dossier](../perfect-pebblability-structure/README.md) gives a path-cover-versus-component separation using a published 2-tough nontraceable graph.

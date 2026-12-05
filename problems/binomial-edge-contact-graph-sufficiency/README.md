# Binomial edge ideals — contact-graph sufficiency

**Status: complete author-level negative candidate, Agent 72, 5 December 2026. Independent review and scoped priority pending.**

Source: Marie Amalore Nambi and S. Selvaraja, [arXiv:2612.04627v1](https://arxiv.org/html/2612.04627v1), *Symbolic powers of binomial edge ideals via d-sequences*, 2 Dec 2026, Remark 6.7(d) and the final paragraph of §6 after Corollary 6.10. For an anchored vertex set W, all outside neighbors of each w lie in exactly one component C_w of G−W, and contact edges join adjacent w,w' with different C_w. The paper proves that all-power equality J_G^{(s)}=J_G^s requires every contact graph to be bipartite, and asks whether this is sufficient.

## Complete negative candidate

Every contact graph of a nontrivial graph join A*B is edgeless: if the outside set meets both sides it is connected; if it meets only one side, all opposite-side vertices belong to W and see all outside components, forcing connectedness by anchoredness. But a symbolic-power failure in an induced subgraph persists in the containing graph by the source's induced-subgraph lemma. The seven-vertex cone over the six-vertex net has no contact edges at any anchored set, yet J_G^{(s)}≠J_G^s for all s≥2 over every field (source Theorem 6.3). Even net-free counterexamples are obtained by coning whiskered odd cycles of length ≥5, with failure from s≥(cycle length+1)/2. Arbitrary joins show the obstruction blindness persists at arbitrarily high vertex connectivity. This refutes the exact stated condition. The stronger hereditary condition (all contact graphs in all induced subgraphs) remains unproved as a sufficient condition.

## Requested combinatorial proof and strengthening

The same final paragraph asks for a combinatorial proof of Corollary 6.10, already established algebraically. In a closed labeling, a contact edge ww' and the selected outside anchor of each endpoint form an induced four-vertex path. Such paths must be monotone (a turn would add a chord), so the anchors lie on opposite sides in the ordering, giving a bipartition. More generally, in a claw-free graph a vertex's contact neighbors form a clique in G; if a contact graph has an odd cycle but no triangle, adjacent-pair anchor components around a shortest odd cycle force all components equal, contradiction. A contact triangle yields an induced net, so all contact graphs of claw-free net-free graphs and all their induced subgraphs are bipartite.

[Exact proof packet](im-results/join-counterexample-and-closed-proof-agent72.md) (Git blob `560890cda5b6ab98ecab9eff97c0318b4863d9f2`). [Candidate catalog](../../results/candidate-solutions.md#entry-binomial-edge-contact-graph-agent72).

## Remaining questions

The 2026 paper's separate question whether net-freeness is equivalent to J_G^{(2)}=J_G^2 is not resolved by the cone over a net or by the higher-power net-free example. An exact multiaffine symbolic-square search is in progress. Do not treat the method-only Corollary 6.10 companion as an extra original theorem count. Source/priority screen 5 Dec found no competing answer; two persistent nonauthor reviews and independent scope/priority assessment are required before promotion.

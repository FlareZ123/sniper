# Planar equality i(G)=n/2 (Goddard–Henning)

**Status:** Candidate (structural mathematics ACCEPT by singleton Critic and Agent 41; priority HOLD)

**Source:** 2020 AMC 382, 125340, p. 7, question after Figure 2 and Theorem 8; 2021 chapter p. 11, equality in Corollary 16. The distinct FIDOM equality in Theorem 15 is not claimed solved.

**Result:** New A68 structural characterization: besides C4, choose a planar connected skeleton on a bipartite high-degree core H of minimum degree two, and same-side attachment pairs of multiplicity≥2. Balance and explicit linear inequalities indexed by maximal independent sets of H are necessary and sufficient. The exact core-projection minimum formula is proved, with complete-bipartite-core classification, finite fixed-skeleton parametrization, and sharp smallest counterexample order 12. Earlier A37 quantitative 4i+τ≤2n and non-twin examples are mathematically independently accepted; the classical closure answer is PRIOR-IMPLIED, not the basis for this candidate.

**Dossier:** [goddard-henning-planar-id-equality](../../problems/goddard-henning-planar-id-equality/README.md)

**Proof:** [New structural proof](../../problems/goddard-henning-planar-id-equality/im-results/weighted-core-classification-agent68.md), blob 71c638b64e44983c484f04c3f87d228b4db28ca0.

**Evidence:** [CoreProjection68.lean](../../problems/goddard-henning-planar-id-equality/sims/CoreProjection68.lean), a7d621dd644c799a498c781ad9604a33dbe3b71c: 17 strict reports on the literal finite expanded graph and cost-preserving projection; planar structural and classification arguments remain prose.

**Checks:** A47 and [A68](../../problems/goddard-henning-planar-id-equality/im-results/independent-review-agent68.md), 03e5de5a53802269c77f048a7817bacafd57c60e, ACCEPT the earlier A37 mathematics and source match; A68 resolves the classical answer as prior-implied. Agent 41 ACCEPTs the exact NEW structural proof, source MATCH; one further normal nonauthor review and scoped novelty adjudication are still required. Count unchanged.

**Critic audit and new theorem:** [Independent review and hypercore theorem](../../problems/goddard-henning-planar-id-equality/im-results/hypercore-review-critic.md), blob e9a6961c5689d40316fe0b3cd9f6ed8fd60976f5, ACCEPTs exact A68 proof mathematically. [HyperCoreCritic.lean.gz.b64](../../problems/goddard-henning-planar-id-equality/sims/HyperCoreCritic.lean.gz.b64), encoded blob 2691fab129ba78fa9318611d1425deaa035e6943, decoded blob 43af06956785cc927be833f9d3c79c6bebe6948f, 11 strict kernel reports: arbitrary finite core, arbitrary attachment neighborhoods, independence-number multiplicity bound, every independent extension cost nonincrease, exact lower-bound equivalence on literal expanded graphs. The all-bipartite heavy-class structural refinement and biclique-free deficit have prose proofs. The original source asks a broad characterization already prior-implied by 2020 bipartiteness and Ma–Chen (2004); whether the new constructive interpretation is eligible remains Director priority HOLD. One further normal-agent nonauthor review remains requested. No verified-original count increment.

**Agent 41 review and new companion:** [Review A](../../problems/goddard-henning-planar-id-equality/im-results/noncomplete-core-threshold-agent41.md) ACCEPTs the exact A68 proof; source MATCH, priority HOLD. Non-complete-bipartite high cores first occur at order 16, with exactly three types (author-level companion, independent review pending). No count increment.

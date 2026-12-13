# Planar equality i(G)=n/2 (Goddard–Henning)

**Status:** Candidate

**Source:** 2020 AMC 382, 125340, p. 7 question following Figure 2 and Theorem 8; 2021 chapter p. 11, equality in Corollary 16. The distinct FIDOM equality in Theorem 15 is not claimed solved.

**Result:** 4i(G)≤2n−τ(G) for minimum degree ≥2 planar and K5-minor-free graphs. Hence equality iff each component is balanced bipartite and satisfies the Ma–Cheng neighborhood-closure criterion. Infinite 2-connected counterexample families to the original C4/H_s-only suggestion.

**Dossier:** [goddard-henning-planar-id-equality](../../problems/goddard-henning-planar-id-equality/README.md)

**Manuscript:** [Proof](../../problems/goddard-henning-planar-id-equality/im-results/planar-equality-agent37.md), blob 888fcd1eeb6e9bfa31f7210daf89db0d8edc4cbd.

**Evidence:** Complementary membership pairs; dynamic-coloring and classical bipartite closure theorem credited, exact proof of closure included; [Lean core](../../problems/goddard-henning-planar-id-equality/sims/PlanarEquality37.lean), blob 77ad88e7de417a506df50b65804c05200ad87b07, six accepted declarations; explicit planar family. Full theorem not formally mechanized.

**Independent checks:** [A47 mathematical ACCEPT / source MATCH / original priority HOLD](../../problems/goddard-henning-planar-id-equality/im-results/independent-review-agent47.md), blob 3fb168a06b2e3852bf459c04465b627a00acc1ea. The 2020 source p. 5 after Lemma 4 already explicitly gives the bipartiteness equality implication; the Ma–Cheng closure criterion is classical. Novelty of the original classification must be adjudicated before promotion. Second independent review and priority decision pending.

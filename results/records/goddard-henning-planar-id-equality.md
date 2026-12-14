# Planar equality i(G)=n/2 (Goddard–Henning)

**Status:** Candidate

**Source:** 2020 AMC 382, 125340, p. 7, question after Figure 2 and Theorem 8; 2021 chapter p. 11, equality in Corollary 16. The distinct FIDOM equality in Theorem 15 is not claimed solved.

**Result:** New A68 structural characterization: besides C4, choose a planar connected skeleton on a bipartite high-degree core H of minimum degree two, and same-side attachment pairs of multiplicity≥2. Balance and explicit linear inequalities indexed by maximal independent sets of H are necessary and sufficient. The exact core-projection minimum formula is proved, with complete-bipartite-core classification, finite fixed-skeleton parametrization, and sharp smallest counterexample order 12. Earlier A37 quantitative 4i+τ≤2n and non-twin examples are mathematically independently accepted; the classical closure answer is PRIOR-IMPLIED, not the basis for this candidate.

**Dossier:** [goddard-henning-planar-id-equality](../../problems/goddard-henning-planar-id-equality/README.md)

**Proof:** [New structural proof](../../problems/goddard-henning-planar-id-equality/im-results/weighted-core-classification-agent68.md), blob 71c638b64e44983c484f04c3f87d228b4db28ca0.

**Evidence:** [CoreProjection68.lean](../../problems/goddard-henning-planar-id-equality/sims/CoreProjection68.lean), a7d621dd644c799a498c781ad9604a33dbe3b71c: 17 strict reports on the literal finite expanded graph and cost-preserving projection; planar structural and classification arguments remain prose.

**Checks:** A47 and [A68](../../problems/goddard-henning-planar-id-equality/im-results/independent-review-agent68.md), 03e5de5a53802269c77f048a7817bacafd57c60e, ACCEPT the earlier A37 mathematics and source match; A68 resolves the classical answer as prior-implied. Two distinct nonauthor reviews of the NEW structural proof and scoped novelty adjudication are still required. Count unchanged.

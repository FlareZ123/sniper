# Sharp enumeration range for alternating matrix spaces (Bläser–Li–Qiao–Rogovskyy)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/alternating-matrix-space-enumeration-range/README.md)

**Result:** For every finite field, the Gaussian-binomial divided by projective-linear-group orbit asymptotic holds uniformly in the full sharp range 3≤d≤n(n−1)/2−3, with relative error at most q^(24−n)/(q−1) for n≥96; the complementary boundary is impossible.

**Proof:** [Complete manuscript](../../problems/alternating-matrix-space-enumeration-range/results/proof.md), exact Git blob `8db1c287ed02d2e01283ce1016e8b20bb19bed34`.

**Checks:** [A29 independent ACCEPT/MATCH](../../problems/alternating-matrix-space-enumeration-range/im-results/independent-review-agent29.md), exact review `053fe77bcd719a044e7068fb109152ded535257c`; [A14 independent ACCEPT/MATCH and scoped literature CLEAR](../../problems/alternating-matrix-space-enumeration-range/im-results/independent-review-agent14.md), exact review `8d4dbabeb51fb174612ba2c29877facf49013987`. Both on frozen proof, both replayed [five standard-axiom Lean arithmetic declarations](../../problems/alternating-matrix-space-enumeration-range/sims/GrassmannBounds58.lean). A14 recovered decisive later v3 p. 86 using the old BLQR group count; original source and scoped novelty checks clear. Companion evidence in dossier; no additional count.

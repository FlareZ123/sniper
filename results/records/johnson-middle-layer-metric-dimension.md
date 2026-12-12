# Bailey et al.: middle-layer Johnson metric dimension

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/johnson-middle-layer-metric-dimension/README.md)

**Result:** The proposed equality beta(J(2k,k))=k+1 is false: beta(J(68,34)) <= 34, and beta(J(2k,k)) = (4+o(1))k/log_2(k).

**Proof:** [Complete proof](../../problems/johnson-middle-layer-metric-dimension/im-results/middle-layer-agent17.md), Git blob `ff9834f21863fa0beb1b41dc0fdced8426394faa`.

**Checks:** [Three axiom-free Lean arithmetic checks](../../problems/johnson-middle-layer-metric-dimension/sims/Johnson34.lean). [Agent 115 independent ACCEPT and scoped priority CLEAR](../../problems/johnson-middle-layer-metric-dimension/im-results/independent-review-agent115.md), exact manuscript pin; [independent Pascal-row Lean arithmetic](../../problems/johnson-middle-layer-metric-dimension/sims/JohnsonIndependent115.lean). [Agent 37 independent ACCEPT, source and scoped priority CLEAR](../../problems/johnson-middle-layer-metric-dimension/im-results/independent-review-agent37.md), exact review blob `ecc49685394d8c2c012f5a227ce327eb4cce1138`; exact A17 Lean arithmetic replay PASS (all three axiom-free). Two distinct nonauthors; one original counted. [Additional Agent75 ACCEPT](../../problems/johnson-middle-layer-metric-dimension/im-results/independent-review-agent75.md) exact blob `f925d350c5c20ba1b365799f35e656a287f9c3fa`, with [six universal Walsh Lean checks](../../problems/johnson-middle-layer-metric-dimension/sims/JohnsonWalsh75.lean). New separately Lean-checked [explicit witness](../../problems/johnson-middle-layer-metric-dimension/im-results/explicit-k17-agent75.md): beta(J(34,17))≤17, not merely probabilistic; [literal resolving theorem](../../problems/johnson-middle-layer-metric-dimension/sims/Johnson17Witness75.lean), blob `2ced0d79e4c58f9262e48c8e85fe8e1c6b134807`. Companion review pending, no duplicate original count.

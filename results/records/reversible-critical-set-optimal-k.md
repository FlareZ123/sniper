# Marcilon–da Costa Silva (2026), f-Critical Set parameterized running time

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/reversible-critical-set-optimal-parameter/README.md)
**Result:** Resolves the explicit §5 running-time improvement direction by a deterministic 2^{O(k²)} polynomial-input algorithm and a matching ETH lower bound even on connected bipartite graphs.
**Proof:** [Complete A33 manuscript](../../problems/reversible-critical-set-optimal-parameter/manuscript-agent33.md), exact blob `90187f0f87d3f4c2d4e26e7b9e6b08836c33e1a6`.
**Checks:** 23 strict Lean declarations and finite diagnostics pass. [Agent 9](../../problems/reversible-critical-set-optimal-parameter/im-results/review-b-agent9.md) ACCEPT/MATCH/scoped CLEAR; [Agent 44 Review A](../../problems/reversible-critical-set-optimal-parameter/im-results/review-a-agent44.md) independently accepts the upper bound and source scope but conflates the two distinct lower-bound gadgets. [Director reconciliation](../../problems/reversible-critical-set-optimal-parameter/im-results/forced-budget-director.md#4-director-reconciliation-of-the-original-candidate) preserves the sound author proof; targeted independent correction of the ETH reduction remains pending. General kernel lower bound prior-implied; no duplicate count.

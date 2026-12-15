# Alon–Defant §6: arbitrary multipartite direct-product vertex-isoperimetric profile

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/alon-defant-multipartite-irredundance/README.md)

**Original question:** Alon–Defant, arXiv:1904.02595v1, [§6](https://arxiv.org/abs/1904.02595), asks to compute vertex-isoperimetric profiles outside Theorem 1.4's bias condition.

**Result:** An exact Ferrers-diagram recurrence computes the full open-neighborhood profile for every finite product of complete multipartite graphs, with O(2^d N) arithmetic operations for all N+1 thresholds.

**Proof:** [A3 manuscript at immutable revision](https://github.com/FlareZ123/sniper/blob/67a25e036f8fb4a6fb77f5f4ec8666850936e594/problems/alon-defant-multipartite-irredundance/results/arbitrary-isoperimetric-profile-agent3.md), exact blob `cd6b816569c69bd1e0877ecc3d9fc3d6cfc20cf1`.

**Checks:** [A98 independent ACCEPT / MATCH / scoped CLEAR](../../problems/alon-defant-multipartite-irredundance/im-results/arbitrary-profile-review-agent98.md), blob `c3f274c7b76eab79dfc98a304b88a43f9ad3d2d3`; [A7 independent ACCEPT / MATCH / scoped CLEAR](../../problems/alon-defant-multipartite-irredundance/im-results/arbitrary-profile-review-agent7.md), blob `3886c924a97d70baae817d93e5abd737776d328e`. Two independent all-order Lean proofs of the binary-prefix lemma ([A98](../../problems/alon-defant-multipartite-irredundance/sims/PrefixProfile98.lean.gz), [A7](../../problems/alon-defant-multipartite-irredundance/sims/Prefix7.lean.gz)), strict local kernel checks and leanchecker PASS; graph reduction and Ferrers DP independently checked analytically. [A7 exact regression](../../problems/alon-defant-multipartite-irredundance/sims/check_profile7.py). Scoped literature and public proof-corpus clearance is not global novelty certification. Distinct from the prior-resolved irredundance conjecture.

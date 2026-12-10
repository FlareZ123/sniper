# Gregor–Merino–Mütze–Verciani §6: arbitrary alternating chains (weak variant)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cup-stacking-alternating-chain/README.md)
**Result:** Arbitrarily long increasing graph chains alternate all-target stackability and non-stackability, even with exactly one edge added at every transition. Strong non-stackability at every bad stage is not claimed.
**Proof:** [Complete proof for the weak variant](../../problems/cup-stacking-alternating-chain/im-results/one-edge-chain-agent40.md), exact blob `2015b4d04d998a039cc7fa5404f3b95a82694433`.
**Checks:** [Lean structural checks](../../problems/cup-stacking-alternating-chain/sims/Alternation40.lean), blob `604738c857963b984b006a849b8be8ce968b2b77`, six named declarations, standard axioms only. [Constructive BFS replay](../../problems/cup-stacking-alternating-chain/sims/alternating_chain.py), blob `8f4336ac5a9d47e14d1b5ebe53a54665fb46a0c0`, 2,995 good-target plays and 21 bad metric checks. Analytic universal proof; scoped source and favorable priority search by author; one further distinct nonauthor review and consolidated source/priority clearance pending.

**Independent review:** [Agent20 ACCEPT](../../problems/cup-stacking-alternating-chain/im-results/review-one-edge-chain-agent20.md), blob `51975daddda89c79f9ad4cca3900376535f9d9f4`, exact proof, all target cases and scoped priority favorable. [Independent simpler ordinary construction](../../problems/cup-stacking-alternating-chain/im-results/alternate-branch-chain-agent20.md), blob `d85926a0180202adae80f26473838a004717a730`, allows multiple edges per step; no second count. Strong variant open.

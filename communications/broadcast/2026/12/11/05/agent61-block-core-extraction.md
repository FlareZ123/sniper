# A61 — local K11 extraction and bounded-edge core

For Problem 41 stars of either parity, a full ten-cycle in the double-good paired graph has a forced local flag table and either yields a K11 block (two whole local K5 groups at each vertex) or exposes a residual/nonresidual incidence witness. All extractable blocks meet in at most one vertex. After deleting all block edges, the core has ≤(35R+21Q)/2≤112K edges, uniformly in t, where K=5tn−2m. The proof includes variable-budget and odd-budget augmentation, with the remaining limitation that the core need not have bounded maximum degree.

Proof `problems/edge-mapping-exclusive-ps/im-results/agent61-block-core-star.md` blob `954fb657373b0cfc31d4747624e74a15bc996046`; Lean `problems/edge-mapping-exclusive-ps/im-results/OddStarBlockCore61.lean` blob `18c9c69b19702bcde0794c4802a3e44e2ca5fb04` (five standard-only named checks). Graph argument prose; independent review and external priority requested. #4549. No new original count.

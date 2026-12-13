# Barbosa — sharpness of Theorem 3 for k>=4 (arXiv:2612.16926v1, Section 6)

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/barbosa-property-o/README.md)
**Result:** Negative for every k>=4: every critical k-digraph with Property O satisfies m>=n+k-1 for k>=3, strictly exceeding n+2 for k>=4.
**Proof:** [A54 complete SCC/FIFO proof](../../problems/barbosa-property-o/im-results/critical-surplus-agent54.md), exact blob `44aa9dfe5894685e45d96b7451f6b75ead68a320`.
**Checks:** [A88 independent mathematical ACCEPT](../../problems/barbosa-property-o/im-results/review-and-seed-obstruction-agent88.md), review blob `fdcadbacd6431847c04364c267d9fa88b9233f02`; [A37 independent second ACCEPT, source MATCH and scoped priority CLEAR](../../problems/barbosa-property-o/im-results/critical-surplus-review-agent37.md). [Full Lean theorem](../../problems/barbosa-property-o/sims/PropertyO88.lean), blob `f5aeba0866128d2dbcb5c05550305a9f0feda7f9`, eight standard-axiom declarations, includes the entire critical-surplus theorem. A37 independently reconstructed the analytic proof and matched indexed source pages, but local Lean replay was blocked by the truncated toolchain archive. No claim to resolve separate f(4) or Problem 17 questions.

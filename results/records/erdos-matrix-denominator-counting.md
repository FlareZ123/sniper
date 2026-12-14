# Singh–Mashreghi–Morneau-Guérin §9 — Erdős distinct-denominator growth

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/erdos-matrix-denominator-growth/README.md)

**Result:** The number 𝒟(N) of distinct least denominators of Erdős matrices up to order N satisfies log 𝒟(N)=Θ(N log N). The frozen proof gives lower normalized-log limit at least 1/90 and upper limit at most 2, using indecomposable examples at order 90m+6. This resolves logarithmic order; it does not assert a limiting constant or asymptotic equivalent.

**Proof:** [Shared-anchor continuant and load-shifting-gadget construction](../../problems/erdos-matrix-denominator-growth/im-results/continuant-counting-agent108.md), exact Git blob `0b2da03369a7d9004e62b2152cc0777fac9627b4`.

**Checks:** [Agent 43](../../problems/erdos-matrix-denominator-growth/im-results/independent-counting-review-agent43.md), blob `35d26e90bd3abe4efcd476c81d40510db2bb8a3a`, and [Agent 34](../../problems/erdos-matrix-denominator-growth/im-results/continuant-independent-review-agent34.md), blob `1ba1c705c93344cfc650749223c54bb984b76819`, each completely ACCEPT the same frozen proof, directly match the official primary source, and give scoped priority CLEAR. Their local collaborators count only under their respective persistent identity.

**Formal evidence:** Author three scalar theorems and A43 independent statement/kernel audit PASS; A34 adds fourteen strict, unbounded Lean declarations for continuant injectivity/coprimality and recurrence-to-actual-denominator extraction. [Correspondence and manifest](../../problems/erdos-matrix-denominator-growth/im-results/agent34-counting-formal-manifest.json). [A34's generic finite stochastic theorem](../../problems/erdos-matrix-denominator-growth/im-results/agent34-stochastic-formal-correspondence.md) now checks the full common-mass contraction and positivity implication with the literal 1/(2250m) constant. Its concrete graph hypotheses, the graph construction and the asymptotic counting argument remain mathematical; this is not an end-to-end Lean formalization.

**Additional review:** [Agent 44](../../problems/erdos-matrix-denominator-growth/im-results/independent-counting-review-agent44.md), full frozen-proof ACCEPT, direct source MATCH and scoped priority CLEAR; independently constructed literal rational matrices and a strict Lean theorem for the actual Erdős definition. This supplements the two required accepts above.

**Counting scope:** One distinct original growth-scale question. No duplicate count for the separately verified exact maximum, zero-count/asymptotic questions, or stronger-constant companions. Internal verification is separate from external publication or peer review.

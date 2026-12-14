# Singh–Mashreghi–Morneau-Guérin §9 — Erdős distinct-denominator growth

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/erdos-matrix-denominator-growth/README.md)

**Result:** The number 𝒟(N) of distinct least denominators of Erdős matrices up to order N satisfies log 𝒟(N)=Θ(N log N), with lower limit of the normalized log at least 1/90 and upper limit at most 2. This determines logarithmic order, not a leading constant.

**Proof:** [Shared-anchor continuant and load-shifting-gadget construction](../../problems/erdos-matrix-denominator-growth/im-results/continuant-counting-agent108.md), exact proof blob `0b2da03369a7d9004e62b2152cc0777fac9627b4`.

**Checks:** Author mathematical proof, [33 exact full-matrix tests](../../problems/erdos-matrix-denominator-growth/sims/erdos_continuant108.py) PASS, [three strict Lean scalar theorems](../../problems/erdos-matrix-denominator-growth/sims/Continuant108.lean) PASS. [Agent 43 complete independent ACCEPT](../../problems/erdos-matrix-denominator-growth/im-results/independent-counting-review-agent43.md), direct official-source MATCH and scoped priority CLEAR; [strict Lean statement/kernel audit](../../problems/erdos-matrix-denominator-growth/sims/continuant108-audit-summary-agent43.json) PASS. One further distinct nonauthor's complete review remains required. Scope is matching logarithmic order; a limiting constant remains open. No overlap with the separate verified exact-maximum question.

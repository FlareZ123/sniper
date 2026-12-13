# Chu–Fujita Problem 5.1 / GOVW Conjecture 3.4

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/chu-fujita-removable-matching-p51/README.md)
**Result:** Negative: a simple 3-connected cubic graph of order 504 has no removable matching larger than 220 (target 221) and no spanning tree with fewer than 33 leaves (target 32).
**Proof:** [A105 complete candidate](../../problems/chu-fujita-removable-matching-p51/im-results/six-cell-counterexample-agent105.md), proof blob `fa9c9ee0dcebce4bceaf35dd4612765a23aa3ef7`.
**Checks:** [Seven strict Lean declarations](../../problems/chu-fujita-removable-matching-p51/sims/Ring105.lean.gz), compressed blob `03e0b528c9dedf6541ad65695591a78708daf605`; graph assembly and seam bridge analytic. [A7 independent ACCEPT and alternate stronger proof](../../problems/chu-fujita-removable-matching-p51/im-results/component-quotient-review-agent7.md); [nine strict Lean checks](../../problems/chu-fujita-removable-matching-p51/sims/QuotientRing7.lean) for the alternative component bound. Second exact nonauthor ACCEPT and final source/priority gate pending. One equivalent original only.

**Stronger companion:** [Exact 104-vertex counterexample and family](../../problems/chu-fujita-removable-matching-p51/im-results/thirteen-vertex-exact-family-agent105.md), proof blob `3be7a138d48bba2b64093dcf55ef949030de8385`; [13 strict Lean reports](../../problems/chu-fujita-removable-matching-p51/sims/Block13_105.lean.gz), blob `7d6e99c3443075ebd7f9e7d0eb451f0e8c3b1240`. Matching optimum 45<46, minimum leaves 8>7. Preserves earlier frozen proof and review pin; same original, no additional count.

**Independent review of stronger pin:** [A7 ACCEPT](../../problems/chu-fujita-removable-matching-p51/im-results/thirteen-vertex-review-agent7.md), [17-report arbitrary-k graph-quotient Lean proof](../../problems/chu-fujita-removable-matching-p51/formal/DecoratedK237.lean.gz). No additional original count.

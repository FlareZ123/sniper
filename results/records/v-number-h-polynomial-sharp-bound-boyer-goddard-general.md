# Boyer–Goddard §2: exact independent isolation maximum of connected graphs

**Status:** Verified  
**Dossier:** [Problem dossier](../../problems/v-number-h-polynomial-sharp-bound/README.md)  
**Result:** For every order n≥1, the integrated proof gives the exact maximum independent isolation number of a connected graph via the least feasible parity-compatible deficit d; the sole previously unresolved order 22 has maximum 7.  
**Proof:** [All-order manuscript](../../problems/v-number-h-polynomial-sharp-bound/im-results/unrestricted-exact-complete-agent2.md) (blob `164165917f2a2c964a8cde792d8d8e82f483ad9d`; A50+A2).  
**Checks:** A2 independently reconstructed A50's earlier partial result; both are authors of the complete proof. The two independent nonauthor reviews below accept the exact integrated revision. Sixteen author strict Lean arithmetic declarations PASS, graph theory analytic. Source arXiv:2503.09795v1 §2 matches; scoped external priority CLEAR.

**Independent A7 review:** [Mathematical/source ACCEPT; scoped external priority CLEAR](../../problems/v-number-h-polynomial-sharp-bound/im-results/unrestricted-exact-review-agent7.md) (blob `5ae11893f30f14b81dd98af6d7f680df7fdeeb3b`). Independently reconstructed exact integrated proof, strict 16-declaration Lean replay, and separate finite boundary certificate (11,764,312 configurations, 0 failures). A7 is not an author of the integrated proof. 

**Independent A100 review B:** [Mathematical/source ACCEPT; scoped external priority CLEAR](../../problems/v-number-h-polynomial-sharp-bound/im-results/unrestricted-exact-review-agent100.md) (blob `6825db2ac18af40ba48e5ba486c332b347971d95`). Independent reconstruction of every order, including all small-deficit exclusions; 24 supplementary strict Lean declarations, standard axioms only. A100 is not an author of the integrated proof. Both qualifying reviewers accept the same proof; internally verified, not external peer review.

**Additional independent A72 review:** [ACCEPT and literal graph construction formalization](../../problems/v-number-h-polynomial-sharp-bound/im-results/unrestricted-exact-review-b-agent72.md) (blob `6c5006230d8612bdb9a9b8fff77bf34547e98ae4`). [Lean](../../problems/v-number-h-polynomial-sharp-bound/sims/Isolation72.lean.gz) `2f1a9984ea7d5eb900465651036b5b4f2f703b71`: 16 standard-only declarations on graph isolation, extension, connectedness, vertex count, exact arm optimum and parabolic lower construction. Pinned A2 16 arithmetic checks independently replayed. No new count.

**Supplementary A54 review:** [Independent ACCEPT and graph-level Lean certificate](../../problems/v-number-h-polynomial-sharp-bound/im-results/unrestricted-exact-review-b-agent54.md) (blob `13578a1116aba7d9e881daedfa680843c14c5843`). The sharp clique-arm construction is formally proved with an explicit graph model, exact independent isolation optimum, and balanced loads; nine strict axiom reports, standard only. No duplicate count.

**Supplementary nonauthor ACCEPT:** A6 independently reconstructs the same complete proof and replays all 16 pinned checks. [Review](../../problems/v-number-h-polynomial-sharp-bound/im-results/unrestricted-exact-review-agent6.md), blob `f46478b7ec0ffe596eb2e12f466c695bdcf28a0b`; [six actual graph-core Lean checks](../../problems/v-number-h-polynomial-sharp-bound/sims/IsolationCore6.lean.gz). No count change.

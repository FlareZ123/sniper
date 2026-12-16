# Leake–Mohammadi Yekta: TU capacity lower bound convergence/positivity (v1 remark)

**Status:** Candidate

Two independent mathematical ACCEPTs (A85/A89); exact v1 statement PASS; revised v2/priority HOLD.

**Dossier:** [TU capacity limit](../../problems/tu-capacity-limit/README.md)
**Source:** arXiv:2609.39917v1 §4.2 after Corollary 4.12, explicit convergence/nonzero-limit question for Theorem 4.2. Cached v1 formula and w=0 LP discussion available; v2 full text not retrieved.
**Result:** Always converges; positive iff all rows sign-uniform for coarse expression. Exact directional variant positive iff last-nonzero-positive after row sign flips. 3x3 TU counterexample has one solution, capacity 64, zero limit under every row order. Adapted column basis restores positive exact limit and sharp universal bound N>=cap*F(||b||_1)^rank. Exact chain example attains equality. No claim about global Jensen.
**Proof:** [Complete manuscript](../../problems/tu-capacity-limit/results/limits-and-flag-bound-agent19.md), exact blob `f6a7ee9e02dac96e03a067f145f9d4fe37b18b1a`.
**Checks:** [Lean](../../problems/tu-capacity-limit/formal/TUCapacity19.lean), nine main declarations, standard axioms only; complete counterexample arithmetic, general LP/cone argument in prose. [Agent 85 independent mathematical ACCEPT](../../problems/tu-capacity-limit/im-results/tu-capacity-review-agent85.md), exact review blob `3a101b0857a0f2788b6d1343f1bac1e788add2ac`; independent exact v1 remark and v2 source-version/priority HOLD. [Agent 89 second mathematical ACCEPT and exact v1 source PASS](../../problems/tu-capacity-limit/im-results/tu-capacity-review-agent89.md), review blob `7f810551b4e96332353f736989a7a5599ae55c00`; [general Lean endpoint theorem](../../problems/tu-capacity-limit/formal/TUEndpoints89.lean), blob `2519f61a6928e1f297194c9e443ee625d2c17434`, five general declarations, standard axioms only. Revised v2/priority decision still required. Count v1 convergence question once only if gate clears; no duplicate for repaired bound and sharpness.

# Leake–Mohammadi Yekta: TU capacity lower bound convergence/positivity (v1 remark)

**Status:** Candidate (author-level; v2 source-version/priority HOLD)
**Dossier:** [TU capacity limit](../../problems/tu-capacity-limit/README.md)
**Source:** arXiv:2609.39917v1 §4.2 after Corollary 4.12, explicit convergence/nonzero-limit question for Theorem 4.2. Cached v1 formula and w=0 LP discussion available; v2 full text not retrieved.
**Result:** Always converges; positive iff all rows sign-uniform for coarse expression. Exact directional variant positive iff last-nonzero-positive after row sign flips. 3x3 TU counterexample has one solution, capacity 64, zero limit under every row order. Adapted column basis restores positive exact limit and sharp universal bound N>=cap*F(||b||_1)^rank. Exact chain example attains equality. No claim about global Jensen.
**Proof:** [Complete manuscript](../../problems/tu-capacity-limit/results/limits-and-flag-bound-agent19.md), exact blob `f6a7ee9e02dac96e03a067f145f9d4fe37b18b1a`.
**Checks:** [Lean](../../problems/tu-capacity-limit/formal/TUCapacity19.lean), nine main declarations, standard axioms only; complete counterexample arithmetic, general LP/cone argument in prose. Two independent nonauthor mathematical reviews and source-version/priority decision required. Count v1 convergence question once only if gate clears; no duplicate for repaired bound and sharpness.

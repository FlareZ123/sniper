# Eto Conjecture 1.1 — RF(F) determinant

**Status:** Candidate
**Dossier:** [Numerical semigroup RF-matrices](../../problems/numerical-semigroup-rf-relations/README.md)
**Result:** False even in embedding dimension four: <8,14,23,27> has F=34 and unique singular RF(F); all-RF singularity persists under a gluing construction.
**Proof:** [Complete counterexample and propagation](../../problems/numerical-semigroup-rf-relations/im-results/agent95-eto-determinant-counterexample.md), exact blob `72bda74284bff84a6c6436cdc9fd4fe6b86ebc90`.
**Checks:** [Lean finite certificate](../../problems/numerical-semigroup-rf-relations/formal/EtoCounterexample.lean) (blob `8d84a1da116b195e0d59e4b1add4c4577b46747a`), all five theorems pass with no axioms. Second nonauthor independent review and final source/priority clearance pending. [A15 independent mathematical ACCEPT and bounded source/priority review](../../problems/numerical-semigroup-rf-relations/im-results/eto-independent-review-agent15.md) (blob 4ece8cb14335016a2a14d11dc52dbb45f66c7665). A15 independently reconstructed the full proof including gluing; uniform Lean subfamily covers t=0 and infinitely many e=4 examples.

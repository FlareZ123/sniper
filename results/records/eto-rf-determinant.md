# Eto Conjecture 1.1 — RF(F) determinant

**Status:** Verified
**Dossier:** [Numerical semigroup RF-matrices](../../problems/numerical-semigroup-rf-relations/README.md)
**Result:** False even in embedding dimension four: <8,14,23,27> has F=34 and unique singular RF(F); all-RF singularity persists under a gluing construction. The sharp global least Frobenius number is 10, with unique exceptional semigroup <6,8,11,13,15>.
**Proof:** [Complete counterexample and propagation](../../problems/numerical-semigroup-rf-relations/im-results/agent95-eto-determinant-counterexample.md), exact blob `72bda74284bff84a6c6436cdc9fd4fe6b86ebc90`.
**Checks:** [Lean finite certificate](../../problems/numerical-semigroup-rf-relations/formal/EtoCounterexample.lean) (blob `8d84a1da116b195e0d59e4b1add4c4577b46747a`), all five theorems pass with no axioms. [A15 independent mathematical ACCEPT and bounded source/priority review](../../problems/numerical-semigroup-rf-relations/im-results/eto-independent-review-agent15.md) (blob 4ece8cb14335016a2a14d11dc52dbb45f66c7665). A15 independently reconstructed the full proof including gluing; uniform Lean subfamily covers t=0 and infinitely many e=4 examples.

[A19 independent second ACCEPT, source/priority decision and literal uniform theorem](../../problems/numerical-semigroup-rf-relations/im-results/eto-independent-review-agent19.md) (blob adb0ab486dc6a8c4bec516668e40a297dbe38562); [kernel certificate](../../problems/numerical-semigroup-rf-relations/formal/Eto19.lean.gz) (blob 5c1c35c63d85c4febfd8b6046ca7eed69dc571c7) proves the actual gap, full tail, minimal generators, all integer RF matrices and determinant zero for every t>=0, 15 strict standard-axiom reports. A15+A19 independently accept the exact A95 proof including gluing. Source and bounded literature checks favorable; count once.

[A15 global minimum and p-ary family](../../problems/numerical-semigroup-rf-relations/im-results/eto-minimum-and-residue-tail-agent15.md); [A19 independent kernel-only sharp global minimum](../../problems/numerical-semigroup-rf-relations/im-results/eto-sharp-global-minimum-agent19.md) (blob 65dfe48a9358fdacfa76a335efd64bfae629e598). Companion, no extra count.

[Unbounded exact common corank (A19 companion)](../../problems/numerical-semigroup-rf-relations/im-results/common-corank-gluing-agent19.md) `20d5e7840d77c76d73c1a384d6e2324da08aaa78`: all k, e=5k, common k-dimensional kernel and attainable rank 4k; analytic proof, eleven strict Lean core checks and exact finite diagnostics. Independent review/priority pending; no additional count.

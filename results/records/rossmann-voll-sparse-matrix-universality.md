# Rossmann–Voll §1.1 — sparse matrix universality

**Status:** Candidate

**Dossier:** [rossmann-voll-sparse-matrix-universality](../../problems/rossmann-voll-sparse-matrix-universality/README.md)

**Result:** Affirmative for ordinary and antisymmetric invertible sparse matrices, with the exact Belkale–Brosnan coefficient ring; already max support degree three and arbitrarily large girth suffice, in all characteristics for the alternating formulation. Degree two is polynomially countable.

**Proof:** [A28 complete manuscript](../../problems/rossmann-voll-sparse-matrix-universality/im-results/sparse-universality-agent28.md), exact blob `2583e4bc983cb8b051835db6ef533c711345501f`.

**Checks:** Source §1.1 and BB §0.2 localization checked against author texts; scoped priority search favorable, independent source/literature decision pending. [Lean 4.36.0-rc2 projective arithmetic certificate](../../problems/rossmann-voll-sparse-matrix-universality/sims/SparseUniversality28.lean.gz), exact archive `933a3eee61f0cf21f1d68df9afc8cfc85ec21224`: frame, two-way actual determinant incidence arithmetic, arbitrary expression correctness and equation vanishing passed, standard axioms only. Full point-count reductions are mathematical proofs; two independent nonauthor reviews pending.

**Companion:** [Sharp kernel-moment universality and explicit all-girth obstructions](../../problems/rossmann-voll-sparse-matrix-universality/im-results/kernel-moments-fano-agent28.md) (`98b5980b86c4f87d7e9ad0312708d71df727d845`), including exact rank polynomial computation, full binary census and strict Lean auxiliary checks. Not an additional original question.
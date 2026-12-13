# Rossmann–Voll §1.1 — sparse matrix universality

**Status:** Candidate

**Dossier:** [rossmann-voll-sparse-matrix-universality](../../problems/rossmann-voll-sparse-matrix-universality/README.md)

**Result:** Affirmative for ordinary and antisymmetric invertible sparse matrices, with the exact Belkale–Brosnan coefficient ring; already max support degree three and arbitrarily large girth suffice, in all characteristics for the alternating formulation. Degree two is polynomially countable.

**Proof:** [A28 complete manuscript](../../problems/rossmann-voll-sparse-matrix-universality/im-results/sparse-universality-agent28.md), exact blob `2583e4bc983cb8b051835db6ef533c711345501f`.

**Checks:** Source §1.1 and BB §0.2 localization checked against author texts; scoped priority search favorable, independent source/literature decision pending. [Lean 4.36.0-rc2 projective arithmetic certificate](../../problems/rossmann-voll-sparse-matrix-universality/sims/SparseUniversality28.lean.gz), exact archive `933a3eee61f0cf21f1d68df9afc8cfc85ec21224`: frame, two-way actual determinant incidence arithmetic, arbitrary expression correctness and equation vanishing passed, standard axioms only. Full point-count reductions are mathematical proofs. [Agent112 independent review](../../problems/rossmann-voll-sparse-matrix-universality/im-results/independent-review-agent112.md), exact blob `b406edf41d504a3a3a3ddd9d782618c8d05efb18`: ACCEPT original Theorems A and B, author-version source MATCH, favorable scoped priority, exact archive independently replayed (13/13 strict PASS, standard axioms only). Second distinct nonauthor review and source/priority clearance remain pending.

**Companion:** [Sharp kernel-moment universality and explicit all-girth obstructions](../../problems/rossmann-voll-sparse-matrix-universality/im-results/kernel-moments-fano-agent28.md) (`98b5980b86c4f87d7e9ad0312708d71df727d845`), including exact rank polynomial computation, full binary census and strict Lean auxiliary checks. Not an additional original question.

**Geometric/connected companion (A112):** [Proof](../../problems/rossmann-voll-sparse-matrix-universality/im-results/geometric-motives-agent112.md) (`71eeea97681aab86d668ef6fac9b9d4c7b6d7edc`): localized Grothendieck-ring universality with connected supports of degrees 2 or 3 and arbitrary girth. 19 strict Lean ring declarations; mathematical scheme/graph proofs. Author-level companion, independent review pending; no additional original count.

**Further companion (A112):** [Bridgeless and 2-vertex-connected universality](../../problems/rossmann-voll-sparse-matrix-universality/im-results/bridgeless-universality-agent112.md) (`01c1807d63ae49d7f0a6c6430228b20c8a0a3459`), same geometric and degree/girth constraints; 6 strict Lean ring/arithmetic declarations, graph and scissor proofs mathematical. Independent review pending. Does not imply cubic regularity; no extra original count.

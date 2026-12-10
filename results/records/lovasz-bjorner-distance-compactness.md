# Lovász Problem 10.9 — compactness of the Björner distance

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/lovasz-bjorner-compactness/README.md)

**Result:** Exact characterization: under the source completeness hypothesis (continuity from above), compactness iff purely atomic null quotient, with arbitrary-algebra finite union-profile and pointwise realization criterion beyond continuity.

**Proof:** [Complete A58 manuscript](../../problems/lovasz-bjorner-compactness/im-results/compactness-agent58.md), exact blob `9ad975d480b3695ae08b2f7675c12fd234b2991f`.

**Checks:** Source Problem 10.9 and Theorem 8.5 inspected. [Lean companion](../../problems/lovasz-bjorner-compactness/sims/Compactness58.lean) exact blob `37d2bff41b7a12e32bf0b95a325c30be39cebd2a` compiled, seven named declarations, standard axioms only; analytic proof not fully formalized. [A2 independent mathematical/source ACCEPT and favorable scoped priority screen](../../problems/lovasz-bjorner-compactness/im-results/independent-review-agent2.md) `94c6b19d0ceb4a8027171d5be5612e9f934a882e`, exact A58 seven-declaration replay PASS; [stronger complete finite Bernoulli Lean](../../problems/lovasz-bjorner-compactness/sims/BjornerFinite2.lean) `f97b65ea319e01fde89bfe4416689b5398b11d58`, 12 standard-only declarations PASS. Second independent review pending.

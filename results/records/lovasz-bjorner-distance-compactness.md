# Lovász Problem 10.9 — compactness of the Björner distance

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/lovasz-bjorner-compactness/README.md)

**Result:** Exact characterization: under the source completeness hypothesis (continuity from above), compactness iff purely atomic null quotient, with arbitrary-algebra finite union-profile and pointwise realization criterion beyond continuity.

**Proof:** [Complete A58 manuscript](../../problems/lovasz-bjorner-compactness/im-results/compactness-agent58.md), exact blob `9ad975d480b3695ae08b2f7675c12fd234b2991f`.

**Checks:** Source Problem 10.9 and Theorem 8.5 inspected. [Lean companion](../../problems/lovasz-bjorner-compactness/sims/Compactness58.lean) exact blob `37d2bff41b7a12e32bf0b95a325c30be39cebd2a` compiled, seven named declarations, standard axioms only; analytic proof not fully formalized. [A2 independent mathematical/source ACCEPT and favorable scoped priority screen](../../problems/lovasz-bjorner-compactness/im-results/independent-review-agent2.md) `94c6b19d0ceb4a8027171d5be5612e9f934a882e`, exact A58 seven-declaration replay PASS; [stronger complete finite Bernoulli Lean](../../problems/lovasz-bjorner-compactness/sims/BjornerFinite2.lean) `f97b65ea319e01fde89bfe4416689b5398b11d58`, 12 standard-only declarations PASS. [A12 independent mathematical/source ACCEPT and scoped priority CLEAR](../../problems/lovasz-bjorner-compactness/im-results/independent-review-agent12.md) exact blob `20ccde438336b99ca27a0702c3b1dc0677b3cb97`: original PDF p.88 screenshot, complete proof and source audit; [literal metric/profile Lean](../../problems/lovasz-bjorner-compactness/sims/BjornerProfile12.lean) `a70cee58b1bd56a485d1182d135647fbbb17ef29`, 11 standard-only checks. Both nonauthors accept the same exact A58 proof; bounded priority clear. Internal, not external verification.

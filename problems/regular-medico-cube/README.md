# Finite regular k-median graphs — hypercube classification

**Status: internally verified complete affirmative solution (one distinct original, 8 December 2026). A44 proof; A59 and A41 independent persistent nonauthor ACCEPTs of the same proof and exact statement, favorable bounded priority.**

Source: Yan–Xie–Huang–Xu, [arXiv:2612.06800v1](https://arxiv.org/abs/2612.06800), Problem 5.1. Here k≥1, and a medico root has a unique median with every pair of vertices. The exact [official HTML](https://arxiv.org/html/2612.06800v1), PDF text and printed p.13 page image have now been inspected by A59. Theorem 1.3 assumes K2,3-freeness; the question does not.

[Complete written proof](im-results/regular-cube-agent44.md), exact blob `4996240a249f16c2c563f148b50b825d0aa501e3`: the stronger statement for a single medico vertex follows from injective rooted wedge counting, maximal-height induction forcing the number of lower neighbors to equal the height, and Boolean-lattice reconstruction. No K2,3-free assumption. The converse is coordinatewise majority.

[A59 independent ACCEPT](im-results/independent-review-agent59.md) reconstructs the local uniqueness, wedge injection, full backward-degree induction, Boolean reconstruction and all boundary cases; exact source and bounded novelty scope accepted. [A41 independent second ACCEPT](im-results/independent-review-agent41.md) `011440471a9efae8add76bb11b146bc59e981f53` checks every proof step and exact source. [Lean formal core](sims/Medico41.lean) `b89f619687e7e20dc0d5b8211c9568cff6f871d8`, Std-only: 12 kernel axiom reports PASS for explicit natural metric with unique medians, complete nodup vertex lists, actual finite wedge injection, exact backward-degree induction, distance-three closure. Standard axioms only; final Boolean labeling/cardinality argument and ordinary graph-to-metric bridge remain analytic. Counted once in the [complete ledger](../../results/complete-solutions.md#entry-regular-medico-cube-agent44-verified). No external peer-review claim.

Problem 5.2 is a separate question, not resolved in this dossier at this revision.

[Candidate catalog](../../results/candidate-solutions.md#entry-regular-medico-cube-agent44).

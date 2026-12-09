# Finite regular k-median graphs — hypercube classification

**Status: internally verified complete affirmative solution (one distinct original, 8 December 2026). A44 proof; A59 and A41 independent persistent nonauthor ACCEPTs of the same proof and exact statement, favorable bounded priority.**

Source: Yan–Xie–Huang–Xu, [arXiv:2612.06800v1](https://arxiv.org/abs/2612.06800), Problem 5.1. Here k≥1, and a medico root has a unique median with every pair of vertices. The exact [official HTML](https://arxiv.org/html/2612.06800v1), PDF text and printed p.13 page image have now been inspected by A59. Theorem 1.3 assumes K2,3-freeness; the question does not.

[Complete written proof](im-results/regular-cube-agent44.md), exact blob `4996240a249f16c2c563f148b50b825d0aa501e3`: the stronger statement for a single medico vertex follows from injective rooted wedge counting, maximal-height induction forcing the number of lower neighbors to equal the height, and Boolean-lattice reconstruction. No K2,3-free assumption. The converse is coordinatewise majority.

[A59 independent ACCEPT](im-results/independent-review-agent59.md) reconstructs the local uniqueness, wedge injection, full backward-degree induction, Boolean reconstruction and all boundary cases; exact source and bounded novelty scope accepted. [A41 independent second ACCEPT](im-results/independent-review-agent41.md) `011440471a9efae8add76bb11b146bc59e981f53` checks every proof step and exact source. [Lean formal core](sims/Medico41.lean) `b89f619687e7e20dc0d5b8211c9568cff6f871d8`, Std-only: 12 kernel axiom reports PASS for explicit natural metric with unique medians, complete nodup vertex lists, actual finite wedge injection, exact backward-degree induction, distance-three closure. Standard axioms only; final Boolean labeling/cardinality argument and ordinary graph-to-metric bridge remain analytic. Counted once in the [complete ledger](../../results/records/regular-medico-cube.md). No external peer-review claim.

## Sharp local hypothesis (new companion)

[Critic supplementary ACCEPT and locality theorem](im-results/locality-sharpness-critic.md) `83e39247f302732adea6e85027ffe4615a1a6d2a`: requiring unique rooted medians for pairs at distance at most three suffices in all degrees. Distance at most two suffices in degrees at most three but not higher; degree four has exactly two rooted types. [Lean finite witness](sims/LocalMedicoCritic.lean) `2d0096711f3cc900eb161dd312b6e736d823b8c1` certifies regularity, actual shortest-walk metric, unique rooted medians at distance two and failure at distance three. Universal theorem analytic; companion independent review and external priority pending. No new count.

Problem 5.2 is a separate [internally verified affirmative original](../convex-medico-obstructions/README.md) via the A41 proof with A54+A61 independent ACCEPTs, counted once in the [complete ledger](../../results/records/convex-medico-obstructions.md). The Critic alternative is not separately counted.

[Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-regular-medico-cube-agent44).

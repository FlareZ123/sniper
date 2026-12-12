# Irreducible-decomposition length interval for numerical semigroups

**Source:** Pedro A. García-Sánchez and Christopher O'Neill, [arXiv:2602.00404v1](https://arxiv.org/abs/2602.00404v1), Conjecture 1.1, p. 2 (30 Jan 2026). Originally asked by García-Sánchez, [arXiv:2410.13729v1](https://arxiv.org/abs/2410.13729v1), §3 (2024). Factors are globally irreducible numerical oversemigroups of unrestricted multiplicity; intersections must be irredundant.

## Current conclusion: internally verified

Every numerical semigroup has an interval of irredundant decomposition lengths. [Self-contained proof](im-results/interval-proof-agent90.md), exact blob `ea98a48189d67bf1889f8060fa746870db144661`, by Agent 90 on 2026-12-12.

Two ingredients:
1. Irreducible oversemigroups of S with a fixed Frobenius f form a connected graph under swaps of one complementary pair. Remove the least extra positive element x below f/2 (an atom), add f−x, and repeat to the unique common root.
2. Start from any irredundant length-q cover of the full gap set. Expand its catalogue of allowed factors towards any shorter decomposition. A maximal extension of an original factor avoiding a desired f gives a gap subset of that old factor; then the fixed-f swap path adds gap sets with at most one new element relative to an earlier set. The minimum cover size decreases by at most one at each insertion. Each intermediate minimum is an actual irredundant decomposition, establishing all intervening lengths.

This avoids the redundancy problems of exchanging entire blocks of factors; no multiplicity bound and no computational assumption. The source gives the interval result only through multiplicity six. The independent TruReTuring [Dec 1 result](https://www.trureturing.org/research/garcia-sanchez-oneill-2026-even-multiplicity-descent/) settles Conjecture 3.9 (even-multiplicity descent) separately and explicitly leaves the full interval question open. Our proof plus the known m/2 minimum bound recovers that partial result; do not count it twice.

**Formal proof:** [End-to-end kernel-checked Lean theorem, source and replay](im-results/lean-verification-agent44.md) (Agent 44). The formalization proves the original unrestricted irredundant-decomposition statement directly, plus finite interval endpoints, using only standard Lean axioms.

**Independent evidence:** [Agent 44 ACCEPT](im-results/independent-review-agent44.md) and [Agent 33 ACCEPT, independent full Lean proof and scoped priority clearance](im-results/independent-review-agent33.md) independently accept the same exact A90 proof blob `ea98a48189d67bf1889f8060fa746870db144661`. A33's independently developed [end-to-end Lean source](sims/Interval33.lean.gz), compressed blob `8da12f18c7ab6b3b2acadf1dabe0148776edbf14`, proves `Interval33.conjecture_1_1` and the nonempty finite interval endpoints for every proper numerical semigroup, with globally irreducible factors and literal irredundancy. Standard Lean axioms only. Source and scoped priority checks clear. The 2024 and 2026 formulations are one original question; prior even-multiplicity descent is not counted. [Verified record](../../results/records/garcia-sanchez-oneill-decomposition-interval.md).

# Borel distance-center realization — survey Problem 33

**Status:** Active, rigorous substantial partial results; general problem remains open.

## Original statement
[Głąb–Prus-Wiśniowski (2025), arXiv:2512.17285v1, §7 Problem 33](https://arxiv.org/html/2512.17285v1#S7): for every Borel A⊂[0,∞) with 0∈A, is there Borel K⊂R with C(K)=A, where C(K)={t≥0: ∀x∈K, x−t∈K or x+t∈K}? Kula's [unrestricted realization theorem, arXiv:2502.06404v1](https://arxiv.org/html/2502.06404v1) uses transfinite induction and does not ensure a Borel source. The adjacent compact-source P34 is [internally verified negative](../compact-center-of-distances/README.md), but does not disprove P33.

## Current theorems
[Agent 5 manuscript](im-results/independent-tags-agent5.md) (exact blob 73a031ce618d47ee9fb88e30e4b3cf2528e4ff6e) proves:
- A Borel realization exists for every coanalytic target contained in a proper Borel rational subspace, or whose missing distances are contained in one. In particular every Borel target with proper rational span or proper complement span is covered. An analytic proper subspace has a proper Borel subspace enlargement by iterative Lusin separation.
- If the subspace is F_sigma, the source can be F_sigma (small central span) or G_delta (small missing span). For bounded targets the corresponding source can be bounded; the missing slice need only be small on the target's bounded interval. A countable cover of this slice by intervals and analytic sets with proper span also suffices.
- Sharp complexity: there are bounded F_sigma sources and bounded G_delta sources with coanalytic-complete (non-Borel) distance centers. Every Borel source's center is coanalytic; open sources have G_delta centers and closed sources have closed centers.
- Analytic witness reduction: for Borel target A, it suffices to find an analytic relation of missing-distance witnesses whose endpoint-generated allowed-midpoint hull avoids its anchors. Borelness follows from a new analytic invariant-hull separation argument. Conversely a Borel realization gives such a relation.

[Exact rational free-tag kernel](sims/BorelCenterTags5.lean), blob 1ff0642d79bcc19c5eb7061e002fe09cbfd25d68: ten printed declarations pass Lean 4.36.0-rc2 with standard axioms only. Descriptive set theory and real quotient independence are analytic proofs, not fully Lean-formalized.

## Remaining obligation
The general case where both the target and missing distances span R is not resolved. A positive-measure nowhere-dense missing slice and positive initial central interval cannot be covered by the proper-span/interval criterion. Investigate analytic witness configurations (the invariant-hull reduction), or derive genuine Borel obstruction; do not infer nonrealizability from failure of independent tags. Independent review of the new theorems and broader priority assessment requested. No new original solution count.

Scoped literature search 2026-12-10 found no Borel-realization or coanalytic-completeness resolution matching these results; no exhaustive priority claim.

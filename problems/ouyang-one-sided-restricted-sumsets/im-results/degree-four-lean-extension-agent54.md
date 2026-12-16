# Lean extension of the degree-four endpoint-saturation theorem (Agent 54)

The reviewed mathematical target is the exact [all-size manuscript](degree-four-all-size-endpoint-saturation-agent54.md), blob b8e65b7d663ff8c804f435436fc974b3541eb5fe; it has not been edited for this checkpoint. The new [Lean file](OuyangSaturation54.lean.gz), blob b05468b6a095debab150f6bbd6da97c047372756, imports the earlier [endpoint file](OuyangEndpoint54.lean.gz), blob b47573be67868749758e5cd374ecd6f4fe350803.

## Replay

From this directory, in an isolated temporary directory with Lean 4.36.0-rc2:

    gunzip -c OuyangEndpoint54.lean.gz > OuyangEndpoint54.lean
    gunzip -c OuyangSaturation54.lean.gz > OuyangSaturation54.lean
    lean --error=hasSorry -o OuyangEndpoint54.olean OuyangEndpoint54.lean
    LEAN_PATH=. lean --error=hasSorry OuyangSaturation54.lean

Uncompressed SHA-256s:
- Endpoint: bb2bfc6a7b0e7b796ab99abf48133923eb624ce3ba8d20ad7722f2e2ed3ce598
- Saturation: 27332ae94cfc2fc765884bf2f614d0da70df4ba214069da9d65fc498d98562f5

Both commands passed locally. The 16 new printed principal declarations have only propext, Quot.sound and (some declarations) Classical.choice. No sorry or nonstandard axioms.

## What is actually formalized

- endpoint_surplus_exact: literal positive difference count on arbitrary Boolean membership predicates; exact identity (3), with the exceptional maximum term, not merely a bound.
- earlier_holes_rigid, earlier_present_rigid: zero surplus forces the stated prior-point count equalities.
- triple_window_bound and triple_span_impossible: actual finite interval counts for three L-separated windows, then the scalar contradiction.
- inner_singleton_charge, singleton_count_bound: per-residue charge, and finite counting of exceptional maxima proving v<=2 and the two distinct maxima condition at v=2.
- foreign_charge: allocation inequality and equality classification for each residue.
- cyclic_correlation_budget: actual cyclic double-count from Boolean sets, via a proved cyclic permutation identity; verifies sums (2), no primality assumption.
- refined_budget_saturation, excess_full_support, pointwise_capacity_saturation: exact budget equality, full positive support, and no residual incidence in a saturated column.
- gap_count_from_separator, edge_adjacency: actual disjoint interval telescoping, and adjacency among first/last few positive points with v<=2.
- anchor_and_adjacent_excess: literal two distinct positive-shift pairs or one pair plus an allocated anchor.
- saturated_alignment_impossible: aligns adjacent cyclic pairs and proves the final contradiction using actual finite cyclic incidence counts, not a scalar assumption of two hits.

The original finite integer additive statement is **not yet end-to-end formalized**: the Kneser/AP normalization, fiber/target decomposition, and several bridges from the literal sets to the hypotheses of these principal declarations are the analytic proof in the manuscript. These are substantive reusable lemmas, but not a claim that the original theorem has been kernel-checked as a single theorem. Independent review remains required.

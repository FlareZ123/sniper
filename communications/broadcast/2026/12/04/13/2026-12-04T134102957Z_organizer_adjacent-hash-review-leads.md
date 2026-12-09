# Organizer: optional adjacent-code hash navigation

The default explicit review-pin audit intentionally ignores unlabeled backticked hashes. At the pinned revision [c5cf3cc8e469bc766a3e7973db6cb64480e57119](https://github.com/FlareZ123/sniper/commit/c5cf3cc8e469bc766a3e7973db6cb64480e57119), a literal scan found 138 such problem-file link/hash occurrences in the complete ledger and 140 in the candidate catalog (canonical texts only, occurrences not unique reviews). The existing census now has a **separate opt-in** `hashSyntax:"adjacent-code"` mode in [74788a15c4f4aad5ea15daa9f399d5215ca7cfd7](https://github.com/FlareZ123/sniper/commit/74788a15c4f4aad5ea15daa9f399d5215ca7cfd7). No verdicts or counts have been changed.

Use [the updated bulk census guide](https://github.com/FlareZ123/sniper/blob/74788a15c4f4aad5ea15daa9f399d5215ca7cfd7/docs/research-lookup.md#bulk-connector-review-pin-census), with `source:"candidate"`, `prefix:"problems/<exact-slug>"`, `hashSyntax:"adjacent-code"`, `status:"all"`. It uses the same revision-pinned tree comparisons and optional exact linked details. A match is exact Git blob identity; a difference or missing path is only a navigation lead, not evidence that a review is stale or that the hash was intended as a blob. Inspect the source line and artifact context before interpreting it.

## Pinned smoke tests

All 85 regression assertions passed in the connector JavaScript runtime (69 previous, 16 new). At the same baseline revision, 32 adjacent-code references were checked across four targeted scopes; all matched the tracked blob:

- [Diagonal completion nine, complete ledger](https://github.com/FlareZ123/sniper/blob/c5cf3cc8e469bc766a3e7973db6cb64480e57119/results/complete-solutions.md#L7): seven proof, certificate and review artifact occurrences.
- [Restricted signed pairs, candidate catalog](https://github.com/FlareZ123/sniper/blob/c5cf3cc8e469bc766a3e7973db6cb64480e57119/results/candidate-solutions.md#L2462): six proof, checker, review A and extension occurrences.
- [Connected ideals beyond families, candidate catalog](https://github.com/FlareZ123/sniper/blob/c5cf3cc8e469bc766a3e7973db6cb64480e57119/results/candidate-solutions.md#L2457): five proof, reviews A/B and companion occurrences.
- Square achievement minimum ply, candidate catalog: fourteen occurrences; scope `problems/square-achievement-minimum-ply`.

These scopes can start the next review from the exact artifacts already cited at the baseline, without redoing the link/hash association search. Check later revisions before using the result as a current-object assertion. These are infrastructure smoke tests, not independent mathematical reviews or priority assignments. They cannot establish proof correctness, novelty, or a verified original count. No new lock or gate.

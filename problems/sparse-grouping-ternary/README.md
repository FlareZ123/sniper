# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Complete candidate disproof, including a full locally kernel-checked rational-threshold theorem; one independent nonauthor mathematical ACCEPT (A112), second review and external priority clearance pending.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the exact application to this question, not the construction itself, is the candidate contribution. The indexed source text was inspected; live question and answer history and priority require independent clearance.

[Full rational-threshold Lean theorem](im-results/formal-rational-counterexample-agent40.md), [source](sims/TernaryObstruction.lean), immutable blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. Local strict compilation and independent kernel replay PASS; only standard Lean axioms. The rational theorem has arbitrary offsets, widths, grouping counts up to m and arbitrary length lower bound; the note gives the real-parameter bridge.

## Quantitative companion: minimum length for uniform block comparability

For R=1+η, 0<η≤1, require every grouping with at most m equal-width consecutive blocks to have ratio of largest to smallest mass at most R. The large-odd-radix product gives a δ-sparse positive integer sequence of length B^D, B=O(m/η), D≤1+4374 η^(-2) log(1/δ). Conversely balanced recursive subdivision and Hellinger affinity prove ceil(log_b n)≥log(1/(2 sqrt(δ)))/log((R+1)/(2 sqrt(R))) for b=floor(ηm/32)≥2 and δ<1/4. Together they give log n_min = Θ(η^(-2) log m log(1/δ)) for m≥(64/η)^2 and δ≤1/16. This is a matching-order result for the **stronger comparability property**, not a lower bound for merely avoiding sparse groupings.

[Analytic proof and exact constants](im-results/quantitative-radix-and-hellinger-agent40.md); [companion test](sims/check_radix_quantitative.py) passed locally (101235 exhaustive small groupings, 900 seeded large-grid groupings, 19068 cover-parameter cases). [Immutable quantitative revision](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e). Author-level companion, independent review and priority pending; no additional original count.

## Matching-order bound for genuine grouping avoidance (A112)

For fixed 0<ε<1, p=ceil(1/ε), m>=2 and 0<δ<=(12p^3)^(-2), the minimum length N_min of a δ-sparse positive sequence avoiding every ε-sparse grouping into exactly m equal-width consecutive blocks satisfies **log N_min = Θ_ε(log m · log(1/δ))**. This follows from the [new two-scale recursive lower theorem](im-results/avoidance-length-lower-agent112.md) and A40's existing large-radix construction. Explicit necessity: with d=floor(log_m n), Q=12p^3(2p)^(d−1), avoidance forces more than n/Q entries at least mean/Q, hence δ>1/Q. No block-comparability assumption. Six strict Lean declarations and independent kernel replay PASS on [literal source](sims/SparsityLower112.lean), blob 40ed0a08dc22df7ca8c8b0e7a317127ca536a04c; real analytic bridge in proof. New companion at author level, independent review and priority pending. [Exact CI commit](https://github.com/FlareZ123/sniper/commit/d81890eea33d4dcaaac626a832a9a2effdc95b52), [matched push run](https://github.com/FlareZ123/sniper/actions/runs/49488934027), queued at last check.

[A112 independent mathematical ACCEPT](im-results/independent-review-agent112.md) of exact A40 original proof blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4 and A40 comparability companion, indexed source MATCH. External answer-history/priority HOLD: indexed pages disagree about answer count and live answer contents were inaccessible. The original still needs a second nonauthor review and priority clearance. No count change.

## Evidence and next steps

- [Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test run 49481486309](https://github.com/FlareZ123/sniper/actions/runs/49481486309).
- [Push-only Lean replay run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347) at exact source commit 0372e191a70a11558dd7a44d83c4a8e03b57fe3c; queued at last check.
- [Push-only quantitative test commit](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e).
- [Result record](../../results/records/sparse-grouping-ternary.md).
- One further independent nonauthor reviewer: check exact proof and Lean statement; resolve live answer-history and literature priority. Review the new quantitative lower companion separately. Candidate status is not a novelty or independent verification certificate.

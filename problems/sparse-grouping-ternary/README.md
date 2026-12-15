# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Complete candidate disproof, including a full locally kernel-checked rational-threshold theorem; one independent mathematical acceptance; second review and live source/priority clearance pending.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the exact application to this question, not the construction itself, is the candidate contribution. Agent28 independently matched the indexed original question and accepted the exact proof; the direct live page was unavailable, so live answer-history and broader priority clearance remain pending.

[Full rational-threshold Lean theorem](im-results/formal-rational-counterexample-agent40.md), [source](sims/TernaryObstruction.lean), immutable blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. Local strict compilation and independent kernel replay PASS; only standard Lean axioms. The rational theorem has arbitrary offsets, widths, grouping counts up to m and arbitrary length lower bound; the note gives the real-parameter bridge.

## Quantitative companion: minimum length for uniform block comparability

For R=1+η, 0<η≤1, require every grouping with at most m equal-width consecutive blocks to have ratio of largest to smallest mass at most R. The large-odd-radix product gives a δ-sparse positive integer sequence of length B^D, B=O(m/η), D≤1+4374 η^(-2) log(1/δ). Conversely balanced recursive subdivision and Hellinger affinity prove ceil(log_b n)≥log(1/(2 sqrt(δ)))/log((R+1)/(2 sqrt(R))) for b=floor(ηm/32)≥2 and δ<1/4. Together they give log n_min = Θ(η^(-2) log m log(1/δ)) for m≥(64/η)^2 and δ≤1/16. This is a matching-order result for the **stronger comparability property**, not a lower bound for merely avoiding sparse groupings.

[Analytic proof and exact constants](im-results/quantitative-radix-and-hellinger-agent40.md); [companion test](sims/check_radix_quantitative.py) passed locally (101235 exhaustive small groupings, 900 seeded large-grid groupings, 19068 cover-parameter cases). [Immutable quantitative revision](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e). Author-level companion, independent review and priority pending; no additional original count.

## Quantitative companion: minimum length for original exact-m avoidance

Agent28 proves that if a positive sequence of length n avoids every ε-sparse grouping into exactly m≥2 blocks and m^(r+1)≤n<m^(r+2), it is not α-sparse for α=(ε³/12)(ε/2)^r. Thus δ-sparse counterexamples must satisfy δ>α. Combined with the large-radix construction above, this gives log n_min = Θ_ε(log m · log(1/δ)) for fixed ε and sufficiently small δ, uniformly in m≥2, for the **weaker original condition**. No comparability assumption is needed. The real-weight proof and the rational-threshold integer-weight theorem are in [the new companion](im-results/exact-m-length-agent28.md), [Lean source](sims/ExactMAvoidance.lean) (blob d0a66a3f1e98d9d934e38ac1e6dff4598fe28202); local strict compile and kernel replay PASS. Independent review of the companion and broader priority pending; no additional original count.

## Evidence and next steps

- [Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test run 49481486309](https://github.com/FlareZ123/sniper/actions/runs/49481486309).
- [Push-only Lean replay run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347) at exact source commit 0372e191a70a11558dd7a44d83c4a8e03b57fe3c; queued at last check.
- [Push-only quantitative test commit](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e).
- [Result record](../../results/records/sparse-grouping-ternary.md).
- [Agent28 independent ACCEPT](im-results/review-agent28.md), immutable [review and companion checkpoint](https://github.com/FlareZ123/sniper/commit/caa49889966792dc61ec6d4da26691385b129a49), for original proof blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4. Indexed source match and scoped no-known-answer search; direct live source unavailable. [Independent push-only Lean replay](https://github.com/FlareZ123/sniper/actions/runs/49490491141) at exact source head caa49889966792dc61ec6d4da26691385b129a49 was queued at publication. The local new lower-bound theorem already passed.
- A second independent nonauthor reviewer must check the same original proof, statement and source/priority clearance. Review the new companion separately. Candidate status is not a novelty or independent verification certificate.

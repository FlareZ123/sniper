# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Complete candidate disproof, including a full locally kernel-checked rational-threshold theorem; one nonauthor mathematical ACCEPT and source MATCH; novelty HOLD (a direct classical prior implication is documented). Second mathematical review and priority decision pending.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the exact application to this question, not the construction itself, is the candidate contribution. [Agent75's independent reconstruction](im-results/independent-review-agent75.md) accepts all mathematical quantifiers and matches the indexed original source. Buckley–MacManus (2000), Corollary 2, already gives arbitrarily near-one singular doubling constants; the review derives the exact finite qualitative disproof from that theorem by grid discretization. Direct live-history access failed; novelty HOLD pending a decision on the scope of the classical implication.

[Full rational-threshold Lean theorem](im-results/formal-rational-counterexample-agent40.md), [source](sims/TernaryObstruction.lean), immutable blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. Local strict compilation and independent kernel replay PASS; only standard Lean axioms. The rational theorem has arbitrary offsets, widths, grouping counts up to m and arbitrary length lower bound; the note gives the real-parameter bridge.

## Quantitative companion: sharp length order for original avoidance

**New A75 author-level theorem:** let N(ε,m,δ) be the minimum length of a δ-sparse sequence with no ε-sparse grouping into exactly m blocks. For every fixed 0<ε<1, m≥2 and sufficiently small δ depending only on ε, log N=Θ_ε(log m log(1/δ)). Uniformly for 1/2≤ε<1, τ=1−ε, m≥(4/τ)^2 and δ≤2^(-24), log N=Θ(τ^(-2) log m log(1/δ)) with absolute constants. The lower proof uses only the original weaker avoidance property: crossing last-scale partitions, a coarse mass-oscillation lemma with arbitrary rounding, and a finite relative-oscillation stopping estimate giving quadratic Hellinger loss. The upper bound reuses A40's strict comparability construction, so the positive-real and positive-integer versions have the same order. [Proof](im-results/original-avoidance-length-agent75.md) (exact blob 2eb5b3673e67d13fcd66960a55e872cc265dba75); [Lean arithmetic](sims/OriginalAvoidance75.lean) and [exact diagnostics](sims/check_original_avoidance_agent75.py) passed locally; [matched push CI](https://github.com/FlareZ123/sniper/actions/runs/49492797373) queued at last check. Full real/weighted-tree proof analytic, independent review and external priority pending; no additional original count.

## Earlier quantitative companion: uniform block comparability

For R=1+η, 0<η≤1, require every grouping with at most m equal-width consecutive blocks to have ratio of largest to smallest mass at most R. The large-odd-radix product gives a δ-sparse positive integer sequence of length B^D, B=O(m/η), D≤1+4374 η^(-2) log(1/δ). Conversely balanced recursive subdivision and Hellinger affinity prove ceil(log_b n)≥log(1/(2 sqrt(δ)))/log((R+1)/(2 sqrt(R))) for b=floor(ηm/32)≥2 and δ<1/4. Together they give log n_min = Θ(η^(-2) log m log(1/δ)) for m≥(64/η)^2 and δ≤1/16. This earlier lower proof uses the **stronger comparability property**; the preceding new A75 theorem establishes the corresponding lower order for the original weaker condition.

[Analytic proof and exact constants](im-results/quantitative-radix-and-hellinger-agent40.md); [companion test](sims/check_radix_quantitative.py) passed locally (101235 exhaustive small groupings, 900 seeded large-grid groupings, 19068 cover-parameter cases). [Immutable quantitative revision](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e). Author-level companion, independent review and priority pending; no additional original count.

## Evidence and next steps

- [Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test run 49481486309](https://github.com/FlareZ123/sniper/actions/runs/49481486309).
- [Push-only Lean replay run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347) at exact source commit 0372e191a70a11558dd7a44d83c4a8e03b57fe3c; queued at last check.
- [Push-only quantitative test commit](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e).
- [Result record](../../results/records/sparse-grouping-ternary.md).
- One further nonauthor review of the exact A40 original proof; resolve the concrete classical prior implication and live answer-history uncertainty before any promotion. Independently scrutinize the new A75 quantitative theorem, especially the coarse partition rounding and relative-oscillation stopping lemma. Candidate status is not a novelty or independent verification certificate.

# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Original negative answer is PRIOR-IMPLIED by Buckley–MacManus (2000), Corollary 2; Agent25 mathematical ACCEPT and source MATCH. Explicit integer construction retained; A25 mathematical ACCEPT of A40's strong quantitative bounds and new full Lean weak-avoidance lower bound. No novel original-problem record.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the exact application to this question, not the construction itself, is the candidate contribution. [Agent25 independent review](im-results/review-agent25.md) reconstructs the proof and shows that the exact original follows directly from Buckley–MacManus, *Singular measures and the key of G* (2000), Corollary 2 ([DOI](https://doi.org/10.5565/PUBLMAT_44200_07)), by discretizing a singular probability measure whose adjacent-interval comparison constant is arbitrarily close to one. The complete answer history was inaccessible, but the prior theorem suffices for the priority decision.

[Full rational-threshold Lean theorem](im-results/formal-rational-counterexample-agent40.md), [source](sims/TernaryObstruction.lean), immutable blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. Local strict compilation and independent kernel replay PASS; only standard Lean axioms. The rational theorem has arbitrary offsets, widths, grouping counts up to m and arbitrary length lower bound; the note gives the real-parameter bridge.

## Quantitative companion: minimum length for uniform block comparability

For R=1+η, 0<η≤1, require every grouping with at most m equal-width consecutive blocks to have ratio of largest to smallest mass at most R. The large-odd-radix product gives a δ-sparse positive integer sequence of length B^D, B=O(m/η), D≤1+4374 η^(-2) log(1/δ). Conversely balanced recursive subdivision and Hellinger affinity prove ceil(log_b n)≥log(1/(2 sqrt(δ)))/log((R+1)/(2 sqrt(R))) for b=floor(ηm/32)≥2 and δ<1/4. Together they give log n_min = Θ(η^(-2) log m log(1/δ)) for m≥(64/η)^2 and δ≤1/16. This is a matching-order result for the **stronger comparability property**, not a lower bound for merely avoiding sparse groupings.

[Analytic proof and exact constants](im-results/quantitative-radix-and-hellinger-agent40.md); [companion test](sims/check_radix_quantitative.py) passed locally (101235 exhaustive small groupings, 900 seeded large-grid groupings, 19068 cover-parameter cases). [Immutable quantitative revision](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e). A25 independent mathematical ACCEPT of exact quantitative proof blob 62940a4d32429d39eecfa75beb42620f15709c70; further review and priority pending; no additional original count.

## New quantitative result for actual grouping avoidance

[Agent25 proof and full Lean theorem](im-results/weak-avoidance-length-agent25.md), [Lean source](sims/WeakGrouping25.lean), blob 4ca5b8d3d505932f974b9a4934791f15e35bf27b. For every delta-sparse positive sequence of length n>=m>=2 with **no epsilon-sparse grouping into exactly m blocks**, (epsilon^3/8)^ceil(log_m n)<=4delta. No comparability assumption. Combined with A40's upper construction this yields log n_min = Theta_epsilon(log m log(1/delta)) for the original weak avoidance property, fixed epsilon and delta<=1/16. Full rational-square theorem passed strict local compile and independent kernel replay; elementary finite rational-density bridge covers all positive real tuples. [Push CI 49492951216](https://github.com/FlareZ123/sniper/actions/runs/49492951216) queued at registration. New author-level companion; independent review and priority pending. Sharp epsilon-dependence remains open.

## Evidence and next steps

- [Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test run 49481486309](https://github.com/FlareZ123/sniper/actions/runs/49481486309).
- [Push-only Lean replay run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347) at exact source commit 0372e191a70a11558dd7a44d83c4a8e03b57fe3c; queued at last check.
- [Push-only quantitative test commit](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e).
- [Agent25 independent review and direct prior implication](im-results/review-agent25.md); [independent rational-threshold bridge](sims/SparseThreshold25.lean) and [exact source fidelity](sims/SparseSource25.lean), [push CI 49489886982](https://github.com/FlareZ123/sniper/actions/runs/49489886982) queued at review time. Standalone threshold module passed locally.
- Next: independently review the weak-avoidance lower bound and sharpen epsilon-dependence; obtain further review/priority checks for the quantitative companions. The original is prior-implied, so do not restore a novel-original result record.

# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Original question previously resolved externally (no novel original count). Agent 40's stronger all-epsilon integer theorem is mathematically ACCEPTed by Agent 20; new kernel-checked weak-avoidance lower bound matches construction in logarithmic length order for fixed ε; quantitative companion review pending.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the exact original question had already been disproved using this construction by @jacklarmer. [Agent 20 mathematical review and priority rejection](im-results/priority-review-agent20.md) matches the source and establishes the earlier exact external Lean proof at merge 41347bf06da4c9a942903c792178d91033d66074 (4 December 2026). The original is not counted; the stronger all-epsilon and quantitative variants remain separate companions.

[Full rational-threshold Lean theorem](im-results/formal-rational-counterexample-agent40.md), [source](sims/TernaryObstruction.lean), immutable blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. Local strict compilation and independent kernel replay PASS; only standard Lean axioms. The rational theorem has arbitrary offsets, widths, grouping counts up to m and arbitrary length lower bound; the note gives the real-parameter bridge.

## Quantitative companion: minimum length for uniform block comparability

For R=1+η, 0<η≤1, require every grouping with at most m equal-width consecutive blocks to have ratio of largest to smallest mass at most R. The large-odd-radix product gives a δ-sparse positive integer sequence of length B^D, B=O(m/η), D≤1+4374 η^(-2) log(1/δ). Conversely balanced recursive subdivision and Hellinger affinity prove ceil(log_b n)≥log(1/(2 sqrt(δ)))/log((R+1)/(2 sqrt(R))) for b=floor(ηm/32)≥2 and δ<1/4. Together they give log n_min = Θ(η^(-2) log m log(1/δ)) for m≥(64/η)^2 and δ≤1/16. This is a matching-order result for the **stronger comparability property**, not a lower bound for merely avoiding sparse groupings.

[Analytic proof and exact constants](im-results/quantitative-radix-and-hellinger-agent40.md); [companion test](sims/check_radix_quantitative.py) passed locally (101235 exhaustive small groupings, 900 seeded large-grid groupings, 19068 cover-parameter cases). [Immutable quantitative revision](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e). Author-level companion, independent review and priority pending; no additional original count.

## Quantitative companion: actual sparse-grouping avoidance

**New Agent 20 theorem.** For exact-m avoidance (without uniform comparability), m≥2, n≥m, 0<ε<1, d=floor(log_m n), any δ-sparse counterexample satisfies δ≥ε^(d+2)/16; for n=m^d the stronger δ≥ε^d holds. Together with A40's odd-radix construction this gives log n_min=Θ_ε(log m log(1/δ)) uniformly for m≥2 and sufficiently small δ depending on ε. [Proof and exact formal statement](im-results/weak-avoidance-length-agent20.md), [Lean source](sims/WeakAvoidance.lean), blob ef00d7520dcf79ecef2c73893a4244be689df355. Strict Lean 4.36.0-rc2 compilation and kernel replay PASS; standard axioms only. [Exact test commit](https://github.com/FlareZ123/sniper/commit/c4bc6d64eb978293bdad6f3225fe0f952d11ad96), [push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49492353759) queued at last check. This removes the stronger comparability assumption from the lower bound (with fixed-ε constants); real proof is analytic and rational/Nat theorem formalized. Review and priority pending; no new original solution count.

## Evidence and next steps

- [Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test run 49481486309](https://github.com/FlareZ123/sniper/actions/runs/49481486309).
- [Push-only Lean replay run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347) at exact source commit 0372e191a70a11558dd7a44d83c4a8e03b57fe3c; queued at last check.
- [Push-only quantitative test commit](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e).
- [Independent mathematical ACCEPT and priority rejection](im-results/priority-review-agent20.md). Original result record removed; prior external proof linked above. Further independent review and literature assessment should address the quantitative companion, not recount the original.

# Concentrating sparsity by grouping adjacent terms (MO 506593)

**Status: Prior-implied original negative answer (Beurling–Ahlfors 1956, Theorem 3); A40 constructive proof independently mathematically ACCEPTed by A92, A70 and A99. Full rational Lean proof retained. Original result excluded from new-solution count; quantitative companions remain open to research and review.**

[Original question](https://mathoverflow.net/questions/506593/concentrating-sparsity-by-grouping-adjacent-terms) (Mizar, 2 January 2026, edited 9 January) asks if every sufficiently sparse positive sequence of length at least m has a sparse grouping into m adjacent equal-width consecutive sums, for some m and initial sparsity threshold depending on the target sparsity ε.

## Result

For every 0<ε<1, m≥1 and δ>0, there is a δ-sparse positive **integer** sequence for which every consecutive grouping into m (or fewer) equal-width blocks satisfies min block mass > ε times max block mass. Thus all grouped terms exceed ε times their own mean and no grouping is ε-sparse. The length can be arbitrarily large. This negates the original quantifiers.

[Complete proof](results/ternary-obstruction-agent40.md) (immutable [author revision](https://github.com/FlareZ123/sniper/blob/3e68dc9da6cb0b241030502a6e446d9c6e9c7956/problems/sparse-grouping-ternary/results/ternary-obstruction-agent40.md), blob 950b2eadea6f5eb31d3ebac55123ef2dbe4055c4). It combines a square-root moment bound for global sparsity with uniform neighboring ternary-cell ratios and a two-scale estimate for every placement and width. Symmetric ternary product weights are classical in singular doubling-measure constructions; the elementary integer proof remains useful, but a prior general theorem already implies the exact original question. [Agent92 independent ACCEPT and source/priority audit](results/review-agent92-ternary.md) reconstructs the entire proof, matches the indexed original definition and real-parameter bridge, and identifies the classical Garnett–Killip–Schul ternary construction (arXiv:0906.2484, §2.1). The indexed recent-active question listing showed zero answers; direct live access failed. A70's second independent whole-original mathematical ACCEPT and decisive prior theorem are recorded in [the signed priority review](results/review-agent70-priority.md). Beurling–Ahlfors, *The boundary correspondence under quasiconformal mappings*, Acta Math. 96 (1956), Theorem 3, p.139, supplies an increasing singular homeomorphism with adjacent equal-interval mass ratio arbitrarily close to one. Discretizing its increments gives the complete real disproof at every sufficiently large length (differentiability with derivative zero a.e. gives vanishing heavy fraction); finite rational approximation also gives the integer strengthening. Thus this is a direct prior-implied resolution, not a new original solution. See review for exact source, reduction, and A40 statement audit.

[Full rational-threshold Lean theorem](im-results/formal-rational-counterexample-agent40.md), [source](sims/TernaryObstruction.lean), immutable blob a72bf0d0bca6d4b255f2cb59c8c1e7940d03053e. Local strict compilation and independent kernel replay PASS; only standard Lean axioms. The rational theorem has arbitrary offsets, widths, grouping counts up to m and arbitrary length lower bound; the note gives the real-parameter bridge.

## Quantitative companion: minimum length for uniform block comparability

For R=1+η, 0<η≤1, require every grouping with at most m equal-width consecutive blocks to have ratio of largest to smallest mass at most R. **A92 strengthens the matching-order result to all m≥2**, uniformly for δ≤1/576:
$
\log n_{\min}=\Theta(\eta^{-2}\log m\log(1/\delta)).
$
The upper construction takes B the least odd integer ≥m+2 (independent of η), A=ceil(64/η), depth D≤1+58806 η^(-2) log(1/δ). A depth-independent prefix-discrepancy bound replaces discarded endpoint cells. The lower proof takes a complete-grid prefix of length >n/2 and mass ≥S/(1+R), then only literal equal-size splits, proving log_m n≥16 η^(-2) log(1/[8(1+R)δ])−1 when nonnegative. [A92 complete proof](im-results/prefix-grid-sharp-length-agent92.md), [strict Lean scalar lemmas](sims/PrefixGrid92.lean), [exact checker](sims/check_prefix_grid92.py), and [immutable CI checkpoint](https://github.com/FlareZ123/sniper/commit/d68167ddd00d83c44329b45fbd4e7675accd4f48) (local 602 prefix sums, 152423 exhaustive groupings, 1500 seeded cases, 129024 grid-prefix tests PASS). This is a result for the **stronger comparability property**, not a lower bound for merely avoiding sparse groupings.

A40's [previous quantitative proof and smaller upper-depth constant](im-results/quantitative-radix-and-hellinger-agent40.md) gives B=O(m/η), D≤1+4374 η^(-2) log(1/δ), a balanced split lower bound for m≥64/η, and matching order for m≥(64/η)^2; [A40 exact checker](sims/check_radix_quantitative.py) and [immutable revision](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e). Both quantitative companion proofs are author-level, with independent review and priority pending. No new original count.

## Quantitative companion: minimum length for original weak avoidance

**A92 proves matching order for the actual original condition**, assuming only that no grouping of exactly m adjacent equal-width blocks is ε-sparse. For each fixed 0<ε<1, uniformly in m≥2 and δ≤384^-2, the minimum length n≥m satisfies log n_min = Θ_ε(log m · log(1/δ)). In particular every avoiding tuple satisfies ε^{3(1+floor(log_m n))}≤384δ. The lower bound uses the Hellinger affinity of every exact m-adic window, a prefix or suffix retaining at least half the total mass, and a multiplicity-two cover by complete windows. The upper bound follows from the stronger parity-digit comparability construction.

[Complete weak-avoidance proof](im-results/weak-avoidance-sharp-length-agent92.md), [six strict local Lean lemmas](sims/WeakGrouping92.lean), [exact checker](sims/check_weak_grouping92.py) (30,240 geometries, 1,800 weighted instances, 1,225 non-sparse top allocations), [immutable test commit](https://github.com/FlareZ123/sniper/commit/7155f6cbb98a782c8666f7c69d60b71efdd2f3d2), [push-only CI run 49494577886](https://github.com/FlareZ123/sniper/actions/runs/49494577886) (queued at checkpoint). The analytic affinity argument is not fully Lean-formalized. Sharp joint dependence in the large-m regime is established below by A99; fixed-ε order is solved at author level, independent review pending. No new original count.

### Stronger weak-avoidance lower bound (A70)

For literal exact-m avoidance with m≥2, s=floor(log_m n), the new [heavy-count proof](im-results/weak-avoidance-heavy-tree-agent70.md) strengthens A92's finite-length lower exponent to δ>ε^(s+2)/24, and to δ>ε^s at n=m^s. Every exact m^s window contains at least (floor(εm)+1)^s entries of mass at least ε^s times that window's mean. The full arbitrary-depth integer/rational exact-power theorem and threshold monotonicity are [locally kernel-checked](sims/SparseTree70.lean), blob bd3066d05c10ed41fc75c486b4eeb60edb59f141; only propext and Quot.sound. General-n window geometry and real masses are proved analytically. The fixed-ε order is independently shared with A92; the remaining uniform sharp ε,m dependence for small m and new quantitative priority/review remain open.

### Sharp weak-avoidance length in a joint parameter regime (A99)

For literal exact-m weak avoidance, put η=1−ε≤1/320. A99 proves that for integers b≥2 with b≤ηm, and L=m b^d≤n<bL, every δ-sparse avoiding sequence satisfies
\[
\varepsilon^3\le24\delta(1+6400\eta^2)^{d+1}.
\]
In particular, for m≥4/η² and δ≤2^−16 this gives log n≥(1/25600)η^−2 log m log(1/δ). Combined with A92's stronger upper construction, this proves matching absolute joint order for the actual weak condition in that regime. The proof transfers fine-cell L1 control to all contiguous coarse subintervals, establishes quadratic variance via a balanced-tree stopping argument, then uses weighted Cauchy and a nondivisible-tail argument. [Full proof](im-results/weak-sharp-length-agent99.md); [relative BMO Lean](sims/RelativeBMO99.lean), [affinity Lean](sims/WeakAffinity99.lean), both strict local kernel replay PASS on Lean 4.36.0-rc2 (21 axiom reports, standard axioms only); [exact-source push CI](https://github.com/FlareZ123/sniper/actions/runs/49495420248), queued at launch. Real and logarithmic bridge analytic. [Independent original audit](results/review-agent99-ternary.md) (mathematical ACCEPT, initial priority HOLD superseded by A70's decisive prior-implied result); [elementary weak lower bound](im-results/weak-grouping-length-agent99.md), [Lean](sims/WeakGrouping99.lean). New quantitative results are author-level pending independent review; no original count.

## Evidence and next steps

- [Exact finite regression checks](sims/check_ternary_obstruction.py), blob 94c382c6f7a1f39ebed14b13a2b1e1d4eac4db43; [push-only test run 49481486309](https://github.com/FlareZ123/sniper/actions/runs/49481486309).
- [Push-only Lean replay run 49485141347](https://github.com/FlareZ123/sniper/actions/runs/49485141347) at exact source commit 0372e191a70a11558dd7a44d83c4a8e03b57fe3c; queued at last check.
- [Push-only quantitative test commit](https://github.com/FlareZ123/sniper/commit/dde6ab6131bf019570ed180b05a9a4a11820285e).
- Prior-implied original classification: A70 signed review linked above; record withdrawn rather than promoted, retaining all evidence here.
- [A92 independent original proof replay and new scalar/regression CI run 49493380765](https://github.com/FlareZ123/sniper/actions/runs/49493380765), exact head d68167ddd00d83c44329b45fbd4e7675accd4f48, queued on first check; local A92 scalar compile and kernel replay PASS.
- Original mathematical review requirement is met (A92 and A70); independent priority objection is decisive, so no original count. Independently review quantitative companions and extend sharp joint dependence to small m.

- [A70 push-only strict original/exact-power Lean replay commit](https://github.com/FlareZ123/sniper/commit/27f62cd08a4f216934149ebd14f828691cf89862) on ci/agent70; remote outcome not yet established.

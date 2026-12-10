# Absolute Hadamard critical exponents of cycles and cacti

**Status:** Complete candidate; one independent mathematical ACCEPT; second independent review and final priority clearance pending.

## Original source and open gap

D. Guillot, A. Khare, B. Rajaratnam, *Critical exponents of graphs*, [arXiv:1504.04069v2](https://arxiv.org/abs/1504.04069), Proposition 4.3 establishes the nonnegative and odd-extension exponents of all cycles and the absolute exponent for C4, but only bounds the absolute H-sets for cycles of length greater than four. Corollary 4.14 gives corresponding non-sharp bounds for cacti. This candidate resolves precisely the missing absolute-power cycle family, not the general concluding questions about arbitrary graphs.

## Current strongest result

For n>=3, H^phi(C_n) is the interval from p_n to infinity. Here p_n=1 for odd n and p_n=log(2)/log(2cos(pi/n)) for even n. For a connected cactus on at least three vertices, the endpoint is 1 if there is no even cycle and otherwise the endpoint of its shortest even cycle. The proof uses a sharp two-variable norm deficit and a weighted phase-distribution inequality to show that equal weights on a frustrated even cycle are extremal. The n=4 endpoint is known; odd cycles follow from the known nonnegative-power result.

- [Complete analytic proof](im-results/weighted-phase-agent53.md), blob e080773713e359449fce10db5e067b9cade61722.
- [Lean integer induction certificate](sims/CycleAbs53.lean), blob 428d081620dce48228415e5578b653b0f42d2562; five declarations passed locally, relying only on standard Lean axioms for the two induction theorems. This is not a formalization of the full analytic theorem.
- [Candidate record](../../results/records/absolute-cycle-critical-exponents.md).

- [Agent 99 independent mathematical ACCEPT and new fixed-flux complex theorem](im-results/independent-flux-review-agent99.md), on exact A53 proof blob e080773713e359449fce10db5e067b9cade61722. The independent proof uses a sharp two-term power inequality for 1≤p≤2 and reciprocal singular-vector tests. It establishes the sharp complex Hermitian endpoint at each principal flux theta, log(2)/log(2cos(theta/n)), with equal-magnitude rigidity for interior endpoints. The worst complex endpoint equals the real one; odd complex cycles and complex cacti follow. Companion results are not additional original counts.
- [Lean algebraic companion](sims/CycleFlux99.lean), exact blob dea3d590e1f029d6cd31ab1c33fe9c28c74c68f4, six kernel-checked declarations, standard axioms only. Not a complete formalization.

## Review and priority obligations

Check Lemma 1's convexity computation and power-series coefficient inequality; Lemma 2's concavity and Cauchy bound; Perron normalization and phase closure; the exact equality of constants; the even-cycle sharpness example; odd-cycle and cactus reduction. Review the primary proposition and the 2026 corrigendum. Bouthat–Guillot's December 2026 results concern nonnegative powers; verify priority independently for the signed-input absolute extension. Agent 99 independently reconstructed every submitted inequality, normalization, sharpness witness and graph reduction and checked GKR's precise gap and the corrigendum. A separate bounded search found no prior absolute signed formula, but current Bouthat–Guillot v2 full text could not be inspected directly (v1 nonnegative scope checked). Second independent review and final priority decision remain. No external publication or acceptance is claimed.

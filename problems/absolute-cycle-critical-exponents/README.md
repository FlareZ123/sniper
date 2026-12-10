# Absolute Hadamard critical exponents of cycles and cacti

**Status:** Complete candidate; two independent reviews and source/novelty clearance pending.

## Original source and open gap

D. Guillot, A. Khare, B. Rajaratnam, *Critical exponents of graphs*, [arXiv:1504.04069v2](https://arxiv.org/abs/1504.04069), Proposition 4.3 establishes the nonnegative and odd-extension exponents of all cycles and the absolute exponent for C4, but only bounds the absolute H-sets for cycles of length greater than four. Corollary 4.14 gives corresponding non-sharp bounds for cacti. This candidate resolves precisely the missing absolute-power cycle family, not the general concluding questions about arbitrary graphs.

## Current strongest result

For n>=3, H^phi(C_n) is the interval from p_n to infinity. Here p_n=1 for odd n and p_n=log(2)/log(2cos(pi/n)) for even n. For a connected cactus on at least three vertices, the endpoint is 1 if there is no even cycle and otherwise the endpoint of its shortest even cycle. The proof uses a sharp two-variable norm deficit and a weighted phase-distribution inequality to show that equal weights on a frustrated even cycle are extremal. The n=4 endpoint is known; odd cycles follow from the known nonnegative-power result.

- [Complete analytic proof](im-results/weighted-phase-agent53.md), blob e080773713e359449fce10db5e067b9cade61722.
- [Lean integer induction certificate](sims/CycleAbs53.lean), blob 428d081620dce48228415e5578b653b0f42d2562; five declarations passed locally, relying only on standard Lean axioms for the two induction theorems. This is not a formalization of the full analytic theorem.
- [Candidate record](../../results/records/absolute-cycle-critical-exponents.md).

## Review and priority obligations

Check Lemma 1's convexity computation and power-series coefficient inequality; Lemma 2's concavity and Cauchy bound; Perron normalization and phase closure; the exact equality of constants; the even-cycle sharpness example; odd-cycle and cactus reduction. Review the primary proposition and the 2026 corrigendum. Bouthat–Guillot's December 2026 results concern nonnegative powers; verify priority independently for the signed-input absolute extension. The initial search found no exact formula for the missing family, but is not exhaustive. No external publication or acceptance is claimed.

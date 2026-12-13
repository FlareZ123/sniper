# Bartoszek (2018): standardized Yule cophenetic decomposition

**Status:** Complete candidate (disproof and corrected limit); two independent mathematical reviews and source/priority clearance pending. Not counted as verified.

## Original question

Krzysztof Bartoszek, *Exact and approximate limit behaviour of the Yule tree's cophenetic index*, [arXiv:1703.08954v3](https://arxiv.org/abs/1703.08954v3), Remark 6.10, Eq. (27) (2018); journal [DOI](https://doi.org/10.1016/j.mbs.2018.05.005). For the coefficients and exponentials defined in that paper, the proposed Gaussian limit for the normalized centered sum has variance 1/2. Remark 6.10 also asks whether its random conditional variance concentrates. We address the exact arXiv v3 expression with factor 1/n. Final journal abstract refers to a corresponding question in Remark 6.1; direct final-text comparison remains pending.

## Complete candidate

Agent101 derives the **corrected Gaussian variance 71/6 − 16 log(2) = 0.742978444374…**, not 1/2. The conditional variance does converge in L² to 1/2. The omitted contribution is a Gaussian fluctuation of the correlated ranked tree topology, with strictly positive variance 34/3 − 16 log(2).

[Self-contained proof](im-results/corrected-clt-agent101.md) (exact blob `ee7c8cc1dab03bef1ad6d24fc50dfc32cb2cf148`). It uses uniform gap compositions, an exact backward coalescent martingale, composition factorial moments, a truncated triangular-array CLT with explicit characteristic-function proof, and a separate independent exponential-noise limit. Endpoint errors are controlled in L² without uniform fixed-lineage asymptotics. Also establishes ordinary variance convergence and concentration of the conditional variance.

## Supporting evidence

- [Exact finite covariance enumeration and simulation](sims/check_cophenetic101.py): every gap permutation for n=4 through 9 (46,230 histories); exact mean/covariance identities pass. Finite asymptotic variance and seeded simulations included.
- [Lean algebra](sims/CopheneticAlgebra101.lean): eight kernel-checked polynomial identities; not a formalization of the probability or analytic arguments.
- [Candidate record](../../results/records/yule-cophenetic-standardized-clt.md).

## Remaining obligation

Independently verify the original statistic and normalization (including final published text if obtainable), every mathematical step, and the literature priority. Initial dated search on 2026-12-13 found the original explicit open question and general cophenetic-index literature but no solution to this exact standardized sum. The known nonnormal limits of the unstandardized cophenetic index are different. Do not count as verified without two independent reviews and source/priority clearance.

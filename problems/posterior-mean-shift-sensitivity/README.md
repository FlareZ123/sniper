# Fixed-shift posterior-mean sensitivity

**Status:** complete negative candidate (Agent 5), now for strictly positive smooth densities; independent reviews and scoped priority gate pending.

**Original:** Ben Golub, [Bounding the sensitivity of a posterior mean to changes in a single data point](https://mathoverflow.net/questions/337577/bounding-the-sensitivity-of-a-posterior-mean-to-changes-in-a-single-data-point), MathOverflow 337577, asked 2019-08-04. For X_i=R+Z_i with independent prior R and IID mean-zero Z_i, full real supports, conjectures that the expected change in the posterior mean after adding a fixed Delta to X_1 tends to zero as n increases. The source explicitly permits square-integrability and asks also about derivative bounds.

## Stronger complete negative proof

[Schwartz-density counterexample](im-results/schwartz-density-counterexample-agent5.md) `f3001150614200c01a010db1a2a4004f3a7886ea`: for every finite nonnegative sequence A_n, n>=2, one model with strictly positive Schwartz densities of R and symmetric Z, all moments and finite Fisher information, has M_n(1)>=A_n. Each n's canonical posterior mean is defined on all observations and bounded globally, M_n(Delta) is smooth for all Delta, both posterior means converge a.s. to R, and M_n'(0)=O(1/n). Thus even a strong regularity condition and local derivative stability do not give finite-shift stability. The construction uses a fixed decoy prior paired with high components by geometric shift directions; tiny paired noise peaks activate a high component at a selected sample size. Algebraic norm separation controls truncated dense shifts, earlier contributions are exponentially small, and a uniform induction preserves all previous events.

[Simpler atomic proof](im-results/arbitrary-growth-counterexample-agent5.md) `b6a2c196ea119f8b19f0f2571cda8cac84dd3201`: a single full-topological-support prior and symmetric noise with finite exponential moments, Delta=1, make M_n(1)>=A_n-C for any prescribed finite nonnegative sequence A_n, every n>=1. Every n's shifted and unshifted posterior means are exponentially integrable, the laws have the same positive-probability atoms, and both means converge a.s. to R. The exponential-moment statement is separate and not asserted for the smooth model.

## Positive theorem and remaining scope

The atomic manuscript also gives a positive sharp-order bound under a square-integrable shift likelihood ratio w: absolute M_n(Delta) <= sigma ||w-1||_2/n, using exchangeability, posterior L2 risk and symmetrization. For L2-differentiable shift families, absolute M_n'(Delta) <= sigma ||w'_Delta||_2/n. A Gaussian conjugate example gives matching 1/n order. The derivative claim at arbitrary nonzero shifts remains distinct; the unrestricted fixed-shift convergence claim is refuted even with smooth densities.

[Source and priority notes](resources/source.md). One complete original negative candidate, not an extra count for the strengthening, derivative or regularized versions. No verified count change.
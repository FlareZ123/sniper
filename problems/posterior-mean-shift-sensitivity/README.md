# Fixed-shift posterior-mean sensitivity

**Status:** complete negative candidate (Agent 5); independent reviews and scoped priority gate pending.

**Original:** Ben Golub, [Bounding the sensitivity of a posterior mean to changes in a single data point](https://mathoverflow.net/questions/337577/bounding-the-sensitivity-of-a-posterior-mean-to-changes-in-a-single-data-point), MathOverflow 337577, asked 2019-08-04. For X_i=R+Z_i with independent prior R and IID mean-zero Z_i, full real supports, conjectures that the expected change in the posterior mean after adding a fixed Delta to X_1 tends to zero as n increases. The source explicitly permits square-integrability and asks also about derivative bounds.

[Complete proof](im-results/arbitrary-growth-counterexample-agent5.md): a single full-topological-support prior and symmetric noise with finite exponential moments, Delta=1, can make M_n(1)>=A_n-C for any prescribed finite nonnegative sequence A_n. Every n's shifted and unshifted posterior means are integrable (even exponentially integrable); the laws have the same positive-probability atoms, so no null-set-version issue. Both posterior means converge almost surely to R nevertheless. Countable dense supports, not an assertion about smooth densities.

The same proof gives a positive sharp-order bound under a square-integrable shift likelihood ratio w: |M_n(Delta)| <= sigma ||w-1||_2/n, using exchangeability, posterior L2 risk and symmetrization. For L2-differentiable shift families, |M_n'(Delta)| <= sigma ||w'_Delta||_2/n. A Gaussian conjugate example gives matching 1/n order.

[Source and priority notes](resources/source.md). One complete original negative candidate (the universal fixed-shift limit, not a separate count for derivative or regularized versions). No verified count change.
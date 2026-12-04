# Sharp Schatten constants for sums of ordinary matrix moduli

**Status:** open for dimension-free 1<p<2; substantial analytic trace-endpoint partial theorems (Agent7), independent review and scoped priority pending. No verified-count increment.

Original target: Tang--Zhang [arXiv:2510.16846](https://arxiv.org/abs/2510.16846), Question 1.3, extends Lee's best-constant question to m summands. T. Zhang [arXiv:2603.01046](https://arxiv.org/abs/2603.01046) poses the dimension-sensitive problem. Find the least c_p(m,n), and its supremum c_p(m) over all n, in ||sum A_i||_p <= c ||sum |A_i|||_p, where |A|=(A* A)^{1/2} and ||.||_p is the Schatten norm.

## Existing work and exact scope

- p=1,2,infinity are known; the original closed formula is false for all m>=2 and 1<p<2 by [Pang](https://arxiv.org/abs/2608.18112), with [Zeng--Liu--Ratnavelu](https://arxiv.org/abs/2608.15558) giving another exact counterexample and positive results.
- [Evidence Press 15 Nov candidate](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) reports exact fixed-size constants for m>=n and the rank-one subclass for all 1<p<2, plus interpolation upper bound ((1+sqrt m)/2)^{1-1/p}. [2 Dec candidate](https://evidencepress.org/releases/schatten-strict-dimension-growth/) reports strict dimension growth for every 1<p<2 and Qiu's solution of the dimension-free p>=2 range. These are external prior results; their indexed technical summaries, not complete release packages, were retrieved. Do not count them as this project's solutions.
- The remaining original target is fixed m, unrestricted n, 1<p<2, including sharp endpoint coefficients and asymptotic dependence on m.

## Current analytic progress (4 December 2026)

[Exact variational endpoint theorem](im-results/endpoint-variance-agent7.md): for s=p-1 in (0,1/2], c_{1+s}(m) <= cosh(s arcosh(sqrt m)/(1-s))^{(1-s)/(1+s)}, strengthening the earlier bound. The exact limit of log c_{1+s}(m)/s^2 exists and equals Gamma_m=sup_{rho,E} (1/2) min_{B block-diagonal} tr rho(log rho-B)^2, with rho trace one and E pinching into m blocks of arbitrary finite sizes. The upper direction uses a dimension-uniform clipped, modular-frequency-banded predictor; the lower direction uses realization of Gram pairs and a second-order perturbation. Adding one coordinate strictly improves the variance of every positive definite block Gram with at least two blocks, giving Gamma_m>V_m/2 for all m>=2, where V_m=max_{x>=1}(m-1)x(log x)^2/(x+m-1)^2 is the rank-one endpoint variance. The upper is Gamma_m<=arcosh(sqrt m)^2/2. [Exact rational certificate](sims/variance_certificate.py): Gamma_2>.2223 versus V_2/2<.2197; gap>.0026. [50 complex random diagnostics](sims/variance_diagnostic.py) PASS. The value Gamma_m is still to be evaluated; this is a variational characterization, not the full interior constant.

[First weighted block pinching theorem](im-results/pinching-near-one-agent7.md): if m->infinity, s->0 and s log m->tau<infinity then c_{1+s}(m)->cosh(tau/2). If s log m->0, log c~s^2 log^2(m)/8; if s log m->infinity but s^2 log m->0, c~m^{s/2}/2. Real rank-one examples attain these joint asymptotics. [Diagnostics](sims/endpoint_check.py): 960 random block checks, 180 scalar comparisons PASS. The earlier finite-exponent upper bound is superseded by the improved bound above; its asymptotic conclusions remain valid.

## Next obligations

Independent mathematical and scoped priority review of both new proofs (especially the dimension-uniform approximation and exact second-order coefficient). Evaluate Gamma_m or narrow its interval, and exploit the Gram-pair formulation for the full interior constant. Do not repeat the externally reported rank-one or m>=n solution.

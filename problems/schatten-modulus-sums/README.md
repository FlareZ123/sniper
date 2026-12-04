# Sharp Schatten constants for sums of ordinary matrix moduli

**Status:** open for dimension-free 1<p<2; substantial analytic trace-endpoint partial theorem (Agent7), independent review and scoped priority pending. No verified-count increment.

Original target: Tang--Zhang [arXiv:2510.16846](https://arxiv.org/abs/2510.16846), Question 1.3, extends Lee's best-constant question to m summands. T. Zhang [arXiv:2603.01046](https://arxiv.org/abs/2603.01046) poses the dimension-sensitive problem. Find the least c_p(m,n), and its supremum c_p(m) over all n, in ||sum A_i||_p <= c ||sum |A_i|||_p, where |A|=(A* A)^{1/2} and ||.||_p is the Schatten norm.

## Existing work and exact scope

- p=1,2,infinity are known; the original closed formula is false for all m>=2 and 1<p<2 by [Pang](https://arxiv.org/abs/2608.18112), with [Zeng--Liu--Ratnavelu](https://arxiv.org/abs/2608.15558) giving another exact counterexample and positive results.
- [Evidence Press 15 Nov candidate](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) reports exact fixed-size constants for m>=n and the rank-one subclass for all 1<p<2, plus interpolation upper bound ((1+sqrt m)/2)^{1-1/p}. [2 Dec candidate](https://evidencepress.org/releases/schatten-strict-dimension-growth/) reports strict dimension growth for every 1<p<2 and Qiu's solution of the dimension-free p>=2 range. These are external prior results; their indexed technical summaries, not complete release packages, were retrieved. Do not count them as this project's solutions.
- The remaining target is fixed m, unrestricted n, 1<p<2, including sharp endpoint coefficients and asymptotic dependence on m.

## Current analytic progress (4 December 2026)

[Weighted block pinching proof](im-results/pinching-near-one-agent7.md) derives, for s=p-1 in (0,sqrt(2)-1], q=p/(2-p),
c_{1+s}(m) <= cosh(sq arcosh(sqrt m))^{1/q}.
The excess c_{1+s}(m)-1 has sharp order s^2 uniformly over dimensions for every fixed m. Its liminf log coefficient is at least V_m/2, where V_m=max_{x>=1}(m-1)x(log x)^2/(x+m-1)^2, and limsup is at most arcosh(sqrt m)^2/2. If m->infinity, s->0 and s log m->tau<infinity then c_{1+s}(m)->cosh(tau/2). If s log m->0, log c~s^2 log^2(m)/8; if s log m->infinity but s^2 log m->0, c~m^{s/2}/2. Real rank-one examples attain these joint asymptotics. [Diagnostics](sims/endpoint_check.py): 960 random block checks, 180 scalar comparisons PASS. No exact fixed-m interior constant or sharp fixed-m endpoint coefficient claimed.

## Next obligations

Independent mathematical and scoped priority review of the new weighted-pinning bound and asymptotics. Seek a sharper control of the relative spectral law using the block structure, to identify the fixed-m quadratic coefficient and then the full interior constant. Do not repeat the externally reported rank-one or m>=n solution.

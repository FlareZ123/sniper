# Schatten sums of moduli: higher-rank gap below 2

**Status:** active, analytic partial theorem; independent review and novelty assessment pending.

Let c_p(m) be the dimension-independent optimal ratio ||sum A_i||_p / ||sum |A_i|||_p, and d_p(m) its restriction to summands of rank at most one. The exact constant question originates in Tang–Zhang [arXiv:2510.16846](https://arxiv.org/abs/2510.16846), generalizing Lee's two-matrix problem. Their proposed formula is externally refuted below 2 ([Zeng–Liu–Ratnavelu](https://arxiv.org/abs/2608.15558), [Pang](https://arxiv.org/abs/2608.18112)). The distinct rank-gap question asks whether c_p(2)>d_p(2) for every 1<p<2; [Evidence Press, specialist summary, open question 3](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/) explicitly records it as unresolved in November 2026 (accessed Dec 2). The unrefereed release reports the exact rank-one bound and higher-rank gaps at nine isolated exponents 11/10 through 17/10. Full manuscript priority comparison remains pending.

## Current strongest result

[Agent 7 proof](im-results/near-one-rank-gap-agent7.md): for every 1<p<=1+10^-6, a real 3x3 pair of ranks 1 and 2 strictly exceeds every rank-one pair in any dimension. Uniform Holder upper bound and rational PSD splitting with skew rotations yield second-order coefficients <=15625/70688 and >0.2222946646678 respectively. Explicit Taylor estimates give the interval, not merely pointwise numerical evidence. [Exact rational checker](sims/check-near-one-agent7.py) verifies the logarithmic constants and margin. Independent mathematical reviews, formal verification, and full-source novelty checks remain pending.

Next obligations: bridge the gap from the trace endpoint to the nine published individual exponents, examine the p→2 endpoint, and determine whether the gap is universal. The exact constant remains unresolved; no increment to the verified original-problem count.

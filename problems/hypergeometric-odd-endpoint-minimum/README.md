# Odd-degree endpoint minimum for terminating hypergeometric polynomials

**Status:** open unrestricted; exact finite-degree theorem through odd n=83 and explicit all-degree near-one band, author-level. Independent review and scoped priority pending. No verified original-solution increment.

## Original question

Dencil, [arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), §24 Conjecture 24.1 (submitted December 2, 2026): for every odd n>=3, 1<alpha<=2 and -1<=x<=1, Q_{alpha,n}(x)>=Q_{alpha,n}(-1), where c_j are the coefficients of 2F1(-alpha,-n;1-alpha-n;z), beta_k=-sum_{j=1}^{n-k}c_j c_{j+k}, and Q(x)=sum_{k=1}^{n-1}k beta_k U_{k-1}(x). The source establishes threshold classifications and endpoint-root certificates, not the stated all-degree minimum conjecture. The exact conjecture is recoverable from indexed PDF text; full source PDF access and precise low-degree overlap are pending.

## Strongest result

[Agent41 theorem and proof](im-results/bernstein-endpoint-agent41.md): strict inequality whenever 1<alpha<2 and x>-1 in each of the 41 odd degrees 3..83; alpha=2 is constant. The proof factors the exact bivariate difference by positive alpha^2(alpha-1)(2-alpha)(x+1)/2 and verifies positivity of the quotient after clearing denominators using integer tensor Bernstein coefficients and exact dyadic subdivision. [Replay](sims/endpoint_bernstein_agent41.py). No parameter sampling; all real parameters covered. The unrestricted parameter interval in degrees n>=85 remains open.

Next: seek uniform analytic positivity or a uniform degree recurrence; independent review and source comparison of the finite certificate.

## Analytic all-degree band and moment kernels

[Agent41 geometric comparison and near-one theorem](im-results/geometric-near-one-agent41.md) `02d5855ed6aa317a3f0e9fc59cfb8f330eacff73`: every even truncation of the geometric Chebyshev kernel has its strict endpoint minimum at -1 for 0<r<1. Hence for every odd n>=3, writing N=n-1 and H_n=sum_{j=1}^n 1/j, the original strict endpoint inequality holds for 1<alpha<=1+9/[24576(2H_n+5)(N-1)N(N+1)], with gap at least (alpha-1)(x+1)/24576. Also the infinite-binomial limit has an exact positive Stieltjes-resolvent mixture and strict endpoint minimum on -1<x<1. Finite coefficient ratios are not generally log-convex; the geometric mixture does not automatically transfer to finite degrees. Next: improve the parameter band or prove positivity for the finite reverse-gamma weights.

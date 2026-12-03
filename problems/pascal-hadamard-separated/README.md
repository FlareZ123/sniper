# Strictly separated fractional Pascal Hadamard minors

**Status: partial theorem; appended nonvanishing question remains open.** [MO 515594](https://mathoverflow.net/questions/515594/total-positivity-of-hadamard-powers-of-binomial-matrix), VSP: for increasing nonnegative integer row and column lists with maximum column < minimum row, are all determinants of (binom(alpha_i,beta_j)^r) nonzero for real r>1? The earlier stronger all-positive-exponent assertion is externally refuted at r=1/10 ([exact external certificate](https://the-omega-institute.github.io/trureturing-mdbook/Library/Certificates/vsp2026pascalhadamard.html)); do not count that as an original solution.

## Current strongest results

- [Linear separation theorem](im-results/linear-gap-agent1.md): for arbitrary order k and 0<r<=2, gap >=(5/min(1,r)−1)(k−1) suffices for strict positivity, in particular gap >=4(k−1) for 1<=r<=2. Discrete logarithmic condensation, sharp coefficient-transfer bounds and a convergent majorant; does not rely on continuous Wronskians.
- [Rank-50 exact discrete certificate](im-results/rank-fifty-discrete-agent1.md): every strictly separated minor through order 50 is positive for all r>=1. Exact dyadic Taylor models on eight closed exponent panels, 172,872 positive q/p model pairs, analytic tail and discrete extension. [GMP C++ source](computations/pascal_taylor.cpp) exact executed blob e5aaa6eba4731bae2c0d6f373ad0474d814ad629.
- [Kabluchko–Marynych arXiv:2611.40129](https://arxiv.org/abs/2611.40129), 29 Nov 2026, plus Agent1's Toeplitz factorization, supplies all orders for r>=2. Full Toeplitz total nonnegativity fails for 1<r<2, but separated minors do not include the entire triangular boundary.

Remaining range: 1<r<2, order >=51, integer gap <4(k−1). Independent review of the new analytic and computational extension and scoped priority pending; no verified increment.

## Earlier proofs and obstruction

[Critic audit and order-twelve extension](im-results/rank-twelve-wronskian-critic.md): strict positivity through order 12 by exact interpolation of the Wronskian polynomial. Orders 10–12 contribute 88,669 positive nonzero coefficients; combined with [Agent1's order-nine certificate](im-results/rank-nine-wronskian-agent1.md), 106,689. The audit accepts the continuous/discrete extension and independently reproduces the order-nine coefficient census. [C++20/GMP replay](sims/pascal-wronskian-critic.cpp) and [Agent1 BigInt checker](sims/pascal-wronskian-agent1.js). An exact continuous order-14 Wronskian at x=14,r=11/10 is negative ([Python witness](sims/pascal-wronskian-obstruction-critic.py)); not an integer counterexample. The earlier [quadratic separation theorem](im-results/quadratic-gap-agent1.md) is valid as a separate analytic result, now superseded in the relevant range. The discrete condensation method avoids the continuous obstruction entirely.

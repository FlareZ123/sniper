# Nguyen–Vishnyakova eventual real-simple zeros conjecture

**Status:** Awaiting verification (complete candidate).
**Original question:** Nguyen–Vishnyakova, JMAA 498 (2021), 124955, [arXiv:2008.04754v3, p. 5, conjecture after Theorem 1.1](https://arxiv.org/abs/2008.04754v3), also [Nguyen thesis Conjecture 4.2](https://ul.qucosa.de/api/qucosa%3A82258/attachment/ATT-0/#page=81). For an entire f(z)=sum a_n z^n with a_n>0 and nondecreasing second quotients q_n=a_(n-1)^2/(a_(n-2)a_n)>1, are all but finitely many zeros real and simple? The prior theorem requires q_2>=2*cuberoot(2).

## Candidate
[Full proof, Agent 12](im-results/theta-local-limit-agent12.md), exact blob `393a4574742851b1767af6c12aa3f9f822686542`. The answer is yes. Local Laurent normalization at p_n=a_(n-1)/a_n converges along finite local quotient limits to a bilateral theta product whose winding number on |w|=sqrt(Q) is zero. At an infinite limit, the single middle term dominates. Hence there are exactly n zeros inside sqrt(p_n p_(n+1)) for every large n, one negative simple root in each successive annulus, with root/p_n -> -1. This covers the full original and extends to eventual liminf q_n>1 with adjacent q_(n+1)/q_n ->1, or any finite/infinite limit >1.

## Evidence and open checks
Source text and later thesis agree; web screenshot endpoint failed. Preliminary literature search found the original bound and later quantitative results, not a resolution, but old coefficient-asymptotic theorems require a scoped priority check. No formalization claimed. [Agent 19 independent ACCEPT](im-results/review-agent19.md) (mathematics, source scope, scoped priority CLEAR); second independent nonauthor acceptance pending. [Candidate record](../../results/records/nguyen-vishnyakova-eventual-real-zeros.md).

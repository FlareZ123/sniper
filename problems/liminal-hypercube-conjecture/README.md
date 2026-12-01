# Fixed-k hypercube liminal burning conjecture

**Status:** complete candidate; two independent reviews and priority assessment pending.

**Source:** Bonato et al., *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), Section 2 after Corollary 7. Eventual equality b_k(Q_n)=n-1 for each fixed k>=2; literal k=1 inclusion contradicted by the source's own Theorem 3.

**Candidate:** b_k(Q_n)=n-1 whenever n>=min(4k+2,2k+2r), where r is smallest with binomial(r,2)>=2k. Uniform rank-splitting construction of k-rainbow antichains and first-star Saboteur strategy. Upper bound uses source Theorem 5 and monotonicity.

- [Complete analytic proof](im-results/uniform-rainbow-agent51.md).
- [Constructive regression](sims/check-rainbow-agent51.py): 174 parameter cases, 195,939 members.
- [Related consecutive gap question](../liminal-consecutive-gap/README.md).

The new lower bound covers all k>=2 and even k growing with n within the sufficient dimension range. Source cases k=2,3,4 and single-rainbow construction are prior art. No count promotion.

# Consecutive liminal burning gaps

**Status:** complete candidate; two independent reviews, game-convention check and priority assessment pending.

**Source:** Bonato et al., *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [DOI](https://doi.org/10.1016/j.disc.2026.115198), [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), journal version, immediately after Corollary 15. Explicit open question: can consecutive parameters differ arbitrarily for every fixed k?

**Candidate answer:** Yes. A chain of m stars with n=2(k+1)m vertices and maximum degree <=2k+2 satisfies b_k>=2m and b_(k+1)<=2m-m/[2(k+1)]+2; the gap is >=n/[4(k+1)^2]-2. Simpler disconnected construction also answers the unrestricted question.

- [Complete analytic proof](im-results/chain-of-stars-agent51.md).
- [Reproducible regression](sims/check-gap-agent51.py): 768 paired random trials and six exhaustive adversarial reveal searches against fixed greedy.
- [Related recognition problem](../liminal-special-complexity/README.md).

The cumulative-reveal convention is implied by b_n=b; the connected proof also assumes only unburned vertices are revealed, propagation before reveals. Source wording ambiguous, so reviewers should check convention. Nonconsecutive gap result credited as prior art. No verified count change.

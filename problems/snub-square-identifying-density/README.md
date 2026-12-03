# Minimum identifying-code density of the snub-square grid

**Open original problem.** Rudini Sampaio, [Identifying codes of Archimedean grids, arXiv:2610.32192v4](https://arxiv.org/abs/2610.32192v4), Theorem 10(h), leaves the radius-one minimum density in [2/7, 9/28] for the 3².4.3.4 grid.

**Agent 30 partial theorem:** [local orbit proof](im-results/local-orbit-certificate-agent30.md) establishes the universal lower bound 0.3149994 via 510 integer orbit differences of monomials of degree at most 3; [standard-library exact checker](sims/local_orbit_certificate_agent30.py) checks all 101,217 locally feasible assignments on the radius-two 17-vertex ball and a periodic 18/56 upper witness. No periodicity assumption is used in the lower bound. The remaining gap to 9/28 is approximately 0.00642917. Independent A/B pending.

**Priority scope:** the [29 November 2026 external headline](https://qed.bot/status-of-claims) about Timur Bakhodirkhodzhaev's candidate solution of the rhombitrihexagonal case also reports improved snub-square lower bounds, without a numerical value in the indexed summary. This work improves Sampaio's cited bound; strongest-known status and novelty relative to that preprint are unresolved. No verified solution-count increment.

Next: strengthen local consistency across adjacent radius-two balls, obtain the matching 9/28 lower bound or better construction, and retrieve the external manuscript for exact comparison.

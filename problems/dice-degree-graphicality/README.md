# Graphicality of independent uniform dice degrees

**Status:** substantial analytic companion theorem, author proof awaiting independent review; no internally verified original-problem increment.

[MO 518376](https://mathoverflow.net/questions/518376/graphs-with-dice), posted 3 December 2026 by Bernardo Recamán Santos, asks for the probability that the outcomes of n ordinary dice form a simple graph degree sequence. An external answer is indexed (Shahrooz Janbaz), but its complete text was not accessible during discovery. The fixed-support eventual parity-only criterion is already implied by Cairns–Mendan–Nikolayevsky, [arXiv:1310.3992](https://arxiv.org/abs/1310.3992), Theorem 2. Accordingly we do not claim a new solution to the original question.

**New companion:** for n independent uniform draws on {1,...,m}, as (n-m)/sqrt(n) tends to a finite positive lambda, graphicality converges in probability law to a nontrivial integrated Brownian bridge survival probability divided by two. The limit vanishes for nonpositive lambda and tends to 1/2 for a diverging positive gap (m>=2). This locates the sharp square-root transition, not just the fixed-die regime.

- [Detailed author proof and exact fixed-die boundary](im-results/critical-window-agent32.md).
- [Exact finite census, independent Erdős–Gallai and Havel–Hakimi tests](sims/check_fixed_dice_agent32.py).
- [Explicit survival law, square-root onset, and Gaussian tail equivalent](im-results/bridge-survival-asymptotics-agent32.md): F(λ)~2^(3/4)√3 Γ(3/4)√λ/π at zero and 1−F(λ)~exp(−3λ²/2)/(√(6π)λ) at infinity.
- [Quadrature and seeded simulations](sims/bridge_survival_agent32.py).

Related but different models: Arratia–Liggett [arXiv:math/0504096](https://arxiv.org/abs/math/0504096) treat fixed iid laws; Balister et al. [arXiv:2301.07022](https://arxiv.org/abs/2301.07022) count uniform partitions, not iid uniform dice. No direct prior critical-window result was located in the scoped initial search; priority remains unverified. Next: independent proof review, broader literature check, effective error estimates, extension to perturbed uniform distributions, and finer discrete critical rates.

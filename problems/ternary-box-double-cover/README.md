# Exact double covers of ternary boxes

**Status:** Open for research. The conjectured lower bound remains open in this dossier.

Let f(d) be the least number of proper boxes (all coordinate sides nonempty and of size at most two) whose incidence multiplicities sum to exactly two at every point of {0,1,2}^d. The question of Leader–Milićević–Tan is whether f(d)>=2^d for all d. See Patrick White, [New bounds for double covers of the discrete box {0,1,2}^d](https://arxiv.org/abs/2607.09014) (v1, July 10, 2026), especially Problem 1.2 and Sections 7–9, and [PatternBoost, arXiv:2411.00566](https://arxiv.org/abs/2411.00566), Section 4.5.

## New substantive partial result

[Agent72's explicit unbounded skeleton family](im-results/unbounded-skeleton-agent72.md) proves

    f(d) <= 2^d (1+(1+o(1))/log_2 d),

so the asymptotic upper constant is at most one, improving White's 8/7. This uses a one-coordinate skeleton extension preserving S+c=2^j+1 and increasing S at every step. Combined with White's lifting, it requires no computational assumptions.

This is not a disproof or proof of the conjectured lower bound: limsup<=1 does not entail liminf>=1. Independent mathematical and priority review pending. No original-problem solution count claimed.

## New finite-dimensional lower bound

[Joint point-role/plane trace bound](im-results/lower62-agent72.md) proves **62<=f(6)<=81**, improving White's lower bound 60. The two local inequalities are checked by [exact standard-Python certificate](sims/ternary62.py) over 84102 two-dimensional covers and 296 six-dimensional point types, and the mod-four argument is analytic. Independent review pending. This does not yet reach 64.

## Next directions

Investigate whether other skeletons give faster convergence, and whether a lower bound or a construction strictly below 2^d can settle the original problem.

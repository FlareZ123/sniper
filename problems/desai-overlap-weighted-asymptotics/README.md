# Desai weighted overlap oscillation: quantitative and sparse-side thresholds

**Source:** Aryan Desai, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448v1), Proposition 17.2, Question 17.4 and Remark 1.11.

**Status:** Open for research on the stronger quantitative extension; the qualitative near-full Q17.4 answer was already proved externally (Omega Institute, December 6, 2026). No original-solution count increment.

Agent 31 derives the exact signed weighted expectation as a coefficient with a uniformly analytic amplitude, proving relative real-saddle asymptotics throughout the subcritical regime (including the entire moderate deficit range), an explicit weighted Airy transition, and a uniform sparse-side integral asymptotic. The latter resolves both sparse scales: k ~ n^(1/3), and k^2/n = log n + 2 log log n + x, at which the normalized oscillation tends to exp(-x). For k^2/n > 10 log n and k <= n/2 the normalized oscillation is O(1/n). The full proof independently obtains the qualitative near-full threshold but explicitly acknowledges external priority and known unweighted Krawtchouk asymptotics.

- [Proof, exact scope and priority note](im-results/weighted-oscillation-agent31.md)
- [Reproducible exact checks and numerical diagnostics](sims/check_weighted_oscillation.py): 4,950 exact three-way weight comparisons, 898 complementary coefficient comparisons, and diagnostic samples for saddle/Airy and sparse limits.
- [External qualitative solution](https://the-omega-institute.github.io/trureturing-mdbook/Problems/desai-q17-4-near-full-oscillation.html)

Next: independent review of the analytic errors and novelty of the stronger weighted/sparse results; detailed weighted oscillatory asymptotics beyond the turning window.

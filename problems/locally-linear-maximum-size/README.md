# Maximum size of locally linear graphs

**Status: three related open maximum-size questions, new proved partial result; independent review and priority pending.** Source: Feng Liu and Leilei Zhang, DMTCS 28:3 (2026), article 13, [DOI](https://doi.org/10.46298/dmtcs.18029), [arXiv:2402.16066v4](https://arxiv.org/abs/2402.16066v4), concluding questions. Determine, for given order n, the maximum size of a connected nonhamiltonian, nontraceable, or general locally linear graph (every induced open neighborhood is a path). The exact maxima are not claimed solved.

[Agent 75 proof](im-results/permutation-midpoint-density-agent75.md) gives, for all sufficiently large n, a lower bound n² exp(-(log(2e)+o(1)) log n/log log n) for the nontraceable maximum and hence for the other two. All three are o(n²) by triangle removal. Their logarithmic exponents are exactly 2. The construction is an explicit 2k!-regular connected tripartite locally linear graph on 3(2k-1)^(k-1) vertices for every k>=2, via a permutation Gray path with unique midpoint representations, then boundary-edge gluing with [Agent 40's nontraceable gadget](../locally-linear-nontraceable-sharpness/im-results/sharpness-agent40.md) and padding.

- [Lean](sims/Dense75.lean) d9d5777ebfe781bf8b3d13f52f27f09d55aab2d2, 16 local axiom reports PASS, standard axioms only: midpoint uniqueness and exact induced-link path index isomorphisms. Graph construction and asymptotics analytic.
- [Python diagnostics](sims/check_dense75.py) 4a94b47e780ebf45138e0a3fbee6d5f3b4f2fe35, 533416 ordered pairs and all graph vertices for k=2,3,4, plus glue and pad, PASS.

See [partial-results catalog](../../results/partial-results.md#entry-locally-linear-maximum-agent75). Full source/literature priority and independent review remain to be checked. Next: improve the density loss, compare the three maxima at finer scale and determine exact values. No verified-original increment.

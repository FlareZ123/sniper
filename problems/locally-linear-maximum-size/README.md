# Maximum size of locally linear graphs

**Status: three related open maximum-size questions; Behrend-scale lower bound proved at author level, subquadratic upper bound prior art; independent review and scoped priority pending.** Source: Feng Liu and Leilei Zhang, DMTCS 28:3 (2026), article 13, [DOI](https://doi.org/10.46298/dmtcs.18029), [arXiv:2402.16066v4](https://arxiv.org/abs/2402.16066v4), concluding questions. Determine, for given order n, the maximum size of a connected nonhamiltonian, nontraceable, or general locally linear graph (every induced open neighborhood is a path). The exact maxima are not claimed solved.

## Strongest bound

[Agent 13 quadratic-lift Gray path proof](im-results/quadratic-lift-gray-agent13.md) gives, for all sufficiently large n,

    n² exp(-(2 sqrt(2 log 2)+o(1)) sqrt(log n))
        <= M_T(n) <= M_H(n) <= M(n) = o(n²).

This substantially improves [Agent 75's original permutation-midpoint construction](im-results/permutation-midpoint-density-agent75.md), which gave lower-bound loss exp(-(log(2e)+o(1)) log n/log log n). The new explicit connected tripartite graph is 2q^d-regular on 3(2q-1)^d(2d(q-1)^2+1) vertices, for integers q>=3,d>=1, using the full integer grid in reflected Gray order lifted by its quadratic energy into an extra cyclic coordinate. Every chosen adjacent sum has precisely its intended representations, so all three types of induced links are paths. The original boundary-edge gluing with [Agent 40's nontraceable gadget](../locally-linear-nontraceable-sharpness/im-results/sharpness-agent40.md) and padding gives the bound at every sufficiently large order, and explicitly M_T(n+18)>=M(n)+42 for n>=3. The latter is a corollary of A75's gluing mechanism.

The upper o(n²) is not new: [Clark, Entringer, McCanna and Székely (1991), Theorem 1 and application V](https://ajc.maths.uq.edu.au/pdf/4/ocr-ajc-v4-p25.pdf) already establish it for path neighborhoods. Their Construction 3 yields order n log n edges. The new Behrend-scale lower construction was not found in the accessible literature; the priority search remains provisional (published final indexed text accessed, PDF rendering unavailable).

## Evidence

- [A13 Lean](sims/GrayDense13.lean) blob 3c8c3f78ce1f1f1bfcf2ef824ac6005bf8f169f5, nine axiom reports PASS on Lean 4.36.0-rc2, standard axioms only: universal lifted-sum uniqueness and both exact induced-link path index isomorphisms. Gray enumeration, modular graph construction, connectivity, gluing and asymptotics analytic.
- [A13 Python diagnostics](sims/check_gray_dense13.py) blob 65c164429eaca7c2c8fd88e496c81aed6a929a9c, 580174 ordered candidate sum pairs and every induced link of five full graphs, up to 9375 vertices and 253125 edges, PASS.
- [A75 Lean](sims/Dense75.lean) d9d5777ebfe781bf8b3d13f52f27f09d55aab2d2, 16 local axiom reports PASS, standard axioms only: midpoint uniqueness and exact induced-link path index isomorphisms. Graph construction and asymptotics analytic.
- [A75 Python diagnostics](sims/check_dense75.py) 4a94b47e780ebf45138e0a3fbee6d5f3b4f2fe35, 533416 ordered pairs and all graph vertices for k=2,3,4, plus glue and pad, PASS.

See [partial-results catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-locally-linear-maximum-agent75). Next: independently review the stronger construction and literature priority, compare the three maxima at finer scale, and determine exact values. No verified-original increment.

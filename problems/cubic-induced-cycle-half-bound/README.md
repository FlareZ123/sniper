# Induced-cycle half-bound in cubic graphs (Henning–Joos–Löwenstein–Sasse)

**Original question.** Conjecture 1, section 5 of Henning, Joos, Löwenstein and Sasse, [Induced cycles in cubic graphs](https://arxiv.org/abs/1406.0606), DOI [10.1007/s00373-016-1713-z](https://doi.org/10.1007/s00373-016-1713-z): every cubic graph of order n has an induced 2-regular subgraph of order at least n/2. The conjecture is cited as open in [arXiv:2608.17851](https://arxiv.org/abs/2608.17851). Related domination-gap Problem 19 has its separate [existing dossier](../cubic-induced-cycle-domination-threshold/README.md); the half-bound is a distinct original question.

**Status:** open unrestricted; author-level partial analytic theorem, independent review and priority pending. No verified count change.

[A62 mixed triangle–square theorem](im-results/mixed-factor-agent62.md): every bridgeless simple cubic graph with a spanning factor of triangles and squares has an induced 2-regular subgraph of order at least n/2, constructible by a weighted perfect matching and a Hall matching. Balanced external marginals via Edmonds' perfect-matching polytope and odd-cut proof, then exact port lift. Covers mixed factors not covered by the pure triangle or pure square results; credit [A25 square-factor companion](../cubic-induced-cycle-domination-threshold/im-results/square-factor-agent25.md). [Diagnostic](sims/mixed_factor_agent62.py) passed 240 configurations (205 mixed, 69 quotient loops, 577 bad squares; n<=90).

**Next:** independent mathematical review, bounded priority search, bridges and longer factor cycles. Do not treat this partial result as a complete original solution.

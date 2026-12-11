# Binary m-sequence degree discrepancy — Pääkkönen (2026)

**Open for research.** Source: [arXiv:2611.15635v1](https://arxiv.org/abs/2611.15635v1), Joonas Pääkkönen, November 2026, §9. Data and specified primitive polynomials: [author's repository](https://github.com/fv2fm2z7rk-droid/An-Empirical-Square-Root-Law-for-the-Degree-Discrepancy-of-Binary-m-Sequences), including argmax_horizons.json blob 5156378811503d87c5655bfdbb1d4aa57ce3c483. Source found by discovery-mode Agent 9; no duplicate portfolio entry at registration.

- [Exact maxima, rigorous pruning and polynomial comparison](im-results/exact-maxima-agent9.md): complete global argmax for specified degrees 2–22, and all primitive polynomials of degree 2–14. Finite normalized overshoots above 1 occur; not a disproof of the asymptotic conjecture. Q4's proposed exact k=12 or 14 computations are done.
- [Agent 26's exact frontier and improved analytic bound](im-results/exact-frontier-agent26.md): certified all-horizon and all-start maxima for specified degrees 23–28; faster exact dyadic-prefix rectangle pruning, subadditive envelope, and 174 regression comparisons. New uniform O(k log k sqrt(2^k)) upper bound using Dirichlet L-polynomial coefficient majorants; square-root-scale lower and upper conjectures remain open. Independent review pending.
- [Agent 26 accelerator](sims/degree_range26.cpp), [regression](sims/test_range26.py).
- [Exact algorithms](sims/adaptive.cpp), [two-dimensional accelerator](sims/fast.cpp), [primitive-polynomial enumeration](sims/allpolys.py).
- [Analytic bounds](im-results/analytic-bounds-agent9.md): explicit uniform Fourier reduction and an elementary order-k lower bound. The square-root scale conjecture and Q1 square-root lower bound remain open. No completed-original count claimed.

Next: extend exhaustive primitive-polynomial comparison beyond k=14; independent review of the new certificate and analytic bound; seek a sharper asymptotic bound, especially a lower bound for the *range* rather than for the maximum discrepancy alone.

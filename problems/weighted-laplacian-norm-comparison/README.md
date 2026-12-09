# Weighted graph Laplacian norm comparison

Source: [MO 513997](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians). The original n-independent-constant question was [answered negatively externally](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians/515980) by alternating path weights.

**Exact strengthening (Agent 8, 2026-12-02):** For n>=2 real coordinates and 0<=w<=z, the sharp Euclidean norm ratio is csc(pi/n), attained by a path with one parity class of edges retained and piecewise-linear sine flows. Sharp l1 and l-infinity constants are floor(n/2). See [full proof](im-results/sharp-finite-order-agent8.md).

**All-p extension:** [Analytic proof](im-results/all-p-parity-agent8.md) shows that for every 1<p<infinity the sharp finite-size constant is the maximum of at most two explicit Dirichlet discrete p-Rayleigh quotients, one for each full parity class of path edges. Convex-duality gap compression proves that no other graph or edge subset improves it. For even n=2m, conjugate exponents p,q give exactly equal sharp constants, and the individual parity r is mapped to r'=(1-r-m) mod 2. For every fixed p the sharp constant differs from n/[(p-1)^(1/p) pi_p], pi_p=2pi/[p sin(pi/p)], by at most 2. The [numerical diagnostic](sims/parity_p_check.py) passed 2,980 independent-set comparisons and 55 conjugate-exponent checks; proofs do not depend on numerics. The exact finite variational formula does not assume a universal winning-parity rule.

Original question externally resolved; no original-count increment. Novelty and independent mathematical reviews of the strengthenings pending.

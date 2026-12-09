# Nonconvex continuous cut-distance-identifying graphon polynomials

**Status:** Literal Problem 3.19 prior-implied (no original count); substantially stronger author-level sharp theorem, independent review pending.

Doležal–Grebík–Hladký–Rocha–Rozhoň, JCTA 189 (2022), 105615, [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5), Problem 3.19 p.36 asks for an L1-continuous, cut-distance-compatible but nonconvex graphon parameter. Edge-density preservation already gives the literal example minus the square of edge density; source Fact 2.20. No separate original count.

[Agent 1 manuscript](im-results/sharp-cycle-polynomial-agent1.md) proves the exact cones for Phi=a*t(C4,W)^2+b*t(C8,W): compatible iff a>=0,a+b>=0; identifying iff a>=0,a+b>0; convex iff a>=0,6a+7b>=0. In particular (a,b)=(8,-7) is a globally cut-Lipschitz, strictly identifying, nonconvex polynomial, even at the midpoint of two versions in a common upper envelope. Degree eight is minimal among positive-degree homogeneous polynomials solely in simple even-cycle densities. A separate (128,-127) rank-one witness matches the source's Example 3.18. Spectral order from the source, explicit eigenvalue calculations and a sharp sum-of-squares Hessian identity.

**Formal evidence:** [HessianGraphon1.lean](sims/HessianGraphon1.lean), Lean 4.36.0-rc2 local PASS; arbitrary-length rational Hessian sum-of-squares and exact witness numerator, only standard axioms. Analytic graphon bridge not fully formalized. Independent mathematical review and scoped priority for the stronger classification pending; no verified-count update.

Exact manuscript blob `b45d0b2f9a33715818b8a074481227668cf9eb49`; Lean blob `2cab8413a02b1d76aca2ce2ed357b1beacaa1ece`.

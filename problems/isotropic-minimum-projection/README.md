# Dimension-free minimum projection of an isotropic convex body

**Status: open candidate; active investigation.** No complete proof or counterexample is established here.

Find an absolute constant C, independent of n and B, such that every convex body B in R^n, n>=2, with centroid 0 and covariance I has a unit vector xi satisfying |P_(xi-perp) B|_(n-1) <= C |B|_n.

**Original source:** Alexander Shamov, [MathOverflow 155728](https://mathoverflow.net/questions/155728/how-large-are-the-smallest-area-projections-of-a-high-dimensional-convex-body), asked 26 January 2014; no answers as of 14 December 2026. [Left to Solve catalogue](https://lefttosolve.com/p/mo-155728) also lists the same formalized target as open. This is status evidence, not exhaustive novelty clearance.

**Relevant literature:** Alonso-Gutierrez, Bastero, Bernues and Wolff, *On the isotropy constant of projections of polytopes*, JFA 258 (2010), 1452-1465, [DOI](https://doi.org/10.1016/j.jfa.2009.10.019), Corollary 5.1 compares isotropic constants of hyperplane projections with the original body. Their displayed estimate (5.13) loses (c/n)^(1/n), which becomes a polynomial loss after taking the (n-1)-st power; comparability alone does not give the required dimension-free projection/volume ratio. The 2026 slicing-conjecture resolution reported by Klartag-Lehec and Bizeul does not by itself remove this precision gap; see [2026 section/projection paper](https://link.springer.com/article/10.1007/s12220-026-02388-y). Koldobsky, [Stability inequalities for projections](https://arxiv.org/abs/1506.04290), treats projection bodies and related surface-area bounds, not this arbitrary-body assertion.

**Repository distinction:** This is not the existing minimum-projection/maximum-central-section problem. That target has a different denominator and lacks the covariance-isotropic constraint; its unconstrained examples do not settle this question.

**Partial theorem:** If B has an orthogonal hyperplane-reflection symmetry, the desired bound holds with C=1/sqrt(2). See [the proof](im-results/reflection-symmetric-subcase.md). The general obstruction is that non-centered fibers contribute midpoint variance in addition to within-fiber variance. A direction with controlled midpoint variance, or an isotropic counterexample family, remains to be found.

No Lean certificate or independent review is claimed. No complete solution count is affected.
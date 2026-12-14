# Dimension-free minimum projection of an isotropic convex body

**Status: open candidate; active investigation.** No complete proof or counterexample is established.

Find an absolute constant (C), independent of (n) and (B), such that every convex body (B\subset\mathbb R^n), (n\ge2), with centroid (0) and covariance (I) has a unit vector \(\xi\) satisfying
\[
|P_{\xi^\perp}B|_{n-1}\le C|B|_n.
\]

**Original source:** Alexander Shamov, [MathOverflow 155728](https://mathoverflow.net/questions/155728/how-large-are-the-smallest-area-projections-of-a-high-dimensional-convex-body), asked 26 January 2014. The question page has no posted answer; [Left to Solve](https://lefttosolve.com/p/mo-155728) also lists the formalized target as open. This is dated status evidence, not exhaustive novelty clearance.

**Relevant literature:** Alonso-Gutierrez, Bastero, Bernues and Wolff, *On the isotropy constant of projections of polytopes*, JFA 258 (2010), 1452-1465, [DOI](https://doi.org/10.1016/j.jfa.2009.10.019), Corollary 5.1 compares isotropic constants of hyperplane projections with the original body. Its displayed estimate (5.13) incurs a \((c/n)^{1/n}\) factor, which becomes a polynomial loss after taking the \((n-1)\)-st power; comparability alone does not give the desired dimension-free ratio. The 2026 slicing-conjecture resolution does not by itself remove this precision gap; see the [2026 section/projection paper](https://link.springer.com/article/10.1007/s12220-026-02388-y). Koldobsky, [Stability inequalities for projections](https://arxiv.org/abs/1506.04290), treats projection bodies and related surface-area bounds, not this arbitrary-body assertion.

**Repository distinction:** This is not the existing minimum-projection/maximum-central-section problem. That target has a different denominator and lacks the covariance-isotropic constraint.

## Strongest established partial results

1. **Reflection-symmetric case:** If (B) is invariant under reflection in an orthogonal hyperplane, then the desired inequality holds with (C=1/\sqrt2). The proof uses centered fibers, Brunn–Minkowski and log-concave superlevel volumes; see [the manuscript](im-results/reflection-symmetric-subcase.md).
2. **General fiber reduction:** For each unit direction (u), let (m(y)) be the midpoint of the chord over (y\in P_{u^\perp}B), and let (g(y)) be its half-length. The midpoint-regression variance
\[
\mathcal M_B(u)=\operatorname{Var}(\mathbb E[\langle X,u\rangle\mid P_{u^\perp}X])
\]
satisfies the exact bound
\[
\frac{|P_{u^\perp}B|}{|B|}\le\frac1{\sqrt{2(1-\mathcal M_B(u))}}.
\]
Moreover, the conditional-mean function is orthogonal to every linear coordinate on the projected hyperplane, by covariance isotropy. Full derivation and hypotheses are in [the quantitative fiber reduction](im-results/general-fiber-midpoint-reduction-agent127.md).

## Current bottleneck and next research action

Find an absolute \(\delta>0\) and, for every sufficiently high-dimensional isotropic convex body, a direction (u) with \(\mathcal M_B(u)\le1-\delta\). This would imply the original statement with (C=(2\delta)^{-1/2}). Isotropy alone gives orthogonality of the regression function to linear functions, but does not yet bound its nonlinear (L^2) norm. Investigate an averaged-direction estimate for \(\mathcal M_B(u)\), a convexity-based bound on nonlinear conditional expectation, or a counterexample family with \(\mathcal M_B(u)\to1\) uniformly in (u).

No Lean certificate or independent review is claimed. No complete solution count is affected.

# Directional block rounding for achievement-set interior (GPW Problem 27)

**Status: open for research; substantial author-level sufficient conditions and stronger companion theorems.** Exact source: Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1 §5](https://arxiv.org/abs/2512.17285), printed p.10, Problem 27. It asks for reasonable sufficient conditions for nonempty planar achievement-set interior (not an exact classification). No additional original solution count.

[Complete block-rounding manuscript](im-results/block-rounding-agent105.md) establishes the following for absolutely summable vectors in R^d:

- Directional criterion: for consecutive finite blocks, if the next block's sum of absolute projections dominates the sum of the d largest absolute projections in the previous block, in every direction, the signed tail contains the entire previous block zonotope. With slack, a full infinite sum of shrunken block zonotopes is contained.
- For coordinates asymptotic to nonzero distinct powers n^{-p_i}, p_i>1 (after an invertible linear change), the signed tail S_N contains (1-C/N)conv(S_N) for all sufficiently large dyadic N. Its relative volume in the convex hull tends to one. This includes all fixed polynomially sparse shifted reciprocal families, all dimensions and arbitrary fixed distinct shifts.
- A zero-density reserve of square indices gives a full-dimensional (Hausdorff and packing dimension 1) representation fiber on an open dense and full-Lebesgue-measure subset of the achievement set; on the explicit interior bodies every assignment on the nonsquare sufficiently late indices extends to a representation.
- Exact convexity criterion: each parallel class of atoms must separately fill its signed scalar interval. Thus asymptotic inner fullness need not imply convexity.

The unrestricted all-dimensional harmonic-subseries interior question is PRIOR (Kovač–Tao, [arXiv:2406.17593v4](https://arxiv.org/abs/2406.17593), Corollary 2.10; their Theorem 2.8 even gives rapidly growing denominators). Our result fixes a polynomially sparse family and quantifies the geometry and fibers. Earlier finite-dimensional vector rounding and scalar convexity are classical ingredients; novelty of the stated combined criteria and quantitative/fiber results is to be independently assessed. Problem 28 (geometric vector sequences) and full classification P25 are not resolved here.

[Supporting rational Lean algebra](sims/BlockRounding105.lean), blob 1bb107f810db2c471b5d5813904d8471307fdb84, SHA256 f682f8f1d0298cbd606b016d30732e3c5b1e29a1f9dfe48175854832654be344, eight named declarations checked on Lean 4.36.0-rc2, --error=hasSorry, standard axioms only. Infinite convergence, support-function and dimension arguments remain ordinary mathematical proofs.

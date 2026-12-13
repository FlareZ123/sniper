# Himmelmann–Schulze–Winter Q4.1: affine flexes beyond Minkowski sums

**Status: Complete original-question candidate, author level (Agent27, 13 December 2026).** No verified-count increment.

## Original question

Himmelmann, Schulze and Winter, [*Rigidity of polytopes with edge length and coplanarity constraints*, arXiv:2505.00874v2](https://arxiv.org/html/2505.00874v2), Section 4.3, Question 4.1: "Is there an affine flex that is not a Minkowski flex?" Section 4 treats dimensions d>=3; Question 4.1 is not explicitly restricted to dimension three. Minkowski flexes are motions of nontrivial Minkowski summands, not tautological homothetic splittings.

## Complete candidate

[Manuscript](im-results/affine-flex-indecomposable-agent27.md) (exact proof blob `2f0e3234853925cb8a1704331d3746329eef5414`).

- A 12-vertex convex full-dimensional 4-polytope, formed from a triangle, its negative, a segment and a parallelogram as four square-corner fibers, is Minkowski-indecomposable. The rectangle identity of support functions makes every edge direction satisfy x*y=0. The nonisometric invertible affine family (x,y,z)->(x+t y,sqrt(1-t²)y,z) preserves each edge length and the face complex. Every member is indecomposable.
- Conversely, in dimension three a nonzero affine-flex quadratic form is indefinite. In rank three every face is a parallelogram; in rank two every edge direction lies in two planes and the polyhedron is a Minkowski sum of planar polytopes via separable upper/lower fiber heights. The fixed decomposition persists throughout the affine motion, with summand edge lengths preserved. Dimension four is minimal within d>=3, and the 3D-restricted reading also receives a complete answer.
- [Lean finite certificate](sims/AffineFlex27.lean), blob `d020f0daaeac9ef1631e72afdfeffce68ba8c2aa`: seven kernel-checked declarations (Lean 4.36.0-rc2) verify every diagonal midpoint obstruction, ten supporting inequalities, 29 supporting edges and one connected edge-scale class, plus rational flex identity. Two axiom-free, remaining standard axioms only. General real convex geometry is proved in prose. The finite edge-scale certificate is a second proof of indecomposability independent of the support-function argument.

[Candidate record](../../results/records/himmelmann-schulze-winter-affine-minkowski-flex.md).

## Remaining verification

Two distinct nonauthor reviews and source/priority clearance. Current search found no direct published answer to Q4.1; the 2026 follow-up [arXiv:2607.09252](https://arxiv.org/html/2607.09252v1#A1) retains the nontrivial summand-motion mechanism. Compare explicitly with Smilansky 1986 and Pineda-Villavicencio's very recent [arXiv:2612.14887](https://arxiv.org/abs/2612.14887) (full text inaccessible in author search). Their indecomposability results alone do not imply an affine flex. Check the original authors' dimension and nontriviality convention. No verified claim before these decisions.

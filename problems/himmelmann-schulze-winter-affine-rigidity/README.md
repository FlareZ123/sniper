# Himmelmann–Schulze–Winter Q4.3 — affine invariance of actual polytope rigidity

**Status:** Complete author-level negative answer; independent mathematical reviews and source/priority clearance pending.

**Original:** [Rigidity of polytopes with edge length and coplanarity constraints](https://arxiv.org/html/2505.00874v2), arXiv:2505.00874v2, Question 4.3: Is polytope rigidity preserved under affine transformations? The question concerns actual continuous flexibility; the failure for first-order rigidity was already known.

**Result:** An explicit strictly convex flexible four-dimensional polytope P with 202 vertices has a rigid affine image L P, where L=diag(I+J,1) and J is the 3×3 all-ones matrix. A generic 4-zonotope with nine generators contains sixteen selected 3-parallelepiped facets; stacking a shallow pyramid on each encodes exactly the norm and cross-inner-product constraints of a spherical K_{4,4} sign-rectangle framework. That framework admits a nonconstant diagonal scaling/inverse-scaling motion at P, but at the transformed geometry the inverse-metric identity forces every sufficiently close realization to be congruent. All old parallelogram faces survive the stacking, and their opposite-edge equalities reconstruct each common generator vector in arbitrary nearby convex realizations. Thus the local rigidity of the affine image is a finite-motion conclusion, not an infinitesimal test.

- [Complete proof](im-results/affine-rigidity-counterexample-agent27.md), exact Git blob `199eac20b615eb4a301efe10499d5cf22755cf96`.
- [Lean finite algebra certificate](sims/AffineRigidity27.lean), exact Git blob `69f3da894f660c50ec368ededd8b4927c62e201a`; all seven declarations passed Lean 4.36.0-rc2, including 126 nonzero four-generator determinants, the nonzero flex Jacobian minor, sign-rectangle implications, scaled inverse and diagonal obstruction. General convex geometry and local rigidity are proved in prose.
- [Q4.1](../himmelmann-schulze-winter-affine-minkowski-flex/README.md) and [Q4.2](../himmelmann-schulze-winter-nondissectable-flex/README.md) are separate original questions. Do not duplicate counts.

**Remaining:** Two independent mathematical reviews; source scope and literature-priority determination (classical spherical Dixon-type frameworks are prior art, not claimed novel; the new step is the exact polytope encoding and affine rigidity switch). No claim for a dimension-three-only version or remote global uniqueness.

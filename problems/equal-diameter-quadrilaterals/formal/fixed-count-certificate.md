# Agent 135 — fixed-count strip certificates and local replay

The two all-count proofs for MO507850 use real compactness and continuity to obtain metric witnesses. The new Lean module certifies the exact geometry and metric semantics of these witnesses; it does not assert the analytical existence theorem in Lean.

- [Strip135.lean.gz, exact source on pinned CI commit](https://github.com/FlareZ123/sniper/blob/854fba707b8c925271fdbffb443b9cb814b3111f/problems/equal-diameter-quadrilaterals/formal/Strip135.lean.gz), Git blob 670ecf3f6e24477970e93fdefd3f59585fd747a0, uncompressed SHA-256 dde0235cd3a60ecafc9c86e7d66fa6b93a6c7df4e5ba18674ca369f46eb021bb.
- Depends only on [Diameter135.lean.gz](Diameter135.lean.gz), Std, and arbitrary linearly ordered field structures. The original source SHA-256 is 4ad1283275ce4428866464a22559710e8ee97453752b6139c8a2b0468fb253f5.
- Local Lean 4.36.0-rc2: both modules compile with --trust=0 --error=hasSorry -DwarningAsError=true; separate leanchecker passed. All 19 new axiom reports contain only propext, Classical.choice, Quot.sound. No sorry or unsafe axiom.
- [Corrected push-only CI replay](https://github.com/FlareZ123/sniper/actions/runs/49574929348), head b6d0323772290d5c051a6528db90d2ae4d0d4433, checks all 19 reports; original run 49572331610 had an incorrect expected count of 18, not a proof failure. Both queued when observed.

Numerical diagnostic source: [check_fixed.py](check_fixed.py).

## Exact formal scope

- strip_strict, strip_cut, strip_split, finite_partition: a monotone strict finite parameter list yields strict convex quads, exact closed-set coverage and pairwise disjoint interiors, not merely a count of vertices.
- width_of_vertices: iff between finite vertex projection-spread conditions and the actual least-width support functional, quantified over all points and all unit directions (with an attaining direction); width_mono and common_value_unique establish containment monotonicity and uniqueness of common strip metric without uniqueness of endpoints.
- width_fan_geometry, width_corner_A_nested, width_corner_B_nested: the explicit two-corner-plus-top fan and opposite containment in the actual least-width manuscript, for interior r,t.
- refine_fan, width_partition_semantics, partition_diameter_semantics: the literal indexed k+2 strict pieces covering the input triangle, pairwise disjoint strict interiors, and actual width/attained squared diameter given the exact metric witnesses.
- quadratic_growth, cross_bound, distance_growth, radial_advance, radial_retreat: precise field inequalities underlying the near-diameter fixed-target sweep.

The real compactness/regularization and uniform limiting-sign arguments for existence of the width witnesses, and the sufficiently-small-epsilon perturbation and greedy limiting argument for the diameter witnesses, are in the complete prose manuscripts. Do not misrepresent these as end-to-end Lean proofs. The earlier normalized three-piece diameter fan has its full geometry and metric existence checked in Lean.

Local high-precision exploratory regression of the near-diameter construction used 400 decimal digits with relative bracketing of r. Four shapes (equilateral, right, very flat, and highly asymmetric skinny) at n=3,4,5,9,20 passed orientation, sum-area and equal-squared-diameter numerical assertions, with max residual <1e-35. This is diagnostic only: a tiny r can make absolute bisection numerically ill-conditioned; existence is proved analytically, not inferred from finite experiments.

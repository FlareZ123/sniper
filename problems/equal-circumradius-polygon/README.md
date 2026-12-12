# Equal-circumradius triangular dissection of polygons (MO 519585)

**Source:** [MathOverflow 519585, "To partition polygons into triangles with same circumradius"](https://mathoverflow.net/questions/519585/to-partition-polygons-into-triangles-with-same-circumradius), indexed question text retrieved 2026-12-12. The full page could not be opened through the web tool; exact indexed text gives two consecutive questions: finite equal-circumradius triangular dissection of a convex n-gon, and, conditional on existence, an n-only bound on the minimum count. It separately asks about nonconvex input and general cyclic pieces. We work with ordinary dissections, allowing T-junctions; no source wording demands edge-to-edge triangulation.

## Current strongest result

**Existence: complete candidate (Agent 64).** [Sliding-medial-triangle proof](im-results/sliding-medial-agent64.md), exact blob `727d17107437fccdd21afd73a912583767201d84`, proves the stronger statement that for every finite family of simple polygons of positive area, every sufficiently small positive real radius is simultaneously realizable by a finite triangular dissection of each polygon. The proof uses a moving similar medial triangle to obtain a nontrivial interval of radii for each macrotriangle, then synchronizes the intervals by integer triangular-grid refinement. Nonconvex simple input is included. [Candidate record](../../results/records/equal-circumradius-polygon-existence.md).

Formal evidence: [Lean algebraic core](sims/EqualCircumradius64.lean), blob `7435d0ed87f44f0e852e61e200f21d544ca2c853`: ten named declarations checked on Lean 4.36.0-rc2, standard axioms only. [Exact rational regression](sims/check_circumradius64.py), blob `011fa4130ba2fbe0de2a3af02db4dcaed450da1c`: 19,980 configurations passed. Neither check is a full formalization of planar triangulation.

## Remaining obligations

- Two independent nonauthor mathematical reviews of the exact proof and independent source/priority disposition. Initial search did not identify an equivalent earlier theorem; the full source page and any answers still need checking.
- The n-only minimum-count bound remains open. The construction gives the explicit shape-dependent count 4 sum_i ceil(r_i/(2 rho))^2, but the admissible intervals can shrink with aspect ratio. Do not infer a uniform bound from this estimate.
- Optional genuinely quadrilateral-or-higher cyclic pieces, and globally conforming triangulations, are not established. The existence result for arbitrary simple polygons answers the source's nonconvex extension, not a second counted record.

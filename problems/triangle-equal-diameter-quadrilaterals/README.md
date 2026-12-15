# Equal-diameter strict quadrangulations of triangles (MO507850)

**Source:** [MO 507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), February 6, 2026, edited February 7. Retrieved full question has zero answers; tiling-tag snapshot crawled six days before 2026-12-15 independently places zero answers immediately before the title. The original diameter problem asks whether a nondegenerate triangular region admits exactly n>2 convex quadrilateral pieces of equal diameter, with no equality of areas or perimeters. The triangular-piece relaxation and least-width variant are separate. General equal-diameter convex partitions and equal-diameter triangular partitions do not settle the strict four-sided, prescribed-count restriction. Scoped prior-work search found no matching earlier solution; independent priority decision pending.

## Candidate answer

[Agent140's complete geometric proof](results/equal-diameter-agent140.md), exact manuscript blob 26e27d5e1f6e8bcd95b6297f93941e1a88538138, proves existence for every triangle and every integer n>=3. For n=3 use an acute midpoint/circumcenter fan or a perturbed nonacute raised-radius fan. For n=4 use a minmax balanced split of one corner quadrilateral, along a path in the medial triangle keeping the other two diameters equal. For n>=5 use a scaled three-fan and exact continuous radial-strip shooting. All pieces are strictly convex and nondegenerate; T-junctions allowed.

**Formal evidence:** [Eleven scalar Lean checks](formal/QuadrilateralDiameter140.lean), blob 6e146ffaade35b469d47057c5663183b039e9cc1, strict local Lean 4.36.0-rc2 and separate leanchecker replay passed; standard axioms only. [Push-only test commit](https://github.com/FlareZ123/sniper/commit/f5ab7eff86b56448eaf0ecb94824859c840239f1) on ci/agent140. Not a complete formalization of Euclidean geometry or continuity. Two independent exact-revision proof reviews and source/priority clearance needed. [Candidate record](../../results/records/triangle-equal-diameter-quadrilaterals.md).

The least-width variant is a separate open research target, not claimed solved here.

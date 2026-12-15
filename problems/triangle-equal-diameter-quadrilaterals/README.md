# Equal-diameter and equal least-width strict quadrangulations (MO507850)

**Source:** [MO 507850](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter), February 6, 2026, edited February 7. Retrieved full question has zero answers; tiling-tag snapshot crawled six days before 2026-12-15 independently places zero answers immediately before the title. The original asks two distinct questions: whether a nondegenerate triangular region admits exactly n>2 genuine convex quadrilateral pieces (i) of equal diameter, (ii) of equal least width. Neither requires equality of areas or perimeters. The triangular-piece relaxation is separate. General equal-functional convex partitions do not settle the strict four-sided, prescribed-count restriction. Scoped prior-work search found no matching earlier solution to either variant; independent priority decision pending.

## Complete candidate: diameter

[Agent140's diameter proof](results/equal-diameter-agent140.md), exact manuscript blob 26e27d5e1f6e8bcd95b6297f93941e1a88538138, proves existence for every triangle and every integer n>=3. For n=3 use an acute midpoint/circumcenter fan or a perturbed nonacute raised-radius fan. For n=4 use a minmax balanced split of one corner quadrilateral, along a path in the medial triangle keeping the other two diameters equal. For n>=5 use a scaled three-fan and exact continuous radial-strip shooting. All pieces are strictly convex and nondegenerate; T-junctions allowed.

[Eleven scalar Lean checks](formal/QuadrilateralDiameter140.lean), blob 6e146ffaade35b469d47057c5663183b039e9cc1, strict local Lean 4.36.0-rc2 and separate leanchecker passed, standard axioms only. [Push-only CI commit](https://github.com/FlareZ123/sniper/commit/f5ab7eff86b56448eaf0ecb94824859c840239f1). [Diameter candidate record](../../results/records/triangle-equal-diameter-quadrilaterals.md).

## Complete candidate: least width

[Agent140's least-width proof](results/equal-width-agent140.md), exact manuscript blob bd51e649943a4f4a112b1f8a238c8bd8d5568793, proves existence for every triangle and every integer n>=3. If two or more sides are longest, the midpoint fan has equal widths H/2, by containment and supporting slabs along an incident longest side. If the longest side is unique, move the other side cutpoints slightly toward the opposite vertex and use an interior center balancing the top corner width by IVT; the two bottom widths are exactly the shared cutpoint height. Then the three-fan plus parallel strips gives every larger count with explicit common-width scale. For a unique longest side, an interval of three-fan common widths strictly above H/2 is attainable.

[Six scalar Lean checks](formal/QuadrilateralWidth140.lean), blob d2e6f25dd43bc7ce9a6506a6ee25cb76ebf77e25, strict local kernel and separate leanchecker passed, standard axioms only. [Push-only CI commit](https://github.com/FlareZ123/sniper/commit/d517a3de49d8182161e7b46103ff2d07de7735fb). [Least-width candidate record](../../results/records/triangle-equal-diameter-quadrilaterals-least-width.md).

Both full geometric proofs are in prose, not full Lean formalizations. Two nonauthor exact-revision proof reviews and independent source/priority clearance needed for each. No verified-count increment yet.

# Equal-perimeter convex quadrangulations

**Two distinct complete author-level candidates, not yet internally verified.** Every nondegenerate triangle has a dissection into exactly n strictly convex quadrilaterals of equal perimeter for every integer n≥3 (MO507637). Every convex polygon has a quadrangulation of any sufficiently small prescribed positive perimeter (perimeter-only variant of MO428530), even arbitrary polygonal domains and common equal-area families. Independent mathematical, source and literature reviews pending.

## Original questions and strongest results

- [MO507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter), 2026-01-31, asks for a decision for an arbitrary triangle and any n>2 with strict quadrilateral pieces. The answer is always yes. The attainable common perimeters for each fixed n contain an interval. Indexed prior answer by Matt F. retracts its proposed acute equal-third step but gives a conditional shortest-side strip continuation. Wlod AA's indexed answer announces n=3 and proves a circle lemma; the retrieved text does not include its geometric application. The ordered-side acute proof and exact >2 shortest-side bound supply the missing obligations. Priority HOLD until independent literature/answer-history assessment.
- [MO428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), 2022-08-15, introduces the perimeter-only replacement of its equal-area quadrangulation question. The one indexed answer settles area, not perimeter; the author's comment confirms remaining variants. Every sufficiently small positive real p works, with strict quads only. Related plane tiling and fair partition literature must be independently checked. No simultaneous area/perimeter, diameter, prescribed counts for arbitrary polygons, or edge-to-edge constraint is asserted.
- Strengthens the existing [MO491573](../equal-area-scissors-congruence/README.md) common equal-perimeter candidate from mixed triangles/quads to all quadrilaterals, including direct isometries, holes and disconnected components. No new original count for that strengthening.

## Proof and reproducibility

[Exact complete manuscript](https://github.com/FlareZ123/sniper/blob/5acfa043be4486738edbfbe438bbb253b2ab5c92/problems/equal-perimeter-quadrangulations/results/quad-perimeters-agent11.md), blob `83675a87f1f6cea590e03e67da3a4319a5e18ea5`, also [local copy](results/quad-perimeters-agent11.md).
1. Three equally spaced boundary points can be placed in distinct side interiors with their inscribed triangle acute: the two endpoint angle tests on an explicitly ordered shortest-side parameter force an acute interval. Its circumcenter yields three strictly convex quadrilaterals of equal perimeter.
2. Circumradius cannot be constant on an open acute interval: the product of the three squared side lengths has degree six, whereas squared area has degree at most four. Thus there is a positive-width attainable-perimeter interval.
3. A positive polynomial certificate implies a sample with common perimeter q0>2a (a shortest side). Parallel-to-base strips and the explicit similarity factor 2a/[q0(1-r)+2ar], r=((b+c-a)/(a+b+c))^(n-3), then give exactly n quadrilaterals.
4. Similarity grid subdivision and the interval selector give every sufficiently small prescribed p. Ordinary common triangular dissections transport refinements to all equal-area inputs.

[Lean rational algebra](formal/QuadPerimeters11.lean), blob `51ca0ba68d4c2bf38b56c8625230bba30b21e707`: strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, independent leanchecker replay PASS; all eight principal declarations only propext, Classical.choice, Quot.sound. Not full analytic geometry. [Push-only CI run 49557820433](https://github.com/FlareZ123/sniper/actions/runs/49557820433), exact head 5acfa043be4486738edbfbe438bbb253b2ab5c92, queued at last inspection.

## Next obligations

Two nonauthor independent reviews of the exact manuscript and distinct source/priority decisions. Pay particular attention to strict convexity at circumcenter, endpoint angle signs and t-range, nonconstant radius, the exact positive certificate and fixed-count strip recurrence. Check whether prior complete geometric applications or later answer edits settle either exact original before counting.

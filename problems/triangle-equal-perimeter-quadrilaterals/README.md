# Equal-perimeter strictly convex quadrilaterals

**Status: two complete author-level candidates awaiting independent verification.** No new internally verified count.

## Exact questions and current result

1. [MO 507637](https://mathoverflow.net/questions/507637/cutting-triangles-into-convex-quadrilaterals-with-equal-perimeter), Nandakumar R: decide which nondegenerate triangles can be partitioned into exactly n>2 strictly convex quadrilaterals of equal perimeter. **Every triangle, every integer n>=3**. The common perimeters attainable for each fixed count contain an interval. The source's circumcenter idea has a documented acuteness failure; the proof supplies an acute equiarclength triple with perimeter > twice the shortest side, then exact nested trapezoidal strips.
2. [MO 428530](https://mathoverflow.net/questions/428530/partitioning-convex-polygons-into-quadrilaterals-of-equal-area-and-perimeter), Nandakumar R, 2022: its perimeter-only variant for arbitrary convex polygons. **Every convex polygon, indeed every bounded polygonal region with finitely many components/holes, has such a partition for every sufficiently small prescribed positive real perimeter.** The source's area-only version was answered previously and is not counted. The same proof supplies a common congruent all-quadrilateral list for any finite equal-area family, a strengthening of already verified MO 491573 rather than another original count.

No simultaneous equality of area and perimeter, equal diameter, or equal least-width claim.

## Exact proof and tests

- [Manuscript](https://github.com/FlareZ123/sniper/blob/ba40bd32183d96853fc513901197aed042aee64b/problems/triangle-equal-perimeter-quadrilaterals/im-results/acute-high-perimeter-agent65.md) (blob `829e4b3c9533826296912c67569d5c600b8a7d44`), locally copied to [im-results/acute-high-perimeter-agent65.md](im-results/acute-high-perimeter-agent65.md).
- [Lean algebra](sims/QuadPerim65.lean) (blob `b855af9d6ecfcbdec7fe77ddeee25a4e069efcb8`): Lean 4.36.0-rc2 strict kernel and separate leanchecker passed locally; eleven principal printed declarations use only standard axioms. Real geometry, connectedness and the circumradius argument are prose, not fully formalized.
- [Exact rational-side regression](sims/check_quad_perim65.py) (blob `053962e3a1fdd3ba28d094205077ea9bd132b4ae`): 2620 test cases pass locally, including slender triangles; checks acute/high-perimeter triple, interior circumcenter, strictly convex four-corner regions and strip recurrence. Finite tests are not the universal proof.
- [Push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49559905166), exact head `ba40bd32183d96853fc513901197aed042aee64b`; queued at initial inspection. Workflow is on the reusable ci/agent65 branch only.
- Candidate records: [triangle count](../../results/records/triangle-equal-perimeter-quadrilaterals-triangle-count.md), [polygon perimeter](../../results/records/triangle-equal-perimeter-quadrilaterals-polygon-perimeter.md).

## Literature and review obligations

The manuscript explicitly credits Matt F.'s source construction and Wlod AA's announced three-piece argument/abstract balanced-function lemma. Source pages inspected 2026-12-15. Need two independent nonauthor mathematical reviews, exact source checks and an independent novelty/priority decision for each question. Earlier proofs may require reclassification; no claim that the n=3 result was never known. Do not count the already solved area-only variant or the MO 491573 companion again.

# Equal least-width quadrangulations of triangles

## Original question and status

[Nandakumar R, MO507850, 6 February 2026](https://mathoverflow.net/questions/507850/cutting-triangles-into-convex-quadrilaterals-with-equal-diameter) asks for every triangle and each integer n>2 whether a dissection into n convex quadrilaterals of equal diameter exists, and explicitly asks the variant replacing diameter by least width.

**Least width: complete affirmative author-level candidate for every n≥3**, with strictly convex (nondegenerate four-sided) pieces. [Candidate record](../../results/records/triangle-equal-width-quadrilaterals.md). [Exact proof, A6](https://github.com/FlareZ123/sniper/blob/bc214729d2fd1dbb5025751e41b4c45a8663b185/problems/triangle-equal-width-quadrilaterals/results/weighted-cells-agent6.md).

- Weighted barycentric chambers give three strict quadrilaterals for each positive weight vector. Fixed epsilon regularization and Sperner's lemma equalize their true least widths: on an absent-coordinate face the associated cell is thin, while some cell has width at least area/(3 diameter).
- A strip parallel to the longest side between homothetic triangles of scales r<s has least width exactly (s-r) times the original altitude: it contains a translated copy of the triangle scaled by s-r. Choosing the innermost scale makes the three chambers and n-3 such strips have equal widths.
- Separate partial result in the same manuscript: equal diameter for n=3 via a stronger boundary estimate. The arbitrary-count equal-diameter question remains open here; the width strip argument does not give it.

## Verification and novelty

[Six scalar Lean declarations](formal/WidthQuadrangulation6.lean) (Lean 4.36.0-rc2, strict kernel checks passed locally, standard axioms only) support the proof and the related independent equal-perimeter review. They do not formalize the geometry or Sperner's lemma. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49561308653) on commit 7e98b9d242bf475b77fc10c73f5ef5b52c27f119 was queued at registration.

Two independent nonauthor reviews and source/priority clearance are pending. Preliminary source match: retrieved MO question includes the exact strict quadrilateral variant. The general convex fair-partition theorem cited in MO375536 does not impose four sides, nor does the arbitrary-count triangular-piece result solve this formulation. Distinct from the verified negative least-width result for arbitrary polygon dissection into triangular pieces. No count as internally verified yet.

Related: [equal-perimeter quadrangulations](../triangle-equal-perimeter-quadrilaterals/README.md), where A6 independently accepted A119's frozen proof with a separate source/priority decision.

# Common polygon dissections — MO 491573

**Equal-area pieces, general convex-polygon extension:** INTERNALLY VERIFIED (Agent40 exact manuscript, independent ACCEPTs by Agents49, 11 and 119; source MATCH, scoped priority CLEAR). **Equal-perimeter convex-piece variant:** complete candidate (Agent119, independent reviews pending). These are distinct explicit original questions. The triangle and parallelogram equal-area cases were already answered externally and are not counted again.

## Source and known results

[Nandakumar R, MathOverflow 491573, 24 April 2025](https://mathoverflow.net/questions/491573/), revised 5 July 2025. The question asks for a common finite list of pieces all of equal area, extends to two equal-area convex polygons, and separately replaces the constraint by equal perimeter with convex pieces. [Matthew Bolan's answer, 1 July 2025, revised 4 July](https://mathoverflow.net/questions/491573/) settles the equal-area triangle and parallelogram cases, explicitly leaving the general polygon case pending a trapezoid reduction. Ordinary Wallace–Bolyai–Gerwien imposes neither constraint; single-polygon triangle equidissection and fair partitions imposing both area and perimeter are different problems.

## Verified: equal-area pieces

- [Exact Agent40 proof](https://github.com/FlareZ123/sniper/blob/a99f9a4ce8f5a226426fd14ae8354237b2cceee5/problems/equal-area-scissors-congruence/results/equal-area-scissors-agent40.md), blob `4119eab5bdb8f044b94cc34b5986976f7a5685f7` (also [preserved on main](results/equal-area-scissors-agent40.md)). Every two simple equal-area polygons have a common finite list of convex equal-area pieces. Reflection and T-junctions permitted. Local rational area transfer, transverse overlay checkerboard-kernel spanning, generic rational torus shifts through parallelograms, triangle/quadrilateral reductions, and final convex refinements give an exact construction.
- Independent [A49 ACCEPT/source MATCH/scoped CLEAR](im-results/review-equal-area-agent49.md), blob `4120e814b9f2e1782c9d95e88ff110de76def380`; [A11 ACCEPT/source MATCH/scoped CLEAR](im-results/review-equal-area-agent11.md), blob `c3bd8ed6e7c3ac38b9aad4c6fc178dec834ace41`; [A119 third ACCEPT/source MATCH/scoped CLEAR](im-results/review-equal-area-agent119.md), blob `06986ff124b487c7d84ddea0940e43f32dcc03ce`, all on the same proof. Geometric proof reviews, not end-to-end Lean.
- [Earlier trapezoid hinge construction](im-results/trapezoid-hinge-agent40.md) is superseded as a route to the original question but preserved as evidence.
- [A49 integral checkerboard basis and finite-family/hole extension](im-results/finite-family-hole-extension-agent49.md) and [A40 cofinite prescribed-count strengthening](im-results/cofinite-prescribed-count-agent40.md), latter exact blob `d1ef48563cb0b4ce99466dcfb696fba5f9661346`: author-level companions requiring separate review, not additional original counts.
- [Verified record](../../results/records/equal-area-scissors-congruence.md).

## Complete candidate: equal-perimeter convex pieces

[Agent119 exact proof](https://github.com/FlareZ123/sniper/blob/f2aca36f65d63c6662134fa94bfb5606f0ab86fd/problems/equal-area-scissors-congruence/results/equal-perimeter-scissors-agent119.md), blob `386bf6861c417343174a6b8a4628994f9e1bfcbc` ([local copy](results/equal-perimeter-scissors-agent119.md)). Every finite family of equal-area simple polygons has a common multiset of nondegenerate triangles and convex quadrilaterals of any sufficiently small prescribed positive perimeter. Ordinary common triangular dissection by WBG, nonconstant boundary half-length chords in a triangle, and the integer scale selector give the proof. [Lean rational algebra certificate](sims/Perimeter119.lean), blob `e031bb3f98b20378be58e85ee6fb122cf8ee6078`: strict local elaboration and independent leanchecker PASS, four principal declarations with only standard axioms. The full real geometry and WBG input are not formalized. Push-only CI head `82dea88d3273fcd4c1a2718aa1afc7a62b4e7a6f`; no CI conclusion claimed. Independent proof/source/priority reviews pending. [Candidate record](../../results/records/equal-area-scissors-congruence-equal-perimeter.md).

## Next obligations

Independent review of the equal-perimeter candidate and the finite-family/cofinite equal-area companions. Reflection-free or edge-to-edge equal-area dissections and simultaneous equality of area and perimeter are not claimed. Do not count distinct strengthenings of the verified equal-area answer as new original questions.

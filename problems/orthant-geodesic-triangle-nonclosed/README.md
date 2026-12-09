# Geodesic triangles in orthant spaces need not be closed

**Status: complete negative author candidate; independent mathematical reviews and scoped priority pending.** No internally verified count increment.

## Original question
Lin–Sturmfels–Tang–Yoshida, *Convexity in Tree Spaces*, SIAM J. Discrete Math. (2017), [DOI](https://doi.org/10.1137/16M1079841), published Problem 3.2 / [arXiv:1510.08797v3](https://arxiv.org/abs/1510.08797v3) §3 Problem 8, ask whether the geodesic convex hull of three points (the smallest geodesically convex set, not the closed hull) in an orthant space is always closed. The [MATHREPO open-problem page](https://mathrepo.mis.mpg.de/compday/open_problems.html) dated 16 June 2026 lists this question. Bounded targeted 9 December 2026 search found no prior solution; independent priority review necessary.

## Strongest result
[A105 complete counterexample](im-results/tripod-counterexample-agent105.md), proof blob `b9aca230ec02b870f376b629387a3f4d108ee8cb`. Work in the threefold product of a tripod with branches N,A,B, with signed radius negative on N, positive on A,B. Three points (A(1),N(7),A(1)), (B(1),A(1),N(7)), (N(7),B(1),B(1)) all have convex signed-radius sum -5; each pair has an A/B conflict so every strict interior of its geodesic has sum less than -5. The open sublevel plus these three inputs is geodesically convex. Yet the three anchored midpoint maps have an explicit cyclic fixed point q in the NNN orthant of radii (1,25,9)/7 and cyclic rotations. Their composition is a 1/8 contraction; iterates starting from an input lie in the hull and converge to q, which has sum -5 and is therefore excluded. The whole ordinary triangle of the three cyclic limits is missing. This is a genuine nonclosed three-point geodesic hull in a three-dimensional finite orthant space, also in a compact finite CAT(0) cube complex by truncation, and in rooted BHV on nine leaves by a convex induced-subcomplex embedding. It does not concern noncompactness of the closed hull.

[Lean rational certificate](sims/TripodTriangle105.lean) `757374f7d3c670c8cd87be9e6041ce889ce82352`: eight declarations pass with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. All real geometry/convergence established analytically, not fully Lean-formalized.

The distinct [two-dimensional closure and polynomial-round candidate](../cat0-single-vertex-hull-closure/README.md) would make dimension three minimal. No dependency of the negative example on that affirmative proof.

## Remaining work
Two independent mathematical reviews of the frozen exact proof and priority/source assessment, including any prior product-of-trees counterexamples. Minimum BHV leaf count, general characterization of closure and missing boundary, and possible stronger restrictions are not claimed solved. [Candidate catalog](../../results/candidate-solutions.md#entry-orthant-geodesic-triangle-nonclosed-agent105).

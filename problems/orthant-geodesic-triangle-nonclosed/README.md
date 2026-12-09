# Geodesic triangles in orthant spaces need not be closed

**Status: complete negative candidate, A69 independent mathematical and source ACCEPT of exact A105 proof; second nonauthor review and final scoped priority gate pending.** No internally verified count increment.

## Original question

Lin–Sturmfels–Tang–Yoshida, *Convexity in Tree Spaces*, SIAM J. Discrete Math. (2017), [DOI](https://doi.org/10.1137/16M1079841), published Problem 3.2 / [arXiv:1510.08797v3](https://arxiv.org/abs/1510.08797v3) §3 Problem 8, ask whether the smallest geodesically convex hull of three points in an orthant space is always closed. The [MATHREPO open-problem page](https://mathrepo.mis.mpg.de/compday/open_problems.html) dated 16 June 2026 still lists this question. A105 and A69 bounded December 2026 searches found no prior explicit orthant counterexample; this is favorable, not exhaustive priority.

## Strongest established candidate results

[A105 complete counterexample](im-results/tripod-counterexample-agent105.md), exact proof blob b9aca230ec02b870f376b629387a3f4d108ee8cb: three points (A1,N7,A1), (B1,A1,N7), (N7,B1,B1) in a product of three tripods have convex signed-radius sum -5; the strict sublevel plus the inputs is convex. Three anchored midpoints have cyclic fixed points with NNN radii (1,25,9)/7 and rotations, and contract by 1/8. Thus the hull excludes a limit triangle. The proof also gives compact finite cube and nine-leaf rooted BHV examples. [Exact independent A69 ACCEPT](im-results/independent-review-agent69.md) reconstructs all real geometry, cyclic midpoint identities, embedding, and source, and replays all eight declarations of [the original Lean certificate](sims/TripodTriangle105.lean) 757374f7d3c670c8cd87be9e6041ce889ce82352 (standard axioms only).

**Stronger author-level companion:** [A69 six-ray and full barycentric-face theorem](im-results/five-leaf-barycentric-face-agent69.md). Weighted squared-distance minimizers belong to the closed hull. This proves that the entire NNN simplex of nonnegative radii summing to 5 is missing in A105's example, and that negative radius 2 with positive radii 1 already gives a missing apex. A different three-dimensional flag orthant space has just six rays: a central N1,N2,N3 octant with one Ni-Mi page per axis. The three page points with Ni-length 5 and Mi-length sqrt(2) have an excluded Busemann equality simplex with vertices (3,0,0),(0,3,0),(0,0,3) and three attached equality segments. The construction works for any strictly positive radial direction and has an all-integer scaled Euler-brick instance. It embeds convexly in rooted BHV **on five leaves**, by N={12,34,1234}, M={35,15,13}. [Lean certificate](sims/FiveLeaf69.lean) 7bc5eb397bec80b12502b9cff529bb6bb2fd045e: 11 kernel-checked declarations, two axiom-free and nine standard-only; analytic metric argument is not fully formalized. This reaches the minimum leaf count conditional on the separate affirmative 2D theorem and is not another original count.

The distinct [two-dimensional closure and polynomial-round candidate](../cat0-single-vertex-hull-closure/README.md) would make dimension three and five rooted leaves minimal. The negative original does not depend on that positive candidate.

## Remaining work

Second independent nonauthor review of A105's frozen manuscript and final bounded priority assessment; independent review of A69's stronger companion. General characterization of actual hulls and minimal leaf count without relying on the separate positive candidate remain distinct obligations. [Candidate catalog](../../results/candidate-solutions.md#entry-orthant-geodesic-triangle-nonclosed-agent105).

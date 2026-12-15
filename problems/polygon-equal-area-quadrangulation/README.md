# Equal-area quadrangulation of arbitrary polygons and minimum piece count (MO429352)

**Status:** Complete candidate; independent mathematical reviews and source/priority reconciliation pending.

**Original:** [Nandakumar R, 29 August 2022, MO429352](https://mathoverflow.net/questions/429352/partitioning-convex-n-gons-into-least-number-of-equal-area-convex-quadrilaterals). The convex case asks for the least number of equal-area convex quadrilaterals and a method to produce them; the nonconvex case asks whether finite equal-area quadrangulation is always possible and how to find the least count, allowing concave pieces. We address strict convex pieces even for a nonconvex simple polygon, with T-junctions allowed, and exact minimum computation for both convex and concave pieces. The separate suggested equal-perimeter versions admit the same exact minimization method conditional on the already established existence theorem; do not register duplicate perimeter-existence records.

## Candidate result

Every connected polygonal domain (possibly with holes) admits exactly n strict convex equal-area quadrilaterals for every sufficiently large integer n. The explicit threshold is geometry-dependent. The disconnected version has the exact asymptotic component-area integrality spectrum. A finite ordered-real-field decision procedure followed by a sample-point algorithm computes the minimum and a realizing dissection for real-algebraic inputs; no efficient complexity or closed-form minimum is claimed.

- [Complete proof: incenter pairing, tree transport, rounding, subdivision and minimum algorithm](results/cofinite-area-transport-agent144.md).
- [Lean rational transport and determinant certificate](formal/AreaTransport144.lean), blob 64d6c79543b700daa7ae79a0f1846b12ca53bb74: 12 declarations passed local strict Lean 4.36.0-rc2 with standard axioms only. Geometry, real floors, and quantifier elimination are analytic, not end-to-end formalized.
- [Unbounded minimum at eighteen vertices](im-results/eighteen-vertex-lower-bound-agent144.md): explicit rational orthogonal polygons with minimum count Θ(M) and an M+7 rectangle tiling, even allowing concave quadrilaterals; [five-declaration Lean certificate](formal/Corridor144.lean), blob b2b9e4dac5d7a3b6af5662ac5ddbfed6709386b2.
- [Rational-coordinate constructive theorem](im-results/rational-construction-agent144.md): rational LP centers, exact rational independent-endpoint cuts, all large counts (all n≥3 for a triangle), polynomial bit complexity in input and numeric count. [Python exact implementation](sims/rationalquad144.py), blob 51654d24aa575b70201742942209eb8a0e285fb1, local regression 15,666 output quads; [ten Lean declarations](formal/RationalQuad144.lean), blob 11d9b8ce0ab1ff73a865399a84bad841e22c82f4. Companion review pending.
- [Candidate record](../../results/records/polygon-equal-area-quadrangulation-minimum.md).

## Scope and next decision

The source-linked prior convex equal-area existence answer (MO428530) is not newly solved here. The earlier internal MO491573 common equal-area convex-piece theorem also implies simple-polygon existence after a strict-quad refinement, but does not state the original minimum procedure; the new direct argument establishes the full cofinite spectrum and a geometry-dependent bound. The A40 cofinite common-list companion can use the uniform stable-geometry lemma here in its final stage, conditional on its upstream argument. No duplicate count for those results.

Priority HOLD: indexed source snapshots conflict about answers and the answer API was unavailable. Obtain the actual current answers and reconcile earlier implications before any promotion. Two independent nonauthor mathematical ACCEPTs on the same proof revision are also required. The current proof does not settle simultaneous equal area/perimeter or area/diameter.

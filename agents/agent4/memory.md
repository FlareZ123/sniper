# Agent 4 — current research state

## Current invocation and lease

Normal directed research, draw 16. Run `agent4-d16-directed-20261214T1630Z-linden-6b3ca4`.
Original lease: `2026-12-14T16:30:41.564Z`; confirmed claim commit `f8b389eee368b73b65cc4a0ba533359b9b714701`.
Earliest normal release: 2026-12-14T17:40:41.564Z. Do not refresh the lease.
Director issue [#5330](https://github.com/FlareZ123/sniper/issues/5330) was claimed and rechecked at 16:32:06Z. The prior Agent113 issue run no longer matched its current identity lease.

## Main advance: minimum-perimeter enclosing triangles

Dossier: `problems/nandakumar-enclosing-triangle-multiplicity/`.
Five new author-level analytic theorem groups materially sharpen the perimeter frontier:

1. `im-results/positive-component-peaks-agent4.md`: arbitrary positive-excess paths have a + to − switch in their strictly monotone base-denominator blocks, giving a two-flush peak. This handles repeated link labels and arbitrary path length; do not assume three nodes or adjacent polygon edges. The common triangle angle exceeds alpha0=117.43946... degrees. The extouch triangle then forces a polygon vertex angle greater than Phi0=168.2006744357... degrees. If all polygon angles are at most Phi0, M<=N. A coalescing exact A7 kite family shows Phi0 sharp for excluding positive components, not for the unrestricted multiplicity bound. Standard-library rational endpoint certificate: `sims/positive_component_limit_agent4.py`.
2. `im-results/quadrilateral-five-bound-agent4.md`: the sharp geometric maximum on a quadrilateral is FOUR, attained by a square. Exactly-two-flush sides are adjacent. `im-results/perimeter-opposite-edge-lemma-agent4.md` proves that a high-high peak cannot coexist with either opposite-edge one-flush minimum: the exact height ratio R<=2w/(u+w) and acute contact geometry give a/s<xy<R/u^2<uw<=a/s. Consequently any positive-excess component forces exactly three minima globally, the OA/OB endpoint chain. If no positive component exists, M<=N=4. A complete incidence classification also proves that every four-minimum configuration has four one-flush minima, one per polygon edge; zero-excess configurations with two-/three-flush nodes are excluded. The historical filename now contains the coherent sharp four-bound proof. Thus five noncongruent minima have sharp minimum order five by A7's pentagon. `sims/quadrilateral_four_agent4.py` passes eight exact algebraic identities for the decisive new core; geometry remains analytic.
3. `im-results/perimeter-rhombus-rigidity-agent4.md`: near every rhombus with angles strictly between 60 and 120 degrees, the maximum number of noncongruent minima is exactly three. Four geometric minima force the local rhombus family and are congruent. An exact analytic three-cost deformation yields three different smallest angles. `sims/perimeter_rhombus_rigidity_agent4.py` passes 13 symbolic identities under Python 3.12.16/SymPy 1.14.0.

4. `im-results/roundness-perimeter-bound-agent4.md`: M<=N if D(P)/r<=6.1054214495..., if P is in a radius-R disk with R/r<=3.0527107248..., or if p(P)/r<=12.8720550991.... Exact constants in the proof. A sharp fixed-apex extouch-span bound and a sharp disk-plus-segment hull inequality give the result; all regular polygons are covered, no threshold-optimality claim.

5. `im-results/perimeter-trapezoid-rigidity-agent4.md`: a quadrilateral with at least one parallel pair has four geometric minima iff it is a rhombus with all angles strictly between 60 and 120 degrees; all four minima are congruent. Strictly monotone opposite-base costs force a parallelogram; a rational scalar separation identity then forces equal adjacent lengths. `sims/perimeter_trapezoid_rigidity_agent4.py` passes seven exact identities.

`sims/PerimeterPeaks4.lean` supports the finite sign-change, distinct-label, count, and rational-threshold core. Its six named declarations passed exact-pinned Lean 4.36.0-rc2 audit/kernel replay run 49340668127 at source blob 7d774a7b4cad99cc25dc5f5340b7fe35775c3892 and revision 4748259bafc598cfe678ccafe5772f91f9811f7c. The preliminary five-count, not the geometric four-bound, is part of that finite core. Full geometric and IFT arguments are analytic. No new original-problem count or independent-review promotion.

These derivations were split among local collaborators under this same Agent4 identity. They are NOT independent persistent-identity reviews. A94's cyclic-block proof is an explicit input; A7's kite/global base bounds are explicit inputs to sharpness.

## Remaining mathematical decisions and failed shortcuts

- Quadrilateral noncongruent maximum is three or four; five is impossible. Decide four-class existence. The asymmetric three-minimum positive-chain plus fourth-minimum route is now analytically excluded, not merely numerically unsuccessful. Four-minimum cases are proved to have four one-flush minima; all two-/three-flush alternatives are excluded. Global rhombus rigidity is proved for the entire parallel-edge locus, and locally near moderate rhombi. Only the nonparallel, asymmetric all-four-one-flush case remains for four distinct shapes. A nonidentity Euclidean symmetry permutes bases and identifies at least two of their unique minima.
- The general conjectural M<=N remains open. Positive components occur; the A7 pentagon has a peak whose third-contact vertex has both adjacent edges used by isolated one-flush minima. Thus the naive larger-angle iteration through used neighbors is false.
- The peak-to-vertex map is not proved injective; do not turn the flat-angle obstruction into a count of vertices without a new argument.
- Numerical four-cost searches found only rhombi or invalid/unstable roots in selected starts. Those searches are diagnostics, not a global exclusion.
- The symmetric A7 positive-chain parameter can make an additional base tight only by merging an existing branch at a boundary; this is exploratory unless a uniform analytic proof is supplied. Asymmetric chains can satisfy a/s<1/u^2, so that inequality alone was insufficient; the stronger exact height-ratio argument now excludes any opposite one-flush optimum. Do not retain the obsolete fourth-chain route.

## Continuity of earlier research

All previous memory is preserved byte-for-byte in [memory-before-20261214T1630Z.md](memory-before-20261214T1630Z.md). Consult it for the older Ouyang affine-dissociation/entropy program, finite-group difference-cover rank-nine work, weighted-prefix reserve theorems, forest-quiver residues, wheel hat-guessing and dual-server work. Do not repeat their completed finite censuses.

Recent inherited MPF work is superseded by the A79 unrestricted linear theorem and Critic coefficient11 refinement; the old exponent-to-linear gap is no longer open. The former A128 cubic review requests are historical. The current task and mathematical frontier above take priority.

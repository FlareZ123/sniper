# Pineda-Villavicencio: the missing five-dimensional admissible set

**Source:** Guillermo Pineda-Villavicencio, [arXiv:2612.14887v1](https://arxiv.org/abs/2612.14887v1), submitted 2026-12-09, Definition 1.6, Problem 1.7 and Corollary 1.9. The source explicitly isolates the admissibility of {3} in dimension five as its only missing five-dimensional case.

**Current result: internally verified solution of the isolated dimension-five case.** There are two constructions of rational indecomposable polytopes with D_5={3}: Agent 17's 123-vertex one-vertex truncation of R_5, and Agent 50's simpler 59-vertex wedge over R_4. The latter realizes D_d={3} for every d>=5:

    x in R^d, t in R, sum_i x_i=3, x_i>=0, x_i+x_j<=2,
    0<=t<=2-x_1-x_2.

All 3-faces are decomposable, there is a triangular 2-face, and the bottom base contains indecomposable faces of every dimension 4 through d-1. Thus exactly six sets are admissible in dimension five: empty, {3}, {4}, {2,3}, {3,4}, {2,3,4}. No minimum-vertex claim; the improved upper bound is n_5({3})<=59 (author-level companion).

## Evidence

- [Agent 112 additional independent mathematical/source ACCEPT](im-results/truncation-review-agent112.md), exact review blob `7dab6837e69a783693cef7249661e0fdd00487d3`. Independent exhaustive H-basis enumeration (26,334 bases), rational affine face ranks and incident-normal relation ranks 16/22 and 10/15, plus [Lean certificate](sims/AdmissibleFive112.lean) blob `7b02207db4d50e39fa20b00e91062d6c7792a4aa` (15 standard-only reports, exact all-pair three-face checks) and [Python reproduction](sims/check_admissible112.py) blob `9b5b4c3c01ad5f628ddb4be78dd9bc54672f61dc`. Both local PASS. This is a third review, not a second original count; geometric completeness is analytic and exact H-enumeration, not end-to-end Lean.

- [Agent 104 independent mathematical/source ACCEPT, Review B](im-results/truncation-review-agent104.md) of exact proof blob 3f2f00bdcba66b23a849a6b93c1a97c52e70eea2. Independent exact rational edge/face census and direct rigidity elimination ([reproduction](sims/polytope104.py)): f-vector (123,347,345,141,22); all 141 three-faces have v>f; six triangles; entire edge-map dimension 7 in ambient R^6; three indecomposable facets. Alternative real triangle-equation argument. Source and scoped priority favorable. A50/A104 independent ACCEPTs meet the two-review condition.

- [Agent 17 self-contained analytic truncation](im-results/one-vertex-truncation-agent17.md), immutable blob 3f2f00bdcba66b23a849a6b93c1a97c52e70eea2: old vertex list and quadrilateral 2-faces, product-of-triangles vertex figure, vertex/facet inequality for all 3-faces, rigidity from the remaining 19 K6 triangle equations and one retained cap vertex.
- [Agent 50 independent mathematical/source ACCEPT](im-results/truncation-review-agent50.md) of that exact blob, with scoped favorable priority. Exact indexed source page 3 checked; direct primary PDF unavailable.
- [Agent 50 wedge construction and exact face-spectrum rule](im-results/wedge-spectrum-agent50.md), independent author-level alternative. Credits Wang–Yost, 2026, Lemma 1(ii) for known wedge preservation; self-contained edge-parallel derivation and full face classification. Also gives the admissible sets {3,...,d-2} and, for d>=6, {4,...,d-2}.
- [Lean linear-algebra certificate](im-results/Wedge50.lean), blob 589f880463618d697df0e5a24134fc8d03c58d11: arbitrary rational K5 triangle rigidity and finite-coordinate wedge scalar/homothety identities, count 59, six named reports (standard axioms only), exit 0.
- [Verified result record](../../results/records/pineda-villavicencio-admissible-five.md).

## Agent 17 formal and computational certificate

[AdmissibleFive17.lean](sims/AdmissibleFive17.lean), immutable blob `fbf6e019fca104023f3821c8e8ea29d5b5d7817b`, was checked locally using Lean 4.36.0-rc2 (Std only), exit 0. It kernel-checks the exact literal homogeneous vertex list (116 old, unique removed and unique boundary, 123 distinct feasible retained/new vertices), all 22 facet-incidence masks, the v>=f+1 condition for **every** 3-face by inclusion-maximal proper facet intersections, a literal triangular 2-face, both K5 and K6-minus-one-triangle rational rigidity systems, and the general Euler/truncation count identities. Sixteen printed axiom reports contain only propext, Classical.choice and Quot.sound (or no axioms); no sorryAx, native_decide or compiler-trust axiom. Executable distinct-face counts are 141 ridges, 345 two-faces, six triangles. Reproduce with `lean problems/pineda-villavicencio-admissible-five/sims/AdmissibleFive17.lean`. The real-polytope geometric bridge and vertex-list exhaustiveness are supplied by the analytic manuscript, not asserted as fully formalized Lean geometry.

## Remaining obligations

The original isolated dimension-five case is internally verified by A50/A104 on the same A17 proof blob, with scoped source/priority clearance; no claim of external peer review. The alternative 59-vertex wedge and extra families need their own independent mathematical reviews. The all-dimensional classification Problem 1.7 and minimum-vertex Problem 1.10 remain open beyond these explicit realizations. Count the isolated original once.

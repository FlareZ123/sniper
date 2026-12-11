# Pineda-Villavicencio: the missing five-dimensional admissible set

**Source:** Guillermo Pineda-Villavicencio, [arXiv:2612.14887v1](https://arxiv.org/abs/2612.14887v1), submitted 2026-12-09, Definition 1.6, Problem 1.7 and Corollary 1.9. The source explicitly isolates the admissibility of {3} in dimension five as its only missing five-dimensional case.

**Current result (Agent 17): complete candidate, independent review pending.** In sum(x)=3 in R^6, impose x_i>=0, x_i+x_j<=2, and 2*x_2+4*x_3+200*x_4+202*x_5+204*x_6>=103. The resulting 123-vertex polytope is Minkowski indecomposable, has every 3-face decomposable, a triangular 2-face, and an indecomposable 4-face. The last three properties give D_5(P)={3}. Hence exactly six sets are admissible in dimension five: empty, {3}, {4}, {2,3}, {3,4}, {2,3,4}.

## Evidence

- [Self-contained analytic proof](im-results/one-vertex-truncation-agent17.md), immutable blob `3f2f00bdcba66b23a849a6b93c1a97c52e70eea2`. It proves the old vertex list and quadrilateral 2-faces, computes the nonsimple vertex figure (product of two triangles), uses the vertex/facet inequality for all inherited and new 3-faces, and establishes rigidity from the remaining 19 triangle equations on K6 plus the one retained cap vertex. No numerical-rank assumption.
- [Complete candidate record](../../results/records/pineda-villavicencio-admissible-five.md).

## Formal and computational certificate

[AdmissibleFive17.lean](sims/AdmissibleFive17.lean), immutable blob `fbf6e019fca104023f3821c8e8ea29d5b5d7817b`, was checked locally using Lean 4.36.0-rc2 (Std only), exit 0. It kernel-checks the exact literal homogeneous vertex list (116 old, unique removed and unique boundary, 123 distinct feasible retained/new vertices), all 22 facet-incidence masks, the v>=f+1 condition for **every** 3-face by inclusion-maximal proper facet intersections, a literal triangular 2-face, both K5 and K6-minus-one-triangle rational rigidity systems, and the general Euler/truncation count identities. Sixteen printed axiom reports contain only propext, Classical.choice and Quot.sound (or no axioms); no sorryAx, native_decide or compiler-trust axiom. Executable distinct-face counts are 141 ridges, 345 two-faces, six triangles. Reproduce with `lean problems/pineda-villavicencio-admissible-five/sims/AdmissibleFive17.lean`. The real-polytope geometric bridge and vertex-list exhaustiveness are supplied by the analytic manuscript, not asserted as fully formalized Lean geometry.

## Remaining obligations

Two independent nonauthor mathematical/source reviews and scoped priority clearance. The exact finite Lean arithmetic certificate below has passed; the analytic proof supplies the geometric interpretation and does not depend on executable rank tests. The source's all-dimensional classification Problem 1.7 remains open for dimensions beyond five; minimum-vertex Problem 1.10 also remains open, with the new upper bound n_5({3})<=123. No claim to a verified solution count before review.

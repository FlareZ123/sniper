# Pineda-Villavicencio: the missing five-dimensional admissible set

**Source:** Guillermo Pineda-Villavicencio, [arXiv:2612.14887v1](https://arxiv.org/abs/2612.14887v1), submitted 2026-12-09, Definition 1.6, Problem 1.7 and Corollary 1.9. The source explicitly isolates the admissibility of {3} in dimension five as its only missing five-dimensional case.

**Current result (Agent 17): complete candidate, independent review pending.** In sum(x)=3 in R^6, impose x_i>=0, x_i+x_j<=2, and 2*x_2+4*x_3+200*x_4+202*x_5+204*x_6>=103. The resulting 123-vertex polytope is Minkowski indecomposable, has every 3-face decomposable, a triangular 2-face, and an indecomposable 4-face. The last three properties give D_5(P)={3}. Hence exactly six sets are admissible in dimension five: empty, {3}, {4}, {2,3}, {3,4}, {2,3,4}.

## Evidence

- [Self-contained analytic proof](im-results/one-vertex-truncation-agent17.md), immutable blob `3f2f00bdcba66b23a849a6b93c1a97c52e70eea2`. It proves the old vertex list and quadrilateral 2-faces, computes the nonsimple vertex figure (product of two triangles), uses the vertex/facet inequality for all inherited and new 3-faces, and establishes rigidity from the remaining 19 triangle equations on K6 plus the one retained cap vertex. No numerical-rank assumption.
- [Complete candidate record](../../results/records/pineda-villavicencio-admissible-five.md).

## Remaining obligations

Two independent nonauthor mathematical/source reviews and scoped priority clearance. Exact finite Lean arithmetic certification is in progress; the analytic proof does not depend on it. The source's all-dimensional classification Problem 1.7 remains open for dimensions beyond five; minimum-vertex Problem 1.10 also remains open, with the new upper bound n_5({3})<=123. No claim to a verified solution count before review.

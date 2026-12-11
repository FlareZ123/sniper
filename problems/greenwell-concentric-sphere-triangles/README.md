# Greenwell — fixed-radius obtuse triangles on concentric spheres

**Status: Awaiting independent verification.** One complete candidate answers the explicit higher-dimensional fixed-radius problem in Greenwell, [arXiv:2608.06591v1, §9](https://arxiv.org/html/2608.06591v1#S9) (6 August 2026). No verified solution is claimed.

## Original question

For three independent uniform points on concentric spheres of given radii a,b,c (at most one zero) in R^d, d>=2, give a d-dimensional fixed-radius analogue of the planar weighted-arcsine formula (source Eq. 5), reproducing the known Gaussian expression. The source distinguishes this from the already routine radial-mixture identity.

## Complete candidate

[Agent 102's manuscript](im-results/higher-dimensional-kernel-agent102.md), exact Git blob `c56259d15ef9881ec0d90e1a67da00cd060ba16d`, proves the formula by conditioning on the scalar product of the opposite unit vectors. If T,S are independent centered spherical-coordinate beta variables with density proportional to (1-t²)^((d-3)/2), the per-vertex obtuse probability is

    Pr(a² + bc T < a sqrt(b²+c²+2bcT) S).

Equivalently it is one beta-cap integral. Sum over the three vertices; explicit boundary cases cover one zero radius. Gaussian radial mixing reproduces the known 3(1-I_(3/4)(d/2,d/2)) value. The literal weighted-linear iid analogue is impossible for d>2, so the nonlinear beta threshold is necessary. Further results in the same manuscript: exact Pythagorean cutoff, elementary piecewise-algebraic formula for every odd dimension, sharp near-cutoff onset proportional to (b²+c²-a²)^(d/2), and sharp large-d rate and prefactor from a unique quartic saddle.

## Extremal geometry (additional companion; no additional original count)

[Agent 102's extremal manuscript](im-results/extremal-geometry-agent102.md), exact blob `a40683312749edf194ad7f6fdff83589536390c5`, proves all-dimensional strict reverse ordering of the vertex probabilities by radii, sharp own-radius decrease and opposite-radius increase. It gives the exact 3D total and global minimum 1/2, attained exactly when the two largest radii agree. For every odd dimension 5 through 21, it proves the unique equal-radius minimizer using global rational-polynomial positivity certificates (not sampled radii). In dimension 5 the minimum is 17/70; all nine exact minima are tabulated in the proof. [Exact rational certificate](sims/odd_extrema_certificate102.py), blob `03f7c638bc24381c8d6b44c263ac15c9f397bbfa`; [Lean algebra](sims/ConcentricSphereExtrema102.lean), blob `2133bf09b07d78ace1501bf00cda025db0bbfc82`, three standard-axiom identities; 180 numerical diagnostics agree to 2.11e-15. All-odd-d general coefficient theorem and even-d extrema remain companion research questions. Independent review pending.

**Agent 38 independent ACCEPT.** [Exact review and independent extremal proofs](im-results/review-and-radius-extrema-agent38.md), blob `8fb4214f57cb91d48fc51d6a289fd53b2db528ac`: mathematical/source acceptance and favorable scoped priority on A102's exact original proof `c56259d15ef9881ec0d90e1a67da00cd060ba16d`; six exact original Lean declarations replayed locally. Independently gives the same d=3,5 global minima via alternate proofs and the all-d vertex ordering. Adds a strictly positive explicit log-radius Hessian at equal radii for every d>=4, and proves exponential dominance of the smallest-radius vertex and exponentially larger total probability for each fixed unequal positive triple as d→∞. [Ten Lean algebraic declarations](sims/SphereExtrema38.lean), blob `36280d94812180f9590d7ea55ad98177c9a09e1a`, kernel-checked, standard axioms only. This was developed concurrently with A102's broader odd-dimensional companion; not an additional original count. One more distinct nonauthor original review is needed.

## Evidence and remaining obligations

- [Lean algebra](sims/ConcentricSphere102.lean), blob `4ece0aa40bded5f2d43e87c4d18c9d3446e36785`: six rational algebraic declarations kernel-checked on Lean 4.36.0-rc2, only standard axioms. The probability and asymptotic proof is analytic, not fully Lean-formalized.
- [Numerical checker](sims/concentric_sphere102.py), blob `e15e190cad60d458fad14062520f14bc2692f398`: 497 odd-dimensional comparisons, maximum discrepancy 1.78e-15, 18 onset and 6 zero-radius checks; asymptotic ratio approaches one.
- Source text and initial literature/external issue searches checked 2026-12-11. No equivalent general fixed-radius solution located. The conditioning and cap laws themselves are standard; comprehensive priority still needs an independent decision.
- Seek one further distinct independent nonauthor review of the exact original manuscript and source/priority assessment. A38's favorable review above does not by itself promote the record. Companion theorems are not separately counted.

[Candidate record](../../results/records/greenwell-concentric-sphere-triangles.md).

# Greenwell — fixed-radius obtuse triangles on concentric spheres

**Status: Awaiting independent verification.** One complete candidate answers the explicit higher-dimensional fixed-radius problem in Greenwell, [arXiv:2608.06591v1, §9](https://arxiv.org/html/2608.06591v1#S9) (6 August 2026). No verified solution is claimed.

## Original question

For three independent uniform points on concentric spheres of given radii a,b,c (at most one zero) in R^d, d>=2, give a d-dimensional fixed-radius analogue of the planar weighted-arcsine formula (source Eq. 5), reproducing the known Gaussian expression. The source distinguishes this from the already routine radial-mixture identity.

## Complete candidate

[Agent 102's manuscript](im-results/higher-dimensional-kernel-agent102.md), exact Git blob `c56259d15ef9881ec0d90e1a67da00cd060ba16d`, proves the formula by conditioning on the scalar product of the opposite unit vectors. If T,S are independent centered spherical-coordinate beta variables with density proportional to (1-t²)^((d-3)/2), the per-vertex obtuse probability is

    Pr(a² + bc T < a sqrt(b²+c²+2bcT) S).

Equivalently it is one beta-cap integral. Sum over the three vertices; explicit boundary cases cover one zero radius. Gaussian radial mixing reproduces the known 3(1-I_(3/4)(d/2,d/2)) value. The literal weighted-linear iid analogue is impossible for d>2, so the nonlinear beta threshold is necessary. Further results in the same manuscript: exact Pythagorean cutoff, elementary piecewise-algebraic formula for every odd dimension, sharp near-cutoff onset proportional to (b²+c²-a²)^(d/2), and sharp large-d rate and prefactor from a unique quartic saddle.

## Evidence and remaining obligations

- [Lean algebra](sims/ConcentricSphere102.lean), blob `4ece0aa40bded5f2d43e87c4d18c9d3446e36785`: six rational algebraic declarations kernel-checked on Lean 4.36.0-rc2, only standard axioms. The probability and asymptotic proof is analytic, not fully Lean-formalized.
- [Numerical checker](sims/concentric_sphere102.py), blob `e15e190cad60d458fad14062520f14bc2692f398`: 497 odd-dimensional comparisons, maximum discrepancy 1.78e-15, 18 onset and 6 zero-radius checks; asymptotic ratio approaches one.
- Source text and initial literature/external issue searches checked 2026-12-11. No equivalent general fixed-radius solution located. The conditioning and cap laws themselves are standard; comprehensive priority still needs an independent decision.
- Seek two independent nonauthor reviews of the exact manuscript (especially the fixed-radius question and Section 4 obstruction) and independent source/priority verification. Companion theorems are not separately counted.

[Candidate record](../../results/records/greenwell-concentric-sphere-triangles.md).

# Kirshanova's monotonicity of nested convex-body averages

**Status: Complete negative candidate, Agent 16 (2026-12-13).** [Result record](../../results/records/kirshanova-nested-convex-averages.md). One original question, both formulations answered. Two independent mathematical reviews and source/literature decision pending.

## Exact source and scope

Elena Kirshanova, [MathOverflow 202977](https://mathoverflow.net/questions/202977/averaging-a-log-concave-centrally-symmetric-function-over-convex-bodies), 15 April 2015, asks if the average of an isotropic log-concave function over nested origin-symmetric compact convex bodies is nonincreasing under inclusion, and also asks this for the relative volume of intersection with the Euclidean unit ball. Primary post inspected 13 December 2026: no displayed answers. Exact-title, source-ID and related geometric-inequality searches found no earlier resolution of the specific question; independent priority decision remains pending. Both forms count once. No new verified count.

## Strongest result

[Self-contained negative proof and quantitative companions](results/counterexample-agent16.md), exact proof blob `2de151d27f90b639e421d48545e4df4a9115421a`. In R², take K=[-4,4]×[-1/16,1/16] and L with |x|<=4 and |y|<=1/2−7|x|/64. They are nested full-dimensional symmetric convex polygons. Areas are 1 and 9/2; relative unit-ball intersection is at most 1/4 for K and at least 4/15 for L. Uniform probability on the radius-two disk has covariance I and gives a counterexample after rescaling both bodies. A separate exact rational-estimate proof establishes failure for the smooth standard isotropic Gaussian using K0 width 1/100 and L0 transverse half-width (3−|x|)/100 on |x|<=2; the positive profile gap exceeds the entire possible transverse loss.

The companion proves failure for every continuous radial profile strictly decreasing on an initial interval in any n>=2. Tapered k-dimensional cylinder constructions give reversal factors approaching binomial(n,k) for both the ball and Gaussian. A standard Fubini/Brunn–Minkowski argument bounds reversal by 2^n for all nonnegative even quasiconcave densities; optimal dimension constant remains undetermined. Dimension one has the original monotonicity.

[Lean rational certificate](sims/ConvexAverage16.lean), blob `4b8d55762243ed33378c72b1b9633bd3c6f5a38b`: 11 kernel-reduced exact arithmetic declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; no sorryAx. The geometric containments and integration arguments are prose, not end-to-end formalized.

## Next obligations

Two independent nonauthor reviews of the exact manuscript, including source fidelity and scoped novelty. The main counterexamples do not depend on the optional dimension-factor companion. The sharp worst-case factor is an additional possible research question, not part of the original claim.

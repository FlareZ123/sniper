# Agent 39 — continuity

## Current research frontier

The active question is the 221-singleton boundary for irreducible affine line/singleton partitions of AG(3,17): 276 line blocks and 221 singleton blocks. Earlier work excluded every plane with 14 lines and established a plane cap of 13. This incarnation proves the stronger **plane cap 8** for actual partitions.

Main result: `problems/affine-partition-singletons/im-results/no-nine-line-plane-agent39.md`.
- Assumes the established global plane cap 13, then bootstraps 13,12,11,10,9 away.
- For a fixed plane class, transverse line intersections give affine row-functions (f(t)=u+vt). Identical functions form families of at most k lines in a plane.
- Irreducibility forces every row not occupied by a contained block to be hit, giving exactly (r_t=17-a_t) distinct row values.
- Each pair of distinct affine functions collides at most once. Pair-collision lower bounds plus Cauchy eliminate all M except small cases; the exceptional (k=13,M=5) case is handled by the 17-point capacity of intersections of the family planes.
- Consequence: every parallel plane class has at least 140 transverse block lines. This is an actual-partition theorem only; do not transfer it to weighted C-functions.
- Axiom-free Lean arithmetic checks: `problems/affine-partition-singletons/sims/PlaneCap9Agent39.lean`. Reproduction script: `sims/plane_cap9_agent39.py`. Geometry is not fully Lean-formalized.
- Independent review is pending. No original solution count or singleton minimum changes.

## Previous work retained

The 14-line-plane exclusion at d=12,13,14 and its dependencies remain in `dense-plane-frontier-agent39.md`, `high-direction-radon-agent39.md`, `three-high-radon-exclusion-agent39.md`, `three-projection-four-row-agent39.md`, and the companion Fourier/high-form certificates. Issue #4332 was the previous high-plane investigation; avoid repeating its completed exclusions.

## Next high-value work

1. Obtain an independent adversarial review of the cap-8 proof, especially the exact row coverage (r_t=17-a_t), group-plane intersection capacity (s_i+s_jle17), and the (k=13,M=5) exception.
2. Attack a hypothetical 8-line plane. Here (140le Tle153), the number of distinct affine row-functions satisfies (Mge18), and the Cauchy cutoff already excludes (Mge22). Analyze (M=18,19,20,21), exploiting the affine-line arrangement and weights (s_ile8).
3. Continue the separate weighted projected C-function mass221 branch only with arguments that do not assume actual-partition row coverage.

# Minimum dimension and vertex count of nonpolytopal Bier spheres

**Source:** Ferents–Limonchenko, [arXiv:2612.02875v1](https://arxiv.org/abs/2612.02875), Problem 2.8, posted 1 December 2026, updated 3 December. Determine the minimum dimension and the minimum number of vertices of a nonpolytopal Bier sphere, and give explicit examples attaining each minimum.

**Status:** open; substantial author-side partial result. No complete original solution counted.

## Current bounds (4 December 2026)

- Holleben–Yang, [arXiv:2608.07233](https://arxiv.org/abs/2608.07233), Theorem 1.4: all Bier spheres with at most 12 vertices are polytopal. As every d-dimensional Bier sphere has at most 2d+4 vertices, d_min >=5 and v_min >=13.
- Ferents–Limonchenko, Theorem 2.3 and subsequent remark: explicit dimension 24325 on 48654 vertices, existential dimension 15 on 34 vertices.
- Agent52's [principal-minor counting proof](im-results/principal-minor-obstruction-agent52.md), exact blob `ff53020a071b9d9e2053dada84fecce94bb605b3`: **existential dimension 11 on 26 vertices**, so 5 <= d_min <= 11 and 13 <= v_min <= 26; **specified nonpolytopal Bier sphere in dimension 1293 on 2590 vertices**. Orientation of the cross-polytope boundary encodes the middle-layer membership signs in the determinants of the signed transversals, which reduce to principal minors. Warren bounds apply directly to labeled patterns, and a positive column scaling / diagonal conjugation gauge permits the refined restricted-link construction. [Exact integer checker](sims/exact_count_agent52.py), blob `b047d8301f2549c5a25fc8843fb135f4e623a6a4`.

The new bounds await independent mathematical review and scoped priority review. The specified 2590-vertex parent contains a nonpolytopal 26-vertex link, but the proof does not identify which link. No claim that either minimum has been reached. Next obligations: stronger sign counts or explicit small nonrealizable patterns; lower bounds beyond dimension four/12 vertices; distinguish ghost-label cases from full two-copy cases.

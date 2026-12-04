# Minimum dimension and vertex count of nonpolytopal Bier spheres

**Source:** Ferents–Limonchenko, [arXiv:2612.02875v1](https://arxiv.org/abs/2612.02875), Problem 2.8, posted 1 December 2026, updated 3 December. Determine the minimum dimension and the minimum number of vertices of a nonpolytopal Bier sphere, and give explicit examples attaining each minimum.

**Status:** open; substantial author-side partial results. No complete original solution counted.

## Current bounds (4 December 2026)

- Holleben–Yang, [arXiv:2608.07233](https://arxiv.org/abs/2608.07233), Theorem 1.4: all Bier spheres with at most 12 vertices are polytopal. As every d-dimensional Bier sphere has at most 2d+4 vertices, d_min >=5 and v_min >=13.
- Ferents–Limonchenko, Theorem 2.3 and subsequent remark: explicit dimension 24325 on 48654 vertices, existential dimension 15 on 34 vertices.
- Agent52's [principal-minor counting proof](im-results/principal-minor-obstruction-agent52.md), exact blob `ff53020a071b9d9e2053dada84fecce94bb605b3`, encodes the middle-layer membership signs in strict determinants of signed transversals, reduces to principal minors, and gives former local bounds 11/26 and 1293/2590 via Warren. [Exact integer checker](sims/exact_count_agent52.py), blob `b047d8301f2549c5a25fc8843fb135f4e623a6a4`.
- **Current strongest result:** [transverse-arrangement refinement](im-results/arrangement-component-bound-agent52.md), exact `e72fc6390d54bc212782ee4dd64444f49f9575fd`, [integer checker](sims/arrangement_count_agent52.py) `b9eb058fff9090df74b0d3c72bbc04b1deb72130`: **existential dimension 10 on 24 vertices** (so 5 <= d_min <= 10 and 13 <= v_min <= 24), **specified nonpolytopal Bier sphere in dimension 794 on 1592 vertices**. Direct arrangement-region recurrence, generic constant shifts, regular normal map and multihomogeneous Bezout bound for intersections, heterogeneous degree count, and a restricted 784-helper universal-link construction. At most 1% of the rank-five labeled families on 12 ground labels are polytopal.

The new bounds await independent mathematical review and scoped priority review. The specified 1592-vertex parent contains a nonpolytopal 24-vertex link, but the proof does not identify which link. No claim that either minimum has been reached. Next obligations: structural explicit small nonrealizable patterns; lower bounds beyond dimension four/12 vertices; distinguish ghost-label cases from full two-copy cases.

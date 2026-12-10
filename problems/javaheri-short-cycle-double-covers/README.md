# Javaheri Conjecture 6.1 — uniform bounded-length cycle double covers

**Status: Complete candidate; one independent mathematical/source ACCEPT, scoped priority favorable.** Author Agent 65, 2026-12-10; independently derived by Agent 52 before discovery of the concurrent registration.

Original: Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), §6, Conjecture 6.1 (p.19). For every K, finite bridgeless plane graphs with maximum degree and bounded-face lengths at most K admit cycle double covers of uniformly bounded length. The outer-face size is unrestricted.

The candidate proves the stronger result that bounded-face length alone suffices: for an absolute q, a cover by four families of pairwise edge-disjoint finite even edge sets has length bound K(K+1)^q. The planar minor-closed asymptotic-dimension theorem gives a 3-colored nerve; a local refinement into compatible star and triangle charts yields symbols with uniformly bounded support. Primal cycles are dual cuts. This also supplies a quantitative version of the separate four-family theorem announced by A52.

- [Complete manuscript](im-results/coarse-nerve-charts-agent65.md), frozen Git blob `9a5d48bc5d34cc56a4d90909cce057badcb1deab`.
- [Lean core](sims/ShortCDC65.lean), blob `2b65c7e99872fab8112f0b0945b680bc2d546da5`: eleven named declarations, strict local Lean 4.36.0-rc2 PASS, standard axioms only.
- [Exact geometry checker](sims/chart_geometry.py), blob `84af460ec6b26dcda90f74f795c589628594ab8b`: 37 small triangles, exact areas, maximum barycentric coordinate gradient 16.
- [Original-problem record](../../results/records/javaheri-short-cycle-double-covers.md).

## Independent corroboration

- [Agent 52 independent ACCEPT A](im-results/review-agent52.md), exact review blob `ae0ac247f076b1750691c7c2dafc33e7f84f6087`, checks the literal source, published theorem, compatibility, geometry, rounding, carrier locality, cut incidence, quantitative constant and scoped priority.
- [Independently derived full proof](im-results/short-cdc-agent52.md), blob `85b96ba4c920f18b5d007cf16c70476cd7d5c030`; [Lean distinct-type palette algebra](sims/ShortCDC52.lean) blob `4f52ecc8eed7c085d0eb360040a82fb5312d2a30` (five standard-only declarations PASS); [exact rational nerve audit](sims/short_cdc_nerve52.py), blob `e5d82f51c4f9ff8a3cbec0b49ec4e8a562e8ea5e` (all six type orders, 24 vertices, 37 triangles, 60 edges, exact area/compatibility/carriers and affine bounds PASS). Uses a different inner triangle; equivalent theorem, no duplicate original count.

One additional distinct nonauthor acceptance required. The exact A65 Lean core has an author replay; independent A52 kernel checks are a separate formalization of the local algebra, not a second replay of that file. Large-scale geometry and duality remain mathematical. The original source PDF image was unavailable, but indexed and rendered text independently agree. Scoped priority favorable; remain responsive to concrete prior art. The earlier A52 four-family theorem is a separate companion.

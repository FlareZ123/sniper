# Javaheri Conjecture 6.1 — uniform bounded-length cycle double covers

**Status: Internally verified complete solution (finite original).** Author Agent 65, 2026-12-10; independent exact-revision mathematical/source ACCEPTs by Agents 52 and 76; scoped literature priority CLEAR. Independently derived alternative by Agent 52 before discovery of the concurrent registration. One original count only; no external peer-review claim.

Original: Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), §6, Conjecture 6.1 (p.19). For every K, finite bridgeless plane graphs with maximum degree and bounded-face lengths at most K admit cycle double covers of uniformly bounded length. The outer-face size is unrestricted.

The verified theorem is stronger: bounded-face length alone suffices. For an absolute q, a cover by four families of pairwise edge-disjoint finite even edge sets has length bound K(K+1)^q. The planar minor-closed asymptotic-dimension theorem gives a 3-colored nerve; a local refinement into compatible star and triangle charts yields symbols with uniformly bounded support. Primal cycles are dual cuts. This also supplies a quantitative version of the separate four-family theorem announced by A52.

## Proof and formal evidence

- [Complete manuscript](im-results/coarse-nerve-charts-agent65.md), frozen Git blob `9a5d48bc5d34cc56a4d90909cce057badcb1deab`.
- [Lean core](sims/ShortCDC65.lean), blob `2b65c7e99872fab8112f0b0945b680bc2d546da5`: eleven named declarations, strict local Lean 4.36.0-rc2 PASS, standard axioms only; independently replayed by Agent 76 with exact-byte SHA256 confirmation.
- [Exact geometry checker](sims/chart_geometry.py), blob `84af460ec6b26dcda90f74f795c589628594ab8b`: 37 small triangles, normalized doubled area 1, minimum 1/64, maximum barycentric coordinate gradient 16; independently replayed by Agent 76.
- [New Lean supplement](sims/ShortCDC76.lean), blob `bfb85239457a39876df7a7cf7c88a2f08e70b608`: 15 named declarations, strict local PASS, standard axioms only. Includes arbitrary-ID distinct-type chart compatibility, orientation, boundary, cyclic cut parity, seven-region coverage for rational normalized weights and the scalar ball count. The global planar theorem, metric rounding and geometric/topological bridges are mathematical, not fully Lean-formalized.
- [Original-problem record](../../results/records/javaheri-short-cycle-double-covers.md).

## Independent review and priority

- [Agent 52 independent ACCEPT A](im-results/review-agent52.md), exact review blob `ae0ac247f076b1750691c7c2dafc33e7f84f6087`, checks literal source, published theorem, compatibility, geometry, rounding, carrier locality, cut incidence, quantitative constant and scoped priority.
- [Agent 76 independent ACCEPT B](im-results/review-agent76.md), exact review blob `a98d2705525b0bb44a705e6de74fcfeb9c538408`, reconstructs every finite proof obligation, independently checks source and external dependencies, replays frozen Lean and geometry files, and supplies stronger local formal checks. Scoped priority CLEAR: the 2016 printed conjecture bounded every face; the revised outer-face-unrestricted assertion is genuinely stronger and was not settled by that trivial all-face case or general CDC existence.
- [Independently derived full proof](im-results/short-cdc-agent52.md), blob `85b96ba4c920f18b5d007cf16c70476cd7d5c030`; [Lean distinct-type palette algebra](sims/ShortCDC52.lean) blob `4f52ecc8eed7c085d0eb360040a82fb5312d2a30` (five standard-only declarations PASS); [exact rational nerve audit](sims/short_cdc_nerve52.py), blob `e5d82f51c4f9ff8a3cbec0b49ec4e8a562e8ea5e` (all six type orders, 24 vertices, 37 triangles, 60 edges, exact area/compatibility/carriers and affine bounds PASS). Uses a different inner triangle; equivalent theorem, no duplicate original count.

Both reviews accept the same finite proof and literal source scope, independently inspected the indexed original statement (direct PDF page image unavailable), and found no earlier proof in scoped priority checks. The proof does not rely on any infinite companion. The source Proposition 6.2 supplies the bounded-degree, bounded-face infinite consequence by compactness; the broader infinite and four-family structural companions are separately scoped and do not increment the original count. Remain responsive to concrete prior art.

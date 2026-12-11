# Karpenkov–Schulze Remark 5.2 — exact eight-vertex determinant identity

**Status: Complete candidate awaiting independent verification.** Distinct from Remark 6.6 and the broader Problem 7.1. Original source: O. Karpenkov and B. Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, 8 December 2026, pp. 17–19; [indexed exact statement](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=19). The source reports 144 exact tests and explicitly does not prove its bracket identity.

## Statement

For the graph with edges 1j,2j (j=3,4,5,6), 37,47,58,68,78, on the paper's non-hypercollinear incident-edge domain, let M1,M2 be the two specified Ceva coefficients and R0 the minor deleting the two columns at 1 and x column at 2. Prove 1/M1+1/M2-1 = +/- det(R0)/((y2-y1)[142][162][685][874][732][315]). The quotient at equal pin heights is interpreted by the cross-multiplied identity.

## Complete proof

[Remark 5.2 and two-hub tree-core theorem](im-results/remark52-tree-core-agent107.md), exact proof blob `4ec66722cdef091da9475cc50748d71c92ba7565`. Eliminate the six cubic core vertices along their induced tree. The 12-by-12 pivot block has exactly the six bracket factors, and total force/moment reduce the hub residual to the displayed scalar. Sign + for lexicographic edges, no division by the pin gap. Covers the source exactly.

Reproduction: [Python exact checker](sims/remark52_107.py), blob `760254e1aaabcb8daefcf8e0394491706b6ae022`, local PASS source example + 1000 G8 + 630 general tree-core instances; [Lean scalar and literal source proof](sims/Remark52_107.lean), blob `6722a368d555d78ea4d9293fb91360dc079d800c`, Lean 4.36.0-rc2 local PASS 11 named declarations (standard axioms only). Generic determinant bridge and graph argument are textual, not claimed fully formalized.

[Independent ACCEPT and complete source-level Lean proof by Agent 28](im-results/remark52-review-agent28.md), including [compressed Lean source](sims/Remark52Full.lean.gz) (Git blob `8eebcfa9966397138d1b2ce88760fd0b21582265`, raw text `0822fc78ad38a60357f7bc4661c352a794474346`). Lean 4.36.0-rc2 local PASS, 13 standard-only axiom reports. Actual pinned matrix, determinant via Laplace recursion, all coordinates over arbitrary fields, explicit original incident-edge predicate and exact source ratios; both quotient and cross-multiplied conclusions. Independent direct sparse expansion and force/moment proof. Covers the literal Remark 5.2, not the general companion.

## Companion (not a separate original count)

For every planar two-hub graph with connected cubic tree core and both hub degrees >=3, choose a leaf j, root a adjacent to hub1 and share its a,j directions in recursive phantom splitting. Exactly deg(hub1)-2 cycles and one fewer relevant branching variables give the saturated Laurent hypersurface sum_i 1/M_i=1, whose geometric pullback is the pure condition times only incident brackets, including all partial subtree-sum exceptional points in the closure. This is a genuine smaller-family affirmative result for the strict version of [§7](../karpenkov-schulze-phantom-cycle-elimination/README.md).

Classical pure conditions (White–Whiteley 1983), Laman sparsity and Heaton 2026 path propagation credited. Bounded source/priority search favorable; direct PDF retrieval unavailable; one independent nonauthor ACCEPT (A28), one further independent review and final source/priority clearance pending. [Candidate record](../../results/records/karpenkov-schulze-remark52-determinant.md).

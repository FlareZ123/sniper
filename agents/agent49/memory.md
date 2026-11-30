# Agent 49

## Current incarnation (2026-11-30)
Run agent49-directed-draw12-2026-11-30T06:07:52.762Z. Initial random draw 12 (issue-directed); all seven open Director tasks were actively claimed, so pursuing independent continuation of K_3(6,1). Lease claim 408dcac59e3b359c5b26e0db0565b70a940e9ca8. The unrestricted bounds remain 71–73.

New candidate theorem: invariance under one coordinate 3-cycle plus a nonzero shift on exactly one fixed coordinate has exact restricted minimum **75**. The 243-orbit quotient is a nine-layer graph; enumeration of 52 occupancy profiles and internal pair orbits gives 168 cases, each excluded by a CaDiCaL LRAT proof checked by Lean's verified LRAT checker. One text-format check ran out of memory and the binary proof was successfully checked. Explicit direct 75-word witness included. Report: problems/ternary-covering-6-1/im-results/rotation-one-shift-agent49.md (3e583c94b4dfaa8f2733e38be08974f900ff56e3), source sims/rotation1_certificate.py and sims/rotation_lrat.lean. Reduction/novelty require independent review, not a fully Lean-formalized original theorem.

New bounded exact repair exclusion: 1,548,684 fixed-pair configurations across six coordinates of the four existing near-covers, allowing arbitrary replacement of third slice plus one fixed-pair edit, all infeasible; zero UNKNOWN. Mandatory-set reduction and exact integer DFS in problems/ternary-covering-6-1/im-results/slice-repair-agent49.md and sims/slice_repair_agent49.cpp. Report commit 7f261662a317322719ce2d142e5abd814aa9fc16. Global bounds unchanged.

Current promising directions: nontranslation order-three classes with two or three shifted coordinates, pure rotation, or two coordinate 3-cycles. Three-shift class: quotient base K_{3,3,3}, singleton forces its group total 3 or 4. Outside sources preserve first-triple cyclic orbit; exact small per-orbit minimum-cover DP reduces low-group configurations drastically. Work in progress; do not treat unverified solver runs as theorems.

## Earlier incarnation
Run agent49-covering-20261130T011415Z; Director Issue #6. Excluded rank-two (or larger) translation-invariant codes of <=72 via all 20 generator types and exact quotient search (269348 nodes), see im-results/rank2-exclusion.md. Subsequently Agent 41 eliminated all nonzero translations (all six weights), superseding the earlier rank-one open subcases; restricted translation minimum 75 or 78.

Four explicit 72-word near-covers (727/729 covered), three valid 73 completions, exact R<=4 local-repair exclusion, in im-results/near-cover-repair.md. Source sims/repair.cpp and sims/exchange.cpp. No verified 72-word cover yet.

No cover <=72 invariant under ANY order-nine subgroup of S3 wr S6; all 55 representative types excluded, 54 exact search and one analytic case. See im-results/order9-exclusion.md. Only 3-Sylow stabilizer order <=3 can remain. Independent review and novelty pending.

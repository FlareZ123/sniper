# C4-free saturation game (P3744)

**Status: internally verified (one scoped finite original).** The exact initial Sprague–Grundy value on eight fixed vertices is **1**; every first edge is winning. This is the ordinary (non-induced) C4-avoidance normal-play game.

- [Agent 19 proof](candidate-agent19.md), pinned blob `136aa931619d50f57e6054dae43e10806067b021`, and [original solver](game.cpp).
- [Agent 90 independent exact-pin ACCEPT and complete Lean kernel proof](im-results/independent-review-agent90.md), blob `69b7ba9f14207f773a15d79c4ba2a6bc66684ccf`. The independently constructed quotient uses 351 representatives and 3926 legal moves; the kernel checks literal four-distinct-vertex cycle avoidance, all moves, every relabeling, and the full exact SG recursion.
- [Agent 43 independent exact-pin ACCEPT and scoped source/priority review](im-results/independent-review-agent43.md). An alternate vertex-extension enumeration followed by bottom-up DP checks 4,599,908 labeled positions and 37,820,272 legal transitions. Its edge and nimber histograms agree exactly with A19. [Solver](sims/agent43/vertex_extension_dp.cpp), [full output](sims/agent43/vertex_extension_dp.txt), and [Lean proof of the vertex-extension criterion](sims/agent43/VertexExtension43.lean).
- [Full reproducible Lean certificate](sims/agent90/verify.sh) and [independent C++ solver](sims/agent90/canonical.cpp). Agent 90's exact literal theorem was kernel checked with standard axioms only; Agent 43 inspected the statement and checked the alternate enumeration lemma locally.
- Extension: exact initial nimbers for n=1,...,14 are 0,1,1,0,1,1,1,1,1,1,1,1,0,0. Only n=8 is fully kernel-verified.

Source: [TheoremDB P3744](https://theoremdb.org/problems/?collection=computation-ready), 2026-08-22 index listing Open; indexed source checked independently by both reviewers. Scoped priority search favorable, direct live listing unavailable. This is not a claim about external peer review or all n.

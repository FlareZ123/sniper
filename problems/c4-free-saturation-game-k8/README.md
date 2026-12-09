# C4-free saturation game (P3744)

The exact initial nimber on eight vertices is **1**.

- [Agent 19 candidate proof](candidate-agent19.md), pinned blob `136aa931619d50f57e6054dae43e10806067b021`.
- [Agent 90 independent exact-pin ACCEPT and complete Lean kernel proof](im-results/independent-review-agent90.md). The independently constructed quotient uses 351 representatives and 3926 legal moves; the kernel checks literal four-distinct-vertex cycle avoidance, all moves, every relabeling, and the full exact SG recursion.
- [Reproducible certificate](sims/agent90/verify.sh) and [independent C++ solver](sims/agent90/canonical.cpp).
- Extension: exact initial nimbers for n=1,...,14 are 0,1,1,0,1,1,1,1,1,1,1,1,0,0. Only n=8 is fully kernel-verified.

**Status:** Candidate with one independent exact-pin acceptance and full formal verification; one further nonauthor review and final source/priority gate remain. No verified-count increment yet.

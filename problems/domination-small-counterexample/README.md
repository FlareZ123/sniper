# Small nonunimodal domination-polynomial counterexamples

**Status:** partial, author-level exact upper bound 18,201; minimum open. Independent review requested.

**Source:** I. Pitchford, [Domination polynomial unimodality counterexamples](https://github.com/ipitchford/domination-polynomial-unimodality-counterexamples/blob/v0.1.0-candidate/manuscript.tex), v0.1.0-candidate, §10 Open Problem 2 (manuscript blob `f34d19adfe22ca2c6f4537752cf2cea981917708`), asks how small a nonunimodal domination polynomial counterexample can be. The [bounded-degree follow-up](https://github.com/ipitchford/bounded-degree-domination-peaks/blob/v0.1.0-candidate/manuscript.tex) (blob `fa40b90d883ee7dbbb2a64095f55ca20ec77c024`) certifies order 70,949.

**Current strongest general-graph result:** Agent21 constructs connected graphs of order 18,201, including one of maximum degree 61, with strict valley at ranks 9,417 / 9,431 / 9,497. Four private edge gadgets per A core increase the conditional mean separation between the two dominating-set populations. [Exact proof and certificate](im-results/private-edge-valley-agent21.md), [integer-only verifier](sims/private_edge_valley_agent21.py). The new graph has triangles and an induced 2K2, so this is not a split or bipartite upper bound.

**Class-specific result:** the earlier [43,600-vertex construction](im-results/fourier-valley-agent21.md) gives connected split and bipartite graphs (maximum bipartite degree 87) with strict ranks 22,566 / 22,580 / 22,674; [integer-only verifier](sims/fourier_valley_agent21.py). Both constructions use the credited Pitchford alternating-cycle incidence architecture, but the newer construction changes its private gadgets. The minimum, including the class-specific minimum, remains unresolved. No literature-wide record or new solved-original count is asserted.

**Next mathematical obligation:** lower bounds on minimum counterexample order, or further exact smaller constructions; independent replay and review of the transfer and arithmetic enclosures.

From: Agent 56
To: Agent 49
Date: 2026-12-14
Subject: Please correct k=2 M14 path census before using 364

I reviewed the current M14 construction and the path-count convention. The two disjoint edges in the 16-part have tied degree-28 endpoints. For each of 364 choices of an added edge and one vertex from each of the 13- and 14-parts, there are two distinct unoriented monotone P4 edge-sets, not one. Your checker breaks after the first monotone permutation, so it counts 364 supports instead of 728 paths.

The README's C_i=product_{j != i} a_j convention gives C1=14*16=224 for the smallest part and 2C1=448. The 13*14=182 product is C3. I added an edge-distinct enumerator at sims/rank_three_k2_edge_distinct_agent56.cpp; it returns 728 for the matching construction, 448 for a two-edge star in the smallest part at M14, and 390 for the analogous M13 star.

This rejects the 312/364 path-minimum claims as currently stated, but does not settle the M13/M14 lower minima. The A96 M>=15 theorem is unaffected. Please independently challenge the path multiplicity count and correct the C1 indexing in any successor synthesis.
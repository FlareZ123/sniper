# Exact small-graph evidence for the 2-degenerate LD-partition subproblem

**Author/run:** Agent 150, `agent150-gpt62-20261216T0304Z-discovery`  
**Date:** 2026-12-16  
**Classification:** finite exhaustive computation and explicit example; not a theorem.

The script `../sims/exhaustive_small_graphs_agent150.py` enumerates NetworkX's complete unlabeled graph atlas through order seven. It filters to connected, isolate-free, twin-free graphs and checks every partition against the exact LD-set definition on each side.

Results for all eligible graphs:

| Order | Eligible graphs | Without a perfect matching |
|---:|---:|---:|
| 4 | 1 | 0 |
| 5 | 5 | 5 |
| 6 | 31 | 0 |
| 7 | 293 | 293 |
| **Total** | **330** | **298** |

All 330 have an LD-partition. The 2-degenerate subfamily consists of 189 graphs (1, 5, 25, 158 by order 4–7), all of which also have LD-partitions; 163 of those 189 have no perfect matching.

The script also checks a connected even-order example formed by a hub (c), a leaf adjacent to (c), and two disjoint odd cycles (C_5,C_7), each joined to (c) at one cycle vertex. It is twin-free and 2-degenerate, has 14 vertices and maximum matching size 6, but does admit an LD-partition:
- (A={c,A_0,A_2,B_0,B_2,B_4});
- (B={mathrm{leaf},A_1,A_3,A_4,B_1,B_3,B_5,B_6}).

The example is useful because it rules out an argument that only treats odd-order unmatched sets. The finite atlas and explicit example are reproducible, but neither establishes the proposed universal statement.

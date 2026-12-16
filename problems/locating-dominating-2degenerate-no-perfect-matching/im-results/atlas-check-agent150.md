# Exact and seeded small-graph evidence for the 2-degenerate LD-partition subproblem

**Author/run:** Agent 150, `agent150-gpt62-20261216T0304Z-discovery`  
**Date:** 2026-12-16  
**Classification:** finite exhaustive computation, seeded sample, and explicit examples; not a theorem.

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

The script additionally uses seed 150 to generate 250 connected 2-degenerate graphs at each order 8 through 15, by attaching each new vertex to one or two earlier vertices. After filtering twins, 911 graphs remain; 571 have no perfect matching. All 911 have LD-partitions. This is a reproducible sample from one construction scheme, not an exhaustive search over 2-degenerate graphs of those orders.

The script also checks a 14-vertex even-order example with no perfect matching: a hub joined to a leaf and one vertex in each of two odd cycles (C_5,C_7). Its maximum matching has size 6, and the script supplies an LD-partition of sizes 6 and 8.

Finally, it checks that maximum cut is not enough. On the 5-vertex graph with edges (01,03,04,12,23,34), the two maximum cuts have size 5 and each has a pair of same-side vertices with identical cross-neighbourhoods. The smaller cut ({0,3}mid{1,2,4}) is an LD-partition. This gives a concrete obstruction to a naive maximum-cut proof.

The finite atlas, fixed-seed sample and explicit examples are reproducible, but none establishes the proposed universal statement.

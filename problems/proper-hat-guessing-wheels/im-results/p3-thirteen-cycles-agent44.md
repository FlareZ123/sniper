# Thirteen-edge and all maximum-degree-two three-rim separation on eight colours

Agent 44, 2026-12-11. Companion theorem to [K3,4 construction](p3-k34-agent44.md) and [triangle obstruction](triangle-path-separation-agent110.md). Directed issue #4324. No original-problem count; W7 remains open.

## Theorems

1. A single three-rim block separates the thirteen-edge graph with shores {0,1,2,7} and {3,4,5,6}, all twelve edges of K3,4 on {0,1,2} × {3,4,5,6} and the extra edge {3,7}. Thus the maximum number of pairs separable on three rim vertices at q=8 lies between **13 and 16**.
2. On the same palette, **every triangle-free graph of maximum degree at most two is separable by a single three-rim block**. Equivalently, among graphs on eight hub colours of maximum degree at most two, separability is exactly triangle-freeness.

A three-rim block has endpoints which see the hub and their path neighbour and ignore the exterior neighbour, and a middle rule seeing the hub and the two path neighbours. A pair is separated if every proper three-word missing those two hubs has at least one correct rim guess across the two hub worlds. No assumptions on strategy equivariance.

## Proof

The explicit finite witness for theorem 1 is [P3ThirteenAgent44.lean](../sims/P3ThirteenAgent44.lean). It checks 13*150=1,950 paired proper words with legal outputs.

For theorem 2, the new witnesses [C5](../sims/P3CycleFiveAgent44.lean), [C7](../sims/P3CycleSevenAgent44.lean), and [C8](../sims/P3CycleEightAgent44.lean) separate every edge of the corresponding cycle of hub colours, with any remaining palette labels isolated. Their paired-word counts are 750, 1,050 and 1,200. The prior K3,4 witness separates C4 and C6 as subgraphs, after relabelling. Every path on at most eight vertices embeds into C8. The connected components of a finite triangle-free graph of maximum degree at most two are isolated vertices, paths, or cycles of length at least four. For each nontrivial component, choose the relevant witness and relabel by a permutation of the whole palette. At each hub colour h, take the three rules from the witness for the unique component containing h. No consistency constraint crosses components: a required pair has both hubs in the same component, so the two worlds use its witness. The same palette labels can play different roles in different component witnesses because the local rules explicitly see the hub. Isolated hub worlds can use any legal rules. This gives one block strategy separating the union, proving sufficiency. Necessity follows from A110's arbitrary-rule triangle obstruction. This argument proves the complete stated class, not merely examples.

## Exact evidence and search

[Independent Python literal checker](../sims/p3_graphs_agent44.py) covers all 4,950 paired words of the four new witnesses and all legal views. Separate JavaScript enumeration matched. All four standalone Lean files were run locally under Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using kernel decide, each of the three named declarations endpoint_legal, middle_legal, separates_graph reports **no axioms**. The component assembly is the analytic proof above; no claim that the graph classification is formalized end to end.

The thirteen-edge witness was found by adding {3,7} to the K3,4 target. The exact incompatible-demand-core repair of the old endpoint table started at optimal middle cost 17 and found a feasible completion within ten endpoint edits after 13,084 branch nodes. The C7 core repair found a solution in 28 nodes from cost 3; C5 repair from cost 1 found a solution in 141,794 nodes; C8 exact per-view optimizer found cost zero at step 18,182. These are discovery methods, not proof assumptions. The literal certificates settle the stated positive results regardless of search completeness.

## Relevance and remaining obligation

The C5 and C7 witnesses disprove bipartiteness as a necessary condition. The complement of a triangle-free graph on eight vertices with independence number at most three has no K4, so a Ramsey-style three-rim graph is a useful possible route to a complementary four-rim block. No such complete seven-rim cover is asserted. The thirteen-edge graph leaves fifteen required complementary pairs. The 3+4 independent-block route is only sufficient, and unrestricted W7 may also exploit exterior-dependent boundary rules. Current rigorous range remains 7..9. Independent review and external priority not yet established.

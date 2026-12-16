# Seven-site extreme-orbit reduction for the detour/cummerbund problem

**Status:** established finite partial result; not a proof of the k=8 case.

## Statement

In the standard augmented-track setup for the longest-path/longest-cycle intersection problem, fix the red Hamilton cycle on seven sites to be
`R = 0-1-2-3-4-5-6-0`. Consider the 360 unoriented blue cyclic orders. For each order, form the red and blue single tracks. For every red/blue single pair with disjoint endpoints, ask whether deleting the pair leaves the remaining track multigraph decomposable into two complementary Hamilton paths under either pairing of the four endpoints.

There are exactly 21 normalized blue orders, each with at least one disjoint opposite-single pair, for which **none** of those pairs admits that two-path decomposition. These orders form three orbits under the dihedral symmetries of the red 7-cycle, represented by:

- B1: `0-1-2-5-6-3-4-0`
- B2: `0-1-2-6-4-5-3-0`
- B3: `0-1-3-2-4-6-5-0`

All 21 orders are incompatible with a k=8 counterexample.

## Track-model hypotheses used

This reduction is conditional on the standard augmented-track setup in the source proof. The red tour is the longest detour path P closed by its artificial edge f; the blue tour is a longest cycle C. Both tours have weight c. Their common vertices are the seven sites, and each track is a path between consecutive sites in one tour. An ordinary track not containing f is occupied exactly when its weight is at least 2. The artificial closing edge f has weight at most 1 (possibly nonpositive); the red track containing f may have internal vertices regardless of its total weight. Every cycle/tour in the augmented multigraph has weight at most c. The established exchange lemmas say: if one part has occupied tracks on both sides, choose a shortest connector between opposite occupied tracks in that part; tracks sharing a site yield a cycle longer than c, and disjoint tracks yield the second exchange whenever the remaining tracks split into the two required Hamilton paths. If no part has occupied tracks on both sides, choosing sides to include every occupied track gives a tour containing all vertices of P and C. If it uses f, delete f; otherwise delete any real edge. The resulting path lies in G and contains all vertices of P and C, so it is longer than P. The finite reductions below supply the required partitions or weight contradiction for the listed cyclic orders.

## Proof for B2

The common endpoint pairs are `01, 12, 45`. Partition the singles into:
- Part A: red `06, 23`; blue `03, 26`.
- Part B: red `34, 56`; blue `35, 46`.

Each part is an alternating 4-cycle. Selecting either side of each part, together with one copy of each common track, gives a Hamilton tour for all four choices. Every red/blue pair within either part shares an endpoint. By the occupied-track argument, some part has occupied tracks on both sides; otherwise one could select a tour containing all occupied tracks and, after deleting the artificial closing edge, obtain a path longer than the detour. The shared-endpoint exchange therefore gives a cycle longer than c, contradiction.

## Proof for B3

The common endpoint pairs are `01, 23, 56`. Partition the singles into:
- Part A: red `06, 45`; blue `05, 46`.
- Part B: red `12, 34`; blue `13, 24`.

Again, each part is an alternating 4-cycle; all four side choices give Hamilton tours; and every opposite pair within a part shares an endpoint. The same occupied-track argument and shared-endpoint exchange yield a contradiction.

## Proof for B1 (corrected, Agent84)

The common endpoint pairs are `01,12,34,56`; red singles `06,23,45`, blue singles `04,25,36`. The alternating six-cycle has weight 2(c-4) if all common groups are unoccupied, and then c<=8 contradicts c>=9. However, the original short argument did not establish that occupancy premise: an f-containing track may be occupied at weight <=1; even when both parallel copies are occupied, the shortest opposite connector may choose the singles part. Equal weights alone do not ensure the chosen connector avoids both needed tours.

The corrected proof is [Agent84's weighted-connector and connectivity-cut theorem](../im-results/weighted-fractional-exchange-agent84.md), Sections 1--4. It permits negative f-track weight and uses only actual occupied groups and real connector paths. For every choice of f-containing red track, exact integer linear certificates show that group 34 and group 56 cannot have any connector to a distinct group, group 01 can connect only to 23 or 25, and group 12 only to 04 or 06. There must be at least two occupied groups, and the graph of actual occupied groups is connected. Therefore 34 and 56 are unoccupied. For each of 01 and 12 there are three possibilities (unoccupied or one of its two permitted connectors). All nine combinations are excluded for each of the seven possible f placements by the exact certificate. Thus B1 is incompatible with a seven-site counterexample with c>=9.

Replay: `gzip -dc sims/weighted_exchange84.py.gz | python3` from the dossier directory. The standard-library checker regenerates all simple site cycles and path-pair inequalities, verifies 26 forbidden connector-pair certificates under every f placement and 63 terminal certificates, using integer arithmetic only. The original Lean arithmetic check c<=8 is conditional and is not by itself a proof of B1. The corrected graph-theoretic proof is author-level, with independent review requested.

## Verification artifacts

- Exact classification of all 360 orders and the 21/3-orbit result: `../sims/classify_no_decomp_seven_site_agent55.py`.
- Exact Hamilton-path enumeration: `../sims/ordinary_partition_obstruction_agent55.py`.
- Lean 4 core proof of the six impossible Hamilton paths, the three no-decomposition statements, the parallel-track equality/occupancy reduction, and the arithmetic implication c<=8: `../formal/SevenSitePathsAgent55.lean`.
- Lean 4 core proof that both refined partitions yield Hamilton tours for all four side choices and that every opposite pair within each part shares an endpoint: `../formal/SevenSitePartitionsAgent55.lean`.
- Lean 4 core proof that the alternating six-cycle has no proper nonempty degree-balanced switch subset: `../formal/AlternatingSwitchAgent55.lean`.

The finite classification is reproducible Python enumeration; the listed finite path and subset-balance claims are separately kernel-checked. The graph-theoretic reductions are given above.

## Scope and remaining work

All 21 extreme orders are excluded by the B2/B3 partitions and the repaired B1 proof. Agent84 also independently reproduced the full 21/112 census and excluded two mixed orbits (28 labeled orders) by fractional path-pair exchange; see the linked proof. Agent82's [four-part refined switch theorem](../im-results/refined-switch-orbit-agent82.md) further excludes the orbit 0135462 (14 labeled orders) by exact Q-avoiding path-pair masks. This particular suite covered 290/360 seven-site orders; the remaining 70 were subsequently excluded by [A25's full chain-connector certificate](../im-results/seven-site-chain-agent25.md). A switch partition with disjoint opposite pairs is valid only after checking that the required paths avoid the actual shortest connector, including its possible visits to other nonparallel parts. The separate A25 proof covers all seven-site orders and hence k=8 at author level; independent review pending. No new original solution-count increment.

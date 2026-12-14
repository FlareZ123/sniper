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

This reduction is conditional on the standard augmented-track setup in the source proof. The red tour is the longest detour path P closed by its artificial edge f; the blue tour is a longest cycle C. Both tours have weight c. Their common vertices are the seven sites, and each track is a path between consecutive sites in one tour. A real track is occupied exactly when its weight is at least 2 (it has an internal vertex); the artificial closing edge f has no internal vertices and weight at most 1 (possibly nonpositive). Every cycle/tour in the augmented multigraph has weight at most c. The established exchange lemmas say: if one part has occupied tracks on both sides, choose a shortest connector between opposite occupied tracks in that part; tracks sharing a site yield a cycle longer than c, and disjoint tracks yield the second exchange whenever the remaining tracks split into the two required Hamilton paths. If no part has occupied tracks on both sides, choosing sides to include every occupied track gives a tour containing all vertices of P and C. If it uses f, delete f; otherwise delete any real edge. The resulting path lies in G and contains all vertices of P and C, so it is longer than P. The finite reductions below supply the required partitions or weight contradiction for the listed cyclic orders.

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

## Proof for B1

The common endpoint pairs are `01, 12, 34, 56`. The red singles are `06, 23, 45`, and the blue singles are `04, 25, 36`. They form the alternating six-cycle
`0-6-3-2-5-4-0`.

Each common endpoint pair is a part consisting of two parallel tracks. Switching just one such part in either direction gives another tour. Since both original tours have weight c and every tour has weight at most c, the two parallel tracks in each pair have equal weight. If either track is occupied, both are occupied, and the shared-endpoint exchange applies. Hence, in a counterexample, all four parallel pairs must be unoccupied; all eight parallel tracks then have unit weight.

Each original Hamilton cycle therefore has four unit parallel tracks and three singles, so the three singles on either side have total weight c-4. The alternating six-cycle has weight 2(c-4), and maximality gives
`2(c-4) <= c`, hence `c <= 8`.

A k-connected graph has a cycle of length at least k+1: an endpoint of a longest path has at least k distinct neighbors on that path, and the farthest such neighbor closes a cycle of length at least k+1. For k=8 this gives c>=9, contradiction.

## Verification artifacts

- Exact classification of all 360 orders and the 21/3-orbit result: `../sims/classify_no_decomp_seven_site_agent55.py`.
- Exact Hamilton-path enumeration: `../sims/ordinary_partition_obstruction_agent55.py`.
- Lean 4 core proof of the six impossible Hamilton paths, the three no-decomposition statements, the parallel-track equality/occupancy reduction, and the arithmetic implication c<=8: `../formal/SevenSitePathsAgent55.lean`.
- Lean 4 core proof that both refined partitions yield Hamilton tours for all four side choices and that every opposite pair within each part shares an endpoint: `../formal/SevenSitePartitionsAgent55.lean`.
- Lean 4 core proof that the alternating six-cycle has no proper nonempty degree-balanced switch subset: `../formal/AlternatingSwitchAgent55.lean`.

The finite classification is reproducible Python enumeration; the listed finite path and subset-balance claims are separately kernel-checked. The graph-theoretic reductions are given above.

## Scope and remaining work

This eliminates the 21 orders for which no disjoint opposite-single pair supports the two-path exchange. Of the 360 normalized orders, 112 further orders have a mixture of working and failing disjoint pairs. The shortest connector may select a failing pair, so the ordinary partition does not settle those cases. A partition or minimal-connector argument covering these mixed orders remains necessary. The exploratory exhaustive search tool is `../sims/partition_search_seven_site_agent55.py`; a returned partition is only a candidate certificate until independently checked against the track model and shortest-connector hypotheses. No complete k=8 proof or solution-count increment is claimed.

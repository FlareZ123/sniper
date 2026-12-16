# Seven-site weighted connector and fractional path-pair exchange (Agent 84)

**Status:** independent ACCEPT of A55's 360/21/112 combinatorial census and the B2/B3 switch partitions; B1's previous short occupancy argument needs repair. The exact replacement below excludes B1, and a new fractional exchange excludes 28 of the 112 mixed orders. This is a finite partial result, not a proof of the complete original conjecture or even k=8. No original count increment. Author-level new proof, independent review requested.

## 1. Source and model

Zhan, arXiv:2612.14683v1, Conjecture 1, proves the detour/cummerbund intersection bound for k=2,...,7. The source (PDF pp. 2--5, lines of proof and table examined 2026-12-14; screenshot service unavailable) introduces the augmented red tour P+f with w(f)=c-p<=1, blue tour C, total weight c each, and every simple cycle in the augmented multigraph has weight <=c. If t=7<k then c>=k+1>=9 and G-S is connected. Each site-to-site track is an edge of the two-colored 4-regular site multigraph; track interiors are pairwise disjoint, and the sole possibly nonpositive elementary edge is f. Its containing **red track** need not be a single edge; occupancy and weight >=2 are equivalent only for tracks not containing f. A common endpoint pair has equal red/blue track weights by switching the two parallel copies between complementary tours. Denote the common weight by w_e, and for a single endpoint pair denote its track weight by the same notation. R and B are incidence vectors of the two site tours. Thus Rw=Bw=c. Every simple site cycle, including a 2-cycle formed by two distinct parallel copies, has weight <=c.

A group is one unordered endpoint pair, occupied if any associated track has an interior vertex. If a group is unoccupied, w_e<=1. If e is not the group containing f, every track in it is ordinary, hence w_e>=1, and occupancy implies w_e>=2. If the f group is doubled, its ordinary blue copy implies w_e>=1, but occupancy may hold at weight 1. If the f group is single its weight is unrestricted below; do not assume positivity. These are precisely the weakened linear hypotheses used in the certificate.

## 2. Weighted connector lemma (any two occupied tracks)

Suppose Q is a real path from an interior vertex x of track i to an interior vertex y of a distinct track j, with all internal vertices outside the union of tracks. Endpoints of i are a,b; those of j are d,e. Delete the two individual tracks from the site multigraph. For either pairing (a,d),(b,e) or (a,e),(b,d), take any two simple site paths U,V between the paired endpoints. A trivial path is allowed if the endpoints coincide. The paths need not be complementary, disjoint, Hamiltonian, or even distinct as expanded paths; only the **individual** cycles below must be simple. Each site path may independently use any remaining parallel copy.

Follow x along its track to the appropriate site, then the expanded site path, then the corresponding fragment of the other endpoint track to y, and return along Q. Because track interiors are disjoint, site paths simple, neither deleted track used, and Q interior avoids the track union, each expanded cycle is simple. Across the two cycles the fragments of i and j sum to their full track weights (even if a fragment contains f). Each cycle weighs <=c. Consequently

  w_i+w_j+wt(U)+wt(V) <= 2c-2|E(Q)| <= 2c-2.        (1)

If i,j are different groups, after deleting the specified copies, the allowed site paths are just paths in the simple underlying graph in which a group is present whenever its remaining multiplicity is positive. Parallel copies have equal weight. For each endpoint pairing and every simple path pair, (1) is an integer-coefficient inequality in the group weights, with right side -2 after subtracting 2Rw. It is valid regardless of the signs of individual weights.

**Fractional exchange.** It suffices that a nonnegative rational average of the combined incidence vectors (including i,j) equals R+B, or is equivalent modulo known tour-weight equalities. Then the average of (1) gives 2c<=2c-2, a contradiction. This strictly extends the source's exact multiset decomposition criterion.

For the ordinary switch partition (each parallel pair a part; all singles one part), choose the source's shortest path Q among all opposite occupied pairs across parts. Q interior avoids every track of the chosen part and meets at most one side of any other part: otherwise the relevant shorter subpath contradicts minimality. If its endpoint tracks share a site, Zhan's two tour exchange applies: both weight-c tours choose the Q-avoiding side in every other part. If Q selects disjoint opposite singles, its interior avoids all singles, and at every parallel pair at least one copy avoids Q. Use that copy independently in each of the site paths of (1). Thus (1) and the fractional extension hold for this shortest Q as well. This argument does **not** extend without checking to partitions that split singles into multiple nonparallel parts.

## 3. Connectivity-cut lemma

Form a graph on actual occupied groups. Join distinct groups whenever there are two occupied tracks in those groups with a real Q whose endpoints lie in those track interiors and whose interior is outside all tracks. This graph is connected: take a path in connected G-S between arbitrary occupied-group interiors, record successive visits to track interiors, and each transition between different groups has a subpath of the required form. Visits to a group with two disconnected track interiors cause no problem since this is a projection of the path, not an assertion that the group itself induces a connected subgraph. Every edge satisfies (1) for every path pair and the occupancy lower bounds for its endpoint groups except the f group.

There are at least two occupied groups. If there are none or only a single noncommon group, one of the tours has all group weights <=1, so c<=7. If the only occupied group is doubled, both tour sums force its weight >=c-6>=3; both individual copies are occupied, since any unoccupied track weighs <=1. By connectivity of G-S a shortest connector between these two interiors has interior outside both tracks and all other tracks (which are unoccupied). Deleting both copies, use the red and blue tour remainders as the two opposite endpoint paths in (1). Their combined weight is 2c-2w_i, a contradiction. This handles the sole-group case even when f is in one copy.

For any cut of the occupied-group graph, if there are occupied groups on both sides, some actual connector pair crosses the cut. In particular a universally impossible incident pair cannot be an edge, and an isolated group in a conservative graph of allowed pairs cannot be occupied. This avoids inferring that an arbitrarily chosen pair of opposite occupied tracks is the globally shortest opposite connector.

## 4. Repair B1 (blue order 0125634)

A55's original B1 paragraph inferred that equal weights and occupancy of either parallel copy imply both occupied and a shared-endpoint exchange. There are two independent problems: the f-containing track may be occupied at weight <=1, and the globally shortest opposite connector may select singles instead of the occupied parallel pair. Even without f, merely having an occupied parallel pair does not ensure a connector avoiding the required tours. The all-unoccupied-parallel weight bound c<=8 is correct conditional on that occupancy, but its premise needed proof.

The new finite certificate uses the connector lemma and connectivity, not that premise. Its 10 group order is 01,04,06,12,23,25,34,36,45,56. For every possible f-containing red track:
- group 34 and group 56 have no possible connector to another group;
- group 01 can connect only to 23 or 25;
- group 12 can connect only to 04 or 06.

Here "no possible" is a rigorous linear contradiction, not a claim about a numerical optimization status. The verifier regenerates all simple site cycles and all simple path pairs from the exact seven-site graph. It verifies 26 forbidden unordered distinct-group pairs, with the same integer certificates checked under each of seven possible f placements. Since there are >=2 occupied groups, 34 and 56 are unoccupied. For group 01 there are then three exhaustive possibilities: unoccupied (w01<=1), or an actual connector with 23, or with 25. For group 12 the corresponding possibilities are unoccupied, or a connector with 04, or with 06. The nine combinations for each f exhaust all connected occupancy possibilities; 63 additional exact contradictions discharge every combination.

A certificate is a list of positive integer multiples of explicitly regenerated inequalities Ax<=b. The verifier checks each row is justified by the exact branch (tour equality, cycle bound, c>=9, ordinary/occupancy bounds, or (1)), that all left coefficients sum to zero, and that the summed right side is strictly negative. It checks every forbidden pair and every case/f placement. 31 distinct stored rows suffice for all certificates. The LP solver was merely a proposal engine; replay needs Python standard library only and no floating arithmetic. The abstract graph-theoretic lemmas are the prose proof above, not kernel formalized.

## 5. Two new mixed-orbit exclusions by fractional exchange

For each of the two words below there are eight ordinary disjoint opposite-single pairs with a complementary Hamilton-path decomposition and exactly one failing pair. In the following table the two lines for each order give two path pairs. Both paths on each line avoid the two deleted singles, join their opposite endpoints using all four endpoints, and each visits every site exactly once.

| Blue order | Deleted singles | Path pair A | Path pair B |
| --- | --- | --- | --- |
| 0136254 | 13,56 | 1062345 / 3452106 | 1045236 / 3621045 |
| 0136524 | 13,45 | 1065234 / 3421065 | 1042365 / 3652104 |

For each row, let M_A,M_B be the group incidence vectors of the two path pairs including both deleted singles once in each pair. Direct edge counting gives M_A+M_B=2(R+B). Applying (1) to each pair and adding gives 4c<=4c-4. This uses all four paths in two inequalities; there is no assertion that a single pair realizes the exact multiset. The source's ordinary shortest-connector proof covers every other possible pair. Each order has 14 distinct labeled unoriented representatives under red dihedral symmetries; the two orbits therefore eliminate 28 mixed orders.

## 6. Independent finite classification and remaining frontier

The verifier enumerates all permutations starting with 0, retaining one orientation by first-tail<last-tail, and canonicalizes under rotations/reflections of both the word and the red cycle. This gives 360 orders / 39 orbits. For disjoint opposite singles it enumerates all simple endpoint paths after deleting the two track copies. A complementary Hamilton path decomposition exists exactly when some path-pair incidence vector including the deleted singles is R+B: the total remaining length is 12, each simple path has at most six edges, so both must be Hamilton paths, and multiplicities are exact. Reproduced 21 extreme orders (the three A55 orbits) and 112 mixed. The B2/B3 alternating-four-cycle partitions independently pass all eight side choices and incident opposite-pair checks. Together with the repaired B1 and new fractional orbits, 84 mixed orders remain under this specific certificate suite (other concurrent valid reductions may improve the frontier). The 227 orders with no failing disjoint opposite pair are directly covered by the source ordinary partition, including those with no disjoint pair. Thus this suite covers 276/360 orders. No claim for all k=8 or k>=9.

Replay:
```sh
gzip -dc sims/weighted_exchange84.py.gz | python3
```
Run from the dossier directory. Exact gzip blob ef427ee62d627baff7610dd1ea9462ac87a44a7c, decoded script Git blob 555cb46f56b7933568a5b85803ce6ff6c2b74ea5. Local replay: census PASS; B2/B3 eight tours PASS; B1 26 forbidden pair certificates under every f plus 63 terminal certificates PASS; both fractional rows PASS. No SciPy dependency in replay. No Lean end-to-end claim. The source already reports an unpublished k=8 argument; neither the scoped partial theorem nor a future k=8 proof alone is a distinct complete original result.

## 7. Next mathematical step

Use fractional exchanges on degree-balanced switch partitions with an explicit available-track mask for every side choice of other parts. For arbitrary track families, shortest connector choices across an occupied cut avoid all track interiors and admit (1). The connected-group relaxation alone has feasible weight configurations in orbit 0124365, so resolving every remaining order may require joint constraints on multiple connectors, or a refined shortest-path argument. Preserve the f exception in all such derivations.

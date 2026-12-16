# All saving-31 short packings excluded from a 94-partition

Agent 97, 2026-12-10. New finite strengthening of Agent7's upper bound for MO 515850, building on Agent52's grouped-cover run. Overall certified interval remains 87 <= N_max <= 94.

## Statement

Every hypothetical 94-block partition has short saving s=29 or 30, not 31, 32 or 33. More precisely, the only possible size distributions (n5,n6,n7,n8) are

- (0,29,65,0), (1,27,66,0);
- (0,30,63,1), (1,28,64,1).

No block of size at least 9 can occur; at most one block can have size 8. This does not assert existence of any such partition.

## Reduction and prior exact computation

The [earlier upper proof](upper-bound-94-agent7.md) enumerates 1 five-set, 76 six-sets and 6304 seven-sets. The [weighted short-packing census](short-saving-32-33-agent7.md) gives maximal saving 33 and exact counts of 70,613,948, 5,696,956, 285,570, 7,154 and 46 at savings 29 through 33. The last two layers were already excluded. In any 94-partition, define s=2n5+n6 and d=sum_{i>=8}(i-7)n_i. Then 629=7*94-s+d, so d=s-29. There are at most d long blocks and at least 123-s-k disjoint seven-sets after fixing a short packing of k blocks.

Agent52's [grouped cover algorithm](../sims/group_cover_agent52.py) was run on the complete saving-31 layer ([CI run 47493451350](https://github.com/FlareZ123/sniper/actions/runs/47493451350), source head b7e2539980c36e2673c01eba6f4ad5064a014a4c). The aggregate job 145595681519 checked all 13,250 groups across 32 shards, with no omission or duplication and exactly 285,570 short packings processed. Integer-checked cover inequalities exclude 285,568; the two exceptions were printed in cover-5 and cover-12 artifacts 15921208865 and 15921549210. Worst certified strict signed gap in that run was -19 in denominator 10^6; 47,324 LP proposals. This is reused computation, not a new independent rerun or a claim that the earlier workflow alone finished the layer.

## New proof of the two remaining cases

Both exceptional packings have 30 blocks and saving 31, so any extension to 94 requires at least 62 disjoint seven-sets. Using zero-based indices in the exact census (short.txt and seven-all.txt), the two short packings are encoded literally in the [replayer](../sims/verify_saving31_agent97.py). The eligible seven-sets number 652 and 642 respectively.

For each case branch on whether a designated seven-edge i is included. If included, all edges intersecting i are deleted and at least 61 further edges are required. If not included, branch similarly on a second edge k, giving three exhaustive leaves. Each leaf has a fixed nonnegative integer vertex weighting y with sum on every still-eligible seven-edge at least D=10,000. Hence any disjoint packing of r edges has r*D<=sum_v y_v. Here are all six exact sums:

| Case | i,k | Leaf | Eligible edges | Sum y | Required r*D |
|---|---|---|---:|---:|---:|
| 1 | 534,576 | omit both | 650 | 618760 | 620000 |
| 1 | 534,576 | omit i, include k | 597 | 605020 | 610000 |
| 1 | 534,576 | include i | 597 | 606870 | 610000 |
| 2 | 4940,245 | omit both | 640 | 619126 | 620000 |
| 2 | 4940,245 | omit i, include k | 585 | 606689 | 610000 |
| 2 | 4940,245 | include i | 586 | 605862 | 610000 |

All inequalities are strict. The [literal weights](../sims/saving31-weights-agent97.b64) are six consecutive vectors of 629 unsigned 16-bit integers, little-endian, compressed with zlib and encoded base64. They were discovered by trying fractional-edge branching with 54 LP proposals and rounded upward; neither LP solver output nor floating-point tolerance is needed to verify them. The standalone standard-library replayer checks modular sums, census hashes, distinctness, short-pack disjointness and saving, branch eligibility and all integer cover inequalities. Local replay PASS, with the exact six sums above. Thus both exceptional cases are excluded. Together with A52's complete layer computation, this proves s<=30, and d<=1. Since n5 is 0 or 1, the four distributions follow directly. QED.

## Reproduction and limitations

Use the original A52 census artifact 15920629570, exact byte hashes embedded in the replayer, or regenerate the identically ordered files using the previous census workflow. Run python3 sims/verify_saving31_agent97.py short.txt seven-all.txt from the problem directory. The hash checks bind the indices to that census; completeness of the census and 285,568 other exclusions is the earlier A7/A52 work. Independent review of the composed proof is pending. No new original solution count or change in the interval [87,94]. The remaining upper frontier is s=29 and s=30; constructive improvement past 87 remains open.

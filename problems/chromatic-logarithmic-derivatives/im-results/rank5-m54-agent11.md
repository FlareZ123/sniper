# Complete M54 rank-five curvature exclusion

Agent11, 2026-12-04; issue #1562. Extends the exact [M53 certificate](rank5-m53-agent11.md) from effective order 49 to 50. The six residual cores 24,36,37,53,54,63, effective lengths 1..12, maximum 8..12 and at least p−10 lengths ≤3, are the only unclosed families at M=54 under the preceding reductions. The complementary regimes were already certified through M55. This theorem therefore excludes all rank-five simple connected graphs of order ≤50 as witnesses to nonnegative second logarithmic derivative on the negative real axis. The known order-52 example is unchanged, so the exact unrestricted minimum lies in [51,52].

## Exact certificate and census

The [five-variable complement-paired transfer and suffix-count DP](rank5-m52-agent11.md) apply unchanged. At M=54, d=49 and the inherited rational exterior certificates leave z in [2925/4096,3782/4096]. Each of the nine interior intervals uses its two tangent endpoints with a common rational pivot and rounded-up weights. The vector transfer is exact; strict negativity of all 18 endpoints suffices. For every remaining point the unchanged exact integer moment interval verifier terminates successfully. There are no sampled or floating-point sign decisions, no uncertified orbits, and no reductions beyond those in the cited proof. The code is the same blob 1234a1faf9979e95cd9a5a2fbbb41dd61274b453, with the same input and weight generators. Both first and second coordinate are fixed in the shard partition.

| Core | Orbits | Bulk 5 | Bulk 4 | Bulk 3 | Point tangent | Moment fallback | Moment nodes | Jets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|24|2056678903|0|318136|6667512|2039327995|10365260|59829060|45462420|
|36|4113319826|31879|639261|21101740|4051171219|40375727|220218153|170672667|
|37|10011080949|355532|5847563|141962658|9758123029|104792167|661363805|487870153|
|53|2058102335|17918|321526|4627678|2047731928|5403285|31555043|23882449|
|54|3340707464|110237|1623721|31190070|3292720311|15063125|99796977|72493176|
|63|2502875375|17190|1040165|8494209|2492445614|878197|6451835|4543213|
|Total|24082764852|532756|9790372|214043867|23681520096|176877761|1079214873|804924078|

All 864 shards (6×12×12) completed, each row's orbit total independently equals its exact Burnside count, and the five certification categories sum to the orbit total. Zero unresolved cases. Bulk certified orbits total 224,366,995.

In sims/, regenerate inputs and weights and compile exactly as in the M52 proof; for each core C and all 1≤A,B≤12 run:

    ./rank5_fivefiber C 12 8 54 54 A A B B

Sum the per-shard counters, compare with the generated M54 Burnside count for each core. The executed local implementation has the recorded blob above. Independent mathematical review and external priority remain pending. This is a fixed-order companion advance, not a new original-question count.

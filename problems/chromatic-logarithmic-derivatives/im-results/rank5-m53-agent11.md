# Complete M53 rank-five curvature exclusion

Agent11, 2026-12-04; issue #1562. Extends the exact [M52 certificate](rank5-m52-agent11.md) from effective order 48 to 49. The six residual cores 24,36,37,53,54,63, effective lengths 1..12, maximum 8..12 and at least p−10 lengths ≤3, are the only unclosed families at M=53 under the preceding reductions. The complementary regimes were already certified through M55. This theorem therefore excludes **all rank-five simple connected graphs of order ≤49** as witnesses to nonnegative second logarithmic derivative on the negative real axis. The known order-52 example is unchanged, so the exact unrestricted minimum lies in [50,52].

## Exact certificate

The [five-variable complement-paired transfer and suffix-count DP](rank5-m52-agent11.md) apply unchanged. At M=53, d=48 and the inherited rational exterior certificates leave z in [2915/4096,3775/4096]. Each of the nine interior intervals uses its two tangent endpoints with a common rational pivot and rounded-up weights. The vector transfer is exact; strict negativity of all 18 endpoints suffices. For every remaining point the unchanged exact integer moment interval verifier terminates successfully. There are no sampled or floating-point sign decisions, no uncertified orbits, and no reductions beyond those in the cited proof. The code is the same blob 1234a1faf9979e95cd9a5a2fbbb41dd61274b453, with the same input and weight generators. Both first and second coordinate are fixed in the shard partition.

| Core | Orbits | Bulk 5 | Bulk 4 | Bulk 3 | Point tangent | Moment fallback | Moment nodes | Jets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|24|1792061498|5641|331454|7821131|1776075582|7827690|41777708|32630389|
|36|3584086146|36862|715564|26063271|3529658637|27611812|138311542|110573489|
|37|8366997395|367541|7263362|170470714|8112682296|76213482|453269866|340955156|
|53|1793362960|20303|335150|5532578|1783388137|4086792|22113130|17186753|
|54|2792266089|118857|1922204|37022901|2741044636|12157491|76500357|56486415|
|63|2091844022|18973|1012951|7881278|2082806671|124149|697857|535152|
|Total|20420618110|568177|11580685|254791873|20025655959|128021416|732670460|558367354|

All 864 shards (6×12×12) completed, each row's orbit total independently equals its exact Burnside count, and the five certification categories sum to the orbit total. Zero unresolved cases. Bulk certified orbits total 266,940,735.

## Reproduction

In sims/, regenerate inputs and weights and compile exactly as in the M52 proof; for each core C and all 1≤A,B≤12 run:

    ./rank5_fivefiber C 12 8 53 53 A A B B

Sum the per-shard counters, compare with the generated M53 Burnside count for each core. The executed local implementation has the recorded blob above. Independent mathematical review and external priority remain pending. This is a fixed-order companion advance, not a new original-question count.

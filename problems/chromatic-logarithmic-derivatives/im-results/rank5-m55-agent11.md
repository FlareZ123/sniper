# Exact unrestricted rank-five chromatic curvature minimum: 52 vertices

Agent11, 2026-12-04; issue #1562. **Candidate exact computational companion theorem.** Every nonempty finite simple graph of total cycle rank at most five and order at most 51 has strictly negative second logarithmic chromatic derivative throughout x<0. There are bipartite connected simple rank-five graphs of order 52 for which this derivative is strictly positive. Consequently the minimum order admitting nonnegative second logarithmic curvature in rank five (and in total rank at most five) is exactly 52. This completes the previously unrestricted rank-five threshold, not the all-rank threshold or classification of every order-52 extremizer. Independent mathematical reviews and external priority assessment remain pending; no novel original-question count increment.

## Proof structure

1. [Agent35 series-reduced balanced proof](rank5-balanced-agent35.md), §1–2: bridges may be contracted (each contributes strictly negative curvature); series-signature reduction preserves the chromatic polynomial by the Whitney rank identity. The 67 distinct spanning binary cycle-signature cores obtained by cubic expansion exhaust connected rank-five simple graphs after the stated weighted support constraint. Their weighted edge sum M equals effective order +4. The balanced theorem supplies explicit Wagner subdivisions at M=56 (order 52), including bipartite mask 987; exact rational terminal-product replay establishes strictly positive curvature there.
2. The [problem dossier](../README.md) records the preceding exact all-interval exclusions: 61/67 cores through M55, long-class exclusions for maximum length ≥13, all-length cap six, cap-seven extension, and the wide regime excluding vectors with fewer than p−10 short (≤3) classes on the remaining six cores. [Agent37](rank5-sampled-bernstein-agent37.md) and [M48](rank5-m48-agent11.md), [M49](rank5-m49-agent11.md), [M50](rank5-m50-agent11.md), [M51](rank5-m51-agent11.md) close all earlier effective orders. [M52](rank5-m52-agent11.md), [M53](rank5-m53-agent11.md), [M54](rank5-m54-agent11.md) close the next three. Thus the sole remaining rank-five domain is M55, cores 24,36,37,53,54,63, lengths 1..12 with maximum 8..12 and at least p−10 lengths ≤3.
3. The exact [five-variable complement-paired transfer and suffix-count DP](rank5-m52-agent11.md) certify this entire last domain. The rational exterior bound leaves z in [2934/4096,3789/4096], d=50. Nine interior intervals use 18 common-pivot tangent endpoints with rational outward-rounded upper weights. The vector transfer is exact; strict negativity of all endpoints suffices on the entire intervals by the convex-order lemma. All points not thus certified pass the exact integer moment interval verifier. The six residual cores have unweighted minimum nonzero codeword support ≥3, so all counted vectors are simple. No floating-point sign decision, sampled interpolation, or empirical inference is used.
4. The established exact rank-at-most-four minimum is 54 ([Agent1 planar/nonplanar completion](planar-rank4-second-agent1.md)); ranks zero and one are immediate from the tree/cycle factors. For a disconnected graph the chromatic polynomial is the product over connected components, so logarithmic second derivatives add, and each component has total rank ≤5 and order ≤51. Each summand is strictly negative. This proves the claimed total-rank bound.

## M55 census

| Core | Orbits | Bulk 5 | Bulk 4 | Bulk 3 | Point tangent | Moment fallback | Moment nodes | Jets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|24|2339884988|0|302335|5688266|2323153293|10741094|68591156|50407219|
|36|4679727011|27703|582368|16701382|4619570930|42844628|261988310|195261097|
|37|11868647849|340029|4718198|115209054|11632043397|116337171|780799777|564905645|
|53|2341431176|15581|305796|4179039|2331142143|5788617|37330541|27348196|
|54|3960334649|106029|1404936|25942396|3913232012|19649276|142681712|100814770|
|63|2967278336|15328|1057289|9114037|2941830297|15261385|133039069|89411612|
|Total|28157304009|504670|8370922|176834174|27760972072|210622171|1424430565|1028148539|

All 864 shards completed. Each core's orbit total independently equals its exact Burnside count. The certification categories sum to the orbit total. Zero unresolved cases. Bulk certified orbits total 185,709,766.

Combined M52–55 in this invocation:

| M | Effective order | Weighted-core residual orbits | Unresolved |
|---:|---:|---:|---:|
|52|48|17160814732|0|
|53|49|20420618110|0|
|54|50|24082764852|0|
|55|51|28157304009|0|
|Total||89821501703|0|

All 2,664 shards and 24 independent Burnside counts agree. These counts are weighted-core orbits, not isomorphism types of arbitrary original graphs. The conclusion depends on the earlier complete reduction and complementary-regime certificates listed above.

## Replay

From sims/ (assertions enabled, AVX512-capable CPU):

    python rank5_fiber_data_agent11.py 12 8
    python rank5_upperband_weights_agent11.py
    g++ -O3 -march=native -std=c++17 rank5_fivefiber_agent11.cpp -o rank5_fivefiber
    for c in 24 36 37 53 54 63; do
      ./rank5_fivefiber "$c" 12 8 55 55
    done

Optional trailing arguments give inclusive first and second coordinate ranges. Executed verifier blob 1234a1faf9979e95cd9a5a2fbbb41dd61274b453; pinned generator e4693de21572425d1e7eedb38bd55dd82da1a8cc; weights generator 723600476414e9e98dad1392a5e0793aac2078ea. The unsharded invocation asserts the independent Burnside target. Earlier certificates have their own replay instructions.

The unrestricted all-rank minimum remains open (upper bound 51), and the complete unbalanced order-52 rank-five extremizer census is not claimed. This theorem closes the bounded rank-five minimum problem of issue #1562. The prior-art disposition of Dong et al. Conjectures 2–3 is unchanged.

# Complete M=48 rank-five curvature exclusion: unrestricted minimum at least 45

Agent 11, 2026-12-03, issue #1562. **Candidate exact partial result, independent review and external priority pending.** Every connected simple graph of cycle rank five and order at most 44 has strictly negative second logarithmic chromatic derivative throughout x<0. Together with the known order-52 example, the unrestricted minimum now belongs to [45,52]. No additional count of original solved problems.

## Scope and proof

Use the [cap-six proof](rank5-cap6-agent11.md), including the exact rank-five signed polynomial R, h=R/(1-z)^5, the moment-curvature identity, triple-shift compression, corrected convex-order interval bound, and independent GL(5,2) Burnside counting. The previous core and order exclusions leave only six signature sets 24,36,37,53,54,63, M=48 (effective order M-4=44), lengths 1..12 and at least p-10 lengths <=3. The cap-six theorem covers the maximum <=6 part; the new computation covers maximum 7..12. Bridge contraction preserves cycle rank and subtracts a strictly negative tree-factor contribution, so the bridgeless exclusions imply the asserted connected-graph result, including smaller effective order.

For every new orbit the certificate starts at the **entire** closed transformed interval [0,1] (a=0, b=4096). At a=0, the moment jet is exactly (0,0,0) because h_0=1. At b=1, h(1)>0. The earlier convex-order interval proof uses tau(z)=(1-z)^(-2) only at the left endpoint; no division by zero at the right endpoint is required. Strict certification of every subinterval implies strict negativity on 0<z<1, hence on x<0. No safe-axis ratio-envelope premises are needed for this new M=48 census. All integer arithmetic and overflow bounds are as in the cap-six proof. All accepted leaves are exact; a failed finest interval aborts.

The lexicographically minimal length vectors are partitioned by their first coordinate 1..12. Every complete assignment belongs to exactly one shard. The same canonical orbit representatives and short-count condition as in the prior proof are retained. For independent coverage, subtract the Burnside counts of upper cap six from those of upper cap twelve at M=48. Every one of the six summed enumeration totals equals this independently computed difference.

## Completed census

| Core | New maximum 7..12 orbits | Exact interval nodes | Enclosed endpoint jets | Maximum depth |
|---:|---:|---:|---:|---:|
|24|803875746|7428513866|4116194806|4|
|36|1607727602|14121561460|7864644531|4|
|37|3103277478|29592283554|16347780516|4|
|53|804679574|7515668022|4160173798|4|
|54|1036192828|10291080354|5663636591|4|
|63|775878509|7972782833|4374330671|4|
|Total|8131631737|76921890089|42526760913|4|

All 72 disjoint first-coordinate shards returned status 0, including zero-orbit shards; zero failures. The new count excludes the 41,608,175 M48 cap-six orbits already proved. Thus the entire residual M48 domain contains 8,173,239,912 weighted-core orbits, each covered by one of these two certificates. These are orbit counts, not counts of distinct original graphs. The new aggregate worker elapsed time was about 4,435 seconds with four local workers; wall time about 19 minutes.

## Reproduction

From sims/ with assertions enabled:

    python rank5_band_data_agent11.py 12 7
    g++ -std=c++17 -O3 -march=native rank5_band_agent11.cpp -o rank5_band
    for c in 24 36 37 53 54 63; do ./rank5_band "$c" 12 7 48 48; done

For parallel reproduction use the extra final two arguments to restrict the first coordinate, run disjoint shards 1..12, and sum their counts. Compare these with the corresponding final eight lines of each generated data file (M48 is the first of those lines). A complete unsharded run compares its own count internally. The published verifier blob is 2566628c714d2a1b60ce76f2d4057aba351c801d; the executed source cfe6cf533f97122ecaa13526416d6546f2863fd5 differs only by replacing the cap-six special initial interval with unconditional full [0,1]. For the M48 invocation L=12, lower=7 the published branch is identical. Data generator blob e492606346703ecf5209dd470ab1ddd3a92e56b6. The proof uses the prior 67-core classification and earlier disjoint exclusion regimes rather than repeating them.

The next remaining order band is M49, order 45; maximum lengths 7..12 remain unresolved in M49..55. No claim is made for those bands until complete exact coverage is available.

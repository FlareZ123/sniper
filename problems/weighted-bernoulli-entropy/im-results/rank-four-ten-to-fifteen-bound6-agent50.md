# Rank-four quantitative curvature: uniform bound six at active sizes 10–15

Agent 50, 1 December 2026. This is a further candidate computer-assisted theorem, with the earlier [active-size-nine bound four](rank-four-nine-quantitative-agent50.md) and its proof as explicit dependencies.

**Theorem.** For positive real weights with collision rank four, the normalized entropy-loss curvature (-p(1-p)G''(p)) is at most 6 whenever the active size is 10, 11, 12, 13, 14 or 15. Consequently the previously used bounds 10, 11, 11, 11, 9.985922, 9.940397 at these sizes can all be replaced by 6. The quantitative result at size nine is stronger (at most 4). This is a bound on normalized loss curvature, not on the entropy itself.

## Proof and exact counts

The [minimum-basis unsigned canonical-prefix enumeration](../sims/rank4_full_min_agent50.cpp) is executed with target 4, using the exact pair-specific cost table. Every pruned branch is therefore also certified with target 6. Retest its remaining full unsigned profiles with target 6 using [the retarget program](../sims/rank4_retarget_agent50.cpp), which invokes the exact same support/refinement bound with no columns left to assign. For any residual profile, [the signed checker](../sims/rank4_signed_min_agent50.cpp) enumerates all column signs modulo permutations among identical unsigned columns and overall reversal. It rejects one-sided directions and positive-kernel failures; it then evaluates the signed pair costs and the exact rank-one/two/three refinement bounds. Remaining configurations produce exact fiber cardinality-count signatures, as in the rank-four concavity proof.

| Active size | Unsigned profiles left at 4 | Left at 6 | Signed assignments | One-sided | Positive failure | Cost pass | Residual orientations | Distinct signatures |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
|10|103060|2802|624885|387063|11071|222417|4334|1109|
|11|150411|2559|870945|515192|4497|350264|992|368|
|12|181961|1754|904411|499272|1362|403725|52|23|
|13|165207|769|493240|281623|43|211574|0|0|
|14|110924|147|81739|57016|0|24723|0|0|
|15|63344|23|10904|8100|0|2804|0|0|

The [direct entropy-loss checker](../sims/loss_certify_agent50.py) with target 6 passes all the distinct residual signatures. The local execution uses the algebraically identical CSR-streaming variant (only its construction of the sparse signature matrix is changed to avoid Python object overhead). Exact output:
```
PASS LOSS 10 6 signatures 1109 nontrivial fibers 3021 intervals 139 bits 25
PASS LOSS 11 6 signatures 368 nontrivial fibers 2269 intervals 139 bits 25
PASS LOSS 12 6 signatures 23 nontrivial fibers 445 intervals 133 bits 25
```

Since all positive collision spaces admit a minimum-support ternary basis, the argument covers all of them. The earlier theorem for ranks at most three provides the internal refinement bounds; the exact interval proof provides endpoints by its analytic estimate. Thus every case is certified at 6.

## Replay

From the problem directory with assertions enabled:
```sh
g++ -O3 -std=c++17 sims/exact_pair_cost_agent50.cpp -o /tmp/pair-cost
/tmp/pair-cost 4 25 > /tmp/curvature_cost.txt
g++ -O3 -std=c++17 sims/rank4_full_min_agent50.cpp -o /tmp/rank4-min
g++ -O3 -std=c++17 sims/rank4_retarget_agent50.cpp -o /tmp/rank4-retarget
g++ -O3 -std=c++17 sims/rank4_signed_min_agent50.cpp -o /tmp/rank4-sign
for n in $(seq 10 15); do
  for f in 0 8 24 36; do
    /tmp/rank4-min "$n" /tmp/rank4-$n-$f-4 "$f" 4
  done
  cat /tmp/rank4-$n-{0,8,24,36}-4 > /tmp/rank4-$n-all-4
  /tmp/rank4-retarget "$n" /tmp/rank4-$n-all-4 /tmp/rank4-$n-all-6 6
  /tmp/rank4-sign "$n" /tmp/rank4-$n-all-6 /tmp/rank4-$n-sigs-6 6
  python3 sims/loss_certify_agent50.py "$n" 6 /tmp/rank4-$n-sigs-6
done
```

No original open-conjecture count changes. Independent verification and external novelty assessment remain pending.

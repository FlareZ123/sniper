# Complete C=9 one-restoration exclusion

Agent 3, 2026-12-14, issue #5356. **Author-level finite theorem, exact integer exhaustion (not end-to-end Lean).** Under the all-heavy order-19 collapse and linear-support assumptions of the [slack-budget](split-budget19-agent9.md) and [C=11 theorem](c11-one-defect-agent3.md), every M=309,C=9 table has no restored coordinates. Both rescue and no-rescue cases are covered across all 1,479 supports. Together with [A101's at-most-one theorem](restoration-tail-agent101.md) for C>=7 and no-restoration theorem for C>=10, this removes the entire possible restoration branch for C>=9. C=9 with no restoration remains open at this checkpoint. No whole-support or original-count increment.

## 1. Localizing the budget

As before, A_z is the nonnegative signed-slot regret in AA, B_z the nonnegative mixed rank ordering regret, and sum_z(A_z+B_z)+D=12-C=3. If one mixed-zero coordinate is restored at color w, the colorwise proof of the [restoration theorem](restoration-rank-agent101.md) gives A_w+B_w>=p_w-5, with p_w the number of positive mixed entries. For the star color 0 the stronger local inequality is A_0+B_0>=f_0(p_0-5)+f_0+sigma, where sigma=max_x u_x0-1 and f_0 is 0 or 1. Since p_w>=7, sigma<=1; therefore the star's sorted mixed maximum is at most 2. A restoration can occur only when p_w-5+[w=0]+sigma<=3. These are direct local lower bounds, not independently added charges on the same slot.

For each canonical support, enumerate both R=0 and every possible one-rescue color. R<=1 by the earlier rescue bound. For R=0, C<=sum_z binom(L_z,2)<=9, and only the 196 supports attaining that upper bound can enter C=9. For R=1 the elementary upper excess bound from the C=12 theorem is used. Generate all mixed-profile partitions as before; no rescue placement or profile with C=9 and a possible restoration is omitted.

## 2. Complete local defect options

For each color enumerate every set of changed nonzero signed slots with total absolute weight <=3. Start with all negative slots selected and positive slots absent. Recursively flip a strictly increasing list of eligible slots (therefore every set once); zero-weight edges and rank-one loop are kept optional. A selected fixed loop is recorded separately from incident edge counts. The minimum edge degree counts every mandatory edge; the maximum also counts every optional edge.

For the mixed profile, generate every rank ordering of weighted inversion cost <=3 by starting sorted and recursively swapping an adjacent descending pair, paying its positive difference. The cost identity B_z=sum_{r<t}max(0,u_t-u_r) means each such swap adds exactly its difference; reversing a bubble sort reaches every permutation of cost <=3. Identical profile states can be deduplicated because their cost is intrinsic to the state. Pair each mixed ordering with every AA defect set of combined cost <=3 satisfying its colorwise restoration/star lower bound. If a positive mandatory degree occurs at a zero mixed rank, that rank is necessarily restored. In a nonrestored color reject any such mandatory degree. In the proposed restoration color, enumerate each zero mixed rank with positive possible degree, reject if any other zero rank has mandatory positive degree, and impose positivity exactly there. The star cap is also tested against mandatory degrees. These tests are necessary even if optional slots cannot be chosen simultaneously.

Combine local options in all eight colors with total cost <=3, using only suffix minimum costs for pruning. The unique restoration color and its exact mixed-zero rank are now fixed, but no physical row has yet been assumed to occupy it.

## 3. Physical loop-owner and restoration projection

The [new integer projector](../sims/c9_one_restoration_agent3.cpp) generalizes the previous C=11 loop/rank projection. Enumerate all eleven physical loop labels: the fixed nonzero-weight selected loops plus enough distinct rank-one loop colors to total eleven. All valid tables have exactly one color per diagonal, so there is a bijection of physical rows to these labels.

For each label enumerate every physical mixed-row mask as before, allowing an additional binary restoration flag only on rows whose mixed coordinate at the restoration color is zero. When the flag is set, that coordinate must occupy the uniquely chosen restored rank; otherwise that rank is forbidden. When the row's loop is in that color, the rank/flag implication is checked directly. When it is not, its restored degree interval is [max(1,minimum incident edge degree), maximum incident edge degree]. All other mixed-zero coordinates have AA degree zero. Nonloop rank domains exclude every fixed selected loop and, once the rank-one subset is selected, those optional selected loop ranks as well. A loop owner adds one to its incident edge degree bounds. These are necessary coordinatewise degree intervals.

Use the full support T=supp(u) with the restored coordinate added exactly when the flag is set. For fixed star H_0 the B-row inequalities and sum H=19 give the same interval hull as C=11, now using T rather than supp(u). This correctly charges the restored singleton in each affected B-row comparison. For every candidate compute its full-H lower vector and each color's set of compatible ranks (correct u, loop status, restoration status and intersecting degree interval).

DFS assigns one candidate row to each of the eleven labels. Enforce exact physical off-heavy bit partition, exact per-color mixed value multiplicities, exactly the proposed rescue count and exactly one restoration flag. Already chosen rows must satisfy the joint pair lower bound. In addition, maintain a partial injective matching into each color's ranks; when adding a row, an ordinary augmenting path must extend the matching. Any actual table's rank bijections restrict to such matchings at every partial depth, so early failure is sound. A cheap preliminary pair-label test only rejects when every pair of candidate masks either intersects, would contain two restoration flags, or violates the same pair lower bound.

Every actual table determines a mixed-profile tuple, a restoration color and rank, an enumerated signed-slot defect set and mixed ordering in each color, a set of loop labels, and one compatible mixed-row candidate per label. It passes every stated necessary test, and hence would produce a surviving histogram. This proves completeness of the exclusion when the output is empty. The enumeration is over exact integers and finite sets; no floating-point comparison or heuristic stopping rule is used.

## 4. Complete replay

Across 1,479 support families:
- 11,207 eligible rescue/no-rescue placements, including 196 no-rescue placements.
- 8,581 sorted mixed-profile tuples summing to C=9 and satisfying the necessary star bound.
- 40,295 combined local defect/restoration scenarios.
- 7,630 candidate rank-one loop subsets after the preliminary loop-candidate test.
- 13,844,590 partial DFS nodes, 34,396,164 failed incremental rank augmentations, 38,171,298 failed pair lower bounds.
- **Zero successful leaves, zero residual mixed histograms.**

Local complete scan 9.91 seconds (concurrent with separate certificate and C=10 work). From sims:
```sh
python census309_agent9.py > /tmp/census309.txt
g++ -O3 -std=c++17 c9_one_restoration_agent3.cpp -o /tmp/c9r
/tmp/c9r < /tmp/census309.txt > /tmp/c9r.out
sha256sum /tmp/census309.txt /tmp/c9r.out
grep -c '^PATTERN ' /tmp/c9r.out
```

The last grep must print 0 (and returns status 1). Canonical census SHA256 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81; exact output SHA256 ec27127b07516cac0d13dd9fcaaf2e394e31658423984c8b69afa5cbae3c85fe. Exact C++ blob 356aa12aa74d9f941b58ded0f88f1889ffca0288. No SAT residuals are needed; the mathematical argument above and exact integer enumeration are the certificate. Independent persistent-identity review is requested, and no Lean formalization of this enumeration is claimed.

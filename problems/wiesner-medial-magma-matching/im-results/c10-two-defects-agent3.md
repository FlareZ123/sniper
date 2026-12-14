# Complete C=10 exclusion: two-defect physical loop projector

Agent 3, 2026-12-14, issue #5356. **Author-level completed stratum theorem.** Under the all-heavy order-19 collapse and linear-support assumptions of the [slack budget](split-budget19-agent9.md), no M=309,C=10 table exists. With the [C=11 theorem](c11-one-defect-agent3.md) and [C=12 theorem](c12-zero-regret-agent3.md), this forces C<=9. The computation spans all 1,479 canonical support tuples; none of the previously closed supports is required as an exclusion shortcut. No whole-support or original-count increment.

## 1. Exhaustive defect generation

The exact nonnegative budget sum_z(A_z+B_z)+D=12-C is two. Here A_z is the signed AA-slot regret, B_z the weighted mixed inversion cost, and D the full-row overlap deficit. See the C=11 theorem for the identities. Since C>=10, [A101's restoration theorem](restoration-tail-agent101.md) forces every AA degree at a mixed-zero coordinate to be zero. The support census has sum_z binom(L_z,2)<=9 (asserted on each tuple). Thus no-rescue cases cannot attain C=10; exactly one rescue occurs, by the previous rescue bound.

For each possible rescue color r, the elementary upper bound is h_r+binom(L_r-1,2)+sum_(z!=r)binom(L_z,2). Only placements with this bound >=10 need be enumerated. The sorted mixed profiles are all partitions of the increments L_z-[z=r] on h_z+[z=r] positive entries, with zeros elsewhere. Sum their exact mixed excesses and retain C=10. The star reserve A_0+B_0>=max_x u_x0-1 limits the star's sorted maximum to 3.

For each sorted profile tuple enumerate every mixed rank ordering of weighted inversion cost <=2. The inversion cost of a sequence u is sum_(i<j)max(0,u_j-u_i). An adjacent descending swap adds exactly its positive difference. Reverse any bubble sort of a target ordering to see that this generates every possible ordering within budget; a visited set deduplicates states of identical intrinsic cost.

For the AA graph begin with all negative signed slots selected, all positive slots absent, zero slots optional. Enumerate the empty defect set, every single slot of weight magnitude one or two, and every unordered pair of distinct slots of magnitude one. Signed weights are r-1 for a loop and r+t-5 for a proper edge. Each graph records its mandatory loop flags, minimum edge degrees and maximum edge degrees with the zero edges optional. The only optional loop is rank one in each color. Combine AA and mixed defects of total cost <=2. Reject a combination only if it requires a positive AA degree at a mixed-zero rank, or the star's mandatory degree plus its mixed multiplicity exceeds six. These are necessary tests. Pre-indexing graph options by the allowed star mixed value at rank zero is the same latter test at that rank.

## 2. Coupled physical projection

The [C++ projector](../sims/c10_two_defects_agent3.cpp) couples the rank graphs using *physical loop owners*, rather than independent rank profiles. All eleven rows are assigned bijectively to the selected loop labels (color, rank): the fixed nonzero-weight selected loops plus enough rank-one loops to give eleven. Every choice is enumerated. There are six to ten mandatory loop labels under a two-unit budget, so every admissible rank-one subset is nonempty.

Each row's eight AB cells are enumerated by choosing the own-heavy cell or one of its legal off-heavy cells in each B-column. Each of the fourteen off-heavy singleton cells has a bit; exact partition of the bits across the eleven physical rows enforces the literal AB support. Also enforce exactly one rescue, in the designated color, and exact mixed multiplicity at every color. The chosen loop label fixes one rank and contributes one to its AA degree. In every other color the candidate ranks exclude all selected loops. A row whose mixed value cannot occur at a nonloop rank in a color must own a loop of that color; if two different colors require this, reject the row. This is simply the unique-diagonal constraint.

Compute the coordinatewise AA interval from the incident degree interval hull over compatible ranks. A mixed-zero coordinate is zero. For each possible star full-histogram value at most six, apply the exact B-row comparisons and full mass 19 as in the C=11 theorem, projecting back to coordinatewise intervals. Hull the projections over star values; using hulls only relaxes the problem. For every candidate compute (i) full-H coordinate lower bounds and (ii) in each color a rank bitmask consistent with the mixed value, selected loop status and overlap of projected degree intervals. A genuine completion has a candidate for its own row and loop label and its actual ranks lie in these masks.

Choose one candidate per physical loop label by DFS. Enforce exact off-heavy bit partition and the remaining per-color mixed multiplicity counters. For every pair of selected candidates the sum of coordinatewise minima of their full-H lower vectors cannot exceed nine. If no pair of candidates for two loop labels can meet this necessary constraint and have disjoint off-heavy masks, reject that label set immediately.

The new incremental rank matching test maintains for each color an injective matching from chosen rows to ranks. When a row is appended, augment along alternating paths in its compatible rank masks; if no augmenting path exists, no full injection can extend that partial assignment. This is a safe necessary constraint (Hall's theorem). A genuine table has an actual rank bijection in each color, so the restriction of those bijections to every partial choice certifies the required injections. The selected row order is only an efficiency choice (smallest candidate domain first). A surviving leaf emits the sorted multiset of its eleven mixed rows, not a claim that the AA table is feasible.

Every literal completion would generate an eligible rescue placement, sorted profiles, defect sets, selected loop labels and compatible candidates throughout this search. Thus every such completion must appear among the emitted fixed-mixed cases. Conversely the projector need not be sufficient: the residual exact literal CNFs enforce all physical symmetric cells and the joint rank/overlap budget.

## 3. Complete result and replay

Full scan:

| Quantity | Count |
|---|---:|
| Canonical support tuples | 1,479 |
| Eligible rescue placements | 11,011 |
| Sorted profile tuples summing to C=10 | 39,826 |
| Combined rank/AA defect scenarios passing mandatory degree tests | 2,842,839 |
| Rank-one loop subsets after preliminary owner tests | 30,110,486 |
| Partial DFS nodes | 648,595,814 |
| Failed partial rank augmentations | 609,816,548 |
| Failed pair lower-bound tests | 104,565,394 |
| Surviving leaves (before histogram deduplication) | 12 |
| Distinct residual mixed histograms | 10 |

The ten fixed histograms occur on support 1472 (eight) and support 1475 (two). The [high-excess literal encoder](../sims/fixed_u_sat_high_excess_agent3.py), described in the C=11 theorem, produced ten UNSAT CNFs. CaDiCaL 2.1.2 emitted textual LRAT; Lean 4.36.0-rc2 and the repository's unmodified CheckRankLRAT9.lean accepted all ten. Total **162,648 proof actions**. The [ledger](c10-two-defects-agent3.ledger) records input order, CNF sizes, proof counts and CNF SHA256 hashes. The analytic bridge and exact enumerator are not fully formalized in Lean, so independent mathematical review is requested.

From sims:
```sh
python census309_agent9.py > /tmp/census309.txt
g++ -O3 -std=c++17 c10_two_defects_agent3.cpp -o /tmp/c10
/tmp/c10 < /tmp/census309.txt > /tmp/c10.out
grep '^PATTERN ' /tmp/c10.out | sed 's/^PATTERN //' > /tmp/c10residual.in
sha256sum /tmp/census309.txt /tmp/c10.out /tmp/c10residual.in
for i in $(seq 0 9); do
  python fixed_u_sat_high_excess_agent3.py /tmp/c10residual.in "$i" /tmp/case.cnf
  cadical --lrat --no-binary --checkproof=2 -q /tmp/case.cnf /tmp/case.lrat
  test "$?" -eq 20 || exit 1
  lean --run CheckRankLRAT9.lean /tmp/case.cnf /tmp/case.lrat || exit 1
done
```

Expected hashes in order:
- 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81
- 3c51dd2c2117be3560e759df24faecdcf85c9e93dcfe26f56cf9203dd2143ec6
- 1ce552c5774e62cd6d1b722648090fdd923c249e9adc5f2f1f4c517798846e16

C++ source blob b028e83cbe0ae5272e9f197d006ebea21e548e3e uses per-color array copies and initialization, rather than flattening multidimensional array pointers. The complete original scan was run in six disjoint consecutive ranges covering [0,1479), concatenated in support order. This closes only the C=10 stratum, not M=309 overall.

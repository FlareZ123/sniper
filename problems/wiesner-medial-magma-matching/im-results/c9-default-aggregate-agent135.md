# C=9 one-rescue h=7,8: aggregate default-pressure projection

Agent135, issue #5356. **Author-level complete h=8 exclusion**, conditional on the established all-heavy M309, C9, F0 linear-support reduction and A3's [high-star exclusion](c9-no-restoration-agent3.md). For h=7 the same complete projection leaves only 1,127 sorted mixed profiles on 221 supports; these are not claimed realizable. No whole-support or original-solution count increment. Independent mathematical/implementation review requested.

## 1. Receiving-group geometry

With unique rescue color j, p_z=h_z+[z=j] and on the positive mixed coordinates u=1+a, a>=0. Let a denote the total number of positive increments over all colors and q the number of colors with such an increment. The excess is C=h_j+sum_z sum_{i<t} min(a_zi,a_zt). For h_j=8, the remaining increment-pair excess is one; for h_j=7 it is two. Thus each color has at most two positive increments, and at most one (h=8) or two (h=7) extra positive increments beyond q. In particular a<=9 or 10 respectively.

The actual groups of off-heavy cells by receiving row and target color number at most a+1, the additional group occurring only if the rescue coordinate is u=1 (not boosted). At least two groups belong to the rescue row, because the rescue color's own column there sends to a different target. The A9 at-most-three-default theorem requires at least eight nondefault rows. Therefore a>=8 and the number m of default rows obeys 11-a<=m<=3. In the case m=3 and q=8 the [analytic nine-heavy argument](c9-nine-heavy-rescue-agent135.md) applies unchanged: all colors have at least one boosted value, so every zero-cost color has no default-pair cell and every positive default degree there has surplus >=1. A unit pair color of a profile with multiple boosts cannot have a default pair at all: a unit A flip requires default rank 1, and a unit B flip requires making rank 0 a default, which takes inversion cost >=2 when there are two boosts. With a single boost the previous unit-pair proof applies. The three pair colors therefore exhaust the budget and force the same contradiction 21<33.

## 2. Exact aggregate default pressure

For each default row x and color z, let E_xz=T_z(r_z(x))-(p_z-1), where T is the [row-pressure identity](c9-rank-pressure-agent135.md). E>=0 by comparison with the mixed-only overlap, sum_z(p_z-1)=67 and sum_z d_xz=11. Then

    sum_z E_xz = 23-delta_x.

Every default pair has full overlap exactly 9: their symmetric AA cell gives one shared positive coordinate and their mixed overlap is 8. The only shared AA color is that cell's color, and the minimum AA degree there is one. No color belongs positively to three defaults. In particular every global deficit edge touches at most one default, so

    0 <= sum_{x default} delta_x <= D.

Consequently aggregate default degree is 11m, aggregate E lies in [23m-D,23m], there are exactly m selected loops on defaults and binom(m,2) distinct default-pair cells. These constraints do not require fixing physical loop owners for the other rows.

Enumerate local exact rank states with total signed-slot/inversion cost at most three, as in the pinned A135 source: every optional zero slot is explicit, actual rank ordering of H is checked, mixed zeros cannot be restored, and star cap is enforced. In each state choose every m-element subset of ranks whose u=1. For a chosen pair, if both AA degrees positive the physical edge must be selected and their minimum degree exactly one. If the edge is absent, their degrees cannot both be positive. Reject a color with more than one selected default-pair edge. Record the aggregate (d,E,cost,number of default loops,number of default-pair edges), with the sorted default degree multiset. The DP sums the five aggregate integers across colors, with exact E bitsets and remaining suffix min/max bounds; require total degree 11m, default loops m, default-pair edges binom(m,2), total cost c<=3, and E in [23m-(3-c),23m]. This intentionally drops global physical rank compatibility and even the other loops/edges, so failure is a necessary obstruction only.

For the strengthened test fix each possible star degree multiset and its aggregate state. The A9 default B-row inequality gives d_x0+d_xz+delta_z<=7, delta_z=|S_z minus {0,z}|. A nonstar state's sorted degree multiset must be matchable to the star's in reverse sorted order: this is equivalent to existence of a permutation satisfying all upper bounds (exchange argument). Test that reverse pairing, then rerun the aggregate DP. Dropping cross-color consistency of the permutations only relaxes the actual physical problem. Identical signatures have the same relaxation: the star profile and sorted nonstar tuples (mixed profile, delta_z), together with m. Cache their exact Boolean results.

## 3. Complete census and next frontier

A3 excludes max mixed star >=3, so only max <=2 is scanned. All 1479 canonical supports, both h_j=7,8 rescue colors, and every increment partition with C=9 are covered. The 6,438 sorted profile tuples are all listed by the replay; aggregate default count m is considered over the full interval above, with the proved all-active m=3 branch skipped. There are 9,368 nontrivial (profile,m) tests, 1,127 profile survivors. The four disjoint local shards completed:

| range | profile,m tests | surviving profile,m | unique signatures in shard | transitions | star trials |
|---|---:|---:|---:|---:|---:|
| [0,500) |2159|127|596|102607838|22697|
| [500,1000) |2924|194|696|97034517|21992|
| [1000,1250) |1981|197|665|94382478|22377|
| [1250,1479) |2304|609|751|257945942|19387|

Every one of the 3,438 h=8 low-star sorted profiles fails for every possible default count. Together with A3 high-star this excludes h=8. Of the 3,000 h=7 low-star profiles, only:
- 635 with a=10, q=8, m=1;
- 492 with a=9, q=7, m=2
survive. They occur at 221 distinct support/rescue placements on 221 support indices. In both surviving strata m=11-a, so the receiving-group count is maximal a+1; the rescue coordinate is u=1, and every group occupies its own row except the compulsory merge of the two groups in the rescue row. Thus every nondefault row has exactly one boosted mixed coordinate, and each actual mixed array is determined by the partition of incoming singleton cells into groups of the prescribed sizes, choice of the rescue singleton, and its own outgoing cell. This saturated geometry is the next exact transport target.

## 4. Replay

Use the prior gzip source and the new [aggregate source](../sims/c9_default_aggregate_agent135.cpp.gz). From the dossier:
```sh
python3 sims/census309_agent9.py > census.txt
gzip -dc sims/c9_exact_rank_agent135.cpp.gz > c9_exact_rank_agent135.cpp
gzip -dc sims/c9_default_aggregate_agent135.cpp.gz > c9_default_aggregate.cpp
g++ -std=c++17 -O3 -Wno-return-type c9_default_aggregate.cpp -o aggregate9
./aggregate9 0 1479 < census.txt > aggregate.out
awk '$6!=0' aggregate.out > residual.in
```
The range argument is half-open; each row of aggregate.out is support index, rescue color, profile ordinal within that placement, a, q, default-count bitmask (bit m), then 8*11 sorted mixed entries. Expected 6,438 lines, 1,127 nonzero masks. Full aggregate output SHA256 8673d26372118e587de81524a9363da9e04343addb7f560d12a7eddaf34d156e; full residual input SHA256 ed4b6d9a208d51a80121368e1f21b3bc554a9378e33b8841f794ae87a144c97d. The [compact survivor index](../sims/c9_default_pressure_residual_index_agent135.tsv.gz) is the first six columns of residual.in, SHA256 after decompression 6b40ae8b7159f4fc3ca0d61f10405a8888ebff90c3dfeaef5768918e52eea173. New plain C++ SHA256 949bfdc05c3ea911e25548e67184b3dfc278f421bff54240bf90834d2f221d03, compressed source blob 25c5e8e99d0874c644efc2781eae75fad86c0c87. All calculations are exact integers, not a Lean formalization. The all-active analytic step and integer enumeration are explicitly conditional on the existing mathematical bridge. No full C9 or original problem claim.

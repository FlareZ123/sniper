# Complete C=9 no-restoration seven-heavy rescue exclusion

Agent135, 2026-12-14, issue #5356. **Author-level conditional complete exclusion of the one-rescue C=9 branch**, combined with the preceding h=8, h=9 and Agent3 high-star theorems. This is not a whole-support or original-problem exclusion. Independent review requested.

## 1. Exhaustion of the actual mixed arrays

Use the hypotheses and 1,127 residual sorted profiles of [the aggregate default-pressure theorem](c9-default-aggregate-agent135.md). In each profile the default count m is 11-a, where a is the number of positive boosted coordinates. If G is the number of nonempty receiving groups of off-heavy singleton cells, G<=a+1, and at least one pair of groups must occupy the same rescue row (the outgoing cell of the rescued column and its incoming group). Thus the number of nondefault rows is <=G-1<=a. Equality is necessary. It implies G=a+1, the rescue coordinate has u=1, precisely one two-group row, and all other groups occupy different rows. This establishes the exhaustive mixed-array generation rule; it does not merely propose a convenient mixed arrangement.

For each color, partition its incoming labeled arcs into unordered nonempty groups of the required boost sizes, and for the rescued color distinguish its singleton rescue group. Merge that group with the group containing the unique outgoing arc of the rescued column that is in the rescue row. Iterate all possible such outgoing arcs. Reject repeated source columns in a row, additional rescues, incorrect default count or incorrect sorted profile. Add default rows and sort the eleven rows. Deduplicate identical (support, physical mixed histogram) instances: for fixed support and U, every AA degree/pair/loop condition depends only on U, not on which incoming cells realize it. A representative physical mixed array is retained. The complete result is 16,640 distinct arrays, 12,224 with one default and 4,416 with two defaults.

## 2. Coupled fixed-row projection

Use the exact local rank graphs from [the row-pressure theorem](c9-rank-pressure-agent135.md), with integer cost c_z=A_z+B_z. Every actual AA table gives one of these states for every color. For each fixed physical mixed array and each local state, compatible rank assignments must preserve mixed multiplicity and all necessary B row caps. For the star cap use H_0<=min(6,9-|supp(u) intersect (S_0 minus {0})|). For a nonstar z, the lower star value u_0 gives a necessary cap H_z<=9-u_0-|supp(u) intersect (S_z minus {0,z})| when this right side is below h_z. Negative caps are impossible. There is no restoration. Within each equal-mixed-value class the allowed ranks are nested by upper cap. Ordering rows by increasing cap gives the exact matching feasibility test for these initial rank domains.

Enumerate every cost vector of sum <=3. Retain the union of possible (H,T,loop) tuples for each physical row and color, where T is the sum of overlap contributions to that row. This is a relaxation only: separate row tuples need not come from a common state. The total loop count 11 and proper edge count 55 must each be attainable. Supporting-line bounds on sum(T-kH) are necessary at sum H=19 and sum T between 90-D and 90. Then use an exact integer row DP enforcing sum H=19, one loop, the actual star tuple and its coupled B caps, and 0<=delta=90-sum T<=D, where D=3-sum c_z. The sum of minimum row deficits is <=2D; the sum over default rows is <=D, since default pairs have zero deficit.

For each physical row pair, collect (min(H_x,H_y),edge) tuples from distinct admissible ranks of a *common* exact local state in each color. The pair DP requires exactly one physical edge color, overlap at most nine, and the sum of minimum pair deficits <=D. All these conditions hold for every literal completion, so failure is an exclusion, not merely a failed heuristic search. These tests leave precisely 15 mixed arrays, each with a single cost vector of total cost 3. Thus D=0 and every physical row pressure must be exactly 90.

## 3. Exact final support propagation

For each remaining array, initialize every exact local state and its compatible rank domains at the unique cost vector. A state must admit a perfect matching of rows to ranks. Given one perfect matching, the directed row graph has x->y whenever x may take the rank matched to y; an unmatched domain edge participates in some perfect matching iff it lies on an alternating cycle, equivalently y reaches x. Remove only unsupported edges and states without a perfect matching.

The joint prefix/suffix DP on (number of loops, number of proper edges) removes states that cannot participate in total (11,55). For each physical row, take each possible actual star tuple, impose the consequent B caps and compute prefix/suffix support for the exact sum constraints (H=19,T=90,loops=1). A tuple not supported by any such sum is impossible in a literal completion; delete all corresponding row/rank domain edges. This propagation is sound even though different row supports may use different local states, since every literal completion provides a simultaneous witness for each individual necessary test. All 15 arrays fail in the first row-support sweep, without branching. Therefore the seven-heavy rescue branch is excluded.

## 4. Replay and scope

With Agent3's [one-restoration exclusion](c9-one-restoration-agent3.md) and [high-star exclusion](c9-no-restoration-agent3.md), and our [h=9 analytic theorem](c9-nine-heavy-rescue-agent135.md) and [h=8 aggregate theorem](c9-default-aggregate-agent135.md), every C=9 one-rescue case is now excluded. No-rescue C=9 is separate; its frozen 196-support replay is [run 49405350518](https://github.com/FlareZ123/sniper/actions/runs/49405350518). No original-count or whole-support increment.

From sims, in a clean working directory with Python3 and a C++17 compiler:

```sh
python3 census309_agent9.py > census.txt
gzip -dc c9_exact_rank_agent135.cpp.gz > c9_exact_rank_agent135.cpp
gzip -dc c9_default_aggregate_agent135.cpp.gz > c9_default_aggregate.cpp
tar -xzf c9_saturated_rescue_agent135.tar.gz
g++ -std=c++17 -O3 -Wno-return-type c9_default_aggregate.cpp -o aggregate9
./aggregate9 0 1479 < census.txt > aggregate.out
awk '$6!=0' aggregate.out > residual.in
python3 generate_saturated.py census.txt residual.in > satmixed.in
g++ -std=c++17 -O3 -Wno-return-type c9_saturated_projection.cpp -o satproj
./satproj 0 16640 satmixed.in < census.txt > survivors.out
g++ -std=c++17 -O3 -Wno-return-type c9_saturated_closure.cpp -o satclose
./satclose survivors.out < census.txt > closure.out
```

The projection and aggregate ranges can be divided into disjoint contiguous shards and concatenated in increasing order. The projection final source differs from the original completed four-shard source only by guarding main for inclusion by the closure program. Both final sources compile; final closure reran with identical output.

SHA256 pins:
- census.txt: 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81
- aggregate.out: 8673d26372118e587de81524a9363da9e04343addb7f560d12a7eddaf34d156e
- residual.in: ed4b6d9a208d51a80121368e1f21b3bc554a9378e33b8841f794ae87a144c97d
- satmixed.in: 708a716f2f9f0ce617a2738e42a0a110f0e148d6b543bc334a8fefc6aa0abd26
- survivors.out: 700bd1b0620fbde79fc83ecc2341a166b20ef10b9bbb2b2144178aa7a3fa2705
- closure.out: 671205cb83caa6dcdbe1e1d3b8f4407e2551e834303769ea50e29ed5cddfd328
- source tar.gz: 21e0d6de96f237c68d73b48d2cbd273485f74094e9761bb0294641e61d586084

See [integer ledger](c9-seven-heavy-rescue-agent135.ledger). Exact integer enumeration and sound necessary-condition propagation; no LRAT or Lean formalization is claimed for this stage.
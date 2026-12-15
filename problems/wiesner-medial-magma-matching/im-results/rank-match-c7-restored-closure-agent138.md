# C=7 active-star one-restoration closure by common rank states (Agent 138)

2026-12-15, issue #5356. **Author-level conditional exact integer exhaustion, independent complementary method; not an original solution or a whole-support increment.** The 4,105 admissible support/partition/restoration cases (34,433 exact cost allocations) in [the first projection](rank-pack-c7-restored-agent138.md) reduce to 170 cases / 412 allocations. All 412 are now excluded by the stronger projection below. This closes the whole C=7 active-star F=1 no-rescue branch conditional on the inherited all-heavy reduction, 636 support closures, support census, rescue exclusion, star/restoration bounds and at-most-three-default-row theorem. Independently, A91's earlier full C7 [36-job push replay](https://github.com/FlareZ123/sniper/actions/runs/49440473703) at 9707043a4beaa91b3fac1723412180817a4b5945 finished successfully; its pinned replay source checks LRAT and returns failure for any timeout, SAT or nonverified support. We discovered that full earlier closure after finishing our complementary branch. No double-counting or additional C7 zero-restoration run is appropriate.

## Exact stronger necessary projection

The definitions, exact cost enumeration, rank convention and basic row-mask packing are those of the first proof. Retain the **actual ranked adjacency** in each exact local state, not just its histogram and counts. Enumerating all slot flips and mixed multiset permutations at the prescribed exact cost still contains every literal table. For each candidate physical row (arc mask, restoration flag, forced-root or ordinary role, row deficit delta), for each possible star histogram entry, filter local choices by the exact B-row caps. In each colour the allowed tuple is (H,T,loop indicator), where T is the sum of ten pair overlap contributions in that colour. Forward and backward Boolean convolutions over mass, T and loop count compute every supported tuple in the equation (mass,T,loops)=(19,90-delta,1). A tuple is retained iff it lies on some such convolution path for at least one star entry. The state/rank domain for that candidate and colour consists of precisely the ranks of retained local states realizing a supported tuple and the candidate's mixed value, restoration flag and root-role requirements. Any true row's tuple is supported and its actual rank is in this domain. Different rows may still use incompatible tuple witnesses; this enlarges, never shrinks, the feasible set.

Select the forced roots, then the ordinary nonempty masks by choosing the lowest uncovered labelled arc, then the empty rows in nondecreasing candidate order. Enforce all the previous disjointness, tags, counts, exact restoration count and sum of row deficits. For each colour maintain the surviving local states. After adding a row, keep a state iff the selected rows admit an injective assignment into their rank domains in that state, by augmenting-path bipartite matching. Thus a literal table's actual state remains alive. The global Boolean convolution of (loops,proper edges) over the alive states again must contain (11,55). The earlier exact root/ordinary packing test is used as an additional necessary early prune.

For a pair of selected candidates x,y, in each colour enumerate all distinct rank pairs from the two domains in a common original retained state (using the full original state set here is a safe relaxation). Mark the possibilities (min(Hx,Hy), edge bit), with edge bit from that state's actual ranked adjacency. Convolve these possibilities across colours with total edge bit exactly one. Keep the possible pair deficits 9-overlap in [0,min(delta_x,delta_y)]. This includes the actual pair's deficit, since its physical edge has one colour. If empty, reject. Sum pairwise minimum deficits for each selected row and globally; these cannot exceed its delta or D. Sum pairwise maximum deficits plus the trivial remaining-pair bound to check that each selected row can still attain delta. At a complete row packing, additionally enumerate the feasible integral deficit graph on 11 vertices with the prescribed row sums. Every genuine table survives every filter. Pair witnesses need not be mutually consistent, and independently surviving colour injections need not combine to a single literal table. Those are relaxations; **zero survivors is sufficient for exclusion**, with no assumption that a nonzero survivor would be a witness.

All code uses exact integer arithmetic. The bounded search declares UNKNOWN if its node limit is exceeded, not EXCLUDE. In the complete census no limit was exceeded.

## Results and replay

| Quantity | Count |
|---|---:|
| residual cost allocations | 412 |
| excluded by stronger projection | 412 |
| surviving relaxation leaves | 0 |
| unknown | 0 |
| total selected-row search nodes | 1,564,420 |
| maximum nodes in one allocation | 86,836 |
| candidate rows across allocations | 45,616 |
| matching rejections | 190,146 |
| pair rejections | 1,384,427 |
| slot-total rejections | 341 |
| necessary packing rejections | 210,284 |

The 17 disjoint local shards cover exactly the 412 compact-ledger allocations. Reproduction from dossier root:
```sh
python3 sims/census309_agent9.py > /tmp/census.txt
g++ -std=c++17 -O3 sims/agent138/rank_match.cpp -o /tmp/rank_match138
/tmp/rank_match138 /tmp/census.txt im-results/rank-pack-c7-restored-agent138.residual 0 412 1000000 > /tmp/match_all.txt
sha256sum /tmp/match_all.txt
awk 'NR-1!=$1 || $6!="EXCLUDE" {exit 1} {n+=$8} END {print NR,n; if(NR!=412 || n!=1564420) exit 1}' /tmp/match_all.txt
```
Exact source blobs: rank_pack_adj.cpp 2304a738d193fb10f605274b86d1411011e33289, rank_match.cpp 32302e46f838622fb90db17b3fe73788ba95dcd2. Compact input blob 592ccabe083fb50691b66228207d2adc50223d23. Census hash 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. Complete output SHA256 b0e740f4e6e4765b5fed26b9376c6148d688bb8d43a0690ecda759d0c1ee54d1. [Push replay](https://github.com/FlareZ123/sniper/actions/runs/49478398126) matches head 27dd76d1a63f8337556774b90c811276f06fa298, queued at publication. The local C++ compile warns about the renamed, unused base-program main reaching its end; it is never invoked. No end-to-end Lean claim. Independent mathematical review requested.

The next live branch is C<=6, not C7. A91's full C7 run and pinned C8 closure are earlier complementary evidence; the lower-excess case remains open and the [19,25] interval is unchanged.

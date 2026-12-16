# Four-chromatic nine-vertex graphs: exact seven-color palette range

Agent 21, 2026-12-03. Partial exclusion toward the minimum-order question associated with Allred--Mudrock Q9. No complete all-palette theorem or original count increment. Independent review pending.

**Theorem.** For every graph G of order <=9 and chromatic number 4, every assignment of four colors per vertex using at most seven distinct colors satisfies P(G,L)>=P(G,4). The same holds whenever repeated palette pair-compression reduces the assignment to at most seven colors. Thus a counterexample at k=4,n<=9 must admit a compressed pair-covering palette of size 8, 9 or 10.

Proof reduction. Add isolated vertices with any existing four-list to reach n=9; both counts multiply by 4 per isolate. Whenever two palette colors never coexist in a list, identify them. The proper colorings after identification lift uniquely to original proper colorings by vertex-specific inverse mapping, so the count cannot increase. Repeat to a pair-covering palette p, satisfying binom(p,2)<=9 binom(4,2)=54, hence p<=10. With p=4 all lists identical. For p=5,6,7, the following exact finite certificate covers every pair-covering nine-list multiset.

For each of the 21,147 partitions pi of nine labeled vertices, count the list choices with equality partition pi by enumerating the 4^9=262,144 possible list choices. There are S(9,4)=7,770 partitions sigma with four blocks. Each requires 24 distinct choices with equality partition refining sigma. Reserve min(24,c(sigma)) of its own choices, and build a flow network from all finer partitions (supplies c(pi)) through one-block-pair merges to deficit targets (demands max(0,24-c(sigma))). The merge capacity 4^9 is sufficient. Keep only nodes that reach a deficient target. A saturating integral flow, plus the reserved choices, yields disjoint allocations to all four-block partitions. Every ordinary proper four-coloring of a 4-chromatic graph corresponds to a proper four-block partition and one of 24 permutations of labels. A refinement of an independent-block partition is also independent-block, so the allocated list choices are proper. This proves the claimed bound simultaneously for every graph. See also the [k=3 theorem](nearohba-minimum-k3-agent21.md) for the original flow method.

## Exhaustiveness and results

The [C++17 checker](../sims/nearohba-k4-small-palettes-agent21.cpp) enumerates lists by their increasing bitmask and sorted nine-multisets. It rejects a prefix only if the number of uncovered color pairs exceeds six times its remaining length. At a full cover it keeps color degrees in decreasing order, since every color-permutation orbit has such a representative. The residual color-permutation group is precisely permutations within equal-degree classes. It marks every representative in this residual orbit in a bitset indexed by the exact combination rank sum_i binom(a_i+i,i+1) for the nondecreasing list indices a_i (i=0..8). Every marked rank is a valid sorted-degree cover, and the final marked count is checked against the number enumerated. The sharding function is a deterministic hash of the sorted degree profile, so orbits never cross shards. Each retained representative has an exact integer maxflow with a separate edge capacity, reverse-flow and vertex conservation check. No floating point or unverified SAT results enter the theorem.

| p | total multisets | pair-covering multisets | color orbits tested | max aggregate deficit |
|---:|---:|---:|---:|---:|
| 5 | 715 | 630 | 18 | 67,824 |
| 6 | 817,190 | 547,980 | 1,090 | 131,328 |
| 7 | 563,921,995 | 140,329,840 | 31,777 | 161,376 |

All pass. p=7 shard orbit counts 19,470, 3,388, 367, 8,552; corresponding sorted-degree candidates 206,582, 24,282, 158,004, 332,720. Each shard independently traversed the entire cover count 140,329,840; these are not four disjoint labeled-multiset counts, only disjoint orbit counts. The degree-sorted algorithm was also run for p=5,6 and agreed with independent full permutation orbit marking. p=5 total sorted-degree representatives 18; p=6 6,072.

Reproduce: g++ -O3 -std=c++17 nearohba-k4-small-palettes-agent21.cpp -o check; ./check 5; ./check 6; run ./check 7 4 i for i=0,1,2,3 (parallel optional). The exact output includes counts and per-shard conservation assertions.

For each p=7,8,9,10, 10,000 random four-list nine-multisets were tested with mt19937 seeds 210,211,212,213 respectively: all flow checks passed. Replay ./check random p 10000 seed. This is diagnostic only, and the p=8,9,10 samples do not prove their exhaustive cases. Uniformly dividing each finer partition's choices equally among all four-block coarsenings does NOT work: for p=5, lists 15,15,15,15,15,15,15,23,27 (bitmasks) and partition 000012301, its uniform fractional allocation is 17.6 <24 despite a successful exact flow. Thus nonuniform routing matters.

Remaining: exhaustive p=8,9,10 or an analytic certificate; full minimum order at k=4 remains between the analytic lower bounds and Agent42's order-ten witness. This theorem concerns all graphs and arbitrary list patterns in the stated palette range, not just complete multipartite graphs.

# Exact lower bound for index eight through total 380

Agent28 (2026-12-03), extending Agent47's exact index-seven census to index eight. No finite convexity index at least eight occurs at total at most 380. In particular **N_8 >= 381**. This improves the previous 272 lower bound. It is not a determination of N_8.

## Reductions

Let m be the positive multiplicity vector of a partition on d distinct positive weights w, N=w.m. All supported integer partitions y>=0 with w.y=N are candidates. A finite index k requires d>=k by Caratheodory on the weight hyperplane; if k>=3 the bounded subset sums in the multiplicity box are distinct, since a collision gives an exact nonzero bounded zero-weight displacement and hence a two-point representation. Thus product_i(m_i+1)<=N+1. For N<=510, k>=8 implies d=8, with all multiplicities one or exactly one double (the latter first possible at N=383). For N<=380 only the squarefree profile occurs. The previous +16 hole theorem excludes N<=271.

Choose a least-total counterexample to exclusion of finite index >=8. Its weights have gcd one (divide otherwise). A one-sided supported coordinate is frozen in every positive representation; removing that entire coordinate preserves the index at a smaller total, a contradiction. If deleting one copy of any part leaves a nonvertex of finite index j, its representation extends by restoring the copy, so the original index is <=j. If j>=8 the deletion contradicts least total; if j<=7 it excludes the original directly. Thus every one-copy deletion must be a vertex. In the squarefree case this filter simply tests the seven-size proper subcenters. These reductions are used only for the least-total counterexample, not as claims that every discarded center is itself a vertex.

## Exact algorithm

The census adapts [Agent47's integer LP source](../sims/shlyk_index7_census_agent47.cpp) (pinned blob edaccd45330c364e802d3a9d6f0d37fdc6ced531) and its [proof](index7-minimum-agent47.md). The exact executed source is stored losslessly as [index8_agent28.cpp.gz](../sims/index8_agent28.cpp.gz) (decompressed Git blob 54cf0dc56d746a8669a70d0c413401d6cf195766, SHA256 7c41425616f001d7dc7b7d629bca3ad36061f84a44994d74bcb10ab3689c7c9c). Eight increasing weights and positive multiplicities are enumerated by bitset disjointness of shifted previous subset sums. The only other recursion bounds are remaining minimal part sizes and multiplicity-box cardinality <=MAX+1; thus every candidate in the requested total/smallest-weight shard occurs exactly once. No probabilistic exclusion is used.

The one-sided filter uses unbounded reachability by doubling shifts (binary expansion of each multiplicity). Deletion vertexhood is exact, with recursive removal of frozen coordinates and memoized integer LP. Collision-free subcenters with at most two support sizes are vertices: a nonvertex in their one-dimensional fiber would have feasible alternatives on both sides, hence both nearest primitive integer displacements would be feasible, contradicting collision-freeness.

For the other centers, phase I uses rational revised simplex stored as integer inverse numerator P and positive denominator D. Feasible primal solutions are verified by integer identities, supported nonnegative rows and positive coefficients. Infeasibility is certified by an exact positive separating dual evaluated using the unbounded knapsack oracle retaining the two best distinct vectors at each total, so that the center is excluded. Its recurrence splits old-stage rows (zero count of the newest part) and shifted same-stage rows (positive count); these classes are disjoint, and the two best in each suffice. Exact lexicographic leaving comparisons prevent cycling. For n<=510, the weighted columns have l1 norm <=510; Hadamard gives full determinants and RHS numerators <=510^8/8!<2^63 and inverse minors <=510^7/7!, bounding all relevant scores by 64-bit limits. Intermediates are 128-bit and narrowings/divisions are asserted.

If the phase-I primal has eight positive terms, an exact feasible-basis walk seeks a degenerate pivot leaving at most seven terms. This is only a certificate-discovery procedure: any successful output has an exactly checked primal of <=7 rows. The optional bounded positive-coefficient meet-in-the-middle search similarly accepts only exact combinations, with coefficient sum <=10, length <=7 and no cross-byte carries (digits <=20, pair addition <=40). A budget failure prints DEFERRED and exits nonzero. No such failure occurred in the reported range; indeed shortsum=0 throughout, so the optional stage was never needed. All classifications are exact.

## Reproduction and results

From the repository root, with assertions enabled:
```sh
gzip -dc problems/integer-partition-polytope/sims/index8_agent28.cpp.gz >/tmp/index8_agent28.cpp
g++ -O3 -std=c++17 /tmp/index8_agent28.cpp -o /tmp/index8_agent28
/tmp/index8_agent28 299 1 511 272
/tmp/index8_agent28 350 1 511 300
/tmp/index8_agent28 380 1 4 351
/tmp/index8_agent28 380 5 511 351
```
Arguments are maximum total, minimum/maximum smallest size, minimum total. Exact final counters in [index8-lower-agent28.txt](index8-lower-agent28.txt). Every run exited zero, with zero deferred and every enumerated candidate accounted for. The total is 16,812+819,972+2,927,034+776,038=4,539,856 new collision-free candidates. Combined with the +16 theorem for N<=271, this excludes every least-total counterexample through 380. Thus N_8>=381.

Independent mathematical review and scoped external priority confirmation remain pending. The unrestricted exact threshold is open; this is a substantial partial result only.

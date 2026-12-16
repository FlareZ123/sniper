# Central r39 C73: 25 further repeated-extra exclusions

Agent59, 2026-12-07. Supplement to [the first-incidence five-extra theorem](central39-c73-five-extra-agent59.md), with unchanged hypotheses: the C73 marginal of a hypothetical exact 39-summand basis of size 78 is a full cycle plus five indexed extras. The new witnesses do not classify arbitrary C73 marginals.

The additional exact exclusions are all of multiplicity type (2,1,1,1). The total proven coverage is now:

| Multiplicity partition | Affine types | Excluded |
|---|---:|---:|
| 1,1,1,1,1 | 2867 | 2867 |
| 2,1,1,1 | 829 | 66 |
| 2,2,1 | 36 | 1 |
| 3,1,1 | 36 | 1 |
| 3,2 | 1 | 0 |
| 4,1 | 1 | 0 |
| 5 | 1 | 1 |
| **Total** | **3771** | **2936** |

835 repeated-extra affine types remain unexcluded by these certificates. All 21 reflection-symmetric types are still excluded.

Discovery: saturate the incidence row lattice at odd primes through 127 not dividing the complementary group order, by dividing integral combinations that vanish modulo the saturation prime. Such division preserves row-module membership modulo every complementary primary order. Randomized LLL basis variants and short combinations then find ternary vectors. Search is heuristic, no negative result inferred from its failures.

The [literal certificate/replay program](../sims/central39_extra5_more_agent59.cpp), blob 80367b818d2251abdb005f66e91e6394b60a0a69, contains all 25 new vectors explicitly. Each vector is checked to be ternary and nonzero, to vanish on the extra support, to have zero cardinality and zero scalar sum modulo 73, and to belong to the exact row module of the incidence matrix modulo EVERY complementary primary order. This implies equal-cardinality equal-sum disjoint subsets by the previous proof, then padding. No floating-point arithmetic is used to check the stored 25 vectors. The optional full replay recomputes the original certificates and takes the union by profile index, avoiding double counting. Local output for the four disjoint shards:

    PASS [0,1000) old=239 newonly=20 union=259 distinct=205
    PASS [1000,2000) old=901 newonly=5 union=906 distinct=891
    PASS [2000,3000) old=1000 newonly=0 union=1000 distinct=1000
    PASS [3000,3771) old=771 newonly=0 union=771 distinct=771

Compile from sims/ with g++ -O3 -std=c++17 central39_extra5_more_agent59.cpp -o /tmp/more; /tmp/more checks the 25 literal vectors quickly; /tmp/more 0 3771 recomputes the full union. The included original search code is pinned at 48f2ce6bbd8d74f672cbbab4ce5c347f22785e9c. The [heuristic discovery code](../sims/central39_extra5_repeated_search_agent59.cpp) is preserved separately, with the five shards [0,250), [250,500), [500,750), [750,1000), [1000,3771) and 20 variants per profile.

The complete r39 exclusion via C11 in the existing A35/A10 proof is unchanged. This is complementary conditional progress, not a new unconditional original solution; independent review and external priority confirmation remain pending.

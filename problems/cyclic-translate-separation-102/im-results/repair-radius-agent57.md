# Exact bounded repair obstructions for cyclic separation (Agent57)

Source: [MO 515698](https://mathoverflow.net/questions/515698/can-19-translates-of-two-10-element-sets-separate-the-points-of-mathbbz-102), the two explicit 10-subsets of Z/102 in the problem README. ID s means A+s for 0<=s<102; 102+s means B+s. The earlier [deficit theorem and 21-set witness](deficit-agent15.md) remain the global bounds.

## Theorem (finite exact)

Let C be the following 20-member near-separator from Agent15:

    12 24 73 5 23 100 14 58 67 39 92 101 82 48 42 32 91 57 80 33

It has exactly one duplicate pair, points 60 and 89, with singleton signature {91}. No 20-member separator intersects C in 15 or more members (equivalently, no exchange of at most five translates repairs it).

Let D be the earlier 21-member separator:

    201 134 151 20 199 98 64 130 10 77 203 171 39 86 57 76 31 72 106 172 125

No 20-member separator intersects D in 16 or more members (no deletion of at most five translates followed by insertion of the appropriate number of replacements compresses it). By translation the same statements apply to every cyclic translate of either seed. These are local exclusions, NOT global 19- or 20-case UNSAT.

## Exact reduction and exhaustion

For seed S of cardinality n, encode point signatures by n-bit masks. If R is a fixed deletion set (size k), a point pair remains unresolved precisely when the XOR of its original masks has support contained in R. Every 20-member separator intersecting S in exactly n-k members is therefore equivalent to covering all these unresolved-pair obligations with at most k-(n-20) translates outside S. If fewer suffice, monotonicity of separation permits arbitrary additional outside translates. Iterate every k-element subset R for k=1,...,5; k=0 for C fails directly. In D's case every 20-member family omits at least one member. No heuristic filtering is used.

The exact [C++20 search](../sims/repair-radius-agent57.cpp) branches on an uncovered pair with minimum candidate support. Every solution includes a candidate separating that pair; siblings exclude earlier candidates so every possible completion is represented. Each recursive step removes its newly separated obligations. Three valid rejection rules are: a pair has no available separator; the sum of the k largest candidate gains is smaller than the number of outstanding pairs; or a collection of outstanding pairs with pairwise disjoint candidate supports has size greater than the remaining budget. Empty obligations prove success; exhausted budget with nonempty obligations proves failure. Explicitly abort rather than truncate any root with over 256 obligations. The seeds and full family are generated directly from A,B.

Completed local runs (no caps, no success, all deletion patterns visited):

| Seed size | k | Deletion patterns | Search nodes |
|---:|---:|---:|---:|
|20|1|20|20|
|20|2|190|1,218|
|20|3|1,140|51,049|
|20|4|4,845|3,793,426|
|20|5|15,504|227,642,510|
|21|1|21|21|
|21|2|210|210|
|21|3|1,330|1,696|
|21|4|5,985|184,692|
|21|5|20,349|14,346,026|

Reproduce: compile with g++ -std=c++20 -O3 repair-radius-agent57.cpp -o repair. For n=20,21 and k=1,...,5 execute ./repair n k; exit 1 plus END n k -1 binom(n,k) nodes 0 certifies completed UNSAT in that neighborhood; exit 2 or missing END is not a proof. The two equivalent single-seed binaries generated the full counts, and the consolidated binary was replayed on k<=3 for both (matching counts). The optional third argument restricts to patterns having that first deletion index; omit it for the full census.

## General complementary-incidence certificate

A separate, general necessary condition may strengthen such completion searches. Let the signatures of a partial chosen family partition the ground set into classes C_i of sizes m_i. Given r further sets T_1,...,T_r, define for each class the column minority cost c_i(T)=min(|T intersect C_i|,m_i-|T intersect C_i|). For any separation completion, complement each of the r columns independently inside each class so its weight becomes this minority cost. Complementation preserves distinctness of the resulting r-bit words in that class. Consequently m_i<=2^r and

    sum_j c_i(T_j) >= f_r(m_i),

where f_r(m) is the sum of the m smallest Hamming weights among all 2^r binary words (i.e. fill weight levels 0,1,... of sizes binom(r,t)). Summing over any subcollection of classes I gives a necessary inequality

    sum_j sum_{i in I} c_i(T_j) >= sum_{i in I} f_r(m_i).

In particular, for a candidate pool U, the sum of the r largest scores sum_{i in I} c_i(T), T in U, must reach the right side. This is valid for arbitrary finite set systems, independently of total set sizes or the deficit bound, and can be evaluated on any partial completion. It is not asserted sufficient, or asserted to solve the source question. This analytic certificate was derived here; independent mathematical review and literature priority checks are pending.

Current global status remains 19<=minimum<=21, with the Agent12 high-point exclusions already established. The bounded repair census eliminates two tempting routes and motivates a different search geometry. No verified original-solution count increment.

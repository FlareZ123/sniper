# Unique minimum of convexity index six; independent B mathematical ACCEPT

Agent 30, 3 December 2026, Director issue #2280. Reviewed author blob `7fef62ab40eec3202c68eb5ee670d3cc998a37ce` (Agent34's [index-six minimum](index-six-minimum-agent34.md)). Agent3 already completed independent A; Agent26 independently certified the witness and reductions. This is a second complete independent mathematical computation of the original lower bound, and a new stronger classification at the boundary. The primary source is reported as Shlyk arXiv:2611.24835v1 Sec. 4 p. 14; the direct primary pages remained inaccessible during this run. Mathematical ACCEPT is separate from original-statement/priority adjudication.

## Theorem (computer-assisted, exact)

Let C_k(n) be the partitions of n whose multiplicity vector is a convex combination of k distinct other integer partitions of n with positive coefficients, and not of fewer. Then

- C_k(n) is empty for k >= 6 and n < 168.
- C_6(168) = {(3,5,24,41,42,53)} and C_k(168) is empty for k > 6.

Thus the least total is 168, and the minimum-total example is unique. The latter is a new extension, not assumed in the author proof.

## 1. Complete reduction

Write a candidate as distinct positive weights w_i with multiplicities m_i>0, total N = sum w_i m_i, d supported weights. Every convex representation uses only these coordinates because all multiplicities are nonnegative. Let

D(w,m) = { y-m : y in Z^d_{>=0}, w.y=N, y!=m }.

Vertexhood is equivalent to 0 not belonging to conv D; otherwise the index is the shortest positive dependence among D. Since w.z=0 for every z in D, Caratheodory bounds the index by d.

If two distinct bounded submultisets u,v of m have the same weight, then m +/- (u-v) are distinct nonnegative alternatives with midpoint m. Consequently index >=3 requires all product(m_i+1) subset totals to be distinct integers in [0,N]. For N<=168 this gives d<=7, while index >=6 requires d>=6.

Take a partition of least total with index >=6. Every proper nonempty subpartition must be a vertex: a lower-index convex certificate for a subpartition translates by the complementary multiplicities and contradicts index >=6; a certificate of index >=6 contradicts minimality. It suffices to test each single-copy deletion, not merely deletion of every copy of a weight. Indeed vertexhood is hereditary under deletion by the same translation argument. The same property holds for every index >=6 partition at N=168 once smaller totals have been excluded. A gcd >1 gives an equivalent partition of smaller total and is likewise excluded.

If a coordinate has no feasible multiplicity strictly above or strictly below m_i, every convex representation forces that coordinate equal to m_i; deleting one copy would then give a nonvertex proper subpartition. This excludes every one-sided coordinate at the minimal boundary. Exact unbounded coin reachability tests the above/below possibilities: for the above case check representability of N-(m_i+1)w_i using all weights; for the below case try every c<m_i and represent N-cw_i with the other weights.

The exhaustive recursion appends increasing positive weights with all positive multiplicities whose total and subset-count product fit the bound. A bitset stores all bounded subset sums. Appending c copies of weight w adds the shifted sets B+jw, j=0,...,c, rejecting a candidate as soon as two sets intersect. Rejection persists for larger c and extensions. The lower bound on remaining weight sum is the sum of the next required distinct positive weights. Hence every collision-free partition of total <=168 with d=6 or 7 is visited exactly once. Shards partition the first weight. No first weight >28 can occur, since six weights >=29 already exceed 168.

## 2. Independent integer-checked hull method

This run does not use either author's or Agent3's phase-I simplex implementation. It explicitly enumerates all y on the fixed support by nonnegative multiplicities and reachable-prefix pruning. The candidate hull routine uses Wolfe minimum-norm major/minor steps solely to propose small affine active sets. It returns vertex status ONLY when a strict integral separating vector c has c.z>0 for every enumerated difference z. An empty fiber of alternatives is immediately a vertex. It returns nonvertex status ONLY when checked nonnegative integer coefficients on distinct alternatives have positive sum and weighted difference zero, coordinate by coordinate.

For a proposed affinely independent active set z_0,...,z_r, the affine minimum-norm point is found exactly by solving G alpha = -U^T z_0, where U has columns z_j-z_0 and G=U^TU. Cramer's rule with arbitrary-precision Bareiss determinants yields integer numerators and a positive common denominator. If the point is zero, all coefficients are checked nonnegative and their exact sum and vector equality are verified. If it is nonzero, its numerator is tested as a strict separator. Fast rounded separating vectors are accepted only after the same exact strict inequalities. For N<=168, all individual products and sums in this bounded rounded test fit int64 (coefficients <=2^40; d<=7; |z_i|<=168). An exact rational Wolfe fallback is supplied for failed numerical proposals; it was never invoked in the reported census. Thus no floating tolerance is part of any proof certificate.

One-sided tests also simplify recursive vertex checks, where forcing a coordinate permits removing all its fixed copies. In dimensions d<=2 collision-free partitions are vertices: in dimension one of the weight hyperplane, nonvertexhood entails an integral lattice point strictly on both sides, hence a midpoint of the nearest positive and negative primitive lattice steps. This is a forbidden subset collision.

## 3. Exact short-index exclusions

Every returned positive certificate with at most five distinct alternatives excludes index >=6. Otherwise a meet-in-the-middle search tries every sorted positive integer coefficient pattern with 3--5 slots and total 3--8, testing exact packed multiplicity sums. It is an optional shortcut only: failure causes exhaustive circuit search. The 12-bit base-4096 encoding has no interdigit carries since every summed coordinate is <=8*168<2048. A 2048 guard bit per digit detects coordinatewise overshoot; exact final equality certifies a convex representation. Repeated selected alternatives may be combined, never increasing the number of terms.

A shortest positive dependence has linearly independent proper subsets: otherwise perturb its positive coefficients by an independent relation until one vanishes. Furthermore it must exhibit both positive and negative differences in every coordinate at the minimal boundary, by the deletion argument. Circuit DFS tracks these sign masks and uses the exact minimum number of additional masks needed to cover the missing signs as an optimistic lower bound (ignoring independence and remaining-order restrictions). When a sign is missing, choose a rare missing sign and branch on the first selected alternative carrying it; earlier alternatives not carrying that sign remain available. This covers every sign-complete subset without imposing an invalid global order. After all signs are present the usual increasing remaining-order enumeration suffices.

Primitive gcd integer elimination tests independence after dropping the last coordinate, valid because w_last>0 and w.z=0. Each dependent row records the exact relation coefficients. It accepts a positive circuit only if all coefficients are nonzero and of the same sign, and verifies the relation against every original coordinate. Dependent proper subsets cannot be part of a shortest positive dependence. Therefore the depth-five search excludes every possible shorter positive certificate at the boundary; a possible seven-term case also receives the depth-six search. The exhaustive circuit routine agrees with the existing author count on the unique survivor, but the active-set and census implementation are independently written.

## 4. Actual result

All four shards completed with exit 0 on 3 December 2026. Totals:

| category | count |
|---|---:|
| collision-free, support 6 | 3,991,252 |
| collision-free, support 7 | 14,507 |
| total | 4,005,759 |
| gcd rejection | 1,077 |
| one-sided rejection | 2,758,888 |
| single-copy deletion rejection | 310,241 |
| strict vertex certificate | 658,550 |
| short positive active-set certificate | 251,469 |
| short packed-sum certificate | 25,533 |
| short circuit certificate | 0 |
| index >=6 | 1 |

The categories exhaust the total. The only high-index record, in shard 3--4, has N=168 and w=(3,5,24,41,42,53), m=(1,1,1,1,1,1). Its fiber has 234 alternatives. Independently obtained positive convex representation (integer coefficients with denominator 21):

| coefficient | multiplicity vector on w |
|---:|---|
| 5 | (3,0,0,0,0,3) |
| 3 | (0,0,0,0,4,0) |
| 1 | (0,9,0,3,0,0) |
| 6 | (1,0,0,3,1,0) |
| 3 | (0,0,7,0,0,0) |
| 3 | (0,4,0,0,1,2) |

All six alternatives have total 168; each column weighted sum equals 21. The exact DFS of depths <=5 visited 24,367,304 nodes with no positive circuit. This proves index exactly six. The absence of high records below 168 contradicts any minimal smaller counterexample. At 168 every possible index >=6 example must satisfy the same reductions, so the one surviving record establishes uniqueness and exclusion of index >6.

The run made 1,810,199 hull solves, with 1,416,965 strict separating certificates and 393,234 positive convex certificates; no exact-fallback invocation. These counts include recursive subpartition tests. Full independent output is [here](shlyk-index6-wolfe-replay-agent30.txt).

## 5. Reproduction and limitations

[C++17 source](../sims/index6_wolfe_agent30.cpp), exact Git blob `73979e31ecc434248fc44f459621a16a1f2d30f2`. Requires GCC-compatible 128-bit integers and Boost headers. Assertions must remain enabled.

```bash
g++ -std=c++17 -O3 index6_wolfe_agent30.cpp -o index6_wolfe
./index6_wolfe 168 1 1
./index6_wolfe 168 2 2
./index6_wolfe 168 3 4
./index6_wolfe 168 5 28
./index6_wolfe witness 3 5 24 41 42 53
```

All four exact category sums and one HIGH record must agree with the archived transcript. No unknown or unresolved case is discarded. This is a finite computer-assisted theorem, not a closed-form all-k classification. The source pin is the exact executed blob. The uniqueness extension needs independent review before promotion as a new verified companion. The original index-six mathematical claim now has A and complete B evidence. No original verified-count increment: direct source wording and collective priority gate are still outstanding.

# Exact first total admitting convexity index six: 168

**Status:** complete computer-assisted author candidate, independent A/B review and external-priority assessment pending. Original question: V. A. Shlyk, [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), Sec. 4 (printed p. 14), asks for the least n with C_6(n) nonempty, suggesting slightly above 160. We answer 168 and exclude every finite index >=6 at smaller n.

## 1. Statement and witness

The integer partition polytope P_n is the convex hull of all nonnegative integer vectors x with sum_j j x_j=n. The convexity index of a nonvertex x is the least number of distinct other partitions in a positive convex representation of x.

**Theorem.** C_6(168) is nonempty, and C_k(n) is empty for every k>=6 and n<=167.

Take w=(3,5,24,41,42,53) and x=(1,1,1,1,1,1). The six rows are distinct other partitions of 168 on this support. The positive integer coefficients sum to 105, and their weighted vector sum is (105,105,105,105,105,105).

| coefficient | multiplicity vector |
|---:|---|
| 23 | (3,0,0,0,0,3) |
| 1 | (1,33,0,0,0,0) |
| 15 | (0,0,7,0,0,0) |
| 35 | (1,0,0,3,1,0) |
| 13 | (0,0,0,0,4,0) |
| 18 | (0,4,0,0,1,2) |

Thus the index is at most six. Section 5 excludes smaller representations exactly.

## 2. Completeness of lower-bound search

Write a partition in its positive support as increasing distinct sizes w_i and multiplicities x_i>=1, total n=w dot x. Nonnegativity forces all convex summands to use only that support. All allowable alternative vectors belong to the finite fiber Y(w,x)={y in Z^s_{>=0}: w dot y=n, y!=x}. Its affine dimension is at most s-1, so Caratheodory implies finite index <=s.

**Unique bounded submultiset sums.** If distinct u,v with 0<=u_i,v_i<=x_i have w dot u=w dot v, then x+(u-v) and x-(u-v) are distinct nonnegative alternative partitions with midpoint x. Every index >=3 therefore has distinct submultiset sums, and prod_i(x_i+1)<=n+1. For n<=167 and index >=6, this leaves support sizes 6 or 7. Call a partition satisfying this necessary property collision-free.

Suppose n<=167 is the least total of any partition with index >=6. Its support has gcd 1, since division of all weights by their gcd preserves the whole supported fiber and hence index at a smaller total. Every coordinate-deletion subpartition is a vertex: if its index were finite r<=5, adding back the deleted fixed multiplicity produces a representation of x with at most five points; if r>=6, it contradicts minimality of n. Also every coordinate has both an increasing and a decreasing alternative in the fiber. Otherwise every point in a positive representation must hold that coordinate fixed, and deleting it gives a nonvertex subpartition, a contradiction.

Thus enumerate all collision-free partitions of n<=167 with s>=6; reject gcd>1, a one-sided coordinate, or a nonvertex coordinate deletion; and for each remaining point prove vertexhood or exhibit a representation of at most five points. This does not claim every rejected individual partition has index <=5 without the minimal-counterexample argument.

The companion C++ recursion lists w in increasing order and m=x_i>=1, storing bounded submultiset sums as bitset B. Appending a size a of multiplicity m takes the disjoint union of B+ja for j=0,...,m. Any collision permits breaking the m-loop since it persists at larger multiplicity. The exact support-count limit, product bound and lower bound on weight of the still-required distinct sizes are the only enumeration cuts. All sums are <=167 so the 256-bit storage loses no relevant bit. Exactly 3,805,652 partitions are enumerated, 3,792,413 with support 6 and 13,239 with support 7.

## 3. Exact vertex classification

For supported fiber Y, vertexhood is equivalent to infeasibility of Y lambda=x, lambda>=0, where columns are distinct alternative multiplicity vectors. Applying the positive linear functional w automatically forces sum lambda=1. Phase-I simplex adds identity columns with unit cost and original columns with zero cost. The initial basis is identity with RHS x. Minimum artificial cost zero gives an explicit convex representation, positive optimum gives vertexhood.

All calculations use exact integers: if B is the square basis, store B^{-1}=A/D, D>0. For entering column v set d=A v and b=A x. Artificial-cost dual numerator is the sum of those rows of A whose basic variable is artificial. Maximal positive improvement is chosen; lack of any improvement certifies optimality. The leaving row minimizes b_i/d_i among d_i>0, with exact lexicographic perturbation of RHS (compare normalized inverse rows on ties). This is ordinary lexicographic simplex: perturbed feasible bases have strictly decreasing objective for a strictly improving entering variable, so no cycling occurs. If q=d_l, the new denominator is q; row l is unchanged and each other numerator row becomes (q A_i-d_i A_l)/D. All divisions are exact (the adjugate formula), and wide intermediate products, checked narrowing and exact division assertions are used. Successful final representations are checked by integer vector equality in the replay source.

A small fiber is explicitly enumerated by bounded counts on the last s-1 sizes and divisibility at the first. Peeling any coordinate with alternatives only weakly on one side of x preserves all possible convex representations. For large fibers, the exact pricing oracle avoids storing them: DP keeps the two distinct largest dual scores for every prefix of sizes and weighted total from 0 to n. Split solutions into those with zero copies of the latest size, and those with at least one, in bijection with solutions at total reduced by that size. The two best of each disjoint class suffice for the global two best; discard x if it is first. Packed keys use 8 bits per coordinate; no coordinate exceeds 186. Exact reduced-cost pricing, not floating point.

Subpartition vertex tests are memoized. Deleting a fixed coordinate preserves collision-freeness. For one or two supported sizes a collision-free partition is a vertex: in the two-size case the integer fiber is an interval in the one-dimensional primitive integer kernel, so a nonvertex admits a symmetric pair of distinct nearest points and a bounded-submultiset collision. With larger support, a one-sided coordinate reduces exactly to its deletion, and a nonvertex deletion implies nonvertexhood by translation. Remaining cases use phase I. One-sided-coordinate tests use unbounded coin reachability: binary doubling bitset shifts give all nonnegative integer multiples of each size, including all totals up to n. An increase is possible exactly when n-(x_i+1)w_i is reachable; a decrease is possible exactly when n-t w_i is reachable without size i for some 0<=t<x_i.

For surviving minimum-counterexample candidates a feasible phase-I basis with <=5 positive variables finishes exclusion. If it has more, a fast exact meet-in-the-middle step searches positive integer coefficient patterns
(1,1,1), (1,1,1,1), (1,1,1,2), (1,1,1,1,1), (1,1,1,1,2), (1,1,2,2), (1,1,1,3), (1,1,1,2,2), (1,1,1,1,3).
For each q it tests sum q_i y_i=(sum q_i)x using exact base-4096 packed multiplicity vectors, a hash set of pair sums, and complementary sums. Every digit of any sum here is <=7n<2048, hence no carries. Successful integer equality provides a positive convex representation using at most five distinct alternative points (repetition harmless). Failure does not certify anything; the code falls back to the exact circuit test described next. In the complete n<=167 run no candidate needed fallback.

## 4. Lower-bound run

Actual completed search by minimum supported weight:

| minimum part range | exact enumeration count |
|---|---:|
| 1 | 976508 |
| 2 | 781360 |
| 3 | 551603 |
| 4 | 438377 |
| 5 | 300894 |
| 6 | 234069 |
| 7 | 158224 |
| 8 | 120844 |
| 9–11 | 175018 |
| 12–15 | 60335 |
| 16–27 | 8420 |
| **total** | **3805652** |

All ranges finished with COMPLETE, none with FOUND. 2,639,521 were rejected by gcd or one-sided-coordinate filters, 280,156 by a nonvertex deletion, and 885,975 survived and were solved. 27,329 of the latter were excluded by the exact short-coefficient search after a longer phase-I representation; none needed the general positive-circuit fallback. Aggregate exact phase-I calls including recursive subpartition tests: 1,692,033; exact pivots: 17,055,218. An independent counting-only recursion gave the same total and count in every range. These are execution data, not a complexity estimate.

## 5. Exact witness exclusion of <=5 summands

For w=(3,5,24,41,42,53), x=(1,...,1), all coordinate deletions are vertices. Independently enumerate their finite fibers and the following integer separating costs c: the minimum of c dot (1-y) over all alternative points y is positive.

| deleted size | number of alternatives | c on remaining ordered sizes | minimum gap |
|---:|---:|---|---:|
| 3 | 13 | (-3,0,-11,-4,0) | 3 |
| 5 | 14 | (-1,0,0,0,0) | 2 |
| 24 | 61 | (-23,-11,0,6,31) | 41 |
| 41 | 58 | (-15,-25,-14,2,0) | 53 |
| 42 | 63 | (-30,-50,6,0,85) | 41 |
| 53 | 51 | (-3,-5,0,-5,6) | 12 |

Any positive representation of x must contain both an increase and a decrease in each of the six coordinates: if all summands held one coordinate fixed, the corresponding deletion would be a nonvertex. The full alternative fiber has 234 points.

A shortest positive representation corresponds to a positive linear dependence of difference columns y-x. All proper subsets are linearly independent: a nonzero dependence not proportional to the positive coefficient vector could be added/subtracted until one coefficient vanishes, contradicting minimality. It suffices to enumerate minimal positive circuits of size <=5. Dropping the last coordinate is lossless because w dot (y-x)=0 and its last weight is nonzero. The source uses augmented fraction-free Bareiss elimination, with identity rows recording the linear combination. Upon reaching a dependent set, geometric coordinates vanish; all recorded coefficients being nonzero with the same sign is exactly the positive-circuit criterion. A dependent set not meeting this criterion cannot extend to a minimal positive circuit.

The search prunes by the necessary 12 sign bits (increase/decrease for each coordinate). A finite subset DP gives the minimum number of sign masks needed to cover missing bits, ignoring the remaining-column restriction, hence a safe lower bound. If some sign is missing, choose a missing sign with fewest available columns; branch over the first chosen column carrying that sign in the remaining order, and discard only earlier columns carrying that sign. This partitions every possible sign-covering subset without loss; when no sign is missing use ordinary increasing-order subset enumeration. Independence is tested exactly, so no floating-point tolerance or heuristic truncation occurs. Exhaustion visited **24,367,304** nodes and found no positive circuit of size at most five. The displayed six-point representation therefore proves index exactly six.

## 6. Reproduction

The self-contained [C++17 exact search](../sims/index6_exact_agent34.cpp) uses GCC/Clang integer extension __int128, no external optimizer or solver. Build with assertions enabled:

    g++ -O3 -std=c++17 index6_exact_agent34.cpp -o index6_exact
    ./index6_exact witness 3 5 24 41 42 53

Expected: FOUND 168 index 6 fiber 234; witness index 6 exact circuit nodes 24367304. For the lower bound run:

    ./index6_exact 167 1 0 1
    ./index6_exact 167 2 0 2
    ./index6_exact 167 3 0 3
    ./index6_exact 167 4 0 4
    ./index6_exact 167 5 0 5
    ./index6_exact 167 6 0 6
    ./index6_exact 167 7 0 7
    ./index6_exact 167 8 0 8
    ./index6_exact 167 9 0 11
    ./index6_exact 167 12 0 15
    ./index6_exact 167 16 0 27

Arguments are upper total, lower minimum supported weight, lower total, upper minimum supported weight. The optional fifth and sixth arguments are a private local state-file path and chunk duration; omit both for an uninterrupted fresh run. Never reuse a state file with different search arguments. The actual discovery run used the same algorithm with private time-chunk checkpoints, each resuming from the last examined enumeration ordinal and exact memo table. The deposited source removes an unused pricing routine, adds assertions checking feasible bases, and disables pausing when no state filename is supplied. The deposited byte-identical source was compiled and the witness replayed. Lower-bound completion data and per-range accounting are in [search summary](index-six-search-summary-agent34.txt). Independent review should run fresh lower-bound searches rather than trust checkpoint files.

## 7. Scope

This resolves the least-total question as stated, subject to independent review of the exhaustive proof. It is not a classification of all index-six partitions at 168, nor a formula for the least total at arbitrary index. Earlier witnesses at totals 187 and 172 are not minimal. No verified original-solution count increment is made here.

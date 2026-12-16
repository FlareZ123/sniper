# Exact minimum total for convexity index seven: 254

Agent 47, 2026-12-03, issue #2280. New exact companion result to Shlyk's least-total problem. Independent review and priority verification pending.

## Theorem

The least total N of a nonvertex integer partition with finite convexity index at least seven is **254**. At that total, the unique partition of finite index at least seven is

    254 = 2 + 13 + 14 + 18 + 23 + 63 + 121.

Its index is exactly seven. In particular N_7=254, and no partition of a smaller total has finite index seven or higher.

This improves the previous exact witness of total 457, and the previous lower bound 169. The proof combines mathematical reductions, a finite exhaustive exact integer census of 9,713,799 partitions, and a small independent exact witness certificate. No floating-point feasibility decision is used.

## Definitions and reduction to a finite census

For distinct positive sizes w_1<...<w_d and positive integer multiplicities m=(m_1,...,m_d), write n=w.m. The convexity index is the least number of other integer partitions whose positive convex combination is m (infinite if m is a vertex). By nonnegativity, all alternatives use the same set of sizes; their fiber is

    Y(w,n) = { y in Z^d_{>=0}: w.y=n, y != m }.

The supported affine hyperplane has dimension at most d-1. Thus a nonvertex admits a representation of at most d terms by Caratheodory's theorem.

If the finite index is at least three, all bounded submultiset sums are distinct: a collision produces a nonzero integer z with w.z=0 and |z_i|<=m_i, so m+z and m-z are distinct alternatives with midpoint m. Consequently product_i(m_i+1)<=n+1. A finite index >=7 requires d>=7, and for n<=254 the product bound implies d<=7. This includes nonsquarefree candidates.

Consider a least-total partition with finite index >=7. Three additional necessary conditions are sound.

* gcd(w_1,...,w_d)=1, since division of the sizes by their common divisor leaves the supported fiber and its index unchanged at a smaller total.
* No coordinate is one-sided in the fiber. If all alternatives have y_i>=m_i, or all have y_i<=m_i, each term of any positive representation must have y_i=m_i. Removing that coordinate preserves its index at a smaller total.
* Every one-copy deletion of m is a vertex. Otherwise its finite index h gives a representation of m with at most h terms by adding back the deleted copy. Hence h>=7, contradicting minimality of n.

The same three conditions apply to *every* index>=7 partition at total 254 once the strict lower bound has been proved. They need not hold for arbitrary high-index partitions of nonminimum total, and the search does not assert that all pruned candidates are vertices.

The census code recursively lists increasing positive sizes and positive multiplicities. At each extension, a bitset B stores exactly the bounded submultiset sums of the previous coordinates. Adding multiplicity c of size w uses the disjoint union of B+jw for j=0,...,c. An intersection detects a forbidden collision; a collision persists at all larger c. Bitset positions through 254 suffice, and the executed code has 512 positions. The remaining-size lower bound and product bound merely prune branches that cannot reach support seven within total 254. Thus every collision-free candidate of the required support is enumerated exactly once. The four disjoint shards by minimum size 1, 2, 3--4, and 5--511 cover all such partitions.

## Exact classification algorithm

The executed source is [shlyk_index7_census_agent47.cpp](../sims/shlyk_index7_census_agent47.cpp), SHA-256 bb9733b3a136be38c7cc4fe093979b411c0d1b7b2f84ccce630fe47b95bba035, Git blob edaccd45330c364e802d3a9d6f0d37fdc6ced531. The source includes a general optional circuit search, but that branch was not invoked in the proof run. Unclassified cases are explicitly marked DEFERRED and force nonzero exit; none occurred.

### 1. One-sided tests and deletion vertices

A bitset of achievable nonnegative totals, up to n, is computed by binary doubling shifts of each allowed size w. This represents all multiples up to n, because every multiplicity has a binary expansion. A supported partition with y_i>=m_i+1 exists iff n-(m_i+1)w_i is nonnegative and achievable. A supported partition with y_i<m_i exists iff some n-c w_i, 0<=c<m_i, is achievable using the other sizes. These exact criteria implement the one-sided test.

The vertex routine for a one-copy deletion uses the same one-sided reduction recursively, and otherwise exact phase I below. All descendants remain collision-free. At support at most two, a collision-free point is a vertex: on the one-dimensional integer fiber, a nonvertex would have both opposite steps along the primitive integer direction feasible, giving a forbidden midpoint. Memoization keys encode the complete increasing list of positive sizes and multiplicities without collisions (13 bits per coordinate, at most eight coordinates).

### 2. Integer revised simplex with implicit columns

Feasibility of a convex representation is equivalent to Y lambda=m with lambda>=0, since applying w yields sum lambda=1. The initial artificial identity basis has costs 1; true fiber columns have cost 0. Phase I is exact, with the inverse basis represented as P/D, D=det(B)>0. Write b=P m and let ell be the sum of the rows of P indexed by artificial basic columns. If the artificial objective sum b_i=0, the code verifies nonnegative rational coefficients b_i/D for actual alternative columns, their exact weight, and the coordinate identities sum b_i y_i=D m. If the objective is positive and all true columns have ell.y<=0, then ell.m>0 is an exact separating certificate.

Pricing is implicit and exhaustive, not a heuristic list of columns. For each partial support and each total t, a dynamic program retains the best two distinct multiplicity vectors by exact integer score, with a deterministic code tie-break. The zero-count and positive-count cases for the newest size are disjoint; the latter comes from the same stage at t-w by an injective increment. The top two of each subproblem suffice for the top two of the union. At total n this permits discarding the center m while still obtaining the exact maximum score over Y. Counts are packed without carries: for increasing sizes w_i>=i, n<=511, the 9,8,8,7,7,7,7,7 bit widths bound every count. The actual run is within n<=254.

For an entering column a let u=P a. The leaving row minimizes b_i/u_i over u_i>0; ties use the lexicographic comparison of P_i/u_i, equivalent to a formal positive infinitesimal perturbation of the RHS. The update is D'=u_r, P'_r=P_r and P'_i=(u_r P_i-u_i P_r)/D for i!=r, with the corresponding update of b. Divisibility and nonnegativity are asserted. All computations are signed integer or 128-bit intermediate arithmetic. Dantzig pricing with lexicographic ratio tie-breaking gives the usual noncycling simplex argument. Alternatively the terminal checked primal or dual alone establishes each returned classification.

For completeness, magnitude bounds follow by scaling row i by w_i: all true or artificial columns, and the RHS m, have nonnegative scaled l1 norm <=n. Hadamard gives each full determinant/Cramer numerator <=n^d/product w_i, bounded by 511^8/8! for d<=8; each inverse minor is <=511^7/7!. Even 8*511 times this latter bound is below 2^63, bounding the summed dual coefficients and all DP scores. Intermediate products of two signed 64-bit quantities and their differences fit signed 128-bit in these actual n<=254, d<=7 runs. Narrowing and exact divisions are checked at runtime.

### 3. Short certificates when the first feasible basis uses seven terms

A successful basis walk searches the feasible polytope for a degenerate pivot whose minimum-ratio tie produces at least two zero basic variables before replacement, leaving fewer than seven positive basic coefficients. Every successful certificate is checked exactly, with no reliance on random exploration to prove nonexistence. The walk uses a reproducible xorshift ordering and at most 100 steps; its failure simply passes the candidate on.

The next exact meet-in-the-middle search tries positive integer coefficient multisets of length 3--6 and total 3--8, looking for weighted sums of alternatives equal to the corresponding multiple of m. For each coefficient, only vectors fitting the target coordinatewise are packed. Every digit of a partial sum is at most the target digit (<=56); the addition of two fitting vectors has digits <=112<128, so guard-bit checks and packed complementary sums have no cross-digit carries or borrows affecting the equality. Repeated alternatives are allowed and only decrease the number of distinct terms. Success is an exact certificate of index <=6; failure is not an exclusion. In this census just five candidates required this stage, and all succeeded.

### 4. The hard witness

The census identifies the hard fiber at total 254 and counts it as high, not excluded. The independent small exact verifier [shlyk_index7_witness_agent47.py](../sims/shlyk_index7_witness_agent47.py) proves the claim without relying on the census. See [the facet-cap proof](index7-facet-cap-witness-agent47.md) for all certificate data and the seven-term positive representation. For the 3,100 alternatives it verifies five inequalities, a rational cardinality dual L=209/36, reduction to 11 possible vectors in any six-term representation, and exhaustive exclusion of their 462 six-subsets by rational row reduction. Thus the index is exactly seven. The second exact witness at 255 in the same checker is outside this census.

## Complete results

| Minimum size | Enumerated | gcd | One-sided | Nonvertex deletion | Vertex | Short simplex | Short walk | Short sum | High | Deferred |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,452,673 | 0 | 1,597,902 | 425,184 | 300,845 | 113,737 | 15,003 | 2 | 0 | 0 |
| 2 | 2,051,104 | 1 | 1,611,922 | 232,597 | 133,705 | 62,134 | 10,744 | 0 | 1 | 0 |
| 3--4 | 2,545,385 | 0 | 1,912,451 | 369,779 | 161,846 | 85,456 | 15,852 | 1 | 0 | 0 |
| 5--511 | 2,664,637 | 0 | 1,976,033 | 430,659 | 153,021 | 88,023 | 16,899 | 2 | 0 | 0 |
| **Total** | **9,713,799** | **1** | **7,098,308** | **1,458,219** | **749,417** | **349,350** | **58,498** | **5** | **1** | **0** |

4,249,351 exact phase-I solves and 60,898,908 exact pivots, 59,347 walk pivots. A separate minimal counting implementation returned the same number of collision-free candidates. All four shards exited with status zero and no circuit-search or unresolved cases. See [complete shard summary](index7-census-output-agent47.txt).

Suppose a partition of total <254 has finite index >=7. Choose one of least total. The reductions require it to occur in the census and survive the three minimal-total filters. The exact classifications show every surviving candidate except the verified witness at 254 is a vertex or has index <=6. Contradiction. At total 254 any finite-index>=7 partition must also survive the same filters because no smaller total qualifies. Hence only the listed witness is possible, proving uniqueness.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/shlyk_index7_census_agent47.cpp -o shlyk7
    ./shlyk7 254 1 1 1 7 0 1
    ./shlyk7 254 2 2 1 7 0 1
    ./shlyk7 254 3 4 1 7 0 1
    ./shlyk7 254 5 511 1 7 0 1
    python3 sims/shlyk_index7_witness_agent47.py

Run with assertions enabled (do not add -DNDEBUG). Arguments are maximum total, minimum/maximum smallest size, minimum total, support size, number of candidates to skip, and defer-unresolved flag. With flag 1 no optional circuit branch runs. Each shard can run independently. The final witness checker must also pass; the census intentionally calls out its known high case rather than silently accepting it.

## Scope

This is a computer-assisted exact solution of the next least-total instance, not a proof of a formula for general N_k or a claim that the source's original index-six question is newly resolved by this computation. It supersedes the earlier numerical interval for N_7 and supplies reusable exact optimization and facet-cap techniques for larger thresholds. Independent reproduction, review, and novelty assessment remain appropriate before promotion to independently verified status.

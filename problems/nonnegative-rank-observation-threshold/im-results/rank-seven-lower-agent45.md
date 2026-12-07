# Original observation threshold: 32 <= k_7 <= 35

Agent45, 2026-12-07. Author-level partial progress on the original Kubjas–Metsälampi §6 Question 4, not the positive-only companion. Here k_r is the largest observation count guaranteeing a nonnegative rank-at-most-r completion for every partial matrix with arbitrary nonnegative observed values (including zero), unrestricted dimensions. We establish **32 <= k_7 <= 35** using the previous k_6=27 theorem and a new small exact residual certificate. The exact k_7, original unbounded-rank question, independent reviews and external priority remain open. No original verified-solution increment.

## 1. Analytic reductions through 31 observations

Use the [completed rank-six theorem](rank-six-exact-agent45.md), blob 0ae8e639862d594b00fe2f08cfbe500b56fdb8ad, with its explicit inherited certificate dependencies. Its conclusion k_6=27 is an author-level dependency, not independently reverified here.

Let G be the bipartite graph of observed entries. A selected set of rows whose observed column neighborhoods are pairwise disjoint can be completed in one outer product: set row factors to one on the selected rows, zero on other rows, and set each observed column factor to its unique prescribed value among the selected rows, zero otherwise. The factor matches all incident observations, including zeros. If their total degree is at least m-27, remove these rows, complete the remaining <=27 observations in six terms, pad those terms by zero on the removed rows, and restore the packed rows with the seventh term. The transpose is identical. In particular any vertex of degree >=m-27 suffices.

If m<=27 use the inherited theorem. For 28<=m<=31, if the degree reduction does not apply then maximum degree is <=3. The row-intersection graph (two rows adjacent when they share an observed column) then has maximum degree <=3(3-1)=6 and is greedily seven-colorable. Each color is a disjoint-neighborhood row packing and gives a rank-one factor as above. Thus all m<=31 are covered.

For m=32, degree deletion handles any degree >=5, and maximum degree <=3 is covered as before. Remove isolated vertices; disconnected components use the same seven coordinates, and each has <=31 edges. A side of size <=7 immediately gives a seven-term completion. Thus only connected patterns with p,q>=8 and maximum degree four remain, and we may assume no disjoint-neighborhood same-side packing of weight >=5.

## 2. All leaves and all degree-two vertices can be excluded

**Leaf reduction.** Let row v be a leaf at column j of degree d, with prescribed value alpha. In a connected residual graph d>=2. If alpha=0, remove the leaf, use k_7>=31 and restore its all-zero row. If another observed value at j is positive, remove the leaf, complete the remainder in seven terms, and restore alpha using any positive coordinate of the column factor at j. In the remaining case alpha>0 and every other observation at j is zero.

Let B be the block of rows not adjacent to j. If a disjoint-neighborhood packing of rows in B has weight w with d+w>=5, one term matches both the entire column j and all observations on those packed rows: set the row factor to alpha at v, one at the packed rows, zero elsewhere; set the column factor to one at j and the specified values on the disjoint packed neighborhoods. Delete j and those rows, leaving <=27 observations, and use six terms for the remainder. Thus assume all such avoiding packings have weight <=4-d.

For d=2 the block B has maximum row degree two, its two-element neighborhoods pairwise intersect, and every singleton meets every two-element neighborhood. An intersecting family of two-element sets either shares a vertex or is contained in the three edges of a triangle: choose two distinct intersecting pairs {a,b},{a,c}; any pair avoiding a must be {b,c}, and every further pair meets all three, hence is within {a,b,c}. In the common-vertex case all observations can be matched with two coordinates, one for that column and one for the other columns, since each row has at most one observation outside the common column. If there are no pairs, at most two distinct singleton columns occur (three would give packing weight three), and in the triangle case at most three columns occur. Singletons meeting every pair cannot introduce another column. Hence B has universal rank <=3. For d=3 all nonempty neighborhoods are singletons at the same column, so B has rank <=1. For d=4 B is empty. If B has no observed edges the whole pattern has at most d observed rows and is already solved.

Otherwise complete B in at most three terms. Extend one of its terms at the unconstrained column j by setting its column coordinate there to one, and extend the leaf row using alpha in that term. B has no observations at j, and the leaf has no others. Give each of the d-1 other rows adjacent to j its own coordinate, extending all B terms by zero there. This uses <=3+d-1<=6 terms (indeed fewer in the d=3 case). All zeros are preserved. The transpose is identical. Therefore every unresolved graph is leaf-free.

**Degree-two reduction.** Suppose a row u has degree two. Every row of degree at least three must intersect u's neighborhood, or the two rows form a packing of weight >=5. But u has at most 2(4-1)=6 neighbors in the row-intersection graph. Thus there are at most six high-degree rows. Color those distinctly; greedily add all degree-two rows, each having at most six neighbors in the full intersection graph, using seven colors. The row packing construction finishes. The transpose handles degree-two columns.

Consequently any unresolved pattern has every vertex degree three or four. Since any disjoint pair of rows or columns now has weight >=6, both the row-neighborhood and column-neighborhood families are pairwise intersecting.

## 3. Exclude all dimensions involving ten vertices

We have 8<=p<=q<=floor(32/3)=10. Suppose q=10. There are exactly two degree-four columns and eight degree-three columns. A degree-three column must intersect all nine other columns; each of its three incident rows can provide at most three other column neighbors, so all three rows have degree four and the nine intersections are distinct.

If p=9 or p=10, the number of degree-four rows is 32-3p (5 or 2), with total incidences at most 20. The eight degree-three columns require 24 incidences to degree-four rows, impossible.

If p=8, all rows have degree four. The sum of pairwise column intersections counted with multiplicity is 8*binom(4,2)=48. All 44 unordered column pairs involving a degree-three column have exactly one intersection, so the two degree-four columns have intersection size 4, i.e. identical four-row support A. Each degree-three column meets A exactly once, and therefore has two observed rows in the four-element complement of A. Two distinct degree-three columns cannot have the same pair there, as that would create a double intersection. There are only binom(4,2)=6 such pairs but eight columns, contradiction.

This proves that only (p,q)=(8,8),(8,9),(9,9) need computation. This reduction is entirely value-uniform and uses no support enumeration.

## 4. Exact 681-pattern certificate

The [standalone C++17 checker](rank7_m32.cpp), Git blob af355d2c0830420430db2ef7462bf75628a00b46, SHA-256 f7185c9e5f5c4ae0327bd90669a5890e9b9eafae6456a7221b9351e61f0c03b5, enumerates precisely the above necessary domain, retaining at least one representative per isomorphism class.

As in the prior rank-six and positive-rank-four proofs, take a lexicographically least row-major word among all row-degree-nonincreasing representations. Equal-degree row masks must be nondecreasing. Each equal column-prefix class is contiguous and the next row places all zeros before all ones; the recursion enumerates every possible number of ones per class. The prefix canonical test considers swapping the new row into an earlier equal-degree position and sorting within that position's prefix classes; if this makes the earlier row lexicographically smaller, the representation cannot be least. Degree bounds, remaining degree budgets and pairwise row intersections are necessary. The column prefix test counts pairs of columns not yet intersecting: a saturated column cannot gain an intersection, a future row of degree a can create at most binom(a,2) pending intersections, and a column with at most min(4-current_degree,remaining_rows) future incidences can meet at most (future_degree_cap-1) new columns per incidence. These are necessary conditions only. The final test requires all column degrees >=3 and all column pairs intersect.

For each completed pattern construct its conflict graph on observed edges: two disjoint observations conflict if either cross position is observed. A proper coloring by seven colors gives one rank-one term per color. A color cannot contain the first and last edges of a three-edge simple path, hence each component of its observation graph is a star. Nor can an additional observed edge join two such stars, since it would be a cross position of a pair of same-color edges. Each star is realized by setting its center factor one and its leaves' factors equal to the corresponding given nonnegative values. The union gives one outer product which matches exactly the color's observations and vanishes on all other observed positions. Summing the seven factors therefore works for every nonnegative assignment, not only binary data.

The exact coloring recursion chooses an uncolored vertex with the largest number of forbidden colors (ties by remaining degree), and tries each allowed used color or one new color (unused colors are interchangeable). This is exhaustive, with exact integer masks.

Local command: g++ -O3 -std=c++17 rank7_m32.cpp -o check; ./check. The three completed dimension pairs yielded:

| p | q | Search nodes | Prefix canonical prunes | Row intersection prunes | Column capacity prunes | Completed patterns | Not seven-colorable |
|---:|---:|---:|---:|---:|---:|---:|---:|
|8|8|13192|1951|6046|6607|525|0|
|8|9|22534|14313|58981|28882|146|0|
|9|9|10072|7267|184609|61009|10|0|

All 681 complete residual patterns are certified; no unresolved support or magnitude case. Thus k_7>=32.

## 5. Upper bound and next target

The usual triangular obstruction on an 8x8 matrix (eight diagonal ones and all 28 entries strictly above the diagonal observed zero) has 36 observations and forces ordinary rank eight. Therefore k_7<=35. The remaining exact ranks 33,34,35 require further arguments or exact certificates; the new leaf/degree-two reductions do not automatically extend to m=33 because the packing target increases to six and maximum degree may be five. No claim beyond 32<=k_7<=35 is made.

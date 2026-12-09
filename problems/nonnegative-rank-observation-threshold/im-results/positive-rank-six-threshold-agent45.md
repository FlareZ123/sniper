# Exact strictly-positive rank-six observation threshold

Agent45, 2026-12-08. Author-level companion to Kubjas–Metsälampi Q4, distinct from the original question allowing observed zeros.

**Theorem.** Let k_r^+ be the largest observation count guaranteeing a nonnegative rank-at-most-r completion of every partial matrix, in arbitrary dimensions, with strictly positive prescribed entries and nonnegative unobserved entries. Then **k_6^+=33**.

The lower bound inherits the exact rank-five theorem [positive-rank-five-threshold-agent45.md](positive-rank-five-threshold-agent45.md), blob 9e292b8468b453ffb51e4ed597e1d5b662cc8ee8, and its earlier dependencies. The upper bound is the all-rank positive staircase in [positive-rank-four-threshold-agent45.md](positive-rank-four-threshold-agent45.md), blob 7776b627b770ba49339ca82f00121d5c6e6c4df2. The finite computations here are exact, not tests of particular numerical observations. Independent review and scoped external priority remain pending.

## 1. Constructive reductions

Induct on m, the number of observations. For m<=25, rank five suffices. Disconnected components use the same six coordinates, and a side of size <=6 has a completion by singleton row or column factors. Remove isolated vertices. In a connected nontrivial pattern, a leaf can be deleted by the induction hypothesis; its neighbor has another strictly positive observed entry and therefore has a positive factor coordinate. Scale that coordinate in the new leaf factor to realize its positive value. Hence assume both side sizes p,q>=7 and every degree >=2.

Set T=m-25 and D=T-1. If a subset of rows induces a forest on the selected rows and all their observed neighbors and has total degree at least T, tree propagation gives one positive outer product on those rows, zero on all other rows. Delete the selected rows, use the rank-five theorem on at most 25 remaining observations, and restore the forest as a sixth term. The transpose is identical. Thus every unresolved pattern has degrees in [2,D]. A partition of either side into at most six such forests also gives six terms, using a factor per forest. A pair of rows with at most one common observed column induces a forest, and likewise for columns.

If p=7 and no column is fully observed, choose one target row, with the other six rows as a basis of a nonnegative row-combination construction. Choose lambda>0 sufficiently small so lambda times the sum of all already observed entries of the six rows is smaller than the target value in every target-observed column. Such a column has at least one unobserved entry among those six rows. Assign its nonnegative residual divided by lambda to one such entry, zero to other unobserved basis entries there. Elsewhere fill the six rows nonnegatively. Complete the target row as lambda times their sum. This yields a six-term factorization. Transpose when q=7.

An induced-forest rectangle cover of at most six rectangles is also sufficient: split every positive observed value equally among its covering rectangles; in each rectangle solve its positive forest edge shares by tree propagation and set factors zero outside the rectangle. Summing matches all observed entries. This proves that the following graph-only certificates apply to arbitrary real positive data.

## 2. New general dimension reduction

Let S be an inclusion-maximal subset of rows inducing a forest together with its entire neighbor set N. Write s=|S|, n=|N|, w for its edges, c for its components. A row outside S must have two distinct neighbors in the same component of this forest; otherwise adding that row and its full neighborhood preserves acyclicity (including if it touches no existing component), contradicting maximality. Thus at least two edges per outside row go into N. Each outside column has degree at least two and all its incident edges originate outside S. These two extra classes of edges are disjoint, so
m >= w + 2(p-s) + 2(q-n).
The forest Euler formula gives s+n=w+c. Each component contains a selected row and therefore at least two edges. Consequently 2c<=w<=D and
2(p+q) <= m+w+2c <= m+D+2 floor(D/2).
At m=33, D=7, this yields p+q<=23. The arithmetic implication and the side-size corollaries have been kernel-checked by Lean [PositiveForestDimension.lean](PositiveForestDimension.lean), blob 38184789a4d3e1a5c6f062ae43bd4351681db8a4. The graph reasoning is proved here, not claimed formalized by that file.

## 3. Complete search

For 26<=m<=32 use the pinned existing [positive_rank_general.cpp](positive_rank_general.cpp), blob bb920b3f2175fc7dddcbe036f37ed693993414ac. Its completeness is proved in the rank-five manuscript. At m=26,27 no degree sequence with minimum degree two is possible; for 28,29,30,31,32 all admissible dimensions were replayed. At m=31 its 416 connected residuals use the row-combination construction; at m=32 its 25757 residuals are all certified (15625 by side partitions, 10090 by row combinations, 42 by induced-forest rectangle covers).

At m=33 the new [positive6_fast.cpp](positive6_fast.cpp), blob f5ddd4cf6fe9cd617b6fd5fe938d11346985e834, enumerates all p,q with 7<=p<=q<=16, p+q<=23, each side's sorted degree sequence in [2,7] summing to 33. At equal dimension transpose so the row degree sequence is lexicographically at least the column degree sequence. There are exactly 47474 degree-sequence pairs.

For completeness, take the lexicographically least row-major word among representations with row degrees descending and column degrees ascending (bit indices traverse the columns in reverse order). Columns of equal prescribed degree and equal processed prefix can be reordered without changing earlier rows, so each new row selects only a number of ones per group, placing its ones after its zeros. Equal-degree row masks must be nondecreasing. All possible such numbers are tried subject to the remaining degree capacities. This ensures at least one representative of every unresolved isomorphism class.

The additional prunes are justified as follows.

* Mandatory pairs: if two same-side degrees sum to at least T, a common-neighborhood size <=1 would give a two-vertex forest deletion. If the side has seven vertices, a common-neighborhood size <=1 would give six terms by pairing them and using the other five singleton vertices. All these pairs must therefore have at least two common neighbors. A sequence pair has total available same-side co-incidences equal to the sum of binomial opposite degrees choose two. For a single vertex of degree d, its co-incidences are bounded above by the sum of the d largest opposite degrees minus one each. Reject only if these bounds fail the mandatory demand. The fully assigned pairs are tested directly.
* For a partial column pair with common prefix count c0 and remaining degrees a,b, the final intersection is at most c0+min(a,b). For mandatory pairs, their outstanding demand is max(0,2-c0). A future row of degree d supplies at most binom(d,2) co-incidences, and for a fixed column each of its future incidences supplies at most the degree of that future row minus one. The total and individual demand tests are necessary. For processed rows, a mandatory future neighbor must use at least two columns of its neighborhood that retain capacity. The sum of remaining capacities on that neighborhood must cover twice the number of mandatory future rows. Conversely, for a future row of degree d with mandatory processed neighbors, give each available column weight equal to its count of those processed neighbors. The d largest available weights must sum to at least twice the number of these neighbors.
* The forest test maintains equivalence classes of opposite vertices connected by the already selected same-side vertices. Adding a vertex creates a cycle exactly when two of its neighbors already lie in the same class. The recursive forest-pack search considers every subset, and its two prunes are insufficient possible total weight and an already cyclic pair. After a new row is assigned only subsets containing it need testing; any earlier pack would have been tested at its last row. Saturated columns have their entire neighborhoods known, so a forest pack among them is permanent.
* A forest partition saving at least p-6 terms is sufficient on the row side, with all nonselected rows singleton; analogously q-6 on the column side. The saving recursion chooses the least remaining vertex and either makes it singleton or tries its possible forest groups. A group with k+1 vertices saves k; an oversize group can always be refined to attain any smaller saving. Incompatible pairs cannot occur in a forest group. Saturated columns permit the same exact partition pruning. Moreover a matching of q-6 permanently compatible column pairs (upper bound on final intersection <=1) suffices even before saturation.
* Completed disconnected graphs are covered by induction. For each remaining graph enumerate every row/column subset rectangle, retain the exact observed-edge masks inducing forests, then drop masks contained in other masks. The exact cover recursion chooses an uncovered edge, tries every maximal mask containing it, and recurses on the uncovered remainder with one fewer term. A maximum possible mask size times the number of remaining terms bounds how many uncovered edges can be covered. Memoization uses the exact uncovered mask and remaining slot count. All integer masks are within the allocated 20 same-side vertices and 60 observed edges for the stated runs; no numerical optimization is used.

The 30 required dimensions at m=33 are fully covered. Of 47474 keys, 13630 fail necessary degree co-incidence bounds, 8808 use the seven-row combination lemma, and the others have complete recursive enumeration: 14394531 nodes, 11341 connected residual patterns, all 11341 covered by at most six induced forests, zero BAD. See the [replay receipt](positive-rank-six-receipt-agent45.txt) for exact per-dimension counts and source-version clarification. A preliminary overly strong dimension bound was caught by Lean and withdrawn; all extra dimensions 20<=p+q<=23 were subsequently included. No proof step depends on the false bound.

Replay in this directory:
    g++ -O3 -std=c++17 positive_rank_general.cpp -o oldcheck
    for m in 28 29 30 31 32; do ./oldcheck "$m" 6 25; done
    g++ -O3 -std=c++17 positive6_fast.cpp -o fastcheck
    ./fastcheck 33 6 25
    lean PositiveForestDimension.lean

The old and new programs also accept p q as trailing arguments for separate dimension shards. Require all exit codes zero, no BADPAT, all BAD=0, and compare the reported counts with the receipt. This proves every strictly positive pattern with m<=33 universally completable in rank six.

## 4. Sharpness

For completeness the explicit 34-observation upper obstruction is the earlier Schur construction with s=5, D=11. Observe the leading 2x2 block B=((2,1),(1,2)), the next five column vectors C_j=(2(5-j)+1,22)^T, and the next five row vectors R_i=(22-i,11-2i), for 1<=i,j<=5. In the 5x5 lower-right block observe exactly the ten cells i+j<=5, assigning 11(2(5-i-j)+1). All 34 observations are positive integers. Since R_i B^{-1}=(11,-i), the Schur complement has zeros at i+j<=5 and entries >=11 elsewhere in every nonnegative completion. Reverse the five columns to get a triangular matrix with strictly positive diagonal. Every completion has ordinary rank seven, hence nonnegative rank at least seven. This proves k_6^+=33.

## 5. Status

The exact positive-only sequence through rank six is 3,7,12,18,25,33. The original zero-allowed Q4 is unchanged (33<=k_7<=35, exact through rank six). No original-solution increment; the theorem and inherited premises require independent reviewers. The new dimension and mandatory-pair bounds are useful for higher positive ranks.

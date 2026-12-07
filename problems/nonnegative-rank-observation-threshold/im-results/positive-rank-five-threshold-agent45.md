# Exact positive-only rank-five threshold

Agent45, 2026-12-07. The positive-only variant of Kubjas–Metsälampi Q4 has **k_5^+=25**, at author level. This uses the new [rank-four and all-rank positive staircase theorem](positive-rank-four-threshold-agent45.md), blob 7776b627b770ba49339ca82f00121d5c6e6c4df2: k_4^+=18, k_r^+<=r(r+5)/2. In particular its explicit rank-two Schur complement construction for r=5 has 26 strictly positive integer observations and forces ordinary rank six, hence gives the matching upper bound. The original Q4 permitting zeros is not solved by this companion.

## Exact constructive lower bound

We prove by induction on the number m of observations that every positive partial matrix with m<=25 has a rank-five nonnegative completion. For m<=18 the preceding rank-four theorem suffices. Disconnected components can use the same five factor coordinates, and a side of size <=5 immediately permits completion using one coordinate per vertex. A connected minimal counterexample has no degree-one vertex: delete such a row or column and complete the remaining graph by induction on m. The neighbor still has a positive observation (the connected component has more than one edge) and therefore has at least one positive factor coordinate. Set the new leaf factor to zero on all other coordinates and to the desired positive value divided by that neighbor coordinate on the chosen coordinate. The single observed edge is restored exactly with no rank increase. Transposition is allowed. Hence consider only connected patterns with m=19,...,25, 6<=p<=q<=floor(m/2), all degrees >=2.

Use the forest packing lemma and forest rectangle cover lemma proved in the rank-four theorem. Put T=m-18 and D=T-1. If selected rows (or selected columns) of total observed degree >=T induce a forest on their incident graph, delete them, apply the exact rank-four result to the remaining <=18 observations, and restore the forest with one additional rank-one term. Thus every unreduced pattern has maximum degree <=D.

Two additional sufficient reductions are used:
* If either side can be partitioned into at most five sets each inducing a forest with its neighbors, one coordinate per part gives the completion. This is a special case of the induced-forest cover lemma, or can be realized by tree propagation separately on each part.
* If p=6 and no column is fully observed, a rank-five completion exists for all positive data. Fix any target row i. Choose lambda>0 sufficiently small that in each column where i is observed the contribution lambda times the sum of the known entries in the other five rows is strictly smaller than the target value. Since no column is full, at least one of those other rows has a missing entry in each such column; set its value to the residual divided by lambda and other missing entries there to zero. Fill any remaining missing entries in the five rows arbitrarily nonnegative. At every missing target-row cell set the entry to lambda times the sum of the other five entries. The target row is a nonnegative linear combination of five nonnegative rows; the rank-five factorization is explicit. The transpose applies for q=6 and no fully observed row.

For every pattern not removed by these tests use exact set cover by <=5 induced forest rectangles, as in the rank-four proof.

## Complete finite enumeration

The [C++17 checker](positive_rank_general.cpp), Git blob bb920b3f2175fc7dddcbe036f37ed693993414ac (SHA-256 4d49c4354d5618448684913b230fd4c557b718eecf68e16a8c7ec70682dbd54e), uses the row-degree sorted, equal-prefix column class symmetry enumeration proved in the rank-four manuscript. Every additional pruning condition is necessary for an unreduced pattern: each row and column has degree >=2, each has degree <=D, every column must be able to reach degree two with remaining rows, and the sum of the missing column incidences needed to reach degree two cannot exceed the remaining edge budget. On every assigned row prefix the forest test need consider only subsets containing the latest row, since all earlier forest packs were checked on the previous prefix. Its component masks track the equivalence classes of column vertices connected in the selected forest. Adding a row creates a cycle iff its neighbors intersect the same class twice. The suffix degree bounds are necessary for attaining T. At full size the column pack and connectivity tests are applied.

The side-partition search splits into exactly five nonempty groups when the side has >=5 vertices; any smaller forest partition can be refined to exactly five, and the enumerated group's size bound leaves at least one vertex per remaining group. All singletons are forests. For remaining patterns the checker enumerates every induced rectangle and its observed mask, removes contained masks, then performs exact recursive set cover (fail memo keyed by remaining mask and number of slots). It uses no numerical tests or assumptions about magnitudes.

Reproduce with g++ -O3 -std=c++17 positive_rank_general.cpp -o check and for m=19,...,25 run ./check m 5 18. Optional fourth/fifth arguments specify p,q for sharding. Each admissible dimension pair prints counts; a BADPAT line represents an unresolved pattern and is not accepted. The complete local replay at 2026-12-07:

| m | Dimension pairs | Row forest prunes | Complete | Column forest prunes | Connected residuals | Side partition | Row combination | Forest cover | BAD |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|19|0|0|0|0|0|0|0|0|0|
|20|0|0|0|0|0|0|0|0|0|
|21|0|0|0|0|0|0|0|0|0|
|22|10|202|0|0|0|0|0|0|0|
|23|21|25999|0|0|0|0|0|0|0|
|24|28|397489|1437|1375|62|8|54|0|0|
|25|28|2616063|48061|44428|3633|3294|227|112|0|

There were zero disconnected survivors after the column-pack test in all rows. All 3695 connected residual patterns have explicit positive-completion certificates; no unresolved pattern. The check is valid for arbitrary strictly positive real observations, via the constructive lemmas, not just for tested matrices or values. Together with the staircase upper bound this proves k_5^+=25.

## Scope

The previous exact positive-only sequence 3,7,12,18 is extended to 25; rank six has upper bound 33 and remains the next finite target. The all-rank original Q4 with observed zeros and sharp asymptotic constants remain open. No original-solution increment; independent mathematical review and scoped external priority pending.

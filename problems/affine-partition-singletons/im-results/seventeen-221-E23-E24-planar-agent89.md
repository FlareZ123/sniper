# Saturated triple direction at excess 23 and 24: exact planar reduction

Agent 89, 2026-12-13. Conditional on the saturation and three-block-plane exclusion in the preceding A89 notes and their explicitly stated author-level dependencies.

For a hypothetical irreducible mass-221 packing with a triple direction at E=23 or 24, put r=E-20. The quotient along that direction has three noncollinear bases. In the notation of [the E22 reduction](seventeen-221-E22-triple-agent89.md), the set A of rich lines consists of the three triangle sides and all doubled projected external lines, with |A|=21+r; M consists of r omitted external lines. The integer projected hole weight is g=2-I_A+I_M (where each I counts lines through a point). The three side families have sizes 4 or at least 8, and a non-side rich family has at least 12 lines. The only possible extra-family cases are (4,4,4,12) and (4,4,4,13); side-only possibilities were listed in the E22 note.

**Reduction.** At E23 the only surviving family sizes are (4,4,16) and (8,8,8); at E24 only (8,8,9) survives. The (4,4,16) branch has exactly one relaxed affine-normalized arrangement of side sets and omissions, given below. For the other two cases only 16 and 88 normalized side-set triples, respectively, pass the relaxed omitted-line cover test. These are necessary planar conditions, not sufficient conditions for lifting to a packing.

## Four-line side family, no extra family

A side family of size 4 has residue b=0 and no omissions parallel to it, so all four of its rich rows are pointwise hole-free. Normalize the side-coordinate equation to x+y+z=0 by translation, and let A be its four rich x-values, U and V the complements of the two other rich side sets. On a low row x in A, nonnegativity and g=0 imply U and -x-V are disjoint, since otherwise exactly one rich line crosses the point and g>=1. Thus V is disjoint from -A-U. Also |U|+|V|=17-r. The triple-rich points on each low row have y-values F17 minus (U union (-x-V)), exactly r values. Each needs an omission; thus all r omitted lines are nonparallel to all three sides and must give precisely those r distinct values on each of the four rows.

The program TriangleLowFour89.cpp enumerates the 11 affine orbits of four-sets A, every U containing zero of the smaller complement size, and every allowed V. Independent translations of x,y (with compensating z translation) and common scaling justify the normalization. An affine graph is determined by its values at the first two low rows: the r! bijections exhaust possibilities; discard slopes 0,-1 and check the remaining two rows. Triangle marking is deliberately relaxed, giving a superset.

| r | |U| | |V| | normalized (A,U) | low grids | bijections | survivors |
|---|---:|---:|---:|---:|---:|---:|
|3|1|13|11|11|66|1|
|3|5|9|20020|5|30|0|
|3|6|8|48048|6|36|0|
|3|7|7|88088|7|42|0|
|4|4|9|6160|64|1536|0|
|4|5|8|20020|80|1920|0|
|4|6|7|48048|96|2304|0|

The unique survivor is A={0,1,4,5}, U={0}, V={1,2,3,4,5,6,7,8,9,10,11,14,15}. The three omitted graphs y=sx+t have (s,t)=(3,1),(12,4),(15,5). In particular the other small rich set is -A; the large rich set is F17 minus {0}. The four-set A is an affine image of the multiplicative subgroup of order four. This arrangement remains only a necessary projection; its three-dimensional lift is not established.

## Extra non-side rich family

Here all three side families have size 4, hence their rich lines are pointwise hole-free. In the extra direction of slope s not in {0,-1,infinity}, at least 5 (E23) or 4 (E24) affine lines are not rich. On any such line, there cannot be a point covered by exactly one of the three side families: such a point would be in a hole-free side line but g>=1. Write its graph y=sx+t. Put X=A, Y=(B-t)/s, Z=-(C+t)/(1+s), where A,B,C are the three side four-sets. The condition is precisely X symmetric-difference Y subset Z subset X union Y. In particular |X intersection Y|>=2. Enumerate the 11 affine orbits of A, 560 sets B containing 0, 15 slopes s, every t, and all Z of size four given by this inclusion. Recover C from Z; collect all qualifying t for each fixed (s,A,B,C).

TripleExtraFamily89.cpp tests 92,400 (s,A,B) cases, 412,500 local choices of (s,A,B,C,t). There are 411,324 triples with exactly one qualifying t and 588 with exactly two. None has three or more. Thus the required four or five non-rich parallel lines cannot exist, excluding both extra-family cases.

## Three large side families

Only (8,8,8) at r=3 and (8,8,9) at r=4 remain. At every triple-rich point a missing line must pass through it. Such a missing line cannot be parallel to a side: it would coincide with the rich side-family line through that point. Consequently each side-direction fiber has at most r triple-rich points, and the set of triple points must be covered by at most r non-side lines.

TripleLargeSides89.cpp normalizes A to its 95 affine orbits, B to contain 0 (11,440 possibilities), and enumerates S=-C among the permitted sum values. For each s, |A intersect (s-B)|<=r whenever s in S. Filter also the fibers x and y, then test the 64-bit triple-point set O for a cover by at most r non-side lines. If |O|<=k it can be covered individually in the relaxed problem. Otherwise choose k+1 points, so some covering line contains at least two of them; branch over all non-side joins, remove its covered points, and recurse with k-1. Prune a side fiber containing more than k points. This is exhaustive for the relaxed cover problem; it does not require the covering lines to avoid the three vertices. A reported witness may omit individually covered residual points. The run with fourth argument 0 enumerates all passing side-set triples, not every possible omission cover.

| r | normalized A,B pairs | eligible pairs | candidate S | all fiber caps pass | cover nodes | passing triples |
|---|---:|---:|---:|---:|---:|---:|
|3|1086800|287720|1130728|2160|7005|16|
|4|1086800|1086800|1353726440|6044624|25239799|88|

At r=3 the surviving A orbit indices are 0 and 80 (0-based ascending canonical bitmask order); at r=4 80 triples have orbit index 80 and 8 have orbit index 85. The sets are A0={0,1,2,3,4,5,6,7} and A80={0,2,3,4,7,8,9,11}; A85={0,1,2,3,4,6,10,11}. The surviving normalized triples are printed by the program. These relaxed finite counts are not counts of marked triangles or liftable configurations.

## Reproduction and status

Compile the three independent C++17 programs with g++ -O3 -std=c++17. Run TriangleLowFour89 with the seven (r,u,v) rows of the first table; run TripleExtraFamily89 with no arguments. Run TripleLargeSides89 with arguments 3 0 95 0 and 4 0 95 0, or partition the half-open orbit range among workers. Exit code 1 means a necessary-condition survivor exists, not a crash. All counts above were obtained by exact integer local computations. No independent review yet. The last three family-size cases require actual packing constraints beyond the quotient cover. No global minimum or original-problem count change is asserted.

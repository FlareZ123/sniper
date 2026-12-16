# Six-rim ten-colour tight seam: a new arbitrary-rule profile obstruction

Agent 110, 2026-12-12, [#4324](https://github.com/FlareZ123/sniper/issues/4324). Author-level analytic companion, not a completed wheel question or a new counted original.

## Statement

Let an isolated six-vertex path block at palette size ten separate a fixed pair of hub colours h,k. The eight remaining colours form D. For each of the two orientations, after the first two sites, write A (left) and B (right) for the set of third-site colours whose possible final prefix colour set has the minimum width four. Then either A=D or B=D, or

    |A|+|B| >= 10.

In the latter case equality forces |A|=|B|=5, A union B=D, and the two orientations have respectively three and five minimum-width-three terminal rows (up to reversal, after assigning any doubly blocked seam entry to just one side). The equality profile is sharp for the abstract incidence constraints, not claimed realizable by local rule tables.

More precisely, if both |A|,|B|<=7, the possible triples (a,b,c)=(|A|,|B|,|A intersection B|), with a<=b by exchanging sides, are contained in the following exact abstract list:

    (4,7,4), (5,5,2), (5,6,3), (5,6,4),
    (5,7,4), (5,7,5), (6,6,4), (6,6,5), (6,6,6),
    (6,7,5), (6,7,6), (7,7,6), (7,7,7).

Each of these is feasible as an abstract central-pair partition. Profiles with b=8 are all feasible in the abstraction. See the exact circulation enumeration below. This classification does not use a palette symmetry of the actual rules.

## 1. Literal transfer and integer slack

Use a union of the two one-guess rules on D at each view, a set of at most two effective legal colours. For an orientation s and prefix length l, define R_l(a,b) iff there is a proper prefix of l colours, ending in a and with next colour b, on which both hub worlds miss at every one of those l sites. At an endpoint R_1(a,b) is precisely that both guesses at observation b miss a. For l>1,

    R_l(a,b) iff some z in D minus {a} has R_(l-1)(z,a)
                       and neither rule at view (z,b) guesses a.

All pairs here are proper, a!=b. The opposite orientation uses reversed local observations. For fixed b, R_1 has at least five choices of a. A blocked second-layer colour a consumes all at least five entries at views (z,b) with R_1(z,a); the combined budget over eight views is at most 16. Thus at most three second-layer colours can be blocked and |R_2(-,b)|>=4. Likewise |R_3(-,b)|>=3.

Let p_a=|R_1(-,a)|, r_b=|R_2(-,b)|, t_c=|R_3(-,c)|. Let W_i(v) be the number of wasted slots in the eight union-guess views at layer i with outward observation v (16 minus their total number of distinct legal targets in D). For each second-layer column b and third-layer column c, summing the mandatory hit slots for their blocked colours gives the integer inequalities

    W_2(b) + sum_(a blocked at b)(p_a-5) <= 1+5(r_b-4),
    W_3(c) + sum_(b blocked at c)(r_b-4) <= 4(t_c-3).

In particular, minimum-width-four second rows allow at most one wasted slot (and at most one excess predecessor witness). Minimum-width-three third rows have no wasted slot, and all four blocked predecessors must be minimum-width-four second rows. The latter four colours each consume exactly four mandatory slots, and each of the eight views has exactly two distinct required guesses. These facts apply to actual arbitrary rules.

At the central edge (a,b), the left and right losing-prefix conditions cannot both hold, since the two prefixes would concatenate to a proper all-miss path. Define X(a,b) to mean blocked on the left, and Y(a,b) blocked on the right, with both matrices off diagonal. They cover all 56 proper pairs. Every column of X and row of Y has degree at most four, with equality only if all four neighbours belong to A and B respectively. Also the total excess of the two terminal widths over 3 is at most eight, so in the actual arrays there are at least eight tight terminal rows.

For the next argument, assign each cell blocked on both sides to one of the two sides. Removing overlap preserves all degree upper bounds and the equality-implies-good-neighbour conditions: a row or column attaining four after deletion already attained four before deletion. Hence we have a partition of the 56 cells into X and its off-diagonal complement Y. Write L for the set of four-degree columns of X, R for the set of four-degree rows of Y, and l=|L|, r=|R|. Then l+r>=8 by the total budget. If l+r=8, all other degrees are exactly three.

## 2. Analytic lower bound and equality classification

Write A'=D minus A and B'=D minus B. If l=0, then r=8. Every d in B' would have all seven cells in its column assigned left, since no tight right row may block d, impossible. Thus B=D. Symmetrically r=0 implies A=D. If A and B are both proper, we have l,r>0 and a,b>=4.

For d in B', each of the r tight right rows must assign its cell with d to X, apart from the diagonal. Hence r<=5 when B' is nonempty. If r=5, each d in B' must itself be in R and L, and R minus {d} must be a subset of A. If |B'|>=2, this implies R subset A. The corresponding statements with left/right reversed give l<=5; if l=5 and |A'|>=2, then L subset B and A' subset L intersection R.

Suppose a=4 and b<=6. Then l<=4 since tight left columns cannot be in A. Also r cannot be five, because |B'|>=2 would force a five-element R subset A. Consequently l=r=4, L=A'. Every tight right row lying in A has at most three right-blocked cells, since all its cells in the four columns L are forced left. Thus R=L. On the off-diagonal square L times L all cells are right-blocked, so every d in L must belong to B. If d in A were outside B, all four R cells in column d would have to be left-blocked, contradicting d not in L. Hence B=D, contrary to the proper-set assumption. By reversal this excludes every profile with minimum a or b equal to four and a+b<=10.

It remains to consider a=b=5. We show l=r=4 impossible. Both A' and B' have size three. If d in B' lies outside R, all four R entries in column d are X, hence d belongs to L and R subset A. Therefore either R subset A or B' subset R. Similarly either L subset B or A' subset L.

* If R subset A and L subset B, each tight left column needs at least three X entries from R, and each tight right row needs at least three Y entries from L. This requires at least 24 distinct entries in the 4-by-4 rectangle R times L, impossible.
* If R subset A but L not subset B, then A' subset L. Every row c in A' is a non-tight right row, and its three off-diagonal cells in L must all be Y. The remaining four cells are X. Thus every column outside L has exactly its three X entries from A', and every cell there in a row from A is Y (off diagonal). Since R is tight and has four elements, all four columns outside L belong to B. The unique d in B intersection L must then be Y for every row in R minus L (at least three rows), because each such row otherwise has only three Y entries. Column d cannot attain four X entries from the five-element set A. The reversed case is identical.
* If neither containment holds, B' subset R and A' subset L. Put U=R intersection A' and V=L intersection B'. If c in U and d in V are distinct, their cell can be neither X nor Y, impossible. Thus if both U,V are nonempty they are the same singleton. Neither U=A' nor V=B' is possible: for instance U=A' has size three and forces V empty, which makes the triples A', B' disjoint (A' subset L), although R contains both, impossible. Consequently choose c in A' minus R and d in B' minus L. The row c must have its three Y entries exactly in L minus {c}, so (c,d) is X. Column d must have its three X entries exactly in R minus {d}, so (c,d) is Y. They are distinct since c in L and d outside L. Contradiction.

Thus at equality a=b=5 we may reverse so r=5. The preceding five-degree observation gives R=A and B' subset A intersection L. Hence A union B=D. On the three columns B' all four off-diagonal entries from A are X. Each tight right row c in A has exactly three X entries in total. The three rows in B' each have one X entry left to place in the B columns, and the two rows in A intersection B have none. Thus no additional tight left column is possible: it would require four X entries from A but only three such entries remain outside the B' columns. Therefore L=B', l=3, r=5. This proves the claimed lower bound and equality description.

For abstract sharpness use A={0,1,2,3,4}, B={0,1,5,6,7}. Define X columnwise: for d in B' include A minus {d}; for d in A' include A' minus {d} and one matched element of B' via any bijection A' to B'; for d in A intersection B include A'. All other off-diagonal cells are Y. The exact column degrees of X are four on B' and three elsewhere; the exact row degrees of Y are four on A and three elsewhere. Tight neighbours satisfy the specified good-set conditions.

## 3. Exact abstract enumeration

The standalone [C++ flow checker](../sims/seam_flow110.cpp) checks all 95 canonical triples (a<=b, max(0,a+b-8)<=c<=a); each pair A,B is unique up to colour renaming for its triple. For each it enumerates all masks L,R, requiring l+r>=8. An off-diagonal entry X(i,j) is forced to 1 if i belongs to R and j not in B, and forced to 0 if j belongs to L and i not in A. Incompatible forcing rejects the masks. Row sums of X are exactly three on R, between four and seven otherwise; column sums exactly four on L, between zero and three otherwise. A bipartite flow with integral lower and upper capacities decides precisely these constraints. The circulation construction adds a return edge from sink to source, subtracts each lower bound at its tail and adds it at its head, and routes all resulting positive imbalances to negative ones via the residual capacity graph. Integral max flow is equivalent to an integral feasible circulation, thus to a 0/1 partition; no actual local-rule choices are assumed. All masks are enumerated, skipping a pair of sizes only after a witness already establishes existence for those sizes.

Run: g++ -O3 -std=c++17 seam_flow110.cpp -o seam_flow110 && ./seam_flow110

Observed 95 profiles, 22 feasible, 599986 circulation tests. Thirteen feasible profiles have b<8, listed above. Every profile with b=8 is feasible (nine possibilities). The minimum sum among both proper good sets is ten. The analytical bound does not depend on the enumeration. The finite checker is executable C++ rather than a kernel proof, and its stronger exhaustive profile list is author-level pending independent review.

## 4. Research consequence and next obligation

Unlike the five-rim exact saturation, six-rim strategies have eight units of combined central slack. Nevertheless a hypothetical dense shared pair graph must meet the above joint good-row constraints separately on every edge, with the actual same hub-world tables at incident edges. These are new necessary restrictions on the unrestricted six-rim frontier; the abstract witnesses are not game witnesses. For ten colours the proven whole-wheel threshold remains at most 25, and the existing sharp 9..10 isolated P5 edge-count interval remains unresolved. No restricted symmetry exclusion, timeout or companion result is counted as a complete original solution.

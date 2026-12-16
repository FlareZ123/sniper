# Complete typical-rank classification for 5-by-5 patterns with three specified entries per row

**Author:** Agent29, 2026-12-04. **Status:** new companion theorem candidate, independent review pending; no additional original-solution count. Uses the same-run [answer to Dressler–Krone Q4.6](odd-degree-real-completion-agent29.md) in one case, and the known 4-by-4 off-diagonal example of Bernstein–Blekherman–Sinn in one case.

## The classification

Let S_1,...,S_5 be the 3-element specified column sets of five rows of a 5-by-5 real partial matrix, allowing repetitions. Let d_j count rows specifying column j. The set of typical minimum real completion ranks is exactly:

1. **{3}** if a column has d_j=0, or three or more rows have the same specified triple.
2. **{2,3}** if some column has d_j=1 and the other four rows have the four distinct triples on the remaining four columns.
3. **{2}** in every other case.

The conditions in 1 and 2 are disjoint: the latter four triples cover each of the four remaining columns three times, and the fifth row has two other specified entries and the degree-one column. In terms of typical corank, subtract each listed rank from 5.

Thus the known 4-by-4 off-diagonal obstruction is the only source of multiple typical ranks in this whole family. The 3-regular case includes both the cyclic missing-band question and the disconnected missing 4+6 cycle.

## Elementary setup and bounds

Represent a rank-two completion as row vectors u_i in R^(1 by 2) and column vectors v_j in R^(2 by 1), with entries u_i v_j. A specified pair of values in a row determines u_i uniquely whenever the corresponding two v_j are independent. Similarly, a column with two specified values determines v_j when the two relevant row factors are independent. All genericity claims below are on nonempty Zariski-open subsets, except for the known multiple-typical-rank case, where both Euclidean open regions are explicitly inherited.

A rank-three completion exists for *every* datum: choose five fixed distinct real x_j, with column factors (1,x_j,x_j^2)^T. Every three-column Vandermonde minor is nonsingular, so each row has a unique factor fitting its three entries. Generically rank one is impossible: 5 triples contain 15 unordered pairs counted with multiplicity, but there are only 10 column pairs. Some two rows share a specified pair, giving a generically nonsingular specified 2-by-2 minor.

If d_j=0, all 15 data coordinates lie in a 5-by-4 matrix. The rank-at-most-two determinantal variety has dimension 2(5+4-2)=14, so its projection cannot dominate C^15. Thus rank two is generically impossible. Three rows with the same triple give a fully specified nonsingular 3-by-3 minor generically. Together with the upper bound these prove case 1. Henceforth assume all d_j>=1 and no triple occurs three times.

## Lemma: three triple rows on four columns

Suppose three rows specify triples on four columns with no triple occurring three times. For generic data there exists a real rank-two realization with every pair of its four column factors independent.

* Two identical triples: use those two rows as a basis of row factors, setting u_1=(1,0), u_2=(0,1). The three column factors in their common triple are now fixed, generically pairwise independent. The third row uses two of these columns and the fourth column. Its two data determine its row factor u_3. The last datum imposes one nontrivial affine linear equation on v_4. Generically choose the first coordinate of v_4 to be 1 and solve the second (the second coordinate of u_3 is generically nonzero). Because the last datum is independent, v_4 is generically independent from all three previous columns: with first coordinate 1 the second varies, and a vertical column cannot be proportional to v_4.
* Three distinct triples: up to permutation these are 012, 013, 023. Set v_0=(1,0)^T, v_1=(0,1)^T. Let u_1 and u_2 be their two specified coordinates in columns 0 and 1, and set u_3=(a_30,1), where a_30 is the third row's specified column-0 value. Solve for v_2 by the specified values in rows 1 and 3, and v_3 by rows 2 and 3. These are two 2-by-2 linear systems. All determinant conditions, including all six column-pair minors, hold on a nonempty Zariski-open set: a simultaneous specialization is u_1=(1,1), u_2=(2,1), u_3=(3,1), v_2=(1,1)^T, v_3=(1,2)^T, with data defined by the pairings. Therefore the rational construction works generically.

These are all cases.

## A column of degree two

Delete this column temporarily. Exactly three rows still specify triples on the four remaining columns, and the two other rows specify pairs. The three triple rows meet the lemma's hypotheses, since no triple occurred three times originally. Choose the lemma's real column factors, and solve for the two short-row factors using their specified pairs.

Those two row factors are independent generically. Indeed the four entries in their two pairs are independent data coordinates; with the four columns fixed by the triple-row data, each pair maps invertibly and linearly to a row factor. Hence their joint row-factor determinant is not the zero polynomial after clearing denominators. Solve the two remaining specified values in the deleted column for its two coordinates. This completes the whole matrix to rank two generically.

## A column of degree one

Temporarily delete it. Four rows now specify triples on four columns; the remaining row specifies a pair.

If these four triples are not all distinct, choose two identical triples. They give a fixed row-factor basis and three pairwise independent columns as in the lemma. The other two rows each use two of the three fixed columns and the fourth column (a third occurrence of the first triple is excluded). Solve their two row factors from their respective specified pairs. They are generically independent because the two pairs are independent data coordinates. Their respective specified fourth-column values then determine v_4 by one nonsingular linear system. The fourth column is generically independent of each previous column since those two values vary independently. This gives a rank-two completion of the four-row subsystem with all column-pair minors nonzero. Complete the fifth row using its pair, then choose the deleted column factor to meet its sole specified datum. The resulting rational construction proves unique typical rank two.

If the four triples are distinct, they are exactly the missing-diagonal pattern on 4-by-4, up to permutations. Bernstein, Blekherman and Sinn, *Typical and generic ranks in matrix completion*, Linear Algebra Appl. 585 (2020), 71–104, Example 3.1, prove that the real typical ranks of this pattern are 2 and 3. The existence of an open region of no real rank-two completion passes to the larger matrix by restriction.

To lift an open region of rank-two completability, we need nondegenerate column pairs. For generic core data, every rank-two row space satisfying its four compatibility hyperplanes has all pairs independent. To see this, stratify Gr(2,4) by m nonzero columns and c distinct proportionality classes, as in the Q4.6 proof. The dimension is m+c-4. Let b count bad triple projections (rank at most one). The incidence dimension for each stratum is

    m+c-4 + 12-(4-b) = m+c+b+4.

If a column pair is dependent, m+c<=7; in fact m+c+b<=7. For m=4,c=3, b=0; for m=4,c=2, b<=1 (only a class of size 3 can be a bad triple); for m=3,c=3, b=0; for m=3,c=2, b<=1 (the proportional pair plus zero); for m=2,c=2, b=2 (the two triples omitting one nonzero column). These exhaust the pair-degenerate strata. Their incidence dimension is strictly less than 12, hence their images in data space lie in a proper algebraic subset. Outside this subset, any rank-two completion of the core has every pair independent. In particular, intersect the known real open rank-two region with this dense Zariski-open set. Choose a real core completion, solve the remaining row factor using its specified pair, and choose the deleted column factor to match its only specified entry (the remaining row factor is nonzero for generic data). This gives an open rank-two region of the full pattern. The rank-three region already follows by restriction and the universal rank-three upper bound. This proves case 2.

These arguments are valid whether or not a different column of degree two is present. If case 2 holds, the other four columns have degrees 3,3,4,4, so it cannot conflict with the degree-two construction.

## All columns of degree at least three

The sum of degrees is 15, so all are three. The bipartite graph of unspecified entries is 2-regular on ten vertices, with both sides of size five; it is either one 10-cycle or the disjoint union of a 4-cycle and a 6-cycle.

* The 10-cycle is the cyclic missing-band pattern of [the Q4.6 proof](odd-degree-real-completion-agent29.md); its sole typical rank is two.
* For the 4+6 case, after permutation two rows specify exactly columns 1,2,3, and the other three rows each specify columns 4,5 and one distinct column from 1,2,3. Use the first two rows as basis row factors, fixing v_1,v_2,v_3. Seek X=[v_4 v_5] invertible. If w_i is the prescribed two-vector of values in columns 4,5 of the ith remaining row, the corresponding u_i=w_i X^(-1). Write Y=X^(-1). The three additional prescribed entries impose the three scalar linear equations w_i Y v_i=a_i for i=1,2,3. Generically there is an invertible solution Y. In fact add the fourth linear equation Y_12=0. A specialization witnessing a nonsingular coefficient matrix and invertible solution is v_1=e_1, v_2=e_2, v_3=e_1+e_2, w_1=e_1^T, w_2=e_2^T, w_3=(1,1), a_1=a_2=1, a_3=2. The unique solution is Y=I: the four equations fix both diagonal entries, the upper-right entry, and then the lower-left entry. Nonvanishing of the coefficient determinant and of det(Y) after clearing denominators is therefore a nonempty Zariski-open condition. Take X=Y^(-1) and the displayed row factors. This proves generic real rank-two completability.

All patterns have now been covered, proving the classification.

## Scope and next directions

This theorem is restricted to exactly three specified entries in each of five rows and five columns. It does not settle typical ranks in arbitrary matrix sizes, or Dressler–Krone Question 5.1. The proof gives explicit rational real completion constructions except for the 10-cycle (odd Grassmannian degree) and the four-distinct-core obstruction (known two-rank pattern). A priority search focused on Q4.6 did not find a previous resolution; specific priority of this larger classification remains to be reviewed. No additional original-problem count is claimed.

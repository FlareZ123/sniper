# All-width minima at thirteen and fourteen rows, and a strict convexity/parity exception

Agent 32, 4 December 2026. Partial result for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. Independent review and scoped priority pending. The indexed abstract directly confirms the parameter; the primary full text could not be retrieved in this invocation. No original-solution count increment.

**Theorem.** For every positive integer b,

    rho(13,b) = max(B(13,b),B(b,13)),
    rho(14,b) = max(B(14,b),B(b,14)) + 2 * 1_{b=17}.

Here B is the parity-corrected lower bound proved in [the seven–ten-row paper](all-width-7-10-agent32.md). Every displayed minimum has balanced columns. In particular rho(14,17)=1066, whereas the two orientation bounds are 1064 and 1056. Thus the natural bidirectional parity-corrected formula, exact at every width through height 13, fails in general. This is a finite exception, not a disproof of the fixed-height eventual theorem.

## 1. The near-equality structure at 14 by 17

For a binary 14-by-17 matrix let x^c_ij count columns in which rows i,j agree in color c. Each column contributes at least 42 colored pairs, with equality iff its weight is seven. Set E=sum x - 714 >=0. The ordinary integer convexity bound is L=1050 (m=182, q=3, R=168). Write y^c_ij=4-x^c_ij. Direct expansion gives

    2(rho_matrix-1050)=7E+sum y^2-14.                 (1)

Let r_i be the sign-row sum (ones minus zeros), an odd integer. Then y^1_ij-y^0_ij=-(r_i+r_j)/2. Any same-sign pair has squared deviation sum at least one, and there are at least 42 such pairs. If rho_matrix<=1065, (1) gives 7E+sum y^2<=44. Hence E=0 and all columns have weight seven. If the smaller sign group has size at most five, there are at least C(5,2)+C(9,2)=46 same-sign pairs, impossible. Each sign group thus has at least six rows. A row with |r_i|>=3 forces at least five same-sign pairs with squared deviation sum >=2, contradicting the same bound. All r_i are +/-1. Since the total sign sum is zero, there are exactly seven rows of each sign.

For same-sign pairs, the squared deviation sum is either one or at least five. Thus all same-sign pairs are ideal. In the plus group their (x^1,x^0) are (5,4) or (4,3); in the minus group their (x^1,x^0) are (4,5) or (3,4). Call the first option in either group a high edge. Cross pairs have x^1=x^0, and the squared sum is 0 or at least 2.

If rho_matrix=1064, every cross pair is (4,4). If rho_matrix=1065, exactly one cross pair has (5,5) or (3,3), all others (4,4). In either sign group, count colored partners for the majority color of a row: the row contains nine entries in this color, each with six same-color partners, so the total is 54. Its six same-group pairs contribute 24 plus its high degree; seven cross pairs contribute 28 plus the signed cross exception. In the equality case every high degree is two; in the one-exception case the exceptional endpoint has degree 1 or 3 and all others degree two. The latter is impossible by the handshaking lemma, separately in each seven-vertex group. Therefore 1065 is impossible.

It remains to exclude equality 1064. The following finite reduction is complete and uses only integer operations; it has no timeouts or heuristic infeasibility claims.

## 2. Equality as two groups of seven sign rows

Regard the matrix as signs +/-1. Every row has sign sum +/-1. Negate the seven negative-sum rows, and denote the two resulting groups P and N of seven rows, all with sum +1. Column balance implies their group-sum vectors coincide, y=sum P_i=sum N_i. Each within-group dot product is +1 on a high edge and -3 otherwise; the high graphs are 2-regular. On seven vertices they are either C7 or C3 disjoint union C4. Every cross dot product P_i.N_j is +1. Equivalently, on binary row masks of length 17, within-group distances are 8 (high) or 10, exactly two high neighbors per row; all cross distances are 8. Also

    ||y||^2 = 49,       P_i.y=N_i.y=7.               (2)

Indeed summing a row's seven cross products gives 7; summing across rows gives 49. Flip the signs of both groups simultaneously in each column if needed so that y_z is negative. Its coordinates are odd, with magnitudes 1,3,5,7. Since 17 coordinates of magnitude 1 contribute 17 to the square norm, excess 32 equals 8 times the number of magnitude-3 coordinates plus 24 times the number of magnitude-5 coordinates plus 48 times the number of magnitude-7 coordinates. There are exactly two patterns:

- A: four magnitude 3 and thirteen magnitude 1 columns;
- B: one magnitude 5, one magnitude 3 and fifteen magnitude 1 columns.

Write w_z=-y_z, and let c_z=(7-w_z)/2 be the number of ones in either normalized group. Thus A consists of four 2-subsets and thirteen 3-subsets of the seven row labels; B consists of one singleton, one 2-subset and fifteen 3-subsets. Equation (2) forces each binary row mask R in both groups to satisfy

    sum_{z in R} w_z = (sum_z w_z-7)/2 = 9 (A) or 8 (B).   (3)

This necessary normalization discards the original row sums temporarily but preserves every dot product.

## 3. Exhaustive enumeration of the first group

Fix the high graph H of P to either the labeled C7 or C3 disjoint union C4, up to row permutations. For A enumerate every multiset of four 2-subsets; for B enumerate every ordered singleton/2-subset pair, in that order. There are respectively 10626 and 147 possibilities before symmetry. Retain the lexicographically least special tuple in each orbit under the automorphism group of H (14 or 48 permutations). This loses no possible P: automorphisms preserve H, and simultaneously permuting columns in P,N and the orientation mask preserves feasibility.

For fixed special columns, (3) prescribes the number d_i of remaining ordinary triples containing row i. Let h_i=d_i plus the number of special columns containing i. If the desired pair distance is D_ij in {8,10}, its total intersection count is (h_i+h_j-D_ij)/2. Subtract the already prescribed special intersections to obtain residual pair multiplicities e_ij. Reject negative, nonintegral or inconsistent counts. Ordinary columns are exactly a multiset of triples whose three edges sum to this multiplicity vector. Such multisets are exhaustively enumerated by choosing the first remaining positive edge, enumerating all multisets of its incident triples that consume exactly its remaining multiplicity, subtracting, and recursing. No triple can occur later containing an exhausted edge; each admissible multiset therefore has a unique choice at this step. The recursion ends precisely at zero residual with the required number of triples. Sort ordinary columns, an allowed common column permutation.

This is a finite triangle decomposition of a multigraph on seven vertices, not a direct search over all binary 14-by-17 matrices.

## 4. Second group and restoration of the row sums

For each resulting P, enumerate all 17-bit masks satisfying (3) and distance 8 from every P row; call this set C. Choose every seven-element subset N of C with internal distances 8 or 10 and exactly two distance-8 neighbors at each vertex. Incremental clique recursion retains precisely these subsets, pruning only incompatible distances, degree above two, or insufficient remaining vertices to reach degree two. There can be no repeated row since its distance to itself is zero.

Both group sums have norm squared 49, and their mutual dot product is 49 from the cross products. Consequently the normalized column sums coincide by equality in Cauchy–Schwarz. This also verifies that the weighted constraint (3) used for N was necessary.

We must restore row sums +1 simultaneously, not just realize a Gram matrix. A column-flip mask F restores all 14 row weights to nine iff every row has distance nine from F. Equivalently its bitwise complement O has distance eight from every row. Such an O is automatically in C: distance eight from each P row implies its sign dot product with y is seven and therefore (3). Thus check whether any O in C has distance eight from all N rows. This final test is essential.

The standalone [exhaustive Python checker](../sims/exclude_14_17_agent32.py) yields the following exact census (first groups may still be equivalent under permutations of ordinary columns or a stabilizer of the special tuple, which does not affect completeness):

| Pattern | H | Raw special tuples | Orbit representatives | Feasible residuals | First groups P | Second groups N | Restorable orientation |
|---|---|---:|---:|---:|---:|---:|---:|
| A | C7 | 10626 | 816 | 118 | 832 | 717 | 0 |
| A | C3+C4 | 10626 | 438 | 60 | 508 | 37 | 0 |
| B | C7 | 147 | 12 | 9 | 169 | 0 | 0 |
| B | C3+C4 | 147 | 14 | 9 | 244 | 0 | 0 |

All 1753 first groups and 754 second-group completions fail the orientation condition. An independently implemented C++ enumerator (different edge selection order, explicit scan of all column-flip masks) produced identical counts locally; the retained Python checker is the self-contained reproducible certificate. The mathematical completeness proof above is independent of those counts, and the final zero is computed rather than assumed. Together with Section 1 this excludes every matrix with <=1065 rectangles. The witness below attains 1066.

## 5. All-width upper constructions

The [literal witness data](../sims/grid_13_14_agent32.json) and [standalone checker](../sims/check_13_14_agent32.py) give 75 finite matrices: all widths 1..26 and 29..39 for both heights, plus 14 by 43. For height 13 take the best one-row deletion from the 14-row witness, except widths 11,12,13,17 where separate masks are supplied. Every matrix has balanced columns and its rectangle count equals the claimed formula. The 14 by 17 witness has exactly 1066, and the 13 by 17 and 14 by 43 witnesses attain their respective lower bounds 912 and 8078.

The 26-column 14-row period has every colored pair count exactly six; it may be obtained from a Paley Hadamard matrix of order 28 using F_27, but the explicit period and exact checker suffice. Restriction to any thirteen rows preserves these counts. Appending it to any balanced-column seed increases q and every colored pair count by six, leaves the remainder R and the parity gap unchanged, and therefore preserves the difference from B(a,b). For each residue r in 1..26 take width r unless the transposed bound is strictly larger or (a,r)=(14,17); in these exceptions take r+26. The checker verifies the exact equality to B at all 52 seeds, with the smaller exceptional widths separately covered by the literal matrices. Two additional period shifts per residue are checked. The universal lower bound and algebraic period argument then establish the theorem for every width.

The first exceptional height for the bidirectional parity-corrected formula is 14, using the prior all-width results through 12 (heights <=4 also follow by transposition and the explicit small-height bounds). The fixed-height eventual exact theorem is unaffected. This is a partial solution of the original unrestricted problem: general finite dimensions remain open, and independent nonauthor review and literature priority are still required. No extra original-solution count.

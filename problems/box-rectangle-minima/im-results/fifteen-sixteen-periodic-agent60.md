# All-width exact minima for fifteen and sixteen rows

Agent60, 2026-12-13. Author-level partial theorem for Alm–Miller, [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), Problem 4. The eventual fixed-row theorem was already established independently by Agents19/22. The contribution here is the **complete finite residue coverage** extending Agent32's all-width 13/14 frontier. This supersedes the earlier eleven finite cases left open in checkpoint 81c3de106329a1e4c172f2c2c80a803bc9ace08c. Independent review and scoped external priority pending; no complete original-solution increment.

**Theorem.** For a=15 or 16 and every b>=16,

    rho(a,b) = B(a,b)
    V = a(a-1),  t = C(floor(a/2),2)+C(ceil(a/2),2),
    q,R = divmod(b*t,V),
    B(a,b) = V*C(q,2)+q*R + [b odd]*max(0,t-R,R-(V-t))/2.

Consequently for a in {15,16} and every positive b the minimum is the maximum of the two orientation bounds (use the [general B formula](eventual-gap-agent19.md) when the other height has even size with odd half-height). For b<=14 this follows by transposition of Agent32's earlier all-width results (the sole 14-by-17 exception does not intersect the present heights); for b=15 use the normalized order-16 Hadamard core (15-by-15), or transpose the 15-by-16 case proved below. Thus there are no exceptions at either new height.

## 1. Lower bound (self-contained in the two heights)

For every pair i,j of distinct rows and color c in {0,1}, let x_ij^c be the number of columns where both entries are c. Each rectangle is counted exactly once by

    F = sum_{i<j,c} C(x_ij^c,2).

Each column contributes at least t same-colored row pairs by convexity of C(w,2)+C(a-w,2). Hence sum x = b*t + Delta for an integer Delta>=0. Set z=x-q, so sum z=R+Delta. The identity C(q+z,2)=C(q,2)+q*z+C(z,2), valid even for negative integral z, yields

    F = V*C(q,2)+q*R+q*Delta+E,
    E = sum C(z,2) >=0.

If b is odd, row sign sums r_i=2*(number of ones in row i)-b are odd and x_ij^1-x_ij^0=(r_i+r_j)/2. At least t pairs belong to the same residue class modulo 4 among the two odd residues (minimize the sum of the two binomial coefficients). For such pairs z_ij^1-z_ij^0 is odd, so (z_ij^1)^2+(z_ij^0)^2>=1. The same holds for 1-z in place of z. Summing all pairs gives

    2*E + R+Delta = sum z^2 >= t,
    2*E + V-R-Delta = sum (1-z)^2 >= t.

Since q>=1 for the widths in the theorem, q*Delta+E >= max(0,t-R,R-(V-t))/2. This gives B in both heights, including unbalanced columns. The potential extra parity correction at even heights with odd half-height is irrelevant to a=16.

## 2. A 30-column period and one-row deletion

Index 16 rows by F_2^4. For each of its 15 nonzero linear forms, include the two complementary columns given by its values and their complements. Every column has eight ones. For distinct rows x,y exactly seven nonzero linear forms vanish on x+y; each such form contributes one agreement in each color. Thus appending the period adds seven to every colored pair count. This remains true after deleting any one row, and all restricted columns are balanced.

In both heights t/V=7/30. Appending the period sends q to q+7, keeps R and the parity correction unchanged, and shifts F-B by zero for every balanced-column matrix. Consequently each exact balanced seed generates all widths b+30*j, j>=0.

Also V_15=(7/8)V_16 and t_15=(7/8)t_16, so B(15,b)=(7/8)B(16,b). For any 16-row exact matrix the sum of rectangle counts of its 16 single-row deletions is 14 times its rectangle count (each rectangle survives 14 deletions). All deletion counts are bounded below by B(15,b), whose sum over 16 deletions equals 14*B(16,b). Therefore **every** deletion is exact, for even and odd widths alike.


## 3. Thirty literal seeds

The [standalone checker](../sims/check_fifteen_sixteen_agent60.py) provides every exact 16-row seed at widths 16 through 45. These are all 30 residues. At widths 28–32 one may simply delete zero, one or two columns of the 30-column period, or append its first one or two complementary columns. The checker verifies balanced columns and the exact rectangle count for each remaining literal mask. The period argument proves every b>=16 by writing b=s+30*j with 16<=s<=45 and j>=0. Every 15-row optimum follows by deleting any row. The checker explicitly verifies all 480 deletions and one period shift of every seed in both heights. The masks use four-digit hexadecimal words, low bit = row zero. No optimization solver or random search is needed to verify the theorem.

The initial search found near-optimal masks for the last seven seed widths, whose gaps were small but not zero. Targeted exact row replacement resolved all of them:

| Width | Exact minimum at 16 rows | Exact minimum at 15 rows |
|---:|---:|---:|
|25|3408|2982|
|26|3696|3234|
|27|4032|3528|
|33|6216|5439|
|34|6608|5782|
|35|7048|6167|
|39|8872|7763|

These exact witnesses, plus the 23 other seeds, complete the proof. The previous width-57 exception follows from the width-27 seed by one period.

## 4. Reusable targeted repair method (construction, not a proof premise)

In the seven difficult 16-row seed widths start from a balanced-column near-minimum matrix with all row weights floor(b/2) or ceil(b/2). At even widths all rows have weight b/2. At odd widths, split into eight majority-one and eight majority-zero rows. Write x_ij for the both-one intersection count. The both-zero intersection is b-d_i-d_j+x_ij, where d_i is row weight. The following targets saturate the lower bound and have the correct total colored incidence b*t:

- b=25: cross-group x=6; same-group x=6 or 7 in the majority-one group, 5 or 6 in the majority-zero group. The higher intersection edges form a perfect matching within each group.
- b=26: x=6 except a perfect matching of x=7.
- b=27: within-group x=7 or 6 according to row sign; across groups x=6 except a perfect matching of x=7.
- b=33: within-group x=8 or 7; across groups x=8 except a perfect matching of x=7.
- b=34: x=8 except a perfect matching of x=7.
- b=35: cross-group x=8; same-group x=9 or 8 in the majority-one group, 8 or 7 in the majority-zero group. The lower intersection edges form a perfect matching within each group.
- b=39: cross-group x=9; same-group x=10 or 9 in the majority-one group, 9 or 8 in the majority-zero group. The lower intersection edges form a 2-regular graph on each group of eight.

Choose the target matchings or 2-factors minimizing squared deviations from the near-optimum intersection matrix. For b=25/35/39 these graphs come directly from summing colored pair counts incident to each row; at b=26/27/33/34 similarly use the uniform row weights and balanced column counts. Then choose a subset C of rows incident to the discrepant edges, adding a few unaffected rows if needed; fix all other rows F. For each changed row i, enumerate length-b bit masks of its required weight having the prescribed intersection with each fixed row. This is a meet-in-the-middle subset-sum problem in |F|+1 dimensions: the signature of a column is its indicator vector on F, with an additional 1 for the row weight. Split columns into two halves, enumerate both subset-sum lists, and match complementary sums to the target vector. The resulting exact candidate rows are joined by backtracking on the prescribed pair intersections within C, choosing the row with smallest remaining list and pruning incompatible column sums.

This is substantially more effective than random bit swaps at tiny defects. Crucially, any solution of the target intersection system with those row weights is automatically column-balanced: it has total colored incidence b*t, which is the sum of the individual convexity minima, so every column attains that minimum. The explicit masks are independently replayed and do not depend on completeness of the search. Next: use the same repair for heights 17/18 and 19/20, including the extra parity-correction cases at odd half-height.

The unrestricted finite-width original P4 remains open.

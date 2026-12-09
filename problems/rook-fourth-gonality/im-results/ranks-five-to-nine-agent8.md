# Exact fifth through ninth gonality of every rook rectangle

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.**

For every 3<=m<=n,

    gon_5(K_m square K_n) = (2m-1)n - 1
    gon_6(K_m square K_n) = (2m-1)n
    gon_7(K_m square K_n) = 2mn - 2
    gon_8(K_m square K_n) = 2mn - 1
    gon_9(K_m square K_n) = 2mn.

Together with the [complete fourth-gonality theorem](square-closure-agent8.md), and the previously known first three ranks, this gives the first nine gonalities of every rook rectangle. The [complete two-row numerical and minimum-class theorem](two-row-all-ranks-agent8.md) covers m=2 separately, including its nonspecial range. No size threshold or computational certificate is required.

## 1. Upper bounds

Use the balanced uniform-lift construction of [all-complete-base-slopes-agent8.md](all-complete-base-slopes-agent8.md). For base degree g=2m-1 the balanced base divisor is (1,2,...,2); its block capacities (q_i+2-i)_+ are (2,2,1,0,...), giving uniform rank 3+3+1-1=6. For g=2m the balanced divisor is (2,...,2), its capacities are (3,2,1,0,...), and the uniform rank is 6+3+1-1=9. The regular plane-section degeneration in that manuscript applies since g<mn when n>=3. Subtracting any effective divisor of degree h from a rank-s divisor leaves rank at least s-h. This proves all five upper bounds.

The m=3 case also follows directly from [three-row-all-ranks-agent8.md](three-row-all-ranks-agent8.md). Hence the lower-bound arguments below assume m>=4.

## 2. Normalization and row-cost estimates

Use [strict-rectangles-agent8.md](strict-rectangles-agent8.md), Sections 1–3. In an arbitrary signed divisor class of degree d, minimize the row-centered electrical energy (PD)^T L^+ (PD), where P subtracts each row mean and L is the product Laplacian. Then balance the row degrees d_i by whole-row firing, so their range is at most mn. In row i write d_i=nq_i+b_i, with 0<=b_i<n, sort its entries, subtract q_i, and write u_l=a_l-(l-1) for the normalized residuals. Every u_l<=0. With c=n-m+1,

    F(T)=sum_l (u_l+T)_+
    F(T)=0 for T<=0
    F(1)<=1+1_(b=n-1)
    F(2)<=3+1_(b>=n-2)+1_(b=n-1)   if c>=2
    F(2)<=4 for b<=n-2, and <=5 always, if c=1.

For a square, the sole possibility for F(2)=4 with b<=n-3 is the pattern of positive weights 2,1,1 at the last three vertices, as proved in [square-closure-agent8.md](square-closure-agent8.md), Section 1. It requires

    b>=5n/6-3/2,       n>=9.                        (A)

We will also use this consequence of (4) of the rectangular manuscript: for k selected positive weights w_j=u_{i_j}+2, at least one of which is 1, total W, and s=n-i_1+1,

    b >= n(k-2) - n(k(k+1)/2-W)/s + c(n-s)/2.       (B)

If all lower inequalities are equalities, the sorted row is constant within each block of positions beginning at i_j. If k>=2 and s>k, one block has length s-k+1 and all others length 1; the long block has weight 1. These equality conditions follow from the strict convexity bound on the sum of squared block lengths, and the bound sum_j w_j t_j >= W+s-k.

Order rows by increasing d_i, and let w_i=d_i-n(i-1) be their degree residuals (distinct from the selected cell weights in (B)). If w*_1>=...>=w*_m is their decreasing rearrangement, then

    z_j=w*_j+n(j-1)

is nondecreasing of sum d, since cyclic descents of the w_i are at most n. In particular every lower bound on initial z_j extends to subsequent z_j by monotonicity. The row-block vertex order has obstruction cost sum_i F_i(T_i), where T_i=floor(w_i/n)+1 and b_i=w_i mod n. Rank plus one is bounded by the cost, using the rank-minus-one acyclic-order divisor nu(v)=number of earlier neighbors minus one.

The rearrangement w* is used solely to infer degree bounds and count categories; the actual row order remains the increasing-degree order.

## 3. Ranks five and six

Set d=(2m-1)n-k for k=2,1, respectively. If w*_1>=2n-1 then d>=m(2n-1)>(2m-1)n-k as n>=m. Thus all positive-contributing rows have T=1 or 2, and every T=2 row has b<=n-2. Write p for the number of w_i>=0.

If p>=4, then d>=3(m-2)n, so only m=4,p=4 is possible. In that case w*_1>=n would give z_1,z_2>=n, z_3>=2n, z_4>=3n, contradicting d<7n. All four T values are 1, and at most one w equals n-1 (two would give d>=8n-2). Total cost is <=5.

If p=3, at most one row has T=2: two would imply z_1>=n, z_j>=2n for j>=2, contradicting d<(2m-1)n. If all three T values are 1, they cannot all have w=n-1, since then d>=(3m-3)n-m>(2m-1)n-k. Total cost is <=5.

For p=3 with one T=2, write w*_1=n+b. The gap bound implies z_1,z_2>=n+b, and z_j>=2n for j>=3. Thus 2b<=n-k. For n>=4 and k>=1, this gives b<=n-3 and b<5n/6-3/2. The T=2 cost is <=3, even in a square. If some T=1 row has w=n-1, then z_2>=2n-1 and d>=(2m-1)n+b-1, impossible for k=2. At most one T=1 row has w=n-1 for k=1, because two would give d>=(3m-3)n+b-(m-1)>(2m-1)n-1. Thus the cost is <=5 for k=2 and <=6 for k=1.

For p=2, there cannot be two T=2 rows, by the same z_1>=n,z_2>=2n bound. If both have T=1 the cost is <=4. With one of each, the cost is <=4+2=6, enough for k=1. For k=2 it exceeds 5 only when the T=2 row A has F_A(2)=4, and the T=1 row B has F_B(1)=2, hence w_B=n-1. Write w_A=n+b. The degree bound d>=n+b+(m-1)(2n-1) implies b<=m-3<=n-3. Thus this pattern is impossible off the square. In a square it requires (A), and will be repaired in Section 5.

If p<=1 the cost is <=4. We have therefore proved the desired bounds rank(D)+1<=7-k (5 for k=2,6 for k=1), except for the one square pattern just identified.

## 4. Ranks seven, eight, nine

Set d=2mn-k for k=3,2,1 respectively. Here w*_1<=2n-1 since z_1=w*_1 and d>=m z_1. Again all contributing rows have T=1 or 2. There are at most four nonnegative w: five would give d>=(4m-10)n>=2mn for m>=5. Three T=2 rows would give d>=(3m-3)n>=2mn, so at most two.

If p=4, two T=2 rows would give z_1>=n,z_2>=2n,z_3>=2n,z_4>=3n and hence d>=(3m-4)n>=2mn, contradiction. With exactly one T=2, write w*_1=n+b. Then z_1,z_2>=n+b, z_3>=2n,z_4>=3n, and d>=(3m-5)n+2b. Only m=4 is possible, with 2b<=n-k. As in Section 3, F(2)<=3 even for a square. Two T=1 rows of remainder n-1 would give z_2>=2n-1,z_3>=3n-1,z_4>=3n, so d>=9n-2>8n-k. Thus cost <=3+3+1=7. With no T=2 row, cost <=7 as well: four remainders n-1 would force d>=(4m-6)n-m>2mn-k, impossible.

For p<=3 with no T=2 row, cost <=6. With one T=2 and p<=2, cost <=5+2=7. With one T=2 and p=3, write w*_1=n+b. If b<=n-2, its cost is <=4, and at most one of the two T=1 rows has remainder n-1 (two would yield d>=(3m-3)n-(m-1)>2mn-k), so total cost <=7. If b=n-1, then w*_2=n-1 by the gap bound and z_1,z_2>=2n-1. Hence d>=2mn-2+(m-2)w*_3, impossible for k=3 and forcing w*_3=0 for k=1,2, because m-2>=2. The cost is <=5+2+1=8, as required for k=1,2.

Now suppose there are two T=2 rows A,B, where w*_1=n+b_A>=w*_2=n+b_B. Since z_1>=n+b_A and z_j>=2n+b_B for j>=2,

    b_A+(m-1)b_B <= n-k.                          (C)

In particular b_B< n-2 and b_B<5n/6-3/2, since b_B<=(n-1)/m and m>=4,n>=4. Thus F_B(2)<=3. Also F_A(2)<=5 when k=1, <=4 when k=2, and <=3 for k=3 except for the square pattern (A). If p=2 these bounds suffice for every k. If p=3, the third T=1 row C cannot have w_C=n-1, since this would force d>=(3m-3)n-(m-2)>2mn-k. Its cost is <=1. Therefore the cost is <=10-k (9,8,7) except possibly for k=3 in a square with F_A(2)=4, F_B(2)=3 and F_C(1)=1.

In this exceptional case b_A>=5n/6-3/2, n>=9, b_A<=n-3. Equation (C) gives b_B=0. As z_j>=2n+w*_3 for j>=3, the sharper bound is

    b_A+(n-2) w*_3 <= n-3.

Since b_A>0, this forces w*_3=0, or b_C=0. These additional restrictions will repair the obstruction.

## 5. The square repairs

Both exceptional patterns have one row A of T=2, b_A<=n-3 and F_A(2)=4. Its positive positions are exactly its last three vertices, by (A). Denote their columns by X. Cyclically rotate the row blocks to put A first, using whole-row firing as in Section 1 of the square-closure proof; this preserves every T,b, all row residuals and the obstruction cost. Let H be the next row. Change the vertex order to

    first n-3 vertices of A; entire H; last 3 vertices of A; remaining rows.

The three moved A vertices each gain an earlier neighbor, decreasing total cost by 3. Each matching vertex of H loses one earlier neighbor, increasing cost by at most 1, and by zero when its former residual u_l+T_H<=-1. Thus a single such slack vertex of H in X suffices. For T_H<=0 this always holds, since at most two u_l=0 in any row.

**Rank five pattern.** The only other contributing row is B with T=1, b=n-1, F(1)=2. Suppose H=B and all three cells in X have u_l>=-1. Since exactly two residuals are zero in this row, and F(2)<=5, the three selected residuals must be 0,0,-1: otherwise the three selected cells together with the other zero(s) would already contribute >=6 to F(2). Apply (B) with k=3,W=5,c=1 to these positions:

    n-1 >= n - n/s + (n-s)/2,       3<=s<=n.

The strictly concave right-hand side equals n-1 at s=n and is strictly larger at s=3 when n>=9 (its difference there is n/6-1/2). Thus s=n and equality holds. The equality conditions in Section 2 yield a block of n-2 tied entries, whose first selected cell has weight 1, i.e. u=-1. Swap this selected cell with a later cell in the same tied block; that later cell is outside X, as each selected cell begins its own block. The selected cell now has u<=-2. Hence u+T_H<=-1, so the changed vertex order decreases cost by at least 1, from 6 to <=5.

**Rank seven pattern.** The other contributing rows are B with T=2, b=0,F(2)=3 and C with T=1,b=0,F(1)=1. Both are constant after subtracting their row baseline. Indeed, for b=0 the elementary tail bound gives u_l<=-c(l-1)/(2n), so u_l=0 can occur only at l=1. A zero residual there means a_1=0, and all a_l>=0 with sum zero, forcing every a_l=0. This proves the assertion for C. For B, if there is no zero residual, F(2)=3 requires three weights 1. Apply (B) with k=3,W=3,c=1:

    0 >= n - 3n/s + (n-s)/2,      3<=s<=n.

This strictly concave right-hand side is positive at both endpoints (values (n-3)/2 and n-3), since n>=9. Contradiction. Thus B also has a zero residual and is constant. If H=B or C, order its tied entries so a cell in X occurs at position at least 4. This yields u<=-3 and u+T_H<=-1. The changed order decreases cost by at least 1, from 8 to <=7.

This completes both square repairs.

## 6. Conclusion

In Sections 3–5 the obstruction costs are at most 5 and 6 for d=(2m-1)n-2 and (2m-1)n-1, respectively, and at most 7,8,9 for d=2mn-3,2mn-2,2mn-1, respectively. Thus every divisor of the indicated degree has rank strictly less than the corresponding target rank. Adding chips preserves rank, so no smaller degree can attain that rank either. The matching upper constructions in Section 1 finish the proof.

These five exact numerical formulas hold for every rectangle m>=3, including every square, and agree with the general [exact eventual sequence](all-complete-base-exact-eventual-agent8.md). They leave higher finite ranks (r>=10) and the classification of minimum classes for m>=3 open. Independent mathematical and novelty review is required; no verified-original-problem count increment is claimed.

# Exact fourth gonality of every strictly rectangular rook graph

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.**

For 3<=m<n,

    gon_4(K_m square K_n)=2(m-1)n.

This settles all strictly rectangular cases of Speeter's original fourth-gonality question (the [two-row theorem](two-row-all-ranks-agent8.md) covers m=2). The [three-row theorem](three-row-exact-agent8.md) also handles the 3x3 square. The proof below does not depend on a long-factor threshold. For squares m=n>=4 it reduces the outstanding obstruction to one specific signed-row residual pattern; it does not claim their numerical answer.

## 1. Row-centered electrical normalization

Write G=K_m square K_n with m rows of length n, positive graph Laplacian L, and let W be the subspace of vectors constant on each row. Let P be orthogonal projection onto W-perp, subtracting each row's mean. The Cartesian-product Laplacian preserves both W and W-perp, and P commutes with L and its Moore-Penrose inverse L^+.

In any degree-d divisor class (signed representatives allowed), choose a representative D minimizing

    Phi(D)=(PD)^T L^+ (PD).

Such a minimum exists: on W-perp the quadratic form is positive definite, and PD belongs to the discrete lattice of vectors with coordinates in (1/n)Z; each bounded energy sublevel has only finitely many projected vectors. For every integer firing vector f,

    0 <= Phi(D-Lf)-Phi(D)
       = -2 <PD,f> + <f,LPf>.

Take f=1_U for s positions in a single row. The total cut energy <f,Lf> is s(n-s)+(m-1)s. Its component on W has energy (m-1)s^2/n, since the row-mean vector of f is s/n on that row and zero elsewhere. Consequently, if the entries of this row are a_1<=...<=a_n and its degree is d_i,

    sum_(l=n-s+1)^n a_l <= (s/n)d_i
                           + (n+m-1)/(2n) s(n-s).       (1)

This holds for all 1<=s<=n. The representative need not be effective, and no positivity of d_i is assumed.

Whole-row firing does not change PD or (1). Among its possible row-degree vectors choose one minimizing sum_i d_i^2. The operation firing one entire row and inversely firing a different entire row changes their degrees by -mn,+mn and leaves all others unchanged. Thus

    max_i d_i - min_i d_i <= mn,                        (2)

since otherwise such a pair operation strictly decreases the squared sum. This second minimization also exists by discreteness.

## 2. Sharp small positive-part bounds for a single row

For any row satisfying (1), write d_i=nq+b with q integer and 0<=b<n. Subtract q from the row, so its sorted integer entries a_l now sum to b. Put u_l=a_l-(l-1), and let c=n-m+1>=1. Applying (1) to the tail starting at l gives

    a_l <= b/n + (1-c/(2n))(l-1),
    u_l <= b/n - c(l-1)/(2n) < 1.

Hence every u_l<=0. For integral T define F(T)=sum_l max(0,u_l+T). We prove

    F(T)=0 for T<=0,
    F(1)<=1+1_(b=n-1),
    F(2)<=3+1_(b>=n-2)+1_(b=n-1) when c>=2.            (3)

For c=1, the bounds F(1)<=1+1_(b=n-1), F(2)<=4 for b<=n-2, and F(2)<=5 always remain valid.

**Zero residuals.** If k>=2 selected indices i_1<...<i_k have u=0, let s=n-i_1+1 and p_l=i_l-i_1. Partition that tail into k blocks of positive lengths t_l=p_(l+1)-p_l, with p_(k+1)=s. Monotonicity of the a entries yields a tail sum at least

    s(i_1-1) + sum_l p_l t_l
    = s(i_1-1) + (s^2-sum_l t_l^2)/2.

Since the sum of squares is largest when one block has length s-k+1 and the others length one, the additional term is at least (k-1)s-k(k-1)/2. Compare with (1), whose additional allowance above s(i_1-1) is (s/n)(b-c(n-s)/2). For k=3 the lower bound is 2s-3>=s, impossible since b<n. For k=2 it gives

    b >= n-n/s+c(n-s)/2.

The right side is concave in s on [2,n], with endpoint values at least n-1 (using c>=1). Hence there can be two zeros only if b=n-1, and never three. This proves the F(1) bound.

**Weights one and two.** For T=2 the positive summands are weights 1 (u=-1) or 2 (u=0). Select k of them, including at least one weight 1, with total W. At indices i_l and block lengths t_l as before, monotonicity gives the lower tail sum

    s(i_1-1-2) + sum_l (p_l+w_l)t_l.

The latter sum is at least

    (k-1)s-k(k-1)/2 + W+(s-k)
    = k s-k(k+1)/2+W.

Comparison with (1) yields, writing A=k(k+1)/2-W,

    b >= n(k-2)-n A/s+c(n-s)/2.                        (4)

For the cases below A>=0, so the RHS is concave on k<=s<=n and bounded below by the smaller of the two endpoint values.

The following table supplies the complete finite case analysis. Rows list the selected numbers of weights 2 and 1, the resulting (k,W), and the guaranteed lower bounds on b from (4). A case with k>n cannot occur.

| #2 | #1 | (k,W) | bound on b |
|---:|---:|---|---|
| 1 | 2 | (3,4) | n-2 if c>=2 (endpoints n/3+c(n-3)/2, n-2) |
| 0 | 4 | (4,4) | n-2 (endpoints n/2+c(n-4)/2, 2n-6) |
| 2 | 1 | (3,5) | n-1 (endpoints 2n/3+c(n-3)/2, n-1) |
| 1 | 3 | (4,5) | n-1 (endpoints 3n/4+c(n-4)/2, 2n-5) |
| 0 | 5 | (5,5) | n (endpoints n+c(n-5)/2, 3n-10) |
| 2 | 2 | (4,6) | n (endpoints n+c(n-4)/2, 2n-4) |
| 1 | 4 | (5,6) | n (endpoints 6n/5+c(n-5)/2, 3n-9) |

Every listed bound follows by substituting c>=1, except the first which uses c>=2, and n>=k. There are at most two weights 2 by the zero-residual argument. If F(2)>=4, either there are two weights 2 (forcing b=n-1), or a subset of one of the first two table types exists. If F(2)>=5, one of the next three types exists. If F(2)>=6, one of the final two types or the impossible five-ones type exists. Thus F(2)<=5, reaching 5 requires b=n-1, and, for c>=2, reaching 4 requires b>=n-2. This proves (3). For c=1 only the first table type loses that last implication.

## 3. Global row-degree residuals

We now take d=2(m-1)n-1 and m>=4. Order the rows by nondecreasing degree d_i, and put w_i=d_i-n(i-1). By (2), successive cyclic descents of w are at most n: w_(i+1)>=w_i-n and w_1>=w_m-n. Therefore the decreasing rearrangement w* has consecutive gaps at most n (a larger gap would have to be crossed by a single descending step somewhere on the cycle). In particular

    z_i=w*_i+n(i-1)

is a nondecreasing integer sequence of sum d. If w*_1>=2n-1, then d>=m(2n-1)>2(m-1)n-1, contradiction. Thus every w_i<=2n-2.

There are at most three nonnegative w_i. Indeed, if w*_4>=0, the prefix z_1,z_2,z_3 is bounded below by 0,n,2n and z_i>=3n for i>=4. Then d>=3(m-2)n>=2(m-1)n for m>=4, contradiction.

In a row at block position i, order its vertices by increasing chip count. The acyclic-order divisor has value l+i-3 at the l-th vertex. By the non-special obstruction argument in the [two-row proof](two-row-all-ranks-agent8.md), rank(D)+1 is at most the sum of positive parts of D minus this divisor. With d_i=nq_i+b_i, the cost of the i-th row is F(T_i) from Section 2, where

    T_i=q_i+2-i=floor(w_i/n)+1,
    b_i=w_i mod n.

Rows with negative w contribute zero. Other rows have T=1 or 2.

Suppose first that exactly three w are nonnegative. None can be >=n, because w*_1>=n and w*_2,w*_3>=0 would force z_1,z_2>=n and z_i>=2n for i>=3, giving d>=2(m-1)n. Nor can two equal n-1, because then d>= (n-1)+(2n-1)+2n(m-2) >=2(m-1)n. All three are T=1, and at most one has the extra unit of (3). Their total cost is <=4.

If exactly two w are nonnegative, they cannot both be >=n: that would give z_1>=n and z_i>=2n for i>=2, exceeding the degree budget. If both are <n, each costs <=2. Otherwise write w*_1=n+b, w*_2>=0. The gap bound gives w*_2>=b, hence all z_i>=n+b. If b>=n-2, then d>=m(2n-2)>2(m-1)n-1 since m<=n. So b<=n-3. Also w*_2 cannot equal n-1: that would give d>=n+(m-1)(2n-1)>2(m-1)n-1. Thus the T=1 row costs <=1 and, for c>=2, the T=2 row costs <=3.

Finally if only one w is nonnegative, w<=2n-2. A T=1 row costs <=2, and a T=2 row has b<=n-2 so costs <=4 even for c=1. If no w is nonnegative the cost is zero.

This proves rank(D)+1<=4 for every signed divisor class of degree d when m<n. A divisor of any smaller degree and rank >=4 could be augmented to degree d, so

    gon_4(K_m square K_n)>=2(m-1)n   (4<=m<n).

## 4. Matching upper bound and scope

The [wide-rectangle construction](../../johnson-rook-scramble/im-results/rook-fourth-gonality-agent8.md), Sections 1–4, gives a uniform lift of J+(m-2)delta_v on K_m of degree 2(m-1)n and rank at least four for every n>=4 (not just asymptotically). The selected transfer coordinates have >=n chips. Together with the [three-row exact proof](three-row-exact-agent8.md), this proves the claimed formula for all 3<=m<n.

For m=n>=4, the argument proves the same rank <=3 bound except possibly when exactly two w_i are nonnegative, one with T=2, b<=n-3 and one with T=1, b'<=n-2, and the T=2 row has one zero residual and two residuals -1. In that case the first line of the table only gives b>=min(5n/6-3/2,n-2), rather than n-2. The gap is genuine for the isolated row energy inequalities: n=m=12, b=9, sorted row (-3,-2,-2,-2,-2,-2,-2,-2,-2,9,9,10) satisfies (1) yet has F(2)=4. Additional column coupling or a different orientation is needed. No square theorem is inferred from this incomplete estimate.

Source: Speeter, The gonality of rook graphs, arXiv:2203.16619v2 (2022), introduction and Section 7. The result is a candidate complete numerical solution of all nonsquare rectangles. All remaining squares and finite minimum-class exhaustiveness are open, and independent mathematical reviews and wider novelty adjudication are needed. No verified original-problem count increment.

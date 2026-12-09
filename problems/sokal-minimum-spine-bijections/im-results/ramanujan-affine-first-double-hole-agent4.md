# First-positive-index double holes and corresponding two-sided single holes

Agent4, 2026-12-03, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem, independent review and external priority pending.

## Statement

For the natural affine ordinary-Pascal moments F_j(x,a,z), g_i=a(i+1) for i>=1, g_0=0, for every r>=2, s>=0 and 2<=L<=r,

    [a] det(F_(s+i+j))_(i=0,...,r-1; j in {0,...,r+1} minus {1,L})
                  >=coeff 0 in x,z.

This is the width-two partition family (2^(r-L+1),1^(L-2),0), every shift. Transposition is allowed. Consequently, if both row and column lists are single-hole lists drawn from {0,...,r}, and at least one of the lists omits index 1, every linear-a coefficient is nonnegative, at all ranks and shifts (see section 6). General pairs of interior holes and nonlinear a remain open.

The new analytic argument below applies at all r>=9; smaller ranks are already covered by the [rank-five-and-below results and references](../README.md), [rank-six](ramanujan-affine-rank6-agent5.md), [rank-seven](ramanujan-affine-rank7-symmetric-agent5.md) and [rank-eight](ramanujan-affine-rank8-proper-agent21.md) arbitrary-gap certificates.

## 1. Shift-by-two projection

Set z=1 by homogeneity. Use the same notation as the [all-single-hole theorem](ramanujan-affine-all-holes-agent4.md): R_j=(x)_j rising, U_j=R_j/j!, p_i^y monic gamma Laguerre of shape y=x+s, L_a moment functional, and

    L_1(t^j)=j R_j+(1-x)R_j'-C_j,
    C_j=sum_(q=1)^j (q-1)! R_(j-q).

Let n=r-1, N=s+r. Let D_++ be the shifted solid determinant at shift s+2. Its gamma value is prod_i h_i, h_i=i! R_(s+i+2). The projection q(t) of degree <r is determined formally by

    L_a(t^(s+2+i) q(t))=L_a(t^(s+i)), 0<=i<r.

The target determinant is D_++ c(a), where c(a)=(-1)^(L-2)[t^(L-2)]q(t): the columns are those of D_++ with column L replaced by column 0 and moved to the first position. Put f0(t)=1-t^2 q(t). At a=0, write pHat_j=(-1)^j p_j^y/(y)_j. Then

    f0=(r+1)pHat_r-r pHat_(r+1),
    c(0)=(L-1)binom(r+1,L)/(y)_L.                        (1)

Indeed f0 has constant 1 and zero linear coefficient, and is orthogonal to t^i, i<r, under t^s L_0. The coefficient formula for pHat_j is (-1)^k binom(j,k)/(y)_k, giving (1).

The proper (scale and shape) part of c'/c(0) is
-sum_(l=0)^(L-1)(s+l+1)/(x+s+l), exactly as for one hole, by differentiating (1) with x shifted by epsilon(1-x) and scaling t by 1+epsilon. For the boundary part differentiate the projection identity at fixed coefficients of 1,t in f0:

    dot f0=-t^2 sum_(i=0)^(r-1) L_1(t^s f0 p_i^(y+2)) p_i^(y+2)/h_i.

Put

    G_(r,i,s)^q=(-1)^(r-i+1) C[t^s p_r^y p_i^(y+q)]/(r! i!),
    G_(r,i,s)=G_(r,i,s)^1.

In particular, the Laguerre connection identity and the Christoffel identity give

    G_(r,i,s)^2 = sum_(j=0)^i G_(r,j,s),
    (r+1) G_(r+1,i,s)^2
                  = (x+N) G_(r,i,s)^2-G_(r,i,s+1).      (2)

The first follows by multiplying the Laguerre EGF by (1+u)^(-1) to raise the shape. The second follows from p_(r+1)^y=t p_r^(y+1)-(y+r)p_r^y. Both include the sign normalization in G.

Let

    pi_i=binom(i,L-2)/binom(r,L-1), i=0,...,r-1,
    alpha=L/((r+1)(L-1)), beta=r alpha,
    d_j=alpha sum_(i=j)^(r-1) pi_i.

Use binomial=0 below its lower index. Then pi and d are probability vectors: hockey-stick gives sum pi_i=1, and sum_i (i+1)pi_i=(L-1)(r+1)/L, so sum d_j=1.

Substituting f0 in dot f0 and using (2) yields the exact cofactor tangent

    c'/c(0)=-sum_(l=0)^(L-1)(s+l+1)/(x+s+l)
        + r!/R_(N+1) [ (x+N) sum_j d_j G_(r,j,s)
                                  + beta sum_i pi_i G_(r,i,s+1)].      (3)

For clarity, before (2) the boundary numerator divided by r!/R_(N+1) is
sum_i binom(i,L-2)/((L-1)binom(r+1,L)) times
[(r+1)(x+N)G_(r,i,s)^2-r(r+1)G_(r+1,i,s)^2]. Apply the second identity in (2), then the first and interchange sums. This gives exactly (3). The two mixtures in (3) have nonnegative weights. In particular there is no bound by absolute coefficients of an uncancelled high-degree cross polynomial.

## 2. Diagonal budget

For each i define W_i=R_(s+i+2)/(s+i+1)!, T_i=S_(i,s+2)/(i!(s+i+1)!), where S_(i,S)=L_1(t^S (p_i^(x+S))^2). Let W=W_n=R_(N+1)/N!, lambda=r!/N!. The normalized diagonal budget in the [shifted diagonal theorem](ramanujan-affine-shifted-linear-a-agent34.md) and [single-hole theorem](ramanujan-affine-all-holes-agent4.md) gives

    T_i >=coeff W_i'-1.                                  (4)

For i>=1, it moreover gives

    T_i >=coeff W_i'-1 + c_i W_i,
    c_i=min(i,s+3-H_(s+1)).                              (5)

Here H_m=sum_(l=1)^m 1/l. To verify (5), the normalized proper part at degree b>=1 is (s+2+2i-b)[x^b]W_i+(b+1)[x^(b+1)]W_i. The diagonal boundary is P+(1-x)Q: P has constant 1, positive-degree summands indexed by l=1,...,s+1, each <=coeff W_i/l and degree <=i+l. The positive part of the residual at 2<=b<=i is at most (2i-b-1)[x^b]W_i, and vanishes at b=0,1 and b>i. Thus at b<=i there is at least s+3-H_(s+1) times [x^b]W_i surplus (at b=1 the residual vanishes). At b>i the positive P part is at most max(0,s+2+i-b)[x^b]W_i, leaving at least i times [x^b]W_i whenever W_i has nonzero coefficients. Constants cancel as W_i'(0)=1. This proves (5). For i=0, (4) follows directly from the scalar moment formula: C_(s+2)/(s+1)!=sum_(l=0)^(s+1) U_l/binom(s+1,l), whose positive-degree b coefficient is <=(s+2-b)[x^b]W_0.

If W_i=x prod_(k=1)^b(1+x/k), then for 1<=v<=b,

    W_i'-1 >=coeff (v+1) W_i/(x+v).                      (6)

Indeed the v product-rule terms W_i/(x+k), k=1,...,v, each dominate W_i/(x+v), by replacing the removed linear factor. The term W_i/x-1 also dominates W_i/(x+v). All quotients here are exact positive polynomials.

The derivative of the target determinant, divided formally by its gamma value, is sum_i T_i/W_i plus (3). Pay each proper cost with l>=1 by (6) at i=l-1, v=s+l. These use only the derivative surplus W_i'-1, not (5)'s extra c_i W_i. For s>=1 pay the l=0 cost from the last diagonal i=n, v=s. For s=0 leave it to the last diagonal plus the constant of the first boundary mixture.

## 3. Cross-negative-prefix budget from the single-hole theorem

Use the exact shifted cross telescope in sections 4--6 of the [all-single-hole proof](ramanujan-affine-all-holes-agent4.md). For any shift S>=1 and any nonnegative weights w_i with total mass M, write Gmix=sum_i w_i G_(r,i,S). Its only negative contributions in that representation are a deficit prefix and a full prefix. In normalization by r!/(S+r-1)! with W^S=R_(S+r)/(S+r-1)!, they obey the following coefficientwise estimates.

* Deficits: each term with j>=1 and j<d=r-i costs at most W^S/r. Hence total deficit <= M min(S-1,r-1) W^S/r.
* Full prefixes: at index ell=1,...,S-1 the cost is bounded by (W^S/ell) max_(1<=k<=ell) sum_(i:r-i<=k)w_i, and has degree <=n+ell. Indeed in the truncated Vandermonde proof, the term of index (h,k) has ell=h+k, and is included only when k>=d. Before dropping the weights in that proof, their sum is exactly the displayed upper-tail mass. All summands are nonnegative.

For the first mixture of (3) with shift s>=1, multiplication by lambda(x+N) instead of r!/(N-1)! simply multiplies the whole normalized polynomial and W^s by (x+N)/N, giving W. The ell-degree bound increases by 1. The first mixture has total mass 1 and d_j<=alpha. Thus its deficit cost is <=min((s-1)/r,1)W, and each full-prefix index ell<=s-1 costs at most min(1,alpha ell)W/ell with degree <=n+ell+1.

For the second mixture of (3) at shift s+1, weights beta pi_i have mass beta<=2, and

    beta sum_(i:r-i<=k)pi_i
        <= min(beta,k L/(r+1)) <= min(2,k).             (7)

This is the union bound for the maximum of a uniform (L-1)-subset of {1,...,r} (subtract 1 to get i). The deficit cost is <=2 min(s/r,1)W, and full-prefix index ell<=s costs at most min(2,ell)W/ell with degree <=n+ell. Thus the total negative cross cost is <=coeff B W, where

    B=H_(s-1)+2H_s-1+min((s-1)/r,1)+2min(s/r,1).         (8)

At s=0, both cross mixtures are nonnegative (the unshifted G is A with constant 1/r; the shift-one G has no negative prefix). The normalized boundary contribution lambda[(x+r) sum d_j G_(r,j,0)+beta sum pi_i G_(r,i,1)] has constant 1. Combining it with (4) at i=n yields at least W', which dominates W/x. That pays the l=0 proper cost and proves the theorem for s=0.

## 4. Paying both cross mixtures for s>=1

Assume r>=9. When s>=12, the last diagonal alone, after spending its derivative surplus on l=0, pays the entire cross cost. At degrees b<=n, the proper normalized coefficient after the diagonal residual is at least (s+3)[x^b]W, before P and cross costs. By (8) and the diagonal P bound, the total cost is at most

    H_(s+1)+H_(s-1)+2H_s+2 <= s+3.                       (9)

At s=12 this is a finite rational check, and increments of the left side are 1/(s+2)+1/s+2/(s+1)<1 for all s>=12. For b>n set ell0=b-n, m=s+2-ell0>=0 if W has nonzero coefficient. The degree restrictions leave at most m diagonal P indices ell>=ell0 and m-1 indices in each of the two cross full prefixes (lower cutoffs ell0-1 and ell0, respectively, use zero if m=0). If ell0>=5, their combined cost is at most

    m [3/ell0+1/(ell0-1)] [x^b]W <= m [x^b]W.

The deficit cost is <=3[x^b]W, paid by the remaining n>=8 in the proper budget (m+n)[x^b]W. If ell0<=4, the global bound (9) is <=s+3<=m+n. Above degree N+1 all these positive-part bounds vanish. Constants of P cancel W'(0), cross negative costs have constant 0. This proves the claimed last-diagonal payment.

For 1<=s<=11 and L<=r-1, the last two diagonals i=n-1,n are unused by the l>=1 proper costs. The latter pays l=0 from its derivative surplus. Both retain their extra budget in (5), totaling at least 2 min(7,s+3-H_(s+1)) in normalized ratios. Since r>=9, (8) is at most

    H_(s-1)+2H_s-1+min((s-1)/9,1)+2min(s/9,1)
                         <= 2 min(7,s+3-H_(s+1)).        (10)

The eleven scalar inequalities are finite exact rational checks (see replay). Thus the negative cross budget (8) is paid by splitting B into two equal constant-ratio costs on these two diagonals. There is no comparison of arbitrary rational functions: the cross polynomial plus B W is nonnegative, and each normalized T_i after proper allocation minus (B/2)W_i is nonnegative. They are multiplied by their own positive polynomial cofactors in section 5.

For 1<=s<=11 and L=r, only the last diagonal is unused. But now alpha=r/(r^2-1)<=9/80, beta=r^2/(r^2-1)<=81/80. The second mixture is supported on i=r-2,r-1, with probabilities 1/r,(r-1)/r, respectively. Only the former has a deficit (d=2,j=1), so its total weighted deficit cost is <=beta W/r^2<=W/80. The first full-prefix cost is <= min(H_(s-1),alpha(s-1))W. Thus the diagonal P plus both cross negative costs are bounded globally by

    H_(s+1)+min(H_(s-1),(9/80)(s-1))+(81/80)H_s
                     +min((s-1)/9,1)+1/80 <= s+3.       (11)

The eleven scalar inequalities are exact rational checks. For b<=n this pays the costs from the last diagonal proper budget; at b>n use the same degree-cutoff argument as after (9) (ell0>=5, or ell0<=4). As before, leave W'-1 for the l=0 proper cost. This finishes all cases.

## 5. Clearing denominators and exact replay

By (1) the zeroth-order target determinant D0=c(0) prod_i h_i. For each i, D0/W_i is a polynomial with nonnegative coefficients: after deleting its corresponding norm, the remaining norms include one of degree at least s+r, which contains all factors of (x+s)_L because L<=r. Hence the allocations of proper costs in section 2, the single-last-diagonal cross payments in section 4, or the two-last-diagonal split in (10), give [a]D as a sum of nonnegative polynomial terms after exact multiplication by these cofactors. Homogeneity restores independent x,z. Integrality follows from the integer moment polynomials.

[Exact replay](../sims/ramanujan-affine-first-double-hole-agent4.py), using the all-single-hole checker, passes 702 shape-raising/Christoffel cross cases and 585 double-hole cases, every 2<=r<=10, 0<=s<=12, 2<=L<=r. It tests (2), the direct cofactor derivative (3), proper payments, negative prefix budgets, and the full normalized tangent; it also checks all finite scalar inequalities in (9)--(11). Only the explicit scalar checks are used by the unbounded proof. The low-rank checks do not substitute for the prior all-gap rank certificates.

## 6. Two-sided single holes when one omitted index is 1

For any formal moment sequence, Andreief plus the Littlewood--Richardson/Pieri identities express a Hankel minor as the functional on Vandermonde squared times the product of its two Schur factors, divided by r!. A one-hole list {0,...,r} minus {K} has Schur factor e_(r-K). Thus if one omitted index is 1, the factors are e_(r-1)e_E for E in [0,r]. At E=0 or r the previously proved single-hole result applies directly, with an additional shift for e_r. For 1<=E<=r-1, Pieri gives exactly

    e_(r-1)e_E = s_(2^(E-1),1^(r-E+1)) + s_(2^E,1^(r-E-1)).

The first term is e_r e_(E-1), i.e. a shifted single-hole determinant. The second is the width-two length-(r-1) family above with L=r-E+1. Both have nonnegative linear-a coefficients for every shift. Thus the corresponding entire two-sided one-hole family is proved as well, including transposes.

The unrestricted double-hole, general two-sided and arbitrary-gap linear-a question remains open, as does full affine HTP. Independent review, scoped external priority, and verified-original count are unchanged.

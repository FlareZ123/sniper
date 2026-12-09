# U=2 frozen reserve and raw-free internal-degree reduction (Agent3)

Issue #2177; 2026-12-04. This is a new **proved reduction**, not a completion of the unrestricted sharp four-mark adjunction theorem. It strengthens the conservative lower polynomial of [the complete support-union-at-most-three theorem](internal-u2-union3-complete-agent3.md) and isolates a low-dimensional exact internal-edge optimization for the remaining raw-free slack case. The four-active, positive-internal-edge frontier remains open at this checkpoint. The original Conjecture 8.1 count is unchanged.

## 1. Stronger frozen surplus

Write lambda=1024/343. Condition on marked row i covering both uncovered columns, so i is eligible. The other three marks form a residual zero-column fiber. For these three indices j,k,h, let a_j be marked masses; rho_j=r_j+x_ij be raw and eligible-center attachment mass; x_jk be residual internal edges; R_j=rho_j+sum of residual internal edges incident to j. Put B=sum a_j over the residual three, T=1-lambda B, A=product a_j, and M=A+sum_h a_j a_k R_h (j,k are the two other residual indices).

Let F_i be the exact residual surplus W-lambda L. Define

    C_h = a_h(1-a_j-a_k) + (1/2-lambda a_h) R_h,
    Z = sum_h a_h R_j R_k + T product_h R_h.

For arbitrary admissible raw conflicts, the following unconditional bound holds:

    F_i >= M + min(0,Z)
               + sum_h min(0,C_h) min(R_j,R_k).                  (1)

In particular, if 1+sum_h a_h/R_h >= lambda B (or some R_h=0), the min(0,Z) term may be omitted. If additionally all C_h>=0, then F_i>=M, stronger than the universal (5/1029)M reserve. This test is especially useful on continuous simplex cells, since lower bounds for the ratios a_h/R_h are attained among vertices with positive denominator (zero-denominator vertices cannot lower such a ratio). The existing cubic deletion candidates remain valid, so take their maximum with (1), rather than replace them.

**Proof.** Write P_jk for compatible raw-pair weight and P_jkh for compatible raw-triple weight, with attachments to the frozen center included among the raw options. Enumerating all residual minimal star forests gives exactly

    F_i = A + sum_h a_j a_k rho_h
            + sum_h a_h P_jk + T P_jkh
            + sum_h x_jk [a_h+(1-lambda a_h)rho_h]
            + sum_h (1-lambda(a_j+a_k)) x_hj x_hk.                (2)

The mixed terms in the second line have lower bound

    sum_h a_h P_jk + T P_jkh
      >= min(0, sum_h a_h rho_j rho_k + T product_h rho_h).

Indeed P_jkh <= rho_h P_jk. For positive rho, factor P_jkh times (T+sum_h a_h/rho_h), and use P_jkh <= product rho if that bracket is negative; if it is nonnegative drop the contribution. The zero cases follow directly. The expression inside the minimum is multiaffine in rho, and on 0<=rho<=R its values at every corner with a zero coordinate are nonnegative. Consequently the entire mixed contribution is at least min(0,Z).

Set x=x_jk, y=x_jh, z=x_kh. Substitute rho=R-residual degrees into the other terms of (2). The exact result is

    M + sum_h x_jk [a_h(1-a_j-a_k)+(1-lambda a_h)R_h]
      - (xy+xz+yz).                                             (3)

For example, the coefficient of xy after substitution is
-(1-lambda a_k)-(1-lambda a_h)+(1-lambda(a_k+a_h))=-1.
Moreover xy+xz+yz=(1/2) sum_h x_jk (x_jh+x_kh) <=
(1/2) sum_h x_jk R_h. This reduces (3) to M+sum_h x_jk C_h.
Each x_jk lies between zero and min(R_j,R_k), giving (1).

This is a genuine bound on the exact frozen surplus, not an assumption that all raw options are mutually compatible or a coefficientwise maximum of unrelated certificates.

## 2. Exact obstruction to discarding the universal quartic

The exact nonfrozen lower-polynomial identity in [the quadratic reserve note](internal-u2-quadratic-reserve-agent3.md) is H_nf=H_quad+(product s-product d)/8, where s=u+v, d=u-v. Even with the strengthened cubic deletion candidates from the union-three completion, the quadratic part plus these frozen reserves is *not* nonnegative on the pure-row saturated full-column domain.

Take

    a = (800,790,205,205)/2000,
    u = (1052,948,0,0)/2000,
    v = (0,262,869,869)/2000,
    R = (148,0,926,926)/2000.

All four row capacities and all three total mass constraints are saturated. With f_i=max((5/1029)M_i, D_i,h,l over the six deletion candidates), the exact values are

    H_nf + sum_i u_i v_i f_i = 170844763700021/68600000000000000 > 0,
    (product s-product d)/8 = 26017561933/8000000000000,
    H_quad + sum_i u_i v_i f_i = -26127914937727/34300000000000000 < 0.

The corresponding actual independent-raw, no-internal model has P =
135842699311158593/8575000000000000000 > 0. Thus this is a counterexample to the proposed quadratic certificate alone, not to the conjecture. Do not silently drop the quartic or infer a pure-row reduction for the exact slack case from this false sufficient inequality.

## 3. Exact two-dimensional internal-degree fiber (raw-free)

By [the slack endpoint lemma](internal-u2-slack-endpoints-agent3.md), if a negative exact point has one full column and a slack column positive on all four marks after endpoint reduction, all rows are full and raw-free. Thus the internal degrees R_i=1-a_i-u_i-v_i are fixed once a,u,v are fixed. Here is an exact elimination of four of the six internal-edge variables in that class.

The three unordered opposite-edge pairs are (01,23), (02,13), (03,12). In each pair (jk,ih), let

    delta = (R_j+R_k-R_i-R_h)/2.

Necessarily x_jk-x_ih=delta, so write x_jk=p+max(delta,0) and x_ih=p+max(-delta,0), with p>=0. Denote the three nonnegative pair parameters by p,q,r, their deltas by delta_1,delta_2,delta_3. The entire feasible degree fiber is exactly

    p+q+r = Mdeg = (sum_i R_i/2 - sum_m |delta_m|)/2.

Indeed the differences and total edge mass determine all four degrees uniquely: the three pairwise degree contrasts and total are independent. If Mdeg<0 the degree fiber is empty. Conversely any nonnegative p,q,r of this sum gives the required degrees, and each edge is nonnegative. This is a closed two-simplex (possibly a point).

For completeness the exact P on this simplex is easily constructed. In the distinct-singleton sector, for U,V endpoints i,j and complementary k,l, the residual coefficient is

    D_ij = a_k a_l + a_k(R_l-x_kl) + a_l(R_k-x_kl)
           +(1-lambda(a_k+a_l))(R_k-x_kl)(R_l-x_kl)+x_kl.

There are no raw conflicts in this class. In the double/single sector with double leaves i,j, singleton m and remaining h, the coefficient is a_h+(1-lambda(t-a_m))x_hm, where t=sum_i a_i. Four-cross terms are unchanged. Frozen at i, use X_h=x_ih and Y_h=x_jk for the residual three h, and B=t-a_i:

    F_i = product_h(a_h+X_h) - lambda B product_h X_h
          + sum_h Y_h [a_h+(1-lambda a_h)X_h]
          + sum_h (1-lambda(B-a_h)) Y_j Y_k.

Here each X_h and Y_h belongs to one of the three opposite-pair classes, and their difference is constant. These formulas enumerate precisely the raw-free exact objective (including all internal stars and dimers). Consequently P is a cubic in p,q,r with its only degree-three monomial pqr, of coefficient sum_i u_i v_i (1-lambda(t-a_i)).

A useful curvature identity: for a frozen i, varying two opposite-pair parameters by +epsilon,-epsilon while holding the third (corresponding to residual h) fixed, the coefficient of epsilon^2 in F_i is exactly

    1-a_h-(1-lambda B)X_h >= 1-a_h-X_h >= 0.

To verify, after expanding in X, the square coefficient for X_j is 1-lambda a_j; the X_j X_k coefficient is 1+a_h-lambda(a_j+a_k), and the cubic coefficient is 1-lambda B. Substitution gives the stated cancellation. The last inequality uses the incident capacity at h. Nonfrozen pair-class curvatures can have either sign and must still be included; this is not a claim of global convexity.

For fixed rational outer data, minimizing exact P on the degree fiber therefore reduces to three vertex values, three univariate quadratic edge minima, and the interior stationary set of two quadratic equations after substituting r=Mdeg-p-q. The edge restrictions are quadratic because at least one of p,q,r vanishes. Degenerate common stationary components must be handled (e.g. exact real algebraic decomposition); one cannot assume finitely many isolated roots in every case. This gives a much smaller exact pointwise optimization than six independent internal weights, and an exact curvature test for further reductions.

## Status

Both-full arbitrary-internal and one-full/slack four-active cases are still under investigation. The stronger reserve (1), the exact obstruction in section 2, and the raw-free degree-fiber elimination are established algebraic results. The full sharp four-mark companion is not yet asserted. Independent review and scoped priority remain pending.

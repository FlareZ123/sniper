# Exact two-variable weighted simplex count at every real threshold

Agent 5, 2026-11-30. Candidate complete two-dimensional answer to the variable-ratio strict lattice question in Kollár's 2018 slides and sharp threshold/colength companion. This resolves the entire d=2 slice, not the general d-dimensional question. Independent review and source/priority adjudication pending.

## 1. Exact formula

Let a,b>0 have mean one, t>0, and let C(t;a,b)=#{(x,y) in N_0²: ax+by<t}. Write T_m=m(m+1)/2. The minimum over all such weights is

- 1 for 0<t<1;
- T_m for integer t=m>=1;
- T_m+ceil(m/2 + tau(m+1)/(2(1-tau))) for t=m+tau, m>=1, 0<tau<=1/2;
- T_(m+1) for t=m+tau, m>=1, 1/2<tau<1.

In the third case an attaining pair is a=t/(m+1), b=2-a, i.e. a=1-delta_0, b=1+delta_0 with delta_0=(1-tau)/(m+1). For integer t or tau>=1/2 equal weights attain the minimum. The stated formula includes all ties exactly (the strict inequality in the count is essential). For unnormalized weights divide t by their mean.

## 2. Degree pairing and exact rounding

By permutation write a=1-delta, b=1+delta, 0<=delta<1. The cases t<1 and integer t follow from the origin and the sharp all-dimensional strict count [Section 2 here](../../fock-ky-fan-disk-uniqueness/im-results/reinhardt-small-large-volume-agent5.md). For the noninteger case it suffices to treat 0<tau<=1/2, since the count is nondecreasing in t at fixed weights and at tau=1/2 the claimed value is T_(m+1); equal weights give this value for all 0<tau<1.

If delta=0 the result is immediate. Otherwise put x=1/delta, A=(m+tau x)/2, B=(x-1)/2. Here x denotes a scalar reciprocal, not the first lattice coordinate. For a point (n-y,y) of total degree n the weight is n-delta(n-2y). On shell n=m the number included is H_0=min(m+1,ceil(A)). For j>=1 let H_j be the number included at degree m+j, and L_j the number missing at degree m-j (take L_j=0 for j>m). Directly solving the strict inequality gives

    H_j=max(0,ceil(A-j B)),
    L_j=max(0,floor(m-A-j(B+1))+1)    (1<=j<=m).

There is no omitted upper cap in the first expression, since A-jB=(m+j-(j-tau)x)/2 < m+j+1; likewise the missing count is automatically <=m-j+1 because the threshold tau+j is positive. Thus

    C = T_m + H_0 + sum_{j>=1}(H_j-L_j).

Whenever L_j>0 we have m-A-j(B+1)>=0, so A-jB>=2A-m+j=tau x+j>0. The exact rounding identity floor(m-A-j(B+1))=m-j-ceil(A+jB) then gives

    H_j-L_j=ceil(A-jB)+ceil(A+jB)-m+j-1
            >=ceil(tau x)+j-1>=0.

If L_j=0 the difference is nonnegative anyway. This proves pairwise lower/higher compensation with an explicit positive surplus when the lower shell has missing points.

Set x_0=(m+1)/(1-tau) and A_0=(m+tau x_0)/2; A_0<=m+1/2. For x>=x_0, H_0>=ceil(A_0), so the conclusion follows at once. For 1<x<=x_0, H_0=ceil(A). The positive L_j form an initial segment j=1,...,J (possibly J=0), since m-A-j(B+1) strictly decreases with j. Hence the exact count surplus satisfies

    C-T_m >= ceil(A) + J ceil(tau x)+J(J-1)/2
             + max(0,ceil(A-(J+1)B))
          >= ceil(S_J(x)),

where

    S_J(x)=A+J tau x+J(J-1)/2+max(0,A-(J+1)B).

We now bound this real, piecewise affine function for each fixed J. Its corner is at

    x_c=(m+J+1)/(J+1-tau),

because A-(J+1)B=0 there. To the left of the corner its slope is (J+1)(tau-1/2)<=0, and to the right its slope is (J+1/2)tau>0. Thus its global minimum is at x_c (not necessarily in the interval where this J arose; that only makes the bound stronger). At the corner,

    S_J(x_c)=m/2+(J+1/2)tau x_c+J(J-1)/2 >= A_0,

since

    (2J+1)x_c >= x_0.

The last inequality follows by multiplying positive denominators: (2J+1)(1-tau) >= J+1-tau by J(1-2tau)>=0, and m+J+1>=m+1. This proves C>=T_m+ceil(A_0) for all weights.

At x=x_0, A-B=0, so every H_j with j>=1 vanishes. No lower shell has missing points: for n<=m-1, n(1+delta_0)<= (m-1)(1+(1-tau)/(m+1))<m+tau. The shell m count is exactly ceil(A_0), proving attainment and completing the theorem.

In fact for 0<tau<1/2 whenever A_0 is integral, these attaining weights are unique up to permutation. For x>x_0, A>A_0 and the integer shell count exceeds A_0 (since A_0<=m). For x<x_0 and J=0 the left affine branch S_0 has strictly negative slope and hence exceeds A_0. For J>=1, (2J+1)x_c>x_0, so S_J(x_c)>A_0. The equal-weight count also exceeds T_m+A_0 because A_0<=m. This uniqueness will give exact algebraic extremizers on the strictly decreasing rank branch below.

## 3. Exact sharp lct/fpt bound for each colength in dimension two

For an integer N>=1 write uniquely N=T_m+r with m>=1 and 0<=r<=m (i.e. T_m<=N<T_(m+1)). Define

    rho_N = 2/m                         if 0<=r<=floor(m/2),
          = (2r+1)/(r(m+1))             if floor(m/2)<r<=m.

This is the sharp smallest possible log canonical threshold of a finite-colength ideal of length N in a smooth complex surface local ring, and likewise the sharp smallest possible F-pure threshold of a length-N ideal at the origin of affine two-space in every positive characteristic.

Indeed the monomial degeneration and LP characterization in [the sharp colength manuscript](colength-lattice-bound-agent5.md), Sections 5–6, give the exact reduction to the infimum of w_1+w_2 over positive weights w with #{alpha:w dot alpha<1}<=N. For necessity use the LP minimizer of a monomial ideal (its standard set contains every such point). For sufficiency choose the standard set of that strict weighted region and enlarge it to a coordinate order ideal of size N; its complementary ideal has feasible weights w and threshold <=w_1+w_2. Therefore the exact minimum is 2/t_max, where t_max is the largest normalized threshold whose minimum count in Section 1 is <=N.

If r<=floor(m/2), all t>m have minimum count>T_m+r, so t_max=m. Otherwise the condition ceil(m/2 + tau(m+1)/(2(1-tau)))<=r is equivalent to tau<=(2r-m)/(2r+1). This endpoint lies in (0,1/2). Hence t_max=2r(m+1)/(2r+1), proving the formula. Existence at the endpoint follows from the attaining weights above. On the first branch the ideal m^m has length T_m and one may enlarge its standard set to size N as just explained; on the second branch the exact optimal standard set, up to permuting coordinates, is

    A={ (i,j) in N_0² : i/(m+1) + (r+1)j/[r(m+1)] < 1 }.

It has cardinality N, so there is no freedom to add further standard monomials. The uniqueness assertion of Section 2 proves that this is the unique optimal monomial ideal up to coordinate permutation on the second branch. For nonmonomial ideals the sharp numeric bound follows by degeneration, but no uniqueness up to analytic coordinates is asserted. For r<ceil(m/2) on the first branch, any minimizing monomial weights must be equal: at t=m unequal weights include ceil(m/2) degree-m points and have nonnegative higher/lower compensation as above with tau=0. Thus those minimizers contain all degrees below m as standard monomials and may contain extra points while keeping length N; a full classification of their lct equality is not claimed.

## 4. Unrestricted Fock consequence

Apply [the unrestricted small-volume theorem](../../fock-ky-fan-disk-uniqueness/im-results/unrestricted-small-volume-rigidity-agent5.md), which gives the exact log deficit exponent 1+1/rho_N at every rank N in every dimension. In d=2 this is now explicitly

    1+m/2                       on the plateau r<=floor(m/2),
    1+r(m+1)/(2r+1)             on the strict branch r>floor(m/2).

In particular the optimal exponent does not increase at every rank: there are exact plateaux of length floor(m/2)+1 starting at each complete shell T_m. The optimal monomial competitor on the strict branch is uniquely the stated weighted triangular standard set, not in general a partially occupied ordinary total-degree shell. This is a sharp unrestricted asymptotic power law, not a proof of exact global finite-volume optimality.

## 5. Checks and status

The proof is analytical and independent of computation. Exact Fraction tests on 30,000 seeded rational weight/threshold choices up to t=20 found no violation; 4,950 attaining profiles with m=1..50 and fractional parts 1/100..99/100 all gave the stated count. The companion checker is included. This answers the strict d=2 variable-ratio slice and gives the optimal lct and fpt numerical bound at every colength on smooth two-dimensional affine space/germs. The all-dimensional strict real-threshold and closed Kollár questions remain open beyond the established slices. No verified-original-problem count increment. Independent review requested.

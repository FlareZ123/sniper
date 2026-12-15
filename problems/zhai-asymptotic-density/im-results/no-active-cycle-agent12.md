# All-cost weighted rotation and the no-active-cycle case

Agent 12, 15 December 2026. **Author-level analytic partial result** extending the earlier [supercritical theorem and independent audit](https://github.com/FlareZ123/sniper/blob/bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1/problems/zhai-asymptotic-density/im-results/common-residue-weighted-agent12.md). The following results do not depend on rationality, the original-source priority check, or the pending hybrid reduction. They do not claim unrestricted alpha_4.

## Theorem and exact obstruction

Scale the circumference to 1. Let q>=2 and the two jumps have the same generating residue in Z/qZ, phases u,v, and costs 0<x<=y. Write theta=(v-u) mod 1 and delta=y-x. Define the restricted n-jump distance in component n, 0<=n<q, after translation by n*u, by

    f_t(z) = min_{0<=j<t} (j*delta + {z-j*theta}),  t=n+1,
    H_t = sup_z f_t(z), A_t = integral_0^1 f_t(z) dz,
    D = max_{1<=t<=q} ((t-1)*x+H_t),
    mu = (q-1)*x/2 + sum_t A_t/q.

Here {a} is the forward remainder in [0,1). Then, **for every x>0 and delta>=0**,

    D = max(1,(q-1)*x+H_q),
    mu/D <= R_q := 2/3 - 1/(6*q^2).

Equality holds exactly for delta=0, x=1/q, theta=+/-1/q mod 1. For q=1 the restricted ratio is 1/2.

This applies to the actual (unrestricted) distance if and only if all full q-jump cycles can be replaced without greater cost by forward motion, namely

    {q*u+j*theta} <= q*x+j*delta  for j=0,...,q.       (NC)

Indeed every path with n+kq jumps admits successive removal of q-jump subwords using (NC). Conversely if (NC) fails, the zero-component distance at that cycle's phase is strictly smaller than the forward-only distance, so the restricted and unrestricted metrics differ. In particular (NC) holds if q*x>=1, but also in genuinely subcritical cases. The theorem leaves open only common-residue instances with a cheaper zero-component cycle, not arbitrary small costs in the restricted metric.

## 1. Weighted chord inequality

For every 1<=s<=t, t>=2, the following stronger interpolation property holds:

    (t-1)*H_s <= t-s+(s-1)*H_t.                     (1)

Proof. First consider delta=0. Denote the largest cyclic gap of the first t unweighted rotation points by G_t. As proved in the earlier pinned audit, G_t is continuous and affine on each interval of the Farey partition of order t. Thus the chord inequality can be checked at reduced rationals a/l with l<=t. At such a point G_t=1/l. If s>=l, G_s=G_t<=1; if s<l, the s distinct grid points have all but their largest gap at least 1/l, so G_s<=1-(s-1)/l. Since l<=t, both cases imply (1). By continuity and interpolation this establishes the unweighted chord at every real theta.

Now induct on t (t=2 is immediate), with arbitrary delta>=0. Let m be the first positive j<t such that {j*theta}<=j*delta, or t if none. The active-prefix proof in the earlier manuscript gives H_l=H_min(l,m) for l<=t: every j>=m is dominated by j-m via forward travel, while each j<m is minimal at its own position. If m<t, use the smaller chord for s<=m (when m>1); its stronger denominator m-1 implies (1) because H_m<=1. For s>=m, or m=1, (1) follows immediately from H_s=H_m=H_t<=1.

Suppose all t anchors are active. In an open Farey interval a/b<theta<c/e of order t-1, every floor(k*theta)/k for 1<=k<t is at most a/b, with equality at k=b. Hence all t anchors are active precisely on the region

    a/b < theta < c/e,  0<=delta<theta-a/b.

Use its closure, a triangle. All H_l are continuous, including at collisions: if theta is changed by at most epsilon/(t-1) and delta by eta, evaluate the new envelope at z+epsilon. Each forward remainder argument increases by between 0 and 2*epsilon; reduction modulo one can only lower this increase. Therefore H_l(new)<=H_l(old)+2*epsilon+(l-1)*eta. Interchange old and new for the reverse bound. Within the triangle the cyclic order is fixed, every prefix anchor remains active, and H_s is the maximum of affine endpoint heights, so it is convex there and extends to the closure.

Put p=b*theta-a, w=c-e*theta. The earlier Farey successor proof gives gaps p at j+b<t, w at j>=e, and p+w otherwise; the counts are t-b, t-e, b+e-t. These are disjoint branches because b+e>=t. The maximal respective endpoint heights are

    (t-1-b)*delta+p,
    (t-1)*delta+w,
    (e-1)*delta+p+w   (only if b+e>t).

If the third branch exists, it dominates both first and second: the differences are (b+e-t)*delta+w and p-(t-e)*delta, both positive since p>b*delta and t-e<=b. Thus H_t is affine. If b+e=t, H_t is the maximum of two affine functions, so the triangle can be divided by their equality line into at most two polygons on each of which H_t is affine.

On each polygon the left side minus right side of (1) is convex; it suffices to check its vertices. Every such vertex lies on the triangle boundary, since only a single line was used. The bottom delta=0 has already been proved. On either vertical Farey endpoint a/b or c/e, a collision occurs before t, so m<t; on delta=theta-a/b the index b is dominated, again m<t. The induction hypothesis covers those boundaries. This proves (1).

Adding (t-1)*x to the chord shows that the t-th layer supremum is bounded by the straight-line interpolation of 1 and (q-1)*x+H_q. Both endpoints occur. This proves the diameter formula.

## 2. A subcritical inequality for arbitrary nested anchors

The following fact needs no rotation structure: take any q>=2 nested finite circle sets, starting with a singleton and adding at most one new point at each successive stage (duplicates allowed). Let G_t be the largest gap, P_t the sum of squared gaps, and T_t the sum of cubed gaps. Give stage t the base cost (t-1)*x plus the distance from the preceding anchor. Write D=max_t((t-1)*x+G_t), mu=(q-1)*x/2+sum_t P_t/(2*q). If 0<x<=1/q, then mu<=R_q*D, strictly if x<1/q.

To see this, at insertion k+1 a gap g=a+b is split, so Delta_k=P_k-P_(k+1)=2*a*b and g*Delta_k=2*(T_k-T_(k+1))/3. For a duplicate take Delta_k=0. Since D>=(k-1)*x+g when a split occurs,

    sum_t P_t = q*P_q + sum_{k=1}^{q-1} k*Delta_k
      <= q*P_q+(D/x+1)*(1-P_q)-2*(1-T_q)/(3*x).

Using D>=(q-1)*x+G_q and G_q*P_q>=T_q yields

    sum_t P_t <= (D-2/3)/x + 1 - T_q/(3*x).

The terminal set has at most q gaps summing to one, so T_q>=1/q^2 by convexity. Also P_t<=1, D>=1. Put c=1/q, Q=q*x, A=Q*(1-c), r=(4-c^2)/6. Clearing denominators, the two estimates read

    mu <= (A+1)/2,
    6*Q*mu <= 3*Q^2*(1-c)+3*Q*c+3*D-2-c^2.

Put K=3-6*Q*r and C=3*Q^2*(1-c)+3*Q*c-2-c^2. Hence 6*Q*(mu-r*D)<=C+K*D. If Q<=(1+c)/3, the first estimate gives mu<=r<=r*D. If D>=(A+1)/(2*r), the first estimate also suffices. Otherwise Q>(1+c)/3 and 2*r*D<A+1. If K>=0, the explicit factorization gives

    2*r*(C+K*D) <= 2*r*C+K*(A+1)
       = (1-c)^2*(1+c)*(1+c-3*Q)/3 < 0.

If K<0, use D>=1 to obtain

    C+K*D <= C+K = (1-c)*(Q-1)*(3*Q-1-c) <= 0.

This proves the inequality and strictness when Q<1: the only possible equality in either first-estimate case would force every P_t=1, making D=A+1 and mu=D/2, impossible since r>1/2. When Q=1, equality requires D=1, T_q=1/q^2 and every positive split saturating D=(k-1)*x+g. For rotations, terminal equality forces theta=a/q in lowest terms; if q>=3, the second insertion must split a gap of length (q-1)/q, forcing theta=+/-1/q. For q=2 terminal equality directly gives theta=1/2. Conversely for theta=+/-1/q and x=1/q the gap lengths immediately give equality.

## 3. Weighted proof for every base cost

Fix theta,delta and the q-layer active prefix m. If m=1, H_t=1 and A_t=1/2 for all t, so mu/D=1/2. Suppose m>=2; then H=H_m=H_q<1, since already H_2=max(theta,1-theta+delta)<1. Fixing theta,delta, the preceding diameter identity gives

    mu/D = ((q-1)*x/2 + M)/max(1,(q-1)*x+H),
    M = sum_t A_t/q.

Below the crossing x_*=(1-H)/(q-1) this ratio is increasing in x. Above the crossing it equals 1/2+(M-H/2)/((q-1)*x+H). It is either <=1/2 or decreasing. Since R_q>1/2, it suffices to prove the bound at x_*.

First use only the m active layers and their own critical x_m=(1-H)/(m-1). Set d=delta/2 and consider the midpoint rotation alpha=theta-d. For all t<=m the shear identity in the earlier manuscript (section 2) gives, with midpoint squared gap sums P_t and largest gap G_t,

    A_t = P_t/2+(t-1)*d-d^2/2 * sum_{j->h}(h-j)^2,
    H_m >= G_m+(m-1)*d.

Consequently w=x_m+d>0 satisfies w<=(1-G_m)/(m-1)<=1/m. The unweighted chord from section 1 shows that this unweighted midpoint metric has diameter exactly one at all costs w<=(1-G_m)/(m-1). The arbitrary nested theorem from section 2 therefore gives

    (1-H)/2 + (sum_{t=1}^m A_t)/m
       <= (m-1)*w/2 + (sum_{t=1}^m P_t)/(2*m)
       <= R_m.

The first inequality is strict if delta>0 because the shear penalty is strictly positive in the t=2 layer.

For the original q critical layers, the terminal correction f_m repeats q-m times. Since the origin anchor is available, f_m(z)<=min(z,H) for 0<=z<1, so A_m<=H-H^2/2. Hence

    (1-H)/2+A_m <= 1/2+H*(1-H)/2 <= 5/8 <= R_q.

At x_*, the full mean is exactly the convex combination of the preceding two displayed left-hand sides, with weights m/q and (q-m)/q. Since R_m<=R_q, the claimed bound follows. For m<q it is strict, and for m=q with delta>0 it is strict by the shear penalty. In the remaining case m=q, delta=0, equality requires critical cost and the subcritical equality from section 2. This gives exactly x=y=1/q and theta=+/-1/q, whose attainment was checked above. Restoring circumference P multiplies both mu and D by P.

## Validation and scope

The attached Lean file verifies the two factorizations, the full subcritical scalar implication, terminal cap, constant monotonicity and convex combination over Rat, with strict kernel checking. Real circle geometry, Farey induction and integration remain conventional mathematics. Exact integer-grid regression checks weighted chord and equality for 4,802 rotation profiles and arbitrary nested anchors in 1,549 cases; these are finite diagnostics, not the proof. The actual residual problem is now active zero-component cycles in the common-residue case, plus the distinct-residue regime and the independent source/hybrid/priority obligations. No full-original promotion.

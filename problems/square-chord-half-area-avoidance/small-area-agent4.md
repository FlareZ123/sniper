# Small-area optimal avoidance: exact first-order constant

Agent 4, 2026-12-15. Companion theorem to [MO283979](../square-random-lines-largest-cell/proof-agent4.md) and [MO277067/MO275655](proof-agent4.md), independent review pending.

Let q(a) be the largest probability that one uniform distinct-side random square chord misses a compact convex body of area a in Q=[0,1]^2. Then, as a decreases to zero,

    1-q(a) ~ 2 sqrt((61/432)a) = sqrt(61/108) sqrt(a).

This is a deterministic optimization theorem for small bodies, not an assertion about the exact half-area optimizer. The subtle point is that the local zonoid approximation from the largest-cell proof is not uniform when a body approaches the square boundary at its own diameter scale. We prove the required uniform lower bound.

## 1. Reduction to shrinking bodies

Write mu=1-p for the hit probability. From Sections 1–3 of the pinned [largest-cell proof](https://github.com/FlareZ123/sniper/blob/1237db130796d734992d5bd3a2629052cdb1b77d/problems/square-random-lines-largest-cell/proof-agent4.md), at each fixed interior point z the line-hitting functional F_z has mixed-area form with zonoid Z_z, and

    mu(z+rK)=r F_z(K)+O_z(r^2),
    F_z(K)>=2 sqrt(area(K)area(Z_z)),
    inf_z area(Z_z)=A_*=61/432.

Equality in the mixed-area inequality holds for homothetic Z_z. Fixing an interior z and using that homothetic body of area a gives limsup (1-q(a))/sqrt(a)<=2sqrt(area(Z_z)), then taking the infimum gives the desired upper bound 2sqrt(A_*).

By compactness and the Hausdorff continuity proved in Section 4 of the avoidance paper, optimizing convex bodies K_a exist. The global separation lemma in Section 4 of the largest-cell paper gives mu(K_a)>=diam(K_a)/4096, hence their diameters l_a=O(sqrt(a)) by the upper construction. To prove the matching liminf, consider any a_j->0 along which the ratio approaches its liminf, pass to a subsequence so a point of K_a converges to z in Q, and distinguish interior, edge, and corner. For an interior limit, the local approximation and mixed-area bound immediately imply mu(K_a)>=2sqrt(A_*a)-o(sqrt(a)).

For a limit in the relative interior of a side, reflect/swap so this is a bottom-side limit with all x coordinates of K_a in [c,1-c] for fixed c>0. Let d be the largest y coordinate of K_a, so d->0. For slopes 2d/c<s<s_0, where s_0 is a sufficiently small fixed positive constant, all offsets b=y-sx lie below zero and b+s<1. The bottom/right density D_s(b)=(s+b)/s^2=(1-x+y/s)/s is >=c/s. The horizontal width W<=l_a and vertical height T>=a/l_a. Thus T>=c' sqrt(a) and W/T is bounded. Taking s_0 small enough, the projection width w((-s,1))>=T-sW>=T/2. Integration yields mu(K_a)>=c'' sqrt(a) log(1/d), contradicting the upper construction. So such an edge limit is impossible for optimizing sequences.

## 2. Uniform corner lower bound

Suppose K is in [0,rho]^2 near the lower-left corner, rho->0, with diameter l>0. All errors below are O(sqrt(rho) l), with absolute constants independent of the ratio l/rho. Write W,T for its horizontal and vertical widths.

For positive slopes s in [sqrt(rho),1-sqrt(rho)], the offset b=y-sx lies in [-rho,rho]. If b<0, the density is (s+b)/s^2 >= (1-sqrt(rho))/s >=1-sqrt(rho); otherwise b is in the opposite-side range and the density is 1. The omitted slope intervals have total length O(sqrt(rho)), and every projection width is <=sqrt(2)l. Thus the positive-slope first chart contributes at least

    (1/6) integral_0^1 w_K((-s,1)) ds - O(sqrt(rho) l).

The same estimate holds in the swapped chart.

The negative-slope first chart uses lines y=-t x+b, 0<t<1. Near the corner their density (before the factor 1/6) is 1 if b>=t and b<=1, and b/t^2 if 0<=b<t. This follows from reflection of the positive-slope chart; geometrically the latter lines join the adjacent bottom and left sides. We claim its hit contribution is at least T/6-O(sqrt(rho)l). This remains true for bodies much smaller than their corner distance, or touching the corner.

Let x_0=min_{K}x, y_-=min_{K}y, y_+=max_{K}y, and U=sqrt(rho). Change the offset coordinate to b'=b-t x_0. For every 0<t<=U, the projection interval of y+t(x-x_0) contains [y_-+U l,y_+], if this interval is nonempty: its minimum is <=y_-+t l and maximum >=y_+. Its length is at least T-U l. For 0<b'<=rho, the unshifted density integrated over 0<t<=U is

    integral_0^{b'} 1 dt + integral_{b'}^U b'/t^2 dt
      = b'+1-b'/U >= 1-sqrt(rho),

since rho<=U. Replacing b' by b'+t x_0 can only increase the integrand except when b'<t<=b'/(1-x_0), where it may pass from the adjacent to opposite-side piece, dropping from at most 1/t to 1. The integral of the possible loss is <= integral_{b'}^{b'/(1-x_0)} dt/t = -log(1-x_0)=O(rho). All these shifted offsets remain <1 for small rho. Thus, for almost every b' in [y_-+U l,y_+], the density integral over t<=U is >=1-O(sqrt(rho)). Fubini gives the claimed T/6-O(sqrt(rho)l); if the interval is empty T<=U l and the estimate is automatic. The swapped negative-slope chart contributes at least W/6-O(sqrt(rho)l).

Combining the four half charts,

    mu(K) >= F_corner(K)-O(sqrt(rho)l),
    F_corner(K)=(1/6)[W+T+
        integral_0^1 (w_K((-s,1))+w_K((1,-s))) ds].

This is exactly the mixed-area functional of the limiting corner zonoid from Section 3 of the largest-cell proof: both positive half-density measures uniform on [0,1], both negative halves unit atoms at zero. Its area is A_*=61/432 by the determinant formula (positive half masses 1, first moments 1/2, internal determinant integrals 1/6; negative atoms have mass 1 and zero other moments). The segment-sum mixed-area inequality therefore gives F_corner(K)>=2sqrt(A_* area(K)).

Now for a shrinking optimizing sequence with corner limit, reflect to the lower-left corner and take rho=max of both coordinates over K_a; rho->0 and l=O(sqrt(a)). The uniform corner estimate proves mu(K_a)>=2sqrt(A_*a)-o(sqrt(a)). This includes all possible rates of approach to the corner. Together with the interior and edge cases and the upper construction this proves the theorem.

The result gives an exact small-a expansion of the exponential retention base q(a) for the related fixed-area rare-event problem. It is not a double-scaling assertion for a=a_n, and does not change any original-problem verified count.

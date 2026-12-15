# Exact shallow transition for every required light count (A92)

**Author-level analytic theorem; independent mathematical review and scoped quantitative priority pending.** This extends A70's independently derived [one-light theorem](exact-shallow-threshold-agent70.md) at every shallow length and [all-delta theorem at length m+1](exact-m-plus-one-all-delta-agent70.md) to every light count at every shallow length. Their original special-case proofs and A70's rational Lean certificate retain credit. The earlier A92 [sufficient strip](exact-transition-m-plus-one-agent92.md) is subsumed in this range. The original MO506593 answer remains prior-implied; no new original-problem count.

## Exact criterion

Take integers m>=2, 1<=r<m, n=m+r, 0<e<1 and 0<delta<1. Put

    a=e/m, lambda=1-a, eta=1-e, b=m-r,
    L=ceil(n*(1-delta)), R_q=lambda^q/(lambda^q-eta)  (1<=q<=r).

The denominator is positive: Bernoulli gives lambda^q>=1-q*a>1-m*a=eta. Define M_L by these cases:

* L=n: M_L=n.
* L=n-1: M_L=r+1/a.
* 1<=L<=n-2: M_L is the maximum of the following available values:
  - S=2/a-b (always);
  - A=(L-1)+1/a+[1-(m-r+L-1)*a]*R_(r-L+1)/a (when L<=r);
  - B=1/a+(1-b*a)*R_(r-L)/a (when L<r).

If e*m>=m-1, a positive delta-sparse n-tuple avoiding every e-sparse grouping into exactly m equal adjacent blocks exists **if and only if delta>n/M_L**. This criterion is exact at equality and holds for real thresholds and positive integer input. For n=m in this range, feasibility iff delta>e (the one-heavy construction works since delta*m>m-1>=1). Thus all lengths m<=n<2m are decided by O(m) explicit scalar tests, including regimes with more than one required light entry. If none works, the minimum length is at least 2m. No claim is made for n>=2m, where additional grouping widths occur.

In fact the extremal mass formula for M_L below holds for all 0<e<1; only its identification with literal weak avoidance uses e*m>=m-1.

## Extremal formulation and upper bound

For z=(z_0,...,z_(n-1)) positive let S_h=sum(z_h,...,z_(h+m-1)) for h=0,...,r. Consider the homogeneous condition

    z_i >= a*S_h  whenever h<=i<h+m.                         (1)

We prove that the greatest total mass T=sum(z) under (1) and at least L coordinates <=1 is M_L, and is attained by positive tuples. Call a coordinate <=1 capped. A window containing a capped coordinate has mass at most 1/a. The left tail consists of indices 0,...,r-1, the common core r,...,m-1 has size b, and the right tail is m,...,m+r-1.

If L=n, T<=n. If L=n-1, either all coordinates are capped or a window containing the single uncapped coordinate contains a capped coordinate as m>=2; the r omitted coordinates are capped. Consequently T<=r+1/a. Both bounds are attained, as shown below. Henceforth L<=n-2.

**Case S: both endpoint windows contain capped coordinates.** Set H=max(S_0,S_r). The common core has total mass C>=b*a*H, since each core entry lies in both windows. Therefore

    T=S_0+S_r-C <= (2-b*a)*H <= 2/a-b.

**One-sided case:** otherwise all capped coordinates are confined to one tail. By reflection suppose the left tail contains them. Let j be the last capped index, so L-1<=j<r. The windows starting at 0 and j contain z_j, giving S_0,S_j<=1/a. Write q=r-j, c=m-q=b+j, and V for the mass of the c entries shared by windows j and r (indices r,...,j+m-1). Every such entry is at least a*S_r, hence V>=c*a*S_r.

For t=0,...,q put P_t=sum(z_j,...,z_(j+t-1)), with P_0=0. The t entries entering the window as it shifts from j to j+t are in the right endpoint window, so they have total at least t*a*S_r. By (1), for t<q,

    P_(t+1) >= lambda*P_t + a*S_j + t*a^2*S_r.

Induction yields

    P_t >= t*a*S_r + (1-lambda^t)*(S_j-S_r).                  (2)

Indeed substitution of the preceding RHS uses lambda+a=1. At t=q, S_j=P_q+V, so

    S_j >= m*a*S_r + (1-lambda^q)*(S_j-S_r),
    lambda^q*S_j >= (lambda^q-eta)*S_r,
    S_r <= R_q*S_j <= R_q/a.                                 (3)

If j=L-1, all j preceding entries must be capped; their total is at most j. The union of windows j and r is the suffix after those j entries and their intersection has mass V. Thus

    T <= j+S_j+(1-c*a)*S_r
      <= j+1/a+(1-c*a)*R_q/a = A.

If j>=L, use the union of windows 0 and r and its b-entry core instead:

    T <= S_0+(1-b*a)*S_r
      <= 1/a+(1-b*a)*R_q/a
      <= 1/a+(1-b*a)*R_(r-L)/a = B.

The last inequality holds because q<=r-L and R_q is increasing in q: lambda^q decreases, and R_q=1+eta/(lambda^q-eta). This case requires L<r. These are exhaustive even when more than L entries are capped. No assumption on which endpoint window is largest was used.

## Attainment of each available bound

For L=n use all ones. For L=n-1 take one entry equal to 1/a-(m-1)>1 and every other entry 1. Every length-m window has mass m or 1/a, so (1) holds and T=r+1/a.

For S, set z_0=z_m=1/a-(m-1) and all other entries 1. Every length-m window contains exactly one of these two elevated entries (r<m), so its mass is 1/a and (1) holds. There are n-2 capped entries and T=2/a-b.

For A use j=L-1; for B use j=L (which is positive). In either case q=r-j, choose

    U=1/a, W=R_q/a, y=a*W=R_q>1.
    z_(j+t)=y+(1-y)*lambda^t           (0<=t<q).
    z_i=y                              (r<=i<n-1).
    z_(n-1)=y+lambda^q*(W-U).

For the j preceding left-tail coordinates use all ones in case A. In case B set z_0=j*y-(j-1), and z_1,...,z_(j-1)=1. (If j=1, only z_0=y.) Thus the preceding total is j in A, j*y in B. All entries are positive and at least one; there are at least L coordinates equal to one, including z_j=1 (A has j+1 and B has j).

The last window has m-1 entries y and the elevated final entry. Its mass is

    m*y+lambda^q*(W-U)
      = e*W+lambda^q*(W-U) = W,

where the last equality is (lambda^q-eta)*W=lambda^q*U. The window j has mass

    m*y+(1-y)*(1-lambda^q)/a = U

by the same identity. For j<=h<r, shifting adds y and removes a ramp entry, giving exactly

    S_h=W+(U-W)*lambda^(h-j),   z_h=a*S_h.

These masses increase from U to at most W. Each ramp entry z_i is therefore at least a times the mass of every later-starting-in-the-prefix window that contains it (whose start is <=i). For h<j, the mass is S_h=U+sum_(i=h)^(j-1)(z_i-y). In A every suffix sum in the prefix is <=(j-h)*y; in B the whole prefix has mass j*y and every proper suffix consists of ones. Hence S_h<=U for all h<j. All preceding entries are >=1=a*U; all remaining core/right entries are >=y=a*W. Consequently every entry of every window satisfies (1).

The q-entry ramp and the c common entries have mass U in window j. The c common entries have mass c*y, the b core entries mass b*y. In A, T=j+U+(1-c*a)*W=A. In B, S_0=U by the prefix choice, and T=U+(1-b*a)*W=B. Thus every displayed available value is attained; taking the maximum completes the extremal mass theorem.

## Strict sparse-count threshold and comparison to earlier results

For n<2m all grouping widths are one. If e*m>=m-1, the integer count of heavy entries in an avoiding window must exceed e*m, so all m entries are heavy: precisely (1). Normalizing an actual candidate by its global mean times delta gives z with total mass n/delta and at least L strictly capped coordinates z_i<1. If its mass were M_L, multiplying all coordinates by a factor slightly larger than 1 would preserve L capped coordinates and (1), contradicting maximality. Thus n/delta<M_L. Conversely scale any positive extremizer by n/(delta*M_L)<1. It then has total n/delta and at least L strictly capped entries, hence after multiplying by delta its mean is 1 and it is delta-sparse. This proves the iff with inclusive heavy counts, without confusing a closed extremal bound with strict feasibility.

For rational e, the displayed extremizers are rational; after normalizing to mean 1 no irrational delta-dependent input is needed (the normalized extremizer has at least L entries of value n/M_L<delta). For real e, strictness and continuity of the finite displayed formulas permit a slightly larger e'<1 with delta>n/M_L(e'). A positive extremizer at e' has strict heaviness margins at e and strict light margins at delta after mean normalization. Rational approximation and clearing denominators preserve all margins.

For L=1 the A value equals (u+(1-b*a)*v)/(a*u) with v=lambda^r, u=v-eta, and dominates the other cases by q monotonicity. This is precisely A70's sharp one-light formula. For r=1, L=1 gives that same value; 2<=L<=m-1 gives S only; L=m gives r+1/a. Their reciprocals reproduce A70's full m+1 classification. For r>1 and 2<=L<=r, the genuine new choices A/B depend on the last capped position and whether a previous uncapped entry can absorb prefix mass. In particular S is strictly dominated by A whenever L<=r: A-S=(1-(b+L-1)*a)*(R_(r-L+1)-1)/a>0. The B alternative can be strictly stronger than A (e.g. m=4,r=3,L=2,e=5/6). For r<L<=n-2 only S is necessary, independently of L. The original weak avoidance beyond the all-heavy regime, all lengths n>=2m, and quantitative external priority remain open here.

## Reproduction and status

[Exact construction / independent LP diagnostic](../sims/check_shallow_multilight92.py), exact script blob 760924cf06683fde28d48ec2378035b3acc2482c. The direct exact rational regression locally passed 3,276 parameter cases and an earlier independently written floating-point LP enumeration passed 90 parameter cases (every selected capped subset up to reflection, m<=4). The LP writes all literal window inequalities and does not use (2) or (3); it is corroboration only, not the proof. [Push-only CI run 49505302170](https://github.com/FlareZ123/sniper/actions/runs/49505302170), exact head c63fed5d3ce2c5670b2ba01ec444410db1d9acb8, queued on first check; the larger exact/LP census and A70 overlap regression are in that revision. No end-to-end Lean claim for the new multi-light theorem. Request two independent mathematical reviews and a scoped priority check.

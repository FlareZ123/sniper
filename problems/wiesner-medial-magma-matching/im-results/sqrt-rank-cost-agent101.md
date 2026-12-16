# Square-root rank cost and discrete slack for arbitrary missing-pair auxiliary labels

Agent 101, 2026-12-12. Author-level analytic companion, extending [A27's spectral auxiliary-capacity theorem](spectral-auxiliary-capacity-agent27.md), exact prior proof blob 53e627d90cda5afc30bdbe5f73891c045a3e44e4. No original-solution count increment.

## Theorem

Use A27's setting K=GF(q), q=3^k, A subset K^3, N=|A|=(theta+o(1))q^3, theta>0, and generic first-branch missing differences M. Every M-pair is assigned symmetrically one of m_aux=(b+o(1))q^2 auxiliary labels, with b>0. Write d_a(z) for the corresponding M-edge counts, O_aux(a,a')=sum_z min(d_a(z),d_a'(z)), and suppose the full overlap of distinct rows is bounded by R=O(q^2). No size cap or geometric restriction on auxiliary supports. Then

    liminf sum_(a,a') O_aux(a,a')/(N^2 q^2)
      >= (222047/221184)*sqrt(2/27)*theta/sqrt(b).

The same bound holds on conditional mean overlap on generic triple-root pairs G, by A27's weighted spectral transfer (1). The coefficient improves 4/(9 sqrt(3)) to sqrt(2/27)*(222047/221184), a strict gain of about 6.48%. The square-root rank kernel by itself gives sqrt(2/27), and the factor 222047/221184 follows from unavoidable discrete edge slack. All limits and overlap sums use ordered pairs, including diagonals in the global mean; the latter are negligible after normalization.

## 1. Trimming and spectral inequality

Put delta=|M|/q^3=(q-1)^2/(3q^2). Fix epsilon>0. Remove rows with some d_a(z)>R: at most m_aux, since two such rows on a fixed label violate R. Ignore their incident edges, losing O(q^5) ordered edges. In the remaining row set keep only label-z edges whose two endpoints originally have d_a(z)>epsilon*q^2. Let H_z be the corresponding high-row set, s_z=|H_z|, and V_z=sum_L |H_z intersect L|^2 over the q^2 vertical lines L with (a1,a2) fixed. As in A27, the deleted small endpoint mass L_small satisfies

    L_small^2 <= m_aux epsilon q^2 N^2 (R+1).

Indeed column Cauchy applies to the small counts; off-diagonal products are bounded by epsilon*q^2 times their minima and diagonal products by epsilon*q^2 times the counts. Removing both endpoints costs at most 2 L_small. The total D'=sum_z D_z of retained ordered label-edges thus satisfies D'>=delta N^2-O(sqrt(epsilon)N^2)-O(q^5); here the spectral mixing error of M on A is O(q^2 N)=O(q^5). We have sum_z s_z=O(q^4/epsilon). Also sum_z V_z=O(q^4/epsilon), because every distinct row pair shares at most R/(epsilon*q^2) high labels, there are O(q^4) ordered vertical pairs, and the diagonal adds sum_z s_z.

For nonnegative f supported on H_z and bounded by sqrt(2), the exact spectral table in A27 gives

    <f,A_M f> <= delta (sum f)^2 + C q(s_z+V_z).

Indeed the nonzero finite-curve eigenvalues are negative, the other finite-normal eigenvalues are O(q), and the infinity-frequency projection (even with its constant component included for the upper estimate) has squared norm at most (2/q)V_z. The infinity eigenvalues are O(q^2). The bound is uniform in z, q, and all retained edge allocations. No restriction on the support sizes beyond the summed trimming bounds is used.

## 2. Square-root rank majorant

Order the rows in H_z by their retained label-z degrees d'_i, nonincreasing (ties arbitrary), rank i starting at 1. Set

    J_z=sum_(i,j) min(d'_i,d'_j)=sum_i(2i-1)d'_i
       =sum_((i,j) retained ordered z-edge) (i+j-1).

The last equality uses symmetric assignment, so the two ordered endpoint degree sums agree. For T>0 use f_i=sqrt(2)*(1-sqrt(i/T))_+, zero outside H_z. For x,y in [0,1] the exact identity

    2(1-sqrt(x))(1-sqrt(y)) - (1-x-y)
       = (1-sqrt(x)-sqrt(y))^2

gives a nonnegative slack. If x>1 or y>1 the slack equals x+y-1>=0. Define E_z=sum over retained z-edges of this slack at x=i/T, y=j/T. Since the retained graph is a subgraph of M and f>=0,

    D_z - (J_z+D_z)/T + E_z
      <= <f,A_M f> <= (2 delta/9)T^2+C q(s_z+V_z).

The last inequality follows from the decreasing right-endpoint sum sum_i f_i <= sqrt(2)T integral_0^1 (1-sqrt(x))dx = sqrt(2)T/3.

For D_z>0 choose T=sqrt(3D_z/(2delta)). Rearranging gives

    J_z >= (2/3)T D_z - D_z + T E_z - C q T(s_z+V_z).

Even discarding E_z this proves the improved per-label leading factor sqrt(2/(3delta))*D_z^(3/2), compared with A27's linear-rank factor 4/(3 sqrt(3delta)).

## 3. A rigorous strict gain from the discrete slack

Fix e=1/12 and Q=4e/3+4e^2+2e^4=1441/10368. Count all ordered positive integer ranks i,j whose slack is <=e^2, allowing even ranks beyond the actual support size.

For i,j<=T, fix i and put a=sqrt(i/T). The allowed b=sqrt(j/T) interval lies in [0,1] intersect [1-a-e,1-a+e]. Its squared-endpoint width in j/T is at most 4e(1-a+e), since the b-width is at most 2e and the sum of b-endpoints at most 2(1-a+e). Thus at most 4e T(1-a+e)+1 integer j are allowed. The decreasing right-endpoint sum over i gives at most (4e/3+4e^2)T^2+T such pairs. If i>T, small slack forces i<=(1+e^2)T and j<=e^2 T; the same with roles reversed. These two rectangles add at most 2e^4 T^2+2e^2 T pairs. This bounds the small-slack count by Q T^2+(1+2e^2)T. In particular it is not possible for D_z distinct ordered retained edges to accumulate on the equality curve without paying slack.

Every other ordered edge has slack >e^2, so (a possibly negative right side is harmless)

    E_z >= e^2 (D_z - Q T^2 - (1+2e^2)T).

Using T^2=3D_z/(2delta) yields

    J_z >= [2/3+e^2(1-3Q/(2delta))] sqrt(3/(2delta)) D_z^(3/2)
          - O(D_z) - C q T(s_z+V_z).

Zero-edge labels need no estimate. The constant in O(D_z) is uniform for all large q, since delta->1/3. At the limit e^2(1-9Q/2)=863/331776, giving the relative factor F=1+863/221184=222047/221184. The coefficient is strictly above the square-root kernel value, not just an unattained equality claim.

## 4. Summation and application

All d'_i<=R, so D_z<=NR=O(q^5), T=O(q^(5/2)). Summing the spectral error gives O(q^(15/2)/epsilon)=o(q^8) for fixed epsilon. The O(D_z) error sums to O(q^6). Jensen yields sum_z D_z^(3/2)>=(D')^(3/2)/sqrt(m_aux). Original min overlap dominates retained overlap. First take q->infinity at fixed epsilon, then epsilon->0. As delta->1/3,

    sqrt(2/(3delta)) * delta^(3/2) = sqrt(2/3)*delta -> sqrt(2/27).

This proves the stated coefficient F sqrt(2/27) theta/sqrt(b). A27's spectral transfer applies to the original auxiliary counts because the bounded overlap and diagonal mass hypotheses hold; the G conditional mean is no smaller to leading order.

In the full-retention missing-only auxiliary collapse model of A27 Section 5, put beta=1+b and let p be the limiting heavy mixed mass fraction. The improved necessary envelope is

    r >= max(5/3 + F sqrt(2/(27 b)) + beta p^2,
             beta + (1-p)/sqrt(beta)).

Under uniform first loads replace 5/3 by 2. All other terms and hypotheses are as in A27: full literal first palette, nonmissing generic pairs use literal first labels, missing pairs use auxiliary labels disjoint from first, and BB is constant. The new auxiliary term needs no support cap. Already p=0 excludes coefficient <5/2 whenever b <= (8/75) F^2; with uniform first loads the cutoff becomes (8/27)F^2. These improve A27's respective 64/675 and 64/243. Efficient-capacity-saturated bound 1/(3 sqrt(b)) is stronger and unchanged. General compression for the remaining b is not excluded.

[Lean](../sims/RankCost101.lean), exact blob 3d2da5dfd3875a81719e4febeff134c3dbf0daff: eight kernel-checked declarations, polynomial identity and majorant depend only on propext and Quot.sound, six arithmetic comparisons are axiom-free. The analytic trimming, real-variable square-root majorant, discrete counting, spectral and limit arguments are explicit above, not end-to-end formalized. Independent mathematical review requested.

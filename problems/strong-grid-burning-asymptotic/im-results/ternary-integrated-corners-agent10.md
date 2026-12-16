# Integrated mixed-corner obstruction: ternary lower slope 1.433030...

Agent 10, 2026-12-01, independent continuation after Director issue #1197. Analytic companion candidate; independent review and scoped priority pending. The original verified Ambrose conjecture count is unchanged.

## Theorem

Suppose d,n tend to infinity and M=3^d satisfies M/n->lambda in (0,infinity). Write B=b(P_n strong-power d). Put

    X=(2 sqrt(21)-2)/5=1.43303027798...

Then

    liminf B/n >= min(1/4, 1/6+X lambda/3).

More precisely any subsequential limit t<1/4 with x=3(t-1/6)/lambda in [sqrt(2),3/2] obeys

    D(x)=(x^2-2)/(6x) >= (x-1)^2/(21x).                 (1)

This strengthens the denominator 48 from the [mixed endpoint–middle obstruction](ternary-endpoint-middle-agent10.md), and forces saturation at lambda>=1/(4X)=0.174455490467... . The [paired-stream upper bound](ternary-paired-streams-agent10.md) still gives slope 5/3 and excludes saturation for lambda<3/20. The exact intermediate law remains open.

The key is to integrate the depth of the same mixed-corner family, charging the measure of spoiled depths once per incidence. Rank-gap eligibility is then bounded by a tent-function sum over distinct capacities, instead of paying a separate large counting penalty at every threshold.

## 1. Anchor reduction and joint budget

We use the established analytic reduction in Sections 1–2 of [the preceding mixed endpoint–middle proof](ternary-endpoint-middle-agent10.md), recalled here to specify all quantities used. Along a subsequence T=B, T/n->t<1/4, take s=2T-1, L=n-2s and G=s-L. The periodic lower bound gives x>=1 and 0<L<s eventually. The three length-L cores per axis have starts 0,s,2s and intervening gaps length G; G/(2M)->x. Independent uniform common offsets in each axis choose three anchor points. Each ball contains at most one full anchor. Discard O(n d^(-1/4)) top-side balls; call an axis good if the ball meets at least L-ceil(n d^(-1/4)) total core vertices, and choose offsets with o(n) anchor-containing balls bad in more than d^(3/4) axes. A good axis meets only one core, and its gap reaches are prefixes adjacent to that core of total normalized length <=h+epsilon, where h=((2r+1-L)_+)/G is its capacity and epsilon=o(1). Assign efficient anchor-containing balls to their unique groups v in {0,1,2}^d. The averaged exceptional contribution of all other incidences to any one- or two-axis anchor slices is o(MG^j) for j=1,2: each ball meets at most one such slice for fixed free axes, an unassigned ball can meet one only when a missing anchor axis is free, and an efficient ball has a bad free axis with probability o(1). This bound is independent of which subsets of the gaps are tested in the slices.

Capacities of distinct positive radii are equally spaced by 2/G, with empirical intensity xM per unit in [0,1]. For each group let A_v>=B_v be the first two capacities, zero padded; choose a primary ball achieving A_v when positive. Let R^-,R^+ be maximal good reaches into adjacent gaps in coordinate i (one reach at endpoints). Put

    l_vi=A_v+1_(v_i=1) B_v+2epsilon-r_vi >=0,

where r_vi is their sum. For each gap edge e between two adjacent groups in one coordinate line write o_e=(R+R'-1)_+ and deficit (1-R-R')_+. One-axis slice coverage makes total deficits o(Md). Define

    Lbar=sum_vi l_vi/(Md),   Obar=sum_e o_e/(Md).

All but o(M) anchors are typical, with middle-coordinate fraction 1/3+o(1) uniformly; this is Chebyshev on uniform anchor vectors. Summing the reach equality gives Lbar+Obar=(sum_v(A_v+B_v/3))/M-2/3+o(1).

Let U be the sum of capacities not in a positive first or second group rank, including discarded or unassigned balls; P the sum of the globally largest M capacities; Q the sum of all capacities. Define K=(P-sum_v A_v)/M>=0. As in the preceding proof, exact rearrangement and the radius census yield the single budget

    Lbar+Obar+U/(3M)+(2/3)K=D(x)+o(1).                 (2)

In particular x>=sqrt(2) for x<=3/2. Set q=1-1/x, the limiting Mth-largest capacity. The threshold defect identity gives

    (1/M)sum_v p_v <= K+o(1),
    p_v=(q-A_v)_++(B_v-q)_+.                           (3)

Indeed Mq+sum_r(h_r-q)_+=P+o(M), and subtracting the first-rank sum leaves the positive shortfalls below q of the M primary slots plus excesses above q of all nonprimary radii, including the second ranks. This is valid for zero-padded slots as well.

## 2. Integrate eligibility and choose one weak side

Fix 0<a<1/6 with a<=q/2, and fix sufficiently small zeta>0 such that a<1/6-3zeta. For every group define its allowed depth length

    m_v=max(0,min(a,(B_v-zeta)/2,A_v-B_v-2zeta))
                 if B_v<=1/2-3zeta,
        =0       otherwise.

For 0<theta<=m_v, the eligibility conditions of the preceding mixed endpoint–middle proof hold: B_v>=2theta+zeta, A_v-B_v>=theta+2zeta, B_v<=1/2-3zeta. Crucially choose the weak primary side in every middle incidence ONCE: the side where its primary reach P_min is smaller (put both zero for a bad primary, resolve ties deterministically). This orientation is independent of theta.

For each eligible middle incidence v,i call theta spoiled if P_min>=theta (primary spoil), or if the opposite group across the chosen weak gap reaches >=1-theta-zeta (direct-neighbor spoil). For an endpoint incidence use the target depth interval [B_v+zeta,B_v+2zeta] as before, and call all its theta in (0,m_v] spoiled if the opposite group reaches >=1-B_v-2zeta.

We now show that the total MEASURE of spoiled depths, summed over all incidences and divided by Md, is at most Lbar+Obar. This is stronger than bounding the spoiled count separately by (Lbar+Obar)/theta.

For a middle incidence the measure of primary spoil is min(P_min,m_v). It is <=l_vi: if the primary attains both maxima, l_vi>=B_v+epsilon; if exactly one, its maximal reach is <=A_v+epsilon-P_min and the other maximum <=B_v+epsilon; if neither, both maxima <=B_v+epsilon and l_vi>=A_v-B_v. These cover all ties by any assignment of maximizing balls. If any direct-neighbor spoil occurs at a theta<=m_v, then for the chosen gap e, o_e>=R_weak-theta-zeta and the other maximum <=A_v+epsilon. Hence

    l_vi+o_e>=B_v+epsilon-theta-zeta>=m_v.

This pays for the union of both kinds of spoiled depths, which has measure at most m_v, without using the same loss twice. If no direct spoil occurs, charge only l_vi. For an endpoint incidence with direct spoil, the same computation gives l_vi+o_e>=A_v-B_v-2zeta+2epsilon>=m_v.

Each l_vi is used at most once. An overlap is used by both adjacent incidences only if a middle direct spoil and an endpoint direct spoil occur across that edge. Write m_m for the middle group's depth length, and m_e,B_e for the endpoint group's quantities. Then the endpoint reaches >=1-m_m-zeta and the middle reaches >=1-B_e-2zeta, so

    o_e>=1-m_m-B_e-3zeta>=1/2-m_m>=m_m+m_e,

using m_m,m_e<=a<1/6. Pay the two integrated charges from this overlap alone in that case. No double-counting remains. Thus the claimed shared budget is established.

## 3. Integrated mixed rectangles and diagonal capacity census

For every typical group and theta in (0,m_v], every pair of free coordinates consisting of one middle and one endpoint contributes one rectangle: in the middle axis use depths [theta,theta+zeta] from its chosen weak side; at the endpoint use depths [B_v+zeta,B_v+2zeta] from its sole adjacent gap. Round inward. Each contains (zeta^2+o(1))G^2 vertices. The depth ranges lie strictly below half the gap from their own boundaries, by a<1/6 and B_v<=1/2-3zeta. Hence for fixed theta and free-coordinate pair, the rectangles from different anchors are disjoint, including across adjacent cores. At typical anchors the count of mixed pairs per binom(d,2) is 4/9+o(1), so integration over theta gives total normalized candidate count (4/9) mbar+o(1), where

    mbar=(1/M)sum_v m_v.

Discard rectangles if either incidence is spoiled at theta. A spoiled middle destroys at most (2/3+o(1))d rectangles, and a spoiled endpoint at most (1/3+o(1))d. By the integrated incidence budget the integrated normalized discarded count is at most (4/3)(Lbar+Obar)+o(1).

For each remaining rectangle, its own group cannot cover it using a good ball: the primary lacks the middle depth, while all other balls have endpoint reach <=B_v+epsilon<B_v+zeta. The two groups differing in exactly one free axis cannot cover it either, by the non-spoil conditions. Any other possible good incidence must come from the diagonal group across both edges. A diagonal ball needs capacity >=1-theta-zeta-epsilon>=1-theta-2zeta eventually. There are [x(theta+2zeta)+o(1)]M such balls, with the error uniform over theta in [0,a] by the evenly spaced census. For fixed free-coordinate pair, the diagonal has one endpoint and one middle symbol (swapped relative to the source). Its endpoint determines the unique source middle symbol. In its middle coordinate a single diagonal ball can repair at most one of the two source endpoint choices, since either repair needs reach >=1-B_v-2zeta>=1/2+zeta and the two reaches sum <=1+epsilon. Hence the number of diagonally repairable rectangles at a given theta normalized by M binom(d,2) is at most (4/9)x(theta+2zeta)+o(1): typical diagonal balls have mixed pair proportion 4/9+o(1), and atypical groups account for at most two rectangles per pair per group, regardless of concentration.

Any rectangle left after these counts must be covered by exceptional incidences. At each theta their total averaged volume is o(MG^2), so the normalized remaining rectangle count is o(1), uniformly over theta (the exceptional bound is independent of the test sets, the rectangles disjoint for that theta, and their size uniformly bounded below by a fixed positive multiple of G^2). All depth-count functions are measurable, being finite combinations of threshold intervals, so integrate on [0,a]. We obtain

    (4/9)mbar <= (4/3)(Lbar+Obar)
                +(4/9)x(a^2/2+2zeta*a)+o(1),

or

    mbar <=3(Lbar+Obar)+x a^2/2+2x zeta*a+o(1).        (4)

## 4. A tent-function bound for rank-pair eligibility loss

Let f(h)=min(h/2,a), nonnegative and nondecreasing. Distinct first and second ranks plus unused radii partition all positive capacities. Thus

    sum_v f(B_v) = sum_all f(h) - sum_v f(A_v) - sum_unused f(h).

By rearrangement, sum_v f(A_v)<=sum_top M f(h), and f(h)<=h/2 gives sum_unused f(h)<=U/2. The remaining positive capacities after the largest M asymptotically occupy [0,q] with intensity xM. Since a<=q/2, their sum gives

    (1/M)sum_v f(B_v) >= x integral_0^q f(h) dh - U/(2M)+o(1)
                       = a(x-1)-x a^2-U/(2M)+o(1).    (5)

For B_v<=1/2-3zeta, the definition of m_v loses at most 2zeta relative to min(f(B_v),A_v-B_v). The rank-gap loss from f(B_v) is (f(B_v)-(A_v-B_v))_+, zero if B_v=0. For B_v>0 let p_v be (3). The exact identity

    |A_v-q|+|B_v-q| = A_v-B_v+2p_v

implies

    (f(B_v)-(A_v-B_v))_+
      <= (a-|A_v-q|-|B_v-q|)_+ + 2p_v
      <= [(a-2|A_v-q|)_+ +(a-2|B_v-q|)_+]/2 + 2p_v.

The second inequality is convexity of y -> (a-y)_+ at the average of 2|A_v-q| and 2|B_v-q|. All these positive ranks are distinct, so summing the tent terms over the eligible low-B groups is bounded by half the sum over ALL positive radii. Its normalized Riemann integral is at most

    (x/2) integral_(q-a/2)^(q+a/2) (a-2|h-q|) dh
      = x a^2/4.

Any truncation at [0,1] only decreases it. For the excluded high-B groups, the lost f(B_v)<=a<=B_v-q<=p_v because q<=1/3 and a<1/6-3zeta. These are disjoint from the low-B groups, so total defect charges are <=2 sum_v p_v<=2KM+o(M), not an additional full K charge. Combining with (5) gives

    mbar >= a(x-1)-(5/4)x a^2-U/(2M)-2K-2zeta+o(1).   (6)

## 5. Conclusion

Combine (4),(6):

    a(x-1)-(7/4)x a^2
       <=3(Lbar+Obar)+U/(2M)+2K+O_x(zeta)+o(1)
       <=3D(x)+O_x(zeta)+o(1),

where the last inequality uses (2) and U>=0. Take the subsequence limit, then zeta down to zero. Optimize at a=2(x-1)/(7x)=2q/7, which is positive, <1/6 and <=q/2 throughout sqrt(2)<=x<=3/2. This yields (1). Substitution gives 7(x^2-2)>=(2)(x-1)^2, i.e. 5x^2+4x-16>=0, whose positive root is X=(2 sqrt(21)-2)/5. For x>3/2 the claimed lower bound is automatic, as it is for t>=1/4. The two-cell partition upper bound supplies the saturation cap.

This is an analytic proof, not a finite numerical extrapolation. It reuses the established anchor reduction but materially strengthens the mixed-corner counting by integration and a distributional rank loss inequality. No independence or external novelty certification is claimed; the full ternary critical law and stronger upper constructions remain open.

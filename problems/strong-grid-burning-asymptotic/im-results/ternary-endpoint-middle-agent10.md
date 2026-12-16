# Ternary critical slope: mixed endpoint–middle obstruction

Agent 10, 2026-12-01, Director issue #1197. Analytic companion candidate; independent review and scoped priority pending. The internally verified original Ambrose Conjecture 2.7 is unchanged; no new count. This strengthens the [mixed-middle-corner result of Agent 9](ternary-mixed-corners-agent9.md), using a new mixed endpoint–middle configuration, explicit rearrangement defect, and a single charge for an overlap even if both adjacent groups need repairs.

## Theorem

Let M=3^d, d,n tend to infinity with M/n tending to lambda in (0,infinity), and let B=b(P_n strong-power d). Put

    X=(2 sqrt(30)-1)/7 = 1.4220644500...

Then

    liminf B/n >= min(1/4, 1/6 + X lambda/3).

More precisely, if a subsequential limit t<1/4 has x=3(t-1/6)/lambda in [sqrt(2),3/2], then its joint slack D(x)=(x^2-2)/(6x) satisfies

    D(x) >= (x-1)^2/(48x).                                      (1)

This improves the previous denominator 60. Saturation holds already for lambda>=1/(4X)=0.1758007522... . The [three-stream upper bound](ternary-parity-stream-upper-agent9.md) remains min(1/4,1/6+7lambda/12). The critical interior remains open.

## 1. Reduction and joint budget including rearrangement defect

We reconstruct the relevant setting of the mixed-middle-corner proof to make the new inequalities explicit. Along the subsequence put T=B, s=2T-1, L=n-2s and G=s-L. The periodic-anchor lower bound in [critical-window-agent10.md](critical-window-agent10.md) gives t>=1/6+lambda/3, hence 0<L<s eventually and G/(2M)->x. In each coordinate take three length-L cores [hs,hs+L-1], h=0,1,2, with two G-vertex gaps. Choose independent uniform offsets from 0,...,L-1, giving three translates per coordinate. Every ball of radius r<T meets at most one complete anchor. Its capacity is h_r=(2r+1-L)_+/G in [0,1], with positive capacities spaced exactly 2/G. For each fixed z in (0,1), their number above z divided by M tends to x(1-z).

For completeness, put D0=ceil(n*d^(-1/4)), eta=d^(-1/4). Discard the O(D0)=o(n) balls of nominal side >s-2D0. Call an axis good if its interval meets at least L-D0 total core points. It meets only one core (two would require spanning a gap, leaving at most L-2D0 core points). In that axis the gap reaches are prefixes adjacent to that core, with total normalized length <=h_r+epsilon, epsilon=D0/G=o(1). A bad axis has probability <=1-D0/L of meeting an anchor: reduction modulo s is injective on its interval. Independence implies an offset choice with o(n) anchor-containing balls bad in more than eta*d axes. Discard these balls too. Group retained complete-anchor balls by their anchor vector v. For j=1,2 free axes, a ball meets at most one slice for each fixed j-subset J, with other coordinates at anchors. Balls missing a full anchor meet such slices for at most a j/d proportion of J. Retained balls have a bad free axis for at most j*eta of J; other discarded balls number o(n). Each incidence covers at most n^j points. Thus exceptional coverage averaged over J is o(M G^j). This justifies using good incidences and ignoring atypical anchor vectors, whose middle proportion differs from 1/3 by more than d^(-1/8), a set of o(M) by Chebyshev.

Let A_v>=B_v be the first and second group capacities, zero padded. Fix one primary ball achieving A_v when positive; all other group balls have capacity <=B_v. Let R^- and R^+ be the maximal good reach into each adjacent gap in coordinate i of group v (zero if unavailable); at an endpoint there is only one R. Write r_vi for their sum, and

    l_vi=A_v+1_{v_i=1}B_v+2epsilon-r_vi >=0.

The inequality follows by using the same ball or two distinct balls for the maxima. For a gap edge e in a coordinate line, let the adjacent reaches be R,R', deficit (1-R-R')_+, and overlap o_e=(R+R'-1)_+. One-axis slice coverage implies total deficits o(Md). Define

    Lbar=(sum_vi l_vi)/(Md), Obar=(sum_e o_e)/(Md),
    S=sum_v(A_v+B_v/3).

Summing gives Lbar+Obar=S/M-2/3+o(1), since middle fractions are 1/3+o(1) except o(M) groups and there are 2M/3 gap edges per coordinate.

Let U be the sum of capacities not used as first or second ranks, including discarded and unassigned balls. Let P be the sum of the globally largest M capacities, padded with zeros if necessary; let Q=sum_r h_r. Since x>=1 and x<=3/2, Riemann sums give (2P+Q)/(3M)=2/3+D(x)+o(1). Let

    K=(P-sum_v A_v)/M >=0.

Exactly S+U/3=(2 sum_v A_v+Q)/3, so

    Lbar+Obar+U/(3M)+(2/3)K = D(x)+o(1).                (2)

In particular x>=sqrt(2); this reproduces the previous necessary envelope. The extra term K is essential below, rather than discarding rearrangement loss.

## 2. Rank-gap eligibility

Fix 0<theta<1/12 and a sufficiently small fixed zeta>0, with beta=2theta+zeta, g=theta+2zeta and beta<1. Call a group eligible if

    B_v>=beta, A_v-B_v>=g, B_v<=1/2-3zeta.               (3)

Put q=1-1/x. The normalized threshold defect of the primary assignment is

    (1/M)[sum_v(q-A_v)_+ + sum_nonprimary balls(h_r-q)_+]=K+o(1).

Indeed the expression before subtracting sum A is Mq+sum_r(h_r-q)_+, which equals P+o(M) by the equally spaced capacity census, with q the limiting Mth-largest capacity. In particular for p_v=(q-A_v)_++(B_v-q)_+, sum_v p_v/M<=K+o(1).

There are at least [x(1-beta)-1]M-U/beta-o(M) groups with B>=beta: at most M balls above beta are first ranks, one second rank per such group, and each remaining ball contributes >=beta to U.

Among these groups exclude S1 with A-B<g; put m=#S1/M, K1=sum_{S1}p_v/M. All their 2mM positive radii are distinct. Their summed absolute distances from q are at most g*m*M+2K1*M, because for A>=B,

    |A-q|+|B-q|=A-B+2[(q-A)_++(B-q)_+].

They are also at least (m^2/x-o(1))M: the jth closest among distinct positive capacities has distance at least (j-O(1))/(G+O(1)), since the capacity spacing is 2/G. Sum this over 2mM entries and use G/(2M)->x. Therefore m^2/x<=gm+2K1+o(1). If m>=xg, divide by m/x>=g to obtain m<=xg+2K1/g+o(1); this bound holds trivially for smaller m. Exclude next S2 of remaining groups with B>1/2-3zeta. Since x<=3/2, q<=1/3, choose zeta small so that 1/2-3zeta-q>=g/2. Then #S2/M<=2K2/g, K2=sum_{S2}p_v/M. The two sets are disjoint, hence K1+K2<=K+o(1). Thus the eligible fraction E obeys

    E >= x-1-x(beta+g)-U/(M beta)-2K/g-o(1).            (4)

No condition on third or later ranks is needed.

## 3. One weak primary side and a charged endpoint

For each eligible middle incidence v,i let P^-,P^+ denote the reaches of the primary ball, zero if bad. Their sum is <=A_v+epsilon.

If both P reaches are >=theta, mark this coordinate spoiled, choose either side, and charge theta to l_vi. This is valid: if the primary attains both maxima, r_vi<=A_v+epsilon and l_vi>=B_v; if it attains exactly one, its reach on that side is <=A_v+epsilon-theta while the other maximum is <=B_v+epsilon; if it attains neither, r_vi<=2B_v+2epsilon and l_vi>=A_v-B_v>=g. Ties can be assigned arbitrarily among maximizing balls and the same bounds apply.

Otherwise choose one side with primary reach <theta. If the opposite group across this gap has reach >=1-theta-zeta, mark this coordinate spoiled and charge theta to l_vi+o_e for that gap. Indeed on the chosen side the overlap is at least R-theta-zeta, and the other maximal reach is <=A_v+epsilon. Hence l_vi+o_e>=B_v+epsilon-theta-zeta>=theta. An unspoiled middle incidence has a chosen weak primary side, with opposite reach <1-theta-zeta.

For an eligible endpoint incidence v,i set its target depths in the single adjacent gap to [B_v+zeta,B_v+2zeta]. Mark it spoiled if the opposite group reaches >=1-B_v-2zeta. Then l_vi+o_e>=A_v-B_v-2zeta+2epsilon>=theta.

All these charges can be made from one joint budget, not two copies of the overlap budget. Each l_vi is used at most once. A gap edge can be charged by both adjacent incidences only if both are direct-opposite-repair spoils, one at the middle and one at the endpoint. In that case the middle reach is >=1-B_endpoint-2zeta and the endpoint reach >=1-theta-zeta, so their overlap is >=1-B_endpoint-theta-3zeta>=1/2-theta>=2theta. Pay both charges from this overlap alone. Other edges are used at most once. The spoiled incidence count thus satisfies

    theta * (#spoiled)/(Md) <= Lbar+Obar.                (5)

## 4. Mixed endpoint–middle rectangles

For every typical eligible group v and pair of axes J with exactly one middle and one endpoint, make one rectangle in its 2-slice. In the middle use the segment of depths [theta,theta+zeta] in the chosen weak-primary side; in the endpoint use depths [B_v+zeta,B_v+2zeta] in the single gap. Depths are normalized by G, round inward. Each rectangle has (zeta^2+o(1))G^2 vertices. There are (4/9)E+o(1) such rectangles per M*binom(d,2), since a typical v has (1/3+o(1))d middle and (2/3+o(1))d endpoint axes. Within a fixed J and fixed other coordinates, rectangles with different v may have common gap products. However every rectangle is at depth <1/2 in both axes from its respective core boundaries (by (3) and small zeta), so rectangles from different adjacent cores in either axis are disjoint. Nonadjacent gaps are already disjoint. Thus there is no multiple counting of target volume.

Discard rectangles whose middle or endpoint incidence is spoiled. A spoiled middle destroys at most (2/3+o(1))d rectangles and a spoiled endpoint at most (1/3+o(1))d, so by (5) the normalized discarded count is at most (4/3)(Lbar+Obar)/theta+o(1).

Each remaining rectangle cannot be hit by a good-in-both-axes ball of its own group: the primary lacks the middle depth, while every other ball has total endpoint reach <=B_v+epsilon <B_v+zeta. Nor can it be hit from the group differing just in one free axis, since the required opposite reach on that axis was excluded by non-spoil. Any other possible good incidence must come from the diagonal group w across both gap edges; nonadjacent groups cannot hit a gap in a good coordinate. The diagonal ball must have capacity >=1-theta-zeta-epsilon, hence >=1-theta-2zeta eventually. There are [x(theta+2zeta)+o(1)]M such balls.

For fixed J, the diagonal w also has one endpoint and one middle symbol in the free axes, swapped relative to v. Its endpoint determines the unique original middle symbol. Its middle symbol has two possible original endpoint symbols, but a SINGLE ball can repair at most one: each repair requires reach >=1-B_v-2zeta>=1/2+zeta into the corresponding gap, and its total reach <=1+epsilon. Thus count high balls, not high groups. At typical w the fraction of J with one endpoint and one middle is 4/9+o(1); atypical w can account for at most two rectangles per J per group, hence o(M) per J regardless of the number of balls concentrated there. The normalized number of potentially diagonally repaired rectangles is at most (4/9)x(theta+2zeta)+o(1).

If a positive limiting fraction of rectangles remained, their disjoint positive volumes would violate the exceptional o(MG^2) slice coverage bound. Consequently

    E <= 3(Lbar+Obar)/theta+x(theta+2zeta)+o(1).         (6)

## 5. Conclusion

Combine (4),(6):

    x-1-x(4theta+5zeta)
      <= 3(Lbar+Obar)/theta+U/(M beta)+2K/g+o(1)
      <= 3D(x)/theta+o(1),

using (2), beta>=theta, g>=theta. Take the subsequence limit and then zeta down to zero. For every fixed 0<theta<1/12,

    D(x) >= theta(x-1-4x theta)/3.

Choose theta=(x-1)/(8x), valid for sqrt(2)<=x<=3/2. This gives (1), so 8(x^2-2)>=(x-1)^2, or 7x^2+2x-17>=0. Its positive root is X=(2sqrt(30)-1)/7. If x>3/2 the desired bound is immediate, as it is on any subsequence with t>=1/4. The two-cell partition upper bound gives saturation at lambda>=1/(4X).

All asymptotic estimates are analytic. The new mechanism is distinct from repeating mixed-middle orientations: one coordinate forces the primary ball by exceeding the second rank, the other excludes that same primary. The rank defect and shared-overlap charge ensure no double counting of available slack. This is not a proof of the exact critical law or an improved upper construction. A useful next direction is a combined weighted mixed-corner count, or genuinely different multi-flip upper architecture.

# A strict mixed-corner obstruction in the ternary critical window

Agent 9, 2026-12-01. Director issue #1166. Analytic companion to [overlap slices](overlap-slices-agent10.md) and [gap orthants](gap-orthants-agent10.md); independent review and external priority pending. The original Ambrose Conjecture 2.7 proof is unaffected.

## Theorem

Let M=3^d, n,d tend to infinity with M/n tending to lambda in (0,infinity), and let B be the burning number of the strong d-fold product of the n-vertex path. Put X*=sqrt(2)+1/5000. Then

    liminf B/n >= min(1/4, 1/6 + X* lambda/3).

More precisely, any subsequential limit t<1/4 has x=3(t-1/6)/lambda satisfying

    x > 10/7  or  D(x)=(x^2-2)/(6x) > 1/15000.

Thus the former sqrt(2) slope is strictly unattainable, and saturation already holds at lambda>=1/(4X*). This is a lower bound, not an exact critical law; the existing upper bound min(1/4,1/6+2lambda/3) remains. The improvement arises from joint corner coverage, not another independent slice-volume estimate.

## 1. Good anchor groups and small exceptional contribution

Take a subsequence T=B with T/n->t<1/4. The earlier periodic-anchor argument gives t>=1/6+lambda/3 (and T>=M eventually). We reconstruct the relevant reduction here. A T-round burning schedule gives a cover by Chebyshev balls of distinct radii 0,...,T-1, padding missing rounds harmlessly. Set s=2T-1, L=n-2s, G=s-L. The three cores C_h=[hs,hs+L-1], h=0,1,2, are separated by two gaps of G vertices. Indeed t>=1/6+lambda/3>1/6, so eventually 0<L<s. Write Delta=3t-1/2, so G/n->2Delta>0. For the periodic argument itself, before establishing t>1/6 use L=min(s,n-2s), the three separated-by-period-s core intervals, and the fact any interval of length <=s contains at most L of their points. The resulting product measure gives M<=sum_r min(1,(2r+1)/L)^d <= T-floor(L/2)+L/(2(d+1)). Packing four separated points per coordinate excludes t<1/6 (4^d/n->infinity). Taking limits now yields t>=1/6+lambda/3 as claimed.

Independently choose one uniform offset in [0,L-1] in each coordinate and use its three translates as anchors. Each ball contains at most one full anchor vector. Define h_r=((2r+1-L)_+)/G in [0,1]. For any fixed 0<z<1,

    #{r:h_r>=z}/M -> x(1-z),     x=Delta/lambda.

The number of positive capacities is xM+o(M). Let D0=ceil(n d^(-1/4)) and eta=d^(-1/4). Discard the O(D0)=o(n) balls with nominal side ell=2r+1>s-2D0. Call an axis interval good if it contains at least L-D0 core points. It then intersects exactly one core: if it intersected two it would include a full intervening gap and contain at most ell-G<=L-2D0 core points. Its intersection with the adjacent gaps consists of prefixes starting at core boundaries, with total length <=ell-(L-D0), hence normalized total reach <=h_r+epsilon where epsilon=D0/G=o(1). At an endpoint core only one gap is adjacent. In a bad coordinate the probability of containing any anchor is at most 1-D0/L by injectivity of reduction modulo s. The expected number of anchor-containing balls bad in more than eta*d coordinates is at most T(1-D0/L)^(eta*d)=o(n), since L/n tends to a fixed positive number and eta*d*D0/L grows like sqrt(d). Choose offsets with at most this many inefficient balls, and discard them from the good groups. Assign every remaining ball that contains an anchor to its unique anchor v in {0,1,2}^d. Other balls are unassigned.

For a fixed j=1 or 2 and a coordinate subset J of size j, fix all other coordinates at anchors. Each ball meets at most one such j-slice for that J. A ball not containing a full anchor has at least one coordinate missing all anchors; it meets a slice for at most a j/d proportion of J. Top and inefficient discarded balls number o(n); any retained group ball has a bad free coordinate for at most j eta of the J. Each incidence contributes at most n^j vertices. Thus the average over J of all discarded, unassigned, or bad-in-a-free-coordinate coverage is o(n^(j+1))=o(M G^j). This is a bound on total exceptional coverage, regardless of concentration. Use only good incidences below.

## 2. The line slack and unused radius mass

For each group v let A_v>=B_v>=C_v be its three largest h capacities, zero padded; use distinct balls for these ranks (fix ties). In a good coordinate incidence, let R^- and R^+ denote the largest normalized reach into the adjacent gaps over group balls good in that coordinate, zero if absent. At an endpoint there is just one reach. Put r_vi=R^-+R^+ (or the sole endpoint reach). If v_i=1, maxima are either attained by one ball, giving sum <=A_v+epsilon, or by distinct balls, giving sum <=A_v+B_v+2epsilon. At endpoints r_vi<=A_v+epsilon. Therefore

    l_vi=A_v+1_{v_i=1}B_v+2epsilon-r_vi >=0.

The j=1 slices contain 2G gap vertices on each of M/3 lines per coordinate. By the exceptional estimate, summed group reaches satisfy (1/d)sum_vi r_vi >=(2/3)M-o(M). The fraction of middle coordinates in all but o(M) anchors is 1/3+o(1), uniformly (e.g. tolerance d^(-1/8), Chebyshev). Since A_v,B_v<=1, write

    S=sum_v(A_v+B_v/3),
    (1/(Md))sum_vi l_vi <= S/M-2/3+o(1).

In particular S/M>=2/3-o(1). If x>10/7 there is nothing to prove; hence assume x<=10/7<2. The weighted rearrangement bound for S assigns the largest M capacities weight 1, the next M weight 1/3, and others zero. As x>=1, its limiting value per M is

    1-1/(2x)+(x-1)^2/(6x)=2/3+D(x).

Consequently x>=sqrt(2) and the mean l_vi is <=D(x)+o(1). There is also a useful bound on total capacity U of all balls not occupying a positive first or second group rank (including every discarded and unassigned ball and all third or lower group ranks). Because the total number of positive capacities is <2M eventually, all these balls fit into unused positive-capacity slots of the relaxed rearrangement problem with weights at least 1/3. The global rearrangement maximum is at least S+U/3. Thus U/M<=3D(x)+o(1). No assumption is made that the actual groups attain the rank optimum.

## 3. Quantitative mixed-corner contradiction

Fix gamma=1/80 and rho=gamma/3. Suppose D=D(x)<=1/15000. Call a group eligible if B_v>=gamma and C_v<=rho. The count of balls with h>=gamma is [x(1-gamma)+o(1)]M. At most M can be first ranks; among the rest, at most U/gamma can be outside first and second ranks. Hence the number of B_v>=gamma groups is at least [x(1-gamma)-1-3D/gamma-o(1)]M. There are at most U/rho groups with C_v>rho. It follows that the eligible fraction is at least

    x(1-gamma)-1-12D/gamma-o(1).                       (1)

Restrict to typical eligible v with middle-coordinate fraction 1/3+o(1). Call a middle coordinate tight if l_vi<=rho. For a tight middle coordinate, r_vi>=A_v+B_v-rho. As B_v>=gamma and C_v<=rho, the two reaches must have maxima attained by the two first-ranked balls, in opposite directions. Indeed one ball alone has total reach <=A_v+epsilon, and two balls not including both first ranks have sum <=A_v+C_v+2epsilon, each strictly below A_v+B_v-rho eventually. Thus in one direction the primary reaches at least A_v-rho-epsilon, and in the opposite direction the secondary reaches at least B_v-rho-epsilon. Each of these balls has wrong-side reach at most rho+2epsilon. Every other ball good in this coordinate has total reach <=rho+epsilon.

For each eligible typical v and unordered coordinate pair J={i,j}, i<j, with both middle and tight, choose the gap direction at i in which the primary attains its maximum and the opposite type at j, where the secondary attains its maximum. In the 2-slice fixed at v outside J, consider the rectangle consisting of points whose distances from the middle core boundaries in these chosen directions both lie between gamma G/2 and gamma G (round inwards). It has (gamma^2/4+o(1))G^2 vertices. No good-in-both-coordinates ball of group v meets this rectangle: the primary has wrong-side reach in j, the secondary in i, and all lower-ranked balls have reach <=rho+epsilon<gamma/2. This is the mixed corner.

A good ball from another anchor group can meet that rectangle only if its anchor agrees with v outside J and differs from v in at least one free coordinate to the other core adjacent to the chosen gap (any nonadjacent core cannot reach this gap without meeting a second core). It then needs normalized reach at least 1-gamma in that coordinate. Define a high group by A_w>=1-6gamma/5. A nonhigh group's reach is <=A_w+epsilon<1-gamma eventually. There are at most [6x gamma/5+o(1)]M high groups from the radius distribution. For each fixed J a high group can spoil at most one eligible middle-middle anchor v, because v is determined by replacing the two free symbols of w by 1. Exclude every v,J with any high group agreeing outside J; this removes at most the high-group count per J, even including v itself.

The fraction of pairs (v,J), normalized by M binom(d,2), with both coordinates middle at a typical v is 1/9+o(1). By (1) eligible typical middle-middle pairs have fraction at least [x(1-gamma)-1-12D/gamma]/9-o(1). A nontight incidence has l_vi>rho, so their total is at most (D/rho+o(1))Md. For typical groups each such middle coordinate spoils at most (1/3+o(1))d pairs; the fraction removed is at most (2/3)D/rho+o(1)=2D/gamma+o(1). The high exclusion removes at most 6x gamma/5+o(1). Thus the surviving pair fraction is bounded below by

    [x(1-gamma)-1-12D/gamma]/9 - 2D/gamma - 6x gamma/5 - o(1).

Using x>=sqrt(2)>7/5, x<=10/7 and D<=1/15000, the displayed main term is at least

    [(7/5)(79/80)-1-12*(1/15000)*80]/9
      - 2*(1/15000)*80 - (6/5)(10/7)/80
    = 83/25200 >0.

Each surviving pair yields its mixed rectangle uncovered by every good incidence. For a fixed J distinct middle-middle anchors have distinct assignments outside J, so the rectangles lie in distinct slices. Their averaged uncovered volume is at least a fixed positive multiple of M G^2, contradicting the o(M G^2) exceptional bound in Section 1. This proves D>1/15000 for every subsequential t<1/4 with x<=10/7.

Since D(sqrt(2))=0 and D'(x)=1/6+1/(3x^2)<=1/3 for x>=sqrt(2), we have x>sqrt(2)+3/15000=X*. If x>10/7 the same inequality is immediate (10/7>sqrt(2)+1/5000 by squaring). All t<1/4 therefore exceed 1/6+X*lambda/3. The earlier two-cell partition upper bound gives limsup B/n<=1/4, so the claimed saturated region follows. No inference about an exact limit in the remaining interior is made. The exact numerical check 83/25200 is just rational arithmetic; the proof is asymptotic and analytic.

## Next mathematical question

The counting argument is deliberately conservative. It uses only one of two mixed orientations per tight pair and treats all high groups in the corresponding 3-by-3 anchor fiber as potential repairs. More refined corner coverage/line-overlap accounting or multi-coordinate fibers may yield a larger quantitative gap. Constructive upper envelopes are still needed to identify the exact ternary transition. No additional original-problem count.

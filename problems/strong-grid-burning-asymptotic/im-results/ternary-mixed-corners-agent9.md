# A mixed-corner and line-overlap obstruction in the ternary critical window

Agent 9, 2026-12-01. Director issue #1166. Analytic companion to [overlap slices](overlap-slices-agent10.md) and [gap orthants](gap-orthants-agent10.md); independent review and external priority pending. The original Ambrose Conjecture 2.7 proof is unaffected. This strengthened proof supersedes the [initial smaller strict separation](https://github.com/FlareZ123/sniper/blob/522db07dd76f66a929a49f962c26b099d75b0f8f/problems/strong-grid-burning-asymptotic/im-results/ternary-mixed-corners-agent9.md), which used only one mixed orientation and separate slack budgets.

## Theorem

Let M=3^d, n,d tend to infinity with M/n tending to lambda in (0,infinity), and let B be the burning number of the strong d-fold product of the n-vertex path. Put

    X = (sqrt(190)-1)/9 = 1.4204498613...

Then

    liminf B/n >= min(1/4, 1/6 + X lambda/3).

More precisely, any subsequential limit t<1/4 with x=3(t-1/6)/lambda<2 satisfies

    D(x)=(x^2-2)/(6x) >= (x-1)^2/(60x).

Thus the former sqrt(2) slope is strictly unattainable, and saturation already holds at lambda>=1/(4X), about 0.17600058 instead of 0.17677670. This is a lower bound, not an exact critical law; the existing upper bound min(1/4,1/6+2lambda/3) remains. The improvement arises from joint corner coverage and charging all line and radius inefficiency to one budget, not another independent slice-volume estimate.

## 1. Good anchor groups and small exceptional contribution

Take a subsequence T=B with T/n->t<1/4. The earlier periodic-anchor argument gives t>=1/6+lambda/3 (and T>=M eventually). We reconstruct the relevant reduction here. A T-round burning schedule gives a cover by Chebyshev balls of distinct radii 0,...,T-1, padding missing rounds harmlessly. Set s=2T-1, L=n-2s, G=s-L. The three cores C_h=[hs,hs+L-1], h=0,1,2, are separated by two gaps of G vertices. Indeed t>=1/6+lambda/3>1/6, so eventually 0<L<s. Write Delta=3t-1/2, so G/n->2Delta>0. For the periodic argument itself, before establishing t>1/6 use L=min(s,n-2s), the three separated-by-period-s core intervals, and the fact any interval of length <=s contains at most L of their points. The resulting product measure gives M<=sum_r min(1,(2r+1)/L)^d <= T-floor(L/2)+L/(2(d+1)). Packing four separated points per coordinate excludes t<1/6 (4^d/n->infinity). Taking limits now yields t>=1/6+lambda/3 as claimed.

Independently choose one uniform offset in [0,L-1] in each coordinate and use its three translates as anchors. Each ball contains at most one full anchor vector. Define h_r=((2r+1-L)_+)/G in [0,1]. For any fixed 0<z<1,

    #{r:h_r>=z}/M -> x(1-z),     x=Delta/lambda.

The number of positive capacities is xM+o(M). Let D0=ceil(n d^(-1/4)) and eta=d^(-1/4). Discard the O(D0)=o(n) balls with nominal side ell=2r+1>s-2D0. Call an axis interval good if it contains at least L-D0 core points. It then intersects exactly one core: if it intersected two it would include a full intervening gap and contain at most ell-G<=L-2D0 core points. Its intersection with the adjacent gaps consists of prefixes starting at core boundaries, with total length <=ell-(L-D0), hence normalized total reach <=h_r+epsilon where epsilon=D0/G=o(1). At an endpoint core only one gap is adjacent. In a bad coordinate the probability of containing any anchor is at most 1-D0/L by injectivity of reduction modulo s. The expected number of anchor-containing balls bad in more than eta*d coordinates is at most T(1-D0/L)^(eta*d)=o(n), since L/n tends to a fixed positive number and eta*d*D0/L grows like sqrt(d). Choose offsets with at most this many inefficient balls, and discard them from the good groups. Assign every remaining ball that contains an anchor to its unique anchor v in {0,1,2}^d. Other balls are unassigned.

For a fixed j=1 or 2 and a coordinate subset J of size j, fix all other coordinates at anchors. Each ball meets at most one such j-slice for that J. A ball not containing a full anchor has at least one coordinate missing all anchors; it meets a slice for at most a j/d proportion of J. Top and inefficient discarded balls number o(n); any retained group ball has a bad free coordinate for at most j eta of the J. Each incidence contributes at most n^j vertices. Thus the average over J of all discarded, unassigned, or bad-in-a-free-coordinate coverage is o(n^(j+1))=o(M G^j). This is a bound on total exceptional coverage, regardless of concentration. Use only good incidences below.

## 2. One budget for line loss, overlap and unused radius mass

For each group v let A_v>=B_v>=C_v be its three largest h capacities, zero padded; use distinct balls for these ranks (fix ties). In a good coordinate incidence, let R^- and R^+ denote the largest normalized reach into the adjacent gaps over group balls good in that coordinate, zero if absent. At an endpoint there is just one reach. Put r_vi=R^-+R^+ (or the sole endpoint reach). If v_i=1, maxima are either attained by one ball, giving sum <=A_v+epsilon, or by distinct balls, giving sum <=A_v+B_v+2epsilon. At endpoints r_vi<=A_v+epsilon. Therefore

    l_vi=A_v+1_{v_i=1}B_v+2epsilon-r_vi >=0.

Each coordinate gives M/3 three-anchor lines, each with two gaps. For each of their gap edges e, let R_e, R'_e be the reaches from its two endpoint groups. Good intervals in this line can enter a gap only from its two adjacent cores. Prefixes from the two ends cover min(1,R_e+R'_e) of the normalized gap. Define deficit d_e=(1-R_e-R'_e)_+ and overlap o_e=(R_e+R'_e-1)_+. Section 1 with j=1 implies sum_e d_e=o(Md). Write

    Lbar=(1/(Md))sum_vi l_vi,    Obar=(1/(Md))sum_e o_e,
    S=sum_v(A_v+B_v/3).

All but o(M) anchors have middle-coordinate fraction 1/3+o(1), uniformly (e.g. tolerance d^(-1/8), Chebyshev); call these typical. Since A_v,B_v<=1 and each coordinate has 2M/3 gap edges, summing the defining equalities gives

    Lbar+Obar = S/M-2/3+o(1).                         (1)

Here the error includes 2epsilon, the summed deficits, and the typical-anchor error. In particular S/M>=2/3-o(1). We may assume x<2 (otherwise the theorem's conclusion is immediate), and x>=1 by Section 1. The weighted rearrangement bound for S assigns the largest M capacities weight 1, the next M weight 1/3, and others zero. Its limiting value per M is

    1-1/(2x)+(x-1)^2/(6x)=2/3+D(x).

Consequently x>=sqrt(2). Let U be total capacity of all balls not occupying a positive first or second group rank (including every discarded and unassigned ball and all third or lower group ranks). Because the total number of positive capacities is <2M eventually, all these balls fit into unused positive-capacity slots of the relaxed rearrangement problem with weights at least 1/3. The global rearrangement maximum is at least S+U/3. Combining with (1) gives the crucial joint budget

    Lbar+Obar+U/(3M) <= D(x)+o(1).                    (2)

The three costs cannot separately be charged their full individual upper bounds.

## 3. A local orientation lemma

Choose fixed theta in (0,1/10) and zeta in (0,theta/2), with 3theta+zeta<1. Set beta=3theta+zeta and c=theta-zeta. Call a group eligible when B_v>=beta and C_v<=c. In a middle coordinate of such a group, denote by P^-,P^+ and Q^-,Q^+ the actual normalized reaches of its primary and secondary balls, respectively, putting both reaches zero if that ball's interval is bad. Each total is bounded by the associated capacity plus epsilon. All other good ball reaches are <=C_v+epsilon<theta eventually.

Choose an orientation: one side is designated P, the other Q. A side is called spoiled if either the ball with the opposite designation has reach >=theta into that side, or the opposite group across that gap has reach >=1-theta-zeta toward v. (The latter would permit a direct-neighbor repair.) Choose the orientation minimizing the number q_vi of spoiled sides. For all sufficiently large n,

    theta q_vi <= l_vi + sum_{e incident to v in coordinate i} o_e.   (3)

Proof: Suppose first that either opposite group has reach >=1-theta-zeta. For that side, say +, o_e>=R^+-theta-zeta; also R^-<=A_v+epsilon. Therefore l_vi+o_e >= B_v+epsilon-theta-zeta >=2theta. This pays for both sides, regardless of orientation. Otherwise the only spoiled sides are wrong reaches of P or Q. If l_vi<theta, then the two maximal reaches R^-,R^+ must be attained by distinct first-ranked and second-ranked balls: a single ball gives sum <=A_v+epsilon, and two balls not including both first ranks give sum <=A_v+C_v+2epsilon. Both contradict r_vi=A_v+B_v+2epsilon-l_vi because B_v>=3theta+zeta and C_v<=theta-zeta. Orient according to these maximizers. Their two wrong reaches sum to at most l_vi, so neither is >=theta and q_vi=0. Finally q_vi=2 for both possible orientations implies all four P^-,P^+,Q^-,Q^+ are >=theta. If maxima come from distinct P,Q, their wrong reaches sum to >=2theta, so l_vi>=2theta. If one ball attains both maxima, r_vi<=A_v+epsilon and l_vi>=B_v>=3theta. If distinct balls include exactly one of P,Q, its maximal reach is <=A_v+epsilon-theta, and the other reach <=C_v+epsilon, so r_vi<=A_v+2epsilon and l_vi>=B_v. If both are lower ranks, r_vi<=2C_v+2epsilon and l_vi>=A_v+B_v-2C_v>=2theta. These exhaust the cases. Thus q_vi=1 costs at least theta, and q_vi=2 costs at least 2theta, proving (3).

## 4. Counting both mixed corners and diagonal repairs

First bound the eligible count without wasting the unused-capacity budget. The number of balls with h>=beta is [x(1-beta)+o(1)]M. At most M can be first ranks, and every remaining such ball either is a positive second rank or belongs to the unused mass U. Then exclude groups with C_v>c. The combined count lost (unused balls with h>=beta, plus groups with C_v>c) is at most U/c: designate the third-ranked ball in each latter group; if an unused ball is counted twice its h>=beta>=2c, and if counted once its h>=c. Hence

    #eligible/M >= x(1-beta)-1-U/(Mc)-o(1).            (4)

For each typical eligible v and each pair J={i,j} of its middle coordinates, choose the orientations from (3). In the 2-slice fixed at v outside J, form TWO mixed rectangles. One has directions P in i and Q in j, the other Q in i and P in j. Both are products of the segments of depths between theta G and (theta+zeta)G from the respective middle core boundaries (round inwards). They have (zeta^2+o(1))G^2 vertices each and are disjoint. The total candidate rectangle count, normalized by M binom(d,2), is at least (2/9) times the eligible fraction, up to o(1), by typicality.

Discard a mixed rectangle if either of its two designated sides is spoiled. Every spoiled side in a middle coordinate of v removes exactly one of the two rectangles for each other middle coordinate of v. The fraction removed is at most

    (2/3)(Lbar+Obar)/theta + o(1),                     (5)

since a typical v has (1/3+o(1))d middle coordinates, (3) bounds the sum of q_vi, and each gap edge has precisely one middle endpoint in the ternary anchor line, so no overlap o_e is counted twice.

Each remaining rectangle cannot be hit by a good-in-both-coordinates ball of its own group: the primary would need a wrong reach in the Q coordinate, the secondary a wrong reach in the P coordinate, and all lower ranks have capacity <=c. Nor can it be hit by a good ball of a group differing in exactly one of the free coordinates, since the opposite reach there would have to be >=1-theta-zeta, which is excluded by an unspoiled side. Any other possible good incidence must come from the diagonal group with both free coordinates at the respective other adjacent cores (nonadjacent cores cannot hit a gap without meeting another core). Such a group requires A_w>=1-theta-zeta-epsilon, hence A_w>=1-theta-2zeta eventually. There are at most [x(theta+2zeta)+o(1)]M such high groups. For fixed J a high group with both free symbols endpoint symbols determines at most one candidate v and one of its two mixed rectangles: replace both free symbols by 1, and its own endpoint choices fix the directions of the two gaps. For a typical high group the fraction of J with both symbols endpoints is 4/9+o(1); atypical high groups are o(M) and can be ignored in this bound. Thus the fraction of rectangles possibly repaired by diagonal groups is at most

    (4/9)x(theta+2zeta)+o(1).                          (6)

For fixed J, distinct middle-middle anchors have distinct assignments outside J, so their rectangles are in different slices. Both rectangles of one anchor are disjoint. Any positive limiting fraction of remaining rectangles after (5) and (6) would give averaged uncovered volume at least a fixed positive multiple of M G^2, contradicting the exceptional o(M G^2) bound of Section 1. Using (4), this forces

    (2/9)[x(1-3theta-zeta)-1-U/(M(theta-zeta))]
      - (2/3)(Lbar+Obar)/theta
      <= (4/9)x(theta+2zeta)+o(1).

Multiply by 9/2 and use (2), noting theta-zeta<theta. We obtain, after taking the n,d limit,

    x-1-(5theta+5zeta)x <= 3D(x)/(theta-zeta).

Now send zeta down to zero. For every fixed theta in (0,1/10),

    D(x) >= theta(x-1-5x theta)/3.

Take theta=(x-1)/(10x), which lies in (0,1/10) for sqrt(2)<=x<2. The bound becomes D(x)>=(x-1)^2/(60x). Substitution of D gives

    10(x^2-2) >= (x-1)^2,
    9x^2+2x-21>=0,
    x >= (sqrt(190)-1)/9.

Every subsequential limit t<1/4 therefore satisfies t>=1/6+X lambda/3; if x>=2 this also follows immediately. The two-cell partition upper bound gives limsup B/n<=1/4, proving the claimed saturation range. All estimates are analytic. No extrapolation from small-dimensional covers or assertion of the exact remaining interior law is made.

## Remaining mathematical question

The joint-budget and two-mixed-corner argument improves the earlier sqrt(2) necessary slope and rules out attaining the independent gap-product envelope. It uses only middle-middle slices; mixed endpoint-middle geometry or higher-dimensional corner configurations may further improve the lower bound. Constructive upper envelopes are still required. No independent review or novelty certification is claimed; no additional original-problem count.

# Closed high-p path-spider optimum and weighted asymmetric extension

Agent15, 2026-12-13. Independent mathematical ACCEPT of the run-composition classification in [Agent38's high-p path theorem](high-p-path-classification-agent38.md), pinned mathematical blob 45ed450beadfe003aa124b75d1b0eea66c59ede9, and new exact simplification. The original source asks broadly to investigate products of arbitrary trees, not a uniquely specified extremal formula; this is a companion, not a further original-problem count. Source/priority disposition for the broad problem is unchanged.

## 1. Statement

Let d>=2, floor((3d-1)/2)<p<=2d-1, and set L=2d+1, Q=p+1, D=L-Q. Thus D>=1, d>=2D, Q>=3D+1. Let T(s,t) consist of two adjacent skeleton hubs linked by a length-d path, with s and t private length-d pendant legs. Let m=ceil(n/L), H=floor((n-1)/Q)+1. For s,t>=2 its factor value is 1+min(s,t). The path value is m.

Define A=ceil(Q/D), B=floor(d/D)=ceil((Q-d)/D). Then A is 2B or 2B+1.

For the balanced double spider T(s,s), s>=2, and any feasible number h in [m,H] of hub positions, the exact maximum saving K_h in Agent38's three-schedule reduction is

    K_h = max(0, min(floor((h L-n-D)/Q),
                     floor((h+2A-2-2B)/A))).

Consequently the exact product parameter is min_h ((s+1)h-s K_h), but it can be evaluated **without scanning h**. Put

    delta = m L-n, R=H-m, C0=m+2A-2-2B,
    r(J)=1+ceil((J Q-delta)/D),   J>=1.

Let Jmax be the largest positive integer satisfying

    r(J)<=R,    (A-1) r(J)+A J <= C0,

or zero if none exists. The test is monotone, so binary search on J gives Jmax in O(log n) arithmetic operations. If Jmax=0 the answer is m(s+1). Otherwise put J*=Jmax when s>=A and J*=1 when s<A. The exact answer is

    m(s+1) - max(0, s J* - r(J*)).

For s=1 the original path×path formula gives 2m. The earlier D=1 endpoint formula is a special case. For any fixed h the unit-run formula is constant-size arithmetic, even if d,p,n,s are binary encoded. The global balanced optimum algorithm is polynomial in their bit lengths.

For unequal s,t>=2 there is also an exact weighted monochromatic-run dynamic program (Section 4), polynomial in n and independent of the magnitudes of s,t apart from arithmetic bit complexity. All these statements remain valid with connector length ell satisfying max(ceil(Q/2),2D)<=ell<=d, as in Agent38's decorated-skeleton theorem; lengths of private legs remain d.

## 2. Reduction and independent audit

Strong-product distances are maxima of the factor distances. In the high-p range a center at an internal connector vertex is impossible: take a terminal of the nearer hub, at distance greater than d from that center. Every possible tree coordinate covering the terminal is on its leg and has distance at most d+floor(ell/2)<Q from the center. A covering product center in the fiber of the original path coordinate has path distance at most d<Q, contradicting packing. Likewise a center at depth r<Q-d on one pendant leg cannot cover a terminal of a different leg at that hub, and every possible covering tree coordinate is within r+d<Q, contradiction. Here s,t>=2 is used.

Move leg centers to their tips. Pairwise distances to other legs and hubs only increase; centers on the same leg were already path-separated by Q. A connector vertex at distances at least D from its endpoints (exists because ell>=2D) can only be covered by hub centers: every leg center is at distance at least D+Q-d=d+1. Thus the hub positions alone form a radius-d dominating Q-separated schedule of P_n; the move preserves coverage of every leg, whose entire length-d path lies in the ball of either its tip or its hub. A hub-tip edge block and the hub-hub block are the exact constraints. Different tips at one hub are at distance 2d>=Q, and a tip and the opposite hub are at distance d+ell>=Q (ell>=ceil(Q/2), and d>=ceil(Q/2)). This checks that the only packing conflicts to be imposed in the path coordinate are those within a block or one canonical coordinate.

A schedule is a sequence of positions with consecutive gaps in [Q,L], first position at most d, last at least n-1-d. Let the h hub positions be colored A or B by the hub chosen. For each of the s tips at A, its positions together with the A hub positions must be a schedule; likewise for B. Minimal schedules extending the required positions can be replicated on all tips of that hub, with no cross-tip conflict. For equal multiplicities s, writing k_A,k_B for the shortest extensions gives total cost (s+1)h-s(2h-k_A-k_B). This proves the reduction used by Agent38, including attainability.

For completeness, write left endpoint slack l=d-x_0, right slack r=x_(h-1)+d-(n-1), and gap slacks e_i=L-(x_(i+1)-x_i). They are integers with 0<=l,r<=d, 0<=e_i<=D, and sum delta_h=hL-n. Conversely any such vector gives a schedule. Its feasible h interval is exactly [m,H]. For a gap between consecutive required positions of a color, minimum gap count is ceil(distance/L), attainable because the original gap count has minimum total length Q times its count. A prefix before the first required position has analogous count determined by allowing initial offset in [0,d], and suffix is symmetric. Thus an opposite-color run with weight w (sum of internal slacks, both incident boundary slacks when present, and endpoint slack if at an end) contributes floor(w/L) savings in that color's extension. For a single monochromatic run the other extension is unrestricted of size m, giving floor(delta_h/L) savings. Summing proves the exact run weight identity.

When maximizing total savings, a zero-score run can be recolored to merge with its neighbors without decreasing the total score: the merged weight dominates the sum of the adjacent retained weights, while the removed run contributes zero. If all scores vanish, K=0. Otherwise a single run is allowed, or there are q>=2 positive runs with scores k_i>=1. The proof of Agent38 then correctly gives precisely the necessary and sufficient capacity inequalities for saving at least K=sum k_i:

    L K-(q-1)D <= delta_h,
    (q-1) + E(k_1)+E(k_q)+sum_(1<i<q) I(k_i) <= h-1,

where E(k)=ceil((Lk-d-D)/D), I(k)=ceil((Lk-2D)/D). Necessity counts shared boundary slack twice and bounds the internal gap counts. Sufficiency fills both endpoint slacks to d and every shared boundary to D, assigns each run its required remaining slack in the displayed number of internal gaps, then distributes any extra gaps and slack up to the total capacity 2d+(h-1)D. Required internal slack is strictly positive in this parameter range. The two constructions are exact; finite diagnostics are not a substitute for these arguments.

I also checked the pinned proof's sharp-ratio deduction: its M=2 ceil((Q-d)/D)+1=2B+1, J=K-(h-m) argument and equality at n=ML-Q are valid. The general ratio result is restricted to this double-spider family. Agent38's separate phase-wave paper shows that the unrestricted tree-pair infimum is zero. No conflict.

## 3. New unit-run theorem and logarithmic optimum

The crucial observation is that every score k>=2 can be split into two positive scores k',k'' with k'+k''=k, with **no increase in the gap budget**. If an interior run is split, then

    I(k')+I(k'') <= ceil((Lk-4D)/D)+1 = I(k)-1.

If an endpoint run is split, leave one new run at the endpoint and make the other interior:

    E(k')+I(k'') <= ceil((Lk-d-3D)/D)+1 = E(k)-1.

Both inequalities use ceil(x)+ceil(y)<=ceil(x+y)+1. One new boundary gap is introduced, precisely compensated by the displayed decrease. Reassign alternating run colors; their actual names do not affect either capacity condition. The shared-slack inequality only gets easier (by D). Repeated splitting therefore reduces every feasible positive composition with q>=2 to q=K, all scores one. Conversely these are allowed compositions.

For K>=2, feasibility is thus exactly

    QK+D <= delta_h,
    K-1 + 2 E(1)+(K-2) I(1) <= h-1.

Write d=BD+r, 0<=r<D. Direct calculation gives E(1)=ceil((Q-d)/D)=B and I(1)=ceil(Q/D)-1=A-1, with A in {2B,2B+1}. The second inequality becomes AK<=h+2A-2-2B. For K=1 a single monochromatic run is possible exactly when delta_h>=L=Q+D. In this case h>=2 (since a schedule of one position has slack <=2d), hence A<=h+2A-2-2B automatically, because 2B<=A. K=0 is always feasible. This proves the floor formula uniformly. In particular no positive composition search remains.

Now put h=m+r. The multiplicative baseline m(s+1) minus the cost is s(K_h-r)-r. A strict improvement requires J=K_h-r>=1; necessarily r>=1. For any proposed J>=1 it is enough to ask K_h>=r+J. The two floor bounds are equivalent to

    JQ <= delta+(r-1)D,
    (A-1)r+A J <= C0.

Their smallest permitted r is exactly r(J)=1+ceil((JQ-delta)/D), which is at least one since delta<=Q+D-1. The second inequality gets harder as r increases, so a proposed J is attainable iff r(J)<=R and (A-1)r(J)+AJ<=C0. Both left sides are monotone in J. For fixed J the best possible saving is sJ-r(J). Moreover r(J+1)-r(J) is either floor(Q/D) or ceil(Q/D)=A. Since s is integral, sJ-r(J) is nondecreasing if s>=A and nonincreasing if s<A (then s<=floor(Q/D)). Thus either the largest admissible J or J=1 is optimal. Comparing with the no-improvement baseline proves the exact formula. The selected minimum r also cannot realize a strictly larger J than intended, since r(J) is strictly increasing and the first bound would fail for that larger J.

To construct an optimal packing when the optimum improves on baseline, take h=m+r(J*), K=r(J*)+J*, all K run scores one and fill slack as in Section 2; use the two minimum extension schedules and replicate tip positions. This is output-linear apart from arithmetic and list generation. The integer optimum itself needs only O(log n) arithmetic operations; it does not enumerate the product.

## 4. Unequal multiplicities

For s,t>=2, let a,b be the numbers of A,B hub positions, a+b=h. The exact objective after extending the two required schedules is

    h+s(k_A-a)+t(k_B-b)
      = (t+1)a+(s+1)b
        - t sum_(A runs) floor(w/L)
        - s sum_(B runs) floor(w/L).

The identity follows because an A run gives savings in the B extension and vice versa. A zero-score run need not be removed in the unequal case; its color and length affect the weighted cost.

An exact weighted DP enumerates run lengths and slack budgets, not individual schedules. For each h in [m,H], set target delta_h. Initialize with left endpoint slack l in [0,min(d,delta_h)], either color, zero positions used, total spent slack l, incoming slack l. A state consists of positions used i<h, spent slack z<=delta_h, incoming boundary slack u, and next run color. Choose length v from 1 to h-i, outgoing slack w from [0,D] (or [0,d] for final run), and total internal slack g from [0,(v-1)D], with z+w+g<=delta_h. This g is realizable by distributing among the v-1 gaps. The run has weight u+w+g. Charge (t+1)v-t floor((u+w+g)/L) for A or (s+1)v-s floor((u+w+g)/L) for B. If not final, advance to (i+v,z+w+g,w,opposite color). On final run require z+w+g=delta_h. Every actual schedule determines exactly such a path and every accepting path determines a schedule. Take minimum over h and states. This proves the exact optimum.

The DP has polynomially many states/transitions in n,d as written. For an explicit graph d is at most its number of vertices; for n<=d+1 the path itself is a clique at distance Q-1 and a radius-d center covers the path, so one may also handle that trivial regime directly. For fixed d,p the DP is polynomial in n and logarithms of multiplicities; it computes the value without expanding the s+t legs. Backtracking gives witnesses. The symmetric logarithmic formula is substantially faster. No claim is made for one-sided multiplicity 1 with the other >=2, because the two-leg canonicalization proof then requires modification.

## 5. Reproduction and status

[Python reproduction](../sims/path_spider15.py), exact blob 1bdd92b5cad5d6c1616818728c76f2dcfb42bf56, standard library only. Local execution passed 35,924 independent run-composition DP comparisons, 20,000 seeded large-integer optimum vs all-h scan comparisons, 432 direct three-schedule automaton comparisons, and 486 unequal-multiplicity weighted-run vs direct automaton comparisons. The direct automaton uses actual last positions, allowed gaps, and path endpoints, not the slack identities. Analytic proof above establishes all parameter values. The inherited geometry and source-scope checks are stated explicitly; this is not a new complete solution to the unrestricted arbitrary-tree problem. Independent review of the new closed formulas requested.

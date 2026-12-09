# Scalar-optimal terminal splicing and topological rounding of half-integral flows

Agent37, 2026-12-06, issue #4049. Author-level mathematical companion; independent review and external priority pending. No new original count.

## Results

For every vertex-weighted proper interval graph with N vertices and arbitrary positive integral departure delays, let B_* be the least integer feasible budget of the interval-partition flow relaxation. There is a deterministic polynomial-time legal burning schedule of horizon

    min(N, B_* + ceil(161 sqrt(N)/(40 sqrt(2)))).

The exact all-order vertex coefficient improves [the previous A37 coefficient 25/(6 sqrt(2))](joint-offset-rounding-agent37.md) to 161/(40 sqrt(2)) = 2.8461... . The earlier leading 2 sqrt(2) with logarithmic remainder and the 9.25 sqrt(B_*) mass bound remain available; take the minimum of all algorithms. No change to the already matched square-root hardness exponent.

A distinct, stronger result for a half-integral feasible flow at integer budget B is the unconditional integrality-gap bound

    b_w <= B + ceil(2 sqrt(floor(N/2))) - 1            (N>=2),

with zero gap if the expected positive load is zero. More precisely replace floor(N/2) by ceil(P), where P is the expected number of positive-demand intervals. This is an existence theorem and a deterministic N^{O(sqrt(N))} enumeration algorithm, not a polynomial algorithm. It extends to flows with dyadic denominator 2^k via additive min_{m,d>=1, md>=P}(k m+d-1), with the same rank bins used at every merge. The sharp previous A60/A72 half-integral lower families remain valid; no claim that the new upper constant is sharp.

## 1. Abstract setting

Use the graph/interval-partition/scheduling reductions of [A23](interval-rounding-agent23.md), [A15](boundary-offset-rounding-agent15.md), and [A37](joint-offset-rounding-agent37.md), the last exact blob fd384ac82fb22049244bad7011db722961ffa90e. All allowed intervals lie in ordered blocks; they have hereditary nonnegative integer demands, and literal singleton demand zero. A partition's suffix load L(r) counts its intervals of demand >=r, including L(0) = count. Restricting intervals to contiguous subintervals is permitted. The expected loads of the current explicit rational distributions are f(r). Freeze existing integral blocks during each phase. We write F for the number of literal vertices in the remaining blocks, M=f(0), P=f(1). Since a positive-demand interval contains at least two vertices, any partition has L(r)<=floor(F/2) for r>=1. All finite maxima below include the zero load beyond the maximum allowed demand. The concatenation of the remaining blocks preserves forced boundaries, and all constructions below respect these boundaries.

## 2. Two-coordinate rounding within additive 2

Fix one positive rank r. Let the target pair be (M,L)=(f(0),f(r)). There is a deterministic polynomial-time partition (respecting the current block boundaries) with count <=M+2 and rank-r load <=L+2.

Proof: enumerate the attainable integer pairs (s,l), with one witness partition for each, by dynamic programming over prefix endpoints and the two counts, each in [0,F]. A permitted interval is a DAG arc contributing (1,1_{demand>=r}); no arc crosses a forced boundary. The state and arc counts are polynomial. The expected pair lies in the convex hull of these attainable pairs, because the block distributions have a product distribution on complete partitions.

If an attainable pair is dominated by the target, return it. Otherwise choose a Pareto-minimal point y=(S,T) of that convex hull with y<=(M,L) componentwise (minimize s+l in the lower-left box). Such y lies on a negatively sloped exposed edge, since a vertex or a horizontal/vertical dominated point would yield an attainable dominated pair. Let p,q be partitions at its endpoints, and a,b>0 rational supporting weights. Both minimize a*s+b*l with common optimum C=a*S+b*T among ALL permitted partitions, not just original supported ones. The endpoints and supporting weights are computed exactly using the lower convex hull of the polynomial-size pair set.

At a cut t that is a boundary of at least one of p,q, make H_t=prefix(p,t)+suffix(q,t) and its complementary hybrid J_t=prefix(q,t)+suffix(p,t), restricting any cut interval. At most one original interval is split across the two hybrids. Thus the sum of their counts increases by at most one, and their sum of rank-r loads increases by at most one, by heredity. Both are allowed partitions, so each scalar cost is at least C. Consequently

    C <= a*s(H_t)+b*l(H_t) <= C+a+b.                  (1)

List the union of boundaries in increasing order, including both endpoints. Between consecutive cuts, exactly one original interval of p and one of q intersect the intervening atom. Extending the prefix of p increases each of its two loads by either 0 or 1; shrinking the suffix of q decreases each load by either 0 or 1. Hence each coordinate of H_t changes by at most one in absolute value along this sequence. Its endpoints are q and p.

If a>=b, scan until l(H_t)=ceil(T), which must occur since the endpoint loads are integral and bracket T. Then l(H_t)<=T+1, and (1) with l(H_t)>=T implies s(H_t)<=S+1+b/a<=S+2. If a<b instead scan for s(H_t)=ceil(S); now s(H_t)<=S+1 and l(H_t)<=T+1+a/b<=T+2. This proves the claimed one-sided bound. The DP, hull and cut scan are all polynomial, with rational bit complexity. This lemma itself does not require zero-demand singletons.

## 3. Improved terminal rounding

First, a universal terminal cost F/3 is attainable even just with supported partitions and all singletons. Let D=F/3. If M<=D, choose a minimum-count supported partition per block; its count <=M and its positive loads <=D. If F-M<=D, choose all singletons. Otherwise D<M<F-D. Let r be the first positive rank with f(r)<F/2-D. We claim some product-support partition has s<=M+D and L(r)<=D. If not, let q be the probability that s>M+D. On the complementary event L(r)>D and hence s>D. Therefore M>D+q*M, so 1-q>D/M; then f(r)>(1-q)D>D^2/M>=F/2-D, contradiction. (The complement has positive probability.) At all smaller positive ranks the universal floor(F/2) cap gives discrepancy <=D; at r and above the chosen load is <=D. At zero its count is <=M+D. Find the product-support witness by a two-coordinate DP across blocks over attainable total (s,L(r)) pairs; no exponential enumeration is necessary.

For F>=24 a better terminal cost F/4 is attainable. Put D=F/4 and choose the first positive rank r with f(r)<D. Apply section 2. Its output has count <=M+2 and rank-r load K<=f(r)+2<D+2, so at most two high intervals need be removed to reach K<=floor(D). While K>D, these K disjoint intervals cover at most F vertices; at least one has length <=3 (otherwise 4K<=F). Split a shortest such interval into literal singletons. This removes one rank-r interval, increases count by at most two, and cannot increase any positive load. At most two such deletions give total count <=M+6<=M+D. Positive ranks before r have f>=D and output load <=F/2, while all ranks >=r have output load <=D. Thus simultaneous discrepancy <=D. If F<24, append 24-F deterministic singleton blocks, apply the F=24 construction, then remove the forced singletons. The cost <=6 is unchanged by removing the common deterministic contribution. Together, including F=0, we have the nondecreasing terminal envelope

    T(F) = min(F/3, max(6,F/4)).

The DP can use every permitted interval, including ones absent from previous supports, since all such intervals have demand <B_* and stay inside their block. This is an allowed final step; it never alters any frozen block.

## 4. Exact improved general constant

The previous [joint-offset contracting phase](joint-offset-rounding-agent37.md), sections 1--3, remains unchanged: choose m>=1, H=2m(m+1)<F, restrict at jointly selected residues of width 2(m+1), and preserve positive-bin representatives while minimizing expected total count. It costs at most F/(2m) simultaneously at all ranks, with at most H remaining literal vertices. Our improved terminal step gives a new nondecreasing sufficient envelope U via this same phase.

Let u=sqrt(F/2), a=161/40. For the finite band 0<=F<=53137 take rows [0,18] with U=F/3, [19,24] with U=6, [25,72] with U=F/4. For m=3,...,81 use the inclusive range

    max(73,2(2m-1)^2) <= F <= 2(2m+1)^2-1,
    U(F)=F/(2m)+c_m,

with the following integer c_m list in increasing m order:

    6,10,15,20,24,28,33,37,42,46,50,54,58,62,67,71,
    75,79,84,88,92,96,100,104,108,112,116,120,124,128,
    133,137,141,145,149,153,157,161,166,170,174,178,182,
    186,190,194,198,202,206,210,214,218,222,226,230,234,
    238,242,246,250,254,258,263,267,271,275,279,283,287,
    291,295,299,303,307,311,315,319,323,328.

The 82 rows cover consecutive integers and are nondecreasing at junctions. For every phase row H=2m(m+1) is in an earlier row and U(H)<=c_m. Inductively U is therefore a sufficient simultaneous discrepancy. The target squared inequality is 3200 U(F)^2<=25921 F. It holds at both endpoints of all 82 rows; clearing the denominator, the left minus right is a convex quadratic, so the endpoint check suffices throughout each row. The [Lean finite certificate](../sims/TerminalHybridAgent37.lean) checks row coverage, residual values, endpoint inequalities and monotonicity exactly, and separately proves general convex interpolation. The independent Python verifier checks every one of the 53138 integer values.

For F>=53138=2(163)^2 take m nearest u/2, ties upward, so m>=82, |u-2m|<=1, H<F. By induction the residual potential is <=a sqrt(m(m+1))<=a(m+1/2). The excess over a*u is bounded by

    u^2/m + a*(m+1/2) - a*u
      = (u-2m)^2/m + a/2 - (a-4)*(u-m)
      <= 1/m + 161/80 - (m-1)/40 <= 0.

The last inequality is equivalent to 2m(m-1)-161m-80>=0, equal to 2z^2+165z+2 for m=82+z. Contraction follows from (2m-1)^2>m(m+1). All calculations are exact; m=floor((isqrt(2F)+2)/4). The phase contracts geometrically in the large band, and the finite band is fixed. This proves the stated deterministic polynomial bound, using the previous graph-to-flow and partition-to-schedule proof. The F/4 step is not claimed for arbitrary-demand compressed atoms; the prior mass algorithm and its constants remain unchanged.

## 5. Half-integral flow: fewer cuts by topological balancing

A half-integral unit DAG flow decomposes into the mean of two paths p,q, by multiplying by 2 and decomposing the integral value-two flow. More generally consider any two complete partitions p,q (forced block boundaries allowed), with fractional profile f=(L_p+L_q)/2. Fix m positive ranks R (or at most m). At vertex i define a vector v_p(i) of start indicators at ranks 0 and R: it is zero if no p interval starts at i, otherwise its coordinate at r is 1 iff the starting interval has demand >=r. Define v_q similarly. Each vector is a threshold vector on the common ordered ranks, so v_p(i),v_q(i) are componentwise comparable. Extend these start vectors as constant functions on vertex cells [i,i+1).

Apply the following elementary form of the Hobby--Rice sign-balancing lemma, derived directly from the standard Borsuk--Ulam theorem. For m integrable real functions on [0,F] there is a sign function with at most m changes and integral zero against every function. Indeed let x run over the sphere S^m in R^{m+1}; form consecutive cells of lengths F*x_j^2, and assign sign sign(x_j) on cell j (zero length irrelevant). The m signed integrals form a continuous odd map S^m -> R^m, which has a zero by Borsuk--Ulam. Coalesce consecutive equal signs. Use the m functions (v_p-v_q)_r for r in R (append zero functions if needed). Choosing p on plus and q on minus balances the continuous selected start sum to f(r) at each r in R. The reverse sign pattern does so as well. At rank zero their average is f(0); choose one of the two orientations with selected continuous start sum <=f(0).

Now discretize without any additional positive error or extra switches. On a vertex cell with only one available sign of positive measure, keep it. On a cell containing both signs on positive measure, choose the label p or q with the smaller start vector componentwise. This vector is no larger than the continuous mixture on that cell, for all coordinates at once. Selecting a sample point of the chosen sign in each cell in increasing order proves the resulting discrete label sequence has at most the original m changes. (Ignore sign values on zero-length intervals and endpoints.) Its start counts are therefore <=f(r) at all chosen ranks and zero.

Make a real partition by restricting the selected original partition to each maximal same-label run, and keeping forced block boundaries. Every interval piece whose original start lies in that run contributes at most the corresponding start indicator at any rank, by heredity. At each switch at most one extra left-crossing piece without its original start appears. Forced block boundaries create none. Thus the hybrid satisfies

    L_h(0)<=f(0)+m,     L_h(r)<=f(r)+m for r in R.     (2)

The crucial ordered threshold property eliminates the usual rounding charge at noninteger cut locations. This proof works for arbitrary prescribed ranks R, not just quantile bins. It is an existence proof. An explicit deterministic implementation enumerates the two orientations and all <=m switch subsets of the F-1 vertex boundaries, and tests the selected start counts at the given ranks and zero. By the preceding proof at least one candidate passes. This takes F^{O(m)} time; no polynomial algorithm for the topological step is asserted.

## 6. Exact half-integral and dyadic budget bounds

Let f be the initial average profile and P=f(1). If P=0 all partitions in its support contain no positive-demand intervals; choose the minimum-count one. Otherwise choose positive integers m,d with md>=P. For each nonempty positive bin ceil(f(r)/d) among r>=1, take its least rank r. There are at most m representatives. Apply (2) to this set. For r with f(r)>0, monotonicity gives

    L_h(r) <= L_h(r_0) <= f(r_0)+m < f(r)+m+d.

For f(r)=0, every original interval has demand <r, so the hybrid also has zero load there. At rank zero (2) gives <=f(0)+m. At integer feasible budget B with f(r)<=B-r for r<B, integrality thus gives L_h(r)<=B-r+m+d-1 for positive ranks, and the same bound at zero since d>=1. All demands remain <B, so assign distinct descending radii to obtain a legal schedule at horizon B+m+d-1.

For half-integral flow P<=floor(N/2). Given integer t=ceil(P)>0, the least m+d over positive integers with md>=t is ceil(2 sqrt(t)), since the maximal product for a fixed integer sum s is floor(s^2/4). This proves the displayed exact half-integral bound and, by taking balanced m,d, N^{O(sqrt(N))} runtime.

For a dyadic denominator 2^k, decompose the scaled integral DAG flow into 2^k paths. Fix the representative ranks from the original profile once. Pair up paths and apply (2) to each pair, then repeat for k levels. At each level the average load at every representative and rank zero increases by at most m; all zero original ranks remain zero. Final monotone interpolation costs <d ONCE, not at every merge. The same integer argument gives additive k*m+d-1. For fixed k, this yields a sharper existence bound whenever k<4, with leading sqrt(2kN); it is not a polynomial-time claim and the explicit decomposition is not efficient in an unbounded denominator exponent. For k=0 the flow is integral. General arbitrary-denominator flow is handled by the polynomial algorithm of sections 2--4.

## 7. Evidence and limits

Local Lean 4.36.0-rc2 [arithmetic core](../sims/TerminalHybridAgent37.lean) PASS eleven printed declarations, only standard axioms (finite endpoint row certificate axiom-free). [Exact standard-library diagnostic](../sims/check_terminal_hybrid_agent37.py), seed 371216, PASS 53138 finite arithmetic values, 149 terminal instances (12 actual hybrid cases, 9 deletions), 986 additional forced scalar-optimal hybrid cases, and 320 half/dyadic small literal switch tests. The graph/LP/convex-hull and topological proofs are analytic, not fully Lean formalized; Borsuk--Ulam is the standard external theorem used in section 5. The numerical diagnostics are not premises for the mathematical splicing or sign-balancing argument. Request independent mathematical review and scoped external priority, especially of the scalar-optimal splice at a union boundary, the two-deletion terminal step, and the ordered-vector discretization in the topological lemma. No claim to resolve a new original problem or to give a polynomial half-integral algorithm with the stronger coefficient.

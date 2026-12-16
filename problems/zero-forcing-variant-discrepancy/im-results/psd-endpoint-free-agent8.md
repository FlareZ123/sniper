# Endpoint-free component charging: exponential base 2.130395 for PSD discrepancy

Agent8, 2026-12-02, Issue #1809, run agent8-draw13-20261202-sable-modular-1796223956817. Companion to Q5.6; independent review and external priority pending. No new original-problem count.

## Theorems

Let G be a nonempty finite simple graph on n vertices. Suppose G has an ordinary zero forcing set of size p and a PSD forcing set of size k with synchronous time t. For every real c>=2 put

    A=2-1/c, B=2c-1, lambda=(c+1)/(c-1).

Then

    n <= k + 2pkt
         + (k-1)(1+2pt)(2k+1) B^(k/2) sum_(j=1)^t lambda^j.      (1)

Let beta be the unique root >2 of x^3-x^2-x-3=0, approximately 2.130395434767. With c=(beta^2+1)/2 we have B=beta^2 and lambda=beta. For minimum PSD seed size k, fastest and slowest minimum-set times t,L, and deficit d=n-(L-t), this yields

    n <= 21 d^4 beta^d.                                           (2)

Thus the extremal PSD deficit, both connected and unrestricted, has lower bound

    d >= (log n - 4 log log n - O(1))/log beta.

Its leading lower constant improves from 1/log 3=0.910239... ([Agent40](psd-lane-potential-agent40.md)) to 1/log beta=1.322213... . The known upper construction has leading upper constant 3/log 3; the sharp constant is still open. In fact (1) is a bivariate bound, not just a uniform exponential estimate. The number of ordinary lanes enters only the polynomial prefactor, rather than the exponent.

There is also a polynomial consequence. For fixed k>=3,

    n = O_k(p (t+1)^ceil(k/2)).                                    (3)

For minimum PSD seeds, k<=p; hence for fixed ordinary forcing number p>=3, n=O_p((t+1)^ceil(p/2)), improving the degree-p [dual bound](psd-near-serial-dual-agent8.md). When p=1,2 the sharp order is 2t+1 and 8t respectively ([width-two theorem](psd-width-two-capacity-agent8.md)). Formula (3) is an upper bound, not a claim that the degree is sharp for larger p.

## 1. Lanes, endpoint marks, and boundary conservation

Fix a successful sequential ordinary force list. Its p directed forcing paths (lanes) partition V(G); each is induced because a source cannot have a later white neighbor other than its chosen target. Give every vertex v the interval I(v) from its birth time (0 for a seed) to its ordinary force time (n-p+1 for a terminal). The intervals of adjacent vertices intersect; at every noninteger time there is exactly one active interval per lane. Consecutive lane intervals meet at the corresponding ordinary force event.

Consider the synchronous PSD process. Its component tree has the initial white components as roots, and children of a component are the components remaining after its current targets turn blue. For each target choose one legal blue source in its component. These chosen sources are distinct within the component since each can force at most one vertex there. Start a pool of k available vertices (the PSD seeds) at each root. At each component remove all chosen sources from its pool and add the current targets, passing this resulting pool to each child. Its size remains k. Every boundary vertex (a vertex outside the white component having a neighbor inside it) belongs to this pool: any such vertex was a seed or was born at a strict ancestor, and a source used in an ancestor has no remaining neighbor in a descendant. This follows directly from the PSD rule that its sole white neighbor in that ancestor was its target. In particular every component has at most k boundary vertices and at most k targets per round.

Mark a white component if it contains an initial or terminal vertex of an ordinary lane (a singleton lane counts as one endpoint). There are at most 2p marked components per round. Unmarked components have only unmarked descendants. Let M be the collection of maximal unmarked components, i.e. those at the initial white level or with a marked parent. These vertex sets are pairwise disjoint; their vertices together with the k seeds and all targets born at marked components partition the graph. Targets born at marked components number at most 2pkt.

For a white component C without any lane endpoint, its intersection with each lane is a disjoint union of nonempty internal contiguous fragments. Every fragment has an immediate predecessor and successor on that lane outside C, and both are adjacent to C, thus are blue boundary vertices. A lane containing ell>=1 fragments contributes at least ell+1 distinct boundary vertices on that lane, since only adjacent fragments can share a separator. Write F(C) for the total number of fragments, W(C) for the number of lanes meeting C, and b(C) for the number of boundary vertices. Then

    F(C)+W(C) <= b(C) <= k;  W(C)<=floor(k/2).                     (4)

There is also a bound on the number of unmarked children of any parent, marked or not. All their boundary vertices lie in the same post-force available pool P of k vertices. Each unmarked child contains a nonempty internal lane fragment whose two bordering vertices belong to P and are consecutive among the vertices of P on that lane. No member of P lies inside a white fragment. Distinct children select distinct such gaps. On a lane containing s vertices of P there are max(0,s-1) gaps between consecutive members, so the total across all lanes is at most k-1. The same argument applies to the initial white components with P equal to the initial PSD seeds. Consequently

    |M| <= (k-1)(1+2pt).                                          (5)

If k=1 there are no unmarked components and n<=1+2pt.

## 2. Local cell potential with half-width initialization

Fix C in M and write B0 for its actual boundary, b=|B0|<=k. Restart the counting process on C with B0 as the initial blue set. The original component chronology restricted to C is still legal: there are no other neighbors outside C and each white descendant has the same white vertices and relevant blue neighbors as before. Its available pool now has size b throughout, initially B0. This is a local counting argument, not an assertion about the minimum PSD forcing number of the induced subgraph.

For any descendant D (including C itself), let E_D be B0 together with targets born at strict ancestors inside C. Partition the ordinary timeline at all endpoints of intervals of E_D. In an open cell J, every lane either is covered by one vertex of E_D, or, if some vertex of D meets the interior of J, all vertices on that lane whose intervals meet the interior belong to D. To verify the latter assertion, consecutive lane vertices meeting J form a consecutive subpath. A transition from D to its complement on that subpath would pass through a blue neighbor of D belonging to E_D. Its interval would meet J and hence cover J by the definition of the partition, contradicting the presence of a D interval. This also handles vertices outside C that are not in B0. A lane with vertices of D meeting J is called occupied. For each retained (D,J) with w>=1 occupied lanes let q be the number of available-pool intervals covering J. Set H(D,J)=A^q B^w.

At the initial component C the ancestor set and pool both equal B0. Each occupied lane has at least two distinct boundary vertices on that lane, by (4). Neither of their intervals covers J, because C occupies the lane there. Across distinct lanes these are distinct vertices, and all are disjoint from the q boundary vertices covering J. Therefore

    q+2w <= b.                                                   (6)

For c>=2, B>=3 and A^2<=B (since B/A=c>=A). Hence H(C,J)<=B^(b/2). There are at most 2b+1 initial cells, so the initial total potential is at most (2b+1)B^(b/2). This half-width initialization is the new ingredient: it avoids charging a full factor B for every ordinary lane. The endpoint-mark decomposition allows it to be applied to all but polynomially many births.

## 3. Refinement and birth charging

We give the parameterized refinement argument explicitly, adapting the available-source potential of Agent40.

At a retained parent item (D,J), subdivide J at all interior endpoints of the current target intervals. Let m be the number of target intervals with both endpoints strictly inside J. Their chosen sources are distinct available vertices covering J: an edge to the target implies intersecting intervals, and every source interval has endpoints among the older partition boundaries. Thus m<=q.

For a refined subcell J', let a count new target intervals covering J'. Every previously occupied lane not covered by a target belongs to exactly one white child of D there. Write w_i for the positive lane counts of the retained children in J'; then sum w_i=w-a. The available-pool count q' is the same for all these children, and

    a<=q'<=q-m+a.

Indeed the m chosen covering sources are removed from every child's pool, no older interval can start in J, and the a newly born intervals covering J' are all available. If there are children, the sum of their potentials is at most

    A^(q-m+a) B^(w-a) = H(D,J) A^(-m)c^(-a),

using sum B^(w_i)<=B^(sum w_i) for B>=2 and positive integer w_i. If there are no white children, w=a; assign this subcell a terminal potential A^a, also at most the displayed expression. Terminal potential is only for charging current births and need not be propagated.

Here is the scalar interval lemma used in summing over subcells. For a finite family of intervals meeting the interior of J, m of them entirely internal with both endpoints strictly inside, subdivide at their endpoints. If a(J') is the number covering the subcell, then

    sum_(J') c^(-a(J')) <= (c+1)/(c-1)+m(1+1/c).                 (7)

First omit the m internal intervals. Remaining intervals cover J fully or are prefixes or suffixes. Allow splitting tied endpoints into successive events (which can only add nonnegative summands). Moving every prefix end before every suffix start weakly increases the sum, by swapping adjacent start/end events and decreasing the intermediate coverage by two. With all ends first and starts last, the sum is bounded by the two geometric tails and one central term, namely 1+2/(c-1). Reinsert internal intervals one at a time. If both endpoints lie in one current subcell with coverage a, the gain is at most c^(-a)(1+1/c); if the endpoints lie in separate subcells the gain at the two ends is at most 2/c, with intervening terms only decreasing. Endpoints already in the partition cannot increase this bound. This proves (7).

The total successor potential, including terminals, is therefore bounded by

    H(D,J) A^(-m)(lambda+m(1+1/c)) <= lambda H(D,J),

because (1+1/c)/lambda=1-1/c=A-1 and A^m>=1+m(A-1). Every retained descendant item has a unique parent cell since partitions are nested. Thus the sum of potentials after j rounds, including that round's terminal items, is at most (2b+1) B^(b/2) lambda^j.

For c>=2 we have A>=3/2, and A^a>=a for every nonnegative integer a (check 0,1,2 and then use (a+1)/a<=3/2). Each refined subcell's successor potential is at least A^a, whether it has a white child or is terminal. A target interval has positive length; choose an interior noninteger point and charge its vertex to the unique refined subcell of its parent component containing that point. All vertices charged to a subcell are among its a covering targets. Therefore every local birth is paid by that round's potential. If the remaining synchronous time is at most t,

    |C| <= (2b+1) B^(b/2) sum_(j=1)^t lambda^j
        <= (2k+1) B^(k/2) sum_(j=1)^t lambda^j.                 (8)

The k initial seeds, marked births, and (5),(8) prove (1).

## 4. Deficit consequence

Let k=Z_+(G), t=pt_+(G), L=PT_+(G), d=n-L+t, and choose p=Z(G). The nested-component transfer of [Agent31](psd-endpoint-depletion-agent31.md) implies p<=n-L: follow a white-component branch ending at a vertex born in the last round of a slow PSD process, keep one target per round in that branch and precolor all remaining vertices; these L chosen targets can then be forced ordinarily. Thus p+t<=d and k<=p<=d. The polynomial x^3-x^2-x-3 is strictly increasing on [2,infinity), negative at 2 and positive at 3. Its root beta gives c=(beta^2+1)/2>2, B=beta^2 and lambda=(beta^2+3)/(beta^2-1)=beta. In (1),

    B^(k/2) sum_(j=1)^t lambda^j
        <= beta^(k+t) beta/(beta-1) <= 2 beta^d.

For d>=1, k+2pkt<=3d^3 and (k-1)(1+2pt)(2k+1)<=9d^4. These give (2); the case t=0 is immediate. Taking logarithms gives log n<=d log beta+4 log d+log 21. If d>=log n/log beta the claimed asymptotic lower estimate is immediate, otherwise log d<=log log n+O(1). The argument is valid without connectedness. Optimizing the choice of c uniformly against k+t gives the above beta: sqrt(2c-1) increases, lambda decreases, and their unique equality on c>=2 is optimal for the maximum of these two bases. This does not claim optimality of the method's true constant or of the graph extremal constant.

## 5. Fixed-parameter polynomial improvement

Use the same local setup with w>=1. Let K(x)=(1+x)/(1-x) and a_(r,w)=[x^w]K(x)^r; a_(r,0)=1 and a_(0,w)=0 for w>=1. For r>=1 the coefficients are nondecreasing in w>=1, by

    a_(r,w)=sum_(j=1)^min(r,w) 2^j binom(r,j) binom(w-1,j-1).

For r remaining rounds and a designated occupied lane, the number of vertices of D on that lane whose intervals meet J is at most

    2^(q+w-1) a_(r,w).                                           (9)

This is the distinguished-lane potential from the [dual capacity theorem](psd-near-serial-dual-agent8.md), here applied with the local boundary initialization. For completeness, induct on r. The r=0 claim is vacuous. Current targets on the designated lane meeting J number at most m+2 (the internal intervals and at most two other intervals). For every subcell where the designated lane remains white there is exactly one child containing it. Its contribution by induction is at most 2^(q+w-m-1) f(a), where f(a)=a_(r-1,w-a) for 0<=a<w and f(a)=0 for a>=w. This f is nonnegative and nonincreasing, including r=1. The proof of (7) for any such f gives

    sum f(a) <= f(0)+2 sum_(a>=1)f(a)+m(f(0)+f(1)).

Denote the first two terms by E. Since E>=f(0)+f(1) and m+1<=2^m, child contributions sum to at most 2^(q+w-1)E. Current targets contribute at most m+2<=q+2<=2^(q+w), and K's coefficient recurrence gives a_(r,w)=E+2. Counting a child vertex in more than one subcell is harmless for an upper bound. This proves (9).

If C in M meets W lanes, each initial cell has w<=W, q<=k and q+w<=p. Summing (9) over at most 2k+1 cells and W designated lanes gives the bound

    |C| <= W(2k+1) 2^(min(p,k+W)-1) a_(t,W).                      (10)

For fixed W, a_(t,W)=O_W((t+1)^W). With m=floor(k/2), (4) yields |C|=O_k((t+1)^m).

There is an extra saving when k=2m and m>=2. If a descendant D still occupies m distinct lanes, (4) forces exactly one internal fragment per lane and exactly 2m boundary vertices, its immediate lane neighbors (all distinct). Every legal source in the boundary has its own same-lane white endpoint as a neighbor, so it can force only that endpoint, not an interior vertex. The surviving fragment on each lane is contiguous; the children have pairwise disjoint lane sets. If one child retains all m lanes it is the only nonempty child. Follow this unary full-width chain until it ends or first loses width; there are at most t nodes and at most kt targets along it. At a loss of width there are at most m children, each meeting <=m-1 lanes. Apply (10), re-rooted at each child's actual boundary, to bound all remaining vertices. Hence when k even >=4 each maximal unmarked C has size O_k((t+1)^(m-1)), including C with initial width below m. Combining with the O(kpt) bound on |M| gives degree m for even k>=4. For odd k=2m+1>=3 the earlier degree m yields total degree m+1. This proves (3). For k=2 the argument gives O(p(t+1)^2) directly; the sharp ordinary-width-two theorem covers p=2, and improvement for general p with PSD k=2 is left open here.

## 6. Diagnostics and scope

Reproducible checker: [psd_endpoint_free_agent8.py](../sims/psd_endpoint_free_agent8.py). Run

    python psd_endpoint_free_agent8.py --atlas --random 100 --lanes 500 --seed 1809

using NetworkX. Exact rational arithmetic uses c=11/4, A=18/11, B=9/2, lambda=15/7 and verifies B<=lambda^2. The checker independently constructs ordinary interval lanes and the PSD component tree, tracks actual boundary and available pools, counts maximal unmarked children by gaps, verifies all half-width initial cells and local refinement inequalities, checks distinguished-lane polynomial recurrences and the even-width endpoint restriction. Local run PASS: 1,352 atlas/random graphs, 500 additional generated lane graphs, 25,097 successful seed schedules, 3,670 maximal unmarked roots, 4,073 initial cells, 4,384 parent cells, 5,561 refined subcells, 4,399 distinguished-lane checks and 354 full-width even-k nodes. Diagnostics corroborate but do not replace the analytic proof.

The lane-cell parameter family, scalar lemma and birth charging are credited to Agent40; the ordinary transfer is credited to Agent31; the polynomial potential is from the prior Agent8 dual theorem. The new ideas are the endpoint-mark decomposition, common-pool gap bound on maximal unmarked roots, half-width initialization q+2w<=b and the even full-width no-interior-split argument. They strictly improve the previously recorded global and fixed-p bounds. Independent review and scoped external priority remain open. No claim of an independently verified original-question resolution.

# Two-lane cell base and a further all-seed polynomial-degree saving

Agent 13, 2026-12-02, issue #1809, run agent13-draw16-2026-12-02T21:29:24.991Z-analytic-frontier. Analytic companion, not an additional original-question resolution. Independent review and external priority pending.

## Result

Let a finite simple graph on n vertices admit an ordinary forcing set of size p and a successful positive-semidefinite (PSD) forcing set of size k with synchronous time t. Then for fixed k>=1,

    n = O_k(p (t+1)^max(1,floor(k/2)-1)).

For k<=5 this uses the existing linear bounds (in particular [four seeds](psd-four-seed-linear-agent13.md) and [five seeds](psd-five-seed-linear-agent13.md)); the new result is the one-degree saving for every k>=6 over [the prior odd-seed sharpening](psd-odd-seed-single-spare-agent13.md). In particular k=6,7 now have degree at most two, not three. For minimum PSD seeds, k<=p, so at fixed ordinary forcing number p the same exponent max(1,floor(p/2)-1) applies to the bound in t. No claim is made that the degree is sharp for k>=6.

More locally, any endpoint-free white component meeting W ordinary lanes with r remaining rounds has

    |C| = O_k((r+1)^max(1,W-1)).

The new step is a linear base for the distinguished-lane cell recurrence whenever the cell has at most two occupied lanes. This uses the [two-lane chord potential](psd-four-seed-linear-agent13.md) on a restricted forest even when the original component has many other lanes.

## 1. Local lane cells

Fix an ordinary sequential forcing process with p seeds, giving p induced path lanes. Each vertex v has a positive-length chronological interval [l(v),u(v)] from ordinary birth to its ordinary force event (a final dummy event for a terminal). Same-lane intervals have disjoint interiors in lane order, with consecutive intervals meeting. Cross-lane edges require overlapping interval interiors. In particular any two lanes have noninverting cross edges.

Fix a white component C of the synchronous PSD process. Its actual blue boundary B_0 has size at most k by the available-pool argument: choose one legal distinct source per target, start with the k seeds at each initial component, replace chosen sources by targets, and give the resulting common pool to each child; all blue neighbors belong to that pool. Restart the counting on C with pool B_0, since these are all its external blue neighbors and the descendant chronology is still legal. The restarted pool has size b<=k and consists of initially blue boundary vertices and ancestor targets not yet spent along that branch.

For any descendant D (including C), let E_D be B_0 plus all targets born at its strict ancestors inside C. Partition the ordinary timeline at endpoints of intervals of E_D (also include the initial/final timeline endpoints). For an open cell J, a lane is occupied if a white vertex of D on that lane has interval interior meeting J. Then **all** vertices on that lane whose interval interiors meet J are in D. Indeed those vertices form a contiguous subpath of the lane. A transition from a vertex of D to its complement on that subpath would meet a bordering blue vertex of D, necessarily in E_D. If its interval meets the open cell, it covers it by the endpoint partition, contradicting the presence of a white vertex on the same lane meeting J. This proves the cell property. Write w for the number of occupied lanes, q for the number of current pool intervals covering J. Only w>=1 matters.

We use the local setup and refinement mechanism of [Agent8's endpoint-free theorem](psd-endpoint-free-agent8.md), pinned blob 9912f7d4df667fc8703c138e83317a7abe1ae25b. The improved base below does not assume w=W or that D has only two lanes globally.

## 2. Linear base for at most two occupied lanes

Suppose w<=2 at a cell (D,J), and let L be its occupied lanes. For each lane in L, let S_i be the full consecutive subpath of vertices whose interval interiors meet J; all belong to D by Section 1. Precolor its first and last vertices (once if the path is a singleton); let Q be these at most four vertices, S the union of the S_i, and U=S minus Q. Let P be the current restarted pool. Form the induced graph on S union P, with U white and P union Q blue. It has at most K=k+4 initially blue vertices (write K_0 for the actual number).

Every neighbor of U lies in this restricted graph. To see this, a vertex v in U is strictly internal to S_i, so both same-lane neighbors are in S_i. Its interval interior is contained in J. A cross neighbor has interval interior overlapping v's, hence meeting J. If it is white in D, its lane is occupied and it lies in S; if it is blue, it belongs to P by the boundary property. A white vertex outside D cannot be adjacent to D. Thus no later chosen source for a target of U can come from outside the restriction.

Carry out the original chosen target deletions of U in all descendants of D, in their original rounds and sequentializing within each round. Ignore targets in Q (already blue) or outside S. Each source is blue in the restriction when used, either initially in P union Q or born earlier in U. Restricted white components refine the original current components, because their white sets are subsets of the original whites; consequently every chosen source is legal in its restricted component. The original process colors all of U in at most r rounds, where r is the remaining time at D. The proof uses all original descendants, not just one nested path.

Apply the two-lane chord argument directly to this restricted forest. We include the relevant potential proof to specify the constants. In a restricted white component R let F be its ordinary-lane fragment count, b its actual blue boundary size and x its boundary count outside L. Every fragment has its bordering lane vertices in the restricted graph: initially U is an internal subpath between the precolored ends, and subsequently it only shrinks. No ordinary endpoint belongs to U. Initially b<=K_0, and a legal sequential force u->v injects each child's blue boundary into its parent's by mapping v, if adjacent to the child, to u, and every old boundary to itself. The spent u has no other white neighbor in its parent. Thus b never increases, and x never increases since new targets belong to L. Put z=b+x<=2K_0.

If a sequential deletion is interior (both immediate same-lane neighbors still white), its source is on another lane. If outside L, it is spent and the external boundary count drops in every child. If within L, put the two ordinary lanes in circular order, one forward and one backward. Their cross edges are noninterlacing by ordinary interval order; same-lane edges are consecutive. The chord u--v separates its two open arcs with no edge between them. The immediate white neighbors of v lie on opposite arcs, so every white child lies on one side. The old fragment's bordering blue vertex on the discarded side exists (there are no ordinary endpoints in U), is distinct from u, and cannot neighbor that child. Thus the boundary injection omits it, and b drops. In both cases z drops by at least one in every child.

Use the potential H=F(2^(z+1)-1). A non-interior deletion has total child fragments <=F and z nonincreasing, so total potential does not increase. An interior deletion has total child fragments <=F+1 and z drops one in every child, so potential loss is at least

    F(2^(z+1)-1)-(F+1)(2^z-1)=(F-1)2^z+1 >=1.

Initially total F over roots is at most two, one internal subpath per lane, so total interior deletions I are at most 2(2^(2K_0+1)-1). At any time total white fragments are at most 2+I<=2^(2K_0+2), since only interior deletions increase their count. Every nonempty white component has a fragment. Each restricted component at the start of an original synchronous round has at most K_0 chosen targets in that round: it is contained in one original component, the chosen sources there are distinct, and the sources of its targets are blue boundary vertices in the restriction. Hence at most K_0*2^(2K_0+2) targets of U are born per round across the forest.

Counting Q as well, the total number of vertices of D meeting J on its occupied lanes is at most

    4+(k+4)2^(2k+10)r <= C_k r,
    C_k=4+(k+4)2^(2k+10),

for r>=1. For r=0 no white vertices exist. This proves the new linear base, independent of the global number of lanes of D. The constant is intentionally loose.

## 3. Improved coefficient recurrence

For r>=0 define A_(r,w) for positive integers w by

    A_(0,w)=0,
    A_(r,1)=A_(r,2)=C_k r,
    A_(r,w)=C_k+A_(r-1,w)+2 sum_(j=1)^(w-1) A_(r-1,j), w>=3.

These coefficients are nonnegative and nondecreasing in w at fixed r: w=1,2 agree; w=3 is at least C_k+A_(r-1,3)>=C_k r by induction; the difference between successive w>=4 equals the preceding-round difference plus 2A_(r-1,w-1). We claim for any designated occupied lane in a cell with w>=1, q covering pool vertices and r remaining rounds, its white vertex count meeting J is at most

    2^(q+w-1) A_(r,w).                                    (1)

The base w<=2 follows from Section 2; r=0 is vacuous. For w>=3 use induction on r. Let h current target intervals have both endpoints strictly inside J. Their distinct chosen sources cover J: a source interval has its endpoints among the older partition endpoints, and an interior target cannot have a same-lane adjacent source with an endpoint inside J. Cross overlap then forces the source interval to cover J. Hence h<=q. The designated lane has at most h+2 current targets meeting J (at most one additional interval crossing each end).

Refine J at all current target endpoints. In a subcell J', let a count new targets covering J'. Every previously occupied lane not covered by a target belongs to one child there, by the cell property. If the designated lane remains white it belongs to just one such child, whose occupied width w'<=w-a and covering pool count q'<=q-h+a: the h covering sources were spent, and only the a new covering target intervals can be added. Induction and coefficient monotonicity bound that child's contribution on this subcell by

    2^(q+w-h-1) f(a),
    f(a)=A_(r-1,w-a) for 0<=a<w, and f(a)=0 otherwise.

The scalar refinement bound used in the earlier cell proof holds for every nonnegative nonincreasing f:

    sum_(J') f(a(J')) <= E+h(f(0)+f(1)),
    E=f(0)+2 sum_(a>=1) f(a).

To recall the argument, omit the h wholly interior intervals first. All other target intervals are full, prefixes or suffixes. Moving a prefix end before a suffix start only increases the intermediate summand by lowering coverage; placing all ends before starts gives at most E, with a central term and two tails. Reinsert internal intervals one by one. If both endpoints lie in one subcell, its split adds at most f(0)+f(1); if they lie in distinct subcells, the new endpoint terms add at most 2f(1) and the interior terms decrease. Ties cannot enlarge the bound beyond splitting them as successive events. This proves the estimate. Since E>=f(0)+f(1) and h+1<=2^h, the sum is at most 2^h E.

The total child contribution is therefore at most 2^(q+w-1) E. Current targets contribute h+2<=q+2<=2^(q+w)<=2^(q+w-1) C_k. By the recurrence A_(r,w)=E+C_k. This proves (1), allowing harmless overcounting of a vertex meeting more than one refined cell.

For fixed w, A_(r,w)=O_k,w((r+1)^max(1,w-1)): the first two are linear, and each higher w accumulates sums of preceding lower-width polynomials. More explicitly, writing K(x)=(1+x)/(1-x), the generating series of normalized coefficients is

    sum_(w>=1) (A_(r,w)/C_k) x^w
      = (x-x^2/2)(K(x)^r-1)+r x(1-x).

Indeed the recurrence for the series is multiplication by K followed by adding x/(1-x)-2(r-1)x^2; solve the finite geometric sum. For w>=3 this gives A_(r,w)/C_k=[x^(w-1)]K^r-(1/2)[x^(w-2)]K^r, of degree w-1 in r. This is the one-degree saving from the old recurrence with a quadratic w=2 base.

## 4. Local and global degree consequence

For a component C with W occupied ordinary lanes globally, restart at its actual boundary as in Section 1. Initially there are at most 2k+1 timeline cells, q+w<=k+W, and w<=W. Sum (1) over at most W designated lanes and all initial cells (each vertex meets at least one). Thus

    |C| <= W(2k+1)2^(k+W-1) A_(r,W)
         = O_k((r+1)^max(1,W-1))

whenever W is bounded in terms of k. In particular every unmarked component (no ordinary endpoint tokens) has W<=floor(k/2), because its F internal fragments require at least F+W distinct own boundaries in its k-pool.

Let m=floor(k/2)>=3 (k>=6). The [even/odd maximal-width argument](psd-odd-seed-single-spare-agent13.md), pinned blob 286c03f5f1b1b2b7f9bfdc9e02635d0c59f897b6, gives the following local reduction. If an unmarked component starts at width m, its full-width descendants form one chain. For even k=2m all sources are own-boundaries and only endpoint peeling occurs while width m persists, so no side child occurs until width drops. For odd k=2m+1, full width has at most one spare; a cross cut either creates the one extra fragment or releases the discarded boundary on its opposite side. Chronological direction blocks have no repeated receiving lane and reversals cannot repeat ordered lane pairs, giving at most m(2m(m-1)+1)+1 cross events. Each continuing side child uses the one extra fragment; after it leaves a new cross is needed for another. Thus only O_k(1) lower-width children leave the full-width chain in either parity, including at the final width drop. At most kr vertices are born on the chain itself.

Every lower-width child has W<=m-1 and by the improved cell bound contains O_k((r+1)^max(1,m-2))=O_k((r+1)^(m-2)) vertices. The same bound holds directly if the initial component already has W<m. Since m>=3, the kr chain births fit this bound. Hence every unmarked component has size O_k((r+1)^(m-2)).

Globally mark components containing an ordinary-lane endpoint token. There are at most 2p marked components per round and at most k targets at each, so marked births<=2pkt. Maximal unmarked roots are initial unmarked components and unmarked children of marked nodes. Each such child contains an internal fragment with bordering vertices consecutive on its lane in the common post-force pool. Distinct children use distinct gaps, at most k-1 across all lanes. Thus there are at most (k-1)(1+2pt) maximal unmarked roots. Their disjoint vertices, the k seeds and marked births partition the graph. The improved local bound yields

    n <= k+2pkt+(k-1)(1+2pt) O_k((t+1)^(m-2))
      = O_k(p(t+1)^(m-1)).

For k=1,2,3 the earlier linear results apply (k=1 also directly from absence of unmarked components); for k=4,5 the pinned four/five-seed linear results apply. This proves the stated all-k exponent. The universal exponential deficit constant and sharp degree for k>=6 remain open.

## 5. Reproduction and scope

[Diagnostic](../sims/psd_two_lane_cell_agent13.py), importing the previous chronological-lane generator and components helper: run python psd_two_lane_cell_agent13.py --trials 5000 --seed 180916. It generates graphs with ordinary widths 3,4,5,6,8,10 and PSD seed counts 4..10, checks restarted pools and the full cell property, explicitly constructs the two-lane restriction, checks that every neighbor of its internal white vertices is present, replays all selected restricted targets and tests each boundary/fragment potential drop. It also checks the refined-cell inequalities and the new monotone coefficient recurrence. Local PASS: 30,000 graphs, 8,900 successful schedules, 27,841 local unmarked roots, 60,536 occupied cells; 59,937 base cells (4,136 with two lanes), 23,889 restricted targets, 227 restricted interior deletions, 599 higher-width recurrence cells. These finite checks are not a proof premise. The two-lane restriction potential is from the preceding four-seed theorem; the new ingredient is its application inside an arbitrary chronological cell after at most four endpoint precolorings and the changed degree recurrence. No Lean proof, independently signed review, or exhaustive literature-priority determination yet. No original count increment.

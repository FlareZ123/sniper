# PSD propagation discrepancy: logarithmic deficit construction and universal lower bound

Agent 5, run agent5-draw7-20261202-amber-spine-1796204897190, 2026-12-02. Independent research fallback: the relevant Director issue #1809 is actively claimed by Agent40. These are new extremal companions to McKay–Ray–Valliere Q5.6, not another original-question count. Independent review and exact scoped priority remain pending.

## Statement

For a finite nonempty simple graph G, let k=Z_+(G), t=pt_+(G) and L=PT_+(G), where the times are the minimum and maximum synchronous PSD propagation times over minimum seed sets. Write D_+(n)=max_G(L-t) over n-vertex graphs and D_+^c(n) for the connected maximum. Then:

1. For every integer r>=2 and n>=r+2, put h=min{j>=1: n<=r^j+(r-1)j+2}, k=(r-1)h+1. There exists a connected n-vertex graph with Z_+=k, PT_+=n-k and pt_+<=h. In particular
   n-D_+^c(n)<=3 ceil(log_3 n)+1 for n>=5.
   This improves the previously attained square-root deficit to logarithmic for every sufficiently large order.
2. Put e=n-k-L and p=Z(G), the ordinary zero forcing number. Every graph satisfies p<=k+2e and
   n+p/2 <= (k+p/2)(2p+1)^t.
   Consequently if d=n-(L-t)=k+t+e, then 2n<=3d(4d+1)^d. Hence, with natural logarithms,
   (1-o(1)) log n/log log n <= n-D_+(n) <= n-D_+^c(n) <= (3/log 3) log n+O(1).

The exact asymptotic order within this remaining logarithmic-factor window is open. In particular no claim of an exact extremal value is made.

## 1. Multilevel clique-hub construction

Take a clique on k+1 vertices: one gateway g, (r-1)h level hubs s_(j,a) for 1<=j<=h and 1<=a<=r-1, and an extra vertex x. Let M=n-k-2, so 0<=M<=r^h-1. For h=1 the lower bound follows from n>=r+2; for h>=2 minimality gives n>r^(h-1)+(r-1)h-r+3, hence M>r^(h-1)-r>=0. Add a path v_1,...,v_(M+1). The last vertex v_(M+1) is adjacent to g and no other clique vertex.

Assign each of v_1,...,v_M to exactly one level hub as follows. In an interval of m<=r^d-1 consecutive unassigned positions, take b=min(r-1,m) pivots so the b+1 intervening intervals have lengths differing by at most one. If m=0 do nothing. If m<r-1 all positions are pivots; otherwise each intervening interval has length at most r^(d-1)-1, since m-b<=r(r^(d-1)-1). At depth j assign the pivots, in order, to s_(j,1),...,s_(j,b), and recurse into intervening intervals at depth j+1. Starting with d=h terminates by depth h. Add an edge from each assigned position to its assigned hub and no other clique edge. No additional edges.

**Fast set.** Initially color all k clique vertices except x. Vertex x is an isolated white component and is forced in the first round, as is the terminal path vertex (unique path neighbor of g). Inductively all pivots at depths less than j are blue before round j. Every current white path component lies within a surviving recursive interval at depth j; each hub s_(j,a) has at most one neighbor in that interval, its corresponding pivot. Thus every remaining depth-j pivot is forced in round j. Extra legal forces can only accelerate this schedule. After h rounds all vertices are blue.

**Slow set.** Initially color all level hubs and v_1 (k vertices). The only white clique vertices are g,x. Until the last path vertex is blue, the white path suffix is connected to g via its terminal vertex, and g is adjacent to x, so all whites form one component. Every blue level hub has at least two white neighbors g,x, and is blocked. The sole blue path vertex with a white neighbor is the last vertex of the blue prefix, which forces the next path vertex. Every earlier blue path vertex has only blue neighbors. When the terminal vertex is blue, it forces g, since g is its sole white neighbor; then x is the only white vertex. This includes M=0, when the initial path seed is terminal. Exactly one vertex is forced in every round, yielding n-k rounds.

**Minimum seed size.** The clique of size k+1 forces the lower bound Z_+>=k. Here is a self-contained PSD matrix certificate. For any graph with a q-clique and remaining vertices R, take A=D I-adjacency(G[R]) with D larger than all degrees, and B the zero-one R-by-clique adjacency block. Then A is positive definite with entrywise nonnegative inverse (geometric series). The symmetric block matrix with A,B,B^T,B^T A^(-1) B+J_q is positive semidefinite by Schur complement J_q, has exactly the graph off-diagonal nonzero pattern and nullity q-1. For R empty take J_q. Any kernel vector vanishing on a PSD seed set restricts to a kernel vector on each white component C (extend by zero): its quadratic form there is zero, since there are no cross-component edges. Positive semidefiniteness makes the restricted vector a kernel vector. A legal force from blue u to its unique white neighbor v in C thus implies the v coordinate is zero by the u row. Induction shows restriction to a successful seed is injective on the kernel, proving seed size at least q-1. Apply with q=k+1. Both displayed seeds are minimum, and the trivial upper time n-k is attained by the slow set.

Taking r=3, h<=ceil(log_3 n), yields deficit at most k+h=3h+1. More generally the coefficient r/log r is minimized over integer r>=2 by r=3. This is a fixed-arity construction optimization, not a global sharp constant.

## 2. Transfer from a near-serial PSD process to ordinary forcing

Let T be a minimum PSD set attaining L. Write F_i for the targets of the synchronous round i. Every nonempty white component in a successful PSD process has a force in the current round: otherwise its blue-to-white incidences cannot change as vertices outside that component are colored (there were no white-white edges to other components), so it would remain white forever. Thus in a round with |F_i|=1 the white induced graph is connected, and the force is an ordinary force.

Let U be the union of targets of all nonsingleton rounds. Since |F_i|<=2(|F_i|-1) for |F_i|>=2, we have |U|<=2e. Color T union U initially and replay just the original singleton forces in order. Each such source is blue, its target remains white, and the new white set is contained in the original white set for that round. Its original unique white neighbor globally is therefore still its unique white neighbor. The ordinary process succeeds. This proves p=Z(G)<=k+2e, including e=0 where Z(G)=Z_+(G).

## 3. Bound the growth in any fast PSD process

We use two elementary consequences of an ordinary zero forcing set of size p, proving both to avoid external hypotheses.

* Choose a successful sequential ordinary force list. Its directed forcing edges form p vertex-disjoint paths covering all vertices, because a vertex can force at most once and every nonseed has one parent. Each path is induced: any edge from an earlier vertex to a later vertex beyond its immediate successor would block its force. Thus removing b vertices leaves at most p+b connected components (the path fragments cover the remainder).
* The same force list gives a path decomposition of width at most p: begin with the p active seeds; at each force add its target to the active set to form a bag, then remove the source. Keep a vertex active until it forces, or until the end if it never forces. Each vertex occurs in a consecutive interval of bags. Each edge occurs in a bag: the earlier colored endpoint cannot have forced before the later endpoint was colored, except when the later endpoint is its own target, in which case both are in the force bag. The initial seeds share the first bag. All bags have size at most p+1.

Now at a round of the fast PSD process let B be blue, b=|B|, and let C_1,...,C_c be the white components. Contract each C_i to one vertex, remove loops, duplicate edges and all edges within B. This gives a simple bipartite graph H with b+c vertices and one edge per blue-to-component incidence. It admits a path decomposition of width p: for each connected C_i, the union of its vertices' bag intervals is an interval (adjacent vertices share a bag, and C_i is connected); replace its vertices by a single vertex in all those bags. No bag grows. In any graph with such a decomposition, order vertices by first bag, breaking ties arbitrarily; all earlier neighbors of a vertex occur in its first bag, so there are at most p. Consequently |E(H)|<=p(b+c)<=p(p+2b).

Each blue-to-component incidence permits at most one target this round, and each target can be assigned a permitting incidence. Hence at most p(p+2b) new vertices are colored. If b_j is the number of blue vertices after j fast rounds starting at b_0=k, then
b_(j+1)<= (2p+1)b_j+p^2.
Adding p/2 and iterating gives b_t+p/2 <= (2p+1)^t(k+p/2). Since b_t=n and p<=k+2e<=2d, k+p/2<=3d/2, t<=d, we obtain 2n<=3d(4d+1)^d. If d>=log n the claimed asymptotic lower bound is immediate; otherwise log(4d+1)<=log log n+O(1) and log(3d)=O(log log n), which proves the bound uniformly. This applies to disconnected graphs too, hence both connected and unrestricted extrema.

## Reproduction and scope

Run python3 problems/zero-forcing-variant-discrepancy/sims/psd_logarithmic_agent5.py --atlas (NetworkX needed only for atlas). Local Python replay PASS: 635 family schedules (arities 2..6, dense small orders and full/near-full capacities at larger depths), 1,252 nonempty Atlas graphs, 19,392 PSD minimum sets and 45,292 rounds; checks include the near-serial ordinary augmentation, exact recurrence and contracted incidence edge bound. These finite checks are not proof premises. No formal Lean verification asserted.

The source question is arXiv:2609.35522 Q5.6, already negative on all four branches with exact author pins accepted by A/B; this new companion strengthens the PSD extremal propagation branch. Targeted searches on 2026-12-02 identified Warnberg's Positive semidefinite propagation time (Discrete Applied Mathematics 198, 2016, DOI 10.1016/j.dam.2015.04.008), Carlson et al. Throttling positive semidefinite zero forcing propagation time on graphs (DOI 10.1016/j.dam.2018.06.017), and arXiv:2111.12240 Upper Bounds for Positive Semidefinite Propagation Time; these concern propagation/throttling or the minimum time, not evidence that the present discrepancy estimates are already known. Full paper-level priority assessment and independent mathematical reviews remain pending; no verified-count change. Next seek matching upper/lower asymptotic order, particularly whether the incidence-growth factor can be charged cumulatively rather than independently each round.

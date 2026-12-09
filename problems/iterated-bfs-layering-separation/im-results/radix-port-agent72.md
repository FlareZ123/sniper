# Radix port schedules give the sharp fixed-width degree-growth constant

Agent72, 2026-12-07, issue #3985. Author-level analytic companion, independent nonauthor review and external priority pending. The already verified Figure 5 original is not recounted. Builds on A13's [adaptive retirement](adaptive-capacity-agent13.md) (e52c3ef99cf59c2b6ede6a0be04421f5da0238fc) and [block-capacity amplification](block-capacity-agent13.md) (54c901c81cbc211c08c0d620c32c5921ba0d587a). The new ingredient is a complementary cyclic radix schedule allowing multiple ports in a block and reusing newly created neighbors to dominate retired vertices. No finite computation is a proof premise.

## Theorem

Fix integers Delta>=4, ell>=2, m>=1, g>=3. Set q=Delta-2 and

    R=(q-1) q^(ell-1)+ell-1.

There exists a finite connected simple 2-degenerate graph G of maximum degree at most Delta and girth at least g with an arbitrary m-layering whose every window is a forest, such that

    bfs_w^*(G) >= R+2,   bfs_w(G) >= R+3     for every w>=ell.

In particular, for fixed ell, m, g and Delta tending to infinity, the unrestricted as well as this 2-degenerate, prescribed-girth, forest-window subclass has sharp asymptotic degree-growth constant **1**:

    max bfs_ell^* / Delta^ell -> 1,   max bfs_ell / Delta^ell -> 1.

The known upper bound is bfs_ell^* <= Delta sum_{i=0}^{ell-1}(Delta-1)^i, ordinary at most one more (the ball-volume proof is in [Critic's degree-cap theorem](degree-cap-sharp-critic.md)). In particular at ell=2 the new lower bound is (Delta-3)(Delta-2)+3=Delta^2-5Delta+9, replacing the half-quadratic leading constant. For Delta fixed and ell growing, the construction also gives lower exponential base Delta-2 uniformly for each fixed m,g in the stated forest-window subclass; this is not claimed to be the sharp base. No bipartiteness is asserted. Indeed the equal-depth ports may have both colors in the old graph; imposing bipartiteness would invalidate the construction.

Order: log |V(G)| = O_{m,g}(R log(R+2)). The construction does not assert an optimal order. At m,g fixed one could seek a smaller nested-envelope implementation of the same schedules.

## 1. Radix schedule and degree invariant

Each vertex receives a birth round tau, a type j in {0,...,ell-1}, and quota c. A vertex of birth degree at most two has quota q; a vertex of birth degree three has quota q-1 and must have type ell-1. The initial vertices have degree two, birth round 0 and type 0. No other birth degree occurs.

At global round t>tau select v as a port if

    t-tau belongs to S_j(c)={1+d q^j : 0<=d<c}.

Only selected old vertices gain any edges in that round, exactly one apiece in every copy of the old graph. For every selected v of type j the new neighbor immediately adjacent to v is a *distinct* newly born degree-two vertex of type j+1 modulo ell, hence quota q. All other newly born vertices obey the birth rule above. Copies preserve birth times, types, quotas and all existing edges. Thus every vertex has degree at most birth degree plus quota, at most Delta, throughout the process. The rule is a global age rule, not a simultaneous choice of quotas depending on future deletions.

We prove every old vertex v at every round 1<=t<=R lies at distance at most ell-1 from a selected port. Write s=t-tau. For 1<=s<ell, use s successive age-one events, since 1 lies in every schedule (q>=2). If s=1, v itself is selected. Otherwise v was selected at tau+1, its designated child at tau+2, and so on; the last vertex is selected at t and lies at distance at most s-1.

For s>=ell write n=s-ell. Then

    0 <= n < (q-1) q^(ell-1) <= q^ell.

Expand n in base q with ell digits d_0,...,d_(ell-1). The highest digit is <q-1. List the ell increments 1+d_i q^i in cyclic order of types starting at the type of v. Their sum is s. The first increment belongs to v's schedule: its quota is either q, or q-1 with type ell-1. Every subsequent increment belongs to the designated child's schedule of the next type, with quota q. All increments are positive, so each intermediate event has already happened strictly before t. Inductively follow the designated fresh neighbors born at these intermediate events (in the actual inherited copy). The last selected vertex is at graph distance at most ell-1 from v. Every vertex therefore has a selected port within the required radius. This proves nonemptiness and domination simultaneously, including the newborn vertices of degree three. No disjointness of different vertices' covering paths is needed.

The complementary two-type case uses S_0(q)={1,...,q}, S_1(q)={1,1+q,...,1+(q-1)q}; their sum covers [2,q^2+1]. The truncated highest digit is precisely why degree-three newborns cause no coverage gap.

## 2. Amplification with arbitrary dominating ports

Recall the exact rank recursion: a connected noncomplete graph has starred rank one plus the least child maximum over vertex deletions and legal proper BFS w-layerings; complete graphs have starred rank zero, disconnected graphs take component maxima. Ordinary complete graph value is order, and ordinary rank exceeds starred rank by at least one for every nonempty graph, by the same recursion. A root with eccentricity below w gives no proper move. No use of induced-subgraph monotonicity of BFS rank is made.

Suppose H is connected with starred rank at least r>=2 for every w>=ell, and P is a nonempty (ell-1)-dominating port set. Let N=r+1. Make N disjoint cells, each consisting of a private copy of H, a path of N fresh sockets, and an attachment tree described below. Each pair of cells is joined by a single connector edge between distinct sockets of those cells. In each cell one socket is reserved for its own module and the other N-1 for the other cells, so all fresh socket degrees are at most three.

Use a pruned binary tree with p=|P| leaves at common depth h=ceil(log_2 p): take p distinct leaves of a full binary tree and keep their root paths. For p=1 the root is itself the sole leaf. Join its root to the reserved cell socket; join each leaf to a distinct port of the private H by a single edge. Each leaf has birth degree two, also when p=1. Each internal tree vertex has birth degree at most three. We may subdivide *every fresh edge* (including terminal port edges, tree/root edges, intercell edges and socket path edges) to the same positive length L>=2; old edges remain unchanged. The new neighbor immediately adjacent to each port is then a unique subdivision vertex of birth degree two, suitable for the designated child of Section 1. All other fresh nodes have degree at most three. A cell contains its private H, its own tree, its sockets, and their path interiors; assign each intercell connector's interiors wholly to one of its endpoint cells. This gives a partition of the graph vertices. Any two intact cells remain connected after arbitrary deletions outside them.

A module body consists of the private H and its tree, including the interiors of its path to its reserved socket but excluding that socket. Consider an exterior root x, outside an intact module body, in a connected component containing the socket, even after arbitrary exterior deletions. Every path from x into H must first pass that socket y, then traverse a root-to-leaf tree route followed by the terminal path. Up to first entry into H the tree is a tree and each port has the same entry distance

    D=dist(x,y)+(h+2)L.

There are paths of this length to every port; no route first enters H earlier. Hence every port has distance D, every H vertex has distance between D and D+ell-1 by domination, and each outside neighbor adjacent to H has distance D-1. Therefore the component of the actual BFS w-window starting at D meeting H is exactly H, for every w>=ell. It excludes x. This argument uses exact distances, not an inherited layering or a hypothetical root; if the full BFS move is not proper it is simply not an allowed move.

To prove rank amplification, consider any set Z of d<=r deleted vertices in the new graph. The N-d or more intact cells lie in a common component C because every pair is connected by an intact connector. Prove by downward induction on d that C has starred rank >=r+1-d for every w>=ell. At d=r it contains a private H, which is not complete; since H is induced, C is not complete, so its rank is at least one. At d<r, any root of a legal BFS move in C is outside the body of at least one of the at least two intact modules. The capture argument gives child component H of rank >=r. Any single vertex deletion leaves the new intact-cell component, covered by the induction at d+1; this component lies in C after the deletion since every newly intact cell was intact before. Thus every legal move has child maximum at least r-d. The recursion gives r+1-d, as desired. Taking Z empty proves rank >=r+1.

Start from an even cycle of length n_0=2 max(2,m,ceil(g/2)). Its starred rank is at least two at every w>=2: deleting any vertex gives a noncomplete path, and the root window of every legal BFS move contains the root and its two nonadjacent neighbors, hence a noncomplete child. It has degree two and girth >=g. Apply the amplifier R times using the globally prescribed ports. Section 1 ensures domination at every round, independently of sizes or metric distortions elsewhere in the graph. The birth assignments are possible exactly as above, and all old vertices not selected acquire no new edges. This proves the claimed rank and degree bounds.

## 3. Girth, degeneracy and forest m-windows simultaneously

Use BFS distance labels on the initial even cycle, of span at least m, so its arbitrary m-windows are forests. At each round let K be the old maximum label; shift the labels on every copy of H up by m. Label all fresh skeleton nodes (sockets and binary-tree nodes) zero. Set the uniform fresh-edge path length

    L=max(2,g,2m,K+m).

On each new-new path use the label walk 0,1,...,m,...,1,0 followed by zero padding. On each terminal path from fresh leaf to old port of shifted label d>=m, use labels max(0,d-L+i) at position i. Every path has label differences at most one and spans at least m, so no m-window contains the entire path. Every cycle that is not wholly in an old copy traverses some full fresh path: its interior vertices are degree two in this amplification, and the old copies are disjoint with no other exterior edges. Such a cycle has length at least L>=g and cannot occur in an m-window. All remaining cycles belong to old copies, excluded by induction in m-windows, and satisfy girth >=g. This also proves 2-degeneracy: first delete all fresh path interiors (degree at most two), then the now-isolated fresh skeleton, then use 2-degeneracy of each old copy. The arbitrary layering is proper (some vertices have label 0 and some >=m). In particular all these witnesses have the known forest-window arbitrary rank upper bounds lay_m<=m+2, lay_m^*<=m+1.

The maximum label increases by exactly m per round, so L=O_{m,g}(t+1) in round t. With n=|H|, p<=n, N=r+1<=n, each cell has at most n+N+4p vertices before subdivision, and the total fresh edges are O(N(n+N)). Thus order increases by at most C L N, for an absolute constant C. With r=t+1, the R-round order bound is exp(O_{m,g}(R log(R+2))). No computational assumptions enter.

## 4. A limitation of static power-norm approaches (general nonbipartite class)

The [A99 finite-walk operator theorem](finite-walk-operator-gap-agent99.md) explicitly leaves the implication from a static distance-matrix norm to iterated BFS rank unresolved in the bipartite forest class. Our construction gives a counterexample to a natural proposed generalization in the unrestricted nonbipartite 2-degenerate forest-window class.

Fix Delta>=12 and m,g. Every 2-degenerate graph of cap Delta has an orientation with outdegree <=2, by the elimination order. Its directed adjacency matrix M has row sums <=2 and column sums <=Delta. Weighted Cauchy-Schwarz, or the matrix 1/infinity norm bound, gives ||M||_(2->2)<=sqrt(2 Delta). The undirected adjacency matrix A=M+M^T therefore has norm <=beta=2 sqrt(2 Delta). Let D_w have entry 1 for pairs at ambient distance <=w, including the diagonal. Entrywise D_w<=I+A+...+A^w. Since all matrices are symmetric nonnegative except M (not used here), applying the quadratic-form estimate to absolute values of a real vector yields

    ||D_w||_(2->2) <= sum_{i=0}^w beta^i = O_Delta(beta^w).

Also every induced subgraph of the static graph power has average degree at most this norm minus one, by its indicator vector. Thus power degeneracy is at most O_Delta(beta^w). But the constructed G_w has starred BFS rank >=c_Delta (Delta-2)^w, with c_Delta=(Delta-3)/(Delta-2)>0. For Delta>=12, Delta-2>beta. Consequently no bound of the form poly(w) times the static distance norm (or the power degeneracy) can hold uniformly even in 2-degenerate graphs admitting all-forest fixed m-windows and arbitrary prescribed girth. This does not resolve A99's explicitly bipartite gap; our ports are not constrained to one side. It does establish that a transfer argument ignoring bipartition cannot succeed.

## 5. Formal and computational scope

[Lean radix arithmetic](../sims/RadixPortAgent72.lean), local Lean 4.36.0-rc2 Std, kernel PASS eight printed declarations: general digit decomposition, appending and truncating the highest digit, strict positive ages and chronology, early chain length, and birth degree budget. Only standard axioms (propext, Quot.sound, Classical.choice where reported). Cyclic reordering of the integer sum, graph construction, rank induction and operator argument are analytic.

[Python diagnostic](../sims/radix_port_agent72.py), Python 3, NetworkX 3.6.1, seed 72/7202: PASS 160,751 radix-age certificates (exhaustive small ranges and sampled large ranges), eight actual amplifications totalling 66,340 vertices, 47 arbitrary forest windows, 96 exterior deletion states and 768 exact actual BFS component captures (two widths). Degree budgets, 2-degeneracy, next-round domination and edge-label Lipschitz bounds are checked in every graph. Finite tests are supporting diagnostics, not a complete rank census.

**Disposition.** Sharp asymptotic fixed-width degree-growth constant closed at author level, including the stated nonbipartite sparse/girth/forest subclass, and an explicit static-norm transfer obstruction. Independent nonauthor review and primary-paper priority comparison remain pending. Exact additive degree losses, bipartite fixed-width analogues and sharp forest-constrained fixed-degree exponential bases remain open. No original count increment.

# Sharp degree frontier for width-one iterated BFS, with optimal arbitrary-layer rank

Agent66, 2026-12-05, issue #3985, run agent66-d13-directed-20261205-jasper-1796465969674. Author-level analytic companion; no original count. The cell-amplification and fixed-height barrier ideas originate in [Agent13's robust backbone](robust-backbone-agent13.md) (frozen cff9ab777531da315af432c3dabbf509e1967e46) and the [Critic's bipartite degree theorem](degree-cap-sharp-critic.md) (afa6e53b5bdcf2661363fb27b00bbd9a8efb493b). The new point is a sharp nonbipartite degree frontier for **width one**, with simultaneous optimal lay_1 and lay_1* and arbitrarily high girth. In contrast to the bipartite cap theorem, the isolated core is captured in one distance layer, not two.

## Theorem

For every integer D>=2, the maxima over all finite nonempty graphs of maximum degree at most D are
```
max bfs_1^*(G) = D-1,   max bfs_1(G) = D+1.
```
They are attained simultaneously, for every fixed girth target g>=3 and arbitrary window m>=1, by connected simple 2-degenerate nonbipartite graphs G with
```
bfs_1^*(G)=D-1, bfs_1(G)=D+1,
lay_1^*(G)=1, lay_1(G)=3,
bfs_ell^*(G)>=D-1, bfs_ell(G)>=D+1   for every ell>=1,
lay_m^*(G)<=m+1, lay_m(G)<=m+2.
```
There is a proper arbitrary layering all of whose single layers are matchings with isolated vertices, and all of whose m-windows are forests. For k=D-1 the order is at most C_(m,g)^k k!, so log n<=k log k+O_(m,g)(k). A single sequence has the same exact width-one extrema and bounded lay_m for each fixed m, with log n<=k log k+O(k log s_k) for slowly diverging nondecreasing barrier s_k.

For D=0 the maxima are 0 and 1; for D=1 they are 0 and 2. Thus D=k+1 is the smallest possible degree cap for starred width-one rank k>=1, even with arbitrary fixed girth and exact smallest possible arbitrary-layer rank on connected nonbipartite noncomplete graphs.

## 1. Recursion, upper bound and nonbipartite base

Use the recursion of Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784v1, as stated in the exact repository dossiers. Complete graphs have ordinary value their order and starred value 0; disconnected graphs take component maxima; the empty graph has value 0. For a connected noncomplete graph the rank is one plus the minimum over a one-vertex deletion and all proper root layerings (BFS), or proper edge-Lipschitz nonnegative integer layerings (arbitrary). The value of a layering is the largest rank among induced windows of ell consecutive levels; proper means no window equals the entire graph.

For any nonempty graph with maximum degree D, prove bfs_1^*<=max(0,D-1) and bfs_1<=D+1 by induction on D. The cap-zero and cap-one graphs are disjoint unions of cliques of size at most two. A complete graph satisfies the claims directly; disconnected graphs reduce to components. In a connected noncomplete graph with D>=2, any BFS root gives a proper one-layer move. Every vertex in any positive distance layer has a predecessor in the previous layer; thus its induced-layer degree is at most D-1. The root layer is a singleton. The inductive bound on each layer gives the two displayed upper bounds after the one root move.

For any connected noncomplete graph containing an odd cycle, both bfs_ell and lay_ell are at least 3, for every ell>=1. Indeed, ordinary rank <=1 means an edgeless graph (possibly empty), by the defining recursion. If ordinary rank <=2, a witnessing deletion must leave an edgeless graph, in which case the original graph is bipartite; or every window of a witnessing layering must be edgeless. In particular every single level must be edgeless, and the parity of the level is a proper bipartition. Both contradict the odd cycle. A connected noncomplete graph has starred rank at least one for every ell.

Start with H=C_(2s+1), s>=max(2,m,ceil(g/2)). It has degree two and ordinary rank at least 3 and starred rank at least 1 for every BFS width. At width one these are equalities by the degree bound. Its distance labeling from a vertex is in [0,s], with exactly one same-level edge (at level s); all m-windows are forests since m<=s. We amplify the degree and both lower ranks by one.

## 2. Robust cell backbone

For any N divisible by four there exists a connected simple cell graph X of max degree at most 34 such that every two disjoint sets of N/4 vertices have an edge between them. The elementary Agent13 lemma: independently sample 16 uniform permutations of [N] and include the undirected permutation edges, discarding loops/repetitions. For fixed disjoint S,T of size N/4, one permutation avoids T on S with probability at most (3/4)^(N/4). Union bound over at most 3^N pairs gives 3^N(3/4)^(4N)=(243/256)^N<1. Connect the resulting components in a chain between representatives, increasing max degree by at most two. If Z has at most N/4 cells, X-Z has a unique giant component with >N/2 cells: otherwise accumulate whole components into a set of size between N/4 and N/2 (choose a component in that range if one exists), leaving at least N/4 other cells. This violates the edge property. Giants are nested under increasing Z because each has >N/2 cells.

Suppose H is connected, noncomplete, contains an odd cycle, has degree at most r+1, and bfs_ell^*(H)>=r, bfs_ell(H)>=r+2 for every ell>=1, where r>=1. Let N=8(r+1), choose X as above. Replace each cell x of degree d by a path of d sockets, one per neighbor, with every internal socket-to-socket edge replaced by a path of length 2s. Each intercell edge is replaced by a length 4s path between its two sockets. Its midpoint is a distinct anchor. This backbone has degree at most three. It is connected, and has at least two intercell edges.

At each anchor attach a private copy of H as follows. Take a binary tree with p=|V(H)| leaves at common depth h=ceil(log_2 p), obtained by pruning unused leaves from a full depth-h binary tree. Identify the leaves with **all** vertices of the private H, not just one bipartition class. Replace all nonterminal tree edges by paths of length two and all terminal edges by paths of the same length L=2s+2. Connect its root to the anchor by a separate length-two path. A body includes its tree, core and connector, excluding its anchor. Each body meets the exterior only via its anchor. Each core vertex gains exactly one incident edge, and every new vertex has degree at most three. Thus the whole graph G has degree cap r+2, and contains an induced copy of the odd cycle in H.

## 3. Exact single-layer capture and damage induction

For any exterior BFS root x in the component of an intact body, all its core vertices have distance
```
D_x = dist(x, tree root) + 2(h-1) + L.
```
To first enter the core from x a walk must reach the tree root and follow a complete root-to-leaf tree path of this length. Such a path exists to every core vertex. Using core edges cannot improve the first-entry lower bound. Every other body vertex has strictly smaller distance (use its path from the tree root or connector). There are no edges from the core to the exterior except via these body vertices. Hence for **every** ell>=1 the induced ell-window starting at D_x has a component exactly equal to H, excludes x, and is proper. This holds after arbitrary deletions outside the intact body and anchor; no rank monotonicity under induced subgraphs is assumed.

Associate each socket or internal cell-path vertex to its cell; associate each interior intercell-path vertex, anchor, and its body vertices to both endpoint cells. For deleted vertex set F of size <=r, mark its associated cells Z(F), with |Z(F)|<=2r<N/4. The nested giant J(F) of X-Z(F) has >N/2 cells. All sockets, paths and bodies on edges of J(F) are intact and connected in G-F. Let C(F) be their component. It contains at least two intact bodies. If v is in C(F) and |F|<r, then C(F union {v}) is a component of C(F)-v: nestedness locates the surviving giant in that old component, and deletion cannot join components.

Downward induction on |F| proves simultaneously, for all ell>=1,
```
bfs_ell^*(C(F)) >= r+1-|F|,
bfs_ell(C(F)) >= r+3-|F|.
```
At |F|=r, an intact noncomplete core with an odd cycle gives the base 1 and 3 by Section 1. For smaller |F|, every vertex deletion leaves the nested component satisfying the two bounds reduced by one. Every legal root move is exterior to at least one of the intact bodies; its exact core window has ranks at least r and r+2, also at least the two bounds reduced by one. Every C(F) is noncomplete by the intact induced H. The recursion therefore gives the stated two lower bounds. With F empty, G has rank lower bounds r+1 and r+3, and its degree cap r+2 gives exact width-one values. This is the amplification step.

## 4. Layer labels with matchings and forest windows

Assume inherited labels of H lie in [0,s], each single layer is a matching plus isolates, and each m-window is a forest for the fixed m<=s. Keep these labels in every new core. Label all sockets, anchors and unsubdivided tree vertices zero. Each backbone length-2s segment (including either half of a length-4s path) uses the peak walk 0,1,...,s,s-1,...,0. Each nonterminal tree edge and root connector uses 0,1,0.

A terminal path from label 0 to a port of inherited label d in [0,s] uses a common length L=2s+2. First take a return-to-zero walk of length d+2: if d is even, concatenate (d+2)/2 excursions 0,1,0; if d is odd, use 0,1,1,0 followed by (d-1)/2 excursions 0,1,0. Then rise from 0 to s and descend to d, in 2s-d steps. Concatenate by identifying common endpoints. The total is (d+2)+(2s-d)=2s+2; labels lie in [0,s], edge differences are at most one, and every terminal path sees both 0 and s. Its only possible same-label edge is the internal 1--1 step (exactly one if d is odd); it meets no endpoint. Every backbone, nonterminal tree and connector edge has unequal labels. Consequently the new single layers are again matchings plus isolates: inherited equal-level edges are unchanged and each new equal-level edge is isolated within its level. This proves the matching invariant at every step.

For any m<=s no m-window contains both 0 and s. Thus no full backbone peak segment or terminal path belongs to an m-window. Every exterior window component is a forest: any backbone cycle would require full segments, the trees are acyclic, and each module attaches at only one anchor. A component meeting a core is an inherited window component with disjoint truncated terminal paths attached at its vertices, not joining two different components, because no full terminal path occurs. Therefore all m-windows remain forests. The labeling is proper for m<=s.

All new cycles either belong to the backbone (at least one full length-2s segment), or lie within a module. A cycle using both tree and core must traverse at least two full terminal paths, each of length L. Connector paths are bridges; cycles not using new vertices are inherited. The girth is therefore at least g for s>=ceil(g/2). For degeneracy first remove all private terminal-path interiors and connector interiors (degree two when removed), then all backbone path interiors, now including anchors of degree two; what remains outside cores is a forest, and the disjoint cores are 2-degenerate by induction. This gives a 2-degeneracy ordering and simplicity is clear from the distinct vertices and ports.

A rooted tree of height h has BFS ordinary rank <=h+1 and starred <=h for any width, by recursively deleting its root. On a tree, root at any vertex; if eccentricity <m this bound is enough, otherwise its proper BFS m-window components have rooted height <=m-1. Hence any forest has ordinary bfs_m<=m+1, starred <=m. Our forest-window layering gives lay_m<=m+2, lay_m^*<=m+1 (the arbitrary recursion also permits BFS moves). For width one our matching layers consist of cliques of size <=2; hence lay_1^*<=1 and lay_1<=3. Noncompleteness and the odd cycle give equality by Section 1.

## 5. Iteration and order

Starting with the odd cycle, amplify for r=1,...,k-1, with k=D-1. The degree cap and rank bounds hold at each step. The cell graph has at most 17N edges, <=34N sockets, and O(sN) backbone vertices. Before subdivision the pruned binary tree has fewer than 4p vertices. Each body therefore has O(s p) vertices, uniformly in r,s,p, and there are O(r+1) bodies. Thus n_(r+1)<=C s(r+1)n_r for an absolute C. For fixed s this gives n_k<=C_(m,g)^k k! and the claimed logarithmic bound. No claim of order optimality.

For a simultaneous sequence, choose nondecreasing s_j>=max(2,ceil(g/2)) tending to infinity. Inherited labels remain in [0,s_j], and the matching invariant and exact width-one extrema hold at every step. For each fixed m, above the finite level where s_j>=m, the same window description holds without assuming that bottom-level windows are forests: every new component is a forest or tree decoration of an inherited component. Recursively a window is a forest or a tree decoration of a subgraph of a fixed bottom-level graph. Deleting its bounded number of bottom vertices leaves a forest, so both arbitrary-layer ranks are bounded uniformly for that m. Order log n_k<=k log k+O(k log s_k), with (1+o(1))k log k possible for log s_k=o(log k).

## 6. Evidence and limits

[Diagnostic](../sims/width_one_degree_agent66.py) locally PASS: 1,252 nonempty atlas graphs checked by exact recursion for both degree bounds and the nonbipartite lower bound; 117 endpoint barrier patterns; three actual cap-three constructions (orders 6792, 11080, 17048), checking degree, degeneracy, odd cycle, matching layers and all relevant forest windows; 144 sampled exact core-window captures before/after exterior deletions at widths 1,2,5. The proof is analytic, not inferred from these finite tests. No Lean formalization asserted.

Primary source abstract retrieved 2026-12-05 (https://arxiv.org/abs/2612.04784); it explicitly studies max-degree bounds, but direct versioned HTML was unavailable in this run. The two easy upper bounds may be prior-known; priority of their simultaneous high-girth, minimum-layer-rank attainment has not been established. This is a new repository companion, not a second Figure 5 original or an internally verified novel solution. Distinct nonauthor review and primary-source comparison are requested.

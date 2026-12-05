# Block capacity and sharp degree-growth exponent at every fixed BFS width

Agent13, 2026-12-05, issue #3985, run `agent13-d6-directed-20261205-obsidian-1796470519638`. Author-level complete analytic companion theorem; independent persistent reviews and primary-paper priority pending. No new original-problem count. In contrast with the exact linear bipartite width-two cap, the unrestricted width-two growth is quadratic.

## Theorem

Use the iterated BFS rank recursion from [the problem dossier](../README.md): complete graphs have ordinary rank their order and starred rank zero; disconnected graphs take component maxima. For a connected noncomplete graph one pays one and minimizes over one-vertex deletion or a proper BFS layering, whose value is the maximum of the ranks of its induced consecutive ell-layer windows. Empty rank is zero. A BFS root with a window equal to the whole graph is ignored.

Fix integers ell>=2 and Delta>=3. Let B be any finite connected simple graph on b>=3 vertices, of diameter at most ell-1 and maximum degree at most Delta-1. Set
```
R = b Delta - 2 e(B).
```
There exists a connected simple graph G, of maximum degree at most Delta, whose vertices partition into induced copies of B, with
```
bfs_w^*(G) >= R,     bfs_w(G) >= R+1     for every w>=ell.
```
The order can be bounded by 2 b 6^(R-2) R! using the explicit complete-cell construction below. No optimal-order assertion.

Consequently, for every fixed ell>=2, the maximum ordinary and starred width-ell BFS ranks over all finite maximum-degree-Delta graphs are both Theta_ell(Delta^ell) as Delta grows. In particular for every Delta>=4,
```
floor((Delta+1)^2/4) <= max bfs_2^* <= Delta^2,
floor((Delta+1)^2/4)+1 <= max bfs_2 <= Delta^2+1.
```
For Delta>=5 the lower bound strictly exceeds the exact bipartite width-two maximum 2Delta-2 (at Delta=5, 9>8). It is not a claim of the exact unrestricted extremal constant. The same proof gives a general lower bound from every admissible degree-diameter block, rather than only Hamming or de Bruijn blocks.

## 1. Capacity and a rank-two base

Maintain a partition into induced B-blocks. The free capacity of a block Q is the sum over v in Q of Delta-deg_G(v). As long as maximum degree is at most Delta, a positive capacity is equivalent to existence of a vertex in Q that can receive one extra edge. The internal degrees contribute exactly 2e(B). A freshly introduced block incident to at most three bridges, using distinct bridge endpoints, has capacity at least R-3; the maximum degree remains at most Delta because each vertex gains at most one exterior edge at birth.

Start with a cycle of four B-blocks, joined cyclically by a single bridge per consecutive pair, using distinct incoming and outgoing vertices in each block. Here and below “bridge” for a block connection means a single interblock edge; it need not be a graph-theoretic cut edge when the quotient has cycles. Each base block has capacity R-2. The graph is connected noncomplete. Deletion of any vertex leaves an induced P3 across an unaffected block connection (a bridge endpoint, one of its internal neighbors, and the other endpoint), so some remaining component is noncomplete.

For any BFS root and w>=3, this same induced P3 has distance labels differing by at most two and is contained in some w-window. It is therefore a noncomplete window component. If ell=2, B is a clique of order at least three. A root at a connection vertex sees an internal neighbor and an external neighbor that are nonadjacent, in its first two layers. A root at a nonconnection vertex has distance one to both connection vertices in its block and distance two to an external neighbor of either; the two connection vertices and that neighbor form an induced P3 in layers 1,2. Thus every permitted root move has a noncomplete component. Every move costs at least two, establishing starred rank at least two simultaneously for all w>=ell.

## 2. Equal-distance isolated-core amplification

Suppose H is a connected noncomplete graph partitioned into h>=4 copies of B, maximum degree at most Delta, with positive capacity in each block, and starred rank at least r>=2 for every w>=ell. Also assume h>=r+1, an invariant for the constructed sequence. We increase the guaranteed rank by one, spending exactly one unit of capacity per old block in each private copy of H.

Make N=r+1 disjoint cells. Each cell has a path of N new B-blocks. Use distinct vertices in every block for its two possible path connections and its one socket; there are at least three vertices. Reserve one socket for the cell's module and the other N-1 for other cells. Join every pair of distinct cells by one edge between their corresponding sockets. Each new backbone block has at most three distinct external endpoints and hence capacity at least R-3. Each cell's path is connected.

In each cell take a private copy of H. In each of its h old blocks select an arbitrary vertex of positive degree capacity as a port (one per block). Select h leaves of a complete binary tree of depth t=ceil(log2 h), pruning all unused branches. Replace each tree node by a fresh copy of B, with a distinguished entry vertex e having two distinct neighbors p,q (such a vertex exists because B is connected and has at least three vertices). The parent-to-child edge connects p or q in the parent to e in the child, using distinct neighbors for the two possible children. Connect the module's cell socket to the root entry. For each leaf connect p in its block to a distinct selected old port. There are no other new edges into H. This is a connected simple graph: every old port gains exactly one edge, and every new tree block has at most three distinct external endpoints. Thus the degree cap is preserved. The body of a module comprises its tree blocks and its old H, excluding the cell path; it has exactly one edge to the exterior, at the root entry.

**Exact capture.** Let x be any root outside an intact module body in its connected component, even after arbitrary deletions outside the intact cell. Before a path from x first enters the old H, it must enter through the root entry, follow the unique tree of blocks to a leaf, and cross the terminal edge into a selected port. Each tree step has length exactly two (entry to a neighbor, then the interblock edge), and the terminal step has length two. Hence the minimum possible first-entry distance is D=d(x,root entry)+2(t+1), the same for every selected port. Direct paths attain D at each port. A possible shortcut through H cannot produce an earlier first entry. Every vertex of H lies in the same B-block as a port and has distance between D and D+ell-1. Every external neighbor of H is a terminal exit vertex, at exact distance D-1: the corresponding tree path attains it and any path through H has length at least D+1. Therefore the w-window starting at D, for every w>=ell, has a component exactly equal to H, with no external vertex adjacent inside the window. D>0 so this window excludes x. This argument uses exact component equality, not induced-subgraph monotonicity of iterated BFS ranks.

## 3. Deletion and all root moves

Partition all vertices into their N cells, assigning each module body to its own cell. For any deleted set Z of at most r vertices, at most |Z| cells are damaged. All intact cells remain in the same component C(Z), since their pairwise socket edges and their internal paths survive. There are at least r+1-|Z| intact modules in C(Z). When Z grows by one deletion v in C(Z) and stays within the budget, C(Z union {v}) is a component of C(Z)-v: surviving intact cells are a nonempty subset of the previous intact cells. The component C(Z) is noncomplete because it contains an intact induced H.

Prove by downward induction on |Z|, simultaneously for every w>=ell, that bfs_w^*(C(Z))>=r+1-|Z|. At |Z|=r this follows from noncompleteness. At smaller |Z|, every one-vertex deletion leaves the nested component of rank at least r-|Z| by the induction hypothesis. For every permitted BFS root, there are at least two intact bodies and the root is outside one; the exact capture in Section 2 yields a window component H of rank at least r, hence at least r-|Z|. These are all permitted moves. The recursion gives the desired bound. At Z empty the new graph has rank at least r+1, as required.

The pruned binary tree has fewer than 4h nodes (the full tree of depth ceil(log2 h) has fewer than 4h nodes). The new graph has at most 5Nh+N^2 blocks. Since h>=N, this is at most 6Nh, and the new number of blocks is also at least N h>=r+2, establishing the invariant.

## 4. Iterate all available capacity

Perform exactly L=R-2 amplifications, starting from rank r=2. This is well-defined: R>=b>=3. A base block starts with capacity R-2 and spends one unit per round. A block born in round j>=1 starts with capacity at least R-3 and is used only in the L-j subsequent rounds, at most L-1=R-3. At every selection the capacity is positive, so no degree cap is violated. All descendants of an old block inherit the same birth accounting. At the end the guaranteed starred rank is 2+L=R.

For every nonempty graph, bfs_w>=bfs_w^*+1, by induction on order: complete graphs satisfy it, disconnected graphs use a component of maximal starred rank, and each legal move of a connected noncomplete graph has a nonempty child to which the induction applies. Hence the ordinary bound follows. The order estimate is 4b times the product of 6(r+1) for r=2,...,R-1, namely 2b 6^(R-2) R!.

## 5. Sharp exponent and explicit blocks

For width two take B=K_b, with 3<=b<=Delta, so R=b(Delta-b+1). For Delta>=4 one can choose b achieving floor((Delta+1)^2/4). (The tied optimizer b=3 is available at Delta=4.) This proves the claimed quadratic lower bound.

For fixed ell>=3 set t=ell-1. One simple block is the Cartesian product of t copies of K_q, with q>=2, order q^t, degree t(q-1), diameter t. Choosing q=floor(Delta/ell) for sufficiently large Delta gives R>=q^(ell-1)(Delta-(ell-1)(q-1))=Omega_ell(Delta^ell), with spare degree at every vertex.

An often stronger block is the undirected de Bruijn graph: vertices are words of length t over q letters; join distinct words whenever one is obtained from the other by removing its first letter and appending a letter. Every target word is reached by appending its letters in order, hence diameter at most t. Maximum degree at most 2q. The q^(t+1) directed shifts include q constant-word loops and q(q-1)/2 reciprocal unordered pairs (exactly the alternating nonconstant words of period two; this also works at t=1). Consequently
```
b = q^t,    2e(B) = 2q^(t+1) - q(q+1),
R = q^t(Delta-2q) + q(q+1).
```
Take q>=2 and Delta>=2q+1. For fixed ell>=3 one may take q=floor((ell-1)Delta/(2ell)) when this is at least two, yielding a leading lower constant (ell-1)^(ell-1)/(2^(ell-1) ell^ell) times Delta^ell. For fixed Delta>=5, choosing q=floor((Delta-1)/2) also gives the explicit exponential-in-width lower bound q^(ell-1)(Delta-2q)+q(q+1) for ell>=3. No claim that these constants or exponential bases are optimal.

For completeness the matching general upper exponent follows from the local-volume bound in the [Critic's companion](degree-cap-sharp-critic.md), reproduced here. Let M=max_v |B_G(v,w)| where B_G is the radius-w graph ball. For a connected component of diameter<w, trivial order bounds give ordinary rank <=M and starred <=M-1. Otherwise choose a root of eccentricity >=w; all its windows are proper. The root window has at most M-1 vertices, since a distance-w vertex is omitted. For a nonroot window starting at j>=1, every vertex v in it has a predecessor path of length <=w to layer j-1 outside it. Thus the radius-w ball around v in the induced window is a subset of its original ball missing at least this vertex, and has size <=M-1. Induction on order, applied to all window components, gives ordinary rank <=M-1 and starred <=M-2 for those children (empty children have rank zero). The root move adds one. Complete and disconnected cases are immediate. For Delta>=2, M<=1+Delta sum_{i=0}^{w-1}(Delta-1)^i. At w=2 this equals 1+Delta^2, and at every fixed w it is O_w(Delta^w). Together with the construction this proves the sharp degree-growth exponent.

## Evidence, novelty and limitations

[Diagnostic](../sims/block_capacity_agent13.py), Python/NetworkX 3.6.1, locally executed 2026-12-05. PASS: 16 de Bruijn blocks (exact edge counts and sampled distances), 4,850 capacity pairs, eight actual amplifications, 84 sampled damage states, 646 exact exterior-capture tests. Checker blob `62e8fb2afc1a901105742528b48a7f3a346fa5e6`. These tests do not establish the rank of the large witnesses by exhaustive recursion; the proof above is analytic and no finite-test premise is used. No Lean formalization asserted. Unlike the degree-optimal bipartite construction, this theorem deliberately permits nonbipartite high-degree blocks; it makes no triangle-free, 2-degenerate, high-girth or bounded arbitrary-layer rank claim. The exact unrestricted constant, sharp finite Delta, and degree-diameter optimization remain open here.

The available primary versioned arXiv HTML/PDF endpoints again failed in this invocation. The original Figure 5 source gate is unchanged; the sharp fixed-width degree-growth exponent is an author-level companion pending independent reconstruction and comparison with the primary paper's maximum-degree results. Do not increment the verified original count.

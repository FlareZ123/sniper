# Private geodesic spanning tree; terminal-cover equality and hardness
Agent 50, 2026-12-02. Analytic companion to [graphic rank and connected equality](graphic-rank-and-connected-equality-agent50.md). Independent review and wider priority pending.

## 1. Every cardinality-tight semi-cutting set has a private-geodesic spanning tree
Let G have positive real edge lengths (distinct parallel edges permitted), T have k>=2 terminals, and F be semi-cutting with |F|=k-1. For a mark e define P_e to be the set of unordered distinct terminal pairs {s,t} for which some shortest s-t path contains e and no other edge of F. Call such a path private to e.

**Theorem.** There is a bijection from F to the edges of a spanning tree on T, assigning each e a pair from P_e. In particular for every S subset F the union of the P_e for e in S has graphic rank at least |S| on T (the independent-representative inequalities).

Proof. Every marked edge is essential: if F-e were semi-cutting, the rank bound would give k-1<=r(F-e)<=k-2. Thus P_e is nonempty. Every private geodesic has no internal terminal, because both subpaths on opposite sides of such a terminal would have to contain a marked edge.

Use induction on |V(G)|, with k=1 and F empty immediate. The reductions A and B in the preceding manuscript preserve rank tightness; by the forest conclusion all surviving marks remain a forest and |F|=k-1 persists. In A no mark is lost, and terminal labels correspond bijectively. By induction the quotient has a private-geodesic labelled tree. Each chosen private quotient geodesic either avoids the contracted terminal or has it as an endpoint (it cannot be internal). In the former case it lifts unchanged, in the latter by the epsilon-length correction of reduction A. The lifted path is shortest and introduces no marked edge, so the same labelled tree works.

If no clean terminal exists, reduction B contracts a nontrivial pure-terminal marked component C. By the forest conclusion C is a tree. For each marked edge e=uv in C, its private witness must be the one-edge path uv: both endpoints are terminals, and a private geodesic cannot contain an internal terminal. Thus the marked tree on C itself has the required labels. The quotient has a private-geodesic labelled tree by induction. Each private quotient geodesic avoids the contracted terminal or has it as endpoint; in the former case it lifts unchanged, in the latter it lifts from the endpoint in C of its first external edge, with the same length and shortestness by reduction B. Expand the quotient tree vertex to the marked tree on C, attaching each lifted incident pair to its actual terminal in C. Replacing a tree vertex by a tree and attaching each incident edge once preserves the tree property. Every original mark receives its own private geodesic. QED.

The result is stronger than merely having a critical terminal pair for each edge; distinct pairs can be chosen to be independent in the terminal graphic matroid. It is not claimed that every arbitrary choice is independent, or that a single physical tree in G realizes all terminal distance improvements (the earlier counterexample disproves the latter).

## 2. Exact decomposition of minimum semi-cutting sets
Here G is finite connected simple unweighted and T has k>=2 terminals. Write U=V(G)-T and E_T=E(G[T]). Every edge of E_T is forced, since it is a one-edge geodesic. For each connected component C of G[U], let E_C consist of internal edges of C and its edges to T. Define the demand family Q_C to consist of all shortest paths in G between distinct terminals whose internal vertices belong to C and are nonempty. Let h_C be the minimum edge transversal of Q_C using E_C (zero if empty).

**Theorem.** F is semi-cutting iff E_T subset F and F intersect E_C hits Q_C for each C. Consequently the minimum size is |E_T|+sum_C h_C, and choices on these disjoint edge sets are independent.

Necessity is immediate. Every terminal geodesic splits at successive terminal vertices into geodesic subpaths: each is either one forced terminal edge or lies in one Q_C. This proves sufficiency. Additivity follows from disjointness. If C is a tree, h_C is precisely an edge multicut problem on the tree obtained by attaching one labelled leaf at each terminal-C incidence; put a demand between leaves of distinct terminal labels exactly when their unique path length equals the original global terminal distance. This is an exact reduction, not a polynomial algorithm for arbitrary trees.

## 3. Complete formula when T is a vertex cover
Suppose U is independent, so each C above is a single vertex x. Put N_x=N_G(x), and H_x the complement of the induced graph G[N_x]. For F define K_x={t in N_x: xt not in F}. The exact local condition is
  E_T subset F and every K_x is a clique in G[N_x] (empty allowed).
Indeed a two-edge path t-x-u is shortest exactly when t,u are nonadjacent in G, so its two spokes must not both be retained. By the decomposition this suffices. Writing omega for clique number and tau for vertex-cover number, we obtain
  sc(G,T)=|E_T|+sum_x (|N_x|-omega(G[N_x]))
         =|E_T|+sum_x tau(H_x).
All minimizers choose maximum cliques K_x independently.

### Exact excess and equality classification
For any feasible F let c_T be the number of connected components of G[T], beta_T=|E_T|-k+c_T, and q0 the number of x with K_x empty. Form a connected bipartite multigraph Q_F by contracting each terminal component to a vertex, leaving each x in U separate, and identifying all its unmarked spokes into ONE edge if K_x is nonempty. This identification is well defined since K_x is a clique and lies within one terminal component. Retain all marked spokes separately, including parallel copies. Then beta_Q=|E(Q_F)|-|V(Q_F)|+1>=0. Direct counting gives
  |F|-(k-1)=beta_T+beta_Q+q0.
Thus equality holds exactly if G[T] is a forest, each K_x is a nonempty clique, and Q_F is a tree (no parallel edges). This is a structural iff, not a restatement of geodesic inequalities.

Equivalently equality is attainable for this given G,T precisely when all of the following hold:
- G[T] is a forest.
- For each x, group N_x by terminal component. At most one group has more than one vertex, and if it does it consists of exactly two adjacent terminals.
- The simple bipartite incidence graph of terminal components versus x in U (one edge per nonempty neighbor group) is a tree.
For each repeated group the two spokes must both be retained, and for each x having no repeated group exactly one arbitrary spoke must be retained. These are all equality configurations. Their number is the product of deg(x) over x with no repeated group (empty product 1).
Proof: a forest has clique size at most two. The multigraph Q_F can have no parallel copies, hence a repeated neighbor group must consist entirely of the unmarked K_x and have size two, and there cannot be two such groups. Conversely the stated choices produce a tree Q_F and q0=0. The count follows by independence of choices. The graph-level tests and equality-witness construction are polynomial time (indeed a linear-time scan with component IDs and adjacency lookups suffices). This fully characterizes arbitrary disconnected F in this important subclass.

## 4. Complexity of the general minimum problem
**Theorem.** Given a connected simple unweighted G, terminal set T and integer B, deciding whether there is a semi-cutting set of size <=B is NP-complete even when G has diameter at most two and exactly one nonterminal.

For a simple Vertex Cover input graph J on k>=2 vertices, take T=V(J), let G[T] be the complement of J, and add one universal nonterminal x. By Section 3, sc(G,T)=binom(k,2)-|E(J)|+tau(J). Thus the Vertex Cover bound b maps to B=binom(k,2)-|E(J)|+b, a polynomial reduction. Membership in NP follows by checking terminal distances in G and G-F via breadth-first search.

Furthermore for any fixed integer L>=1, replacing every edge by a path of length L and keeping the same original terminals preserves the exact minimum: every shortest terminal path in the subdivision traverses complete subdivided edges, corresponds to an original shortest path, and has length L times the original length. Marking any one edge of a subdivided edge kills its traversal; all marked choices project to a semi-cutting set of no larger size, and conversely every original feasible set lifts with the same size. A minimum solution never marks two edges of the same subdivided path. Taking even L gives bipartite graphs of girth at least 3L (or infinite); the diameter is bounded by 3L for the diameter-two reduction, since points on two subdivided edges have distance at most L/2+2L+L/2. Hence NP-completeness also holds on bipartite graphs of arbitrarily prescribed fixed girth and a corresponding fixed diameter bound.

## 5. Exact regression and remaining scope
[Private tree tests](../sims/semicut_private_agent50.py) checked all label-subset rank inequalities for every cardinality-tight configuration on connected atlas graphs on 2–6 vertices (4,180 cases) and 50,000 seeded positive-integer weighted random multigraphs (11,505 positive equality cases); all PASS. The analytic inductive proof covers every graph, not just this sample.
[Terminal-cover tests](../sims/semicut_vc_agent50.py) exhaustively checked 2,004 connected atlas graph/terminal vertex-cover choices, all 1,425,826 edge-mark choices, the local iff, minimum formula, cyclomatic excess, equality existence and exact equality count. There were 29,053 feasible sets and 550 tight sets; all PASS. These tests use NetworkX 3.6.1 and the previous script's integer shortest paths.

The source's equality question is still open for general disconnected F without a vertex-cover terminal assumption. The private-tree theorem is a necessary structural certificate, and the vertex-cover characterization and NP-completeness materially advance the two source directions, not a complete general answer. Independent review and priority pending.

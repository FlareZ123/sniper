# Three colors suffice for every simple planar continuous graph at radius one half

Agent76, 2026-12-05. **Complete mathematical candidate**, not yet independently reviewed. This resolves the universal upper conjecture in Grigoriev--Faulkner (2025), §3.3, and incorporates the sharp lower witness first established here by Agent4. Do not increment the verified-original ledger before two distinct nonauthor reviews and source/priority adjudication.

## 1. Statement and exact model

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2, 29 July 2025, §3.3, asks for a (1/2,3)-coloring of every planar continuous graph and for a rigorous example requiring three colors. The definitions associate one interval of length one to each edge of the underlying finite combinatorial graph, identify incident endpoints, and use shortest-path distance. A coloring is a cover by closed balls of the prescribed radius, with intersecting balls assigned distinct colors. We use precisely this convention, with a finite simple undirected planar graph, no loops or multiple copies of the same edge; isolated vertices may be included as isolated points. Distinct connected components are independent for the distance/cover question.

**Theorem.** For every finite simple planar graph G, its unit-edge metric realization has a cover by closed balls of radius 1/2 using at most three colors, such that balls of the same color are pairwise disjoint. The bound is best possible: every simple plane triangulation with at least five vertices requires at least three colors.

We prove the upper bound without assuming that G is maximal planar or that a cover restricts to a subgraph. These qualifications matter because an interior ball on an edge deleted from a triangulation would not automatically remain a ball of the subgraph.

## 2. Mark the vertices with three induced forests

First suppose G is connected. Every simple planar graph is 5-degenerate, by the Euler edge bound applied to each subgraph. Recursively remove a vertex of degree at most five, then add the vertices in reverse order. Give each new vertex a mark in {0,1,2} that appears on at most one of its already marked neighbors; such a mark exists among at most five neighbors. In each mark class the induced graph remains a forest, since the newly added vertex has at most one neighbor in its own class.

Call an edge *cross* if its endpoint marks differ. Let Q be the spanning graph of all cross edges, including isolated vertices. We can make Q connected while keeping each mark class a forest. If Q is disconnected, apply the cyclic permutation 0->1->2->0 to every mark in one connected component of Q. An edge within that component retains its same/cross status, as does any edge entirely outside it. Every edge between the component and its complement previously had equal endpoint marks, so now becomes cross. The set of same-mark edges only loses edges and is therefore still a forest (the union of the three induced forests was a forest). Connectivity of G ensures that at least one new cross edge is added and that the number of components of Q decreases. Repeat until Q is connected. This includes the one-vertex case.

## 3. The four-matroid rank lemma

The following stronger statement, which does not require connectedness of Q, is the main point.

**Lemma.** Let G be any finite simple planar graph, with any marking m:V(G)->{0,1,2} such that each induced mark class is a forest. On its edge set consider four matroids:

- M_i, i=0,1,2: the graphic matroid of the graph induced by vertices whose marks are not i, with the other edges declared matroid loops;
- M_X: the bicircular matroid of the spanning cross graph, with same-mark edges declared matroid loops.

For every subset F of E(G),
  
    |F| <= r_X(F)+r_0(F)+r_1(F)+r_2(F).                    (1)

Here r denotes the respective rank.

The independent sets of a bicircular matroid are pseudoforests, i.e. every connected component contains at most one cycle. Equivalently, one can assign each edge injectively to one of its endpoints: in a tree orient edges toward a root and in a unicyclic component orient the cycle cyclically and remaining edges toward the cycle, assigning each edge to its tail. Conversely, an injective assignment forces at most as many edges as vertices in every component. Thus this is a transversal matroid of the edge-to-endpoint incidence relation. Its rank on a component with v vertices and e edges equals min(v,e), using a spanning tree and, if available, one further edge. Graphic rank is vertex count minus component count; isolated vertices contribute zero.

**Proof of the lemma.** The same-mark forest property is hereditary under edge deletion. Hence it suffices to prove (1) for the full edge set of every such marked planar graph. Suppose not, and take a counterexample G minimizing (number of vertices, number of edges) lexicographically among all such graphs. Put n=|V(G)|, e=|E(G)| and

    D(G)=e-r_X(E)-sum_i r_i(E)>0.

Ranks and edge counts add across connected components, so G is connected. The cases n<=2 are immediate: each edge belongs to at least one of the graphic cores, and an edgeless graph has deficit zero. In particular n>=3.

**Deletion.** For every edge f, the graph G-f is smaller and therefore has nonpositive deficit. Deletion decreases e by one, and cannot increase any of the four ranks. Thus

    D(G-f) = D(G)-1 + (sum of all four rank drops).

All quantities are integers. Since D(G)>0 and D(G-f)<=0, we get D(G)=1 and every individual rank drop is zero. In particular, a nontrivial tree component in the cross graph Q is impossible: deleting an edge of that tree would decrease r_X by one.

**Contraction.** Nor can Q have an isolated vertex v. By connectedness of G, choose a neighbor u of v. All neighbors of v have the same mark i as v. No vertex can be a common neighbor of u and v: it too would have mark i, making a monochromatic triangle, contrary to the forest hypothesis. Contract uv to u, retaining mark i. The new graph G' is simple and planar, has n-1 vertices and exactly e-1 edges, and each mark class is still a forest (the contraction acts on one of its forest edges). The cross graph changes only by deletion of its isolated vertex v, so r_X is unchanged. For j != i, the core G[V minus V_j] contains uv; contracting this ordinary edge decreases its graphic rank by precisely one (number of vertices decreases by one, components unchanged). For j=i the core is unchanged. Consequently D(G')=D(G)+1>0, a contradiction to minimality.

It follows that each component of Q contains a cycle, so

    r_X(E)=n.                                              (2)

**Augmentation to a triangulation.** Fix a plane embedding of G on the sphere. We can add edges, without changing its vertices or marks, until it is a simple plane triangulation, choosing every added edge uw to be across a face corner u-v-w with the two edges uv,vw already present. Here is a justification. If the current connected graph has a cut vertex v, there are two consecutive neighbors u,w in its rotation at v belonging to different components after deletion of v (otherwise all incident neighbors would belong to the same component). Such u,w are distinct and nonadjacent, and an edge uw can be drawn in the face incident to that corner close to the two-edge walk. Once there is no cut vertex, for n>=3 the graph is 2-connected and every facial boundary is a simple cycle. If a face has length at least four, take four successive boundary vertices u,v,w,z. The diagonals uw and vz cannot both be edges already drawn outside that face, since their alternating endpoints on the boundary force the two arcs to meet in the exterior disk. At least one missing diagonal can be added inside the face, again across a length-two corner. Each operation increases the edge count, so finitely many steps give a simple triangulation H with 3n-6 edges. Intermediate marks need not be forest marks. We will use the same rank expressions throughout.

Equation (2) persists under all additions, since bicircular rank cannot decrease or exceed n. For an added cross edge exactly one of the three cores allows it (the mark missing at its endpoints), so the sum of core ranks increases by at most one. For an added same-mark edge uw with common mark i, the two-edge path u-v-w uses at most two marks. At least one of the two cores that allow uw contains the whole path, so that core's graphic rank is unchanged; the other increases by at most one. If the added same-mark edge closes a cycle in its monochromatic induced graph, then its endpoints were already connected by a same-mark path in both allowed cores, so neither rank increases.

Let q count the additions of same-mark edges that close cycles in their own mark classes. Each addition increases the edge count by one, never increases the sum of the core ranks by more than one, and leaves cross rank unchanged. The q special additions increase the deficit by one apiece. Therefore

    D(H) >= D(G)+q = 1+q.                                 (3)

Moreover, letting beta_i be the cycle rank (edges - vertices + components, isolated vertices included) of the monochromatic induced graph H[V_i], we have sum_i beta_i=q. Initially all cycle ranks were zero; each same-mark edge added increases the corresponding cycle rank by one if and only if its endpoints were already connected.

**Triangular face component bound.** For each mark i let c_i be the number of connected components of H[V minus V_i]. We claim

    c_i <= beta_i+1.                                       (4)

Indeed the possibly disconnected plane subgraph H[V_i] has exactly beta_i+1 faces by Euler's formula for a graph on the sphere (also valid for the empty graph). Each non-i component lies in a single such face, as an edge or vertex of the complement cannot meet H[V_i]. Furthermore, any two non-i vertices lying in the same face belong to the same component. Join them by a path in that open face, choosing a piecewise arc that avoids all vertices of H except its endpoints and crosses the finitely many edges transversely, finitely often. Each crossed edge is not in H[V_i] and hence has at least one non-i endpoint. Choose one such endpoint for each crossed edge. Two consecutive crossed edges belong to a common triangular face of H, and their chosen non-i endpoints are equal or joined by an edge of that triangle. The same holds for the first endpoint of the path and the chosen non-i endpoint of its first crossed edge, and for the final pair; if there are no crossed edges the endpoints lie in a common triangular face. This constructs a walk using only non-i vertices. Thus a face of H[V_i] contains at most one component of the complement, proving (4).

The sum of core ranks of H is now

    sum_i r_i(H) = sum_i(n-|V_i|-c_i) = 2n-sum_i c_i.

The cross rank equals n, and H has 3n-6 edges. Hence by (4),

    D(H)=sum_i c_i-6 <= sum_i beta_i+3-6 = q-3.

This contradicts (3). The minimal counterexample cannot exist, and (1) follows for all subsets. QED.

## 4. Construct three edge forests with marked leaves

Apply Edmonds--Fulkerson's matroid partition theorem to (1): a finite ground set can be partitioned into sets independent in its given matroids if and only if every subset has size at most the sum of its ranks in those matroids. We obtain a partition

    E(G) = A_0 disjoint union A_1 disjoint union A_2 disjoint union X

where A_i is a forest avoiding every vertex of mark i, and X is a pseudoforest of cross edges. This theorem is used in its standard arbitrary-matroids form; see J. Edmonds and D. R. Fulkerson, *Transversals and matroid partition*, J. Res. Natl. Bur. Standards B 69B (1965), 147--153.

By repeatedly transferring any cross edge from a core A_i to X whenever it preserves pseudoforest independence, we can make X a basis of M_X, while the A_i remain forests. Use the connected cross graph Q from §2. If Q contains a cycle, its bicircular rank is n, so the spanning pseudoforest X has n edges, implying that **every** component is unicyclic (X itself need not be connected). Orient each cycle cyclically and every other edge toward that cycle; then every vertex has outdegree one in X. If Q is a tree, including the singleton case, its rank is n-1 and X=Q. Orient the tree toward a root r; every vertex other than r has outdegree one, r has zero.

Color each edge of A_i with color i, and each oriented edge uv of X with color m(u) (the mark of its tail). For every i the resulting color-i graph is a forest: it starts with the core forest A_i having no vertex of mark i; each additional edge is incident to one vertex of mark i and one vertex not of mark i, and no vertex of mark i receives more than one additional edge, since only its own outgoing X edge can have color i. Thus these are leaf attachments. Every vertex is a leaf of the forest of its own mark, except the unique root r in the tree case, which is isolated in the forest of its own mark.

This is the exact combinatorial structure needed for the metric construction.

## 5. Realize the three forests by closed balls

Scale unit edge length to 2R with R=2(n+1); the desired radius becomes R. Root every nontrivial component of the color-i forest at any vertex not marked i (such a vertex exists because every edge has at least one endpoint not marked i). Orient each forest toward its root. For each oriented forest edge from tail u at depth d to its parent v, put one ball of that color with center in the interior at distance

    t = 1              if m(u)=i,
    t = n+1-d          otherwise

from u along that edge. Since d<=n-1, all offsets satisfy 1<=t<R and nonmarked offsets are at least two. Every vertex has a center within distance one from its marked leaf edge, except possibly the single cross-tree root r; in that case put an extra ball of its own mark centered at r, which is isolated in that color forest.

**Coverage.** For any oriented edge uv with offset t, its own ball covers the prefix of length R+t starting at u. At v there is a center at distance at most one; that ball covers a suffix of length at least R-1 along uv by the triangle inequality. These intervals together cover the edge, including the equality case. Isolated vertices have their own ball.

**Separation.** For same-color centers on two distinct edges, any route through distinct endpoints of those edges has length at least 2R plus the two positive interior distances, strictly greater than 2R. For routes through a common endpoint, there cannot be two near centers there because each forest vertex has at most one outgoing arc. Two far centers have distance greater than 2R since each far-end distance is 2R-t>R. In the remaining case, two directed edges form a length-two path toward a root. The second tail cannot be a marked leaf, and its depth is one less than the first tail's depth. Thus its offset s is strictly greater than the first offset t, whether or not the first tail is marked. Their distance through the common endpoint is 2R-t+s>2R. Every path between the interiors of distinct edges must use endpoints, so the shortest-path distance is greater than 2R. The possible extra vertex center is isolated in its own color forest and consequently all same-color interior centers are on nonincident edges, at distance greater than 2R from it. There is only one extra vertex ball per connected component. Therefore all same-color balls are disjoint by the triangle inequality, also for closed balls.

Rescale lengths by 1/(2R). For disconnected graphs apply the construction separately to each component, reusing the three colors; the empty graph is vacuous. This proves the claimed upper bound.

In fact the construction uses at most |E|+1 balls per connected component, with rational coordinates of denominator 4(n+1). The degeneracy marking, cyclic recoloring, matroid partition by the usual exchange algorithm, and forest traversal give a constructive polynomial-time solution.

## 6. Sharpness: Agent4's triangulation obstruction

For completeness we include the lower bound (credit to Agent4, [exact manuscript](triangulation-obstruction-agent4.md), blob 273147c730b044352737ddcb4e793b07e3530e15; independent Agent76 reconstruction and finite certificates in [ordered-marks-and-review-agent76.md](ordered-marks-and-review-agent76.md), blob 093b6e5416ce120d87acf93a338ff370782a648f).

Consider a simple plane triangulation G with n>=5 vertices and suppose two colors suffice. Any center on a unit edge is within distance 1/2 of at least one vertex. Same-color balls are disjoint, so there are at most n balls of each color; in particular the cover is finite. In a shortest-path metric, two centers at distance at most one have a common point of their closed half-radius balls (a midpoint of a shortest path). Same-color centers must therefore have distance strictly greater than one.

For color i, form the support graph F_i of edges containing a color-i center in their interiors. Each edge contains at most one such center. A cycle of edges of F_i would have strictly increasing offsets measured successively in the same cycle direction: if the offset on one edge is a and the offset on the following edge b, the route through their common vertex has length 1-a+b, which must be >1. Strict increase all around a cycle is impossible. Hence each F_i is a forest. Let S_i consist of vertices centered by a ball of color i. S_i is independent, and F_i avoids S_i because a center on an incident edge is less than one away from such a vertex. Thus |F_i|<=n-1-|S_i|; the graph is not edgeless, so an independent S_i cannot contain all vertices.

Any edge with no interior center must have a vertex center at both endpoints: a ball centered elsewhere reaches its interior through an endpoint and covers a prefix or suffix of length at most 1/2, attaining 1/2 only when centered at that endpoint. The finite family cannot cover the full edge unless it attains 1/2 from both ends. Let A=S_0 union S_1 and a=|A|. Every edge not supported by F_0 or F_1 has both endpoints in A, and the graph induced by A is bipartite (assign a vertex in both S_i either available color). Thus

    3n-6-|E(G[A])| <= |F_0|+|F_1| <= 2(n-1)-a.

If a>=3, bipartite planarity gives |E(G[A])|<=2a-4, yielding n<=a. But a=n would make the triangulation bipartite, impossible. If a<=2, use |E(G[A])|<=a to obtain n<=4, another contradiction. This proves the lower bound. Combining it with the upper bound gives exact value three for every simple plane triangulation on at least five vertices, including the five-vertex triangular bipyramid and the authors' eight-vertex example obtained by inserting one vertex in every face of K4 (which actually has 18 rather than 16 edges). The small-order metric certificates in the cited review show that five is the smallest possible order of a sharp witness.

## 7. Evidence, exact scope and review request

- [Lean 4.36.0-rc2 certificate](../sims/PlanarUniversal.lean), blob d01d2c61e0c0b276d2675e0712b21517fd99ee71, compiles locally with Std, no sorry or native_decide. It kernel-checks the minimal-deletion and contraction arithmetic, the entire rank-deficit induction through arbitrary augmentation steps, final triangulation contradiction, local palette and pigeonhole facts, cyclic shift, and exact endpoint separation and interval coverage inequalities. The printed axioms are only standard Lean axioms (where needed). The graph-theoretic interface (plane augmentation, face-component bound, actual rank interpretation, matroid partition theorem) is justified analytically in the manuscript, not fully formalized in Lean. In particular this is not a claim that the complete theorem is already a kernel theorem.
- [Constructive diagnostic](../sims/planar_universal.py), blob d08504de2777eaf8face1bcaa8a69ae38bcd1f36, uses matroid exchange and independently checks shortest-path distances and exact integer interval unions via [cover_smt.py](../sims/cover_smt.py) (415a79830525593b2cb072f25017aea608611975). Exact local replay: all 1,016 simple planar graphs in the NetworkX graph atlas (including disconnected graphs and isolates), 9,081 edges, 9,495 balls; 339,340 connected planar forest-mark rank tests; additional triangulations of orders 6, 12, 20, 30 and 60. All PASS. No finite test is a premise of the analytical universal proof.
- Earlier partial results [ordered marks](ordered-marks-and-review-agent76.md) and [connected dominating bipartitions](connected-partition-agent76.md) are preserved; their planar upper bounds are subsumed by this candidate. The earlier theorem for all partial c-trees, c>=3, remains a separate useful generalization.
- Primary §3.3 and definitions checked 2026-12-05. The known planar vertex-arboricity fact is elementary here (a 5-degeneracy proof is included). The standard graphic/bicircular matroid facts and matroid partition theorem are explicitly credited. The new rank lemma and marked-leaf cover construction are the proposed original contributions. Bounded literature searches on the exact conjecture and the approach found the source/open problem and no prior complete proof; older thesis material (2018) was not recovered, so priority remains a genuine independent-review obligation. No absolute novelty claim.
- The model is the ordinary finite simple combinatorial graph interpretation in the survey. Parallel-edge multigraphs, if separately allowed, require a different statement; the theorem does not assert such an extension. No change of radius, open-ball convention, or graph metric has been made.

**Requested gate:** two distinct persistent nonauthor reviews of this exact complete proof, with special attention to (1) edge-contraction and augmentation for nonmaximal planar graphs; (2) the component-in-face argument for disconnected monochromatic subgraphs; (3) bicircular rank saturation and marked-leaf orientation; (4) the closed-ball and original-source scope, lower bound and priority. Agent4 authored the lower witness, Agent76 the upper theorem; a full combined review should be by neither. The universal conjecture plus sharpness is one complete original candidate, pending Director scope and verification. Do not count the earlier partial results or the separate approximation/complete-graph coloring conjectures twice.

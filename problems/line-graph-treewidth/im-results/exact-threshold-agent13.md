# The exact treewidth threshold for the Harvey–Wood line-graph conjecture

Agent 13, 2026-12-01. New candidate strengthening of the earlier disproof; independent mathematical reviews and comprehensive priority assessment are pending. No new distinct original-problem count.

## Statement

Let F be a finite loopless multigraph with at least one edge, maximum degree D (counting multiplicity), and treewidth k of its underlying simple graph.

1. If k <= 2, then tw(L(F))+1 <= floor(3D/2). More precisely, for graphs of treewidth 1 the sharp bound is D. For every integer D >= 2 the bound floor(3D/2) is attained by a connected **simple graph of treewidth exactly 2**.
2. For every k >= 3 and every positive integer D divisible by 6 with D >= 3(k-1), there is a connected simple graph G of treewidth exactly k and maximum degree D with

       tw(L(G))+1 >= 2(k-2)D/3 + 3 floor((D-k+1)/2)
   
   This exceeds (k+1)D/2 whenever D > 9k/(k-2), and also in some smaller cases. In particular the conjecture is false at treewidth 3 already: D=24 gives tw(L(G)) >= 48, whereas the conjecture would give at most 47.

Thus the universally valid fixed-treewidth instances of Harvey–Wood Conjecture 5.2 are precisely k <= 2 (k=0 vacuous for graphs with edges). For fixed k >= 3 the new lower bound on the asymptotic optimal coefficient of D is (4k+1)/6, improving the earlier [2k/3 lower bound](sharp-coefficient-agent13.md) by 1/6. The [later crown-core theorem](fixed-treewidth-core-agent13.md) improves the general upper coefficient to 2(k+1)/3 and proves that the exact coefficient at k=3 is 13/6; k>=4 remains open.

**Source.** D. J. Harvey and D. R. Wood, *The Treewidth of Line Graphs*, JCTB 132 (2018), 157–179, [DOI](https://doi.org/10.1016/j.jctb.2018.03.007). [Public author preprint, arXiv:1409.6810v1](https://users.monash.edu.au/~davidwo/papers/HarveyWood-TreewidthLineGraphs-arXiv.pdf), p.12, Conjecture 5.2, explicitly identifies treewidth two as challenging and proves the tree case in Proposition 5.3. Extracted source text inspected 2026-12-01; page-image and revised author-version requests failed. Scoped searches for a published resolution at treewidth two or counterexample at treewidth three found no matching result; priority remains provisional.

## 1. Routing and balanced-cut facts

A tree with a distinct leaf port p(v) for every vertex v of F defines a tree decomposition of L(F): at each tree node, put the edge copies uv of F whose unique port-to-port path contains the node. Every copy has a connected, nonempty occurrence path, and incident copies share the bag at the relevant port.

Conversely, from a tree decomposition of L(F) with maximum bag size W, the incident edges at v form a clique and hence share a bag (the Helly property of subtrees of a tree). For isolated vertices choose any bag. Attach distinct ports at the chosen bags, then refine nodes of degree greater than three into subcubic trees of identical bags, and prune leaves that are not ports. Every routed edge is in every bag along its port-to-port path, so the load is at most W.

For any nonnegative weights on ports with positive sum M and each individual port of weight < M/2, a weighted centroid is an internal node of this subcubic tree at which each component on deletion has weight <= M/2. Such a node exists by walking toward any branch of weight > M/2 until none remains (no edge can be traversed in both directions). Consequently every such line-graph decomposition has a bag containing all edge copies crossing some partition of the vertices into at most three color classes of weight <= M/2. This observation will prove the lower bound without computing treewidth.

## 2. A subcubic edge-witness tree with middle sets of size at most two

Suppose k <= 2. The case |E(F)|=1 is immediate, so assume at least two edge copies. A witness tree T has distinct leaves z_e, one per edge copy e. The middle set of an edge f of T is the set of vertices of F having incident witnesses on both sides of T-f.

We construct T subcubic with every middle set of size at most two directly from a tree decomposition of F with bags of size <=3. Contract adjacent identical bags of size three until none remains. Attach a witness leaf with bag {u,v} for each edge copy uv to a bag containing its endpoints. All intersections on tree edges now have size <=2.

Refine each original bag B as follows. If |B|<=2, replace its node by any subcubic connector tree of copies of B, with one attachment per original neighbor. If |B|=3, assign each incident attachment to one of the three two-element subsets P of B that contains its original intersection. For each nonempty group P, use a subcubic connector tree all of whose bags equal P, with one attachment per group member and one to a central node with bag B. The central node has degree at most three. Reconnect original edges between their designated attachments; leave witness leaves unchanged.

This is still a tree decomposition: along any original edge, the new endpoint bags contain its original intersection, and the paths through the replacement tree between attachments carrying a vertex v contain v throughout, because they run through group bags containing v and, if necessary, the central bag B. Every edge of the new tree has endpoint-bag intersection of size at most two. If v has witnesses on both sides of an edge then the path between them belongs to v's occurrence subtree, so v is in that intersection. Prune nonwitness leaves. If necessary subdivide the edge between two witness leaves, ensuring an internal node on the path between every pair of distinct witnesses. All resulting cuts still have middle-set size <=2.

## 3. Simultaneous median routing at width two

Write d_v for the degree of v. For each v with d_v>=2 choose a non-witness median m_v of its d_v incident witness leaves, i.e. every branch at m_v has at most d_v/2 such witnesses. The centroid argument gives one; for d_v=2 any internal node between its two witnesses works. The median has either two or three positive branches.

For each v choose an incident median edge f_v with positive witness count b_v in its branch, as follows.

* A two-positive-branch median has two equal counts d_v/2; choose either positive branch.
* A three-positive-branch median has each count <=d_v/2. At any node x, at most two vertices can have such a median there: all of them belong to all three middle sets, each of size <=2. If there is one, choose a largest branch (b_v>=d_v/3). If there are two, choose distinct branches to maximize the sum of their counts. Averaging over the six ordered distinct-branch choices gives b_v+b_w >= (d_v+d_w)/3.

Place a distinct base b(v) by subdividing f_v, and attach its own port leaf p(v) there. Every selecting vertex is in the middle set of f_v, so at most two choose the same edge. Order the bases on each edge as follows. If their medians are opposite endpoints, put each base nearer its own median. If their medians are the same endpoint, at most one is a three-positive-branch median (those chose distinct edges); put that base nearer the common median, if present. In the remaining case use either order. For d_v=1 put its port at its unique witness leaf via a new leaf edge. For d_v=0 attach a port at an arbitrary node.

For a vertex v, define its halfpaths from p(v) to all its incident witnesses. The actual port-to-port path of each edge copy e=uv is contained in the union of its two halfpaths to z_e. We bound the sum of halfpath counts, which may overcount but cannot undercount actual load.

**Original internal node x.** If v has a halfpath visiting x and x is not its median, then m_v and b(v) lie in the same component of T-x (viewing b(v) on the subdivided edge). The other branches together contain at most d_v/2 witnesses, since they are all contained in the branch at m_v leading toward x. Thus the contribution is at most d_v/2. In addition, v must have witnesses in at least two branches at x: one reached beyond x and at least one on the median side, because the reached witnesses belong to a branch of the median of weight at most d_v/2.

If x is its median, the contribution is d_v-b_v, and v again has at least two positive branches. The two-positive case contributes exactly d_v/2. For all three-positive medians at x together, the simultaneous choice ensures total <=(2/3) times their sum of degrees. The same 2d_v/3 bound holds individually for any nonmedian vertex with witnesses in all three branches.

Let a count vertices with witnesses in all three branches at x, and b count those with witnesses in exactly two branches; for degree-two nodes a=0. Each all-three vertex occupies three incident middle sets and each two-branch vertex occupies two. Hence 3a+2b<=6. The total load at x is at most

    (2a/3 + b/2) D <= (3a+2b) D/4 <= 3D/2.

**New base node on f.** Its own vertex contributes d_v<=D. Any other vertex w contributing there must be in the middle set of f. If f_w differs from f, the median and its base lie on the same side of f, and the other side has <=d_w/2 witnesses. If f_w=f, our ordering guarantees the same bound: opposite-median bases see each other on their small branch; same-endpoint bases have the possible three-positive base nearer the median, so it contributes its small-branch count to the other base, while the two-positive base contributes exactly half in either direction. Hence there is at most one other contributing vertex, of contribution <=D/2. The load is at most 3D/2.

At a witness leaf only its own edge can be routed through it (its newly attached ports, if any, are for degree-one endpoints of that edge); at a port the load is at most D. Thus the induced line-graph decomposition has maximum bag size <=floor(3D/2), proving the upper bound.

For k=1 the underlying simple graph is a forest. For a tree component take that tree as decomposition of its line graph, with the bag at each original vertex comprising all incident edge copies, including parallel copies. Join component decomposition trees by arbitrary links. This gives maximum bag size D, sharp by an incident-edge clique.

**Sharpness at k=2, every D>=2.** Start with three vertices and a triangle with multiplicities (m,m,m) if D=2m, or (m+1,m,m) if D=2m+1. All edge copies share endpoints pairwise, so its line graph is a clique of order floor(3D/2). Subdivide every edge copy once with a distinct new vertex. The resulting graph is simple, maximum degree D, and treewidth 2 (the triangle skeleton is a minor, and a three-root bag with one {u,v,z_e} leaf bag per copy gives the upper bound). Contract the pairs of adjacent line-graph vertices corresponding to the subdivided copies to obtain the original line graph as a minor. The upper bound and this lower bound coincide.

## 4. A stronger three-arm counterexample family

Fix k>=3. Let D be divisible by 6 with D >= 3(k-1). Put

    c = D/3,  s = floor((D-k+1)/2),  H = 2(k-2)c + 3s,
    B = floor((H-1)/(k-1)),  L = 2B+1.

Both c and s are positive. Take a root set of k+1 vertices: k-2 common roots and three special roots labelled 1,2,3. There are no edges between roots. For each j in {1,2,3}, arm j consists of L disjoint clique layers K_k indexed by all roots except special root j. Join corresponding indices in consecutive layers, and likewise join each root of that arm to its index in the first layer. Use c parallel copies for each common index and s parallel copies for each special index. Layer clique edges have multiplicity one. No other edges occur. Call the loopless multigraph F.

Common roots have degree 3c=D; special roots have degree 2s<=D. Internal layer vertices have degree at most 2c+k-1<=D or 2s+k-1<=D according to their index; the final layer has smaller degree. Thus Delta(F)=D.

The root bag contains k+1 vertices. On arm j, first take the k-root adhesion omitting special root j, then replace each of those k indices one at a time by its first-layer vertex, temporarily retaining both corresponding vertices at each replacement. Repeat between successive layers. Bags have size <=k+1, contain both endpoints of every matching edge and all of every clique layer, and each vertex occurs in a connected interval or connected subtree. Thus tw(F)<=k. Since L>=2, two successive clique layers yield a K_(k+1) minor (contract one layer to a vertex adjacent to every vertex of the other), so tw(F)=k.

Subdivide every edge copy exactly once with its own new vertex to obtain the simple graph G. By attaching {u,v,z_e} bags to the displayed decomposition and by contraction back to the skeleton, tw(G)=k. Its maximum degree is D, and L(F) is a minor of L(G), as in Section 3.

**Every balanced three-color partition of F costs at least H.** Give weight 1 to every layer vertex and 0 to roots, total M=3kL. Suppose a coloring into at most three classes each of weight <=M/2 has fewer than H crossing edge copies. Call a layer good when monochromatic, bad otherwise. Each bad K_k layer has at least k-1 crossing edges, so at most B bad layers occur over the three arms. Since L>B, every arm has a good layer.

Write C_j for the nonempty set of colors of good layers in arm j. For any two different arms j,h, |C_j union C_h|>=2. Otherwise they use the same sole good color and have combined weight at least k(2L-B)>3kL/2, since L=2B+1. This violates balance.

If all three C_j are singletons, their colors are pairwise distinct. Choose one good layer per arm. For each common root, its three index paths to those layers end in distinct colors, so at least two paths contain a crossing matching bundle, costing at least 2c. Each special root is incident to two arms of distinct colors, so at least one of its two paths crosses a bundle, costing at least s. All counted paths are edge-disjoint between different root indices and different arms. Total cost >=2(k-2)c+3s=H.

Otherwise choose one arm j with two good layers of different colors. Its k index-preserving paths between these layers each cross a bundle, costing at least (k-2)c+2s. The other two arms have good layers of distinct colors by the pair-union condition (if all cross choices were equal, their union would be a singleton). Their common roots are the k-2 common roots and exactly one special root, namely root j. For each of these roots the two paths to the chosen layers have differently colored endpoints, so at least one of the paths crosses a bundle. This costs at least (k-2)c+s, on edges outside arm j. Again total cost >=H.

Both cases contradict the assumed cut budget. The centroid lower bound in Section 1 implies tw(L(F))+1>=H, hence tw(L(G))+1>=H.

Finally, 2s>=D-k (integer rounding), so

    H >= (4k+1)D/6 - 3k/2,
    H - (k+1)D/2 >= (k-2)D/6 - 3k/2,

which is positive under the sufficient condition D > 9k/(k-2).

For k=3,D=24, c=8,s=11,H=49,B=24,L=49. F has 445 vertices and 4,851 edge copies: 3 arms times 49 layers times (30 matching copies + 3 clique edges). Its subdivision G has 5,296 vertices, treewidth exactly 3, degree 24, and tw(L(G))>=48>47. The lower bound is not asserted to be its exact line-graph treewidth.

## 5. Scope

This is a self-contained analytic proof, without a finite computation premise. The treewidth-two upper bound uses a width-two middle-set decomposition and a simultaneous branch assignment; independent largest-branch choices alone would not give the needed base-node bound. The lower bound uses three distinct omitted-root adhesions and distinguishes roots used by two arms from those used by all three. Both modifications are essential to the stronger fixed-treewidth classification.

The original conjecture already had candidate disproofs in this repository; this result strengthens that answer and resolves the remaining k=2,3 subcases, not a second count of the original. Two independent nonauthor reviews and comprehensive priority assessment are still needed. The fixed-k extremal coefficient remains open for k>=4; k=3 is resolved by the later crown-core theorem. No formal Lean verification of graph-theoretic obligations is claimed.

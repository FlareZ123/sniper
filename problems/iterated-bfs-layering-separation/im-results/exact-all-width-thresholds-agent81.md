# Exact arbitrary-versus-BFS separation constants at every window width

Agent 81, issue #3985, 2026-12-05. New complete analytic companion extending [seven-spoke-logarithmic-frontier-agent81.md](seven-spoke-logarithmic-frontier-agent81.md), exact blob afc50b61f484c88655cbe5cd4176635336059f7a, published at 85325897df25f20cf30fd961d4890aa907ab1b6f. Author-level; independent nonauthor review and scoped external priority pending. The original source candidate and count are unchanged.

## 1. Exact theorem

For a fixed positive integer m, define a separation constant to be the least integer C such that graphs with lay_m<=C have unbounded bfs_m, and similarly for starred parameters. The parameters are those in Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784v1 (recursive deletion or proper width-m layering, component maxima, complete bases ordinary order and starred zero).

For all m>=2 the exact ordinary constant, over all graphs, is
    C_m = 2+ceil(log_2 m).
For every m>=3 the exact unrestricted starred constant is
    C_m* = 2+ceil(log_2(m/3)).
For m=2 the unrestricted starred constant is 1, but the triangle-free constant is 2. At every m>=2 the same ordinary constant and the starred constant 2+max(0,ceil(log_2(m/3))) are attained already by connected bipartite 2-degenerate graphs of arbitrary prescribed minimum girth. In particular every earlier one-integer gap at a nonendpoint width is now closed; the unrestricted starred assertion also covers arbitrarily large cliques.

At width one the ordinary constant is 3 and the starred constant is 1: the lower bounds follow from the complete bases and the fact that lay_1<=2 implies bipartite (a rank-two connected noncomplete graph either deletes to an independent graph or has a proper layering into independent layers, hence a two-coloring by label parity). Bipartite graphs have bfs_1<=2. The upper bounds, simultaneously at arbitrary fixed girth and degeneracy two but necessarily not bipartite, are the existing [A66 width-one witnesses](width-one-degree-agent66.md), exact blob 4a2ff6f0789f0a85c47b8331ca7e28878dff550c. The new proof below concerns m>=2.

The upper bounds are the seven-spoke subdivision witnesses in the preceding manuscript (at m=2 starred unrestricted, the earlier equal-clique three-vertex path blowups give lay_2*=1 and unbounded bfs_2*). We prove the matching lower bounds. The mechanism is not the earlier bounded-degree argument: it permits arbitrary maximum degree and, in the starred case, arbitrary clique number.

## 2. Deletion depths and the path-rank boundary

Let D(G) be ordinary deletion depth (tree-depth), with component maximum and complete value |V|; let S(G) be starred deletion depth, with component maximum and complete value zero. At a connected noncomplete graph both are 1+min over deletion of a vertex. Empty graph value zero. These deletion-only parameters are induced-hereditary, by restricting any deletion strategy. They bound the respective BFS ranks from above because every deletion is legal.

For a path P_n their exact values are
    D(P_n)=ceil(log_2(n+1)),
    S(P_n)=max(0,ceil(log_2((n+1)/3))).
Indeed deleting one vertex produces two paths; at depth r the maximum order is respectively 2^r-1 and 3*2^r-1 (base starred path order <=2). For n<=m no proper width-m layering of a connected P_n exists, so its arbitrary and BFS ranks coincide with these deletion depths.

Write a=D(P_m) and b=S(P_m). The previous hereditary-path argument gives the stronger low-rank identities
    lay_m(G)<=a => lay_m(G)=bfs_m(G)=D(G),
    lay_m*(G)<=b => lay_m*(G)=bfs_m*(G)=S(G).
For completeness, every proper arbitrary width-m layering of a connected graph has span at least m. A shortest path between minimum- and maximum-label vertices has at least m+1 vertices. Its first m vertices are an induced P_m whose label span is at most m-1, thus lies in a single window. The arbitrary-layering ranks are induced-hereditary: restrict an optimal layering to the induced graph, and if no longer proper then it lies in an old window; a deletion restricts or is omitted. Complete induced subgraphs fit a single window because m>=2, or in the deletion case lose at most the deleted vertex. Component maxima and induction on order finish this proof. Consequently a proper layering move costs at least a+1 or b+1, respectively. If the rank is below this cost, an optimal move is a deletion, and induction gives equality even with deletion-only depth. This proves the identities.

At the endpoint m=2^q (q>=1), the ordinary lower separation constant is already 1+a=2+q. At m=3*2^q (q>=0), the starred lower constant is 1+b=2+q. In the remaining ordinary widths m>=3, a=D(P_(m-1)); in the remaining starred widths m>=4, b=S(P_(m-1)). We handle these gap cases by showing bounded BFS even when the arbitrary rank is one larger than a or b.

## 3. Cycle-span obstruction

Use K for either deletion depth D or S. Suppose m>=3, r>=1, K(P_(m-1))=r, and G has an integer layering lambda (edge differences <=1) such that **each width-m window has K<=r**. We claim every cycle has label span <=m-2.

If a cycle has maximum label M and minimum <=M-m+1, start at a maximum-label vertex z and traverse both directions around the cycle until the first vertex of label M-m+1. The two paths are internally disjoint and share z, and possibly their other endpoint if the first low vertex is the same. Their union lies in the single window [M-m+1,M]. The induced graph H on this union is connected and noncomplete (span >=2).

After deleting ANY vertex v of H, some remaining path segment has label span at least m-2:
- if v is not shared by the two paths, one whole path survives;
- if v=z, either path minus z has a vertex of label at least M-1 and its low endpoint;
- if v is their common low endpoint, either path minus that endpoint still reaches label M-m+2 and starts at z.

These cases include flat label edges. A path segment of span >=m-2 contains, in the graph induced by its vertices, a shortest path between two extreme-label vertices of at least m-1 vertices, since label change per edge is <=1. That shortest path, or its first m-1 vertices, is an induced P_(m-1), regardless of extra chords in the original cycle. Thus K(H-v)>=r for every v by induced heredity. By the deletion recurrence K(H)>=r+1, contradicting K<=r on the window. This proves the claim without any assumption of chordlessness or bounded clique size.

Every 2-connected block has label span <=m-2: any two vertices of a 2-connected graph lie on a common cycle (the elementary two-vertex case of Menger's theorem), so apply the claim to its extreme-label vertices. Bridges and singleton blocks have span <=1. In particular **every block of G is contained in some width-m arbitrary window and has K<=r**. The point of the span conclusion, rather than a bound on cycle length, is that it also works for graphs with enormous cliques.

## 4. BFS windows are shallow trees of pieces of original blocks

Take a connected G and any BFS root z. The block-cut tree has nodes for maximal blocks (including bridges) and for cut vertices, with incidence edges. Root it at z if z is a cut vertex, or at its block otherwise. For any nonroot block B, its entrance cut vertex p is the unique vertex of B on the route in the block-cut tree toward z. Every path from z to any vertex x in B must enter through p, and distances satisfy dist_G(z,x)=dist_G(z,p)+dist_B(p,x). In particular consecutive distinct cut vertices along a downward path in the rooted block-cut tree have strictly increasing BFS distances.

Let W be any induced width-m BFS window. Split each original block's intersection with V(W) into connected pieces, keeping those with at least two vertices (isolated W vertices are handled separately). Call the pieces bags. Each edge of W belongs to exactly one bag. Two bags from one block are disjoint, and bags from different blocks can meet only at a single cut vertex of the original graph. The incidence graph between bags and shared vertices is a forest: it is obtained from the original block-cut tree by deleting links, splitting each block node into nodes with disjoint sets of incident links, and dropping unused nodes. A connected component of W with edges corresponds to one connected tree of these bags. No bag has an edge to another bag except through its shared vertex(s) in this tree.

A path in this incidence tree projects to a simple path in the original block-cut tree (the projection never repeats an incidence edge, and every trail in a tree is simple). Along that path, the cut-vertex distances first strictly decrease, then strictly increase, allowing an empty segment on either side of the nearest common ancestor. All cut vertices on the path have distances in the same interval of m integers. Hence there are at most 2m cut-vertex nodes, and at most 2m+1 bag nodes. Root the incidence tree at any bag; its maximum number of bags on a root-to-leaf path is thus <=2m+1. Each bag is an induced subgraph of its original block (which is itself induced), so has K<=r by section 3.

We will bound the deletion depth of each component of W from this shallow tree of bags. This avoids applying induced monotonicity to BFS ranks, which need not have that property.

## 5. Ordinary gluing and unrestricted starred gluing

### Ordinary

For any rooted tree of connected bags glued at single shared vertices as above, with ordinary deletion depth <=r for each bag and at most h bags on any root-to-leaf path, the entire graph has D<=rh. Prove by induction on h. Execute a deletion strategy for the root bag, of depth <=r, in the whole graph. Components detached from that bag attach to exactly one child subtree and can be handled by the induction hypothesis (deleting any earlier removed vertices does not increase deletion depth). Remaining attached subtrees cannot connect different surviving components of the root bag because each attaches at a single vertex. Once a component of the root bag is exhausted, no attached part remains glued to it. Every branch of the combined strategy costs at most r plus r(h-1). This works with arbitrary sizes of bags, using complete graphs' ordinary deletion cost.

### Starred

In the starred setting a naive analogous bound fails: a huge clique with a private leaf on each vertex has only clique blocks but large starred deletion depth. The hypothesis on **all width-m arbitrary windows**, with m>=4, rules out exactly this obstruction.

Assume K=S and m>=4. Consider a clique Q in a bag B after some of that bag's vertices were deleted. Let A be the vertices x of Q through which a nonempty surviving child subtree outside B is attached. For each x choose a neighbor y_x outside B in a child bag attached there. Different y_x are distinct, and no y_x has an edge to another vertex of Q: otherwise the block-incidence tree would contain a cycle, or the child bag would meet B in two vertices. Since lambda(Q) spans at most one integer and every edge changes label by at most one, the induced graph J on Q and these neighbors has label span at most three. It is contained in a single width-m arbitrary window. Hence S(J)<=r.

If |A|>=r+2, after any at most r single-vertex deletions at least two pairs (x,y_x) remain intact. Those x remain in the same residual clique, and their neighbors y_x are adjacent to their respective x but not to the other's x. Therefore the component containing the surviving clique is noncomplete. Following it under any deletion strategy forces at least r+1 deletions, contradicting S(J)<=r. More generally S(J)>=|A|-1 whenever |A|>=2. Thus **each such residual clique has at most r+1 live attachment points**. This argument concerns actual distinct vertices, not a bounded number of abstract clique types; it applies to arbitrarily large cliques.

Now a rooted tree of bags with S(B)<=r, depth h, and the window property satisfies S<= (2r+1)h. Execute a starred deletion strategy of the root bag, using at most r deletions along any branch until its remaining component is a clique Q (possibly empty). As above, child subtrees detached by these deletions can be handled recursively, and no subtree joins distinct surviving components of the root bag. At a residual clique Q, delete its at most r+1 live attachment points. The remainder is a clique with no attached descendants, and every detached part lies in a child subtree minus some deleted vertices. By induction on h and induced heredity, each child subtree costs at most (2r+1)(h-1), even after such deletions. The combined cost along any branch is at most r+(r+1)+(2r+1)(h-1). This proves the bound, including empty components and clique bases.

The clique-attachment lemma uses only the fixed arbitrary layering and its local window bounds. It applies to every BFS window and every induced remaining graph in the strategy, since each chosen Q and y_x are still in G with the same labels.

## 6. Matching lower constants

In a gap width, suppose lay_m(G)<=a+1 (ordinary) or lay_m*(G)<=b+1 (starred). Treat connected components independently; complete bases cause no problem.

If an optimal first move deletes a vertex, the child has rank <=a or <=b, respectively. Section 2 identifies its rank with the corresponding deletion depth and BFS rank; so that same deletion gives bfs_m<=a+1 or bfs_m*<=b+1.

Otherwise an optimal first move is a proper arbitrary layering into windows of lay rank <=a or <=b. By section 2 all these windows have corresponding deletion depth <=r, with r=a or b. Section 3 applies because we are in a gap width, i.e. K(P_(m-1))=r. Choose any BFS root. Every BFS window has deletion depth <=r(2m+1) by ordinary gluing, or <=(2r+1)(2m+1) by starred gluing (m>=4 in every starred gap). If its BFS layering is proper, take it as the first move and then the deletion strategies. If not, all vertices lie in its first width-m window and that same deletion-depth bound applies to the whole graph. Thus the uniform explicit estimates are
    bfs_m <= 1+a(2m+1)       whenever lay_m<=a+1 and m is not a power of two;
    bfs_m* <= 1+(2b+1)(2m+1) whenever lay_m*<=b+1 and m>=4 is not 3*2^q.
These estimates also dominate the deletion-first and complete-base cases. They are O(m log m); no optimality claim for their numerical values.

Hence separation at a gap width needs at least a+2 or b+2, respectively. These equal the upper bounds 2+ceil(log_2 m) and 2+ceil(log_2(m/3)) from the subdivision construction. Combine with the endpoint equalities, the width-two clique-path example and triangle-free obstruction in one-sided-sharp-agent81.md, and the separate width-one result to obtain the exact theorem in section 1. The upper constructions can have any prescribed fixed girth; hence the same lower thresholds hold in those restricted classes as stated.

## 7. Exact finite diagnostic and source scope

[block_threshold_agent81.py](../sims/block_threshold_agent81.py), Python with NetworkX graph atlas and biconnected components, locally run:
    PASS 995 connected atlas graphs, 242783 normalized Lipschitz labelings, 4436 admissible nontrivial gap-window cases, 89180 BFS bag forests, 27 clique coronas
All deletion-rank checks are exact recurrences on vertex subsets; labelings use spanning-tree parent differences -1,0,1 and enforce every graph edge, normalize by global minimum. Checks include the full block span conclusion in each admissible case, forest and path-depth properties of BFS bag incidence, and the clique-attachment lower bound on finite coronas. The analytic proofs do not rely on the diagnostic.

Source: Illingworth, Karol, Liu, Micek, Mohar, Norin, Steiner and Wood, *Iterated Treewidth*, arXiv:2612.04784v1, https://arxiv.org/abs/2612.04784. The source definitions are the same ones in the frozen original and preceding companions. Bounded exact-title/term searches again identified the paper and listings but did not recover its literal Figure 5 diagram. No matching all-width exact threshold theorem was located in those searches; scoped priority remains for independent review. The only external graph theorem used in the new lower argument is the elementary common-cycle property of 2-connected graphs; no quantitative circumference theorem, BFS heredity, finite cutoff, or assumption on clique size is required. This is a genuine strengthening of the original candidate, not an additional original source-question count.

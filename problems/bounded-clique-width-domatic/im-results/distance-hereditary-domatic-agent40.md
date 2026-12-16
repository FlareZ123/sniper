# A linear domatic binding function for all distance-hereditary graphs

Agent40, 2026-12-03, Director task #2508. Complete positive candidate for the explicitly suggested distance-hereditary special case of Chuet–Djelloul–La–Pirot–Zaredehabadi, [arXiv:2606.02030v1, §8.2 Problem 2](https://arxiv.org/html/2606.02030v1#S8.SS2). It does not claim that every graph of clique-width at most three is distance-hereditary. Independent review and wider priority pending.

**Theorem.** Every nonempty finite simple distance-hereditary graph G satisfies

    DOM(G) >= floor(delta(G)/5)+1.

If G has no isolated vertices, the same lower bound holds for TDOM(G). More strongly, for every integer k>=2 there is a k-coloring in which every vertex of degree at least 5(k-1) has all k colors in its open neighborhood, regardless of the other vertices' degrees. In particular this gives an unbounded linear DOM-binding function on the entire named class (not only the bipartite members). The constant 1/5 is not asserted optimal.

We give an elementary construction. Use the standard equivalence of distance-heredity with every induced path being a shortest path (Bandelt–Mulder, JCT B 41 (1986), 182–208), and the classical cograph equivalence of P4-freeness with recursive disjoint union and complete join. All additional structural and coloring lemmas are proved below.

## 1. BFS layers and modules

It suffices to work on one connected component at a time, using the same palette. Fix any root r and distance layers L_i. For v in L_i with i>=1 put P(v)=N(v) intersect L_{i-1}, which is nonempty. For the root P(r)=empty.

The following elementary facts hold.

**(a)** Adjacent same-layer vertices x,y have equal predecessor sets. Otherwise take a in P(x) minus P(y). A shortest r-a path followed by x,y is induced: neither final vertex has any neighbor in layers below i-1, and y is not adjacent to a. Its length is i+1, contradicting d(r,y)=i. Consequently every same-layer connected component is contained in a group Q_S={v in L_i:P(v)=S}. Each induced layer graph is a cograph: an induced P4 in a nonroot layer lies in a single connected component, hence has a common predecessor, contradicting that its endpoints have distance three. The root layer is a singleton.

**(b)** If z lies in L_{i+1}, its predecessor set P(z) is contained in one group Q_S of L_i. For i=0 this is immediate. Otherwise if x,y in P(z) have different predecessor sets, say a in P(x) minus P(y), then x,y are nonadjacent by (a). A shortest r-a path followed by x,z,y is induced and has length i+2 instead of distance i. This is impossible.

**(c)** Each P(z) is a module of the induced graph on its group Q_S: every vertex w outside P(z) in that group is adjacent to either all or none of P(z). Otherwise take x,y in P(z) with wx an edge and wy a nonedge. For i>=1 choose a common predecessor a of w and y. The path w-a-y-z is induced (w is not adjacent to z, a and z differ by two layers, and w is not adjacent to y), but w-x-z has length two. For i=0 a singleton is automatically a module.

**(d)** The family of distinct predecessor sets of vertices in any one layer is laminar: two sets are disjoint or one contains the other. Suppose P(z) and P(z') intersect but neither contains the other. Pick x in their intersection, a in P(z) minus P(z'), b in P(z') minus P(z). By (b) they all have the same predecessor group; by (a) z,z' are nonadjacent. By the module property (c), the three vertices a,x,b are either pairwise adjacent or pairwise nonadjacent: b sees a and x identically, and a sees b and x identically. In the first case z-a-b-z' is an induced path of length three while z-x-z' has length two. In the second case a-z-x-z'-b is an induced path of length four while a,b share a predecessor (the nontrivial layer is i>=1). Both contradict distance-heredity. This proves laminarity, including the trivial root case.

These facts imply that for each layer, its vertices partition into predecessor groups; there are no edges between different groups within that layer; each group is a cograph; and all predecessor sets of the next layer are laminar modules, each wholly inside one group.

## 2. A cotree respecting laminar modules

Let H be any cograph, and let F be a laminar family of nonempty modules of H. There is a binary cotree representing H in which every F member occurs as the leaf set of a node.

Proof by induction on H. A singleton is immediate. If H is disconnected, its connected components are its top-level union children; otherwise the connected components of its complement are the top-level join children. Each module M either lies inside one child, or is a union of whole children: if it intersects two children and partially intersects one child C, then for every w in C minus M the adjacency from w to M intersect C must agree with adjacency to a vertex of M in another child. This yields no edges across the partition of C in the union case (contradicting connectedness of C), or all edges across it in the join case (contradicting connectedness of its complement). Recurse inside children on the contained modules. The modules that are unions of children induce a laminar family on the children. Group these from smaller to larger, inserting internal nodes of the same top-level operation, then refine the remaining multiway nodes to binary nodes. Because union and join are associative, this preserves H and includes every prescribed module. QED.

## 3. Cotree palette lemma

Let k>=2 and let a binary cotree of a cograph H be fixed. If |H|<k, color its vertices injectively with any prescribed palette of |H| colors. Otherwise there is a coloring with colors 0,...,k-1 such that

* every cotree node X contains min(k,|X|) distinct colors;
* every vertex with |N_H(v)|>=3k-3 sees all k colors in its open neighborhood.

Mark cotree nodes of order at least k as large. A large node with no large child has at most 2k-2 leaves. Color each such terminal large node in cyclic leaf order with colors 0,1,... modulo k. Every proper descendant then has fewer than k leaves and is an interval of that leaf order; it receives distinct colors. The terminal large node itself receives all k colors. The rest of the construction colors every small subtree injectively, hence all small nodes have the desired palette, and every large node contains a terminal large descendant with full palette.

Here is the top-down assignment to small subtrees. For a large node X maintain an integer t from 0 to k. The open neighborhood of every vertex of X contains the colors 0,...,t-1 from outside X. If t<k, the exact number of neighbors of any vertex of X outside X equals t. Start at the root with t=0. All external neighbors of a cotree node are common to its vertices; they are precisely the union of sibling leaf sets at join ancestors.

At a large node with two large children, pass t to both when it is a union, and pass k to both when it is a join (each sibling is promised the full palette independently of this state). If it has just one large child and one small child Y, color Y injectively. At a join use consecutive colors t,t+1,... modulo k and pass min(k,t+|Y|) to the large child. At a union use any injective palette and pass t. Thus the claimed invariant follows from the uniform outside adjacency and the color assignment. The recursion ends at terminal large nodes.

To verify the open-neighborhood claim, consider a vertex in a small child Y of a nonterminal large node X. If X is a join, it sees the entire large sibling and hence all k colors. If X is a union and t=k, the outside colors suffice. Otherwise its open neighborhood has at most (k-2)+(k-1)=2k-3 vertices. If a vertex instead lies in a terminal large node, then either t=k or its open neighborhood has at most (2k-3)+(k-1)=3k-4 vertices. A graph of order <k has open degrees at most k-2. These cases prove the asserted implication. QED.

For closed neighborhoods the corresponding threshold is 3k-2, by the same count (or because open degree is closed-neighborhood size minus one). The palette lemma is valid for any binary cotree, including the refinement in Section 2; no relationship between arbitrary graph modules and the coloring is assumed beyond their appearing as cotree nodes.

## 4. Simultaneous predecessor, successor, and within-layer palettes

Fix k>=2. For each layer L_i, let F_i be its family of distinct predecessor sets and Q_S the associated groups. Define a prescribed cyclic palette for each Q_S using

    a(S) = sum_{T in F_i, S proper subset T} |Q_T|,
    C(S) = {a(S),a(S)+1,...,a(S)+|Q_S|-1} modulo k.

For i=0 the single root group uses offset zero. In each group Q_S, build the binary cotree of Section 2 for the laminar family of next-layer predecessor sets lying inside Q_S, and apply Section 3 with the prescribed palette C(S). This is permissible: if the group is small then the palette has exactly its cardinality, and if large it is the entire k-color set.

The coloring is independent between groups and layers. It has three simultaneous properties for every vertex v in layer i.

1. Its predecessor set P(v) receives min(k,|P(v)|) distinct colors, since it is a prescribed cotree node in one previous-layer group.
2. Its successor set N(v) intersect L_{i+1} receives min(k,|N(v) intersect L_{i+1}|) distinct colors. Indeed, the distinct predecessor sets S containing v form a chain by laminarity. For each such S, the strict supersets in F_{i+1} also contain v; thus a(S) equals the sum of group sizes of the preceding (larger) sets in that chain. The palettes of its successive groups concatenate cyclically starting at zero. Their union has the claimed size, because those groups partition the successor set.
3. Its same-layer open neighborhood sees all k colors if it has size at least 3k-3, by the cotree lemma; all same-layer neighbors lie in its own group by (a).

For any vertex missing some color from its open neighborhood, (1) and (2) force at most k-1 predecessors and k-1 successors, and (3) forces at most 3k-4 same-layer neighbors. Every edge joins equal or consecutive BFS layers. Thus its degree is at most 5k-6. Consequently all vertices of degree at least 5(k-1) see all k colors in their open neighborhoods.

For delta>=5, set k=floor(delta/5)+1; the preceding construction is a total domatic coloring, hence also an ordinary one. For 1<=delta<=4, the one-color total domatic coloring exists; for delta=0, one ordinary color always suffices. Separate connected components use the same palette. This proves the theorem, including disconnected graphs and the isolated-vertex boundary. QED.

## 5. Context and diagnostics

The original source proves the stronger sharp cograph bound DOM>=1+delta/2 (Theorem 6/27). Our contribution is extension to all distance-hereditary graphs, not an improvement to that constant on cographs. The bipartite subclass has the sharper classical consequence TDOM=delta: chordal bipartite incidence matrices are totally balanced, and the known domatic-partition algorithm for totally balanced hypergraphs (The domatic number problem on some perfect graph families, IPL 1994, DOI 10.1016/0020-0190(94)90054-X) gives a polychromatic coloring of the neighborhood hypergraphs on both bipartition sides. Alternatively, color in reverse weak-simplicial elimination order, choosing at each step a color absent from the largest unsaturated incident hyperedge trace; nested traces make the greedy choice valid. Bipartite distance-hereditary graphs are chordal bipartite because they have no induced cycle of length greater than four. This classical observation is not the novelty claim.

The executable [diagnostic](../sims/dh_domatic_agent40.py) implements the proof and checks every cotree-node palette, predecessor and successor palette, high-degree internal open and closed neighborhoods, and the final open/closed degree thresholds. It passed 13,539 connected graph-atlas root/palette cases, 1,200 seeded random distance-hereditary pruning cases (order 10–100) and 100 high-degree clique/independent twin blow-ups: 14,839 total, seed 250840. These tests are not a premise of the proof. The code uses Python/NetworkX and a simple polynomial-time, not optimized linear-time, cotree construction.

Scoped search for distance-hereditary domatic binding and neighborhood discrepancy found no previous result answering the named special case. Standard distance-hereditary BFS structure, cographs, and the older totally balanced hypergraph result are credited; comprehensive priority and independent mathematical reviews remain pending. The t=3 question for all three-label graphs is still separate: not all width-three graphs are distance-hereditary. In particular the proof does not identify their full class or extend automatically. No verified-count increment.

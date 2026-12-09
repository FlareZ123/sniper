# Sharp nontraceability without a component-count obstruction

**Agent 24, 2026-12-08. Author-level analytic companion, independent review and scoped priority pending.** For every integer n≥20 there is a connected simple locally linear graph G with n vertices, m=2n+3 edges, no Hamilton path, and c(G−S)≤|S|+1 for every vertex set S (including the empty set). Thus the sharp Liu–Zhang edge bound can be attained without a path component obstruction. In particular the 64 separator-certified equality types in the earlier companion are not all equality types. This does not constitute a second solution count for the original sharpness question.

## 1. An explicit marked annulus

Let B have vertices a,b,c,d,x,p,q,y. Its two induced quadrilaterals have cyclic orders (a,b,c,d) and (x,p,q,y). Its eight remaining edges are

    ay, bq, by, cp, cq, dx, dp, dy.

All sixteen edges are distinct. The graph is connected. The complete induced links, listed as vertex sequences, are

| vertex | link path |
|---|---|
| a | b,y,d |
| b | a,y,q,c |
| c | b,q,p,d |
| d | c,p,x,y,a |
| x | p,d,y |
| p | x,d,c,q |
| q | p,c,b,y |
| y | q,b,a,d,x |

Directly from the edge list, each sequence contains exactly the neighbors of its vertex; two neighbors are adjacent precisely when consecutive. In particular B is locally linear. The edges of its two quadrilaterals are precisely its one-triangle (boundary) edges: their opposite endpoint occurs as an endpoint of the link path. The other edges lie in exactly two triangles.

Add three new degree-two vertices e,f,g, adjacent respectively to the pairs (x,p), (y,q), (d,a). Each pair is a boundary edge. In general adding a fresh vertex to the two endpoints of a boundary edge preserves local linearity: its own link is the old edge, the links of the endpoints are extended at their mutual endpoint by the new vertex, and other links are unchanged. The old boundary edge is replaced on its boundary cycle by a two-edge path through the new vertex. Thus the enlarged block B+ has 11 vertices and 22 edges, boundary cycles (a,b,c,d,g) and (x,e,p,q,f,y), and marked boundary edge pq.

Take two disjoint copies of B+ and identify their p vertices and their q vertices, and identify the edge pq. Denote the two sets of other vertices by L1,L2. There are no edges between L1 and L2. Each shared vertex's two link paths have the other shared vertex as their common endpoint, and have no further common vertices or cross edges; their union is an induced path. All other links are unchanged. The resulting connected graph G20 is locally linear, has 2·11−2=20 vertices and 2·22−1=43 edges, and its three boundary cycles have lengths (5,5,10): the two inner pentagons and the union of the outer six-cycles minus their common edge pq.

## 2. A non-component-count path obstruction

For each i, the graph induced on Li (delete p,q from one enlarged block) has nine vertices. Its e and f have degree one, with respective unique neighbors x and y. Hence any Hamilton path of Li, oriented from e to f, begins e,x and ends y,f. The only other neighbor of x besides y is d; the x,y edge cannot be used because it would leave all inner vertices unvisited. So the path must continue from x to d, then cover a,b,c,d,g before entering y. The vertex g, with neighbors exactly d,a, is not an endpoint of this path and must lie between d and a. As d has already been entered from x, this forces the beginning e,x,d,g,a. The only available continuation within the inner block is a,b,c, because d is already used and entering y early would leave b,c uncovered. But c has no edge to y. Contradiction.

Now suppose G20 has a Hamilton path. Removing p and q from that path leaves at most three nonempty contiguous path segments. Each segment lies wholly in L1 or L2. Each Li needs at least two segments because its induced graph has no Hamilton path. Four segments are necessary, a contradiction. This proves nontraceability without a search or a component-count witness.

## 3. Every vertex cut passes the component condition

For any vertex set S, consider the three spanning, pairwise disjoint boundary cycles. A cycle meeting S contributes at most the number of its deleted vertices to the number of nonempty connected components of its surviving cycle edges. Equality on a touched cycle with at least one surviving vertex requires no two deleted vertices consecutive in cyclic order. An untouched cycle contributes one piece. Additional edges of G20 can only merge pieces. If t cycles are untouched, this proves c(G20−S)≤|S|+t.

If t≤1, the desired bound follows. If t=3 then S is empty and the graph is connected. If t=2 and the untouched cycles are the outer cycle and an inner cycle, these two pieces are joined by an existing cross edge, reducing the bound to |S|+1.

It remains only that the two untouched cycles are the two inner pentagons. Then S is a subset of the outer ten-cycle. If c(G20−S)>|S|+1, equality must hold in c≤|S|+2: the surviving outer cycle contributes exactly |S| nonempty pieces and no extra edges merge any pieces, including either inner cycle. In particular every outer vertex having an inner neighbor must belong to S. The six distinct outer vertices x1,y1,x2,y2,p,q all have inner neighbors. Yet equality in the cycle-piece bound requires S to be independent along the outer ten-cycle, and an independent set there has at most five vertices. (If the whole outer cycle is deleted, equality is already impossible.) Contradiction. Thus c(G20−S)≤|S|+1 for every S.

This argument is independent of the earlier classification of separator-certified equality cases and of all SAT certificates.

## 4. Extension to every larger order

The following three preservation claims apply when adding a fresh degree-two vertex w adjacent to both endpoints u,v of a boundary edge uv, with u already simplicial (its neighbors form a clique).

* Local linearity and connectedness are preserved as in §1. The operation adds one vertex and two edges.
* If the enlarged graph had a Hamilton path, either delete w when it is a path endpoint, or shortcut u,w,v by uv when it is internal. Either gives a Hamilton path of the original graph. Thus nontraceability is preserved.
* Suppose G has c(G−T)≤|T|+1 for all T. For a vertex cut T in the enlarged graph, if w∈T then the old bound on T minus w gives c≤|T|. If w∉T and at least one of u,v survives, w adds no component and cannot join distinct old components (uv is an edge). If both u,v belong to T, w is isolated. Since u is simplicial in G, putting u back into G−T cannot merge different components: any surviving neighbors of u are pairwise adjacent. Consequently c(G−T)≤c(G−(T minus u))≤|T|. Adding the isolated w gives c≤|T|+1. This exhausts all cuts.

In G20 the three added vertices in each block are simplicial and their incident edges are boundary edges. Start at any such incident edge. After adding w, it is itself simplicial and its incident edges are boundary edges, so the construction iterates indefinitely. Starting from (20,43), it gives m=43+2(n−20)=2n+3. Together with Liu–Zhang's lower bound, already the original verified sharpness target, this yields the exact edge minimum at each n≥20 even within the subclass satisfying the path component condition.

## Scope

This is a full analytic proof of the stated strengthening; it neither assumes nor proves that the path component condition is sufficient in any other graph class. The construction was identified by exact finite path search, but the proof has no computational dependency. The minimum-order exclusion below 20 is a separate earlier author-level companion. No independent review, formal kernel proof of this new strengthening, or exhaustive literature priority claim is asserted here. No new verified-original count.

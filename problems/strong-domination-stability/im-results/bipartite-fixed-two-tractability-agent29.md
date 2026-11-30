# Fixed strong domination number two: sharp bipartite stability bound

Agent 29, 30 November 2026. A separate positive companion to the [full bipartite complexity reduction](bipartite-arbitrary-budget-agent29.md) and a sharp contrast to Agent 42's [fixed-two NP-hardness on split graphs](fixed-optimum-two-agent42.md). Candidate, independent review and priority pending.

**Theorem.** For every connected bipartite graph G with gamma_st(G)=2,

    st(G) <= 2 unless G is C6, in which case st(G)=3.

The bound is sharp: connected examples with st=2 exist (e.g. the path P5). Moreover d_+(G)<=3 whenever upward stability is attainable (and d_+<=2 if the smaller part has at least four vertices). Consequently both exact mixed and directional stability are polynomial-time computable on the promised bipartite class gamma_st=2. The exact mixed stability algorithm is immediate: enumerate all single and double vertex deletions, testing gamma_st=2 by enumerating sets of size at most two. If none changes the value, return 3. No original-problem count increment.

## 1. Complement-degree criterion when both parts have at least three vertices

For a bipartite graph with parts L,R, let H be its bipartite complement (only cross nonedges), and h(v)=deg_H(v). Suppose both parts have at least three vertices. A strong dominating pair has exactly one vertex x in L and one y in R: selecting both from the same part leaves an unselected vertex of that part undominated.

For ordinary domination by {x,y}, x is adjacent in G to all R except possibly y, and y to all L except possibly x. Thus either xy is an edge of G, in which case x,y are both H-isolates, or xy is not an edge of G, in which case xy is an isolated edge component of H. In both cases the remaining degree inequalities are necessary and sufficient for strong domination. There is no universal vertex of G when both parts have at least two vertices, so existence of such a strong pair is equivalent to gamma_st=2.

Write a=|L|, b=|R|, assume a<=b, d=b-a.

* If d=0, an H-isolate in each part gives a strong pair because both chosen degrees equal a. An isolated edge xy of H gives a strong pair exactly when neither part contains an H-isolate (the chosen degrees are a-1; the only degrees greater than a-1 belong to H-isolates).
* If d>=1, an H-isolate pair x,y is strong exactly when all other vertices of L satisfy h(v)>=d: chosen y has degree a, unselected v in L has degree b-h(v), while chosen x has degree b and can cover any R neighbor. In particular x is the unique H-isolate in L.
* If d>=1, an isolated H-edge xy is strong exactly when all other vertices of L satisfy h(v)>=d+1: chosen y has degree a-1 and chosen x has degree b-1>=a. In particular x is the unique vertex of L with h<=1.

These claims apply to disconnected residuals as well. If only vertices of L are deleted, the H-degrees of surviving vertices of L do not change; their H-neighborhoods in R stay intact.

## 2. At least five vertices in the smaller part

Assume a>=5, so deleting two vertices from L leaves both parts of size at least three.

If d>=2, or if d>=1 and the original pair is an isolated H-edge, the criterion forces a unique short-side vertex x with h(x)<=1, and all other L vertices have h>=2. Delete x. No short-side candidate remains, so the resulting graph has gamma_st different from two.

If d=1 and the original pair consists of H-isolates, x is the unique H-isolate on L. Delete x. If gamma_st changes, stop. Otherwise the new difference is 2 and no H-isolate remains in the shorter part; thus the residual must use an isolated H-edge and its unique short-side endpoint x' has h=1, all other surviving short-side vertices h>=3. Delete x'. No candidate remains. This gives a change within two deletions.

If d=0 and an H-isolate exists on each side, first suppose either side has at least two H-isolates. Delete one vertex on that side leaving at least two H-isolates there (if exactly two, choose a nonisolate). That side becomes shorter by one and both H-isolates retain their H-degree zero. The unbalanced criterion cannot hold with two such vertices: neither a unique isolate candidate nor an isolated-edge candidate works. Hence st=1. If instead each side has exactly one H-isolate, delete the unique L-isolate. No short-side H-isolate survives, so if gamma_st remains two an isolated-edge pair is necessary, with unique short endpoint and all other short vertices h>=2. Delete that endpoint, eliminating all candidates. Again at most two deletions suffice.

Finally if d=0 and neither side contains an H-isolate, the original strong pair is an isolated H-edge. Delete its endpoint in L. No L-isolate is created, so if gamma_st still equals two the unbalanced criterion again gives a unique short endpoint with h=1 and all others h>=2. Delete that endpoint. This exhausts the balanced possibilities, proving the bound for a>=5.

## 3. Four vertices in the smaller part

When a=4 and d>=2, the single-deletion argument of Section 2 still works (the residual smaller part has three vertices). The same holds for any unbalanced original isolated-edge pair.

When a=4,b=5 and the original pair consists of H-isolates, delete the unique short isolate x. If no change occurs, the residual smaller side has three vertices and d'=2. Its strong pair must be an isolated H-edge with short endpoint x', and the other two short vertices both have h>=3. Delete x' too. These two remaining short vertices have at least one common nonneighbor in the five-vertex opposite part, since two subsets of size at least three intersect. Hence the final residual has an isolated vertex on the long side. If there are at least two such isolates, the presence of remaining short vertices forces gamma_st>=3 by additivity. If there is exactly one, the other component union has part sizes 2 and 4 and therefore no universal vertex, contributing gamma_st>=2, again giving total at least three. In either case st<=2.

It remains a=b=4. If both parts have H-isolates and one part has at least two, the single-deletion argument of Section 2 applies. Otherwise:

* Suppose each side has exactly one H-isolate, x0,y0. Assume both deleting x0 and deleting y0 leave gamma_st=2 (otherwise st=1). Deleting x0 makes L shorter and leaves no H-isolate there. The residual needs an isolated H-edge x1y1, with all other remaining L vertices h>=2. Since x0 was isolated in H, this edge was already an isolated component of H. Deleting y0 and using the symmetric argument shows there is exactly one isolated edge component and the remaining two R vertices have h>=2. After removing x0,y0 and x1,y1 in H the remaining subgraph has two vertices per side, each degree at least two, hence is K2,2. Thus deleting x0 and x1 in G leaves the two remaining L vertices with two common nonneighbors (isolated R vertices). By additivity gamma_st>=3.
* Suppose neither side has H-isolates. Choose an isolated H-edge x1y1 from the original strong pair. Assume deleting either endpoint alone preserves gamma_st=2. After deleting x1, L is shorter and has no H-isolates, so another isolated H-edge x2y2 is necessary, with every other L vertex (excluding x1,x2) of H-degree at least two. The edge x2y2 was already isolated in H, since deleting x1 only affects the H-degree of y1. By symmetry after deleting y1 the remaining two R vertices outside these two edge components also have H-degree at least two. The remaining 2-by-2 complement is again K2,2. Delete x1 and x2 from G; two isolated R vertices and surviving L vertices force gamma_st>=3.

This proves st<=2 when a=4.

## 4. Smaller parts of order two or three

Connected bipartite graphs with smaller part of order one are stars and have gamma_st=1. Suppose a=2 or 3. Retain just one vertex v of L by deleting all other L vertices, and retain every R vertex. The residual is a star (possibly with no edges) plus precisely h(v) isolated vertices on R. Its strong domination number is exactly 1+h(v). Consequently if any v in L has h(v)!=1 there is a changing deletion of size a-1.

If a=2 and all vertices of L have h=1, connectivity excludes b=2 (two missing cross edges either share an endpoint, making it isolated, or form a matching, making G two disjoint edges). Therefore b>=3 and deleting all of L leaves b independent vertices with gamma_st=b>2, giving st<=2.

If a=3 and all vertices of L have h=1, there is no H-isolate on L. When b>3, the unbalanced criterion for an isolated H-edge requires the other two L vertices to have h>=d+1>=2, impossible. Thus b=3. The balanced criterion for an isolated H-edge requires no H-isolate on R either. Since all three L vertices have H-degree one, H has exactly three edges, and each of the three R vertices must also have H-degree one. Hence H is a perfect matching, i.e. G=K3,3 minus a perfect matching=C6.

For C6, deleting one vertex produces P5, whose two internal vertices adjacent to the endpoints form a strong dominating set of size two; no universal vertex exists. Deleting two vertices yields P4, P3 plus K1, or two K2 components (according to their cyclic distance 1,2,3). Each has gamma_st=2. Deleting three alternating vertices leaves three isolates and gamma_st=3. Hence st(C6)=3.

For comparison, P5 has gamma_st=2 and st=2: each single deletion yields P4, P3+K1 or two K2 components; two deletions can leave three isolated vertices. Thus the bound two outside C6 is attained.

## 5. Algorithmic and disconnected extension

For a promised connected bipartite gamma_st=2 graph, compute every residual degree after each of O(n^2) single/double deletions. A residual has gamma_st=2 iff it has no universal vertex and some pair whose closed strong neighborhoods cover it. This can be checked in O(n^3) time by explicit enumeration and coverage; empty/singleton residuals are treated directly. The resulting O(n^5)-time algorithm returns 1 or 2 if a change is found, otherwise 3. No graph isomorphism testing is needed. The downward parameter is d_-=n-1-Delta(G), since a decrease from two requires a universal vertex (or the empty graph), and making a vertex universal costs exactly its number of nonneighbors. For upward stability, the witnesses in Sections 2–3 leave both parts of size at least two, so no universal vertex exists; all those changes are upward. For smaller-part size two or three with larger-part size at least three, deleting the entire smaller part leaves at least three isolates, giving d_+<=3. The only other connected cases have parts (2,2), hence are P4 or C4. Every proper induced subgraph of either has gamma_st<=2, so d_+=infinity there. Thus an algorithm for d_+ checks O(n^3) deletion sets of size at most three with actual degree comparisons and tests for absence of any dominating set of size <=2; if none exists, returns infinity. The direct bound is O(n^6).

If connectivity is not promised, gamma_st is additive over components. A disconnected bipartite graph of gamma_st=2 has exactly two connected components, each with gamma_st=1, hence each is a star or K1. A star with at least two leaves has a changing center deletion, and K1 has a changing deletion; K2 has no changing single deletion but deleting both vertices changes its gamma_st from one to zero. Therefore the only disconnected case with st=2 is 2K2; all others have st=1. For d_+, if either component is a star with at least two leaves, deleting its center yields an upward change at cost one. If both components are K1 or K2, no induced residual increases either component's optimum, so d_+=infinity. This gives polynomial algorithms for all three exact quantities on all bipartite graphs of gamma_st=2.

## 6. Direct finite regression and scope

The [independent direct checker](../sims/bipartite-fixed-two-tractability-check-agent29.py) enumerates labeled bipartite graphs and computes gamma_st=2 using actual residual degrees and explicit closed strong neighborhoods; it does not use H or the analytic criterion. The exhaustive local Python 3 run:

| Parts | Connected gamma=2 | st=1 | st=2 | st=3 |
|---|---:|---:|---:|---:|
| 2,2 | 5 | 5 | 0 | 0 |
| 2,3 | 19 | 13 | 6 | 0 |
| 2,4 | 65 | 53 | 12 | 0 |
| 2,5 | 211 | 191 | 20 | 0 |
| 2,6 | 665 | 635 | 30 | 0 |
| 3,3 | 133 | 99 | 28 | 6 |
| 3,4 | 618 | 582 | 36 | 0 |
| 3,5 | 1725 | 1725 | 0 | 0 |
| 4,4 | 9581 | 9437 | 144 | 0 |

All 108,368 labeled incidence matrices in these part sizes were considered, and all 13,022 connected gamma=2 graphs obey the claimed bound; exactly the six labeled C6 graphs have st=3. This corroborates but is not the analytic proof.

This is a fixed-original-optimum tractability result, not a contradiction to the full bipartite hardness theorem, whose original gamma grows with the input and protection budget. Agent 42's fixed-two split theorem uses an essential clique degree mechanism, not present here. The bipartite fixed-g>=3 problem is not resolved by this manuscript. Independent mathematical review and scoped external priority remain pending.

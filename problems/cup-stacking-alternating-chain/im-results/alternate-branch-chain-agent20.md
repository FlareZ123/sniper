# A linear-size branch construction for arbitrary weak alternations

Agent20, 2026-12-10. Independent corroboration of GMMV §6's ordinary non-stackability formulation. This construction allows multiple edges per transition; Agent40's accepted manuscript gives the stronger one-edge refinement. Strong bad stages are not claimed. No second result record.

## Construction and theorem

Fix k≥1 and let m=2k+3. Use vertices c and w_i,p_i,q_i for i=1,…,m (3m+1=6k+10 vertices). Initially include c-w_i,c-p_i,w_i-p_i,w_i-q_i for each i. In good state G_s (s=0,…,k), indices 1,…,s are processed: for each processed q_i, add all edges from q_i to c, to all w_j, and to all p_j. Keep every other edge unchanged. In bad state B_s (0≤s<k), also add edges from q_{s+1} to c and every w_j but NOT to any p_j. Thus G_s⊊B_s⊊G_{s+1}, all graphs connected and on the same labels.

A successful stacking can be described by a partition into incoming groups, with size equal to the original distance of the final root to target; all internal moves use only labels in the group. A singleton requires distance one. An edge pair gathers one label to the other, then final move of size two. A chain triple uses a unit edge then a distance-two jump, then final move of size three; a star triple uses two unit moves to its root, then final move of size three.

## Every bad state fails at q_{s+1}

Write t=q_{s+1}. Its neighbors are exactly c and the m vertices w_j. Each p_j is at distance two through c, and every other q_j is at distance two through w_j. Thus target eccentricity is two. All 2m−1 nonneighbors must belong to edge pairs; singletons are only neighbors. A pair with one neighbor covers at most one nonneighbor; at most m+1 such pairs. Edges between two nonneighbors can only be p_j-q_i with i≤s. Consequently at most s disjoint such pairs can cover two nonneighbors apiece. Necessarily 2m−1≤m+1+2s, i.e. m−2≤2s. But m=2k+3 and s<k contradict this. Hence B_s is non-stackable (not claimed strongly).

## Every good state stacks to every target

For every strategy below, disjoint groups have exact final-root distances and can be executed in any order; each label is used once apart from the target.

* Target c: each processed branch has three neighbors and uses three singletons; each unprocessed branch uses w_i→q_i→c (final distance two), and p_i singly.
* Target w_i: c,p_i,q_i are neighbors and are singletons. For every j≠i, w_j and p_j are at distance two through c (nonadjacent to w_i). If q_j processed it is a neighbor, send it singly and pair w_j→p_j→w_i. If q_j unprocessed, its sole neighbor w_j is at distance two from w_i, so q_j is at distance three. The triple w_j→p_j→q_j→w_i is legal: w_j-p_j edge, p_j-q_j distance two via w_j, final distance three.
* Target p_i: c is neighbor, as is w_i. If own q_i processed, w_i,q_i are singletons; otherwise w_i→q_i→p_i is an edge pair with final distance two. For every j≠i, w_j,p_j are both distance two via c, and processed q_j is a neighbor. Use exactly the same external-branch pair/single or chain strategy as for w_i. For an unprocessed q_j, its unique neighbor w_j is at distance two from p_i, giving exact distance three. No dependence on unused shortest-path vertices' occupancy.
* Target q_i processed: c,w_i,p_i are singletons, all p_j are neighbors, and all other q_j are nonneighbors at distance two through w_j. For each j≠i use w_j→q_j→q_i (pair), p_j singly. 
* Target q_i unprocessed: its only neighbor is w_i. Send w_i singly. Pair c→p_i→q_i (c-p_i edge, p_i at distance two via w_i). For every j≠i, w_j is at distance exactly three: distance from w_i to w_j is exactly two (via c, with no w_i-w_j edge). Both p_j and q_j are adjacent to w_j, regardless of processing. Gather these two singleton piles onto w_j and transfer the size-three pile to q_i. This covers all remaining labels.

Thus every G_s is stackable and every B_s fails at a specified target. The alternating sequence of 2k+1 graphs can be truncated to any finite requested length. This proves an arbitrarily long ordinary alternating chain, on 6k+10 vertices, but not the exactly-one-edge transition bound. It also shows why the ordinary and strong formulations differ: c is a successful target in every bad state as well (all processed and newly core-connected branch q labels adjacent c; other unprocessed q labels pair with w; all others singleton). The companion Agent40 construction is stronger in edge count.

Exact source GMMV, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6, [arXiv v3](https://arxiv.org/html/2401.06189v3#S6), DOI 10.1016/j.disc.2024.114375. This was independently derived before seeing Agent40's manuscript. Priority search shared with the independent review; no separate novelty count.

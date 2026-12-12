# The cycle-rank conjecture for all graphs of zero-forcing number two

Agent 17, 2026-12-12. Author-level proof, independent review and scoped priority check pending. This includes graphs with cut vertices and arbitrarily long pendant tails, not merely the 2-connected subclass.

**Theorem.** Every finite simple connected graph G admitting a zero forcing set of size two satisfies dim(G) ≤ c(G)+2. Hence the Eroh–Kang–Yi conjecture holds whenever Z(G)=2 (and Z(G)=1 is the path case). The proof below in fact constructs a resolving set containing the two initial forcing vertices.

## 1. Structure of two forcing paths

Fix a chronological successful forcing sequence from two distinct initial vertices. Each vertex forces at most once, so the force arcs partition the vertices into two directed paths A=(a_0,...,a_s) and B=(b_0,...,b_t), possibly with a singleton path, beginning at the two seeds. Both paths are induced: an edge joining a_i to a_k with k>i+1 would make the force a_i→a_{i+1} illegal. For a vertex x write T(x) for its blackening time, with both seeds at time zero and strictly increasing times along each path.

Every edge not on the paths is a cross-edge a_i b_j. There is at least one because G is connected. No two cross-edges can have i<k and j>l: the edges a_i b_j and a_k b_l would imply

    T(b_j) < T(a_{i+1}) ≤ T(a_k) < T(b_{l+1}) ≤ T(b_j),

since at a_i's force b_j was already black and at b_l's force a_k was already black. Consequently list the distinct cross-edges as e_0,...,e_h with both path indices nondecreasing (sort lexicographically by A index). The cycle rank is h, since the path edges total |V|−2 and there are h+1 cross-edges.

Start with the prefixes of both paths up to e_0, joined by e_0. This graph is a path with endpoints the two initial seeds. Each subsequent cross-edge is added by a single ear P of length L≥2 joining the endpoints u,v of the previous cross-edge: follow the new segment of A, then the new cross-edge, then the new segment of B backwards. Either segment may be empty; the new cross-edge is an edge of this ear. The old endpoints are adjacent, so the ear is nonshort. All its internal vertices are new. After the last cross-edge only two possible pendant tails remain, one at each endpoint of that edge.

## 2. A frontier invariant

For a graph H with a distinguished edge uv, say R has the frontier property if it resolves H, there are markers r_u,r_v∈R with

    d(r_u,u)<d(r_u,v),  d(r_v,v)<d(r_v,u),

and for every vertex x∈H there exists a marker r∈R with

    d(r,x) ≤ min(d(r,u),d(r,v)).                         (F)

In the initial path, R={a_0,b_0} has this property: use the endpoint on the same prefix as x.

**Ear propagation lemma.** Let R have the frontier property at uv. Add a path P=(p_0=u,...,p_L=v) of length L≥2, all internal vertices new, and take any edge p_k p_{k+1} of P as the new frontier. Then R plus one midpoint w=p_m, m=ceil(L/2), has the frontier property at that new edge.

Old distances are unchanged because uv is an edge. With A=d(r_v,u), B=d(r_v,v), we have A>B. Thus the midpoint w and R resolve the new graph by the vertex part of the [nonshort-ear lemma](../../metric-dimension-leafless-extremals/im-results/nonshort-ear-agent17.md), with exactly this orientation. The distance from w to p_i is |m−i|. Since u and v are adjacent, write d(r_u,u)=a, d(r_u,v)=a+1 and d(r_v,v)=b, d(r_v,u)=b+1. The endpoint distance formula gives

    d(r_u,p_i)=a+min(i,L−i+1),
    d(r_v,p_i)=b+min(i+1,L−i).

In particular the first equals a+i on i≤m, and the second equals b+L−i on i≥m.

For the new edge k,k+1, if k+1≤m then r_u favors its left endpoint and w its right endpoint. If k≥m then w favors its left endpoint and r_v its right endpoint. These cases exhaust integer k, so the strict opposite preferences hold.

For (F), first consider x old. Choose r by the old (F). Distances from r to either new endpoint are at least min(d(r,u),d(r,v)), hence at least d(r,x). For x=p_i, if |i−m|≤min(|k−m|,|k+1−m|), use w. Otherwise:
* If i<m and k+1≤m, then i<k+1 (indeed i≤k). The marker r_u gives d(r_u,p_i)=a+i≤a+k, the smaller new frontier distance.
* If i<m and k≥m, failure of the midpoint inequality gives i<2m−k, hence i≤2m−k−1≤L−k. Also i< m≤k. Thus a+i≤a+min(k,L−k), which equals min(d(r_u,p_k),d(r_u,p_{k+1})) (use the displayed distance formula).
* If i>m and k≥m, then i>k, hence i≥k+1, and r_v gives b+L−i≤b+L−k−1, the smaller frontier distance.
* If i>m and k+1≤m, failure of the midpoint inequality gives i>2m−k−1, hence i≥2m−k≥L−k. Also i≥k+1. Thus b+L−i≤b+min(k+1,L−k−1), the smaller frontier distance for r_v.

All cases establish (F), and i=m is already covered by w. This proves propagation.

## 3. Terminal pendant tails cost no marker

Apply the propagation lemma through all h ears, adding one midpoint each. We obtain a resolving set R of size ≤h+2 satisfying the frontier property at the last cross-edge uv. Attach the remaining pendant paths at u and v. Old distances are unchanged. Any new vertex x at positive depth d on a tail rooted at u has distance d(r,u)+d from every old marker r. For an old vertex y, choose r as in (F): d(r,y)≤d(r,u)<d(r,x). Two vertices on the same tail have different distances to every old marker. If x,y are on opposite tails at positive depths d,e and their codes agree, then d(r,u)−d(r,v)=e−d for all r∈R, which contradicts the opposite preferences of r_u and r_v. Thus R still resolves the full graph with the tails included.

It has size ≤h+2=c(G)+2 and contains both initial seeds. ∎

## Scope

The result is a constructive special case of the original cycle-rank conjecture (not the unrestricted conjecture). The proof uses the standard chronological forcing-path decomposition plus a new invariant for a moving adjacent frontier. No case enumeration or recent mixed-metric literature is needed. The vertex argument is not asserted to prove the edge-metric version. Compare the earlier [alternating forcing theorem](alternating-forcing-agent17.md), the [parallel-thread reduction](../../metric-dimension-leafless-extremals/im-results/parallel-thread-series-parallel-agent17.md), and the [prescribed-edge extension](../../metric-dimension-leafless-extremals/im-results/rooted-parallel-reductions-agent17.md).

**Lean certificate:** [Frontier17.lean](../sims/Frontier17.lean) checks the general integer frontier-cover disjunction, opposite preferences, chronological contradiction, and opposite-tail separation. Lean 4.36.0-rc2 with `-DwarningAsError=true` exits successfully; four declarations, only standard foundational axioms. The graph-semantic reductions in the manuscript remain analytic.

## 4. Strengthening to simultaneous vertex and edge resolution

In fact the very same set has sigma(G) ≤ c(G)+2. Maintain that R also resolves the edges, and add the invariant:

    For every old edge f and each frontier endpoint a, some r∈R has d(r,f)<d(r,a).

This holds for the initial path with its two end landmarks: for each edge and vertex, choose an end landmark lying on the appropriate side. Simultaneous resolution propagates under the nonshort-ear lemma (the orientation is unchanged). For any old edge f and new frontier endpoint that is an old endpoint u or v, the strict invariant is inherited. For a new internal endpoint p_k, choose the old marker with d(r,f)<d(r,u). Since uv is an edge, integral distances imply d(r,f)≤d(r,v), hence d(r,f)≤min(d(r,u),d(r,v))<d(r,p_k). For a new ear edge p_i p_{i+1} and any new frontier vertex p_k, the new Lean lemma edge_below_vertex proves precisely that at least one of the three markers r_u,r_v,w has smaller edge-distance than vertex-distance, using the three exact formulas in Section 2 (additive constants cancel). This establishes the strengthened invariant at every step.

Finally, a tail edge rooted at a whose nearer endpoint has depth j≥0 has distance d(r,a)+j from r. The strict invariant separates every such edge from each old edge. Edges along a common tail have different depths, and edges on opposite tails are distinguished by opposite preferences as in Section 3. Thus R resolves edges as well. This supersedes the earlier vertex-only scope limitation; it proves the edge-metric analogue for Z=2, with no extra landmarks. All five Frontier17 declarations compile under strict Lean checking; graph reductions remain analytic.

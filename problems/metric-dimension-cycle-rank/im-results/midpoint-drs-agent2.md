# Midpoint-grid certification and strict-root peak landmarks

**Status, 2026-12-15:** two author-level theorems. The first is an exact all-length reduction, the second is a constructive prescribed-gate result in a continuous metric graph with a strict shortest-path root. They are partial advances toward Q4, not a resolution of the original conjecture. External priority and independent review remain pending. The graph proof is prose; 9 strict Lean lemmas certify the integer residue mechanism.

## 1. One doubling certifies the entire metric graph

Let K be a finite connected simple graph with unit edge lengths, and let S be a nonempty subset of its original vertices. Write K^(L) for the graph replacing every edge by a path of L unit edges, L a positive integer. The geometric realization |K| is the union of closed unit intervals glued at the original vertices, with shortest-path metric.

**Theorem A.** The following are equivalent:
1. S doubly resolves every pair of distinct points of |K| (real points, not only vertices).
2. S is a DRS in K^(2).
3. S is a DRS in K^(L) for at least one even L>=2.
4. S is a DRS in every K^(L), including odd lengths and L=1.

In particular it is sufficient to check the normalized vertex/edge distance-to-S codes on the original K. For a vertex use d_K(u,s), and for an edge uv use min(d_K(u,s),d_K(v,s)). All these vectors must be distinct modulo addition of a common scalar. Ordinary mixed metric resolution is not sufficient; the quotient by common offsets matters. For the edge midpoint the extra 1/2 is a common offset.

**Odd-length theorem.** For any odd L>=3, S is a DRS of K^(L) if and only if S is a DRS of K itself and, for each vertex u, the sets
    C(u,v)={s in S : d_K(v,s)<d_K(u,s)},   v adjacent to u,
are nonempty proper subsets of S and pairwise distinct as v ranges over the neighbors of u. Thus K^(3) decides the whole odd family. At L=1 only the first condition is required.

### Proof of both statements

Fix a reference mark s0 in S and use normalized coordinates Z_s(x)=d(x,s)-d(x,s0). They are equal for x,y exactly when the pair is not doubly resolved. A point on the directed half-edge from u toward v at real coordinate 0<=t<=1/2 has
    d(x,s)=min(d(u,s)+t,d(v,s)+1-t)=d(u,s)+eps_s*t,
where eps_s=-1 if s in C(u,v), otherwise +1. Indeed adjacent unit-edge distances to s differ by -1,0,or +1. Consequently
    Z(x)=A(u)+sigma*2t*1_J,
where A(u) is the integral vertex code Z(u), J is the set of indices s with eps_s!=eps_s0, and sigma is one sign (positive if eps_s0=-1, negative otherwise). This representation holds on each half-edge including endpoints.

If J is empty, the entire half-edge is constant and its original vertex and midpoint already collide. Otherwise every strict interior half-edge point has nonintegral entries exactly at indices J, while every original vertex and every midpoint has integral code.

Now suppose the half-grid codes (all vertices and midpoints) are pairwise distinct. A collision of distinct points cannot involve exactly one strict interior half-edge point by the integrality observation, or a zero-slope half-edge. If both are strict interior half-edge points, with codes A+sigma*2t*1_J and B+tau*2s*1_H, their nonintegral support forces J=H!=empty.

If sigma=tau, the fractional parts on a nonzero coordinate force t=s since 0<2t,2s<1. Then A=B at every index. If the two original vertices differ they collide on the half grid. If they coincide, distinct geometric points at the same t must be on different edges out of that vertex. Their identical directions give identical codes at the distinct edge midpoints. Both are impossible.

If sigma=-tau, the fractional parts instead force 2t+2s=1. The equality is exactly
    A = B+tau*1_J.
Thus the first original vertex has the code of the second half-edge's midpoint. These are distinct geometric points and collide on the half grid, again impossible. This excludes every collision. Conversely any half-grid collision is a geometric collision and persists in every even subdivision. Scaling the length metric by L does not change equal-code comparisons, and even L contains the half-grid. This proves Theorem A.

For odd L>=3, there are no midpoint vertices, and every non-original point has 0<t<1/2 on its directed half-edge with Lt a positive integer. In the zero-slope case the point at t=1/L collides with its original vertex. If branch codes agree, those original vertices collide. If two directed edges out of the same original vertex have the same strict-closer subset, their two points at t=1/L collide. This proves necessity. For sufficiency nonempty proper C is equivalent to J!=empty. A collision cannot mix an original vertex with a strict interior half-edge point, and the same-sign case reduces to identical original vertices, identical direction and identical t. The full direction sigma*1_J determines C, so the two edges then coincide and the two points are the same. The opposite-sign case requires 2(Lt+Ls)=L, impossible for odd L. This proves the odd theorem.

### Rational grid consequence

On a graph with positive rational edge lengths and a fixed finite set of rational-position landmarks (possibly interior), take any common grid fine enough to put every junction and landmark at a vertex. The graph is a uniform grid realization of an unweighted refinement. Theorem A applies to this refinement: **one doubling of that chosen grid decides geometric double resolution**, and any successful set transfers to every integer stretch of that refinement. This does not say that an arbitrary resolving set of the original graph transfers; it must pass the mixed half-grid check. In particular a half-edge landmark in a uniform subdivision of a kernel can be certified by the 4-subdivision of that kernel and then transferred to every even uniform length, because the 2-subdivision is the base refinement.

This replaces infinitely many uniform-length checks by exact finite mixed-code checks. It is related to, but different from, ordinary mixed metric dimension (Ghalavand--Klavzar--Tavakoli--Yero, arXiv:2206.04983; published DOI 10.2989/16073606.2023.2169206). The ordinary mixed resolving notion compares distance vectors without quotienting by offsets. The 2026 Chen--Ma result arXiv:2607.27573 on the mixed metric dimension bound 2c is also a different statement. Neither source is relied on for the proof, and a complete priority search for the double-resolution reduction has not been completed.

## 2. Continuous prescribed-gate theorem with a strict shortest-path root

Let K be a finite simple 2-connected graph, each edge a positive **real** length, and let r be an original vertex. Suppose there is a unique shortest path from r to every original vertex. Equivalently a shortest-path spanning tree T has |h(u)-h(v)|<L_e on every cotree edge e=uv of length L_e, where h(x)=d(r,x). Let b be any other point of the geometric realization (may be interior). For every cotree edge put a peak at its balanced position
    t_e=(L_e+h(v)-h(u))/2  from u.
By strictness this is an interior point. Let P be the set of these c(K) distinct peaks.

**Theorem B.** The points {r,b} union P doubly resolve the entire metric graph if b is not a peak. If b is a peak, include one arbitrary further point b' different from r and all peaks; {r,b,b'} union P then doubly resolves it. In either case the set contains the prescribed gates and at most c(K)+2 points.

This extends the binary-terminal-merge argument to real positions, with no quantization or generic perturbation. It gives the vertex-only prescribed-pair budget whenever the peak positions are actual allowed vertices. For a positive integral weighting the balanced points are half-integral, so the budget holds on a sufficiently refined even subdivision; the doubling test also certifies the whole realization. When the literal graph has unique rising predecessors except degree-two terminal sinks, including half-integral peaks lying in horizontal edges, the earlier [binary terminal theorem](terminal-merge-boundary-agent2.md) supplies the direct vertex-endpoint construction. The strict-root hypothesis is essential to this particular proof: a cotree edge with equality of heights can balance at an original branching/merging vertex, not an interior terminal sink.

### Proof

If b is a peak replace the role of the extra nonpeak gate by b'; hence assume the distinguished nonroot mark g is not a peak. Our marks are r, g and P (and the prescribed b is among them).

Cut each cotree edge at its peak, making two copies of that point. The result is a finite metric tree U: it is the shortest-path spanning tree T with two positive half-edges attached for each cotree edge. Every leaf other than a possible root is a copy of a peak, because the original graph has minimum degree at least two. Along each edge of U the height is strictly increasing with distance from r. Identifying the two copies of each peak reconstructs the original metric graph. Every nonpeak point has one copy in U, and a peak is reached at tight height difference from a nonpeak x exactly when one of its copies is a descendant of x in U. To see the converse, a path attaining d(x,p)=h(p)-h(x) is rising throughout (use the root triangle inequality at every intermediate point); it cannot pass a peak, whose outgoing directions both decrease height. Hence it follows the rooted tree until a terminal copy. The same argument applies to a nonpeak target.

Every point x has a supporting mark p in P with d(x,p)+h(x)=h(p): for a nonpeak, follow a descendant path to a leaf in U; for a peak, use itself. If x,y have equal distance differences to all marks relative to r, support at x plus the lower bound d(y,p)+h(y)>=h(p) implies h(x)<=h(y); swap roles for equality. Then their ordinary distances to all marks agree.

Suppose x,y are distinct points with these equal codes. Neither is marked, and their heights are equal and positive. The rooted descendant subtrees U_x,U_y are disjoint. They have exactly the same set of peak labels because a tight peak for one is tight for the other. Each shared label occurs exactly once in each subtree: there are only two copies total. The nonpeak mark g belongs to neither subtree, since a tight path to g from both distinct equal-height origins would violate unique root paths to nonpeak points. Let R be the image of their union after identifying peaks. All its peaks are shared and both of their incident sides belong to R. Thus the only possible boundary points of R are x and y, and the only marks inside R are shared peaks.

Move x,y rootward in U by the same small positive length delta, stopping at the first event among reaching a preceding tree vertex (or root), reaching g, or meeting each other. On the two open arcs traversed there is no branch and no mark; refine U at g if necessary. For a mark s outside R, any shortest path from s to x must enter R at x, not y: entry at y would give d(s,x)>d(s,y), since x!=y and lengths are positive. As s is not inside the traversed arc, the path must pass the new point x_delta on the incoming unbranched arc. Thus d(s,x_delta)=d(s,x)-delta; analogously d(s,y_delta)=d(s,y)-delta. This applies also at the stopping endpoint, even if a branch or g lies there. For each peak inside R, its tight rising paths from x,y extend backward along these arcs, so both new distances increase by delta exactly (the root height lower bound proves equality). Consequently the new points have equal ordinary codes and equal heights.

If they are distinct, they are another collision; they cannot be marked. At least one of them has moved to a preceding tree vertex. Repeat, using the new descendant regions. The process must encounter a common ancestor in finitely many steps: each positive step crosses at least one new vertex of the fixed finite tree, and rootward paths are finite. If it encounters g with distinct points, equality is already impossible. At the first meeting point a, the old region enlarged by the last two incoming arcs has only one boundary point a (all peak copies shared; every intermediate branch was a stopping event). It contains a nonempty open part and excludes r if a!=r. Removing a disconnects the metric graph, impossible in a 2-connected graph (interior removal also preserves connectivity, since there are no bridges). If a=r, connectivity after removal of r forces the enlarged region to contain every other point. But g was outside the region and neither traversed arc contains g, since an earlier encounter would have stopped the process. This contradicts g!=r. These exhaust all cases. QED.

The construction uses exactly the c interior peaks and two distinct nonpeak marks including r; if b is itself a peak it costs no additional peak and can be preserved while choosing g arbitrarily.

### Limits

A universal quarter-biased cotree construction for geometric graphs is false. For the unit 4-cycle 0-1-2-3-0, r=0, b=3, take the BFS tree omitting 23. Its balanced position on 23 is vertex 2. Perturb toward 3 by 1/4 (as the earlier fractional original-vertex proof does). The marks {0,3,q} then leave a flat normalized segment next to 0 on 01: for sufficiently small t>0, all three mark distances increase by t. Original vertices are still resolved but real edge points are not. Thus the exact peak rather than a perturbed one matters here, and the fractional original-vertex proof cannot simply be stretched to solve the vertex problem in all subdivisions. General rooted ties and nonterminal merges remain unresolved.

## 3. Reproducibility

[Exact Python replay](../sims/midpoint_drs2.py), blob 61164e11ac7c8b90e721a1145691486d4a2c2247, NetworkX 3.6.1, seed 20261215. All connected atlas graphs through seven vertices and every nonempty subset of marks: 116,146 cases, 7,862 even/continuum successes, 7,883 odd successes (21 odd-only). Verified exact two-exit formulas for scales 2 through 9 and actual expanded-graph BFS on 1,153 sampled cases. The weighted strict-root branch accepted 169 graphs from 1,000 seeded attempts, checked 507 gate placements (including peak gates) and 261,651 actual doubled-grid BFS codes. Theorem A gives exact all-real certification of those rational examples; the general real theorem B is proved separately by continuous propagation.

[Lean replay](../sims/MidpointDRS2.lean), blob d8ce2c673d431858fd9f6fb81442aa5788070647, 9 strict declarations, only propext and Quot.sound. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. It certifies the half-exit formula, modular support/sign/time implications, opposite-to-endpoint transfer and odd obstruction for arbitrary integer scale, not a full real-metric graph instantiation or the tree-topology proof. Push-triggered CI commit 95d8a36e9c967fb968f55b383b3ea618da994690 on ci/agent2. No new complete-original count.

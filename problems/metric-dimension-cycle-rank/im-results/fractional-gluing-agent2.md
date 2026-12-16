# Fractional spanning-tree extension, including positive real weights

Agent 2, 2026-12-14. Author-level theorem, extending [quarter-cut fractional DRS](bfs-endpoint-agent2.md). This is a complete **fractional-landmark analogue** of the spanning-tree question (Bousquet et al., arXiv:2111.07845, Q4), NOT the original vertex-only conjecture. External priority and nonauthor review pending.

## Statement

Let G be a finite connected simple graph with strictly positive edge lengths, and regard each edge as a closed interval of its stated length, giving the shortest-path metric on the geometric realization. The objects to be resolved are still only the original vertices. Let T be any spanning tree, with inherited edge lengths, and S a set of original vertices resolving T. There exist at most c(G)=|E|-|V|+1 additional edge-interior landmarks such that S together with these landmarks resolves all original vertices of G. In fact for integral edge lengths the additional landmarks can all be at quarter-integral positions from their edge endpoints.

More strongly, given just one original root r, c(G) additional interior points suffice to distinguish every original vertex pair whose block-chain crosses a cyclic block. All that remains to resolve is pairs connected by a bridge-only path, and their distance differences to every original vertex landmark are identical in G and in any spanning tree.

## 1. Weighted local fractional theorem

Let B be connected with minimum degree at least two; put h(v)=d(r,v), r any original root. A shortest-path tree T_r exists: for each nonroot choose a preceding edge on a shortest path from r. Heights strictly decrease along predecessor edges, so choices give a rooted spanning tree.

For every edge e=uv not in T_r, of length L, choose its coordinate t0=(L+h(v)-h(u))/2 measured from u. The triangle inequality gives 0<=t0<=L. This is the unique balanced point at which the two routes from r via u and via v have equal length. Choose q_e at t=t0+epsilon or t0-epsilon, toward the interior of e, where epsilon>0 is small. Then d(r,q_e)=d(r,t0)-epsilon. For an interior balanced point either direction is allowed.

We can take a common sufficiently small epsilon: require that it stays inside every edge, is smaller than every positive difference between vertex heights, and that 2epsilon is smaller than every strictly positive slack d(x,w)+h(x)-h(w) for original vertices x,w. Ignore empty sets of positive gaps. In addition avoid the finitely many epsilon for which any edge and any pair of original vertices x,y satisfy d(x,u)+t=d(y,v)+L-t. All these conditions are possible because the graph is finite and each excluded equality fixes at most one epsilon for each edge/direction/vertex pair.

For integer edge lengths no such generic search is needed: all t0 are half-integers; choose epsilon=1/4 (toward the interior). All positive gaps above are at least 1, all nonzero distances between t0 and edge endpoints are at least 1/2, and the cross-exit equality would require 2t integral, which it is not.

**Claim:** the root r and the c(B) points q_e doubly resolve all original vertices.

For any vertex x choose a descendant leaf w in T_r. Since degree(w)>=2, w is incident to a nontree edge e. The walk from r through x to w and thence directly along e to its balanced point t0 has length d(r,t0), hence is geodesic. The triangle inequality then yields

    d(x,q_e)+h(x) <= d(r,q_e)+2epsilon.                 (1)

Suppose x,y have constant distance difference to the root and all q_e. If h(x)>h(y), apply (1) at x and the lower bound d(y,q_e)+h(y)>=d(r,q_e). The common offset is h(x)-h(y), so 2(h(x)-h(y))<=2epsilon, a contradiction. Swap x,y for the opposite inequality. Hence h(x)=h(y)=H and their distances to all marks agree.

Choose a supporting q_e for x. Because cross-exit equality was excluded, equal distances of x,y to q_e imply both routes enter e at the same endpoint w, with d(x,w)=d(y,w). If the final segment length is ell, then d(x,q_e)=d(x,w)+ell and d(r,q_e)<=h(w)+ell. By (1) and the slack-gap choice, d(x,w)+H=h(w), and likewise for y. Thus x,y have a common tight descendant, where tight means d(x,w)+H=h(w).

Assume x!=y and choose such a common tight descendant z minimizing h(z). It differs from x,y, since equal heights and positive distances preclude one from being a tight descendant of the other. On shortest x-z and y-z paths every intermediate vertex is a tight descendant of its respective start, and each edge increases height by its positive length (otherwise the full path from r would not be geodesic). Their immediate predecessors p_x,p_y are distinct, since a common one would contradict minimality. At least one edge p_x z or p_y z is not in T_r. Say e=p_x z of length L. Its balanced point is z because h(z)=h(p_x)+L, so q_e is epsilon from z toward p_x.

Now d(x,p_x)=h(p_x)-H, while d(y,p_x)>h(p_x)-H by minimality and the triangle inequality. Both d(x,z) and d(y,z) equal h(z)-H. Therefore

    d(x,q_e)=h(z)-H-epsilon,
    d(y,q_e)=min(d(y,p_x)+L-epsilon, h(z)-H+epsilon)
             > h(z)-H-epsilon.

Contradiction. This proves the claim without any degree, parity, or 2-connectivity assumption beyond minimum degree two.

## 2. Global gluing without a weak-block exception

For any cyclic block B, project r onto B: r itself if inside B, otherwise its unique gate a through which every path from r to B enters. (The block-cut tree gives uniqueness.) Apply the local claim at a and add the c(B) marks inside B. Sum over cyclic blocks: exactly c(G) marks. Blocks are isometric for the weighted metric, since any route leaving a block must return through the same vertex; a positive-length excursion cannot shorten it.

Consider a pair x,y whose block-chain crosses a cyclic block B, with distinct entry/exit vertices p,q in B, taking p=x or q=y if appropriate. Put A=d(x,p), C=d(q,y), D=d_B(p,q)>0, and K=C-A. For every new mark z inside B, equal distances from x,y would imply d_B(z,p)-d_B(z,q)=K, so |K|<=D. The root r projects at a. If r is neither in the x-side attachment at p nor the y-side attachment at q, the same equality follows by distance additivity. If r lies in the x-side attachment, then a=p; d(r,x)<=d(r,p)+A and d(r,y)=d(r,p)+D+C. Equality gives K<=-D, so K=-D=d_B(a,p)-d_B(a,q). Similarly if r lies in the y-side attachment then K=D. These exhaust all root locations, also when r lies inside B. Hence an equal global code for x,y would give a constant distance difference K at the projected root and every added mark in B, contradicting the local double resolution.

Thus the root and new marks distinguish every pair crossing a cyclic block, regardless of attached trees or whether S resolves them.

## 3. Spanning-tree application

For an original pair x,y connected by a bridge-only path P, every original landmark s has the same distance difference to x,y in G and T. Indeed all edges of P are in every spanning tree; removing its edges partitions G into components each incident to exactly one path vertex v, and the component of s determines v. The corresponding T paths to x,y run through the same v, as do the G paths. In either metric the difference is the difference of the two inherited path lengths from v to x and y. This also covers s lying on P.

Choose r in S unless G consists of a single vertex (trivial). Construct the c(G) fractional marks in Section 2. Pairs crossing a cyclic block are resolved by these marks and r; bridge-only pairs are resolved by S since it resolves T. Hence S is preserved and the desired bound follows.

This gives a polynomial-time construction for integer-weighted graphs using one shortest-path tree per cyclic block. For rational edge weights, rescale to integers; the marks are then rational points with polynomial binary description. For general real weights the existence proof above uses a sufficiently small generic epsilon. Neither this theorem nor its proof asserts that those fractional marks can be replaced by vertices without additional cost. In particular subdivisions change the objects being resolved, so simply subdividing at the new landmarks is not a reduction to original Q4.

The cycle-rank cost is sharp even for fixed-set fractional extension. Take c disjoint unit four-cycles with opposite portals a_i,b_i and other vertices x_i,y_i. Connect b_i to a_{i+1} by a bridge for 1<=i<c. In the spanning tree T retain a_i-x_i-b_i-y_i and all bridges. The spine from a_1 to b_c contains every vertex except one pendant y_i at each b_i, so S={a_1,b_c} resolves T: distances to the two endpoints recover the attachment position along the spine and the depth (zero or one). For each i, x_i and y_i have identical distances to every point outside the interior of their cycle, because their distances to both portals are 1. They also agree at S. Thus at least one added landmark in each cycle is necessary, for a total of at least c(G)=c, even allowing interior points. The rooted local double-resolution bound c+1 is likewise sharp in the bouquet of c unit four-cycles sharing root r: the neighbors of r in any unmarked cycle remain equal to every external point.

## Evidence

[Exact regression](../sims/fractional_gluing_agent2.py), NetworkX 3.6.1, seed 202612142315. 6,781 root cases on all connected atlas graphs through seven vertices; 128,506 pairs crossing cyclic blocks checked. Also 5,000 connected random integer-weight graphs (3-29 vertices, lengths 1-20), 713,111 such pairs checked. Every code used exact integer distances scaled by four. This is regression evidence for the proof, not a proof by testing. The scalar quarter-gap calculations have already been formalized in [FractionCore2.lean](../sims/FractionCore2.lean); the weighted genericity, block projection and spanning-tree argument are prose. No increment to the verified original-problem count.

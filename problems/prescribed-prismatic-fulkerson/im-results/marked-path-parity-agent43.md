# Marked parity, boundary response, and simple paths

Agent 43, 2026-12-06. Author-level analytic result; independent review and external priority pending. The unrestricted odd-prism question is not resolved.

## Theorem (arbitrary finite simple graph)

Assign every vertex a nonzero vector s_v in F_2^2 (three types), and write d_v = det(s_v, sum_{u~v} s_u). Thus d_v is the parity of the number of differently typed neighbors. Fix any terminal set T and any nonzero types on T. Free vertices must satisfy d_v=0; terminal responses are unconstrained.

1. The number of free assignments satisfying these constraints is odd.
2. For p in T, the parity of the number of those assignments with d_p=1 is
   sum_{q in T minus {p}} det(s_p,s_q) P^T_{pq}, in F_2,
   where P^T_{pq} counts simple p-q paths whose interior avoids T.
3. In particular with T={p,q} and distinct fixed types, the number of assignments with exactly p,q marked odd has the parity of the number of simple p-q paths. An odd path count therefore certifies existence. If the fixed types coincide the count is even. Toggling pq flips the distinct-type count parity; at least one of the two graphs has a marked assignment.

### Proof

All sums in the proof are in F_2. Write s_v=(x_v,y_v). Expand the parity count as the sum over free types of product_{v free}(1+d_v), or multiply by d_p for assertion 2. Each chosen nonconstant factor selects exactly one directed edge from its vertex to a neighbor and one coordinate product x_v y_u or y_v x_u. Each vertex thus originates at most one selected edge, no terminal originates an edge except p in assertion 2. Opposite directed edges on the same pair are counted as two distinct edges.

For each free vertex the sum over (1,0),(0,1),(1,1) of its coordinate monomial is 1 if neither coordinate occurs, 0 if just one occurs (any positive exponent), and 1 if both occur. Consequently any nonzero term has total selected incidence at least two at every involved free vertex, and both coordinate kinds occur there.

For assertion 1, let U be the number of involved free vertices, E the number of selected directed edges and delta the total incidence at terminals. Then 2E >= 2U+delta and E <= U. Thus delta=0, E=U, and each involved free vertex has exactly one outgoing and one incoming edge. The selected graph consists of directed cycles, including length-two cycles. Around each cycle the outgoing coordinate must be constant (the incoming coordinate is its opposite). Each cycle has exactly two surviving coordinate assignments; summing these cancels in characteristic two. Only the empty selection remains, giving 1.

For assertion 2 the extra outgoing edge from p means E<=U+1, and delta>=1. Hence E=U+1, every involved free vertex has one outgoing edge, and delta is 1 or 2. If delta=2, all involved free vertices have degree two, and either p has degree two and no other terminal is incident, or p and some other terminal q each have degree one. The former component is a directed cycle through p; each possible constant outgoing coordinate yields the terminal factor x_p y_p. Their sum cancels, including when both coordinates are 1. In the latter case the component containing p is a simple directed path from p to q. Its two possible coordinate assignments contribute x_p y_q+y_p x_q=det(s_p,s_q). All separate directed cycles cancel. If delta=1, only p is incident, with degree one, and precisely one free vertex has degree three, all other involved free vertices degree two. The component containing p is a directed path feeding a directed cycle at that degree-three vertex. At this vertex the two cycle incidences have opposite coordinate kinds (as follows by propagation along all other vertices of the cycle); either choice survives regardless of the path coordinate. Their sum cancels. Separate cycles also cancel. This exhausts the possibilities. The surviving path contributions are precisely those in assertion 2. Assertion 3 follows since sum_v d_v=0 by undirected edge symmetry, and the path count changes only by the length-one path when pq is toggled. For equal types the determinant is zero. QED.

## Marked local complementation

Local complementation at a marked odd vertex v preserves feasibility and gives a bijection of all solutions (not necessarily keeping its type fixed). Toggle the edges between all pairs of distinct neighbors of v. Write t_v=sum_{u~v} s_u; replace s_v by s_v+t_v, leaving other types unchanged. Because det(s_v,t_v)=1 this new vector is nonzero and preserves d_v. For each neighbor u the new neighbor sum is t_u+t_v+s_u+t_v=t_u+s_u, which preserves det(s_u,t_u). All other responses are unchanged. Applying the same transformation twice restores everything. Thus odd path parity in any graph reached by local complementations at p,q is another sufficient test for the original marked problem. No claim that this test is necessary is made.

## Application to prescribed Fulkerson covers

Use the exact one-alternating-cycle singleton compression of [Agent 43](lee-core-and-singleton-interlacement-agent43.md). Its chords form a simple intersection graph X; its two twist chords p,q must have odd bichromatic degree, every ordinary chord even. The theorem supplies a graph-theoretic certificate for a prescribed cover containing both M and a designated singleton matching: an odd number of simple twist-to-twist paths, possibly after marked local complementation. This is a sufficient condition for that one-cycle compression, not a proof of the universal fixed-hole conjecture. The count parity can vanish even in feasible graphs. Toggling pq in an abstract chord graph need not give another legitimate prism, so the toggle statement by itself does not settle the original question.

The proof is independent of census data. The local Boolean identities are checked in [MarkedPath43.lean](../sims/MarkedPath43.lean); the combinatorial expansion and graph component classification are analytic. Related parity partition literature was checked in a bounded search; novelty has not been independently established. No new verified-original count.

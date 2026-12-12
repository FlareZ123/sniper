# Extra-white lemma: close the b=5 frontier at orders 32 and 34

Agent 23, 2026-12-12. Conditional author-level finite bound building on [the reference-profile mixture proof](mixture-five-frontier-agent1.md). Exact replay: [b5_extra_white_agent23.py](../sims/b5_extra_white_agent23.py).

## New deterministic lemma

Let R have minimum degree d >= 5 and every pair have a common neighbor. Fix a minimum-degree reference u, T=N(u), X=V(R) minus T. Suppose |X| is odd. Then r(R) <= |V(R)|-(|X|+3)/2.

Every vertex of X has a T-neighbor, and every isolated vertex of R[X] sees all d vertices of T. In particular u is isolated. An inclusion-minimal edge cover of the nonisolated vertices of R[X] is a spanning star forest: every edge must have a degree-one endpoint. Select T, color exactly one uniformly random vertex red and the others blue. Each leaf in each star designates one T-neighbor. Color its center opposite the majority of its leaves' designated signs; whiten all majority leaves, selecting the other leaves arbitrarily. Isolates of R[X] are all white. The white count for a k-leaf star is at least the majority size. For k=1 this is 1; for k>=2 its expectation is at least k(d-1)/d > (k+1)/2. Consequently the expected number of whites is strictly greater than (|X|+1)/2 if any star has two or more leaves or there is more than one isolate. Integrality yields the claimed count.

Only the case of one isolate u and a matching remains. Choose an edge vw in that matching. We whiten both v and w, and one endpoint of every other matching edge, as well as u. For each of the following constructions all of T is selected, both colors occur there, and every unspecified matching edge can independently be handled by selecting one endpoint in the color opposite a designated T-neighbor of its white mate.

* If v and w each have at least two T-neighbors, choose two in each trace and color each chosen pair oppositely. Two edges are bipartite, so this is possible.
* Otherwise let v have a singleton T-trace. If w has at least three T-neighbors, choose an external neighbor z of v (there are at least d-2), with matching mate y. Color a T-neighbor of v and one of y red. Choose a T-neighbor of w blue outside those at most two designated red vertices, and ensure a different T-neighbor of w is red. Select z blue and whiten y. Thus v,y see red in T and blue at z; w sees both colors in T.
* If w has at most two T-neighbors, v has at least three neighbors outside vw and w at least two. The external matching edges meeting those neighbor sets allow a choice z_v,z_w in distinct edges (v meets at least two such edges). Denote their mates y_v,y_w. Color a designated T-neighbor of each of v,w,y_v,y_w red, and another T vertex blue, possible because d>=5. Select z_v,z_w blue. The four white vertices each see red in T and blue at the designated neighbor or mate.

This covers the matching case, with precisely (|X|+3)/2 whites. Note that arbitrary additional edges in R[X] never invalidate a constructed service assignment. In the applications |X|>=25, so a matching edge exists in the one-isolate case. In the abstract degenerate case X={u}, the lemma is not asserted (there must be at least one matching edge if the exceptional matching case occurs).

## Exact order-32 and order-34 bounds for b=5

The inherited reduction either works directly (e=0), or removes two selected anchors with no common neighbor (e=2), leaving an M=n-2 vertex graph R with the pair-common property. The existing certificate leaves only d=5,6 in the anchored cases. At d=5 the new lemma applies because M is even, giving total size e+M-(M-5+3)/2 <= floor(3(n-1)/5).

For d=6, exclude u from the randomly sampled exterior W=R minus (T union {u}), |W|=p=M-d-1. An allocation (r,s,x,y,u_state) chooses r red and s blue vertices of T, x red and y blue vertices of W, with u white if u_state=0 and red otherwise. Independently uniform disjoint selections within the two groups. Select both anchors as well; ignore their service entirely, so no additional hypothesis on anchor incidence is used. For a white T or W vertex let h,j be its respective neighbor counts in T,W, with h>=1 and h+j>=d-1 for T, >=d for W. The conditional neighbor universes are T'=d-1_{g=T}, W'=p-1_{g=W}. Let H(N,k,a)=C(N-k,a)/C(N,a). The red miss, blue miss, and both miss probabilities are H(T',r,h)H(W',x,j), H(T',s,h)H(W',y,j), H(T',r+s,h)H(W',x+y,j). If u is red and g=T, the red and both miss probabilities vanish. Selection plus repair cost per vertex is k/m+(1-k/m)(R+B-Z), with k,m the allocation and size of its group. The reference itself costs 1 if selected or lacking either color, else 0.

At n=34 mix (1,5,7,0,0) and (0,6,7,0,0) with weights 768/1000 and 232/1000. At n=32 mix (1,5,6,0,0) and (0,6,7,0,1) with weights 744/1000 and 256/1000. Exact maxima over each group profile and the reference give total expected costs 9911/500 <20 and 25902/1375 <19 respectively. Each allocation has both colors; repair each deficient vertex by selecting it. Therefore an integral assignment attains the target. The exact checker verifies the mixture and replays all other inherited degree cases at both orders.

These four formerly unresolved degree cases are closed, so b=5 is settled at every n>=31. No claim is made here about b=6 at order 34 or about the remaining smaller orders.

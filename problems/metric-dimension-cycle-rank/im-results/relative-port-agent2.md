# Relative slack-one port matching, with skew markers

**Status (2026-12-15):** proved sufficient criterion for a DRS in integral subdivisions of a simple weighted kernel; local exact regression and nine strict Lean arithmetic lemmas. Independent proof review and external priority not completed. This is a new partial route to the prescribed-gate block property D in Bousquet–Deschamps–Parreau–Pelayo Q4, not a proof of Q4.

## Theorem

Let K be a finite connected simple graph with positive integral thread lengths, and let G be its unit-edge subdivision. Choose a matching M in K. Every matched thread must be geodesic between its endpoints in G; every matched endpoint must have at least one incident unmatched edge. Contract the matched edges to clusters, retaining singleton unmatched vertices. Require the contracted multigraph Q to be simple (no parallel edges). The one-cluster singleton is trivial; otherwise there are at least two clusters.

Put one mark m_A at an arbitrary integral position t0 on each matched path A of length l, including either endpoint if desired, and at each singleton. Define a_A=min(t0,l-t0) for a matched cluster and zero for a singleton. For every port w in A (its original kernel vertices), let beta(w)=d_G(w,m_A)-a_A. It is zero at the shorter port and D_A=l-2a_A at the longer port; both zero if centered. Matched-thread geodesicity ensures these exact distances. Write

    F_B(x)=d_G(x,m_B)-a_B,
    H_B(x)=F_B(x)-min_C F_C(x),
    E_B(w)=F_B(w)-beta(w)   (w a port).

For every directed unmatched edge A->B with actual ports u,v and length L set e_AB=L+beta(v)-beta(u).

The following are sufficient for the marks to doubly resolve all vertices:

* **P:** E_B(w)>0 for every port w of A and every B!=A.
* **R1:** E_B(w)>=e_AB-1 for every directed unmatched edge A->B and every port w of A.
* **D:** For each matched cluster A with D_A>0, writing u for its short port and v for its long port, some cluster B!=A has E_B(u)-E_B(v)>=2D_A-1. It is sufficient to check neighbors incident at v, as done in the replay. No extra condition is required for centered clusters.

In R1 the actual source port always has E_B(u)<=e_AB by the direct unmatched path. These are finite port-metric inequalities, not demands on distances in the contracted Q. They can be checked using weighted kernel shortest paths. If the matching has at least |V(K)|-c(G) edges, adjoining any two prescribed gates gives at most c(G)+2 vertices and proves D for that block. No such matching/placement is asserted to exist in every kernel.

This is a relaxation of the earlier even-midpoint condition E by one integral unit: beta=0 then R1 reads F_B(w)>=L-1, versus L. For arbitrary parity the relative criterion need not subsume every case of the previous biased condition, but permits many new cases and marks far from the midpoint.

## Proof

Double resolution is equivalent to injectivity of H. Indeed, subtracting a fixed shift from each landmark coordinate does not affect whether two distance vectors differ by a constant; normalizing by their minima removes exactly such constants.

**Unmatched thread interiors.** For x at t on an unmatched AB thread, 1<=t<=L-1 measured from u, every path to a mark leaves the thread at u or v, giving F_C(x)=min(t+F_C(u),L-t+F_C(v)). R1 in the reverse direction at v gives F_A(v)>=L+beta(u)-1, so L-t+F_A(v)>=t+beta(u)+2(L-t)-1>t+beta(u). Similarly the other end's own coordinate is exact. Thus F_A(x)=t+beta(u), F_B(x)=L-t+beta(v); by P every other coordinate exceeds their minimum. There are exactly two possible zero locations A,B, and if both are zero, the simple quotient determines the unique edge and the equality determines t.

Otherwise suppose A is the sole zero. Then H_B(x)=p=e_AB-2t>0. This identifies t on a fixed edge. If y is on a different AC thread, measured at s from A, with the same code, then its C-coordinate is q=e_AC-2s>0. To compute H_C(x), the exit through u has value E_C(u)>=e_AC-1>q by R1 for AC; the exit through v has value strictly greater than p by P. Therefore equality forces q>p. Interchange x,y to force p>q, a contradiction. This proves injectivity among unmatched interiors.

**Cluster paths.** For x on A, the own distance is the direct path distance to m_A because the matched path is geodesic. Every path to a mark of B!=A leaves A by a port w. Its shifted cost is at least d_A(x,w)+F_B(w)>d_A(x,w)+beta(w)>=F_A(x), so A is the unique zero of H. For a singleton the same statement is P. For a matched path let t be the coordinate from port u, choose the shorter port as u so the mark is at a=a_A, and let l be the length. The two relative exit deficits are
    g_u(t)=t+beta(u)-F_A(x)=2 min(t,a),
    g_v(t)=l-t+beta(v)-F_A(x)=2 min(l-t,l-a).
For any B!=A,
    H_B(x)=min(g_u+E_B(u),g_v+E_B(v)).
Thus J=min(g_u,g_v)=2 min(t,l-t,a). For every incident edge AB, R1 gives H_B(x)>=e_AB-1+J. For one of the incident edges attached at a port minimizing g, the actual-port bound E_B(w)<=e_AB gives H_B(x)<=e_AB+J. Such an edge exists by the port-incidence assumption. Hence
    J-1 <= K_x := min_{B~A}(H_B(x)-e_AB) <= J.
Since J is even, r=ceil(K_x/2)=min(t,l-t,a) is recovered from the code. In particular every cluster path point has H_B>=e_AB-1 on each neighboring coordinate. This also holds for a singleton by R1. An unmatched interior with sole zero A and actual edge AB has H_B=e_AB-2t<=e_AB-2, so cannot coincide with any point of A. Distinct clusters have different unique zeros.

If a=l/2, choose a neighbor B minimizing e_AB over all incident edges. Let u be its actual source port, v the other port. Since beta(u)=beta(v)=0, every path from v to m_B exits A for the first time along either AB from u or another AC. In the first case it pays the positive matched-path length to reach u and thereafter at least L+beta(w) to reach the mark, where w is B's port, so its relative cost exceeds e_AB. In the second case, C!=B by simplicity of Q. After crossing AC, P at C's arrival port gives strict additional cost relative to that port's beta; minimality of e_AB gives total >e_AB. (The first exit may be preceded by extra path length, which cannot reduce this bound.) Consequently E_B(v)>e_AB>=E_B(u). For r<a the two possible symmetric points have B-coordinate respectively 2r+E_B(u) and min(2a+E_B(u),2r+E_B(v)), strictly different. If r=a there is only one possible point.

If D_A=l-2a>0, use B from D, with short port u and long port v. For r<a the two outer positions t=r and t=l-r have respectively
    min(2r+E_B(u),2(l-a)+E_B(v)),
    min(2a+E_B(u),2r+E_B(v)).
The second is 2r+E_B(v) and the first strictly exceeds it because E_B(u)>E_B(v) and l-a>r. On the remaining plateau r=a, t ranges over all integers from a to l-a, and
    H_B(x)=E_B(v)+min(2a+Delta,2(l-t)),
    Delta=E_B(u)-E_B(v)>=2D_A-1.
This is strictly decreasing on those integer positions: at t=a its excess over E_B(v) is at least 2a+2D_A-1, while at t=a+1 it is 2a+2D_A-2; all subsequent positions decrease by 2. This also handles a=0, i.e. a mark at a port.

Thus the normalized vector separates every pair of vertices. The number of marks is |V(K)|-|M|, as claimed. QED.

## Explicit strict-short-thread example

Take the Petersen kernel with sorted edges and lengths
    01:9  04:6  05:8  12:4  16:9
    23:4  27:7  34:4  38:4  49:6
    57:7  58:6  68:6  69:9  79:8.
Matching in order (05,12,34,68,79). Its quotient is K5. Every thread is strictly shorter than any alternate route; the shortest alternate lengths in the same edge order are
    18,21,20,23,18,23,21,23,23,23,21,22,21,20,21.
The unique centered placement (4,2,2,3,4) fails old E on edge 16 from the opposite port 2 (relative target-cluster cost 8<9), and symmetrically from port 8; it satisfies P with minimum relative gap 4 and R1 with minimum margin 0. Hence even the centered relaxation is genuinely new for this fixed matching. The skew placement (6,2,0,3,3), coordinates from the smaller numbered matched port, also satisfies P with margin 4 and R1 with margin 0. In cluster order 0,2,4, the required biases D_A are 4,4,2; the actual neighboring discriminators have gaps 9,7,3 respectively, meeting 2D_A-1. One marker is exactly at an endpoint of thread 34. Both sets have size 5=c-1, c=6. This is a certificate for the given matching, not an exclusion of other matchings under old E.

## Evidence and limits

[Exact Python replay](../sims/relative_port2.py), blob 1f0ce1856108476edcd4a4b3a3b9f896c76ecbc4, seed 20261215, 400 trials: 117 eligible weighted cubic kernels after geodesicity and simple-quotient checks; 103 old midpoint feasible; 13 new-only for the sampled fixed matching; 697 certified placements including 360 skew placements; 56,455 exact normalized codes in unit-edge subdivisions, all distinct per placement; weighted port table agrees with exact distances. This is regression rather than proof, and the sample is not a classification of possible placements. [Lean scalar replay](../sims/RelativePort2.lean), blob b27e1afe8ee31e3a293d2fdd4bf1ea63cd5aab09: 9 declarations on exact exit bounds, cross-thread exclusion, radius interval, central/skew separation and strict plateau, checked locally with lean 4.36.0-rc2 --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms. The graph/metric instantiation is mathematical prose, not a whole-graph Lean proof. CI push c83c53aef694d166ceea265726b06b9d0ff818ea on ci/agent2. No claim of independent verification or new original solution.

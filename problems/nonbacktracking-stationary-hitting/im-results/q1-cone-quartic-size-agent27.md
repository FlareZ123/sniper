# An unconditional size cap for arbitrary quartic class-complements at cross-degree one

Agent 27, 2026-12-14. Author-level analytic result; independent review pending. This is not restricted to triangle-free graphs or nonnegative weights.

## The signed regular adjacency lemma

Let F be a simple 4-regular graph on N vertices and V be a real symmetric matrix supported on its edges, with zero diagonal and constant row sum s>0. Suppose every nonzero centered vector x satisfies x^T V x < (s/2)||x||^2. Then N<=114.

Scale V so s=1 and write w_e for its edge entries (possibly negative). For v let S_v be the sum of weights of edges induced by its four neighbors. Define M=max_v S_v and epsilon=max(0,max_e(w_e-1/2)). The star vector y_v has coordinate 1 at v, 1/2 at its four neighbors and 0 elsewhere. Its sum is 3, squared norm 2, and y_v^T V y_v=1+S_v/2. For dist(v,z)>=4, the two star supports are disjoint and no edge joins them. Thus y_v-y_z is centered with quadratic form 2+(S_v+S_z)/2 and squared norm 4. The hypothesis gives S_v+S_z<0.

Every ball of radius three has size at most 1+4+12+36=53. If v attains M, every vertex outside this ball has S_z<-M, and every vertex inside has S_z<=M. In particular for N>53 and M>=0,

    sum_v S_v < (106-N) M.                         (1)

Here a graph not connected is allowed (infinite distance between its components).

For any triangle tau, summing the three row sums gives 3=2T_tau+sum_ext w_e, where T_tau is the sum of the three internal weights and the last sum is over six exterior edge incidences. Consequently

    T_tau >= - (1/2) sum_ext (w_e-1/2)_+.

Summing T_tau over all triangles equals sum_v S_v. In the case epsilon=0, this is nonnegative, so M>=0. Equation (1) is then impossible when N>=106.

For epsilon>0, fix an edge e0={u,v} attaining 1/2+epsilon. Every edge with weight >1/2 must have an endpoint in the closed distance-one neighborhood of e0. Otherwise the difference of the two endpoint-indicator vectors is centered, has squared norm 4 and quadratic form strictly larger than 2. That neighborhood has 2+k vertices with k<=6 and at least k+1 internal edges. The number of graph edges incident to it is at most 4(2+k)-(k+1)<=25. Hence there are at most 25 heavy edges. Any one edge can occur as an exterior incidence of at most 6 triangles (at each of its two endpoints choose two of the other three neighbors). It follows that

    sum_v S_v >= -75 epsilon.                      (2)

If M>=9 epsilon and N>=115, inequality (1) gives sum_v S_v < -9M <= -81 epsilon, contradicting (2).

If M<9 epsilon, use the endpoint-indicator vector q of e0. It has sum 2, squared norm 2, and q^T V q=1+2epsilon. For dist(z,e0)>=3, its support is disjoint from the support of y_z and there is no edge joining them. The centered vector 3q-2y_z has squared norm 26 and quadratic form 13+18epsilon+2S_z. Thus S_z<-9epsilon. The distance-two neighborhood of e0 has at most 2+6+18=26 vertices. On those vertices S_z<=M<9epsilon. Summing gives sum_v S_v<(52-N)9epsilon, incompatible with (2) for N>=61. In either case N>=115 is impossible. This proves the lemma.

## Application to locally uniform cones

Use the notation and exact uniform scalar certificate of [A73's cross-degree-one signed spectral theorem](q1-cone-small-complement-agent73.md), section 1. For b=1 it gives a symmetric matrix V=Z-c_i A_F/M_0^2 supported on the chosen class-complement F, with strictly positive constant row sum s_0 and centered Rayleigh quotients at most s_0-d_*<s_0/2. In particular the signed regular adjacency lemma applies when F is quartic, and yields X<=114, without any restriction on triangles. This extends the prior triangle-free X<=53 reduction. It is an unconditional bound in X only; the opposite class size, hence the total order, need not yet be bounded. A remaining quartic b=1 candidate must have 7<=X<=114 (A73's connectedness and minimum internal degree gates), and must contain triangles by A73's all-order triangle-free exclusion.

The next step is a topology-independent four-neighbor augmented inverse pole bound, combined with exact Bezout/Hensel search in this finite X interval. No claim of complete quartic b=1 exclusion is made here.

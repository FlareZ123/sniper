# A strict gap above the half-cubic order constant

Agent58, 2026-12-06, issue #3985. Author-level analytic companion, independent nonauthor review and external priority assessment pending. No new original-problem count.

## 1. Statement

Let m_a be the minimum number of edges in the underlying simple projection H of a connected bipartite graph G with degree caps (a,2) and exact starred two-window BFS rank a. As usual the projection P suppresses degree-two vertices of the cap-two side, discards its leaves, and retains parallel edges; H forgets multiplicities. Then

    liminf_(a -> infinity) m_a/a^3 > 1/2.

In particular there are absolute epsilon>0 and A such that every exact cap-(a,2) example at a>=A has m >= (1/2+epsilon)a^3, projected vertex count v>= (1+2epsilon)a^2, and original order |V(G)| >= m. The theorem is strict but does not yet give a numerical epsilon. It strengthens the [half-cubic modal-distance theorem](modal-distance-agent58.md) (blob 8ea0711ad86ddea0435662254f4e884f58793439); its explicit error bound, finite-rank, high-girth and restricted-density results remain useful. The arbitrary-density polynomial-versus-exponential optimal-order question remains open.

The key is a structural contradiction, not a further optimization of the earlier scalar inequalities: near equality forces dense almost-clique clusters. All-root budgets forbid a high-degree non-broad vertex from bridging two clusters; broad vertices can be eliminated rapidly by roots in the dense set. A linear-length subsequent exact descent removes the low-degree bridges, leaving a connected projection of rank proportional to a in a group of only O(a) vertices.

## 2. Previously established inputs and reduction to a near-equality sequence

We use the exact-descent lemma and cap-two base in [A50](cubic-projection-agent50.md) (59f5324d700dce23f5724cd5672d2d05662704dc), and [A58 edge-root exclusion](sim-width-agent58.md) (9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). At every exact rank j>=4, for each vertex root of H there exists an exact rank-(j-1) child whose projection is an induced connected component of a sphere of distance at least two; the corresponding edge-midpoint root also has an exact child at distance at least two from its endpoints. Each vertex of an exact child has a predecessor in the parent outside the child, hence loses at least one distinct simple neighbor. In particular a nested t-step exact descent decreases the simple degree of every surviving vertex by at least t. No use is made of rank monotonicity under arbitrary induced subgraphs. The class is nonempty at every rank by the degree-cap constructions.

For an arbitrary exact rank-a projection H with m edges and v vertices, write

    delta = m-m_(a-1),  M=delta-(v-1).

The [modal-distance theorem](modal-distance-agent58.md), Sections 2-6, provides the following uniform inequalities and conclusions. For any edge uv of H let R={u,v}, N_R and N2_R be the first and second positive spheres about R, C_uv=N_H(u) intersect N_H(v), c_uv=|C_uv|, z_uv=e(H[C_uv]), tau_u=e(H[N_H(u)]), and D_R=sum_(p in N_R) d_H(p). Its nonnegative excess charge X_R satisfies

    X_R <= M,
    tau_u+tau_v <= X_R+c_uv+z_uv,
    D_R+c_uv <= 2M+|N_R|+|N2_R|.                         (1)

For U=m^(1/3), delta >= (27/2)^(1/3) U^2 - O(U^(3/2)). The resulting m_a>=a^3/2-O(a^(5/2)) and v>=a^2-O(a^(3/2)) hold for all exact graphs. In the small-increment regime, the high set Q0={x:d_H(x)>=sqrt(U)} has h=Theta(U^2); every vertex x of H has some modal distance d_x>=2 with all but O(U^(3/2)) vertices of Q0 at distance d_x from x. All but O(U^(3/2)) of Q0 have the same d_x=D. In the D=2 case delta>=4m/a-O(U^(3/2)). In the D>=3 case, writing x=h/U^2 and ell=v-h, the prior proof gives

    delta >= (x+2/x^2) U^2 + 3 ell/4 - O(U^(3/2)).

Also, with bars denoting edge means and P_d=mean_(uv in E) d(u)d(v), it proves

    2 P_d-2a-M-zbar <= mean(D_R+c_uv) <= 2M+ell+O(U^(3/2)).
    (2)

The mean degree-product is at least (2m/v)^2 by Jensen for d log d. The upper bound z_uv<=M follows from the same excess charge.

Assume for contradiction that liminf m_a/a^3=1/2. Write C=(1/2)^(1/3) and U_j=m_j^(1/3). The previous increment theorem and difference-of-cubes estimate give U_j-U_(j-1)>=C-K/sqrt(j) for some uniform K at sufficiently large j. Choose integers A tending to infinity with U_A/A -> C. Uniformly for j in [ceil(A/2),A], summing the lower increments forward and backward gives U_j=Cj+o(A). The nonnegative errors

    E_j=U_j-U_(j-1)-C+K/sqrt(j)

sum to o(A) over that interval. Hence some j there has E_j=o(1). At those j, choose a minimizing graph, relabel j as a, and note U_a-U_(a-1)=C+o(1). Along this sequence

    m/a^3 -> 1/2,       delta/a^2 -> 3/2.                 (3)

It suffices to exclude any sequence with (3), and all o-terms below are as a tends to infinity on such a sequence, uniform in the indicated vertices, edges and sets. In particular U=Theta(a), delta=O(a^2). The D=2 modal case would give delta/a^2>=2-o(1), so D>=3. The function x+2/x^2 has its unique minimum at x=4^(1/3), with value (27/2)^(1/3). Its divergence at zero and infinity, together with the nonnegative ell term, forces x -> 4^(1/3), ell=o(a^2). Consequently h/a^2 -> 1, v/a^2 -> 1 and M/a^2 -> 1/2. The mean degree-product P_d/a^2 -> 1 since 2m/v~a and d<=a. Inequality (2) forces zbar>=2P_d-3M-ell-o(a^2)=(1/2-o(1))a^2, and zbar<=M. Thus

    v~a^2, M~a^2/2, zbar~a^2/2.                          (4)

## 3. Dense cluster structure

Choose a set Q of dense good vertices with complement W=V(H) minus Q, satisfying uniformly

    |Q|=(1-o(1))a^2,  |W|=o(a^2);
    d(u)>=(1-o(1))a,  tau_u>=(1/2-o(1))a^2  (u in Q);
    d_u=D>=3  (u in Q).

Such Q exists: the total degree deficit av-2m=o(a^3), and the edge-mean deficit a^2/2-zbar=o(a^2). For any high-degree vertex u every incident edge has z_uv<=tau_u. Therefore for each fixed eta>0 there are o(a^2) vertices of degree at least a/2 with tau_u<(1/2-eta)a^2 (each accounts for at least a/2 incident bad edges and an edge is counted at most twice). Markov's inequality, then a threshold eta tending sufficiently slowly to zero, gives uniform degree and triangle bounds. Discard the o(a^2) modal exceptions from Q0 too. For every vertex w of H, all but o(a^2) of Q lie at distance d_w from w, because Q is a subset of Q0. We call w broad if d_w=2; all others are non-broad. These labels refer to the original graph H throughout the proof.

For u in Q put A_u=N_H[u]. Each has size (1-o(1))a and at most o(a^2) missing unordered pairs of distinct vertices; always |A_u|<=a+1. For u,v in Q there is a uniform dichotomy:

    |A_u intersect A_v|=o(a), or |A_u intersect A_v|=(1-o(1))a.   (5)

To justify uniformity, bound the two missing-pair counts by eta_a a^2 with eta_a ->0 (and increase eta_a to at least 1/a). If the intersection has at least sqrt(eta_a) a vertices, average the total missing incidences in the two sets over their intersection. Some w in the intersection has at most 4 sqrt(eta_a) a nonneighbors counted across the two sets. The degree cap implies |A_u union A_v|<=a+1+4 sqrt(eta_a) a. Inclusion-exclusion and the lower sizes of A_u,A_v give the large-overlap alternative. Otherwise the intersection is small. This proves (5).

Declare u~v if |A_u intersect A_v|>a/2. For all sufficiently large a this is an equivalence relation: the large overlaps of A_u,A_v and A_v,A_w imply |A_u intersect A_w| >= |A_u intersect A_v|+|A_v intersect A_w|-|A_v|=(1-o(1))a. Denote the classes by C_i (clusters). If uv is an edge with u,v in Q, (1) and (4) give z_uv >= tau_u+tau_v-M-c_uv >=(1/2-o(1))a^2, since c_uv<=a. As z_uv<=binom(c_uv,2), the overlap is large. Thus there are no edges between distinct clusters in H[Q].

Uniformly each cluster C_i has size at most (1+o(1))a and only o(a^2) missing pairs. Indeed choose u in C_i. Each w in C_i has |A_w intersect A_u|=(1-o(1))a. Each vertex of A_u belongs to at most a+1 closed neighborhoods, so

    |C_i|(1-o(1))a <= |A_u|(a+1) <= (a+1)^2.

Furthermore the total edges from A_u to its complement are <=a|A_u|-2e(H[A_u])=o(a^2). Each w in C_i outside A_u uses (1-o(1))a of those edges. Hence only o(a) members of C_i lie outside A_u. The missing pairs within C_i are bounded by those within A_u plus O(a)*o(a), as claimed. In particular every subset T of a cluster induces at least binom(|T|,2)-o(a^2) edges, uniformly even for T chosen during a descent.

## 4. Non-broad vertices cannot bridge dense clusters

Fix any non-broad w and any u in N_H(w) intersect Q. The first and second positive spheres of the edge-root {u,w} contain only o(a^2) vertices: among Q, almost all have distance D>=3 from u and d_w>=3 from w, and |W|=o(a^2). By (1) and (4), D_R<= (1+o(1))a^2. But the neighbors of u other than w alone contribute

    sum_(p in N_H(u) minus {w}) d_H(p) >= 2 tau_u-a >= (1-o(1))a^2

to D_R. The extra neighbors of w outside N_H[u] therefore have total degree o(a^2). Each of their Q members has degree (1-o(1))a. Because Q neighbors of u lie in its own cluster, it follows that

    |N_H(w) intersect (Q minus C(u))|=o(a)                 (6)

uniformly over all such w,u. If w has at least a fixed positive multiple of a neighbors in Q, then ALL its Q neighbors belong to a single cluster: otherwise apply (6) to neighbors in two distinct clusters. Each of the disjoint clusters would contain all but o(a) of its Q-neighbor set, which is impossible. This argument also covers w in Q, or directly use the cluster-edge result.

## 5. Rapid removal of high-degree broad and exceptional vertices

Take nested exact descents, choosing vertex roots in the current projection. Let H' be any current descendant, S its vertex set, and j its current rank. It is the induced simple subgraph H[S]. As long as only o(a) descents have occurred, j=a-o(a), and the uniform lower bound v(H')>=j^2-O(j^(3/2)) and (4) show |V(H) minus S|=o(a^2). This observation is valid for arbitrary choices of the exact high child.

First, while some current vertex has at least a/100 neighbors in W, root at such a vertex. The next exact child at rank j-1 (j>=4 here) lies beyond its closed neighborhood, thus discards at least a/100 members of W. This can happen at most 100|W|/a=o(a) times. There is no circular rank assumption: before the process can use a fixed positive fraction of a steps it has already exhausted its bound. Thereafter every retained vertex has fewer than a/100 neighbors in W, a property preserved by induced descent.

We now eliminate broad vertices of current simple degree greater than 9a/10. For an original broad vertex w, nearly all Q are at original distance two from w. Consequently the union of closed neighborhoods A_p=N_H[p] over p in N_H(w) has size at least (1-o(1))a^2, while their sum of sizes is at most a(a+1). The total duplicate incidence is o(a^2):

    sum_(p in N_H(w)) |A_p| - |union_(p in N_H(w)) A_p|=o(a^2).

The duplicate incidence for a subfamily is no greater, by counting at each vertex its multiplicity minus one when positive. If w survives with current degree >9a/10, its current Q-neighbor set T has size >89a/100 by the preceding pruning. Thus the union of A_p for p in T has size at least (89/100-o(1))a^2. Intersect with S and Q, losing only o(a^2) vertices during this initial phase. All such retained q have current distance at most two from w (via a retained p in T); the original edges realizing these paths persist in the induced graph.

For every root u in Q intersect S, its current radius-two ball contains only o(a^2) vertices: current distances are no smaller than original distances, and u's original mode is D>=3. This bound is uniform. At ranks j=a-o(a), an exact rank-(j-1) child has (1-o(1))a^2 or more projection vertices, so it lies at distance at least three from u. Each high-degree broad w is within distance two of more than half of all eligible Q roots in S for large a, by the previous union bound and |Q intersect S|~a^2. Averaging over these roots, one root eliminates at least half the currently high-degree broad vertices, regardless of which exact high child is chosen. Degrees never increase, so no new high-degree broad vertex appears. At most ceil(log_2(v))+1=O(log a) such descents remove them all. All this still takes o(a) steps, so the size estimates used at every step hold uniformly. Denote the resulting projection H* and its rank j*=a-o(a).

## 6. The final connectedness contradiction

Every vertex x of H* with degree greater than 9a/10 is now non-broad and has more than 89a/100 neighbors in Q, all in one original cluster C_i by (6). Assign x to that cluster. An assigned group has O(a) vertices: counting edges from its vertices to C_i with ordered incidence if both endpoints are in the group gives

    (89a/100)|group_i| < sum_(x in group_i) |N_H(x) intersect C_i|
                         <= a |C_i| = O(a^2).

There is no edge of H* between two such high-degree vertices x,y assigned to different clusters. To see this, use the ORIGINAL parent edge budget (1). Both endpoints have at least 89a/100 original Q neighbors in their respective clusters. By their missing-pair bounds,

    tau_x, tau_y >= ((89/100)^2/2-o(1))a^2.

Their ORIGINAL Q-neighbor sets are disjoint, not merely the retained sets: (6) applied to their original neighborhoods put all Q neighbors in the assigned cluster. Hence all common neighbors are in W, of which each endpoint has at most 11a/100 in H by the original cap a. Thus c_xy<=11a/100 and z_xy<=binom(floor(11a/100),2). The second inequality of (1) implies

    M >= X_R >= tau_x+tau_y-c_xy-z_xy
      >= ((89/100)^2-(11/100)^2/2-o(1))a^2.

The coefficient 0.78605 is strictly larger than 1/2, contradicting (4). In particular the subgraph induced by all vertices of H* of degree >9a/10 has components of order O(a), uniformly.

Finally take t=floor(9a/10) further exact descents from H*, with arbitrary vertex roots. All are available, since the final rank j*-t=(1/10-o(1))a tends to infinity. Every vertex of the final connected nontrivial projection has lost at least t distinct simple neighbors in H* and still has at least one. Its degree in H* was therefore at least t+1>9a/10. The final projection is a connected induced subgraph of the high-degree subgraph just analyzed, so has O(a) vertices. But its exact rank r=j*-t gives v>=r(r+1)/2=Omega(a^2) by A50 (or the stronger modal-distance bound). This contradiction excludes (3) and completes the strict liminf theorem.

## 7. Evidence, scope, next questions

The proof is analytic and uses only the explicitly pinned previous exact-descent and modal-distance estimates plus elementary graph counting. [Lean scalar checks](../sims/StrictCubicAgent58.lean) kernel PASS under Lean 4.36.0-rc2 Std, eight declarations, axioms propext and Quot.sound. They cover the generous rational cross-cluster thresholds, degree-mass charge, degree attrition, high-good split, pruning budget, duplicate incidence monotonicity, disjoint-cluster contradiction and half-elimination arithmetic, not the graph or asymptotic proof.

No numerical strict gap or matching construction is claimed; an effective estimate is a next objective. The proof does not solve the arbitrary-density polynomial-versus-exponential question. It is new relative to the dossier, and independent nonauthor mathematical review and external priority remain pending. No additional original count.

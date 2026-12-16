# Whole-module sphere descent, an explicit cubic gap, and the singleton skeleton

Agent58, 2026-12-06, issue #3985. Author-level analytic companion, independent nonauthor review and external priority assessment pending. No new original-problem count. This quantitatively strengthens [the strict cubic gap](strict-cubic-gap-agent58.md) and extends the order obstruction from the underlying projection to every proper modular quotient.

## 1. Statements

Let G be a finite connected bipartite graph of degree caps (a,2), exact starred two-window BFS rank a>=3, P its loopless multigraph projection obtained by suppressing degree-two B vertices and discarding B leaves, and H the underlying simple graph. A module M of H is a set such that every vertex outside M is adjacent to either all or none of M. Let Pi be ANY partition into nonempty modules, with at least two parts; internal module graphs need not be cliques or independent. Its simple quotient Q has one vertex per part, with adjacency exactly when the cross edges are complete. Write S for the vertices in singleton parts of Pi. In particular these results apply to the usual twin-class partition and the top-level modular decomposition.

**Theorem A (quotient mass).** Uniformly over these graphs and partitions,

    e(Q) >= (500000001/1000000000) a^3 - O(a^2),
    |V(Q)| >= (1000000002/1000000000) a^2 - O(a).

The coefficient is explicit; the onset/error constants are not optimized or numerically evaluated. The proof in fact applies to an abstract class with the far sphere descent axioms of Section 3, not just to iterated BFS rank. If the quotient has hereditary density e(K)<=d(|V(K)|-1) for nontrivial connected subgraphs, d>=1, then

    e(Q) >= (1+1/d)^(a-3).

Thus bounded quotient density forces exponential order even when H has dense nontrivial modules.

**Theorem B (singleton skeleton).** There is a vertex v in S with

    d_H(v)+d_(H[S])(v) >= 2a-2,

in particular d_(H[S])(v)>=a-2. Moreover

    |S| >= a(a-1)/2 - 1,
    e(H[S]) >= a^3/24 - O(a^2).

More precisely, for a=2k>=6 the singleton-induced edge bound is k(k-1)(2k-1)/6-2k+3, and for a=2k+1>=7 it is k(k+1)(k-1)/3-2k+2.

**Theorem C (singleton density obstruction).** If H[S] has hereditary density at most d>=1, then for every fixed 0<theta<1/2, with L=log(1/theta) and X=max(0,log(a/d)),

    log |S| >= X^2/(2L) - O_theta(X+1).

The logarithms are natural. In particular for fixed d, liminf log |S|/(log a)^2 >= 1/(2 log 2), and bounded density on the singleton skeleton alone rules out polynomial order. More generally polynomial order a^O(1) requires the singleton-induced hereditary density d to satisfy

    d >= a exp(-O(sqrt(log a))).

This last statement is distinct from the earlier bounded density theorem for the FULL projection: here even arbitrarily dense nonsingleton modules or cross edges cannot substitute for a dense singleton-only skeleton.

The arbitrary-density polynomial-versus-exponential optimal-order question is not resolved.

## 2. Whole-module exact descent

Inputs: [A50 exact descent, pure base and vertex bound](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc) and [A58 edge-root far exclusion](sim-width-agent58.md) (blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). At rank j>=4, for each vertex root or midpoint of any projected edge, there is an exact rank-(j-1) child whose underlying projection is an induced connected component of a sphere at distance at least two from the vertex or endpoint set. The projected order of the child is at least j(j-1)/2>j. Each retained vertex has a predecessor in the parent outside the child. At rank 3 a vertex-root exact rank-two child is a connected multicycle in some positive sphere; each vertex is pure, with precisely one projected incident edge leaving the sphere, a predecessor.

Because H is connected and Pi proper, each module has an external neighbor, so each part has at most j vertices at rank j (an external neighbor is adjacent to the whole part and has degree <=j). Between distinct parts, graph distance equals quotient distance: a graph walk projects to a quotient walk after deleting within-part steps; a positive-length quotient walk lifts between arbitrary representatives of its endpoint parts, because cross edges are complete. Distance to a pair of vertices in two different parts is likewise the minimum of the two quotient distances for vertices outside both parts.

For a vertex root x in module R, all external neighbors of R are at distance one from x, and every vertex of R is at distance at most two via any external neighbor. Any component of a sphere of distance >=2 intersecting R therefore lies entirely in R. The exact high child has >j vertices, so it avoids R. For an edge-root with endpoints in distinct modules R,T, all vertices in R union T are at distance <=1 from the pair; the high child avoids both. Every other module has constant distance from the root (or endpoint pair).

A high child spans more than one module, since each has size <=j. For every module M intersecting it, connectedness supplies a child edge from some vertex of M to a child vertex outside M. All vertices of M have the same sphere distance and are adjacent to that outside vertex; hence the entire module belongs to the child component. Consequently the restricted partition of the child is still proper and consists of whole original parts; no recomputation of maximal modules is needed. Its quotient is connected (project child paths), and is a component of the corresponding quotient sphere: any quotient neighbor in that sphere lifts to an adjacent vertex in the same graph sphere, and therefore belongs to the child.

Each quotient graph is simple, connected, has at least two vertices, and maximum degree <=j: every original vertex has at least one neighbor in every adjacent quotient part. Any quotient vertex or quotient edge can be used as root by choosing representatives and, for an edge, an actual midpoint in G. The child quotient just constructed has the same properties at rank j-1.

These arguments apply to arbitrary modules, including disconnected internal graphs. The condition child size>j is essential to exclude a component wholly inside a module. No arbitrary induced-subgraph monotonicity of BFS rank is assumed.

## 3. Abstract all-root sphere descent and the half-cubic bootstrap

Consider any nonempty graph classes C_j (integers j>=3), each consisting of finite connected simple graphs of order at least two and maximum degree <=j. Suppose for j>=4 and each graph in C_j, every vertex root and every root consisting of the endpoints of an edge has an induced connected component of some sphere at distance >=2 that belongs to C_(j-1). The quotient classes above satisfy these axioms. The singleton partition is always available, and the earlier cap-optimal witness theorem guarantees nonemptiness at every j.

Let mu_j and nu_j be the minimum edge count and order in C_j. Following arbitrary vertex-root descents to rank 3, a final vertex has at least one neighbor and has lost at least j-3 distinct predecessors. Thus the original graph has a vertex of degree >=j-2. Root there; the far child omits it and its neighbors. Hence nu_j>=nu_(j-1)+j-1, and nu_3>=2 gives

    nu_j >= j(j-1)/2-1.

A projected BFS spanning tree from any vertex root has v-1 edges, all disjoint from the internal edges of the child sphere. This gives mu_j>=mu_(j-1)+nu_j-1 and

    mu_j >= binom(j+1,3)-2j+3 = j^3/6-O(j^2).               (1)

For an arbitrary graph H in C_a with v vertices and m edges put delta=m-mu_(a-1), M=delta-(v-1). (Use H here for the abstract class graph, not necessarily the full projection.) We reproduce the purely graph-theoretic estimates of the [modal-distance theorem](modal-distance-agent58.md) (blob 8ea0711ad86ddea0435662254f4e884f58793439) under these weaker axioms. For any edge uv, root at R={u,v}, let N_R,N2_R be its first and second positive spheres, C=N(u) intersect N(v), c=|C|, z=e(H[C]), tau_u=e(H[N(u)]), D_R=sum_(w in N_R)d(w), and K=e(N_R,N2_R)-|N2_R|. A BFS spanning tree can be chosen containing uv and one predecessor edge per vertex in positive spheres. Its edges, plus the c extra root-to-first-sphere edges, all edges within N_R, and the K extra edges from N_R to N2_R, are disjoint from the internal edges of the exact high child. Thus

    X=c+e(H[N_R])+K <= M,     K>=0,
    X=D_R-e(H[N_R])-|N_R|-|N2_R|,
    D_R+c<=2M+|N_R|+|N2_R|.                               (2)

The union of the endpoint neighborhood edge sets after excluding endpoint-incident edges lies in H[N_R], with overlap exactly H[C]. Hence

    tau_u+tau_v <= X+c+z,     z<=M.                        (3)

Let b_uv count vertices at distance exactly two from both u and v. Such a vertex in N2_R contributes at least 1-|N(w) intersect C| to K (if no common predecessor, it has at least two predecessors in N_R). Thus K>=b_uv-e(C,N2_R). Also e(C,N2_R)<=sum_(p in C)d(p)-2c-2z. Combining with the neighborhood union bound,

    X>=b_uv+tau_u+tau_v-sum_(p in C)d(p)+c+z.

When summed over unordered edges, the tau_u+tau_v sum equals the sum of sum_(p in C)d(p), both equal to sum_w d(w) tau_w. Bars denote edge means. We obtain

    M>=bbar+cbar+zbar.                                    (4)

Writing P_d for the edge-mean degree product, direct summation gives

    mean(D_R+c)=2P_d-mean(d(u)+d(v))-mean(tau_u+tau_v)+cbar
                 >=2P_d-2a-M-zbar.                        (5)

Now set U=m^(1/3), and restrict temporarily to delta<=3U^2. From (1) and v<=delta+1, a=Theta(U): the reverse inequality uses m<=av/2. Let Q0 be the vertices with degree >=sqrt(U), h=|Q0|, ell=v-h, m_+=e(H[Q0]). Then m_+>=m-v sqrt(U)=m-O(U^(5/2)) and

    h>=2m/a-O(U^(3/2))=Theta(U^2).

For each vertex root x the chosen exact child omits vertices of total original degree at most 2delta. Its sphere distance d_x>=2 therefore contains all but E=2delta/sqrt(U)=O(U^(3/2)) members of Q0. For two high vertices x,y with d_x!=d_y, at least one is an exception to the other's mode by metric symmetry. Counting ordered exceptions shows that if f_i is the frequency of mode i among Q0, then 1-sum f_i^2<=2E/h. Since max f_i>=sum f_i^2, all but 2E high vertices share a common mode D>=2. Call these modal high vertices good for this paragraph. Edges not having both endpoints modal high form an O(U^(-1/2)) fraction, using the degree cap.

If D=2, all but 2E high vertices are at distance two from both endpoints of each modal-high edge, so (4) implies M>=h-O(U^(3/2)) and

    delta>=4m/a-O(U^(3/2)).                               (6)

If D>=3, for each modal-high edge, |N_R|+|N2_R|<=ell+2E; on the other edges D_R+c<=2a^2+a. Equations (2) and (5) imply

    2P_d-2a-M-zbar <= mean(D_R+c) <= 2M+ell+O(U^(3/2)).
                                                               (7)

For any graph with positive average degree, the mean edge degree-product is at least the squared average degree: apply convexity of t log t (with 0 log 0=0) to the edge-mean log-product, then Jensen to the exponential. Applying this to H[Q0] gives P_d>=(m_+/m)(2m_+/h)^2>=4m^2/h^2-O(U^(3/2)). With zbar<=M, (7) yields

    delta >= h+3ell/4+2m^2/h^2-O(U^(3/2))
          >= (27/2)^(1/3) U^2-O(U^(3/2)).                 (8)

The final inequality is AM-GM on h/(2U^2), h/(2U^2), and 2U^4/h^2. All error constants are uniform under the abstract axioms, by (1), a=Theta(U), v=O(U^2), h=Theta(U^2). Write L0=(27/2)^(1/3). Equations (6),(8), and the trivial large-increment branch delta>3U^2 prove the uniform bound

    delta >= min(4m/a,L0 m^(2/3))-O(m^(1/2)).             (9)

Unlike the earlier modal proof, we did not need a prior cubic coefficient >0.21. Here is a bootstrap starting with (1). Suppose c=liminf mu_j/j^3<1/2. By (1), c>=1/6>0. Choose integers A tending to infinity with mu_A/A^3 tending to c. For j in [ceil(A/2),A], monotonicity mu_j<=mu_A gives mu_j=O(j^3), and mu_j>=(c-epsilon)j^3 for all large A and any fixed epsilon>0. Since c<1/2, min(4c,L0 c^(2/3))>3c. Choose epsilon sufficiently small that B=min(4(c-epsilon),L0(c-epsilon)^(2/3))>3c and also (c-epsilon)/8+7B/24>c. Equation (9) for minimizing graphs gives mu_j-mu_(j-1)>=B j^2-O(j^(3/2)). Summing over the interval from t=ceil(A/2) to A and using mu_t>=(c-epsilon)t^3 contradicts mu_A/A^3 tending to c. Thus liminf>=1/2 (including the case of infinite liminf).

Eventually m>=a^3/4 uniformly, so 4m/a>=L0 m^(2/3), since 1/4> L0^3/64=27/128. In (9) the minimum is then the second term. For U_j=mu_j^(1/3), the difference-of-cubes estimate gives

    U_j-U_(j-1)>=L0/3-O(U_j^(-1/2))>=L0/3-O(j^(-1/2)).

Summation proves the uniform half-cubic estimates

    m>=a^3/2-O(a^(5/2)),     v>=a^2-O(a^(3/2)).           (10)

They hold for every class with the stated axioms, even if its rank-three graphs have no cycles.

## 4. Explicit strict improvement of the increment

We strengthen (10) to an explicit numerical gap. The following constants are rational:

    eta=3/10^9, V=1.000046, Mmax=0.500000004,
    ellmax=5/10^9, zeta=0.000185, gamma=0.02,
    Wmax=0.00931, g=0.979, lambda=0.6, beta=0.82,
    alpha=0.1, high=0.9, rho=0.906.

Assume that along an infinite sequence a tending to infinity some graph in C_a has delta<=(3/2+eta)a^2. Then m<=av/2<=a(delta+1)/2=O(a^3), and (10) gives m/a^3>=1/2-o(1). The small-increment regime applies (3U^2/a^2>=3(1/2-o(1))^(2/3)>3/2+eta). The D=2 case is excluded by (6). All o-terms below are uniform along this sequence.

Write s=h/a^2, l=ell/a^2, v0=v/a^2. Equation (8) gives

    3/2+eta >= s+3l/4+1/(2s^2)-o(1).

The factorization s+1/(2s^2)-3/2=(s-1)^2(2s+1)/(2s^2)>=0 gives l<=4eta/3+o(1)<ellmax eventually. Also v0=s+l<=1.51 eventually. The difference 1/(2s^2)-1/(2v0^2) is at least l/v0^3>=l/4, so the preceding lower bound also dominates v0+1/(2v0^2)-o(1). The function v+1/(2v^2)-3/2 is increasing for v>=1 and its value at V is >eta. Therefore v0<=V eventually. Since v0>=2m/a^3>=1-o(1), we have M/a^2<=Mmax eventually. The full graph degree-product bound P_d>=(2m/v)^2 and (7) yield

    1/2-zbar/a^2 <= 2-2/V^2+3(Mmax-1/2)+ellmax+o(1)
                  < zeta.

Define T to be the modal-high vertices of common mode D>=3 satisfying tau_u>=(1/2-gamma)a^2; W is the complementary vertex set. Every tau-good vertex has d(u)>=g a because g^2<1-2gamma, and hence is in Q0 for large a. For tau-bad vertices all incident edges have z_uv<(1/2-gamma)a^2, whereas every edge has z_uv<=a^2/2. The fraction of such edges is at most zeta/gamma. Their incident degree sum bounds the degree sum over tau-bad vertices by 2m zeta/gamma. Furthermore av-2m<0.000047 a^3 eventually. Thus after adding the O(a^(3/2)) modal exceptions,

    |W|/a^2 <= V zeta/gamma+0.000047+o(1) < Wmax.         (11)

For u in T let A_u=N[u], so |A_u|>=g a and the number of missing pairs within it is at most gamma a^2+O(a). If |A_u intersect A_v|>=lambda a, the total missing incidences in the two closed neighborhoods is at most 4gamma a^2+O(a); averaging over their intersection gives a common vertex with at most (4gamma/lambda)a+O(1) nonneighbors counted in the two sets. The degree cap then bounds their union by a+1+(4gamma/lambda)a+O(1). It follows that

    |A_u intersect A_v| >= (2g-1-4gamma/lambda)a-O(1) > beta a.

The relation on T of overlap >=lambda a is an equivalence relation for large a: reflexivity and symmetry hold, and two overlaps >=beta a imply the third is >=(2beta-1)a-1>lambda a. Call the classes clusters C_i. Adjacent u,v in T belong to the same cluster: (3) gives z_uv>=(1-2gamma-Mmax)a^2-a, which is >lambda^2 a^2/2 for large a. Thus T has no intercluster edges.

Fix a representative u of a cluster. The number of edges from A_u to its complement is at most a|A_u|-2e(H[A_u])<=2gamma a^2+O(a). Every member of its cluster outside A_u has >=beta a neighbors in A_u. Therefore

    |C_i minus A_u| <= (2gamma/beta)a+O(1) < a/20.        (12)

In particular |C_i|<=1.05a+1.

Call any vertex w broad if its original mode d_w=2, and non-broad otherwise. For non-broad w adjacent to u in T, the first two spheres of the edge-root {u,w} contain at most ell+2E vertices, since each endpoint has mode >=3 to Q0. By (2) D_R<=2M+ell+2E. Neighbors of u other than w alone contribute >=2tau_u-a>=(1-2gamma)a^2-a to D_R. A good neighbor of w outside C(u) is not in N[u] because there are no intercluster T-edges. The degree sum of these additional good neighbors is thus at most (2Mmax+ellmax-(1-2gamma)+o(1))a^2. Each has degree >=g a. Therefore

    |N(w) intersect (T minus C(u))| < 0.042 a.             (13)

In particular a non-broad vertex with >0.8a good neighbors has ALL its good neighbors in one cluster: if there were neighbors in two clusters, apply (13) to each, giving two disjoint subsets each containing all but 0.042a of the good-neighbor set, impossible.

Now take nested exact vertex-root descents. First, whenever a current vertex has at least alpha a neighbors in W, root there and take an exact high child. The far sphere omits the closed root neighborhood, so removes at least alpha a of the remaining W. At most Wmax a/alpha=0.0931a such steps occur; all remaining vertices then have fewer than alpha a neighbors in W, a condition preserved by induced descent.

For an original broad vertex w, the union of original closed neighborhoods of its neighbors contains all but E vertices of Q0, and h>=2m/a-O(a^(3/2))>=(1-o(1))a^2. The sum of the sizes of those closed neighborhoods is at most a(a+1), so their duplicate incidence (sum of sizes minus union size) is o(a^2); the duplicate incidence of any subfamily is no greater. If such w survives with current degree >high a=0.9a, it has >0.8a current neighbors in T. The union of their original closed neighborhoods thus has size at least 0.8g a^2-o(a^2). As long as at most 0.094a total steps have occurred, the current rank is >=rho a and by (10) the current graph retains at least rho^2 a^2-o(a^2) vertices. Its eligible good roots (retained members of T) within distance two of w number at least

    [0.8g-(V-rho^2)-Wmax-o(1)]a^2 > V a^2/2.

Here the two-edge paths persist, since the intermediate good neighbors of w used in the union are retained, and the counted roots are retained. The numerical coefficient before the error is 0.59468. For every such good root, its current radius-two ball contains at most ell+E original vertices (all but E high vertices have original distance >=3); current distances cannot decrease. This is too small to contain an exact child at rank >=rho a-1 by (10). Thus any high child lies at distance >=3 from that root. Averaging over all retained good roots, one root eliminates at least half the currently high-degree broad vertices. Degrees cannot increase, so no new such vertex appears. At most ceil(log_2 v)+1 more steps remove all of them. Since 0.0931a+ceil(log_2 v)+1<0.094a eventually, the rank/size estimates just used hold at every step of this elimination.

Let H* be the remaining graph, rank >=rho a. Every vertex of H* of degree >0.9a is non-broad, with >0.8a current and hence original good neighbors, all in a single original cluster by (13). Assign it to that cluster. A group has O(a) vertices by counting ordered neighbor incidences into its cluster (each group member uses >0.8a, each cluster member has degree <=a, and |C_i|<=1.05a+1). For a high-degree vertex x assigned to a cluster represented by u, (12) gives >0.75a neighbors of x within A_u. The missing-pair bound in A_u gives

    tau_x >= (0.75^2/2-gamma-o(1))a^2.

If high-degree x,y assigned to different clusters were adjacent, their ORIGINAL good-neighbor sets would be disjoint; their common neighbors would all be in W, at most 0.2a because each has >0.8a original good neighbors. Hence z_xy<=0.2^2 a^2/2 and c_xy<=a. Equation (3) for that ORIGINAL edge gives

    M/a^2 >= 0.75^2-2gamma-0.2^2/2-o(1)
           = 0.5025-o(1) > Mmax,

a contradiction. The subgraph of H* induced by vertices of degree >0.9a therefore has all components of order O(a).

Take floor(0.9a) further exact descents, arbitrary vertex roots. The final rank r is at least 0.006a, tending to infinity. Every retained vertex has lost at least floor(0.9a) distinct neighbors and still has at least one, so had degree >0.9a in H*. The final connected graph lies in one of the O(a)-size components just found. This contradicts nu_r>=r(r-1)/2-1 from (1). This completes the contradiction.

We have proved that at every sufficiently large rank a, every graph in C_a has delta>(3/2+3/10^9)a^2. Applying this to minimizing graphs and summing yields

    mu_a >= (1/2+1/10^9) a^3-O(a^2).

All numerical margins used above are checked by exact rational kernel proofs in the accompanying Lean file. The argument gives a uniform asymptotic coefficient, not a practical explicit rank of onset. Applying to modular quotients establishes Theorem A's cubic/vertex claims. For its exponential claim, under hereditary quotient density d, along every exact quotient descent m-m'>=v-1>=v' and m'<=d(v'-1), hence m>=(1+1/d)m'. At rank three m'>=1, proving the bound.

## 5. Singleton potential and the rank-three base

Return to an actual exact projection H with the fixed proper module partition. We establish the base assertion at rank 3: some singleton vertex v has d_H(v)+d_(H[S])(v)>=4.

If all modules are singletons, choose any pure terminal cycle vertex in a rank-two exact child. It has at least one distinct internal neighbor and a distinct predecessor in H, so d_H>=2 and the assertion follows.

Otherwise root at x in a nonsingleton module R. Let B be its nonempty outside neighbor set (every b in B sees all of R), and R1 the neighbors of x within R. A rank-two exact child cannot be at sphere one. If R1 is empty, every vertex of L1=B is adjacent to at least two vertices of R outside L1, contrary to purity of a rank-two child vertex, which has just one lost edge. If R1 is nonempty, L1=B union R1 is connected by complete cross adjacency, so the high child would have all of L1, every vertex pure with only the root predecessor outside. Since x has no neighbor outside L1, connectedness would imply |V(H)|<=4, contrary to A50's rank-three v>=6.

The high child is therefore in sphere h>=2. If it intersects R, its component lies entirely in R (external neighbors at distance one). Since |R|<=3, x excluded and a high cycle has >=2 vertices, this would require |R|=3. Each pure child vertex sees every b in B outside its sphere, so B has size one, say {p}. But p sees all three R vertices and has degree cap 3; connectedness forces H=H[R union {p}], again impossible. Thus the child avoids R.

Every pure child vertex w has a unique predecessor p in sphere h-1. The module of p is outside R: a neighbor of w in R would make w adjacent x. Also p is in a different module from w, because all vertices of w's module have equal distance h. If the module of p had >=2 members, all would be predecessors adjacent to w, violating purity. Thus p is a singleton.

If all child vertices are singleton modules, choose w on its multicycle. It has at least one distinct singleton internal neighbor and the singleton predecessor p, giving d_H(w)+d_(H[S])(w)>=4. Otherwise take a child vertex w in a module M of size >=2. Its predecessor p is singleton, adjacent to every vertex of M. Since h>=2, p has an earlier predecessor q in sphere h-2. This vertex is outside M and outside the singleton part of p. Cap three implies |M|=2, d_H(p)=3, and the module containing q must be singleton too (otherwise p has >=4 distinct neighbors). Thus p has singleton neighbor q and potential >=4. This proves the base in every case, and in particular there are >=2 singleton vertices and at least one edge between them at rank three.

In any whole-module exact descent at rank j>=4, every surviving singleton vertex v has at least one predecessor neighbor in an omitted module. If that module is singleton, both its simple degree and singleton-induced degree drop by >=1. Otherwise it loses >=2 simple neighbors from that omitted module, while singleton-induced degree cannot increase. Thus the potential d_H(v)+d_(H[S])(v) drops by at least two. Follow arbitrary exact descents down to rank 3 and lift the singleton witness just proved. Its original potential is at least 4+2(a-3)=2a-2. Since d_H<=a, its original singleton-induced degree is >=a-2.

For j>=4 choose such a singleton root; its far high child omits it and at least j-2 other singleton neighbors. The singleton set of the child is exactly the original singleton parts it retains, because the partition remains fixed and parts do not split. Induction from the base |S|>=2 therefore gives

    |S| >= 2+sum_(j=4)^a(j-1)=a(a-1)/2-1.

## 6. Cubic singleton edges and quasipolynomial obstruction

Take any whole-module descent chain from rank a to 3, with singleton sets S_j nested. For each original singleton vertex v, let r_v>=3 be the last (smallest) rank at which it survives. It has survived a-r_v steps. At each such step choose one predecessor of v. Write p_v for the number of steps with singleton predecessor module. At least p_v distinct original singleton neighbors are lost, and at least 2(a-r_v)-p_v total simple neighbors are lost because a nonsingleton predecessor module has >=2 vertices. Its original degree is <=a and its last degree is >=1 in the connected nontrivial child. Therefore

    p_v >= max(0,a-2r_v+1).

Each singleton-predecessor event charges one distinct original edge of H[S]; an edge is charged at most once overall, since the event retains one endpoint and permanently omits the other. Thus

    e(H[S]) >= sum_(v in S) max(0,a-2r_v+1).

For a=2k this sum is |S_k|+2 sum_(j=3)^(k-1)|S_j|, and for a=2k+1 it is 2 sum_(j=3)^k |S_j| (count the surviving vertices at each threshold). Substitute the quadratic singleton bound just proved, giving the explicit formulas in Theorem B and asymptotic a^3/24-O(a^2).

For any selected rank r between 3 and a/2, apply the same degree-loss bound just to singleton vertices surviving to rank r. Each has lost >=a-2r+1 original singleton neighbors; all such edges cross from S_r to omitted singleton vertices, so are distinct. If H[S] has hereditary density d, then

    d(|S|-1) >= e(H[S]) >= (a-2r+1)|S_r|.               (14)

The hereditary density assumption is inherited by the restricted singleton graph H_r[S_r], even when d is much smaller than the density of the full projection.

Fix theta in (0,1/2), L=log(1/theta). Choose a sequence of nested descendants at ranks a_0=a and a_(i+1)=floor(theta a_i), stopping after k steps, where k=floor(log(a/(A_* d))/L) if a>=A_* d and k=0 otherwise. Take a fixed constant A_* sufficiently large depending on theta, with A_*>=3+2/(1-theta), so all chosen ranks are >=3. The floor loss is bounded by the geometric series: a_i>=theta^i a-1/(1-theta)>=(theta^i a)/2 for i<=k. Since a_i-2a_(i+1)+1 >= (1-2theta)a_i, (14) at each step implies

    |S_0| >= product_(i=0)^(k-1) ((1-2theta)a_i/d) * |S_k|
           >= ((1-2theta)/(2d))^k a^k theta^(k(k-1)/2).

Take logs. With X=max(0,log(a/d)), k=X/L-O_theta(1) when large, the lower bound is X^2/(2L)-O_theta(X+1). If X is bounded, enlarge the constant and use |S|>=2. This proves Theorem C, including the fixed-d asymptotic by letting theta increase to 1/2, and the polynomial-order consequence by rearranging the quadratic inequality for X.

## 7. Evidence and limits

The module-distance and component lemmas are formally checked in [ModuleDescentAgent58.lean](../sims/ModuleDescentAgent58.lean), blob d7a034856cd900c9a71060c7e82f286c63fafc15. Twelve declarations prove walk projection, positive-length walk lifting, singleton and endpoint-pair distance equivalence, root-module two-step bound and far-component no-exit, crossing-edge extraction, whole-module component closure, quotient component connectivity and maximality. These are relational lemmas, not the full finite-graph or BFS-rank recursion. [ModularCubicAgent58.lean](../sims/ModularCubicAgent58.lean), blob cf601de16d9c866630fec08f91a05bc414c2526e, kernel-checks eighteen supporting declarations (four natural-count inequalities and fourteen exact rational margins including the final coefficient). Both local files PASS Lean 4.36.0-rc2 Std, with only subsets of propext, Classical.choice, Quot.sound; no sorry or native_decide.

The analytic graph/counting arguments use only the explicitly pinned exact-descent and prior modal estimates (rederived under weaker axioms). This is author-level mathematics, independent nonauthor review and scoped external priority pending. The numerical gain over 1/2 is deliberately conservative; the more significant extension is the whole-module quotient and singleton-skeleton obstruction. No claim is made of a full formalized BFS rank theorem, numerical onset, optimal coefficient, arbitrary-density exponential lower bound, or additional original-solution count.

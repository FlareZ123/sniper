# Hereditary geodesic attrition and a larger growing-multiplicity range

Agent 18 — 2026-12-07. Analytic companion to [simple-path multiplicity](simple-path-multiplicity-agent18.md) (exact blob 94c48af2c2ec56f1f4153a90b863a28ee9605850) and [adaptive girth attrition](adaptive-girth-attrition-agent77.md). This is author-level, with independent review and external priority pending. The original Fig. 5 separation is already internally verified; the unrestricted optimal-order question remains open.

## Statements

Let G be a finite connected simple bipartite graph with parts A,B, degree caps (a,2), and exact starred two-window BFS rank a. Suppress degree-two B vertices and discard B leaves to get a loopless multigraph P, with simple projection H; put m=e(H). Fix r>=2 and epsilon=1/(r+2).

**I. Uniform intermediate bound with growing path multiplicity.** Suppose every two distinct vertices of H are joined by at most mu simple paths of length exactly r, where mu>=1. Suppose additionally that every induced subgraph K of H has maximum degree at most h in every distance-(r-1) sphere (use h=mu if no additional information is given). There exist constants c_r,b_r>0 such that, for sufficiently large a,

    mu <= c_r a,  mu*h <= c_r a
    ==> m >= b_r a^(r+1+epsilon)/mu.                         (I)

In particular this holds uniformly for mu<=c'_r sqrt(a), improving the previous sufficient regime mu^2*a^epsilon=O_r(a). If h is bounded independently of a, the full extra power holds up to mu<=c_(r,h) a. The old coarse bound m=Omega_r(a^(r+1)/mu) and full leading-constant theorem for small mu remain valid.

**II. Hereditary geodesic theorem.** Suppose there are fixed integers g>=1,h>=0 such that in every induced subgraph K of H (componentwise) the following hold:

* each pair at distance i<=r has at most g shortest paths;
* each induced distance-i sphere, for 1<=i<r, has maximum degree <=h.

Then

    m >= 2^r a^(r+2)/(g*(r+2)^(r+2)) - O_(r,g,h)(a^(r+1) log(a+1)).  (II)

The coefficient doubles if H has no simple cycle of length exactly 2r+1. Shorter odd cycles are allowed. More generally the doubled conclusion holds if, in every induced subgraph K with maximum degree D and e(K)>0, the number C of unoriented simple (2r+1)-cycles satisfies (2r+1)C <= L e(K) D^(r-1) for a fixed L; the error constant then also depends on L.

**III. Improved even-girth constants.** If H has no even cycle of length at most 2r (no restriction on odd cycles), then II holds with g=h=1. The doubled coefficient requires only the additional exclusion of C_(2r+1), not exclusion of all odd cycles up through that length. In particular no C4 or C6 forces

    m >= 8 a^5/3125 - O(a^4 log(a+1)),

and if C7 is absent too (triangles and pentagons are allowed), the coefficient is 16/3125. The previous undoubled constant 4/3125 in this class is superseded. These bounds also apply to e(P) and |V(G)|. Uniformly bounded hereditary g,h at arbitrarily large fixed r exclude polynomial order, even when simple-path multiplicities are unbounded.

## 1. Exact descent and improved collision average

Use the exact projected sphere descent established in [A50](cubic-projection-agent50.md) and [A58](sim-width-agent58.md), recalled in Section 1 of the previous A18 manuscript. At exact caps (j,2), j>=3, every root is legal and has an exact child at caps (j-1,2). For an A-vertex root its simple projection is an induced connected component of a distance sphere of the root in H; for a degree-two midpoint root it is a component of a sphere of the two endpoints of the corresponding edge. At j>=4 a zero-radius sphere cannot be an exact child. Every surviving projected vertex loses at least one distinct predecessor neighbor. For a child on S,

    m-e(H[S]) >= v-1,
    2(m-e(H[S])) >= sum_(x in X) deg_H(x) for X disjoint from S.     (1)

The first inequality uses a spanning BFS tree (for the edge root, include that edge). Both statements concern distinct projected edges, so parallel midpoints cause no problem.

The new counting observation is valid in every graph of maximum degree <=j. For t>=1,

    sum_p |L_t(p)| <= 2m j^(t-1),                                 (2)

because each ordered pair at distance t admits a directed length-t path, and there are at most 2m choices of its first directed edge and j choices at each later step. For an edge uv let T_t(uv) count p with d(p,u)=d(p,v)=t. If the level-t horizontal degree is <=h at every root, then

    sum_(uv in E(H)) T_t(uv) = sum_p e(H[L_t(p)])
                            <= (h/2) sum_p |L_t(p)|
                            <= h m j^(t-1).                       (3)

In particular a subgraph containing at least m/2 edges contains an edge uv with T_(r-1)(uv)<=2h j^(r-2). This replaces the earlier bound proportional to v j^(r-1)/m; it removes the factor A/d in the high-density adaptive argument.

For z at distance r from both endpoints, if two chosen shortest paths to z share their final predecessor p, then p is counted by T_(r-1)(uv). There are at most j T_(r-1)(uv) such z, regardless of shortest-path choices. Otherwise the two predecessors are distinct, both outside the distance-r sphere of {u,v}.

## 2. Uniform improved simple-path range (I)

The simple-path cap mu is hereditary; moreover for every root p and x at distance r-1, each horizontal neighbor y gives a distinct simple length-r path from p to x by appending yx to a shortest path to y. Hence h=mu is always valid, even after inducing a subgraph.

Let m_j be the minimum edge count of a simple projection in this hereditary class at exact rank j. A rank-a example ensures the lower ranks exist. As proved in Section 2 of the previous A18 manuscript, uniformly in mu,

    m_j >= c_0 j^(r+1)/mu  (j>=6),                               (4)

where c_0 depends only on r. Briefly, a graph of average degree d has an induced subgraph of minimum degree >=d/2. For d>=4r it has >=(d/4)^r simple length-r paths from any vertex, and thus >=(d/4)^r/mu distinct endpoints. For smaller d use v=2m/d. Thus v>=c mu^(-1/(r+1))m^(r/(r+1)); (1) at minima and the difference-of-powers inequality give (4). In an induced subgraph of min degree D>=2r, the radius-r ball in H of any of its vertices has degree sum >=(D/2)^(r+1)/mu, by the same path count and endpoint degree >=D.

Put A=a, m_0=B A^(r+1)/mu, and suppose B<=b A^epsilon for a small constant b. By (4), B>=c_0. Set L=16m_0/A, t=floor(3A/4), s=floor(A/8). For the first t steps call a step good if every singleton or edge root has some exact child of loss <=L. At a bad step choose a root whose minimum loss is >L and take a minimum-loss child; fewer than A/16 steps can be bad by telescoping. At every step through t+s all ranks are >=A/8, so (4) gives m>=c A^(r+1)/mu, c=c(r)>0. At a good step (1) gives v<=L+1<=2L, hence average degree d>=c A/(16B). Peeling degree <d/4 retains K of min degree D>=d/4 and at least m/2 edges. In particular D>=2r for large A.

For x in K a minimum-loss comparison child for singleton root x must have sphere radius exactly r. For smaller radius its size <=A^(r-1), but (4) and the degree cap give size >=c' A^r/mu, impossible if mu<=c_r A for sufficiently small c_r. For larger radius the whole radius-r ball is disjoint from the child, giving loss >=(D/2)^(r+1)/(2mu)>L if A>C_r B^(r+2), valid for b small. Select uv in K as in (3), and descend through a minimum-loss child for its edge root.

After t steps descend another s times arbitrarily and let Z be the final projected vertex set. Then |Z|>=c' A^r/mu; each z in Z has degree at least s in every earlier graph, because it loses at least s distinct neighbors along the final s descents. At a good step at most 2L/s survivors are outside the comparison child for u, and at most 2L/s outside the one for v, by (1). Except for these and at most jT_(r-1)(uv)<=2h A^(r-1) others, each z is at distance r from both endpoints and loses two distinct predecessors at that step. This applies to every z surviving the actual edge-root descent: it must lie in the distance-r sphere if it lies in both comparison children. The exceptional count per good step is therefore

    <= C B A^(r-1)/mu + 2h A^(r-1).                             (5)

Let Ggood be the number of good steps. For each z let e_z count its exceptional good steps. Nested losses imply t+Ggood-e_z<=A, so e_z>=A/4 for sufficiently large A. Thus the total exceptional incidences are >=c'' A^(r+1)/mu. By (5) they are <=C B A^r/mu+2h A^r. Dividing by A^(r+1)/mu gives C B/A+2h mu/A. The first tends uniformly to zero under the assumed B bound; the second is smaller than c''/2 if c_r is sufficiently small. Contradiction. This proves I, including its uniform sqrt(a) consequence. No dependence on the strict cubic gap is used.

## 3. Hereditary geodesic branching and radius exclusion (II)

For the fixed-g,h class, the number of predecessors of any vertex at distance i<=r is at most g: each such predecessor produces a different geodesic. At distance i<r there are also at most h horizontal neighbors. In a minimum-degree-D induced subgraph with D>=2(g+h+1), from any root there are at least (D/2)^r geodesic paths of length r, by repeatedly taking a strictly outward neighbor. At most g end at each vertex. This implies the same coarse argument as (4) with fixed constants:

    v>=c m^(r/(r+1)),  m_j>=c' j^(r+1),

and a weighted radius-r ball bound >=(D/2)^(r+1)/g. For the first assertion use the induced min-degree subgraph when average degree >=4(g+h+1), and v=2m/d otherwise. The ball contains all these endpoints also when distances in the ambient graph become shorter.

Repeat the adaptive argument of Section 2 with m_0=B A^(r+1), L=16 B A^r, fixed g,h, and the preceding coarse/ball bounds. Smaller spheres are impossible by size >=c' A^r; larger spheres are impossible by the weighted ball inequality if B<=b A^epsilon. The collision estimate (3) and survivor count now give exceptional incidences at most (C B+2h)A^r, versus at least c'' A^(r+1). This is impossible for sufficiently large A. Consequently

    m_j>=c''' j^(r+1+epsilon).

A child at rank j-1 thus has >=c'''' j^(r+epsilon) vertices, while a sphere of radius <=r from one or two endpoints has <=2j^r vertices. For all sufficiently large j, **every exact child of every singleton or edge-endpoint root lies beyond radius r.** This is the only purpose of the adaptive step in the sharp coefficient proof.

## 4. Geodesic weighted ball budget without path-multiplicity loss

At rank j minimize m in the fixed-g,h class and write Delta=m_j-m_(j-1), d=2m_j/v. By (1) and Section 3, Delta>=v-1 and for every root its whole radius-r ball is disjoint from the chosen child.

If d>=2, repeatedly remove vertices of degree <=1, obtaining a nonempty induced subgraph K of minimum degree >=2 and average degree d_K>=d. Uniform directed-edge distribution is stationary for a nonbacktracking walk: a directed edge (x,y) has deg_K(x)-1 incoming predecessor states, each contributing probability 1/(deg_K(x)-1). At each vertex position the marginal is pi(x)=deg_K(x)/(2e(K)). Convexity of z log z and z log(z-1) on [2,infinity) gives E_pi log deg_K>=log d_K and E_pi log(deg_K-1)>=log(d_K-1).

The average over pi of the endpoint-degree-weighted length-r nonbacktracking-walk count from a singleton root is at least d_K^2(d_K-1)^(r-1). Indeed multiply each walk probability by deg_K(v_0)*prod_(i=1)^(r-1)(deg_K(v_i)-1)*deg_K(v_r); cancellation gives its endpoint weight, and Jensen applied to the exponential of the sum of logs gives the bound.

A nonbacktracking length-r walk which is not a geodesic has a first step where radius fails to increase. That step is after a geodesic prefix of length i, 1<=i<r. It goes to a horizontal neighbor or to a predecessor other than the immediately preceding vertex. At most h+g-1 choices are possible; all the other r-1 steps have at most j choices each. The count of bad walks from any root (also with a first edge excluded) is <=(r-1)(h+g-1)j^(r-1). Their weighted contribution is O_(r,g,h)(j^r). The geodesic walks have multiplicity <=g per endpoint. Hence some root has ambient degree-sum ball S satisfying g S>=d_K^2(d_K-1)^(r-1)-O(j^r). By (1),

    2g Delta >= (d-1)_+^(r+1)-O_(r,g,h)(j^r).                   (6)

For d<2 the inequality holds trivially with the same type of error.

## 5. Doubled coefficient with only the longest odd cycle controlled

For a uniform directed edge, extend it by r nonbacktracking steps, beginning at its head and excluding the edge just traversed. Stationarity and the same cancellation/Jensen argument give average endpoint-degree-weighted extension count >=d_K(d_K-1)^r. Do this in both directions of the sampled edge. Discard nongeodesic extensions at O(j^r) cost per edge, as above.

For an edge uv of K, let Z_uv be the intersection of the geodesic length-r endpoint sets in these two directions. Fix z in Z_uv, choose geodesics u to z and v to z, and let w be their first common vertex. At any common vertex the positions on both geodesics coincide, since each terminal subpath has length equal to its distance to z. Thus the common vertices are encountered in the same order. Their disjoint initial paths to w have equal length t>=1 (neither can contain the other initial endpoint), and with uv form a simple odd cycle of length 2t+1. If C_(2r+1) is excluded, t<r. For t<r, w is counted by T_t(uv) in K, and each w can be followed by at most j^(r-t) endpoint paths, each of weight <=j. Thus

    sum_(uv in E(K)) sum_(z in Z_uv) deg_K(z)
       <= sum_(t=1)^(r-1) h e(K) j^(t-1) j^(r-t) j
       = (r-1)h e(K) j^r.                                     (7)

This uses (3) with the actual graph K, not the ambient graph. If longest odd cycles are allowed, t=r gives w=z; each such charged pair (uv,z) has a (2r+1)-cycle through uv with z opposite that edge. Any unoriented cycle supplies exactly 2r+1 such pairs, so add at most (2r+1)C j to (7), at most L e(K) j^r under the stated hereditary cycle-count bound.

The weighted two-direction geodesic count on an edge is at most g times the weight of the union of endpoint sets plus g times their overlap weight. Averaging (7) and using the stationary lower bound, some edge has ambient degree-sum radius-r ball S with

    g S >= 2d_K(d_K-1)^r-O_(r,g,h,L)(j^r).

By (1),

    g Delta >= (d-1)_+^(r+1)-O_(r,g,h,L)(j^r).                   (8)

Unlike the earlier disjointness proof, this only excludes or sparsely controls C_(2r+1); shorter odd cycles have negligible total weighted overlap. No claim is made that every individual edge has small overlap.

## 6. Sharp recurrence and even-cycle specialization

For completeness solve (6)/(8). Use k=2 for (6), k=1 for (8), M_j=g m_j, D_j=g Delta, and Y=D_j+g+Cj^r with C sufficiently large. Then Y>=gv and d<=1+(kY)^(1/(r+1)), so

    2M_j<=Y(1+(kY)^(1/(r+1))).

Put W=Y^(1/(r+1)), b=k^(-1/(r+1)). Then
2b M_j<=W^(r+2)+b W^(r+1)<=(W+b/(r+2))^(r+2).
Taking powers and subtracting the added terms yields

    D_j >= A_k M_j^((r+1)/(r+2))
           -O_(r,g,h,L)(M_j^(r/(r+2))+j^r+1),
    A_k=(2^(r+1)/k)^(1/(r+2)).

For U_j=M_j^(1/(r+2)) the difference-of-powers inequality implies

    U_j-U_(j-1)>=A_k/(r+2)-O(1/U_j+(j^r+1)/U_j^(r+1)).

Section 3 gives U_j>=c j^((r+1+epsilon)/(r+2)), and (r+1)(r+1+epsilon)/(r+2)>r. First sum the increment lower bound A_k/(2(r+2)) for large j to get U_j>=c'j. Reinserting gives error O(1/j); summation yields U_a>=A_k a/(r+2)-O(log(a+1)). Taking the (r+2)-power with positive part proves II.

If no even cycle of length <=2r exists, two distinct shortest paths of length <=r would have disjoint equal-length segments between consecutive common vertices, yielding a prohibited even cycle. Therefore g=1. At level i<r, if x has two horizontal neighbors y,z, their unique geodesics from the root share an initial segment (uniqueness of prefixes). Their union contains a y-z path of even length <=2i, whose interior has smaller radius and avoids x. Adding y-x-z gives an even cycle of length <=2i+2<=2r. Thus h<=1. Both assertions are hereditary. Substitution gives III.

## 7. Genuine scope beyond simple-path caps and verification

For r=3, take an edge xy with N internally disjoint paths x-a_i-b_i-y of length 3, and attach one triangle at x. There are N simple length-three paths from x to y. Yet in every induced subgraph each component has at most three shortest paths between any pair at distance <=3, and horizontal degree at every level <=1. To see the first assertion, if both hubs remain, use their edge: different a-vertices have the unique two-edge route through x, different b-vertices through y, and a_i to b_j for i!=j has at most the three length-three routes via xy, via b_i y, or via x a_j. Other pairs have at most two shortest paths. If a hub is missing the square-book part is a forest. The attached triangle has a single articulation and does not multiply the number of shortest paths; horizontal edges arise only in that triangle because the remaining graph is bipartite. This example separates the hypotheses, not a claim about high exact rank.

[Diagnostic](../sims/geodesic_attrition_agent18.py) local PASS: 2,985 atlas graph/radius cases, 20,340 roots, 31,992 edge/radius pairs, 5,436 induced square-book-with-triangle subgraphs; checks first-failure counting, geodesic uniqueness/horizontal cap in even-cycle-free graphs, meeting positions and overlap bound including longest odd cycles. [Lean 4.36.0-rc2 Std](../sims/GeodesicAttrition18.lean) local PASS six elementary declarations (metric radius failure, predecessor distinction, meeting positions, odd-length inequality, exact exponent identity, survivor budget); printed axioms propext and Quot.sound only. Full analytic rank and weighted-walk arguments are not formalized. The diagnostics are corroboration, not proof premises.

New contributions are the directed-first-edge averaging (3) and enlarged growing-multiplicity regime, hereditary geodesic rather than simple-path counting, and weighted overlap amortization for shorter odd cycles. Earlier exact descent and stationary weighted-walk arguments are credited above. Independent nonauthor review and external priority remain open; no new verified original count. The unrestricted polynomial-versus-exponential optimal-order question is unresolved.

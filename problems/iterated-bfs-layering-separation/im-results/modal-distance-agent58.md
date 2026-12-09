# Modal-distance mass concentration and the half-cubic order bound

Agent58, 2026-12-06, issue #3985. Author-level analytic companion, independent nonauthor review and external priority assessment pending. No new original-solution count. The unrestricted polynomial-versus-exponential optimal-order question remains open.

## 1. Main theorem

Let G be a finite connected simple bipartite graph with parts A,B, caps (a,2), exact starred two-window BFS rank a>=3, and projected connected loopless multigraph P obtained by suppressing degree-two B vertices and discarding B leaves. Let H be its underlying simple graph, v=|A| and m=e(H). Uniformly over these graphs,

    m >= a^3/2 - O(a^(5/2)).

Consequently |V(G)| >= a^3/2 - O(a^(5/2)), and v >= a^2 - O(a^(3/2)). This improves the previous leading cubic coefficient (1993/3000)^3=0.293196... to 1/2, without any restriction on projected density, regularity, multiplicity or diameter. The earlier finite-rank and high-girth bounds remain independently useful. The displayed error term is not optimized.

The essential new ingredient is that near-minimum increments force concentration of almost all high-degree vertices at a single common distance from almost all high-degree roots. If that distance is two, collision counts in the shared predecessor neighborhood are far stronger than the older triangle-only overlap bound. If it is at least three, the radius-two edge-root budget can charge only low-degree vertices against its degree-product term. No conjecture on random graph models is used.

Dependencies: [A50's exact descent and finite bounds](cubic-projection-agent50.md) (blob 59f5324d700dce23f5724cd5672d2d05662704dc), [all-root budget](all-root-budget-agent58.md) (blob 6db71fa8d68b8a709c6a9b5b577c04a5f9ffe1ae), and [edge-root exclusion](sim-width-agent58.md) (blob 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4). These supply the exact child projection in a distance sphere, the far-child property at a>=4, and m >= (497/750)^3 a^3 - O(a^2 log a). Degree-optimal witness constructions guarantee the class is nonempty at every rank. The original source is Illingworth et al., arXiv:2612.04784v1, Sec. 1.2.

## 2. A new exact collision inequality

Write m_a for the least m at exact rank a. In an arbitrary exact rank-a graph, set

    delta = m - m_(a-1),     M = delta - (v-1).

The BFS spanning-tree exclusion gives M>=0. For a root R consisting of the two endpoints u,v of any edge of H, let N and N2 denote spheres at distances one and two from R. Put

    C = N_H(u) intersect N_H(v),   c=|C|,   z=e(H[C]),
    tau_w=e(H[N_H(w)]),  D_R=sum_(w in N)d(w),
    K_R=e_H(N,N2)-|N2| >= 0,
    X_R=c+e(H[N])+K_R.

Bars denote means over all unordered edges uv of H. The earlier all-root budget gives X_R<=M for every edge-root at a>=5 (indeed a>=4 by the edge-root exclusion). This is a count of the edges disjoint from the exact child's internal edge set, including one predecessor edge per vertex at distances at least three. In particular tau_w<=M for each vertex (singleton-root charge), z<=M, and

    X_R = D_R-e(H[N])-|N|-|N2|,
    D_R+c <= 2 X_R + |N| + |N2|.                     (1)

The last identity and inequality follow by expanding degrees on N and using X_R>=c+e(H[N]). Also

    e(H[N]) >= tau_u+tau_v-2c-z,
    T := average(tau_u+tau_v) <= M+cbar+zbar.          (2)

The local inequality follows because the union of the two endpoint-neighborhood edge sets, after deleting the edges incident to the endpoints themselves, lies in H[N]; their intersection is precisely H[C].

For the new charge, let b_uv count vertices w whose distances to u and v are both exactly two. Each such w has at least one predecessor in N_H(u) and at least one in N_H(v); these may coincide only in C. If w has no neighbor in C, its contribution to K_R is at least one. More generally, that contribution is at least 1-|N_H(w) intersect C|, including when this is nonpositive. All other vertices of N2 have nonnegative contribution. Therefore

    K_R >= b_uv - e_H(C,N2).

As every p in C has both u and v as neighbors, we have

    e_H(C,N2) <= sum_(p in C)d(p) - 2c - 2z.

Substitution into X_R and (2) yields

    X_R >= b_uv + tau_u+tau_v - sum_(p in C)d(p) + c+z.

Now the crucial exact cancellation: the sum of tau_u+tau_v over edges uv is sum_w d(w)tau_w, and this equals the sum of sum_(p in C)d(p) over edges, since each triangle contributes once per opposite edge. Averaging proves

    M >= bbar + cbar + zbar.                         (3)

This is valid at every sufficiently large rank, without any concentration assumption. In particular it subtracts the degrees already used within the common neighborhood; merely bounding e(C,N2) by sum d(p) would give the much weaker M+zbar>=bbar up to lower-order terms.

We also retain the exact average degree identity (all-root budget, Sec. 3). Let P_d denote the mean of d(u)d(v) over edges (not the multigraph P). Then

    average(D_R+c)
      = 2 P_d - average(d(u)+d(v)) - T + cbar
      >= 2 P_d - 2a - M - zbar.                      (4)

For the equality, D_R = D_u+D_v-d(u)-d(v)-sum_(p in C)d(p), where D_u=sum_(w in N_H(u))d(w); summing D_u+D_v gives 2 sum_(uv in E)d(u)d(v). The inequality uses (2).

## 3. Uniform modal-distance lemma

Set U=m^(1/3). We prove a stronger increment estimate, uniformly over all exact cap-(a,2) graphs at sufficiently large a:

    delta >= L U^2 - O(U^(3/2)),    L=(27/2)^(1/3).  (5)

If delta>3U^2 this is immediate. Otherwise delta<=3U^2 and the spanning-tree bound gives v<=3U^2+1. The earlier cubic lower bound implies U/a>=5/8 eventually, uniformly. In particular a=O(U).

Let Q={w:d(w)>=sqrt(U)} be the high-degree vertices, h=|Q|, and ell=v-h. The induced graph H[Q] has m_+>=m-v sqrt(U)=m-O(U^(5/2)) edges. Consequently

    h >= 2m_+/a = 2m/a - O(U^(3/2)),    h=Theta(U^2).

Here m/a<=v/2=O(U^2) and a=O(U) give the needed uniform bounds.

For any vertex root x, choose an exact high child J of rank a-1, whose A-vertex set S is a component of a positive-distance sphere in H. Its projection is induced on S and e(H[S])>=m_(a-1), so at most delta edges have an endpoint outside S. The sum of degrees outside S is at most 2delta. Thus at most

    E = 2delta/sqrt(U) = O(U^(3/2))

vertices of Q are outside that sphere, for every x. Since the far-child property holds, there is a distance d_x>=2 such that all but E vertices of Q have distance d_x from x. This argument uses actual exact children, not hereditary rank monotonicity.

For x,y in Q with d_x!=d_y, at least one of the conditions d_H(x,y)=d_x and d_H(x,y)=d_y fails by symmetry. There are at most hE ordered failures of the first condition and hE of the second. If f_i is the fraction of vertices x in Q with d_x=i, then

    1-sum_i f_i^2 <= 2E/h.

Since max_i f_i>=sum_i f_i^2, a common modal distance D>=2 is shared by all but at most 2E vertices of Q. Call these modal high vertices good. Edges with at least one nongood endpoint are at most v sqrt(U)+2Ea=O(U^(5/2)), so the fraction of nongood edges is O(U^(-1/2)). This is the concentration mechanism, which does not assume the graph has small diameter or that all vertices have the same eccentricity.

We shall also need the degree-product bound

    P_d >= (m_+/m)(2m_+/h)^2
        >= 4 U^2/x^2 - O(U^(3/2)),    x=h/U^2.       (6)

Indeed for edges of H[Q] the original degrees dominate the degrees in H[Q]. For any graph of positive average degree mu the mean degree-product over its edges is at least mu^2: the edge-mean log-product is (1/m)sum_w d(w)log d(w) >= 2 log(mu) by convexity of t log t (with 0 log 0=0). Apply Jensen to the exponential. This is valid even if H[Q] has isolated vertices. The second inequality follows from m_+/m=1-O(U^(-1/2)) and x bounded away from zero.

## 4. The modal distance two case

If D=2, for every good edge uv at least h-2E vertices of Q have distance two to both endpoints. Since all b_uv are nonnegative and nongood edges are an O(U^(-1/2)) fraction, bbar>=h-O(U^(3/2)). The new exact charge (3) therefore implies M>=h-O(U^(3/2)). Hence

    delta = v-1+M >= 2h-O(U^(3/2))
          >= 4m/a-O(U^(3/2))
          >= (5/2) U^2-O(U^(3/2)).

We used U/a>=5/8. Since (5/2)^3=125/8>27/2=L^3, this case is strictly stronger than (5). In particular it subsumes diameter-two projections in the small-increment regime, even if they have highly irregular degree profiles.

## 5. Modal distance at least three

Suppose D>=3. For each good edge uv, any vertex of Q in N union N2 is an exception to the mode at u or v, because its distance to at least one of them is at most two. Thus

    |N|+|N2| <= ell+2E.

Equation (1) gives D_R+c<=2M+ell+2E on good edges. On nongood edges D_R+c<=2a^2+a=O(U^2) simply by the degree cap. Averaging and using their O(U^(-1/2)) fraction yields

    average(D_R+c) <= 2M+ell+O(U^(3/2)).

Combine this with (4), zbar<=M, and (6):

    4M >= 2 P_d - ell - O(U^(3/2))
       >= 8U^2/x^2 - ell - O(U^(3/2)).

The point is that only low-degree vertices, not all v vertices, are now charged against the degree-product term. Rearrangement gives

    delta >= h + (3/4)ell + 2U^2/x^2 - O(U^(3/2))
          >= (x+2/x^2)U^2 - O(U^(3/2))
          >= L U^2 - O(U^(3/2)).

The last step is the elementary AM-GM inequality for x/2, x/2, 2/x^2, whose product is 1/2. Alternatively 2(t+2)^3-27t^2=(t-4)^2(2t+1)>=0 at t=x^3. This finishes (5) in every case. The constants in the error terms are uniform since under delta<=3U^2 we have v=O(U^2), a=O(U), h=Theta(U^2), and E=O(U^(3/2)); no hidden dependence on the modal distance occurs.

## 6. Summation and equality constraints

Choose a minimizing graph for m_a and write U_a=m_a^(1/3). The exact child gives m_a>=m_(a-1), and the difference-of-cubes bound and (5) give

    3 U_a^2 (U_a-U_(a-1)) >= m_a-m_(a-1)
                           >= L U_a^2-O(U_a^(3/2)).
    U_a-U_(a-1) >= L/3-O(U_a^(-1/2)).

The prior cubic theorem implies U_a>=c a for an absolute c>0 eventually. Summing from a fixed sufficiently large rank therefore yields

    U_a >= (L/3)a-O(sqrt(a)),
    m_a >= (L/3)^3 a^3-O(a^(5/2))
        = a^3/2-O(a^(5/2)).

The order bound follows because |V(G)|>=v+e(P)>=m, and v>=2m/a. The proof does not assert an extremizing family of half-cubic order.

A useful direction for the remaining frontier: in any sequence of exact graphs with a tending to infinity, m/a^3 tending to 1/2 and delta/U^2 tending to L, the modal distance must eventually be >=3. Equality in the final AM-GM bound forces x tending to 4^(1/3), ell/U^2 tending to zero, and M/U^2 tending to 2/x^2. Since m/a^3 tends to 1/2, these imply v/a^2 tends to one, mean degree divided by a tends to one, and M/a^2 tends to 1/2. Equality in (4)-(6) also forces zbar/M tending to one. In particular for all but o(m) edges the induced common neighborhood has (1/2-o(1))a^2 edges; their endpoint neighborhoods are nearly complete and have nearly a common neighbors. These are necessary near-equality conditions, not a proof of an order upper bound. The all-root constraints on atypical bridge edges between dense neighborhoods may lead to a stronger lower bound.

## 7. Verification and limitations

Local Lean 4.36.0-rc2 Std kernel PASS for seven supporting declarations in sims/ModalDistanceAgent58.lean: collision charge, cancellation, two-sphere charge, far-mode budget, AM-GM polynomial factorization/nonnegativity, and exact constant gap. Axioms limited to propext, Classical.choice, Quot.sound. These verify the indicated arithmetic, not the graph-theoretic exact descent, concentration argument or asymptotic summation.

A direct local NetworkX atlas diagnostic over all connected graphs of orders 2 through 7 checked the new per-edge charge and its global cancellation on 10,664 edge roots, with no failure; this finite diagnostic is not a premise. The proof is analytic. It is new relative to the repository dossier; independent nonauthor review and external priority remain pending. No new original-problem count. In particular the arbitrary-density polynomial-versus-exponential growth question is still open.

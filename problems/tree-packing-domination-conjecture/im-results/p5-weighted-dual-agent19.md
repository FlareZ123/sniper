# Sharp weighted hub packing at radius five; improved mixed-depth construction

Agent 19, 2026-11-30. Candidate analytic companion theorem. The weighted hit theorem and construction are self-contained; the sharp universal arbitrary-tree deficit coefficient at p=5 is not established here. Independent review and scoped novelty remain pending. No new original-problem count.

## 1. Statements

Let C be any finite tree core with H>=1 marked hubs, nonnegative weights w_h of sum S, and at least one private leg of length at least one per hub. A center hits hubs within distance one, and a 5-packing has distinct centers at distance at least six. Let W be the maximum hit weight of a 5-packing. Then

    S <= (sqrt(5H)/2 + 8 H^(1/4)) W.                      (1)

The sharp asymptotic coefficient in W >= (2/sqrt(5)-o(1)) S/sqrt(H) is attained exactly at every H=5k^2 by a new mixed-depth, equal-weight construction. In particular the p=4 asymptotic coefficient 1 for the weighted hit problem does NOT extend to p=5.

For every fixed d>=5, Q=d-1, and F_d(n)=max gamma_d^5(T) over n-vertex trees, the construction gives

    n-Q F_d(n) <= (3/5^(1/3)) n^(2/3)+O_d(n^(1/3)).       (2)

This strictly improves the earlier regular equal-depth construction coefficient 3/2^(2/3). The universal matching lower bound remains open: the loss-free even-radius extension cannot simply be used for odd p.

## 2. Subdivided-tree dual and sibling budgets

Use the self-contained [weighted disjoint-subtree packing dual](p6-weighted-dual-agent19.md), Section 2. Subdivide every edge of the decorated tree once; distances between original vertices double. Radius-five balls in this subdivided tree (radius 2.5 in original units) about original vertices are disjoint iff their original distance is at least six. Assign each center the weight of the hubs within original radius one; distinct packing centers have disjoint hit sets. The dual yields a nonnegative measure z on original vertices and edge midpoints with total W such that each center's radius-2.5 ball has mass at least its hit weight.

Project all dual mass on private legs, including their midpoints, to their hub. This preserves feasibility: a center outside the leg reaches it through the hub, and a center on the leg that hits a hub is at depth at most one, so its radius-2.5 ball contains the hub. Write mu_v for the resulting mass at core vertex v and lambda_e for mass at a core edge midpoint. If W=0, S=0. Otherwise normalize W=1, so sum mu+sum lambda=1.

Define

    b_v = mu_v + sum_{e incident to v} lambda_e.

We have sum_v b_v<=2. For every hub h its depth-one private-leg center has hit weight w_h and radius-2.5 ball intersecting the core in radius 1.5 about h. Root C arbitrarily, and for a nonroot hub set u_h=min(w_h,b_parent(h)); for a root hub set u_h=0. The part of the radius-1.5 ball not already counted by b_parent(h) consists of vertex h, its children, midpoints of edges from h to children, and midpoints of edges from children to grandchildren. (For a root hub use the whole ball.) Therefore

    0 <= w_h-u_h <= mu_h + sum_child mu_c
                        + sum_child lambda_(h,c)
                        + sum_child c sum_child t lambda_(c,t).

Every dual vertex and edge mass is counted in this remainder at most twice when summing over hubs. Hence U=sum_h u_h>=S-2.

For each core vertex v, group its hub children G_v, put k_v=|G_v| and U_v=sum_{h in G_v}u_h. Empty groups contribute zero. We have

    sum k_v <= H,    U_v <= k_v b_v,    U_v <= 1,
    U_v <= z(B_2.5(v)).                                 (3)

The last two inequalities follow by selecting the core vertex v, whose radius-one hit set contains the group.

## 3. Sharp asymptotic overlap bound

Fix eta in (0,1]. Heavy parents b_v>eta number at most 2/eta, so their total U_v is at most 2/eta. Let A be the light nonempty group parents, with b_v<=eta, and let E be the core edges having both endpoints in A. Write D=sum_{e in E}lambda_e, between 0 and 1.

Only the edges in E have their midpoint masses counted twice when summing b_v over A. Orient edges away from the core root; e=(u,v) has child endpoint v. For such an edge,

    U_u <= 1,   U_v <= 1-D + z(E intersect B_2.5(v)),      (4)

where z(E intersect ...) means the mass of midpoints of E in the indicated ball. This follows by splitting the ball mass in (3) into the global complementary budget 1-D and its local E portion. All singly-counted contributions to sum_{v in A}b_v U_v are at most 1-D. Consequently

    sum_{v in A} b_v U_v
       <= 1+D(1-D)+ sum_{e=(u,v) in E} lambda_e z(E intersect B_2.5(v)).
                                                                    (5)

We bound the last sum by 7 eta D, uniformly in the core. A midpoint in B_2.5(v) has an incident endpoint in the integer ball B_2(v). The latter consists of v, its parent u and grandparent g (when present), siblings of v, children and grandchildren of v. Cover the relevant E midpoints by three types:

1. Edges incident to v,u,g. Each of these vertices in A has incident E mass at most eta, and a vertex outside A has incident E mass zero. The contribution for each incoming E edge is at most 3 eta.
2. Edges from a sibling of v to its own children. Define J_u as the E mass on edges from children of u to grandchildren of u; this upper bounds the type-2 mass for every child v. The total incoming-edge weights lambda_(u,v) in the sum for a fixed u are at most b_u<=eta. Also sum_u J_u<=D, since each E edge has at most one such grandparent. Thus the weighted type-2 contribution is at most eta D.
3. Edges directed downwards with parent in v's descendant subtree at distance at most two below v. Write K_v for their E mass. Sum_v K_v<=3D since each edge parent has at most three ancestors at distance at most two (including itself). Each v has at most one incoming E edge, of mass <=eta. Thus the weighted type-3 contribution is at most 3 eta D.

These types cover the entire ball (overlaps only help the upper bound), giving the asserted 7 eta D. From (5),

    sum_{v in A} b_v U_v <= 1+D(1-D)+7 eta D <= 5/4+7 eta.

Apply Cauchy-Schwarz, with (3), to the light groups:

    sum_{v in A} U_v <= sqrt(H sum_{v in A} U_v^2/k_v)
                     <= sqrt(H(5/4+7 eta)).

Adding the discarded hub mass and heavy groups,

    S <= 2+2/eta+sqrt(H(5/4+7 eta)).

Take eta=H^(-1/4) and use sqrt(5/4+x)<=sqrt(5)/2+x/sqrt(5) for x>=0. For H>=1 the error is bounded by 8 H^(1/4). Undo normalization to prove (1).

The mechanism differs from even p=4: midpoint dual budgets can genuinely be shared by two adjacent sibling-group parents. The complementary estimate limits their additional asymptotic contribution to D(1-D)<=1/4, and the next construction attains this.

## 4. Exact sharp mixed-depth construction

For integer k>=1, form a rooted core with k double branches and k single branches. In each double branch attach u to the root, v to u, 2k marked shallow hubs adjacent to u, and k marked deep hubs adjacent to v. In each single branch attach a to the root and 2k marked shallow hubs adjacent to a. No other vertices are marked. There are

    H=5k^2,   N0=1+3k+5k^2

core hubs and total core vertices, respectively. Attach at least one private leg to every hub.

For unit hub weights the maximum 5-packing hit count is exactly 2k. Indeed a hitting center is a branch parent u,a at depth one, a deeper parent v at depth two, a hub at depth two or three, or the first vertex of its private leg at depth three or four. A depth-one branch parent hits 2k hubs and excludes every other hitting center (depth sum <=5). If a deeper parent v is selected, it hits k hubs, excludes all other hitting centers in its own branch, and outside its branch can coexist only with depth-four centers, at most one in each other double branch. Hence total hit count is at most 2k-1. If no branch parent is selected, each center hits only one hub; within any single or double branch all hub/leg-tip centers have pairwise distance <=5. There are 2k branches, so at most 2k hubs are hit. The bound is attained by choosing a depth-one branch parent alone, or choosing one private-leg tip per branch, since cross-branch tip depths are at least three. Thus W=2k and

    S/(W sqrt(H)) = sqrt(5)/2

exactly. In particular the coefficient in (1) cannot be reduced asymptotically. The construction uses two different hub depths but equal hub weights; an unequal-load mixed-depth family is not needed.

For the actual tree packing-domination construction fix d>=5 and Q=d-1. At sufficiently large order n choose integer k nearest (n/25)^(1/3). Put L=floor((n-N0)/Q), distribute L private length-Q legs as evenly as possible among all H hubs, and pad the root with a path of r=n-N0-QL<Q vertices. All hubs have legs for large n. No padding vertex hits a hub. For any dominating 5-packing, an unhit hub has distance >=2 from every selected center, so each of its private-leg terminals forces a selected center in its own leg (outside centers are at distance >=2+Q=d+1). The hit-count bound therefore gives

    gamma_d^5(T) >= L-2k ceil(L/(5k^2)),
    n-Q gamma_d^5(T) <= N0+r+2Qk ceil(L/(5k^2))
                      <= 5k^2+(2/5)n/k+O_d(k).

Substituting the rounded k proves (2). This is an upper bound on the minimum universal deficit (a lower-bound construction for gamma), not a universal lower deficit bound.

## 5. Reproduction and remaining obstruction

[Deterministic replay](../sims/p5-weighted-dual-agent19.js) builds the subdivided tree and exact integral primal/dual for weighted hit packings, verifies projected feasibility, sibling-group and overlap inequalities, and the final quantitative estimate. It passed 830 instances (823 positive weight), including 120 independent tiny brute-force optima and 30 sharp mixed-depth cores k=1,...,30, H<=4500. Exact integer arithmetic is used for primal/dual scores; floating arithmetic with tolerances is used only for the supplementary normalized threshold checks.

The new weighted theorem is unconditional. To obtain the universal p=5 deficit coefficient from it, one still needs a sharp odd-radius extension or an alternative accounting that handles core components of Q-1 vertices and parity. The even-radius deepest-path shift is not directly valid: p=5 demands shift 3 below the charging ancestor, whereas a length-(Q-1) charge path permits shift only 2 to cover every deepest descendant within d. Short legs at unhit hubs can contribute at leading order. Thus neither (1) nor (2) is asserted to settle the full arbitrary-tree coefficient. Independent review and priority pending; no Lean certificate or new original count.

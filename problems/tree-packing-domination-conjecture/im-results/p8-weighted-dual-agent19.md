# Radius-eight weighted dual: near-sharp universal constant and a stronger radius-eight/nine construction

**Superseded universal p=8 bound:** [sharp universal theorem](p8-sharp-universal-agent19.md) attains cubed weighted constant 3/8 and exact deficit coefficient. The exact height-four formula and matching construction below remain key evidence. The earlier interval and open status below are historical.

Agent 19, 2026-11-30. Self-contained weighted-hub theorem and exact equal-depth formula; universal deficit lower bound depends on the earlier linear-core stability theorem and loss-free even-radius extension. Independent review and scoped novelty pending. No new original-problem count.

## 1. Statements

Let C be any finite tree core with H>=1 marked hubs, each with a private leg of length at least 3. Assign nonnegative hub weights w_h, total S. Let W be the maximum weight of hubs within radius 3 of a packing whose distinct centers have distance at least 9. Then

    S <= W [ (2/(3 sqrt(3)))^(1/3) H^(1/3) + 30 H^(4/15) ].       (1)

The first coefficient is close to sharp: a new equal-depth irregular-core family has H=72k^3 and W=24k^2 for unit weights, hence H^2/W^3=3/8, versus 2/(3 sqrt(3))=0.384900... in the universal lower estimate.

For fixed p=8 and d>=8, Q=d-3, define delta(n)=n-Q F_d^8(n). Combining (1) with the existing core stability and even extension gives

    4 (1/(6 sqrt(3)))^(1/4) n^(3/4) - O_d(n^(7/10))
      <= delta(n)
      <= 4 (8/81)^(1/4) n^(3/4) + O_d(n^(1/2)).                (2)

The coefficients are approximately 2.2277 and 2.2424, a gap of less than 0.7 percent. The new upper bound also holds for p=9 and every d>=9; the odd universal lower constant is not claimed. Both improve on the previous regular sparse-core upper coefficient 4(4/27)^(1/4)=2.4816... from [Agent 15](parent-block-conflict-agent15.md). The universal p=8 coefficient remains open, but the interval is now narrow.

## 2. Dual and three-level weighted grouping

Use the elementary exact tree-ball packing dual of [the p=6 theorem](p6-weighted-dual-agent19.md), Section 2: radius-4 vertex balls are disjoint iff center distances are >=9. The primal weights are the total hub weights hit within radius 3. Project dual mass on private legs to their incident hubs. Feasibility is preserved since every relevant center on a leg has depth at most 3 on it; if its ball meets a different leg, the path passes through the latter's hub. Thus a nonnegative measure z supported on C satisfies

    w(B_3(x)) <= z(B_4(x)) for every relevant center x,
    sum_{v in C} z_v = W.

The balls on the right may be intersected with C. At a depth-3 private-leg center of h this gives w_h<=z(B_1(h)). If W=0, S=0. Otherwise normalize W=1.

Root C. For a nonroot hub set u_h=min(w_h,z_parent(h)), and for a root hub set u_h=0. The total loss is <=2, because the remainder of B_1(h) consists of h and its children, each dual vertex occurring at most once in each of these two roles (including the root exception). For each v let U_v be the sum of u_h over hub children h of v, k_v their count. Then U_v<=k_v z_v. Discard v at depth below 2, losing at most 1 (all their hub children lie in B_3(root)).

For each remaining v with hub children, write g=parent(v), a=parent(g) and

    b_g = z_a + z_g + sum_{v' child of g} z_{v'}.

Choose one hub child h of v and the depth-1 vertex on a private leg of h. Its radius-3 hit set contains every hub child of v, and its radius-4 ball meets C in B_3(h). The latter is contained in the union of the vertices contributing to b_g, the children and grandchildren of v, and the descendants of h at distance at most 3 from h. Indeed, outside the descendant subtree of h it lies in B_2(v); the part of B_2(v) outside the strict descendants of v is precisely covered by b_g. Hence U_v<=b_g+e_v, with sum e_v<=2+4=6: each vertex occurs at most twice as a strict descendant of a chosen v within distance 2, and at most four times as a descendant of a representative h within distance 3, since all representative hubs are distinct.

Put V_v=min(U_v,b_g), and V_v=0 for discarded shallow vertices. Then

    sum V_v >= S-9,       V_v <= k_v z_v,       V_v <= b_g.         (3)

Whenever we retain only some V_v, regard each retained group as actual nonnegative hub weights <=w_h, by scaling its u_h to have total V_v. The hub children of distinct v are disjoint.

For any such subset, define

    T_g = sum_{v child of g} V_v,
    K_g = sum_{v child of g, retained} k_v,
    M_g = sum_{v child of g, retained} z_v,
    A_a = sum_{g child of a} T_g.

Only positive retained V_v are counted. Cauchy and (3) give T_g^2<=K_g b_g M_g. All A_a<=1 since their hubs have descendant depth 3 from a. Crucially, for each core vertex x the three disjoint hub groups measured by A_x,T_x,T_parent(x) lie in B_3(x): their respective rooted depths are depth(x)+3,+2,+1, and any hub grandchild of parent(x) is at distance <=3 from x. Take missing-parent terms to be zero. Thus

    A_x+T_x+T_parent(x) <= 1.

Rearranging by the role of each z_x gives the exact budget identity

    sum_g T_g b_g = sum_x z_x [A_x+T_x+T_parent(x)] <= 1.          (4)

Holder and Cauchy now yield

    (sum V_v)^3 <= H [sum_g sqrt(T_g b_g M_g)]^2
                 <= H (sum_g T_g b_g)(sum_g M_g).                (5)

Here T_g^3<=K_g T_g b_g M_g, and sum K_g<=H. Since sum M_g<=1, (4)-(5) already give the depth-independent rough bound sum V_v<=H^(1/3).

## 3. Split the dual budget

Use thresholds epsilon=H^(-7/15), eta=H^(-8/15), theta=H^(-1/6). Discard small groups V_v<epsilon. By V_v<=k_v z_v,

    sum_small V_v <= sqrt(H sum_small V_v^2/k_v)
                  <= sqrt(H epsilon) = H^(4/15).

Discard also groups with z_v>eta. There are at most 1/eta such parents. For each a let n_a count these parents v at descendant depth 2, and let B_a be the entire dual mass on descendants of a at distance at most 2, including a. For each such v, V_v<=b_g<=B_a. Their total in the a-group is at most min(1,n_a B_a)<=sqrt(n_a B_a). Since sum n_a<=1/eta and sum B_a<=3,

    sum_heavy V_v <= sqrt(3/eta) = sqrt(3) H^(4/15).

Let P be the remaining light, large bottom parents, Z=sum_{v in P} z_v. For every x, B_2(x) contains at most 1/epsilon vertices of P, since all their associated hub children are distinct, in B_3(x), and carry weights >=epsilon. Thus their local dual mass is <=eta/epsilon.

For each a let D_a be the P-dual mass on descendants of a at distance at most 6 (including a). Its sum over a is <=7Z. Discard the whole a-groups for which D_a>theta, losing at most 7/theta since A_a<=1. Keep Z defined using P before these last deletions.

For any remaining g with T_g>0, take any retained child v of g and write a=parent(g). The entire g-group is hit by the core center v: all hub grandchildren of g lie within 3 of v. Its radius-4 dual ball meets the descendant subtree of a only at distance <=6 from a. Outside that subtree it lies in B_1(parent(a)), because v is two edges below a and has only two remaining steps after reaching a. This outside portion is empty if a is the root. Hence the P-mass of B_4(v) is <=theta+eta/epsilon, so

    T_g <= 1-Z+theta+eta/epsilon.                                (6)

Apply the identity (4) to the retained groups. For x outside P its local coefficient is <=1. For x in P the T_parent(x) coefficient is bounded by (6) (or zero), while

    sum_{x in P} z_x(A_x+T_x) <= eta sum_x(A_x+T_x)
                            <= 2 eta H^(1/3)

by the rough bound, because each retained hub weight occurs once in each of A and T. Therefore

    sum_g T_g b_g <= 1-Z^2 + theta+eta/epsilon+2 eta H^(1/3),
    sum_g M_g <= Z.

Using (5) and maximizing Z(1-Z^2) at Z=1/sqrt(3),

    (sum_retained V_v)^3/H <= 2/(3 sqrt(3))+4H^(-1/15).

For c=(2/(3 sqrt(3)))^(1/3), cube-root concavity gives
sum_retained V_v <= c H^(1/3)+(4/(3c^2))H^(4/15).
Adding all losses, including 9 in (3), yields (1) with 30 as a valid absolute error coefficient. No bounded-degree or equal-depth assumption was used.

## 4. Exact arbitrary weighted height-four formula for both p=8 and p=9

Assume all hubs are exactly at depth 4 in C, and all vertices of C lie on root-to-hub paths. Use depth-1 vertices a, their depth-2 children g, their depth-3 children v, and hubs h. Every hub has a private leg of length >=3. Let

    u_v = sum_{h child of v} w_h,       m_v = max_{h child of v} w_h,
    t_g = sum_{v child of g} u_v,       M_g = sum_{v child of g} m_v,
    s_a = sum_{g child of a} t_g,       B_a = sum_{g child of a} M_g,
    I_a = max(0, max_{g child of a, v child of g}(u_v-M_g)),
    M = sum_v m_v.

For either required separation 9 or 10, the maximum hit weight is exactly

    W = max { max_a s_a, max_g(t_g+M-B_parent(g)), M+sum_a I_a }.  (7)

To see this, every relevant center has depth 1,...,7.

- A depth-1 vertex a hits all hubs under a, but excludes all other relevant centers (depth sum <=8). This gives max s_a.
- A depth-2 or depth-3 center hits the hubs under a single g. It excludes all other relevant centers of depth <=5, and every relevant center in the same a-branch (distance <=3+7-2=8). The remaining bottom centers outside the branch hit individual hubs, at most one per v. This gives t_g+M-B_a. It is attained at a depth-3 child v of g, and depth-7 tips on maximum-weight hubs in each v-group outside the a-branch; cross distances are >=10.
- All remaining relevant centers have depth 4,...,7. Depths 4/5 hit exactly one v-group (all sibling hubs), while depths 6/7 hit just one hub. There can be at most one depth-4/5 center per a-branch (distance <=8). Such a center excludes every bottom center of its own g-subbranch (distance <=5+7-4=8), but may be combined with a bottom center in every v-group of other g-subbranches by using depth 5 and 7 (distance >=10). Bottom centers alone permit one per v. The choices in distinct a-branches are mutually compatible at these depths. Each branch's best score is B_a+I_a, giving the last term.

This proves both upper bounds and attaining packings, including arbitrary branching and unequal weights. Formula (7) is independent of the dual argument.

## 5. Stronger equal-depth construction at every order

Take 3k depth-1 vertices a, exactly two g-children of each, 2k v-children of every g, and 6k hubs under every v. Give each hub unit weight. Then H=72k^3, N0=H+O(k^2), M=12k^2, s_a=24k^2, t_g=12k^2, B_a=4k, I_a=4k. The three terms of (7) are 24k^2, 24k^2-4k, 24k^2, respectively. Thus W=24k^2 exactly for both p=8,9.

For fixed d>=p, Q=d-3, distribute L=floor((n-N0)/Q) private length-Q legs as evenly as possible among the hubs, and pad the root by a path of r=n-N0-QL vertices, 0<=r<Q. Every hub gets a leg for large n at the optimized k below. Root padding cannot hit a hub within radius 3, so the exact hit-count bound continues to apply. Every unhit hub forces one center per private leg: an outside center at distance >=4 from that hub is at distance >=Q+4=d+1 from its terminal. Thus

    delta(n) <= N0+r+Q W ceil(L/H)
             <= 72k^3 + n/(3k) + O_d(k^2).

Choose k nearest (n/648)^(1/4); the first two terms optimize to 4(8/81)^(1/4)n^(3/4), with rounding error O_d(n^(1/2)). This construction improves the earlier regular sparse-core constant because the previously unary level has two children. No sharpness over all irregular cores is claimed.

## 6. Universal radius-eight lower deficit

Fix p=8,d>=8,Q=d-3. Use [linear core stability](all-p-universal-deficit-agent51.md): for any near-extremal tree its connected core has N0=O_d(delta+1) and the remaining private legs have length Q. Mark the H hubs of these legs and give them weights w_h=s_h-1 (where s_h is the number of legs), S=L-H. Apply [even marked-core extension](even-marked-core-agent19.md): delta>=H+QW. Then

    n=N0+Q(L) <= O_d(delta+1)+(delta-H)(c H^(1/3)+30H^(4/15))
      <= (3c/4^(4/3)) delta^(4/3) + O_d((delta+1)^(19/15)).

If H=0 the core bound suffices directly. The leading maximizer is H=delta/4. Inversion gives the first inequality of (2) with error O_d(n^(7/10)); the second is Section 5. The ratio of lower to upper leading coefficients is (9 sqrt(3)/16)^(1/4)=0.9934... . The gap is genuine remaining work, not a sharp universal theorem yet.

## 7. Reproduction and limits

[Independent weighted packing DP and dual regression](../sims/p8-weighted-dual-agent19.js) checks 575 instances, including 500 arbitrary-depth weighted cores, 70 irregular weighted height-four cores, and five exact improved constructions (up to 9,000 hubs). It compares exact integral primal/dual equality to an independent nearest-selected-distance rooted DP for p=8 in every case; all 75 equal-depth cases additionally verify (7) and identical exact p=9 scores. The normalized threshold inequalities are corroborative numerical checks; the proof above is analytic.

Next target: strengthen the three-level Holder estimate to exploit simultaneously the cap T_g<=1-Z and A_a<=1; the current budget bound Z(1-Z^2) is slightly larger than the construction's 3/8. Odd p=9 still requires a different loss accounting. No original-conjecture solution-count change.

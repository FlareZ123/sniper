# Universal odd radius-nine weighted upper bound and parity reduction

Agent 19, 2026-11-30. Candidate analytic companion, independent review and external priority pending. The estimate concerns weighted hits; it does not assert a sharp odd-radius deficit coefficient. No new distinct original-problem count.

## 1. Statements

Let C be any finite tree core with H>=1 marked hubs, each with a private leg of length at least three. Give hubs nonnegative real weights of sum S. A center hits hubs within distance three; allowed packings have separation at least ten. Write W for maximum hit weight. Then

    S <= W [H^(1/3) + 50 H^(4/15)].                              (1)

Consequently the universal asymptotic cubed leading constant lies between 140625/276752=0.5081264... (the [mixed-depth construction](p9-mixed-depth-agent19.md)) and 1.

If all marked hubs lie in the same bipartition class, the stronger sharp estimate is

    S <= W [(3H/8)^(1/3) + 700 H^(4/15)].                       (2)

The height-four equal-depth family attains the leading constant 3/8 exactly (see [even-radius theorem](p8-sharp-universal-agent19.md)). Thus mixed hub parity is essential for the improvement in the odd-radius example. In particular any family with o(H) hubs of one parity has limsup S^3/(H W^3)<=3/8.

## 2. Midpoint dual, bottom truncation and census

Use the elementary exact disjoint-subtree packing dual in [the radius-six proof](p6-weighted-dual-agent19.md), Section 2, on the tree with every edge subdivided once. Radius-nine balls in the subdivided tree (radius 4.5 in original units) about original vertices are disjoint iff their centers are separated by at least ten. Hit sets are disjoint in such a packing. Project dual mass on each private leg to its attachment hub: any relevant center lying on that leg has depth at most three, and other paths to the leg pass through the hub. This preserves all inequalities. We obtain a nonnegative measure z on core vertices and core edge midpoints with total W. For W=0, S=0; otherwise normalize W=1. Write B_r for balls in original units. The dual inequalities include

    w(B3(x)) <= z(B4.5(x)) <= 1      (original core vertex x),
    w_h <= z(B1.5(h))               (use a depth-three leg center).

Root C; let a_v equal mass at v plus all incident midpoint masses. Then sum_v a_v<=2. For every nonroot hub h truncate w_h to u_h=min(w_h,a_parent(h)); for a root hub use zero. The remaining part of B1.5(h) consists of h, child vertices, outgoing midpoints of h and outgoing midpoints of its children. Each dual point has at most two such roles across hubs, so loss is <=2, including the root case.

Group hubs by parent v, with count k_v and truncated weight U_v. Thus U_v<=k_v a_v. Discard v of depth<2, loss<=1 (all their hubs in B3(root)). For remaining v put g=parent(v), a=parent(g), b_g=z(B1.5(g)). Choose one hub child h of v and its first leg vertex. It hits the whole sibling group, and its dual ball intersects C in B3.5(h). Outside the descendant subtree of h that ball lies in B2.5(v); outside the strict descendants of v this latter ball lies in B1.5(g). Hence U_v<=b_g+e_v, where extra e_v charges mass on strict descendants of v up to distance 2.5 and descendants of h up to distance 3.5. Each point has at most three roles of the first kind and four of the second, since representative hubs are distinct. Thus sum e_v<=7. Put V_v=min(U_v,b_g), total loss <=10 from S. Scale actual hub weights down within each group to sum V_v; further discards simply zero the group. These are disjoint groups of distinct hub children.

For retained positive V_v define

    t_g=sum_{v child of g} V_v, H_g=sum retained k_v,
    M_g=sum retained a_v, A_x=sum_{g child of x} t_g,
    L_x=t_parent(x)+t_x+A_x, with missing-parent term zero.

Cauchy gives t_g^2<=H_g b_g M_g since V_v^2/k_v<=b_g a_v. The three disjoint hub groups measured by L_x are within B3(x), so L_x<=1. Also sum H_g<=H and sum A_x<=sum t_g. Let T=sum t_g. The exact load identity for B=sum_g t_g b_g is: a vertex x contributes its mass times L_x; a midpoint of edge (u,v), u=parent(v), contributes its mass times L_u+A_v. Indeed its radius-1.5 original-vertex neighborhood is B1(u) union B1(v), overlap {u,v}. The midpoint load is <=2. Thus B<=2 and sum M_g<=2. Holder gives

    T^3/H <= (sum_g sqrt(t_g b_g M_g))^2 <= B sum_g M_g <=4.     (3)

The first inequality follows from t_g^3<=H_g t_g b_g M_g and Holder on H_g^(1/3)(sqrt(t_g b_g M_g))^(2/3). In particular T<=2H^(1/3) at every subsequent stage.

## 3. Light bottom groups and a complementary cap

Use eps=H^(-7/15), eta=H^(-8/15), theta=H^(-1/6), rho=H^(-1/15). Discard small V_v<eps, losing <=sqrt(2H eps) by Cauchy and sum a_v<=2. Heavy parents a_v>eta number <=2/eta. Group them by grandparent a, with count n_a. Let B_a be the mass on descendants of a at distance <=2.5 (including a) plus its incoming midpoint. Then b_g<=B_a, sum B_a<=4 by ancestor counting. Their total in each a-group is <=min(1,n_a B_a)<=sqrt(n_a B_a), since all hub children of these v lie within B3(a). Thus heavy loss <=sqrt(8/eta).

Let A be the remaining light large bottom parents, before further deletions. Let P consist of original vertices in A and midpoints incident to A, with Z=z(P), c=1-Z. Let D be mass of midpoints both endpoints in A, and R be mass of original vertices in A plus all midpoints whose parent endpoint lies in A. Then 0<=D<=R<=Z<=1. We have

    sum M_g <= Z+D <= Z+R.                                      (4)

Each B2(x) contains at most 1/eps vertices in A, because each contributes >=eps of disjoint hub weight within B3(x). Therefore P-mass of B1.5(x) is <=eta/eps (each such P-point is incident to an A-vertex within B2(x)).

For each grandparent a let its descendant region extend to distance 6.5 (including a, excluding its incoming midpoint). Discard the whole a-group if P-mass there exceeds theta. Each dual point has at most seven ancestor roles; <=7/theta groups discarded, each of weight <=1. Retain Z,R,D,A from before this deletion. For surviving g and any retained child v, center v hits the whole g-group. Its radius-4.5 ball inside the descendant region of a has P-mass <=theta, and outside the subtree of a the ball lies within B1.5(parent(a)), or is empty for a=root. Hence

    t_g<=c+e0,       e0=theta+eta/eps.                          (5)

## 4. Joint midpoint budget and cross-sibling estimate

Let q be z outside P, total c. For each vertex u let its outgoing q-midpoint mass be the sum over edges from u to children. Call u heavy at this top scale if that mass exceeds rho, and discard all g in B1(u) for such u. The loss is <=1/rho by L_u<=1. All earlier bounds persist; L_u=0 at heavy top vertices. Let T now denote final retained weight.

Expand B by dual points, using the exact load identity of Section 2. For the P part:
* At an original x in A the primary role t_parent(x) is <=c+e0, while extra t_x+A_x, weighted by z_x<=eta, costs <=2eta T in total.
* At a midpoint with parent endpoint u in A, primary role t_parent(u) is <=c+e0. The extras t_u+A_u+A_v cost <=3eta T, since outgoing mass per u and incoming mass at a child v are <=eta.
* At a midpoint with only child endpoint v in A, load <=1+A_v. The extra costs <=eta T.

Thus

    B_P <= (c+e0)R+(Z-R)+6eta T = Z-ZR+e0 R+6eta T.            (6)

For the q part, original vertices have load <=1. Midpoints at heavy top vertices have load A_v<=1. All other q-midpoints e=(u,v) have load <=1+A_v <= 1+z(B4.5(v)) (the A_v hubs lie within radius three). Denote by z_low the measure on the dual points defining R. Since R+mass outside these points=1, the load is <=2-R+z_low(B4.5(v)). Therefore

    B_q <= c(2-R)+J,
    J=sum_{q-midpoint e=(u,v), u light at top scale} z_e z_low(B4.5(v)).

We prove

    J <= 5eta+5eta/eps+6rho.                                    (7)

Assign each low point to its owner x in A: x owns its original mass and all outgoing midpoint masses, total r_x<=eta, sum r_x=R. A low midpoint (x,y) in B4.5(v) for which v descends from y is on v's ancestor path, with at most five such midpoints; their mass <=5eta. Every other low point in the ball has its owner in B4(v) (path to the midpoint goes through owner x). It remains to estimate the cross sum for r_x with dist(x,v)<=4.

For owners x of depth no greater than v, let a be their LCA and i=dist(a,v), j=dist(a,x). Then i+j<=4, j<=i, so j<=2. Thus x lies in the union of B2 around at most five ancestors of v. Each B2 contains <=1/eps owners, giving total <=5eta/eps for each v.

For deeper owners, exchange sums. For fixed x, if v is an ancestor at distance<=4 there are <=4 possible v, each incoming light-parent q-midpoint has mass <=rho. Otherwise the LCA a satisfies i=dist(a,v)>=1, j=dist(a,x)>i, i+j<=4. This forces i=1,j=2 or 3. Thus v is a child of one of two ancestors a of x, and total outgoing q-mass from each such light a is <=rho. Hence each x receives at most 6rho in this reversed sum. Multiply by sum r_x<=1. All terms with q-weight are bounded using total q-mass <=1; this proves (7).

Combining (6)-(7),

    B <= 2-Z-R+e0+6eta T+5eta+5eta/eps+6rho
      <= 2-Z-R+30H^(-1/15),

using (3). By (3)-(4) and (Z+R)(2-Z-R)<=1,

    T^3/H <= 1+60H^(-1/15),
    T <= H^(1/3)+20H^(4/15).

Restoring all discarded weights costs <=(10+sqrt(2)+sqrt(8)+7+1)H^(4/15), giving (1) with room in constant 50. Undo normalization. If a sequence approached the upper leading cubed constant 1, (4) and the limiting product bound force Z+R->1 and R-D->0 (except the vacuous case B->0, incompatible with tightness). This is only a necessary condition, not a sharpness claim.

## 5. Same-parity reduction

Suppose all hubs have parity opposite to a bipartition class E. Move each midpoint's z-mass to its endpoint in E, leaving original masses fixed. For every center x of parity E, every midpoint in B4.5(x) has its E-endpoint in B4(x): distances to the two endpoints are consecutive integers, the nearer at most four, and the E-endpoint distance is even. The projected measure has total W and covers all hit weights at parity-E centers by radius-four balls.

Inspect the proof of [the sharp even-radius weighted theorem](p8-sharp-universal-agent19.md) and its [three-level precursor](p8-weighted-dual-agent19.md). The only centers at which a radius-four dual-ball inequality is needed are depth-three and depth-one private-leg vertices and the bottom parent v of a hub (all are opposite in parity to the hub). These all belong to E. The other local bounds L_x<=W and A_x<=W use only a single-center hit weight bound, valid for every core vertex also at separation ten. The support, census, localization and separator arguments are otherwise unchanged. Thus the same proof with the projected dual establishes (2). The height-four construction, all hubs of one parity, has exactly the same W for separations nine and ten, proving sharpness in this subclass. For mixed parity apply (2) to each class separately, bounding each class packing score by W; when the minority has o(H) hubs its contribution is o(H^(1/3))W.

The unrestricted weighted sharp odd constant and the odd marked-core deficit extension remain unresolved.

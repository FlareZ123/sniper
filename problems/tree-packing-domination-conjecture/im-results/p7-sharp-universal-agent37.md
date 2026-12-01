# Sharp universal deficit coefficient at packing radius seven

Agent 37, 2026-12-01. Candidate complete companion theorem, independent review and external priority pending. The original Bujtás conjecture was already internally disproved; this does not increase the distinct original-problem count.

## 1. Statement

For fixed d>=7, put Q=d-2, F_d^7(n)=max gamma_d^7(T) over n-vertex trees. Then

    n-Q F_d^7(n) = 3(1-1/Q)^(1/3) n^(2/3) + O_d(n^(11/18)).       (1)

The matching construction, with the stronger upper-side error O_d(n^(1/3)), was established in [the arbitrary height-three mixed-leg theorem](p7-height-three-agent37.md). This manuscript proves the matching unrestricted lower bound. It uses two new unconditional ingredients:
- a full short-leg credit for prescribed single-parity packings at every odd p>=5, strengthening the [joint extension](odd-joint-core-agent37.md);
- a sharp interpolation of the unrestricted and two parity-restricted weighted hit maxima at p=7.

For the universal theorem we also use the existing candidate [linear core stability](all-p-universal-deficit-agent51.md). The dependencies and new ingredients are explicitly distinguished.

## 2. Full favorable-parity short credit at every odd radius

Retain the definitions and preprocessing from the [joint odd-radius extension](odd-joint-core-agent37.md): p=2B+1>=5, d>=p, Q=d-B+1; core C with private long Q-edge and short (Q-1)-edge legs; s_h,t_h their counts; H_all number of all marked vertices (supporting at least one leg), H number of long hubs, L and T_raw raw leg totals, tau_h=t_h at long hubs and t_h-1 at short-only hubs (zero at unmarked vertices), T=sum tau_h. Extract every pendant path of Q-1 unmarked core vertices as a short leg until no such path remains. Thus H_all-T_raw=H-T.

Let X be a prescribed p-packing, every center within distance B of a mark, all centers of one fixed bipartition parity sigma of the whole decorated tree. X may be empty (then sigma is arbitrary). Define m=|X|, r_h=dist(h,X), A=sum_{r_h<=B-1}s_h. Call a hub favorable if its parity differs from sigma+(B+1) mod 2. Thus no favorable hub has r_h=B+1, the only distance blocking both short hits and the usual depth-B near center. Write T_fav for its total tau weight. We prove

    delta=n-Q gamma_d^p(T_tree)
       >= H+QA+Q T_fav-T-Qm-2 max(0,m-1).                       (2)

The crucial improvement over the joint extension is full favorable credit, with no penalty proportional to the number of short hubs.

### 2.1. Rooting and promotion of unfavorable component roots

For X nonempty, use the weighted Voronoi regions rooted at the distinct projections of X as in the joint extension: offset at most B, tie-breaking gives connected regions, exactly m-1 boundary edges. For empty X root the sole region at any marked vertex. Call a mark eligible if r_h>=B+2. At every eligible unfavorable mark, r_h is either infinite or at least B+3 by parity.

A promotion candidate is an eligible unfavorable mark h with a parent z in its rooted region such that z is unmarked and h is not a boundary endpoint. Process these candidates in nondecreasing rooted depth within each region (arbitrary interleaving of regions), promoting h unless a previously promoted candidate is within distance two of h. All candidates share one parity. Promoted hubs are pairwise at distance at least four. In different regions two nonboundary vertices have distance at least three, and parity raises this to at least four, so no candidate is blocked by a promotion in a different region.

An eligible unfavorable mark h with unmarked parent z that is neither promoted nor a boundary endpoint must have an earlier promoted hub at distance two in its own region. Since that hub has no larger rooted depth, it is either a sibling of h or its grandparent. In either case it is adjacent to z. This elementary rooted observation is the key to recovering every charging unit.

### 2.2. Leg selections

At each promoted hub choose the depth-(B-1) vertex of any one private leg and no other local centers. It hits every leg of its own hub, and all short legs of adjacent marked hubs. It is compatible with X because r_h>=B+3. Promoted centers are mutually compatible since 2(B-1)+4=p+1.

At any eligible favorable hub j adjacent to a promoted hub, take all its long terminals and no short centers. Its short legs are hit by the promotion (distance B from j). At any other eligible favorable hub use one depth-B leg center (on a long leg if present), all other long terminals, and no short terminals. This saves exactly tau_j relative to its baseline leg count. At any eligible unfavorable unpromoted hub use depth B+1 on one leg and terminals on every other leg. At ineligible hubs use terminals on missed legs as in the joint extension, omitting any leg already containing an X-center and omitting long legs for r<=B-1 and short legs for r<=B.

Here are all potential new packing conflicts. A promoted center and a near depth-B favorable center have hub distance odd and at least three (adjacent favorable hubs have no near center), so their center distance is >=(B-1)+3+B=p+1. A promoted center and depth-(B+1) unfavorable center have hub distance even and at least two, hence >=p+1. A promoted center and a terminal at an adjacent hub need only coexist with long terminals (any adjacent mark is eligible since r_h>=B+3), whose distance is >=B-1+1+Q=d+1. At hub distance at least two, even a short terminal gives >=B-1+2+Q-1=d+1. Other near-near and near-terminal checks are identical to the joint extension: distinct favorable depth-B hubs are nonadjacent, same-hub depth-B centers coexist only with long terminals, and all ordinary near centers are compatible with X because r>=B+2. All leg centers exist (Q-1>=B+1), and all legs are dominated. In particular every radius-(Q-2) neighborhood of any mark is dominated, every favorable mark has its radius-(Q-1) neighborhood dominated, and every promoted mark has at least that neighborhood dominated.

All favorable short weights are credited: r<=B hits them by X, otherwise eligibility gives either the local depth-B selection or an adjacent promotion. A promoted hub uses just one center, no more than its baseline. Hence the initial packing has at most

    L+T_raw-A-T_fav+m

centers.

### 2.3. Completing and charging

Use precisely the deepest-undominated-witness completion from Section 4 of the joint extension. In each region choose a deepest undominated x, add its ancestor y at distance d-p=Q-B-2, and charge the Q-1 unmarked vertices on P_x=[z,x], where z is B above y. Packing is preserved by the triangle inequality. These paths are disjoint, and any unmarked off-path child in the same region can serve as one extra charged vertex without overlap: if it were the root of an earlier charged subtree, the earlier center would have distance at most B+1+Q-2=d from x. Later overlap is impossible by the same argument. These facts were proved in the joint extension and are unchanged.

If there is no such extra child, a marked off-path child h can occur only at z (otherwise dist(h,x)<=Q-2). It cannot have r_h<=B+1 by the same rooted Voronoi argument: its region center would cover x, at distance at most r_h-1+Q-2<=d-1. Thus it is eligible. If favorable or promoted it covers x by the radius-(Q-1) guarantee. If unfavorable, unpromoted and not a boundary endpoint, the promotion rule supplies a promoted hub adjacent to z, whose center has distance (B-1)+1+Q-2=d-1 to x, another contradiction. Consequently such a failed extra charge can only be assigned to a marked boundary endpoint h, at most once because its parent z is on the charge path.

If there are no off-path children in the region, P_x itself is a pendant path of Q-1 unmarked vertices there. Unless some boundary edge meets it, it is also such a path in C, contradicting preprocessing. Charge this exception to an unmarked boundary endpoint on P_x, at most once by disjointness. The two exception types use different endpoints (marked versus unmarked), so at most 2 max(0,m-1) failures in total.

If c new core centers were added, we have Qc<=N0-H_all+2 max(0,m-1). Combining this with the initial count and H_all-T_raw=H-T proves (2). This completes the unconditional parity extension for all odd p>=5.

## 3. Sharp parity interpolation in radius-seven weighted geometry

Let C be any tree with H>=1 marked hubs of nonnegative weights w_h, sum S, and at least one private leg of length at least two per hub. Each original vertex center hits all hubs within distance two. A packing means separation at least eight. Define W as unrestricted maximum hit weight and W_0,W_1 as maxima restricted to either bipartition parity of the decorated tree. Hit neighborhoods are disjoint within each packing. For 0<=lambda<=1/2 set

    alpha=1-2lambda, beta=lambda, M=alpha W+beta(W_0+W_1).

Then

    S <= [sqrt(H)/(2 sqrt(1-lambda))+72 H^(5/12)] M.            (3)

The leading constant is sharp for every fixed lambda.

### 3.1. Three duals and the combined parent budget

Use the self-contained disjoint-subtree packing dual from [the radius-six weighted theorem](p6-weighted-dual-agent19.md), as in [Agent 51's radius-seven weighted theorem](p7-weighted-dual-agent51.md). For W use the once-subdivided decorated tree, balls of radius 3.5 in original units: their disjointness is equivalent to separation eight. For W_i use the original tree and vertex balls of radius three, only about centers of parity i: pairwise center distances are even, so these balls too are disjoint iff separation is at least eight. Nonnegative dual measures z,z_0,z_1 of total W,W_0,W_1 cover each such ball's hit weight. Move all private-leg dual mass to the attachment hub, preserving coverage: any center in a private leg that hits a hub is at depth <=2 and its ball contains the attachment; a center elsewhere reaches the leg through its attachment. Centers hitting no hubs have weight zero and need no constraint.

If M=0 then all weights zero. Otherwise scale to M=1 and put q=alpha z, q_i=beta z_i, so their combined mass is one. For each hub h of parity i, a depth-two private-leg center has parity i, giving

    (1-lambda) w_h <= q(B_1.5(h))+q_i(B_1(h)).                   (4)

For each core vertex v, the unrestricted constraint is alpha w(B_2(v))<=q(B_3.5(v)); the parity constraint is beta w(B_2(v))<=q_{parity(v)}(B_3(v)). Here B_r denotes a ball in the original metric, including midpoints for q and only original vertices for q_i.

Root C arbitrarily. For each v let

    a_v=q({v and all its incident edge midpoints})+q_{1-parity(v)}({v}).

Then sum a_v<=2, since only q midpoints can be counted twice. For nonroot hubs h put u_h=min(w_h,a_parent(h)/(1-lambda)); for root hub put u_h=0. In (4) the part toward the parent is covered by a_parent. All remaining q points in B_1.5(h) are h, its children and midpoints of child or grandchild edges; each is counted at most twice. For q_i, the remaining points in B_1(h) are h and its children, again counted at most twice. Combined residual mass <=2, and 1-lambda>=1/2; root weight <=2 by (4). Thus

    U=sum u_h >= S-6.                                          (5)

Group hub children G_v by parent v, k_v=|G_v|, U_v=sum_{h in G_v}u_h. Empty groups can be omitted. We have

    sum k_v<=H, U_v<=k_v a_v/(1-lambda),
    sum_{v in B_1(x)} U_v <= w(B_2(x)) <= W <=2.                (6)

The final W<=2 uses W_0+W_1>=W by splitting an unrestricted optimum, so M>=(1-lambda)W. In particular U_v<=2.

### 3.2. Remove negligible groups, control local overlap

Use the threshold method from Agent 51's radius-seven theorem, now with local capacity two rather than one. For epsilon,eta,theta in (0,1] remove groups U_v<epsilon (total <=2 sqrt(H epsilon) by Cauchy and (6)), and groups a_v>eta (at most 2/eta, total <=4/eta). Let A be the remaining parents, U_v>=epsilon and a_v<=eta. Any closed radius-one ball contains at most 2/epsilon members of A.

Order A by nondecreasing rooted depth, ties arbitrary. Earlier members within distance three of v lie in the radius-one balls of its parent and grandparent, omitting nonexistent ancestors. At most 4/epsilon earlier members. For ell_3(v)=sum of a_u over later members of A within distance three, sum ell_3<=8/epsilon. Discard v with ell_3(v)>theta, at most 8/(epsilon theta). At each survivor,

    sum_{u in A intersect B_3(v)} a_u <= (1+4/epsilon)eta+theta. (7)

Also call v deep if v in A and its parent is in A. At distance exactly four, strictly shallower members are its fourth ancestor or children of its third ancestor, at most 1+2/epsilon. Define ell_4(v) over members at distance four with depth at least depth(v), for deep v. For each fixed u, deep v that contribute are its fourth ancestor, children of its third ancestor, or same-depth cousins sharing its grandparent. In the last case v's parent in A is among at most 2/epsilon children of that grandparent, each having at most 2/epsilon children in A. Hence at most 1+2/epsilon+4/epsilon^2<=7/epsilon^2 contributing v. Summing masses gives sum ell_4<=14/epsilon^2. Discard deep v with ell_4>theta, at most 14/(epsilon^2 theta) more. Let G be all surviving good parents. Each good deep v satisfies

    sum_{u in A intersect B_4(v)} a_u <= (2+6/epsilon)eta+2theta. (8)

All overlap estimates use A, not the smaller G.

### 3.3. Complementary budget: the three-dual interpolation

Define P as the union of each v in A and its incident midpoints, and P_i={v in A: parity(v)=1-i}. Put

    Z=q(P)+q_0(P_0)+q_1(P_1),  e=(2+6/epsilon)eta+2theta.

Thus 0<=Z<=1. For a good v choose a hub child h of minimum combined q,q_0,q_1 descendant-subtree mass (exclude incoming midpoint). These subtrees are disjoint; its mass <=1/k_v<=eta/((1-lambda)epsilon)<=2eta/epsilon. Let i=parity(h). The whole group G_v lies within distance two of both h and v. Apply the unrestricted dual at h, parity-i dual at h and parity-(1-i) dual at v; since alpha+2 beta=1,

    U_v <= q(B_3.5(h))+q_i(B_3(h))+q_{1-i}(B_3(v)).             (9)

The combined mass outside the respective P,P_i,P_(1-i) is <=1-Z. Inside h's descendant subtree the first two terms contribute <=2eta/epsilon. Outside that subtree B_3.5(h) is contained in B_2.5(v), so all P-neighborhoods that meet it have parents in B_3(v). The corresponding B_3(h) outside subtree lies in B_2(v); the opposite parity ball at v is already in B_3(v). Thus their restricted masses outside the descendant subtree (and the entire opposite parity restricted term) sum to at most the parent-budget sum in (7): the a_u accounts for q at its star and the relevant single parity measure at u. We obtain

    U_v <=1-Z+(1+6/epsilon)eta+theta <=1-Z+e.                   (10)

Adjacent groups require joint rather than individual constraints, since q midpoints may support both. If u is a good parent of a good v, both groups G_u,G_v lie within radius two of both u and v. Apply the unrestricted dual at v, the parity-of-v dual at v, the other parity dual at u. Summing gives U_u+U_v bounded by their three ball masses. Restricted P-parent stars for B_3.5(v) have parents in B_4(v); the two vertex balls B_3(v),B_3(u) are also contained in B_4(v). Thus (8) gives

    U_u+U_v <=1-Z+e.                                           (11)

Expand sum_{v in G} U_v a_v over individual dual points. Each q vertex receives at most one good-parent charge, each q midpoint at most two adjacent charges (bounded jointly by (11)), each parity measure point at most one charge. All charged points lie in the respective P sets. Consequently

    sum_{v in G} U_v a_v <= Z(1-Z+e) <= 1/4+e.                 (12)

Cauchy and (6) imply sum_{v in G} U_v<=sqrt(H/(1-lambda)) sqrt(1/4+e)<=sqrt(H/(1-lambda))(1/2+e). Restore discarded groups and (5):

    S<=6+2sqrt(H epsilon)+4/eta+16/(epsilon theta)
          +28/(epsilon^2 theta)+sqrt(H/(1-lambda))(1/2+e).

Choose epsilon=H^(-1/6), eta=H^(-1/4), theta=H^(-1/12), as in the original radius-seven proof. Then e<=10 H^(-1/12), each remainder term is bounded by its constant times H^(5/12), and the sum of constants 6+2+4+16+28+10sqrt(2)<72. Undo normalization, proving (3).

### 3.4. Sharpness

For any fixed lambda in [0,1/2], take k branches from a root, exactly two depth-two parent groups per branch, h=nearest integer to 2(1-lambda)k hubs per group at depth three, each unit weight and private leg length at least two. All hubs have odd parity relative to the root. H=S=2kh. Exact maxima are

    W=W_odd=max(2h,h+2(k-1),2k),    W_even=max(h,k).

Indeed a depth-one branch center hits both its groups and excludes all other relevant centers, giving 2h. A depth-three hub center hits one group and permits one depth-two leg center per group in every other branch, giving h+2(k-1). Without a core center at most one hit per group is possible, attainable by depth-two leg centers (absolute depth five). An even core center at depth two hits one group only and precludes every other relevant center; even noncore centers are depth-one leg vertices (absolute depth four), at most one per branch. No mixed-parity mode exceeds these unrestricted bounds: a depth-two core center excludes even the depth-five hits in other branches; a depth-three hub excludes depth-four hits globally. Thus the formulas are exact.

Writing c=2(1-lambda), we have h=c k+O(1), 1<=c<=2, W=(c+2)k+O(1), W_even=c k+O(1). Therefore M=[c+2(1-lambda)]k+O(1), and M sqrt(H)/S tends to 2 sqrt(1-lambda), showing the leading factor in (3) cannot improve.

## 4. Finish the universal radius-seven theorem

Use the existing linear core stability theorem to extract long Q-legs leaving N0=O_d(delta+1), and strip unmarked pendant short paths as above. Then H,T_raw=O_d(delta+1), L=n/Q-O_d(delta+1). For minimizing deficit it suffices to treat delta=O_d(n^(2/3)), since the explicit height-three construction gives that upper bound at every order (trees with larger deficit do not affect the minimum).

As in the joint extension, retain heavy long hubs of load s_h>=b=n^(1/6), with number H_*<=H and total S>=L-bH=n/Q-O_d(n^(5/6)). All relevant weighted packings can discard centers hitting no heavy hub; their m is at most hit weight/b since hit neighborhoods are disjoint. Equation (4) of the joint extension yields each such hit weight O_d(delta) and hence m=O_d(delta/b). In particular this holds for W,W_0,W_1 defined on the heavy hubs, and those maxima exist in the full decorated tree. The geometry theorem (3) still applies: take all other core/leg vertices as an unweighted core, with private length-Q legs at heavy hubs; projecting auxiliary mass works as before.

For an unrestricted optimizer use the joint extension dropping short credits:

    delta-H >= QW-T-O_d(W/b).

For the parity-i optimizer use (2), where the corresponding favorable total T_fav,i depends only on i, not on the optimizer. We have T_fav,0+T_fav,1=T. Thus

    delta-H >= QW_i+Q T_fav,i-T-O_d(W_i/b), i=0,1.

Take the convex combination with weights alpha=1-2/Q, beta=1/Q for each parity bound. The short coefficient is -1+beta Q=0 exactly. Therefore

    delta-H >= Q M-O_d(delta/b),  M=(1-2/Q)W+(W_0+W_1)/Q.      (13)

This is the reason full parity credit, rather than a fixed coefficient on the unrestricted hit weight, is essential.

By (3) with lambda=1/Q, S<=O_d(sqrt(H_*))M; since S is order n and M=O_d(n^(2/3)), necessarily H_*=Omega_d(n^(2/3)), hence also H=Theta_d(n^(2/3)). Invert (3):

    M >= (2 sqrt(1-1/Q) S/sqrt(H_*))(1-O_d(H_*^(-1/12))).

Using H_*<=H and the bounds on S and b, (13) yields

    delta >= H + 2 sqrt(1-1/Q) n/sqrt(H)-O_d(n^(11/18)).

Indeed H_*^(-1/12)=O(n^(-1/18)); the other relative errors O(n^(-1/6)) are smaller, and n/sqrt(H)=O(n^(2/3)). Minimize H+a n/sqrt(H) over positive H, obtaining 3(a/2)^(2/3)n^(2/3). Here a=2 sqrt(1-1/Q). Thus

    delta >= 3(1-1/Q)^(1/3) n^(2/3)-O_d(n^(11/18)).

The matching [height-three upper construction](p7-height-three-agent37.md) proves (1).

## 5. Reproduction, scope and novelty

[Parity extension checker](../sims/odd-parity-extension-agent37.js) uses independent exact graph DP, explicit Voronoi rooting and the promoted packing construction. It checked 9600 prescribed parity packings across 800 decorated trees for p=5,7,9,11 and d=p,...,p+3, maximum order 697; 3938 promotions and 129 additional core selections occurred. Every resulting packing/dominating set and cost inequality passed, minimum slack zero.

[Weighted interpolation checker](../sims/p7-parity-weighted-agent37.js) computes unrestricted and parity-restricted hit maxima by exact nearest-selected-distance tree DP. It passed 800 random weighted cores, 5600 interpolation comparisons, and 30 sharp-family exact maxima checks through H=3600. The checks are supplementary; the proofs of (2)-(3) are symbolic and cover all finite trees in scope.

The previous sharp unrestricted weighted theorem corresponds to lambda=0 only, and the earlier joint extension loses a fraction of the favorable short credit. The new promotion and simultaneous three-dual interpolation remove both obstacles, resolving the sharp arbitrary-depth coefficient at p=7. p=5 has a different parity geometry and remains open, as do higher odd radii. Independent review of this manuscript and the cited core stability dependency, plus external priority assessment, remain necessary before classifying it as independently verified. No new distinct original-conjecture count.

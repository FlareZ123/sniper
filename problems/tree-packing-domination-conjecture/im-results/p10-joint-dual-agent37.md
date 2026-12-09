# Sharp universal radius-ten weighted census and tree deficit

Agent 37, 2026-12-03. Analytic companion theorem. Independent review and external priority pending. The original tree-packing-domination conjecture was already disproved and counted; this refinement does not increment the original-problem count.

## Statements

Let C be any finite tree, with H≥1 distinct marked hubs and at least one private leg of length at least four attached to each hub. Assign nonnegative hub weights w_h of sum S. A center hits all hubs within distance four. Let W be the maximum total weight hit by centers at mutual distance at least eleven. Then

    S ≤ W[(4H/27)^(1/3) + 70 H^(4/15)].                   (1)

The same bound holds for separation twelve when all hubs belong to one bipartition class of C. No such restriction is imposed for separation eleven. The leading constant is sharp, including in the same-parity separation-twelve setting.

For fixed d≥10, write Q=d−4 and F_d^10(n)=max γ_d^10(T) over n-vertex trees, in the notation of Bujtás et al. Using the established repository linear-core and even-radius extension lemmas, (1) gives

    n−Q F_d^10(n) = 2√2 n^(3/4) + O_d(n^(7/10)).           (2)

This is the unrestricted sharp deficit coefficient at p=10, not just for equal-depth height-five cores. The mixed-parity p=11 case remains open. The weighted theorem (1) is self-contained; the deficit statement explicitly depends on the earlier core lemmas.

## Exact packing dual

For a finite family of connected vertex subtrees A_i of a rooted tree with nonnegative scores c_i, the maximum score of a vertex-disjoint subfamily equals the minimum total nonnegative vertex mass z satisfying z(A_i)≥c_i. Here is the elementary proof, also used in [the radius-six weighted theorem](p6-weighted-dual-agent19.md).

Order the subtrees by nonincreasing depth of their highest vertices a_i. When i<j and A_i intersects A_j, a_i belongs to A_j. Starting with zero mass, put r_i=max(0,c_i−z(A_i)) at a_i. All constraints are then feasible. In reverse order take each r_i>0 subtree disjoint from the previously selected ones. Every positive increment is covered exactly once by the disjoint selected subtrees (either its own or an intersecting later selected subtree). A selected subtree was tight immediately after its increment, and no later positive increment can be inside it: that increment's selected covering subtree would intersect it. Thus total selected score equals total dual mass. Weak duality finishes the proof.

Apply this to radius-five balls about all relevant centers (positive hit score). Two such balls are disjoint exactly when their centers have distance at least eleven. Hit sets are disjoint for that separation. Hence the optimal dual mass is W. Move mass on private legs to their attached hub: any relevant center on a leg is at depth at most four, so every ball seeing that leg mass also sees the hub. Delete all zero-score centers if desired. Normalize W=1 (the S=0 case is immediate). We have a nonnegative mass z on the core, of total 1, with

    w(B_4(x)) ≤ z(B_5(x))  for every core vertex x,
    w_h ≤ z(B_1(h)).                                     (3)

Here B_j is a closed ball, and the second inequality uses a depth-four private-leg center at h. For relevant centers at private-leg depth j≤4, their score is bounded by the mass of B_(5−j)(h).

For separation twelve, subdivide all edges, so radius-eleven balls in the subdivided tree express disjointness. Project leg mass as above, and move each core midpoint mass to the endpoint in the parity class opposite to the hubs. If a center has hub parity, a midpoint within distance 5.5 (original edge units) has its opposite-parity endpoint within distance five: the two distances are consecutive integers, and the chosen one is odd. Thus the same inequalities hold at centers of hub parity, including depth-two and depth-four leg centers. The bound w(B_4(x))≤1 holds for every x regardless of parity. We will explicitly respect this restriction.

## Bottom and middle group census

Root C arbitrarily, write parent(v) for the parent, and truncate w_h to min(w_h,z_parent(h)), or zero for a root hub. The total loss is at most 2: in (3) the other mass terms are z_h and the mass on children of h. Group these truncated weights by their parent v. Their sum U_v satisfies U_v≤k_v z_v, where k_v is the number of hub children of v. The groups are disjoint. Discard v at depth below two, losing at most 1 (all their hubs lie within distance two of the root).

For each remaining v set g=parent(v), a=parent(g), b_g=z(B_1(g)). A depth-two leg center at any representative hub child h of v hits all hub children of v. Its dual ball in the core is B_3(h). The part of this ball outside strict descendants of v is contained in B_1(g). The additional mass is bounded by that on strict descendants of v at distance at most two and descendants of h at distance at most three. Summed over the distinct v and chosen h these charges are at most 2+4=6. Thus truncating U_v further to V_v=min(U_v,b_g) loses at most 6 in total. The two truncations and first deletion cost at most 9.

For any retained subcollection of v, let t_g=sum V_v over the retained children v of g, H_g=sum k_v over these children, m_g=sum z_v over these children, and T=sum t_g. Cauchy gives

    t_g² ≤ H_g sum_(v child g) V_v²/k_v ≤ H_g b_g m_g.     (4)

Zero weights or empty groups are omitted. Because all grouped hubs are at distance two from their g, their disjoint scores satisfy the particularly useful **radius-two local constraint**

    sum_(g∈B_2(x)) t_g ≤ 1  for every core vertex x.       (5)

Put L_x=sum_(g∈B_1(x)) t_g and B=sum_g t_g b_g=sum_x z_x L_x≤1. Hölder applied to (4), then Cauchy, gives

    T³/H ≤ (sum_g sqrt(t_g b_g m_g))² ≤ (sum_g m_g) B.     (6)

In particular T≤H^(1/3). All these inequalities persist under further deletions.

## Light-group truncation

Use ε=H^(−7/15), η=H^(−8/15), θ=H^(−1/6), ρ=H^(−1/15). All are in (0,1].

Discard v with V_v<ε, losing at most sqrt(H ε), since V_v²/k_v≤ε z_v. Next discard v with z_v>η. There are at most 1/η such parents. Group them by grandparent a, let n_a be their number there, and let B_a be the mass on descendants of a at distance at most two. We have b_g≤B_a and sum_a B_a≤3. The total of these V_v in each a-group is at most min(1,n_a B_a)≤sqrt(n_a B_a); indeed their hubs are at distance three from a. Cauchy bounds this loss by sqrt(3/η).

Let P be the set of light large v remaining at this stage (V_v≥ε, z_v≤η). Write M=z(P), c=1−M and q=z restricted to C−P. Keep these masses and P fixed through all subsequent deletions. The P-mass in every B_3(x) is at most η/ε, since each such v has score V_v≥ε on disjoint hub children all within B_4(x).

Delete all g-groups below a vertex a whose P-mass on descendants at distance at most eight exceeds θ. The number of such a is at most 9/θ; each deleted set has weight at most 1 by (5). For any remaining t_g>0, take a retained child v and hub child h of v. This center hits the entire g-group because all its hubs are within distance four. Its dual ball B_5(h), inside the rooted subtree of a, has P-mass at most θ. Outside that subtree it is contained in B_1(parent(a)), if that parent exists. Thus with e0=θ+η/ε,

    t_g≤c+e0.                                            (7)

This argument uses a hub-parity center.

Discard g with b_g>H^(−1/6), losing at most H^(1/6) by B≤1. If t_g>H^(−1/12), the number of its retained v is at least t_g/b_g>H^(1/12); one of their disjoint descendant subtrees has q-mass ≤H^(−1/12). Choose h there. Outside that subtree B_5(h) is contained in B_3(g), since h is two edges below g. Its total P-mass is still ≤e0. With e=e0+H^(−1/12), we obtain, also trivially when t_g is smaller,

    t_g≤q(B_3(g))+e.                                     (8)

## Complementary dual budgets

Call a vertex a heavy if the q-mass of its children exceeds ρ. Delete all g in B_2(a) for each heavy a, losing at most 1/ρ by (5). Also delete g in B_1(root), losing at most 1. After all these deletions let

    X={x:q_x>0 and L_x>0},       R=q(X).

Every x∈X is nonroot and its parent has total q-mass of children at most ρ (otherwise B_1(x) would have been deleted). In particular q_x≤ρ. The following cross-mass estimate is crucial:

    J=sum_(x∈X) q_x z(P∩B_4(x)) ≤ 5η/ε+6ρ.              (9)

To see this, first fix x and count v∈P within four edges with depth(v)≤depth(x). At their lowest common ancestor the distance along the v side is at most two; thus all these v lie in the radius-two balls of at most five ancestors of x. Their total mass is at most 5η/ε. For the other pairs fix v. The shallower x is either one of at most four ancestors of v, or the child of an ancestor of v at distance two or three from v: with both branches nonzero, the x side is strictly shorter, and their sum is at most four. The relevant x on the ancestor chain each have q_x≤ρ, and the two other sets each have total q-mass at most ρ by their common parent. Multiply by z_v and sum to get 6ρ. This proves (9).

We now bound the dual sum B=B_P+B_q, where B_P=sum_(v∈P) z_v L_v and B_q=sum_(x∉P) q_x L_x.

For x∈X with a child y, center y hits all the hub groups indexed by B_1(x), since their hubs have distance at most four from y. Outside y's descendant subtree its dual ball B_5(y) is contained in B_4(x); inside, every point is a descendant of x at distance at most six. Hence

    L_x ≤ c+z(P∩B_4(x))+z(P∩Desc_6(x)).

The second additional term contributes at most 7ρ M after multiplying by q_x and summing, as each P vertex has at most seven relevant ancestors and q_x≤ρ. If x is a leaf, then L_x=t_parent(x)≤c+e0. In the separation-twelve same-parity case all nonzero t_g have hub parity; when x has hub parity, L_x=t_x≤c+e0 instead. When x has the opposite parity, the child y has hub parity and the preceding dual-ball argument is valid. Consequently in both cases

    B_q ≤ c R + J + 7ρ M + c e0.                          (10)

For the P-mass, write L_v=t_parent(v)+t_v+sum_(g child v)t_g. The last two terms contribute at most 2η T, since z_v≤η and each g has at most one parent. Define m_g^0=sum_(v∈P child g) z_v, even counting deleted v. We have sum m_g^0≤M, and by (8),

    sum_g m_g^0 t_g ≤ M(c−R+e)
                         + sum_g m_g^0 q(X∩B_3(g))
                     ≤ M(c−R+e)+J.

The last bound holds since any x in B_3(g) is within four edges of each child v of g. Thus

    B_P ≤ M(c−R+e)+J+2η T.                               (11)

Combining (10), (11), and (9), using e0≤2ρ, e≤3ρ, J≤11ρ, η T≤ρ, yields

    B ≤ M(c−R)+c R +36ρ.

The final retained m_g in (6) sum to at most M. Consequently

    T³/H ≤ M[M(c−R)+cR]+36ρ ≤ 4/27+36ρ.                 (12)

Indeed the expression without error is affine in 0≤R≤c=1−M; the two endpoints give M²(1−M) and M(1−M)², each at most 4/27. The discarded mass is at most 9+sqrt(H ε)+sqrt(3/η)+10H^(1/6)+1/ρ+1≤24H^(4/15). By concavity of the cube root, (12) adds at most 36/(3(4/27)^(2/3)) H^(4/15)<43 H^(4/15) to the leading bound. This proves (1), including the explicit constant 70.

## Sharpness, two budget regimes, and domination deficit

Use [the exact height-five packing formula](height-five-sharp-agent37.md). Its family with 2k top branches, one unary b and g in each, k bottom parents per g and k hubs per bottom parent has H=2k³, unit weights S=H, and W=3k²−k. Another family has k top branches, one b each, k g per b, one bottom parent per g and 2k hubs per bottom parent. In the exact formula M=k², R=k(2k−1), s_a=t_b=2k², u_g=2k, M_a=M_b=k. Its four terms have maximum 3k²−k as well (k≥1). Both attain S³/(H W³)→4/27. All hubs have the same parity, and both separation conventions are covered.

Any asymptotically sharp sequence in (1), with H→∞, has its normalized pair (M,R) after the stated deletions approaching the set {(2/3,0),(1/3,2/3)}. This follows by compactness, (12), and the unique maxima of the two endpoint polynomials; the two are never equal at their respective maxima. This is a necessary budget dichotomy, not a classification of tree geometry.

For p=10 and fixed d≥10, apply [the general linear-core lemma](all-p-universal-deficit-agent51.md) and [the even-radius loss-free extension](even-marked-core-agent19.md). If δ=n−Qγ_d^10(T), Q=d−4, the tree has a connected core of order N0=O_d(δ+1) and L private length-Q legs attached to H hubs, with weights w_h=s_h−1, S=L−H and δ≥H+QW. If H=0 the core bound suffices directly. Otherwise

    n=N0+QL
      ≤ O_d(δ+1)+(δ−H)[(4H/27)^(1/3)+70H^(4/15)]
      ≤ (3(4/27)^(1/3)/4^(4/3)) δ^(4/3)
                       + O_d((δ+1)^(19/15)).

Here H≤δ, and the leading maximum of (δ−H)H^(1/3) is at H=δ/4. The balanced height-five construction already gives δ_min≤2√2 n^(3/4)+O_d(n^(1/2)) at every sufficiently large n. For a minimizing tree δ=O_d(n^(3/4)); the error in the n-bound is O_d(n^(19/20)). Inverting (or using the mean value theorem near the positive leading root) gives δ_min≥2√2 n^(3/4)−O_d(n^(7/10)), proving (2). For extremal sequences H/δ→1/4 and the weighted bound is asymptotically tight, by the strict maximum and the two inequalities above.

The general core and even-radius extension inputs remain subject to independent review in the repository. No use of them is made in proving (1). For p=11 with both hub parities, separate application of (1) to each parity and Hölder yields only S≤W[(16H/27)^(1/3)+140H^(4/15)]; this is not claimed sharp. The arbitrary-depth mixed-parity and mixed-short-leg odd-radius analysis is still needed.

## Reproduction

The companion checker [p10-joint-dual-agent37.py](../sims/p10-joint-dual-agent37.py) independently evaluates exact weighted packing by a distance-state tree DP, constructs an optimal primal-dual solution, projects it to the core, and checks the geometric and budget inequalities using rational arithmetic and varied rational truncation thresholds. It passed 400 cases (200 arbitrary p=10, 200 same-parity p=11). Nonzero X,P,T,J counts are 80,262,113,80. Finite tests supplement the analytic proof and do not imply universal correctness.
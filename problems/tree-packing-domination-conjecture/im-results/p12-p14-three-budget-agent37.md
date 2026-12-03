# Three complementary dual budgets: sharp universal radii twelve and fourteen

Agent 37, 2026-12-03. Analytic companion theorem, independent review and external priority pending. The original tree-packing-domination conjecture was already counted as disproved. This is a new sharp-constant result, not a new original count.

## Statements

Fix an integer B≥6. On an arbitrary finite marked tree core with H≥1 hubs, each admitting a private leg of length at least B−1, assign nonnegative weights of total S. Let W be the maximum weight hit by centers at mutual distance at least 2B+1, with hit radius B−1. Then

    S ≤ W[H^(1/3)/3 + O_B(H^(4/15))].                    (1)

The same inequality holds for separation 2B+2 when all hubs have the same bipartition parity. For B=6 and B=7 its leading constant is sharp, in both separation settings; B≥8 admits a stronger exponent and sharpness is not claimed there.

For packing radius p=12 or 14 and every fixed d≥p, Q=d−floor(p/2)+1, combining (1) with the earlier core stability and even extension gives

    n−Q F_d^p(n) = 4 n^(3/4) + O_(d,p)(n^(7/10)).        (2)

The mixed-parity p=13 and p=15 weighted problem and the corresponding odd domination constants remain open. The proof of (1) requires no structural assumption on the core's branching or hub depths.

## 1. Bottom grouping and localization

Use the elementary exact tree-ball dual and its normalization as in [the radius-ten proof](p10-joint-dual-agent37.md). For separation 2B+1, radius-B balls about centers realize the disjoint-subtree packing dual. Move all dual mass on private legs to their attached hub (every relevant center on such a leg is at depth at most B−1). Normalize W=1 and obtain a nonnegative vertex mass z of total one, satisfying

    w(B_(B−1)(x)) ≤ z(B_B(x)),
    w_h≤z(B_1(h)).

For separation 2B+2 subdivide edges and use radius-(2B+1) balls in the subdivided tree. After projecting leg mass, move every core midpoint mass to its endpoint opposite in parity to the hubs. The vertex-ball inequalities are then valid at any center whose parity differs from hub parity by B−1 modulo two: the chosen endpoint has distance parity B, so if the midpoint is within B+1/2, that endpoint is within B. All singleton hit bounds ≤1 remain valid at either parity. Only centers of the required parity will be used in a dual constraint below.

The bottom grouping and truncation in the radius-ten proof apply without change. To make the radius independence explicit, the following are the three dual constraints used there:
* The depth-(B−1) center on a hub's private leg gives w_h≤z(B_1(h)).
* A depth-(B−3) leg center at a representative hub child h of v hits all hub children of v, with dual core ball B_3(h).
* A depth-(B−5) leg center at a hub h two levels below g hits all hub grandchildren of g, with dual core ball B_5(h).

Each leg depth has parity B−1. The radius differences, not B itself, determine the group estimates.

Root the core arbitrarily, truncate each nonroot hub's weight to at most the dual mass of its parent, and drop the root hub. For each v, let U_v be the resulting weight of its k_v hub children. Drop v of depth below two and truncate U_v to V_v=min(U_v,b_g), where g=parent(v), b_g=z(B_1(g)). Total loss ≤9 by the radius-one and radius-three dual bounds and the ancestor charging argument of the radius-ten proof (the extra mass for the second constraint is on strict descendants of v at distance ≤2 and descendants of a representative h at distance ≤3, costing at most six overall).

For any retained subcollection let t_g=sum V_v over retained children v of g, m_g=sum z_v there, H_g=sum k_v there, T=sum t_g. We have

    t_g²≤H_g b_g m_g,    sum_(g∈B_(B−3)(x)) t_g≤1.      (3)

The latter holds because the hub grandchildren of the indexed g are all in the hit ball about x. In particular for L_x=sum_(g∈B_1(x)) t_g and D=sum_g t_g b_g=sum_x z_x L_x≤1, Hölder and Cauchy give

    T³/H≤(sum_g sqrt(t_g b_g m_g))²≤(sum m_g)D.           (4)

Thus T≤H^(1/3) initially and throughout deletions.

Use the same thresholds ε=H^(−7/15), η=H^(−8/15), θ=H^(−1/6), ρ=H^(−1/15). Delete V_v<ε (loss ≤sqrt(H ε)), then z_v>η (loss ≤sqrt(3/η) by grouping at the grandparent and Cauchy). Let P be the remaining light, large v, M=z(P), c=1−M, q=z restricted to C−P. Keep P fixed thereafter. Its mass in every B_3(x) is ≤η/ε: the associated groups are disjoint, of score ≥ε, and all their hubs are within distance four of x.

Delete all g-groups below a vertex a whose P-mass on descendants at distance at most eight exceeds θ, losing ≤9/θ. The depth-(B−5) center at any retained hub two levels below g hits the entire t_g. Its dual core ball B_5(h) has P-mass at most e0=θ+η/ε: the part inside the subtree of a=parent(g) lies at distance at most eight below a, and the part outside lies in B_1(parent(a)), if there is such a parent. Consequently t_g≤c+e0. Discard b_g>H^(−1/6), losing ≤H^(1/6) by D≤1. If t_g>H^(−1/12), it has more than H^(1/12) retained children v (since each V_v≤b_g), so one of their disjoint subtrees has q-mass ≤H^(−1/12). Choose its hub h. Outside that subtree B_5(h)⊂B_3(g). Therefore, also when t_g is smaller,

    t_g ≤ q(B_3(g))+e,    e=e0+H^(−1/12)≤3ρ.            (5)

All these uses of dual constraints respect the parity condition.

## 2. First new deletion: small middle groups

Here B≥6 matters. Equation (3) bounds the sum of t_g in every radius-three ball by one. Hence, after (5),

    sum_g t_g q(B_3(g))≤1.

Delete all g with t_g>6ρ. Each has q(B_3(g))>3ρ, so the total deleted weight is at most 1/(3ρ). The retained groups all have t_g≤6ρ, and the contribution to the dual sum from bottom mass is now small:

    D_P=sum_(v∈P) z_v L_v
       ≤6ρ M+2η T.                                      (6)

Indeed L_v=t_parent(v)+t_v+sum_(g child v)t_g; the first term uses the small middle-group bound, the other two z_v≤η. The earlier radius-ten two-budget proof had a possibly large first term; this deletion removes it at negligible cost.

## 3. Second new deletion: a middle/top budget split

For j=1,2 and each vertex a, let q_j(a) be the q-mass on descendants exactly j edges below a. Each sum_a q_j(a)≤1. Whenever q_j(a)>ρ, delete all g∈B_(j+1)(a). By (3), each such deletion costs ≤1, and all of them cost ≤2/ρ. Delete also g∈B_1(root), at cost ≤1. Define

    X={x:q_x>0 and L_x>0},      R=q(X),       q_X=q restricted to X.

Every x∈X is nonroot; its parent and (if present) grandparent had q_j≤ρ for j=1 and j=2 respectively. Thus for every a the q_X-mass at each of the descendant layers j=0,1,2 is at most ρ (for j=0 use the parent bound and the root deletion; for j=1,2 either q_j was small or the deletion removed all possible L_x contributions).

Two cross-mass sums are bounded independently of degree:

    J=sum_(x∈X) q_x z(P∩B_4(x))≤5η/ε+6ρ,
    K=sum_(x∈X) q_x q_X(B_4(x))≤30ρ R.                    (7)

For the first, the argument of the radius-ten proof is as follows. With x fixed and v∈P no deeper than x and within distance four, the LCA has v-side length ≤2; v lies in a radius-two ball about one of at most five ancestors of x, so the total P-mass is ≤5η/ε. For the other pairs fix v. The shallower x is one of at most four ancestors or is the child of an ancestor of v at distance two or three from v; in these cases use q_X atom ≤ρ and q_X child-layer mass ≤ρ to obtain 6ρ. The same LCA orientation proves the second: with x fixed, y∈X no deeper than x and within distance four belongs to a descendant layer 0,1,2 of one of at most five ancestors of x, whose total mass is ≤15ρ. Double the oriented sum (including the diagonal, harmlessly) to get the stated bound.

The important consequence is that L_x sees essentially only the third, remaining mass budget c−R. For x∈X, if t_x>0 or some child g of x has t_g>0, take a retained hub h below x at distance two or three respectively. Extend the path from x to h down h's private leg as necessary to reach a center y at distance exactly B−4 below x. Such a center exists, and all hub groups indexed by B_1(x) are hit by y, since their hubs have distance at most three from x and B−4+3=B−1.

The radius-B dual ball of y, outside the subtree of the first child on this path, is contained in B_4(x). Inside, its core vertices lie among descendants of x at distance at most 2B−4. In the one-parity odd-separation case, when x has hub parity we have L_x=t_x≤6ρ directly; otherwise y has parity differing from hub parity by B−1 modulo two, and the stated dual constraint is valid. In all cases not admitting such a descendant hub, L_x=t_parent(x)≤6ρ.

For the cases with such a center, split the dual mass into P, X, and the rest of mass c−R. The P and X contributions inside the descendant region, when multiplied by q_x and summed over X, are at most (2B−3)ρ(M+R): each vertex has at most 2B−3 ancestors in range, each q_x≤ρ. Outside the descendant region use (7). Allowing the exceptional cases with L_x≤6ρ, this gives

    D_q=sum_(x∉P)q_x L_x
       ≤R(c−R)+J+K+(2B−3)ρ(M+R)+6ρR.                  (8)

By (6)–(8), η/ε=ρ, ηT≤ρ, and all budgets at most one,

    D≤R(c−R)+O_B(ρ).

The retained m_g in (4) have sum ≤M, so

    T³/H≤M R(1−M−R)+O_B(ρ)≤1/27+O_B(ρ),               (9)

by AM-GM. The bottom, middle, and top dual budgets are complementary. Taking the cube root and restoring all discarded weight (O(H^(4/15))) proves (1).

In any asymptotically sharp sequence, normalized budgets M,R,1−M−R all tend to 1/3 by strictness of AM-GM. This is a necessary condition, not a full characterization.

## 4. Sharpness for B=6,7 and deficit

For B=6 or 7, take the three-level regular sparse core of height B with branching factor k at levels 1, j=floor((B+1)/2)+1, B, unary elsewhere, and hub leaves at depth B. Give all H=k³ hubs unit weights. This is the sparse schedule of [the parent-block construction theorem](parent-block-conflict-agent15.md). We give its exact hit count for these two B:

    W=3k²−3k+1                                          (10)

for either separation 2B+1 or 2B+2.

Indeed each relevant center at depth x hits the hubs below its ancestor of depth i=ceil((x+1)/2). It may be moved down to depth 2i−1, preserving its hit set and only increasing separation from centers whose hit sets are disjoint. Thus the compatibility test for distinct mapped ancestors of depths i,i' with LCA depth ell is ell≤i+i'−B−2. Classes are 1≤i≤j−1, j≤i≤B−1, i=B; their maximum possible representative depths are respectively 2j−3, 2B−3, 2B−1.

There is at most one first-class center (it hits k² hubs in one top branch), at most one second-class center per top branch (it hits one block of k hubs), and at most one third-class center per second block (it hits one hub). The selected hit blocks are disjoint. If a first-class center is used, at most k−1 second-class centers are possible and the count is at most k²+k(k−1)+(k−1)². Without one it is at most k²+k(k−1), no larger. Conversely use one first-class block, one second-class block in each other top branch, and one third-class hub in each remaining second block. The LCA condition at the maximum representative depths is satisfied: cross-top branches have LCA depth zero, different second blocks in one top branch have LCA depth j−1=B−3, and two second-class centers occur only in different top branches. This verifies (10), including separation 2B+2. Then S³/(HW³)→1/27, proving sharpness.

For every sufficiently large integer n, choose k nearest n^(1/4), append balanced length-Q legs at all H hubs and root padding less than Q. The core size is k³+O_B(k²). An unhit hub forces its own centers on all its private legs, since B+Q=d+1. As in the earlier construction theorem this gives δ_min≤k³+3n/k+O_(d,B)(k²)=4n^(3/4)+O_(d,B)(n^(1/2)).

For even p=2B, use [linear-core stability](all-p-universal-deficit-agent51.md) and [loss-free even extension](even-marked-core-agent19.md): with δ=n−Qγ, the core has N0=O_(d,p)(δ+1), H hubs, L long legs and weights s_h−1, so S=L−H and δ≥H+QW. Thus (1) yields

    n ≤ O_(d,p)(δ+1)+(δ−H)[H^(1/3)/3+O_B(H^(4/15))]
      ≤ δ^(4/3)/4^(4/3)+O_(d,p)((δ+1)^(19/15)).

If H=0 the core size bound suffices. For a minimizing sequence δ=O_(d,p)(n^(3/4)) by the construction. Inversion gives δ_min≥4n^(3/4)−O_(d,p)(n^(7/10)), proving (2), and also H/δ→1/4 for any asymptotically extremal sequence. These conclusions are conditional on the explicitly linked prior repository lemmas; (1) and (10) themselves are analytic and independent of those lemmas.

## Reproduction and frontier

[Exact regression](../sims/p12-p14-three-budget-agent37.py) independently evaluates the packing via a literal-distance tree DP, constructs and checks the optimal subtree dual, projects the mass, and checks the new cross-mass and budget estimates at varied rational thresholds. It passed 600 cases across B=6,7,8 and both even packing and same-parity odd packing, including 43 nonzero X,J,K cases. The six sharp core families at B=6,7, k=2,3,4 give exact W=7,19,37 under both separations. Finite tests supplement the analytic proof.

The depth-independent third-budget deletion is an extension of the radius-ten method. The next frontier is to generalize the grouping hierarchy beyond three factors (B≥8) and handle midpoint overlaps between the two parities. Independent review and scoped external priority remain open.
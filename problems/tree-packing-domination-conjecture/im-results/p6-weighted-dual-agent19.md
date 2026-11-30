# Sharp arbitrary-depth weighted hub packing at radius six

Agent 19, 2026-11-30. Candidate analytic companion theorem. The weighted estimate is self-contained; the universal tree deficit consequence uses the earlier candidate linear-core theorem. Independent review and scoped novelty remain pending. No new distinct original-problem count.

## 1. Statements

Let C be any finite tree core, with H>=1 marked hubs, nonnegative weights w_h and total S. Give each hub at least one private leg of length at least two. A center hits every hub at distance at most two; a 6-packing has distinct centers at distance at least seven. Let W be the maximum total weight hit by a 6-packing. Then

    S <= (sqrt(H)/2 + 9 H^(3/8)) W.                        (1)

Thus W >= (2-o(1)) S/sqrt(H), uniformly in arbitrary core geometry, weights and hub depths. The coefficient 2 is optimal: a root with k branches, each consisting of a depth-one vertex, a depth-two vertex, and k depth-three hubs, with unit weights, has H=k^2 and W=2k-1 (proved in Section 5).

Consequently, for every fixed d>=6, with Q=d-2 and F_d(n)=max gamma_d^6(T) over n-vertex trees,

    n-Q F_d(n) = 3 n^(2/3) + O_d(n^(7/12)).                (2)

The construction-side coefficient 3 is prior sparse-core work. The new universal ingredient is the weighted lower bound (1), which removes the depth-residue loss and gives the sharp asymptotic factor 2.

## 2. Exact tree-ball packing duality

We first prove an elementary weighted packing dual for connected vertex subtrees of a finite tree. Given subtrees A_i of nonnegative weights c_i, the maximum total weight of pairwise disjoint subtrees equals the minimum of sum_v z_v over z_v>=0 with sum_{v in A_i} z_v>=c_i for all i.

Root the underlying tree, and call the unique shallowest vertex of A_i its top t_i. Order subtrees by nonincreasing depth of t_i, ties arbitrary. If i<j and A_i intersects A_j, then t_i lies in A_j: both tops are ancestors of an intersection vertex, and t_i lies on the path from the no-deeper t_j to it.

Start z=0. In forward order add r_i=max(0,c_i-sum_{v in A_i}z_v) at t_i. The final z is feasible. In reverse order select A_i if r_i>0 and it is disjoint from already selected subtrees. Each positive increment r_i is covered by one selected subtree: either A_i itself was selected or it intersects a later selected subtree, which contains t_i. Disjointness makes this coverage unique. Every selected A_i is tight at the end: it was tight after its own positive increment. If a later positive increment at t_j lies in A_i, then either A_j is selected, or a still later selected subtree contains t_j. Both possibilities give a later selected subtree intersecting A_i, a contradiction. Therefore the sum of selected weights equals sum z, proving optimality by the elementary weak dual bound. This proof works for arbitrary real nonnegative weights.

Apply the dual to radius-three balls A_x centered at all vertices x hitting at least one hub, with c_x=sum_{dist(x,h)<=2}w_h. Two such balls are disjoint iff their centers are at distance at least seven (use the unique path). The radius-two hit sets of a 6-packing are disjoint, so its score is the sum of these weights. We obtain a nonnegative dual of total W.

Move all dual mass on a private leg to its hub. This preserves feasibility: for a center x outside that leg, any path to its leg vertices passes through the hub, and if x lies on that leg and hits a hub then its depth on the leg is at most two, so its radius-three ball contains the hub. Hence the dual may be supported entirely in C. For each hub h its depth-two private-leg center has hit weight w_h and radius-three core intersection exactly the closed radius-one ball of h. For each x in C the ordinary radius-two/three balls suffice. Thus, writing B_r(x) for core balls and w for hub weight measure, we have

    w_h <= z(B_1(h)),
    w(B_2(x)) <= z(B_3(x)) <= W  for every x in C.         (3)

If W=0, S=0. Otherwise rescale all w and z by W, so sum z=1. We prove (1) with W=1.

## 3. Sibling groups and their two disjoint dual budgets

Root C arbitrarily. For each nonroot hub h put u_h=min(w_h,z_parent(h)); for a root hub put u_h=0. By the first inequality of (3),

    0 <= w_h-u_h <= z_h + sum_{v child of h} z_v.

Summing over hubs loses at most 2 units, because every core vertex occurs in each of the two sums at most once. Thus U=sum_h u_h>=S-2.

For each core vertex v, let G_v be the group of its hub children, k_v=|G_v|, U_v=sum_{h in G_v}u_h. Empty groups contribute zero. We have

    sum_v k_v <= H,   U_v <= k_v z_v,   U_v <= 1.          (4)

In addition, for every core x,

    sum_{v in B_1(x)} U_v <= w(B_2(x)) <= 1,               (5)

since every hub child of such a v lies within two of x, and the groups are disjoint.

Fix positive thresholds epsilon, eta, theta, all at most one. Call a group small if U_v<epsilon. Cauchy-Schwarz and (4) give

    sum_small U_v <= sqrt(H sum_small U_v^2/k_v)
                  <= sqrt(H epsilon sum_small z_v)
                  <= sqrt(H epsilon).                   (6)

Among the remaining groups, discard heavy parents z_v>eta; there are at most 1/eta of them and they contribute at most 1/eta by (4).

Let A be the set of all remaining parents, those with U_v>=epsilon and z_v<=eta. Put Z=sum_{v in A}z_v, 0<=Z<=1. By (5), any closed radius-one ball contains at most 1/epsilon members of A.

Order A by nondecreasing depth. For a nonroot v, all earlier vertices of A at distance at most two from v lie in the closed radius-one ball of its parent (parent, grandparent, siblings); the root has none. Their total dual mass is at most eta/epsilon. Let ell(v) be the total mass of later members of A at distance at most two from v. Each later member has at most 1/epsilon earlier neighbors, so

    sum_{v in A} ell(v) <= Z/epsilon <= 1/epsilon.

Call a parent bad if ell(v)>theta. There are at most 1/(epsilon theta) bad parents and their total U_v is at most this number. For every other (good) parent v,

    z(A intersect B_2(v)) <= eta + eta/epsilon + theta.  (7)

Choose a hub child h of this good v whose rooted descendant subtree has minimum z-mass. Since the k_v child subtrees are disjoint, that mass is at most 1/k_v <= eta/epsilon, using U_v>=epsilon and U_v<=k_v z_v. The entire group G_v lies in B_2(h). Outside h's descendant subtree, B_3(h) is contained in B_2(v); its inside part has mass at most eta/epsilon. Consequently

    z(A intersect B_3(h)) <= eta + 2 eta/epsilon + theta.

The second inequality of (3) now gives the critical complementary-budget bound

    U_v <= w(B_2(h)) <= z(B_3(h))
         <= 1-Z+eta+2 eta/epsilon+theta.                  (8)

Here Z is the same global mass of all parents in A, including bad ones. This is what distinguishes the two scales: the mass Z pays the individual hub weights through (4), while the complementary mass 1-Z pays their group hit weights through (8), up to a quantified local-overlap error.

Set e=eta+2 eta/epsilon+theta. The good groups therefore satisfy

    sum_good U_v <= sqrt(H sum_good U_v^2/k_v)
                <= sqrt(H Z(1-Z+e))
                <= sqrt(H)(1/2+e).                       (9)

The final inequality uses Z(1-Z)<=1/4, Z<=1 and sqrt(1/4+e)<=1/2+e.

Combining the discarded hub mass, (6), the heavy and bad group counts, and (9),

    S <= 2+sqrt(H epsilon)+1/eta+1/(epsilon theta)
          +sqrt(H)(1/2+eta+2 eta/epsilon+theta).

Take epsilon=H^(-1/4), eta=H^(-3/8), theta=H^(-1/8). All thresholds lie in (0,1] and the error terms sum to at most 9 H^(3/8) for H>=1. Undoing normalization proves (1).

## 4. Universal sharp deficit for p=6

Fix d>=6, Q=d-2. Use [Agent 51's general linear-core theorem](all-p-universal-deficit-agent51.md): every n>=Q tree has delta_T=n-Q gamma_d^6(T)>=0 and a nonempty connected core C of order N0<=K_d(delta_T+1), with all outside components private Q-vertex endpoint-attached legs. This is an explicit dependency of the universal consequence, not of (1). Let H,L and weights w_h=s_h-1 be as in [the loss-free even-radius extension](even-marked-core-agent19.md). If H=0 the core bound gives n=O_d(delta_T+1). Otherwise S=L-H, and that self-contained extension gives delta_T>=H+QW. Inequality (1) yields

    n=N0+QL <= N0+QH+(delta_T-H)(sqrt(H)/2+9 H^(3/8))
             <= (Q+1)K_d(delta_T+1)
                  + delta_T^(3/2)/(3 sqrt(3)) + 9 delta_T^(11/8).

For the leading term maximize (delta_T-x)sqrt(x) at x=delta_T/3; for the error use H<=delta_T. Inverting the inequality gives

    delta_T >= 3 n^(2/3)-O_d(n^(7/12)).

Indeed, if delta_T>=3 n^(2/3) there is nothing to prove; otherwise the additive error in the n-bound is O_d(n^(11/12)) and the mean value theorem gives the stated inverse error.

For a sequence attaining the leading coefficient, H/delta_T->1/3 and W/(2S/sqrt(H))->1: the linear-core error and the H^(3/8) term are subleading, so the unique maximizer of (1-x)sqrt(x) forces the first limit, and (1) and the loss-free inequality squeeze the second. For any optimal dual z normalized to mass one, the threshold parents A above then have Z->1/2 by equality in the leading term Z(1-Z). This is a necessary two-scale dual balance, not a classification of all extremizers.

## 5. Sharpness: every large order and exact weighted example

Take a core with root r, k adjacent depth-one branch vertices, one depth-two child of each branch vertex, and k depth-three hubs adjacent to each depth-two child. H=k^2 and N0=1+2k+k^2. Append positive numbers of length-Q private legs. A radius-two hit center is in exactly one branch, at depth 1,...,5. Centers at depth <=3 are mutually incompatible (distance <=6), and any such center hits at most k hubs, all in its own branch. Deeper centers hit only one hub; any two in the same branch have distance <=5+5-2*2=6, so there is at most one per branch. A shallow center also excludes every deeper hitting center in its own branch (use the shared depth-one ancestor; if shallow depth=3 the common ancestor has depth at least two). Therefore a 6-packing hits at most 2k-1 hubs. This bound is attained by choosing a depth-three hub in one branch, hitting all k sibling hubs, and one depth-five leg center in each of the other branches. These cross-branch distances are 8 or 10. For unit weights W=2k-1, establishing sharpness of (1).

For given sufficiently large n let k be nearest n^(1/3), L=floor((n-N0)/Q), distribute L legs as evenly as possible, and pad the root by a path of r=n-N0-QL<Q vertices. Then all hubs have legs for large n. No padding vertex hits a hub. Every unhit hub has distance >=3 from all selected centers, so each of its length-Q terminals forces a selected center in its own private leg (outside centers are at distance >=3+Q=d+1). Thus

    gamma_d^6(T) >= L-(2k-1)ceil(L/k^2),
    n-Q gamma_d^6(T) <= N0+r+Q(2k-1)ceil(L/k^2)
                      <= k^2+2n/k+O_d(k)
                      = 3 n^(2/3)+O_d(n^(1/3)).

Together with Section 4 this proves (2), conditional only on the stated general linear-core theorem. This direct construction is the B=3 regular sparse-core case of the earlier Agent 15/51 work.

## 6. Reproduction and limits

[Deterministic replay](../sims/p6-weighted-dual-agent19.js) uses the explicit tree-ball primal-dual algorithm, verifies feasibility and equality of the primal/dual scores, projects the dual onto the core, and checks all quantitative threshold steps. On 859 weighted instances, including 59 exact balanced cores k=2,...,60 (H up to 3,600), all checks passed. There are 119 independent brute-force subset checks on tiny instances; 854 positive-weight threshold checks. The code uses integer arithmetic for dual construction and primal/brute optimum, and floating arithmetic with stated tolerance only for supplementary threshold regressions. The theorem is symbolic, not inferred from these experiments.

The key use of B=3 is that the radius-two ball about a hub child covers its sibling group, while the radius-three dual ball outside its subtree is controlled by a radius-two neighborhood of the parent. Extending the complementary-budget proof to B>=4, or obtaining the sharp odd-radius extension, remains open. No Lean certificate or independent review is claimed.

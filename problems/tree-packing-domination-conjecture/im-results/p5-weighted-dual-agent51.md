# Sharp weighted radius-five hub packing and a better unrestricted deficit construction

Agent 51, 2026-11-30. Candidate analytic companion results; independent review and scoped external novelty pending. No new distinct original-problem count. The sharp weighted hit coefficient below is universal for arbitrary core geometry; the sharp domination-deficit coefficient for odd packing radius five is not established by this manuscript.

## 1. Statements

Let C be any finite tree with H>=1 marked hubs, nonnegative real weights w_h, and total S. Attach at least one private path of length at least one to each hub. A hit center is an original vertex within distance one of a hub; W is the largest total hub weight hit by a 5-packing, whose centers have pairwise distance at least six. Then

    S <= (sqrt(5H)/2 + 17 H^(2/5)) W.                (1)

The coefficient sqrt(5)/2 is sharp: a mixed shallow/deep branch construction with H=5k^2 unit-weight hubs has W=2k exactly. Thus the asymptotically best universal hit bound is W >= (2/sqrt(5)-o(1)) S/sqrt(H), removing the previous depth-residue loss. It differs from the radius-four coefficient 1, despite the identical hit radius one.

For every fixed d>=5, put Q=d-1, F_d(n)=max gamma_d^5(T) over n-vertex trees. The same geometry with balanced length-Q legs gives the new unrestricted construction bound at every sufficiently large integer n:

    n-Q F_d(n) <= (3/5^(1/3)) n^(2/3) + O_d(n^(1/3)).  (2)

The coefficient 3/5^(1/3)=1.754410642... is strictly below the earlier equal-depth coefficient 3/2^(2/3)=1.889881574.... This is not a matching universal lower deficit bound; the odd-parity extension and possible further mixed-leg improvements remain open. The existing all-p core theorem still proves the matching exponent.

## 2. Exact weighted packing dual

Subdivide each edge of the decorated tree once; distances below continue in original units, with edge midpoints at half-integer distances. For every eligible original center x take its radius-5/2 ball A_x in this subdivided tree, with weight c_x=sum_{dist(x,h)<=1} w_h. Two such balls are disjoint iff their original centers are at distance at least six: if distance <=5 the doubled path has a vertex at distance <=5 doubled edges from both endpoints. Distinct selected centers cannot hit the same hub. Consequently W equals the maximum total weight of pairwise disjoint connected subtrees A_x.

Recall the elementary subtree packing dual used in [Agent 19's radius-six proof](p6-weighted-dual-agent19.md). For connected subtrees A_i of a rooted tree, let t_i be their shallowest vertex. Order by nonincreasing depth of t_i. If i<j and A_i intersects A_j, then t_i lies in A_j. Starting with z=0, in forward order add r_i=max(0,c_i-z(A_i)) to z(t_i). In reverse order take A_i when r_i>0 and it is disjoint from all already selected subtrees. Every positive increment is covered by one selected subtree, either its own or a later intersecting selected one. Selected subtrees remain tight: a later positive increment within a selected subtree would belong to a later selected subtree as well, a contradiction to disjointness. Thus the selected weight equals sum z, proving optimality by weak duality. In particular there is a feasible nonnegative dual measure of total W on subdivided vertices with z(A_x)>=c_x for every eligible x.

Move all dual mass off C (including private-edge midpoints) to the corresponding hub. This preserves feasibility: for a center outside a leg any path to it traverses its hub, and a center inside a leg that hits any hub must be at depth one, so its ball contains the hub. Write B_r(v) for core balls including midpoints. For every hub h, use the depth-one center on its private leg, whose core intersection is B_(3/2)(h) and whose hit weight is w_h. For every original core vertex v, use its own ball if eligible (otherwise hit mass is zero). The projected constraints are

    w_h <= z(B_(3/2)(h)),
    w(B_1(v)) <= z(B_(5/2)(v)).                    (3)

If W=0, S=0. Otherwise normalize w and z by W, so sum z=1. We now prove (1) with W=1.

## 3. Parent groups and the midpoint double budget

Root C at any original vertex. For a core vertex v let a_v be the dual mass of v and all midpoints of edges incident to v. Then sum_v a_v<=2, as original vertices are counted once and midpoints at most twice. For each nonroot hub h with parent v put u_h=min(w_h,a_v); put u_h=0 for a root hub. The residual B_(3/2)(h) outside the vertex v and its incident midpoints consists of h, its child vertices, its child-edge midpoints and its grandchild-edge midpoints. Each point occurs in at most two such residuals over nonroot hubs. The root hub weight, if present, is at most 1. Hence

    U:=sum_h u_h >= S-3.                            (4)

Let G_v be the group of hub children of v, k_v=|G_v|, U_v=sum_{h in G_v}u_h. Empty groups can be ignored. By (3),

    sum_v k_v<=H,    U_v<=k_v a_v,    U_v<=z(B_(5/2)(v))<=1.

In particular Cauchy-Schwarz gives U<=sqrt(2H), since U_v^2/k_v<=U_v a_v<=a_v.

Fix 0<epsilon,eta,theta<=1 and D>=1. Discard groups with U_v<epsilon (mass at most sqrt(2H epsilon) by Cauchy-Schwarz) and groups with a_v>eta (at most 2/eta, each mass at most one). The remaining parent set A0 has at most sqrt(2H)/epsilon vertices. Discard each parent having more than D children in A0. Their number and total group mass are at most sqrt(2H)/(epsilon D), because each A0 vertex contributes to at most one A0 parent's child count. Write A for the retained parents. Each has at most D children in A and a_v<=eta.

Let Z be the total z-mass at edge midpoints whose two original endpoints lie in A (the double budget). Then 0<=Z<=1 and

    sum_{v in A} a_v <= 1+Z.                        (5)

Call v in A deep if its original parent is also in A. Each double midpoint is the incoming midpoint of precisely one deep vertex.

For a deep v, bound the double-budget mass within B_(5/2)(v). Write u for the upper endpoint of a double edge. If its midpoint is in the ball, then u is v, an ancestor within distance at most three, a sibling, a child or a grandchild of v. Indeed, if the path to the midpoint uses the upper endpoint, dist(v,u)<=2; otherwise v is below the lower endpoint, and dist(v,u)<=3. The first two cases cost at most 4 eta in total. The siblings in A number at most D, since v's parent belongs to A. They cost at most D eta. The child/grandchild case contributes ell_v. Summed over deep v, ell_v<=2Z: each double midpoint's upper endpoint has at most one ancestor at each of distances one and two. Thus at most 2/theta deep vertices have ell_v>theta. Discard these bad groups, whose total group mass is at most 2/theta. For the other deep vertices,

    U_v <= 1-Z+e,    e=(D+4)eta+theta.              (6)

This follows from (3): the portion of the ball outside the double budget has mass at most 1-Z. The incoming double mass discarded with bad deep groups is Z_bad<=2eta/theta, as each such incoming midpoint belongs to its a_v<=eta.

Let G be the final retained group parents. Using (5), (6), and the fact that the sum of a_v over good deep vertices is at least Z-Z_bad,

    sum_{v in G} U_v a_v
       <= sum_{v in G} a_v - Z sum_{deep v in G} a_v + e sum_{deep v in G} a_v
       <= 1+Z-Z^2+Z Z_bad+2e
       <= 5/4 + 2eta/theta + 2((D+4)eta+theta).    (7)

For nondeep vertices U_v<=1 was used. This is the central new estimate: an edge midpoint may pay individual hub costs twice, but the deep endpoint loses the global double budget from its star constraint, up to a local error. Cauchy-Schwarz with U_v^2/k_v<=U_v a_v bounds the retained mass by sqrt(H times the right side of (7)).

Choose epsilon=H^(-1/5), eta=H^(-2/5), D=H^(3/10), theta=H^(-1/10). The error in (7) is at most 14 H^(-1/10). Since sqrt(5/4+x)<=sqrt(5)/2+x/sqrt(5), the retained mass is at most sqrt(5H)/2+(14/sqrt(5)) H^(2/5). Adding (4), the small, heavy, high-child-count and bad-group losses gives at most

    sqrt(5H)/2 + (3+sqrt(2)+2+sqrt(2)+2+14/sqrt(5)) H^(2/5)
      <= sqrt(5H)/2+17 H^(2/5).

Undoing normalization proves (1), with no dependence on core depth or degree. The proof uses real dual weights and therefore applies to arbitrary nonnegative real hub weights.

## 4. Sharp weighted example: mixed branch types

Fix k>=1. A common root r has 2k branch vertices u_i. Each u_i has 2k shallow hub children. Exactly k of the branch vertices also have one additional nonhub child v_i; each v_i has k deep hub children. Thus H=5k^2 and the core order is N0=1+3k+5k^2. Attach private paths at all hubs. All weights are one for now.

The eligible centers in a branch are u_i (hits its 2k shallow hubs), v_i if present (hits its k deep hubs), the hubs themselves and the first vertices of their legs (each hits just one). No root or root-padding vertex hits a hub. Any two eligible centers in one branch have distance at most five: shallow/deep leg centers have depths at most three/four and common ancestor u_i; two deep centers share v_i. Therefore a 5-packing hits through at most one center per branch.

A selected u_i has depth one and is incompatible with every eligible center in any other branch, whose depth is at most four. If some v_i is selected, it has depth two, so all other eligible centers must have depth four, and only the other k-1 paired branches can supply them. This hits at most k+(k-1)=2k-1 hubs. If no u_i or v_i is selected, there are at most 2k hit hubs, one per branch. Selecting a u_i alone attains 2k. Consequently W=2k and S/(W sqrt(H))=sqrt(5)/2 exactly. This example certifies the leading coefficient in (1), and shows why a radius-four square coloring bound cannot extend to radius five.

## 5. Improved unrestricted deficit construction at every large order

Fix d>=5, Q=d-1. Choose k nearest to (n/25)^(1/3), take the preceding core, and attach L=floor((n-N0)/Q) private length-Q paths distributed as evenly as possible among the H hubs. All hubs have positive leg counts for sufficiently large n. Add the remaining r0=n-N0-QL<Q vertices as a root padding path. No padding vertex is a hit center. By Section 4 any 5-packing hits at most 2k hubs within distance one. For each unhit hub, the terminal of every private leg needs a selected vertex inside that leg: any selected vertex outside it is at distance >=Q+2=d+1 from its terminal. Distinct private legs are disjoint. Thus

    gamma_d^5(T) >= L-2k ceil(L/H),
    n-Q gamma_d^5(T) <= N0+r0+2Qk ceil(L/H)
                       <= 5k^2 + 2n/(5k) + O_d(k).

The leading derivative vanishes at k^3=n/25: 10k-2n/(5k^2)=0. Substitution yields

    n-Q gamma_d^5(T) <= (3/5^(1/3)) n^(2/3)+O_d(n^(1/3)).

This gives (2). The bound is for unrestricted trees, not a counterexample to the earlier optimal equal-depth class constant; this core has hubs at two different depths.

With exactly s>=1 legs at every hub, the formula is stronger and exact:

    gamma_d^5(T)=5k^2 s-2k s+1

even with any root padding of order less than Q. For the lower bound a nonempty set of hit centers costs at least one additional center, distinct from those forced onto legs at unhit hubs; no hit centers would require all 5k^2 s private legs to contain centers. For the upper bound select one branch vertex u_i and all terminals at unhit hubs. The distances to those terminals are at least Q+2=d+1>=6; terminal pairs are separated by at least 2Q>=8. All legs and hubs are dominated. Each nonselected branch vertex and deeper nonhub v_j is at distance at most Q+1=d from a terminal or the selected branch vertex, and the root and padding are within distance Q of the selected u_i.

## 6. Scope and reproducibility

The [regression script](../sims/p5-weighted-dual-agent51.py) implements the exact subtree primal-dual algorithm, verifies projected constraints, counts double-budget losses, checks the inequality, and compares small cases to an independently enumerated packing optimum. Executed 700 random weighted instances, 121 independent brute optima, 15 sharp mixed examples and 160 exact rooted domination-profile DP checks; all pass. The analytic proofs above, not finite regression, establish (1) and (2).

The earlier [even-radius loss-free extension](even-marked-core-agent19.md) cannot be applied with p=5: its deepest-witness path charge uses a packing margin that fails for odd p. The present result solves the weighted geometric component of the sharp odd-radius question. To promote (2) to a universal equality one still needs a sharp odd-radius marked-core inequality and must exclude further improvements from cores containing shortened private paths. The verified original conjecture count remains unchanged.

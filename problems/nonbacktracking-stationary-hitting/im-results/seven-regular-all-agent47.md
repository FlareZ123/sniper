# Unrestricted sharp fixed-degree-seven Kemeny gap

Agent 47, 2026-12-10, #4444. Complete author-level mathematical/computational companion to Breen et al. Q3 (arXiv:2510.06650v1); independent review and scoped novelty remain pending. No new original-problem count. The preceding [finite reduction](seven-regular-reduction-agent47.md) is a proof dependency; all its residuals are closed here.

## Theorem

Over ALL connected simple 7-regular graphs of even order n, the maximum stationary first-hit minus projected arc-trace vertex Kemeny gap is

    max Delta = (7133687/57751344)n - 2 log_6 n + O(1).

The normalized sharp leading coefficient is 7133687/8250192. This holds for every sufficiently large even order. Delete bridges and contract their components to a weighted tree T, weighting each vertex by component order. Good components are singleton degree-seven hubs and nine-vertex one-port caps K9 minus two edges at the port and three disjoint matching edges on the remaining six vertices. Let B be the mass (sum of orders) of all bad components, and W the expected distance in T between independent uniform original vertices. Uniformly,

    c n - W - O(B+1) <= Delta <= c n - W - B/10000 + O(1),
    c = 7133687/57751344.

Every bounded-additive-error extremizer has B=O(1). The largest graph directly enumerated in the proof has nine vertices.

## 1. Local theorem and dependencies

As in the preceding checkpoint, for a simple biconnected H of order s and degree at most seven, k=sum(7-deg(v)), m=(7s-k)/2, write

    ell=1210499/8250192, eps=1/10000,
    A(s,k)=(c+1/7)s+ell(k-2)-1.

We prove J_H(a)<=A(s,k)-eps*s for all roots a, all k>=1, except the unique (9,1) cap, where the port root has J=A and all roots satisfy J<=A+1/329. The k=0 case holds for s>=49. Here J is base/modified target-star current cross-energy; J0 is the root-independent sum of base squares. The preceding paper gives J<=J0 and 3J0=W2+2F2/Z, where W2=sum w_e^2 and 2F2/Z=2 E sum_(f in T)1/c_f for unit edge leverage w and UST T. The exact chord for a valid uniform upper cap U is

    W2=(1/4+U)(s-1)-Um/4-S_U,
    S_U=sum (w_e-1/4)(U-w_e).

Write chord(U) for the first two terms. That paper proves the claim outside 14 explicit pairs, via its new omitted-edge reserve, scalar/tail check and tree DP. The residual closure follows.

## 2. Foster-coupled singleton correction and cumulative cuts

For degree d=7-b, let mu=sum incident w be expected UST degree. The leaf-probability argument in the preceding paper gives P(leaf)<=((d-mu)/(d-1))^(d-1), with mu_min=d(d+5)/(7d-1)<=mu<=d U. For any nonnegative leaf weight delta(d), the function f_d(mu)=delta(d)*((d-mu)/(d-1))^(d-1) is decreasing convex on the interval. Its chord gives f_d(mu)<=f_d(mu_min)-a_b*(mu-mu_min), a_b the nonnegative secant slope magnitude (zero for a degenerate interval). Omit b for which dU<mu_min, which cannot occur. Take the common a=min a_b. Foster sum mu=2(s-1) yields

    sum delta(d_v) P(v leaf)
      <= max_{b_v sum to k} sum_v [f_(7-b_v)(mu_min)+a mu_min] - 2a(s-1).       (1)

The maximum is a finite exact knapsack with precisely s vertices and k stubs. For (10,2),(11,1), take the minimum b0 of feasible nontrivial cut sizes using both necessary shore constraints of the preceding paper; b0 is 10,11 respectively. All nonsingleton cuts contribute <=2/b0 and the singleton correction is bounded by (1) with delta(d)=max(0,2/d-2/b0). Use chord(U). The strict margins 3(A-eps*s)-3J0 are >=236/1000,255/1000.

For other large pairs use baseline even B0 / odd B0+1, B0=8 or 10:

    2F2/Z <= 2(s-1)/B0-max(0,s-k)/(B0(B0+1))
              + sum_v [2/d_v-2/(B0+(d_v mod 2))] P(v leaf)
              + E sum_(z=2..B0-1) W_z Q_z,
    W_z=2/z-2/(B0+(z mod 2)),

where Q_z counts ONLY nontrivial tree cuts of size z; bound singleton term by (1). First select nontrivial cuts through each threshold z in the preceding quotient-tree DP, with all weights 1 and no reserve. This gives a valid cap C_z on their total count. For a tree whose selected cuts range through B0-1, all prefixes of its count vector are <=C_z. Rerun the DP storing count-vector -> minimum sum of endpoint reserves instead of scalar objectives. On merging subtrees add vectors and reserves, discard only vectors having some prefix >C_z, and retain the least reserve among equal vectors. This covers every actual selected-cut tree: each prefix restriction is necessary by the independently relaxed DP, and all counts are nonnegative. Leaf and internal type tests and shore-complement tests are unchanged. Include the all-zero vector. This applies simultaneous cumulative bounds rather than combining incompatible separately maximized corrections.

Take the minimum of chord(1) plus forest correction minus endpoint reserve, and chord(U) or chord(1) plus correction with its size-two coefficient replaced by the exact series-slack coefficient from the preceding paper (increased by 1/3-2/B0 for the changed baseline). These are separate bounds, not additive. Extend e_z by zero at z>=7, valid by the universal leverage bound. Exact results, margins rounded down:

| s | k | B0 | vectors | lower margin in 3(A-eps*s)-3J0 |
|---:|---:|---:|---:|---:|
|18|2|8|149|173/1000|
|19|1|8|175|13/1000|
|20|2|8|418|4/1000|
|21|1|10|2665|159/1000|
|22|2|8|834|24/1000|
|22|4|8|1729|11/1000|

Together with the two direct profiles this closes eight of fourteen.

## 3. Complete small series-core geometry for (24,2),(25,1),(26,2)

Use the series-class splitting construction from the quartic proof. A maximal nontrivial series class consists of l>=2 unit edges any two of which disconnect H. Removing them leaves l connected bridgeless pieces in cyclic order. Each nonsingleton piece has distinct terminals, since H is biconnected. Replace its exterior by a virtual edge of resistance v=l+sum_other R_i, where R_i is the terminal resistance in piece i. All original effective resistances in the piece are unchanged; the virtual edge is not in a two-cut. Adding the virtual edge preserves biconnectivity: any articulation in a piece must separate its two terminals (otherwise it is an articulation of the parent), and the virtual edge reconnects the sides. Other series classes are wholly inside pieces, and the two-cut relation on retained edges is unchanged. Recursively split. The incidence graph of final cores and class nodes is a tree: each split replaces one core node by a star, with each old virtual incidence assigned to its unique new core.

In these profiles k<=2 excludes singleton series pieces, since a singleton 2-cut requires five stubs. Every final core has at least two vertices: each virtual edge has distinct endpoints and every core of a nontrivial split has a virtual edge. Let p be its number of virtual incidences, t its vertices, j its original stubs. Counting virtual edges as unit incidences, degrees and stubs are preserved by each split. The original induced core has boundary 2p and m_i=(7t-j-2p)/2 original internal edges. Thus t(8-t)-j<=2p. Each leaf core has p=1, hence t>=8 (t=2..7 requires at least five boundary edges even with j=2). There are at most three leaves since s<=26, all class nodes have degree >=2, and consequently no node has degree >3. An internal core of degree three would require t>=7 and three distinct leaf cores of at least eight vertices each: impossible. Hence p<=2, every core has t>=8, and there are at most three cores. Only three incidence trees with a nontrivial class remain:

* two cores joined by one length-two class;
* three cores at one length-three class;
* three cores in a chain with two distinct length-two classes.

For the chain the middle core has t<=10 and p=2. Its original induced graph P (delete both virtual edges) is connected and bridgeless. Otherwise a disconnected component or one side of a bridge of size at most five has at most four exterior incidences plus at most one internal crossing edge. For shore size 2..5, simplicity and j<=2 require boundary >=10, contradiction. A singleton has original internal degree >=7-j-p>=3 (each virtual edge has distinct endpoints), also impossible. The other cores have p=1 and their original induced graphs are bridgeless series pieces. In the one-class cases the same holds directly. Thus every P used below is connected simple bridgeless.

## 4. Series-core electrical reserve closes all three profiles

Use the B0=8 count-vector DP and (1). Its cumulative cap for Q2 is 2. Let g(q) be the maximum of sum_(z=3..7) W_z Q_z among relaxed vectors with Q2=q. Exact results:

| (s,k) | g(0) | g(1) | g(2) |
|---|---:|---:|---:|
| (24,2) |94/45|2047/1260|731/630|
| (25,1) |226/105|709/420|257/210|
| (26,2) |151/60|431/210|667/420|

In each case g(q)<=g(0)-(13/28)q. Since k<=2, there are no singleton 2-cuts. Let alpha=13/28. Every actual tree has total nontrivial cut correction <=g(0)+(3/4-alpha) Q2. If no series classes, Q2=0 and the uniform leverage chord plus this forest bound proves strictness. Otherwise consider every class of length l. Set sigma=l/(l+sum R_i). It contributes (l-1)sigma to E Q2 and (3/4-sigma/l)(sigma-(1-U)l) to S_U. Consequently the net correction is

    N_l(sigma)=(3/4-alpha)(l-1)sigma-(3/4-sigma/l)(sigma-(1-U)l).       (2)

This is convex quadratic in sigma, so its maximum is at an endpoint of an enclosing interval.

For a core with t,j,p, put D=j+2p. Its original induced P has total degree deficit D relative to seven. The resistance between any two vertices in P is at most

    Rmax(t,j,p)=min((t-1)/3, 2/(16-t-D)),

omitting the second term for nonpositive denominator. The first is the bridgeless block-cut cycle bound proved in the preceding paper. The second follows from common neighbors, with the direct unit edge included when adjacent; the same formula works if nonadjacent. For a class piece containing the middle core of the chain and the other leaf, deleting the outside of the middle core gives an upper resistance Rmax of the middle core itself (the two class terminals lie in it). The lower bound R_i>=2/7 holds for every nonsingleton original series piece by terminal shorting, since both terminal degrees in the piece are <=6. In particular sigma<=7/9. If upper resistances for a class are r_i, the lower sigma bound is max(l/(l+sum r_i),l(1-U)). Bound (2) using just these endpoints, separately for each class.

An additional nonseries chord reserve comes from Foster inside each final metric core. For an original edge of P, an alternative shortest path in P-e exists, and the disjoint closed-neighborhood argument gives length <=h=min(t-1,3 floor((t+D+2)/8)-1). Hence its leverage in H is at most U_i=min(U,h/(h+1),Rmax(t,j,p)). Let z_v denote the weighted UST inclusion probability of an incident virtual edge. Foster gives sum_orig w=t-1-sum_virtual z_v; all original w agree with H. Thus original edges of this core supply the lower reserve

    S_i >= (U-U_i) max(0,(t+j+2p-8)/8 - sum_virtual z_v).             (3)

For a virtual incidence on class l, its inclusion probability is R_i/(l+sum R_h), so z_v<=r_i/(l+r_i+(l-1)*2/7). This is unchanged by any subsequent series split, because the external two-terminal equivalent preserves effective resistance. For the middle core in the chain use its Rmax for each of the two virtual incidences. Reserves in (3) use only original nonclass edges of disjoint cores, and therefore may be subtracted in addition to class slack (2). The endpoint reserve DP is NOT used in this final bound.

Enumerate every ordered composition of s into two or three t>=8, and of k into j>=0 with t-j even (boundary 2p is even). Allow impossible configurations, which only weaken the bound. For each, use class endpoint maxima in (2), subtract core reserves in (3), take better U=1 or uniform leverage cap. Exact lower margins:

| (s,k) | compositions: two cores / three cores | no class | one 2-class | one 3-class | two 2-classes |
|---|---|---:|---:|---:|---:|
|(24,2)|14 / 3|153/1000|150/1000|256/1000|254/1000|
|(25,1)|10 / 3|12/1000|9/1000|115/1000|113/1000|
|(26,2)|17 / 12|74/1000|51/1000|60/1000|167/1000|

All positive. This finishes the large low-stub residuals without generating graphs of order 24–26.

## 5. Final complete graph census (35 classes)

Only (8,2),(9,1),(9,5) remain. Enumerate decreasing stub partitions b_v in 0..5 with sum k. Complement degrees are s-8+b_v. Generate every simple graph of each degree sequence, then complement it and retain only biconnected H. At each step fix next unprocessed vertex, choose its residual neighbors among subsequent vertices, grouping candidates by residual degree and identical adjacency to previously processed vertices. Within each group, all subsets of a specified cardinality are equivalent under a permutation fixing the already processed vertices and preserving residual degree requirements (initial degree equals residual plus already assigned neighbors). Exhaust all cardinalities; induction proves coverage up to isomorphism. The Erdos-Gallai test only excludes nongraphical residuals. Use WL hash only as bucket for exact graph isomorphism.

Ground a vertex and invert its Laplacian exactly. If r_a(v) denotes resistance to root a and w_uv edge leverage, opposite-target currents along uv sum to w_uv and their difference is, up to sign, r_a(u)-r_a(v). Thus J0=(1/2)sum_edges[w_uv^2+(r_a(u)-r_a(v))^2]. When J0 is too large, compute J at every root by grounding each target in turn and inverting both base Laplacian and the one with target conductances 5/6. Currents from arbitrary source are corresponding grounded inverse column times target incident conductances. Exact results:

* (8,2): unique K8 minus an edge, entrance J=8873/7896, other roots J=1271/1128; ALL roots satisfy strict margin.
* (9,5): 33 classes, maximum J0=719/448, strictly below A-eps*s.
* (9,1): unique cap described in theorem; port J=224317/179352=A(9,1). Other roots are 1574035/1255464 (two vertices) and 64534643/51474024 (six vertices); maximum excess 1/329. This is the only permitted equality exception at entrance.

Together with sections 2–4 and the preceding reduction this proves local theorem at all orders.

## 6. Global sharpness and stability

The articulation identity c+5ell=6/7 gives exact additivity of A over vertex-blocks of a bridgeless component: if there are b blocks, sum s_i=s+b-1 and sum k_i=k+7(b-1). At a point root J is likewise additive, with source in each block the articulation through which unique block-tree path enters. Any proper block of a multiblock component has an articulation with at least two incidences in other blocks, hence k_i>=2; one-port equality cap cannot occur as a proper block. Therefore strict local margin sums over every bad multi-block component. A whole bridge-free graph with a single vertex-block has k=0 and is covered for s>=49; bounded small n is harmless.

For all bridge components, J_H is a nonnegative convex quadratic in source alpha, by PSD Schur contraction (star factor 6/5). A good cap receives all outside source mass at its single port, with nonport mass 8/n. Its upper score is A+8/(329n) by convexity, and lower score is A-O(1/n) by affine currents, each of which is in [0,1] at a point source. There are O(n) such caps, so total deviation is O(1). Singleton hubs have J=0=A(1,7). Bad components satisfy all-root strict bound and J>=0, A=O(s). Using exact component decomposition and bridge tree degree identity,

    Delta=h-1-W+sum J_H(alpha_H)-n/7+2/7-1/(7n),
    sum A(s,k)=(c+1/7)n-2ell-h,

proves the two-sided bound.

Root component tree arbitrarily. Good nonroot nodes have at most six children and good caps weight nine; good root can have seven children. Bad nodes have total degree at most 7B, so total excess children over six is <=7B+1. For descendants of any node, layer sizes obey N_(j+1)<=6N_j+7B+1, N_0=1, hence vertex weight in layer j is <=O(B+2)6^j. For a pair of distance d, fix endpoint whose distance to lowest common ancestor is at least d/2; other endpoint is in descendant layer of depth d-a from its ancestor at distance a>=ceil(d/2). Sum geometric bound over a and either choice of endpoint and over distances at most d. This gives Pr(distance<=d)<=O(B+2)6^(d/2)/n. Tail summation gives W>=2 log_6(n/(O(B+2)))-O(1). Thus Delta<=c n-2log_6 n-eps B+2log_6(B+2)+O(1), establishing upper and bounded B for bounded-error maximizers.

For lower at every sufficiently large even n, a tree with I degree-seven hubs and 5I+2 leaves has height <=log_6 I+O(1) by starting with seven-leaf star and expanding shallowest leaves to six children. Replace every leaf by nine-vertex cap. Then n0=46I+18. Choose I=floor((n-18)/46), even r=n-n0 in 0..44. Replace one cap by cap of odd order 9+r: on even cycle of order 8+r use all cyclic distances 1,2,3 (degree six), add antipodal matching, remove three distinct matching edges and attach new port to their six endpoints. Graph remains simple, all old degrees seven and port degree six. It is bridgeless since cycle survives and new port has six neighbors; incoming bridge restores degree seven. Thus B<=53, W<=2log_6 n+O(1), and lower follows.

## 7. Replay and limitations

Run Python 3.10+ with NetworkX and SymPy:

    python3 sims/seven_reduction47.py
    python3 sims/seven_close47.py

First is standard-library only (16,994 local tuples, 81->23->20->14); second closes all residuals (complete 35-class census and exact cumulative and series-core profiles), with outputs [reduction](seven-reduction-agent47-output.txt) and [closure](seven-close-agent47-output.txt). Run Lean 4.36.0-rc2 on [NBSeven47.lean](../sims/NBSeven47.lean): all 16 declarations kernel-checked in four batches (local tuple checks split by t to accommodate local timeout), using no axioms or only propext and Quot.sound; no sorry/native_decide. They cover local tuple certificate, contracted cut minima bounds, affine tails and small exact score inequalities. Graph/electrical theory, DP coverage and census remain manuscript arguments with executable exact certificate, not an end-to-end Lean proof. Request independent mathematical and literature review; original Q3 priority HOLD and original count unchanged.

# Complete-bipartite two-tail cores and diameter deficit two

Agent42, 13 December 2026. **Author-level analytic theorems, independent review and external priority pending.** These strictly extend the earlier K_{2,m} bundle result and near-path diameter bound. The unrestricted strong BHM conjecture remains open.

## 1. Statements

For a finite connected bipartite graph G let R(G) be the range of its uniform pinned integer height map with edge differences ±1. Write P_t for the path with t edges. The following graphs satisfy Pr(R(G)<=w)>=Pr(R(P_{|G|-1})<=w) for every integer w:

* Any complete bipartite core K_{p,q}, with arbitrary bare paths attached at any two **distinct** core vertices, whether in the same or opposite parts. Either tail may have length zero.
* K_{p,q} with p,q>=2 and one edge uv removed, with arbitrary bare paths attached at u and v.
* Every connected bipartite graph on n vertices of diameter at least n-3.

There is no bound on core sizes, tail lengths, or range thresholds. The diameter result uses the [all-double-broom theorem](even-bridge-all-brooms-agent42.md) and A36's [separator-path edge deletion](separator-path-closure-agent36.md). The first two results are independent new kernel comparisons (the same-side part with p=2 was already proved in [boundary bundles](boundary-bundles-max-agent42.md)). Their proof uses a new depth-one product estimate and Fibonacci growth of boundary-hitting counts.

## 2. Path notation and boundary estimates

For target width w let A_w be adjacency of the path 0,...,w, and U_t^w=A_w^t 1. Put D_t^w(i)=U_t^w(i)-U_t^(w-1)(i), extending the old vector by zero at w. This counts walks starting at i that stay in [0,w] and visit w. Let J_t=D_t^w(0). For fixed w let C_t=Pr(R(P_t)<=w)*2^t, the pinned count. Translation classes give C_t=H_t^w-H_t^(w-1), where H_t^w=sum_i U_t^w(i). All connected bipartite graphs satisfy the comparison at widths w=0,1,2 by elementary counts (see dossier), so in the rest of the comparison proof fix w>=3.

We use the following exact path facts.

(a) U_t^w is symmetric, radially nondecreasing and concave with exterior zeros. In particular U_t^w(i)>=U_t^w(0)>=U_t^w(1)/2 for all i.

(b) D_t^w(i)>=D_t^w(0) for every i, and D_t^w(i)>=D_t^w(1) for 1<=i<=w-1.

Proof of (a),(b): the [path-message lemma](even-bridge-all-brooms-agent42.md), Section 3, proves ordinary radial monotonicity and monotonicity of the **folded** adjacent-width increments. For clarity, (2I-A_w)U_t^w=A_w^t B where B is the indicator of the endpoints; this gives concavity. Writing the left differences q(i)=U(i+1)-U(i), including q(-1)=U(0), the recursion is q_new(-1)=q(-1)+q(0), q_new(i)=q(i-1)+q(i+1) for i>=0. On extending width, the last old left recurrence either gains a nonnegative term (old odd width) or loses a negative reflected term (old even width); all shared left differences increase by induction on t. The initial gradient is one at -1 and zero inside. The new extra central gradient, if present, is nonnegative. This proves that U_t^w minus the old folded lift has nonnegative radial nondecreasing values. At a label i with radial depth r=min(i,w-i), the old depth min(i,w-1-i) is <=r if i<=w-1. Thus D_t^w(i) is at least the folded increment at r, which is at least D_t^w(1) if r>=1 (w>=3). It is at least D_t^w(0) at all i<=w-1; at w, D_t^w(w)=U_t^w(0)>=D_t^w(0).

For a,b>=0, s=a+b, define

    B_r(a,b)=U_a^w(r) U_b^w(r)-U_a^(w-1)(r) U_b^(w-1)(r), r=0,1.

Then

    0<=B_0(a,b)<=J_s,       0<=B_1(a,b)<=2 J_(s+1).              (1)

The first bound was established in the bundle manuscript: choose the first length-a walk from 0; if it visits w, the contribution to B_0 is U_b^w(0), otherwise D_b^w(0). Concatenating instead at its endpoint i gives U_b^w(i) or D_b^w(i), respectively, which dominate by (a),(b).

For the second bound choose the first length-a walk from 1. If it already visits w, its contribution is U_b^w(1)<=2 U_b^w(i) by (a). Otherwise its contribution is D_b^w(1). For a non-hitting prefix ending at i>=1, necessarily i<=w-1, and its concatenation contribution is D_b^w(i)>=D_b^w(1). There is an injection from the non-hitting prefixes ending at 0 to those ending at 2: reflect the final connected component of positions with labels below 1 across height 1. Since the walk starts at 1 and stays nonnegative, the only such component containing its last position is that final single zero (unit steps preclude two consecutive zeros), and the previous label is 1. Replacing the final zero by 2 is valid and stays in [0,w-1] because w>=3. Its inverse restores the final zero. Hence the number of bad prefixes is at most the number of good ones, and their combined contribution is at most twice the total concatenation contribution of the non-hitting prefixes. This also covers a=0, when no bad prefix exists. Adding the hitting prefixes proves B_1<=2 D_s^w(1)=2 J_(s+1), the last equality by the forced first step 0->1 in both widths.

Two further facts are

    C_(t+1)=2 C_t-2 J_t,                                      (2)
    J_(t+1)>=J_t>=0,    J_(t+2)>=J_t+J_(t+1).                  (3)

For (2), extend a pinned walk by one edge: of the two possible signs, a sign is forbidden precisely when the previous range equals w and the final height is the relevant extreme. Each of the two extremes has J_t maps by reversal, translation and sign symmetry, and w>0 makes the two forbidden cases disjoint. The first inequality of (3) follows by extending a walk visiting w one step within [0,w]. For the Fibonacci inequality use the two-step prefix from 0: 0,1,0 or 0,1,2. Both are legal at widths w,w-1. Thus J_(t+2)=D_t^w(0)+D_t^w(2)>=J_t+D_t^w(1)=J_t+J_(t+1), by (b).

Iteration of (2) gives the normalized path identity

    C_(s+h)/2^(s+h) = [C_s-sum_(j=0)^(h-1) 2^(-j) J_(s+j)]/2^s.  (4)

## 3. Complete bipartite core, opposite-color terminals

Suppose terminals u,v are in the p- and q-parts of K_{p,q}, p,q>=1. Let a,b be the lengths of the attached paths, s=a+b. Set P=2^(p-1), Q=2^(q-1), S=P+Q. At width w>=1 let E be the diagonal endpoint indicator.

Given terminal labels i,j, necessarily |i-j|=1. For j=i+1, the other q-1 vertices can each use i-1 or i+1, and the other p-1 vertices each use i or i+2. The only prohibited cross combination is i-1 with i+2. With both options present the count is P+Q-1: either all q-1 labels equal i+1 (P choices) or at least one equals i-1 (Q-1 choices, all p-1 labels forced i). If i is a boundary then only P choices; if j is a boundary then only Q. When both are boundaries (w=1) there is one choice. Reflection handles j=i-1. Therefore the exact two-terminal kernel is

    K=(S-1) A_w -(Q-1) E A_w -(P-1) A_w E.                   (5)

In the unbounded target, pinned at u, there are 2(S-1) maps of the core. Tail extensions multiply by 2^s. The unpinned interval count with tails is (U_a)^t K U_b. Using U_(a+1)=A U_a, reflection of the endpoint terms, and subtracting adjacent widths gives the pinned CDF count

    C_G=(S-1) C_(s+1) - 2(Q-1)B_0(a,b+1)-2(P-1)B_0(a+1,b)
       >=(S-1) C_m -2(S-2) J_m,   m=s+1.                     (6)

Normalize by 2^m(S-1). The same-order path has m+h edges, h=p+q-2. By (4) and monotone J, its lost extension mass is at least 2(1-2^(-h)) J_m. This is >=2(S-2)J_m/(S-1) because S-1=P+Q-1<=PQ=2^h, equivalent to (P-1)(Q-1)>=0. The case h=0 is equality. This proves the claimed all-threshold comparison.

## 4. Complete bipartite core minus the terminal edge

Now p,q>=2 and uv is missing. Use the same notation. Terminals are at distance three. If their labels differ by three, the other labels are uniquely forced. If they differ by one, the counts in Section 3 still apply. The length-three walk kernel A_w^3 has entries one at distance three, three for adjacent interior labels, and two for adjacent labels with one boundary, for w>=2. At w=1 its adjacent entry is one. Hence the exact kernel is

    K=A_w^3+(S-4) A_w -(Q-2) E A_w -(P-2) A_w E.             (7)

This holds also at w=1 by the just-mentioned entry. The pinned core count is 2S (two distance-three and 2(S-1) distance-one assignments). As before with m=s+1,

    C_G=C_(m+2)+(S-4) C_m -2(Q-2)B_0(a,b+1)-2(P-2)B_0(a+1,b)
       >=S C_m -(2S-4) J_m -2 J_(m+1),                       (8)

by (1),(2). The normalization is S 2^m. The path has m+h edges, h=p+q-2>=2. The lost extension sum in (4) is at least J_m+(1-2^(1-h))J_(m+1). It suffices that

    (S-4) J_m <= [S(1-2^(1-h))-2] J_(m+1).

Since S>=4 and J_(m+1)>=J_m, this follows from S<=2^h=PQ, true for P,Q>=2 because (P-1)(Q-1)>=1. Thus all sizes and tails are covered, including the K_{3,3} minus one edge core needed below.

## 5. Complete bipartite core, same-color terminals

Suppose u,v are distinct vertices in the p-part, p>=2, q>=1. Put P=2^(p-2), Q=2^q, S=4P+Q-2. Given terminal labels i,j they differ by 0 or 2. At distance two all q opposite labels are forced to the midpoint and each of the p-2 other same-part labels has two choices: P possibilities. When i=j is interior, the opposite labels can use both neighbors of i. If both types occur (Q-2 choices), the remaining same-part labels are forced i. If all use one neighbor, their available label choices give P possibilities unless that neighbor is a boundary, in which case there is one. At i=j a boundary (w>=2), there are P possibilities. Consequently with E_1 diagonal of 1_{i=1}+1_{i=w-1} (multiplicity two at w=2),

    K=P A_w^2 +(Q-2)(I-E)-(P-1) E_1.                          (9)

At w=1 this is I as required. The pinned core count is S (one equal-terminal contribution 2P+Q-2, two distance-two contributions P each). With s=a+b, exact subtraction of interval counts yields

    C_G=P C_(s+2)+(Q-2)C_s-2(Q-2)B_0(a,b)-2(P-1)B_1(a,b).
                                                                    (10)

Use (1),(2):

    C_G>=S C_s-(4P+2Q-4) J_s-(6P-4) J_(s+1).                (11)

The normalization is S 2^s. The comparison path has s+t edges with t=p+q-1. For p=2 this is the earlier bundle theorem, proved using B_0 alone in the boundary-bundles manuscript. For q=1 it is a spider (the two tails extend arms), so the published spider theorem applies. Assume p>=3,q>=2, so t>=4.

Let x=J_s, y=J_(s+1); 0<=x<=y. For Fibonacci numbers F_0=0,F_1=1, (3) gives for j>=1

    J_(s+j)>=F_j y+F_(j-1) x.

Define alpha_t=sum_(j=1)^(t-1) 2^(-j)F_j and beta_t=sum_(j=1)^(t-1) 2^(-j)F_(j-1). The loss sum of (4) is at least (1+beta_t)x+alpha_t y. To deduce the desired CDF comparison from (11), it suffices to show

    S alpha_t y + S beta_t x >= (6P-4)y+(Q-2)x.               (12)

For t>=8, alpha_t>=alpha_8=201/128>3/2 and beta_t>=0. Since x<=y, the left minus right is at least [3S/2-(6P+Q-6)] y=(Q/2+3)y>=0. For t=4,5,6,7 there are only ten (p,q) pairs with p>=3,q>=2,p+q=t+1. The affine inequality (12) in x,y follows from its two endpoint checks S alpha_t>=6P-4 and S(alpha_t+beta_t)>=6P+Q-6, as the following exact table shows (each slack is the minimum over the p,q pairs for its row):

| t | alpha_t | beta_t | minimum first slack | minimum second slack |
|---|---|---|---|---|
| 4 | 1 | 3/8 | 2 | 15/4 |
| 5 | 19/16 | 1/2 | 11/8 | 67/8 |
| 6 | 43/32 | 19/32 | 27/16 | 133/8 |
| 7 | 47/32 | 43/64 | 79/16 | 967/32 |

This finishes all same-color terminal cores. The proof uses no finite restriction on tail lengths or target width; only ten explicit core-parameter arithmetic cases are checked.

## 6. Every graph with diameter >= n-3

The path and diameter-deficit-one case were handled in the previous bundle theorem. It suffices to take a diametral geodesic v_0,...,v_D with D=n-3. The only vertices off it are x,y. There are no geodesic chords. Each off-path vertex has at most two neighbors on the geodesic: all such indices have the same parity by bipartiteness, and any two differ by at most two by the geodesic property. Thus a nonempty neighbor set is either {i} or {i,i+2}.

If xy is absent, both sets are nonempty. If one or neither has two neighbors, the graph is a tree or cactus. If both sets have two neighbors, each gives a square on its geodesic length-two segment. The two segments may be disjoint or share only an endpoint, giving a cactus; they may coincide, giving K_{2,3} with tails attached at its size-two part; or they may overlap in one edge, giving two squares glued along that edge with tails. In the last case delete one of the two x-to-path edges at the end outside the common edge. In the remaining graph every internal vertex of the other endpoint path separates the deleted edge's endpoints (the other square can only bypass the shared edge, not its endpoints). A36's separator-path theorem permits the deletion, leaving a cactus.

If xy is present and just one of x,y touches the geodesic, the graph is a tree or cactus (possibly with a leaf attached to the off-path square vertex). Otherwise the neighbor indices of x and y have opposite parities. Any cross-pair of attachment indices differs by at most three, since x-y gives a three-edge route. If each has one neighbor, the graph is a single cycle of length four or six with tails, hence a cactus. If x has {i,i+2} and y has {j}, then j=i-1,i+1,i+3. The middle case j=i+1 is K_{2,3}, with geodesic tails on distinct vertices of the size-three part, covered by Section 5. Either outer case is two squares glued on the edge x-v_i or x-v_(i+2). Delete xy. In the remaining graph its endpoints have a three-edge path via two separator vertices (the end of the square and the singleton attachment index), so the separator-path theorem permits this deletion, leaving a cactus. The case of x,y interchanged is identical.

Finally, if x has {i,i+2} and y has {j,j+2}, the cross-index distance condition gives j=i±1. Up to reversal the core consists of v_i,...,v_(i+3),x,y, with bipartition classes of size three and all nine possible cross edges except v_i-v_(i+3). It is exactly K_{3,3} minus one edge with tails at the missing-edge terminals, covered by Section 4.

In each tree/cactus case or after a safe edge-glued-square deletion, choose a spanning tree preserving the original geodesic, deleting other cycle edges by the [unique-cycle theorem](range-conditioned-displacement-agent36.md). The latter dominates the original cactus by every spanning tree. A spanning tree containing this geodesic has only two vertices off it, so it has at most two branch vertices: the extras are either two individual leaves or a pendant length-two path. (Any off-path tree component must attach at a unique geodesic vertex.) Apply the all-double-broom theorem and transitivity. The listed cases exhaust the possibilities. This proves the n-3 diameter bound for all connected bipartite graphs, without a size restriction.

## 7. Evidence, limits, and next frontier

[DeficitTwo42.lean](../sims/DeficitTwo42.lean) checks eight scalar declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, using only standard axioms or none: the product charging inequality, P+Q-1<=PQ and P+Q<=PQ, large-t same-side bound, the ten finite exact core cases, alpha_8, endpoint interpolation, and Fibonacci recurrence step. The path-message lemma, graph enumeration and kernel derivation are analytic prose.

[nearpath2_42.py](../sims/nearpath2_42.py) gives exact independent literal label-enumeration checks of 25,844 kernel entries, 15,379 tail parameter cases (283,582 CDF widths), 2,727 depth-one inequalities and Fibonacci steps, 45,387 depth-one product differences, and 1,179 explicit graphs with a geodesic containing all but two vertices (11,382 CDF inequalities). No finite test is a proof premise.

Sources: original BHM conjecture, JCTB 78 (2000), 86-114, DOI 10.1006/jctb.1999.1931; Berger–Ji–Metz, European J. Combin. 81 (2019), Theorem 5, arXiv:1808.04261; A36 separator-path and unique-cycle surgery; A42 boundary walk and all-double-broom manuscripts. Scoped search on 13 December 2026 for strong range domination of complete bipartite cores, near-diameter graphs, and two-tail variants found Bok's arXiv:1801.05498 on average range on special classes and the later expectation theorem (Zhu arXiv:2609.19728), but no exact matching all-threshold two-tail or n-3 theorem. This is not a comprehensive priority clearance. No complete original-solution count change. Next: higher diameter-deficit cores, arbitrary chains of safe two-terminal core replacements, and rooted attachment extensions beyond bare tails.

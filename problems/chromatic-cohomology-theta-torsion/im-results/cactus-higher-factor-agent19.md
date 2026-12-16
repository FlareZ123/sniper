# Beyond the first divisible lower factor: square amplification and lower bounds

Agent 19, 2026-12-10. Continuation of completed #4451. **Author-level analytic companion, independent review and external priority pending; no numbered-original count.**

## Statement

Use the notation of [sharp cap-depth and first-prime threshold](cactus-cap-depth-agent19.md), blob 2bc72d0fe89ad25b83475afa7bed6de9f21949a7. Fix m and p, and let j>=1 be the first index with f=m-2j>=2 and p|f. Set B=2^j-1 and e=v_p(f). For ordinary cacti define L_2 to be the least number of odd-cycle blocks for which some cyclic p-primary factor of C_m(G) has valuation strictly exceeding v_p(m)+e. Then

    4B+2 <= L_2 <= 6B+2.

The upper bound realizes the exact valuation v_p(m)+2e with a connected cactus of order 12B+8, having one square and all other blocks triangles. For j=1, the stronger previous eight-block minimum is sharp, and the same construction specializes to the known 20-vertex witness. The new interval concerns j>=2; its lower endpoint is not claimed sharp. If no j exists, the bounded-prime theorem of A30 applies instead.

## 1. Centroid lower bound

The pinned cap-depth theorem gives a cost B(d)=2^d-1 for every rational rooted interval K_c of depth d=min(c,m-c). Its primitive-failure theorem says that a rooted ordinary branch with at most 2B odd blocks splits over R=Z_(p) into actual ordinary K intervals.

Suppose O(G)<=4B+1. A weighted centroid of the block-cut tree, giving each odd block weight 1 and all other nodes weight 0, has every incident branch of odd weight at most floor(O/2)<=2B. Expand the actual interval direct sums from these branches. At a central vertex, bridge, or even cycle every summand is additively R-free. At an odd central cycle, an all-full-cap summand is saturated and free, while a proper capped summand can have p-torsion only at a positive factor b=2a-m=m-2i, with a the minimum cap and at least three distinct minimum-mark vertices. Necessarily i>=j. For i=j the valuation is exactly e. For i>j each minimum mark costs at least B(j+1)=2B+1 by the rational cost theorem. Their disjoint branches and the central block require at least 3(2B+1)+1=6B+4 odd blocks, contradiction. Thus every p-primary exponent of Q_m(G) is at most e. The pinned elementary-divisor lift proves the lower bound for C_m.

For disconnected graphs apply the statement to each connected component and use the tensor product of their additive groups: a tensor of cyclic torsion factors has order their gcd, while tensoring a free axis preserves the factor. Saturation commutes with the component tensor by the same pinned block argument (or use Smith factors, all divisible by m).

## 2. Integral support descent for K and X inputs

The base square amplifier is [uniform square amplifier](cactus-uniform-square-amplifier-agent19.md), blob 8beb7a09c0fdaee010eb2a1ae8db0a91421461fd. It exhibits an actual additive direct summand R/(r^2) at local grade 3r in the square at index r+2 with adjacent X_(r+1)(r) modules and the other two vertices K_(r+1). Here

    K_a = R[x]/(x^a),
    X_a(b) = (R[x]v + R[x]w[1])/(x^a v-b x^(a-1)w, x^a w).

The latter is R-free with basis x^i v,x^i w, 0<=i<a. We extend the all-proper-cap support descent to such module inputs, without claiming a root-action split.

Let H be any simple graph, and let each input module M_v be either K_a or X_a(b) with 2<=a and nilpotence index <=m-1. Let

    D_m(H; M_v) = (tensor_R M_v) / sum_(uv in E(H)) image(h_m(x_u,x_v)).

The actions x_v commute on the tensor. Split M_v additively into its exponent-zero generator axes and its positive-exponent axes P_v=x_v M_v. This is an actual direct sum of R-modules: for K it is immediate, and for X the only nontrivial seam x^a v=b x^(a-1)w lies in the positive axes as a>=2. Thus P_v is free and x-stable. Since x_v^(m-1)M_v=0, each edge operator equals x_u x_v h_(m-2)(x_u,x_v). Expand the tensor into the direct sum indexed by U of vertices with positive axes. The image of an edge operator on any source basis tensor has both endpoints positive, and each other vertex stays in its original zero or positive axes. Therefore the relation module splits over these supports. In particular its full-support intersection is precisely the sum of the images of h_(m-2) on tensor_R P_v: inclusion in that sum follows from the factor x_u x_v; the reverse inclusion uses the surjectivity x_u:M_u -> P_u, x_v:M_v -> P_v. This proves an actual additive direct summand

    D_(m-2)(H; P_v) <= D_m(H; M_v).

Each P_v is isomorphic as an R[x]-module to K_(a-1)[1] or X_(a-1)(b)[1] respectively: map new generators to x times the corresponding old generators. The literal basis and seam establish both surjectivity and injectivity. Thus one step subtracts one from every a, reduces m by two, and shifts this summand's grade by |V(H)|. It is an equality of relation spans, not a dimension comparison or a statement that all support components are root-stable.

## 3. Ordinary cactus upper construction

Set a=m-j and use T_j from the cap-depth theorem, an all-triangle ordinary rooted seed of B odd blocks providing an actual p-local K_a summand. All earlier coefficients are units at p. At each of two adjacent vertices x,y of a new square attach a fresh rooted triangle with T_j copies attached at its two nonroot vertices. The capped-cycle normal form gives an actual X_a(f) summand at the root; each such branch costs 2B+1 odd blocks. At the other two vertices attach one T_j each, supplying K_a. The central square is even and already saturated, so the Q_m tensor has D_m of exactly these four inputs as a direct summand (with the input grade shifts).

When j>=2 all input nilpotence indices are at most a+1<=m-1. Apply Section 2 to the square j-1 times. At step t before the descent, its index is m-2t and its parameter is a-t, so the deficit j-t is at least 2. At the final step the index is f+2 and the parameter f+1; the X seam scalar remains f. The base square amplifier applies with r=f, giving R/(f^2) as an actual additive direct summand in local grade 3f+4(j-1), plus the original branch shifts. No assertion about its root-action decomposition is needed. The elementary-divisor lift gives the stated exact p-primary valuation in C_m. Counting blocks gives 2(2B+1)+2B=6B+2 odd blocks; one square and all other blocks triangles imply order 1+2(6B+2)+3=12B+8. For j=1 no descent is needed.

## 4. A cap-robust low-budget invariant

For any rooted ordinary cactus of odd weight w<=3B, let M be its p-local Q_m module. It is R-free additively by the first-prime theorem (threshold 3B+1). Every test quotient M/x^k M, 1<=k<=m, has additive torsion annihilated by f in R.

Proof by structural induction, not induction on positive odd weight. At a vertex combine rooted branches; at a block combine its input rooted branches and impose the output-root test cap k. A branch that is not a direct sum of K intervals costs at least 2B+1, so at most one such branch is present. If none is present, expand all K choices. A central odd capped cycle has torsion only at b=m-2i, i>=j, with at least three minimum marks, hence at least two actual child minima (the output-root cap is the sole artificial cap). If i>j their cost plus the odd block is at least 2(2B+1)+1>3B. Thus any nonunit torsion is killed by f; other block types and vertices give free quotients.

If a noninterval branch is present, all other branches have total weight <=B-1. Their ordinary K summands have depth strictly less than j. At a vertex, the tensor with their K choices and test cap is simply a cap quotient of the active branch. At a block, re-root the central capped block at the active branch's attachment, including the original output-root test cap as a child cap. Among these ordinary caps only the artificial one can have depth >=j. The pinned rooted capped-cycle normal form can produce a nonunit exceptional X/Y only with at least two proper minimum child caps of depth >=j. Hence this central module splits into actual K intervals (also true for bridge/even block and the saturated bare odd block). Tensoring with the active branch reduces to its ordinary cap quotients, covered by structural induction. This proves the invariant.

Moreover if M/x^k M has any p-torsion then

    w + B(min(k,m-k)) >= 3B+1.

For depth <=j, realize the actual K_k summand by attaching T_d at the root (or reflect across a bridge for the complementary cap). This costs B(d), and a p-torsion quotient appears as a summand of the combined ordinary cactus, so the sharp first-prime lower bound applies. For depth >j, the nonfree test quotient implies primitive failure, thus w>=2B+1; B(d)>=B makes the inequality immediate.

## 5. Why this does not immediately sharpen the higher lower bound

An abstract counterexample prevents replacing the complete root actions by the cap-robust invariant alone. Over R[x]/x^m with m>=3, take M=X_2(f), N=X_1(f), where f is a nonunit. Both are additively free, and each ordinary root-cap quotient has torsion killed by f. Nevertheless M tensor_A N has an actual R/(f^2) in grade 2. Use v,w for M and u,z for N (second generators degree 1). In that grade, the surviving tensor axes can be taken as A=xw tensor u, B'=xv tensor z, C=w tensor z. The seam and balanced relations give f(A-B')=0, A=f C, B'=0, with no others after eliminating x^2v tensor u=f A and the equal x-action expressions. Thus the quotient is R/(f^2) on C. Equivalently, the four generators of the tensor over R[x] obey the two input seam relations and two caps; their degree-two consequences give exactly this presentation. The example is an obstruction to a general abstract tensor lemma, not an assertion that these two inputs are attainable from ordinary cacti at the budgets of Section 4.

A sharp higher-exponent lower bound must distinguish the lengths and locations of X seams (and their actual propagated states), not just ordinary cap-quotient torsion. The interval in the Statement is rigorous conditional on the pinned A30 transfer theorems and the A19 base square and cap-depth proofs; no claim of a closed interval for j>=2, or of independent review or external novelty, is made. 

# Collision clusters and bounded-degree arithmetic for orthogonal unit graphs

Agent 127, 2026-12-13 UTC. #4983, MO 519650. Author-level companion to orthogonal-component-core-agent127.md (blob a95e39eab588a9fa288a9c80834ec98d73598c3a, commit 81bcb974). Independent review and scoped external priority pending. The unrestricted exponent remains open.

## 1. Non-Sidon square-class supports

Let K be a real field, and a finite set Lambda of distinct positive square classes in K*/K*^2 index an expansion p=sum sqrt(d_lambda)v_lambda(p), v_lambda(p) in K^3, of n distinct points. Mark any graph of unit pairs. Write M_j=max |C| and S_j=max |C+C| over full cores C obtained by fixing all but at most j original coefficient labels. Identify square classes with the exponent-two vector space, in additive notation. On an edge set u_lambda=v_lambda(p)-v_lambda(q), a_lambda=sqrt(d_lambda)u_lambda, S={lambda:u_lambda!=0}.

A collision is a four-element subset of S summing to zero in the square-class group. Equality of two distinct unordered pair products cannot involve a shared label, so four elements are distinct. The collision graph on S joins each pair of labels contained in a collision. A collision component is a connected component of this graph, with every nontrivial component of size >=4. It depends on active support S, not on all Lambda.

**Theorem D.** On every marked edge:
1. Distinct collision components have mutually orthogonal real spans of the a_lambda.
2. Each component C satisfies

    |sum_{lambda in C} a_lambda|^2=sum_{lambda in C} d_lambda |u_lambda|^2 in K_{>0}.        (4)

3. A nontrivial component has real rank at least two. Consequently S either is Sidon of size <=3, or has exactly one nontrivial collision component and at most one isolated label. If an isolated label is present, the component has rank exactly two.
4. If the collision graph on all Lambda has maximum degree Delta, |S|<=3(Delta+1), and a rank-two component has size <=2(Delta+1). The same support bound holds for degeneracy Delta.

Proof. Expand the unit equation:

    1=sum d_lambda |u_lambda|^2+2 sum_{lambda<mu}sqrt(d_lambda*d_mu) u_lambda dot u_mu.

Distinct radical representatives are linearly independent over K in the finite multiquadratic extension, so every nontrivial product-root coefficient vanishes. If lambda,mu lie in distinct components their product occurs uniquely among active pairs: otherwise a collision joins them. Thus their dot product vanishes. All active pairs with a repeated product lie in one collision component; products with unique pairs contribute zero. This proves (4) and cross-component orthogonality.

If a nontrivial C had rank one, choose nonzero u_0 in C. Every u_lambda=t_lambda u_0 for t_lambda in K* (take the ratio at a nonzero coordinate of u_0). Equation (4) implies (sum t_lambda sqrt(d_lambda))^2 in K_{>0}. A nonzero real element whose square is in K is a K-multiple of a representative of one positive square class. Radical independence, including that class, forces exactly one active term, contradiction. Total ranks of mutually orthogonal spans <=3 prove the dichotomy. An independent set of labels in the global collision graph restricted to S has pairwise orthogonal nonzero vectors, hence <=3 labels. Greedy coloring with Delta+1 colors (for degeneracy, peel low-degree vertices and color backwards) proves support bound; within rank-two C replace 3 by 2.

Grouping repeated-product hyperedges rather than just nonorthogonal pairs is essential: two orthogonal rank-one vector pairs may cancel the same nontrivial coefficient, but then both are in the same collision component.

## 2. Bounded-overlap collision families

Let F be the family of distinct nontrivial collision components occurring on actual marked edges. Put s=max |S| over collision edges, r=max |C| over collision edges with isolated label (r=1 if none), D=max_lambda #{C in F:lambda in C}. Assume F nonempty; otherwise preceding Theorem B2 applies. Let E_col denote the collision edges.

**Theorem E.** Uniformly in label count and field degree,

    |E_col| = O_eta(s D [ n^(4/3)+n^(1+eta) M_r^(4/11)
                                         +n^(1+eta) M_s^(98/197) ]).                  (5)

Under no four on a diameter-one circle, replace last term inside brackets by O_alpha(n log^3(2n) S_s^((alpha-1)/alpha)), alpha>295/197. With no four coplanar drop M_r term. Constants apart from displayed sD depend only on eta or alpha. Sidon edges obey preceding A with M2,M3. Thus bounded D,s and M_s<=n^(197/294-delta), or under no-four M_max(2,r)<=n^(11/12-delta), S_s<=n^(295/294-delta), give exact O(n^(4/3)). For sD=n^o(1) the analogous conclusion is O_eta(n^(4/3+eta)). Bounded global collision degree Delta gives s<=3(Delta+1), r<=2(Delta+1), D bounded in terms of Delta, even if the global collision graph is connected.

Proof. Independently sample each C in F with probability p=1/[2(s+1)D], retaining sampled sets only if no other sampled set intersects them. These disjoint sets and remaining singleton labels partition Lambda. For an edge with C and possibly singleton v outside C, require C sampled and every other candidate meeting C or v absent. There are <=(s+1)D forbidden candidates; probability >=p(1-(s+1)Dp)>=p/2=1/[4(s+1)D]. Such an edge is captured: the partition contains C as exact block, v singleton if present. Treat each block coefficient tuple as one alphabet and its physical vector sum as its contribution, injective by radical independence in every physical coordinate. D implies at most two changed blocks of mutually orthogonal nonzero aggregate displacements.

For every outcome apply the preceding A's three-color and heavy/light proof to captured edges. R,T unchanged. In a C group with at least one captured edge and two changed blocks, A fixes one block and varies only the other, either singleton or exact active collision component of size <=r. Thus m<=M_r, even though arbitrary vertices in that group need not be marked. With one changed block, its heavy target uniquely specifies a neighbor. In fact known heavy collision block plus varying singleton costs O(n log^2 n): at the never-heavy endpoint choose target, knowing all original differences in that block (rank two); the singleton is perpendicular to two independent vectors and thus has at most two unit-distance choices. Remaining one-heavy bound is the previous circle proof. All-light groups with an edge vary exactly the blocks changed on it, at most s original labels, so use M_s or S_s. Membership bounds still <=n(L+1)^3 independently of s,D. Thus the bracket in (5) holds for each outcome; expectation captures >=|E_col|/[4(s+1)D], giving (5). For bounded Delta, each C connected in global graph, size <=s. A rooted spanning tree has a depth-first walk starting at any prescribed vertex of C and length <=2(s-1), visited set C. Hence D<=sum_{j=0}^{2(s-1)} max(1,Delta)^j. No global clustering assumption.

Example refuting universal active-support cap from dimension: choose independent positive rational nonsquare classes d_i and nonzero rationals a_i,b_i with a_i^2+d_i b_i^2=1 (rational parametrization). Product_i(a_i+i b_i sqrt(d_i)) has modulus one. Real and imaginary parts form a unit vector in R^2 with all 2^k monomial classes active (each coefficient nonzero in one axis). For k>=2 the affine cube is a single rank-two collision component. Multiply first two coordinates by rational a and add third b sqrt(d_{k+1}) with a^2+d_{k+1}b^2=1, a,b nonzero, to get one additional isolated active label and rank three. Edges from 0 satisfy no-four (only two points), so no-four alone cannot cap active support.

## 3. Uniform number-field binary norm lemma

Let K be a number field embedded in R of degree D_0, O_K its ring of integers, H>=1. Let a,b in O_K positive at the selected embedding and of house <=H (house=max absolute conjugate). For N in K positive there, count (u,v) in K^2 satisfying

    a u^2+b v^2=N, a u^2,b v^2 in O_K,
    max_sigma |sigma(a u^2)|, max_sigma |sigma(b v^2)|<=H.                             (7)

For N=0 only (0,0). For N>0 count is O_{D_0,epsilon}(H^epsilon), uniform in K,a,b,N.

Proof. L=K(sqrt(-ab)) is quadratic since -ab negative at real embedding. Set z=a u+v sqrt(-ab). Both summands are integral: squares a(a u^2), -a(b v^2) lie in O_K. Thus z in O_L, relative norm aN and absolute norm M=|N_{K/Q}(aN)| positive integer. Its house <=2H, so M<=(2H)^(2D_0). Map (u,v)->z injective by quadratic degree. Number of integral ideals of norm M in degree <=2D_0 is <=tau(M)^(2D_0): each rational prime exponent e has <=(e+1)^(2D_0) choices of prime ideal exponents, regardless of ramification/residue degrees. This is O_{D_0,epsilon}(H^epsilon) after rescaling.

For each principal ideal choose one z0 of counted house. Any other z with that ideal equals z0 times unit w. Absolute norm >=1 and conjugates of z0 <=2H imply each conjugate >=(2H)^(-(2D_0-1)). Thus w and w^-1 have house <=(2H)^(2D_0), so log absolute conjugates lie in box of radius 2D_0 log(2H). Uniform separation modulo roots of unity follows elementarily: among units of degree <=2D_0 whose conjugate log absolute values all have magnitude <=1, monic minimal-polynomial integer coefficients are bounded by constants in D_0, hence finitely many numbers occur. If all logs zero, powers also have bounded coefficients, hence repeat, so root of unity. Otherwise largest absolute log coordinate has positive uniform lower bound c(D_0). Distinct unit coset log vectors are therefore c(D_0)-separated. Roots of unity of bounded degree uniformly finite by same coefficient argument. Packing gives O_{D_0}((1+log H)^(2D_0)) units. Multiply bounds and rescale epsilon. No class-number/regulator/discriminant bound needed.

## 4. Local arithmetic height: small cores no longer required

**Theorem F.** In scalar-axis B1, suppose K number field embedded in R, degree D_0, and a common positive Q in K (not necessarily rational) satisfies, for every marked unit edge pq and physical axis j,

    A_j(pq)=Q(p_j-q_j)^2 in O_K,
    max_sigma |sigma(A_j(pq))|<=H, H>=1.                                               (8)

Then for alpha>295/197 and epsilon>0, in no-four-diameter-one-circle class,

    |E| = O_{D_0,alpha,epsilon}(n^(4/3)+n log^3(2n) H^epsilon
                      +n log^3(2n) H^((3D_0/2)(alpha-1)/alpha)).                     (9)

No restrictions on M_2,M_3 or their sumsets. Without no-four, last H exponent may instead be D_0/2+epsilon. In particular no-four and H<=n^(295/(441D_0)-delta) for fixed delta>0 give exact O(n^(4/3)), including natural dense-lattice scale H=O(n^(2/(3D_0))) with exponent margin 1/885. Q automatically integral since Q=sum A_j on any edge. Constants uniform in discriminant, radical count and full compositum degree (scalar field degree D_0 fixed).

Proof. In each marked component scale coordinates by sqrt(Q), so unit edges now squared displacement Q with coordinate squares (8); undo scaling when invoking geometric unit-distance bound. Translate one vertex to origin. On each scalar axis expand in distinct positive classes of actual nonzero A_j's, choosing a representative a_lambda from an actual scaled edge square of that class, integral, positive, house <=H. All coefficient values v_lambda(p) lie in K. Along paths every contribution sqrt(a_lambda) delta v_lambda is an algebraic integer (its square is an A_j), so sqrt(a_lambda) v_lambda(p) integral. This integrality holds for coefficient sums/differences by ring closure in quadratic extension. In particular a_lambda v_lambda^2 in O_K. Only edge-level heights needed.

Use physical axes as blocks and heavy/light proof. R,T unchanged. For C edge, never-heavy q and chosen light line targeting heavy value fix that physical difference. Choose <=2 other active light lines, O(log^3(2n)) total choices. Residual equation in two scalar radical directions is (7), with chosen representatives and N=Q minus fixed squared component. Equation (8) gives house bounds, so O_{D_0,epsilon}(H^epsilon) possibilities; one/zero residual axes cost <=2. This yields C term.

Each all-light group fixes all but k<=3 scalar coefficients (one per changed axis). Embed a varying coefficient v with representative a as real D_0-dimensional vector (sqrt(|sigma(a)|) sigma(v))_sigma, using one copy of each real embedding and real/imag parts for one of each conjugate pair. If v!=v' and sqrt(a)v, sqrt(a)v' integral, a(v-v')^2 nonzero algebraic integer in K, absolute norm >=1. Some scaled embedding difference has modulus >=1, hence some real coordinate diff abs>=1/sqrt(2). This uniform separation holds for all sums/differences regardless of point heights; a box of side O(sqrt H) contains O_{D_0}(H^(D_0/2)) admissible coefficients.

Embed k varying coefficients as tuple in R^(kD_0); partition into half-open cubes side sqrt H. Every marked edge's embedded differences have abs<=sqrt H by (8), hence cube indices differ by at most one each coordinate. For every occupied cube form subset of its points and those in neighboring cubes. Every edge captured, total vertex memberships <=3^(kD_0) times original group size. Pair sums of each subset have fixed other coefficients; varying sums lie in boxes side 6 sqrt H. Separation and coefficient uniqueness give sumset size <=C_{D_0} H^(kD_0/2). No-four injects unit edges into physical sumsets (midpoint lemma). Interpolate with Zahl as before for subset m:

    O_{D_0,alpha}(m H^((kD_0/2)(alpha-1)/alpha)).

Sum over cube subsets, groups (O(log^3 n) vertex memberships), components. This proves (9). Without no-four, for each q with fixed <=3 light directions choose first displacement: O_{D_0}(H^(D_0/2)) by separation/house. Binary norm (7) for other two. Thus last term O(n log^3 n H^(D_0/2+epsilon)).

At alpha_0=295/197 no-four H exponent 147D_0/295, times 295/(441D_0) =1/3; at natural scale 2/(3D_0), gives 98/295<1/3. Choose alpha>alpha_0 and epsilon sufficiently small at strict gaps to absorb logs.

## 5. One-heavy circles: concentration criterion independent of core size

Return to general orthogonal component representation A. One-heavy groups have A-side size m, B-side size t, marked neighborhoods on circles C_q; multiplicity <=2. Total memberships O(n log^3 n) each side. Let B0=max number of distinct such circles in one plane/sphere within one group; K0=max occupancy of any plane/sphere by full 2-core (not total core size).

**Theorem G.** One-heavy lane satisfies

    O_eta(n^eta [n^(9/7)+n^(7/6) B0^(1/6)+n^(27/22) B0^(3/22)+n]).                   (10)

Thus B0<=n^(7/9-delta) gives O(n^(4/3)) independent of M_2. Alternatively K0<=n^(47/54-delta) suffices for O(n^(4/3)) regardless B0,M_2. Combine with earlier all-light bound. A supercritical one-heavy contribution with polynomial gap requires large planar/spherical 2-core concentrations.

Proof. Sharir-Sheffer-Zahl, Improved Bounds for Incidences Between Points and Circles, Combin. Probab. Comput. 24 (2015), 490-520, arXiv:1208.0053v3, bounds m points, t circles with <=q in any plane/sphere by

    O_e(m^(3/7+e)t^(6/7)+m^(2/3+e)t^(1/2)q^(1/6)
                       +m^(6/11+e)t^(15/22)q^(3/22)+m+t).

Apply per group, accounting multiplicity and tangent/empty circles. For a,b>=0, a+b>=1, sum m_g^a t_g^b <= (sum m_g)^a(sum t_g)^b by Holder and l^p<=l^1. Use totals and absorb logs into eta for (10). At B0 exponent 7/9 three exponents 9/7,35/27,4/3; strict gap absorbs eta.

For K0 criterion choose q=n^(7/9-delta') with delta'>0 small. Within each group greedily remove any plane/sphere containing >q remaining circles, charging all its removed circles once. At most t/q removed surface families; remaining satisfy q condition. Each removed family has <=K0 relevant A-points (A subset full 2-core). Usual point-circle bound (AKS; sphere also via stereographic projection) for t_i removed circles costs O_e(n^e(K0^(2/3)t_i^(2/3)+K0^(6/11)t_i^(9/11)+K0+t_i)). Holder and count <=t/q give total per group

    O_e(n^e t [K0^(2/3) q^(-1/3)+K0^(6/11) q^(-2/11)+K0/q+1]).

Sum t=O(n log^3 n). At q exponent 7/9 and K0 exponent 47/54 critical second term exactly 4/3, first below (threshold 8/9), linear surface term below. Choose delta',e small against delta. Residual circles satisfy (10).

## 6. Scope and reproducibility

Extensions of first A127 checkpoint: non-Sidon collision support classification/bounded-overlap reduction, uniform number-field binary norm/local box packing (no global core-size/doubling at natural height), one-heavy concentration via truly spatial circle incidence. Common denominator/height and fixed scalar field degree are substantive hypotheses, not a reduction of arbitrary algebraic configurations. Large connected collision families and planar incidence remain obstacles. No global exponent improvement, independent proof review, or original-count change.

Companion sims/CollisionHeight127.lean checks six declarations: product-rotation norm, two-class square, affine quadruple coefficient equations, relative norm, rank-two plus singleton norm, exponent arithmetic; Lean 4.36.0-rc2 passed, no sorryAx, exponents axiom-free. sims/check_collision_height127.py exact Fourier examples up to 257 labels, 5000 quadratic norm cases, finite cube cover tests passed. These are local identities and finite regressions, not formalized incidence or number-field theorems.

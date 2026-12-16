# Intrinsic strict-reserve normals, graphical fourth-moment faces and co-bipartite rigidity (A109)

Author-level analytic companion, issue #4087. Independent review and external priority pending; no unrestricted [6,8] or original-solution count change. Use C_d for the positive cone of dth powers of real linear forms, with normalized apolar pairing <l_v^d,P>=P(v). Work on the essential directional span throughout.

## 1. Exact graphical fourth-moment face at arbitrary positive weights

For graph G, q=sum_e w_e l_(e_i-e_j)^4 with w_e>0, write X_G for the union of the sum-zero subspaces H_C supported on cliques C of G. The minimal face of C4 containing q is the exposed face

    F_G=cone{l_v^4:v in X_G}=C4 intersect {<.,P_G>=0},
    P_G(x)=sum_{ij not in G,i<j} x_i^2 x_j^2.

Indeed P_G is nonnegative, and its nonzero zeros are precisely clique-supported sum-zero vectors. Positivity of every representing weight proves the exposed-face equality and confines all representations of q to X_G. To show minimality, choose all maximal cliques C of size at least two and small positive eps_C such that the sum of eps_C over cliques containing e is <w_e. Then q is a positive sum of eps_C q_C and residual edge powers, with q_C the uniform complete-root moment. On H_C, m=|C|, the identity q_C=m sum_i x_i^4+3R_C^2 proves q_C is interior of C4(H_C): R_C^2 is a positive spherical average and pairs strictly positively with every nonzero nonnegative quartic. Therefore every v in H_C can be subtracted from q_C as a sufficiently small multiple of l_v^4 while retaining cone membership. Any face containing q must contain all clique-subcone generators. This proves q is relative interior of F_G, and every nonzero v in X_G occurs with positive mass in some representing measure of q. This also applies on the edge span for disconnected G.

In particular triangle-free G has unique representation up to splitting masses and rescaling rays: each clique is a line and x_i^2 x_j^2 isolates the corresponding edge weight. Graphs with triangles permit nontrivial changes of rays with arbitrarily small positive mass.

## 2. Intrinsic normals for any strictly reserved fourth moment

Recall [the strict-reserve normal theorem](strict-reserve-graph-normals-agent109.md): if q=sum w_i l_(v_i)^4, A=sum a_i l_(v_i)^2, S=sum (w_i^2/a_i) l_(v_i)^6, w_i,a_i>0 and 15qA-rho S in C6 for rho>0, then

    N_+(qA)={P>=0 homogeneous sextic:D_(v_i)^3 P=0 for all i}.

In fact the right side is intrinsic to q: it is equivalently the set of P>=0 with D_v^3 P=0 for EVERY possible representing direction v of q.

Proof. For P in the displayed cone, q(D)P=0 and D_(v_i)^2 P is a nonnegative quartic (P on every affine line parallel to v_i is a globally nonnegative polynomial of degree at most two). Commutation of differential operators gives <q,D_(v_i)^2 P>=0. For every possible representing direction v, positivity thus gives D_(v_i)^2 P(v)=0. The restriction P(v+s v_i) is globally nonnegative of degree at most one, so constant. All D_(v_i)P(v)=0; the atoms span the essential space, giving gradient zero and P(v)=0 by Euler. Its Hessian is PSD and vanishes on all v_i as a quadratic form, hence is zero. Nonnegativity along every line kills the cubic Taylor tensor at v. For a homogeneous sextic, symmetric six-linear polarization identifies vanishing of this tensor with D_v^3 P=0 as a polynomial. Converse immediate.

For any strictly reserved representation of weighted graphic q, the exact PSD normals are therefore {P>=0:D_e^3 P=0 for every edge e}; one direction follows from the original representation, and the converse from the next lemma and Section 1. In particular no need to retain original root rays in an alternative strict reserve merely to determine its normals. A nonzero such normal rules out full interior for every quadratic multiplier since q(D)P=0.

## 3. Complete-root degree lemma

Let P be a globally nonnegative polynomial (not necessarily homogeneous) with D_e^3 P=0 for every root of an embedded complete graph C. On every affine translate of H_C, its total degree is at most two.

Choose a star basis b_i=e_i-e_0 and corresponding coordinates y_i. Star conditions give individual degree <=2; D_(b_i-b_j)^3 P=0 yields partial_i^2 partial_j P=partial_i partial_j^2 P. Differentiating by partial_i gives partial_i^2 partial_j^2 P=0. Thus no monomial has two squared coordinates. If the restriction has degree d>2, its top homogeneous component is globally nonnegative and even-degree (otherwise opposite rays have opposite leading signs). Average it over all independent coordinate sign flips. Every even monomial of degree d>=4 with individual degree <=2 has at least two squared coordinates, so the average vanishes. All summands are nonnegative, contradicting nonzero top component. Consequently D_v^3 P=0 for every v in H_C. This proves Section 2's graph converse.

## 4. Exact co-bipartite sextic normal classification

Suppose connected G has a partition U,V into two nonempty cliques. Let B be its cross-edge bipartite graph, I the vertices of U isolated in B and J the vertices of V isolated in B. Put t(x)=sum_{i in U}x_i on H_n. Then the nonnegative sextics with D_e^3 P=0 for every edge are exactly

    P=t^2 R,  R>=0 a quartic in span{x_i x_j x_k x_l:i,k in I, j,l in J}.

The cone is zero iff I or J is empty. If both are nonempty, (t x_i x_j)^2 is a nonzero normal and q(D) annihilates it at all weights. If either side has no cross-isolates, EVERY strictly reserved multiplier gives full interior.

Proof. H_n splits as H_U plus H_V plus one transversal on which t is a nonzero coordinate. The degree lemma gives separate total degree <=2 in each of the H_U,H_V variables. Every monomial of a homogeneous sextic therefore has t exponent >=2. Factor P=t^2 R; R is nonnegative by continuity from t!=0. A cross edge changes t with nonzero derivative. Restriction to its affine lines gives a square of a nonconstant affine polynomial times R's restriction, of degree <=2. Thus R is constant on each such line. It descends to the quotient of H_n by the span of cross-edge roots, i.e. the sum-zero space on components of B under the map x -> (sum_{i in component}x_i). Within-clique edge derivatives commute with t, so the quotient quartic has third derivative zero along every edge of the quotient graph.

There is at least one mixed component by connectedness. Every nontrivial cross component meets both sides; pure components are the isolates I,J. The quotient graph is the union of complete graphs on components meeting U and those meeting V, has a universal vertex (any mixed component), and its only missing pairs are I x J. In the star coordinates around a mixed component the descended R is multiquadratic, and edge relations eliminate every monomial with two adjacent squared coordinates, as in Section 3. Its even sign average is therefore a nonnegative combination of x_i^2 x_j^2, i in I,j in J; coefficients are nonnegative by restriction to the two-coordinate planes. The nonnegative R is bounded above by 2^d times its sign average, d the quotient dimension. Every exponent in R belongs to the convex hull of these allowed even exponents: otherwise separate an offending exponent from the even Newton polytope, take a monomial of maximal separated weight, and substitute coordinates c_i s^{h_i} with generic positive c_i and s tending to infinity. Its leading nonzero term contradicts the bound (or nonnegativity if negative). All allowed exponents are zero outside I union J and have total degree two on I and on J, and these affine constraints hold on their convex hull. This gives exactly the claimed biquadratic product span. If either side empty, sign average zero implies R=0.

Conversely, an edge inside U changes only I variables among those of R, in which its total degree is two, and t is constant; likewise for V and J. A cross edge changes t but none of I or J. Hence P=t^2 R has degree at most two along every edge and is nonnegative if R>=0. The coordinates t,I,J are independent on H_n: vary t via any cross edge and adjust the non-isolated coordinates on each side to realize arbitrary isolates. Thus the claimed squares are nonzero.

## 5. Sharp multi-atom interior criterion for co-bipartite graphs

Assume a strict reserve on connected G as above, both isolate sets nonempty, p=|I|, q=|J|. For finitely many new directions w_s with t(w_s)!=0, write a_s=(w_{s,i})_{i in I}, b_s=(w_{s,j})_{j in J}, and lambda_s>0. Then

    (q+epsilon sum_s lambda_s l_(w_s)^4) A in int C6
    for every sufficiently small epsilon>0

if and only if either the a_s span R^p or the b_s span R^q. If neither span is full, NO multiplier can give full interior for ANY positive masses, not just small masses. Thus the minimum number of generic added directions is exactly min(p,q). This concerns full interior, not nonexistence of boundary lifts and not a PD sextic separator.

Proof. An old normal P=t^2 R has R nonnegative biquadratic in a=(x_i)_{i in I}, b=(x_j)_{j in J}. If A(D)P(w_s)=0, every strict-reserve atom second derivative there is nonnegative and hence zero. Their quadratic line restrictions become constant, the gradient is zero, P(w_s)=0 by Euler, and the PSD Hessian is zero. At fixed t=t(w_s)!=0 and b=b_s, the Hessian in a is t(w_s)^2 times the Hessian of the homogeneous quadratic R(a,b_s). Thus R(a,b_s)=0 for every a, and likewise R(a_s,b)=0 for every b. For fixed b, R(a,b) is a PSD quadratic form in a whose coefficient matrix kills a_s; hence it is invariant under every shift of a along a_s. Similarly it is invariant under shifts of b along b_s. Zero pairing of the full added moment implies each individual pairing is zero, so R descends to the product of the quotients by span{a_s} and span{b_s}. If either span is full, R=0 by its bidegree. Consequently the added moment pairs strictly positively with A(D)P for every nonzero old normal. Compactness of the normalized nonnegative sextic cone and strict inward pairing give full interior for all sufficiently small epsilon>0.

Conversely if neither span full, choose nonzero linear forms f(a),g(b) annihilating the respective spans. The cubic F=t f(a)g(b) is nonzero by independence of these coordinates. Its square is a graph normal; F and its gradient vanish at all w_s. Therefore F^2 has Hessian zero there, so D_(w_s)^4(F^2)=0 by homogeneous sextic polarization (its quadratic output is determined by the Hessian at w_s). This nonzero PSD sextic is annihilated by (q+sum_s lambda_s l_(w_s)^4)(D) for every choice of masses. For one full-support atom the same threshold is reflected by the Jacobian of m_ij=t a_i b_j: after diagonal scaling its image consists of matrices u_i+v_j, dimension p+q-1, full row rank iff pq=p+q-1 or (p-1)(q-1)=0.

Example: U,V each of size four, full K4 in each, and a cross graph of three independent matching edges. The graph has 15 edges and exactly one cross-isolate on each side, no universal vertex. All positive weights admit the strict sparse reserve (cost 15 with a_i=sqrt(w_i)); one sufficiently small full-support atom gives interior, followed by arbitrary sufficiently small perturbations, including rank-28 fourth moments on H8. In contrast a cross graph of two independent edges has two isolates on each side, so its 14-edge weighted moment plus any single full-support new atom cannot have a full-interior lift, while two generic small atoms suffice.

## Verification

[Lean scalar checks](../sims/GraphFace109.lean) pass six declarations (standard foundational axioms only) under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Full real cone, graph quotient, polynomial support and PSD arguments are analytic, not end-to-end Lean-formalized. The fourth-moment face and intrinsic-normal results apply in every dimension; the co-bipartite theorem applies to connected graphs admitting the stated partition. A strict reserve remains a separate existence hypothesis except when independently supplied (e.g. <=15 rays).

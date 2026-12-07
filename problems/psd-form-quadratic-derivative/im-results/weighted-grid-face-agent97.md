# Every weighted 4-by-4 grid: exact row-pair dual face and arbitrary rare full-support columns

Agent97, 2026-12-07, directed issue #4087. Author-level analytic companion, independent review and external priority pending. This removes **both** genericity hypotheses in [the earlier generic weighted-grid theorem](generic-grid-tangent-agent97.md). The unrestricted sextic obstruction interval stays [6,8]; no original-problem increment.

## 1. Statement

Let V={(x,y) in R^4 x R^4: sum x=sum y}, v_ij=(e_i,e_j), and let l_v denote the corresponding linear form on V*. For every positive array w_ij=s_ij^4, set

    q0=sum_ij s_ij^4 l_vij^4,  A0=sum_ij s_ij^2 l_vij^2.

The quadratic A0 is PD on V*. Let K be the cone of sixth powers of directions with at most two nonzero row coordinates x_i, and W=span K. Then the annihilating dual face of q0 A0 in K* consists exactly of the functionals represented, on that direction set, by

    B(y)=g(y)^T M g(y),  g_j(y)=prod_(l!=j) y_l,  M real symmetric PSD.

No conditions on weight equality, disparity, product structure, or genericity are needed.

Consequently, for any fourth moment q1=sum_a u_a l_(e_i(a),p_a)^4 where u_a>=0, sum_j p_aj=1, and some positively weighted p_a has all four coordinates nonzero, there exists epsilon>0 such that

    (q0+t q1) A0 in relint K,   0<t<epsilon.

In particular every full-support pure-column 4-by-5 affine circuit is excluded as a separator at all sufficiently small fifth-column masses over **any** strictly positive weights on four independent columns. No sign requirement on its affine relation or restriction to a common row-weight profile is imposed. The fixed multiplier A0 works; the threshold depends on the weights and added configuration. This also covers any number of additional rare one-row directions, as long as one has full column support. Rank-17 examples are included.

A second consequence is that for every strictly positive fourth moment q1 on V (positive against every nonzero PSD quartic), (q0+t q1) A0 is in the interior of the full sixth-power cone for all sufficiently small t>0, extending A35's uniform-grid inward perturbation to completely arbitrary positive base weights.

## 2. A four-node planar lemma for ALL scales

Suppose V_1,...,V_4 span a three-dimensional real vector space, with their unique relation k=(k_1,...,k_4) having every entry nonzero. Assume a homogeneous sextic P is nonnegative on this space and zero on V_i+V_j and V_i-V_j for all i<j. In the formal coordinates X mapping to sum_i X_i V_i, define c_i=1/k_i, R=sum X_i^2, S=sum k_i^2 and the cubic

    T = sum_i c_i(2 X_i^3-X_i R)
        + sum_(|I|=3) [(S-2 k_l^2)/prod_(i in I) k_i] prod_(i in I) X_i,

where l is omitted from I. Direct differentiation gives D_k T=0: the diagonal coefficient is 4c_i k_i-sum_j c_j k_j=0, and the off-diagonal coefficient is -2(c_i k_j+c_j k_i)+2(k_i^2+k_j^2)/(k_i k_j)=0. Thus T descends to the three-space, and

    T(V_i)=1/k_i,
    T|span(V_i,V_j)=(X_i^2-X_j^2)(c_i X_i-c_j X_j).

In particular T is nonzero and vanishes on all signed pair rays. We prove that **P=C T^2 for some C>=0**, including the nongeneric cases where the gradient evaluation matrix has rank <27.

### 2.1. No pairing of equal relation magnitudes

Suppose the four indices cannot be partitioned into two pairs with equal |k| within each pair. The twelve signed pair rays are distinct projectively. Indeed each pair line is distinct, since any three nodes are independent; on two intersecting pair lines sharing a node, the only common ray is that node, not a signed pair ray. If two disjoint pair lines share a signed pair ray, a nonzero relation with equal absolute coefficients within both pairs results. This is precisely the excluded pairing pattern.

Every real linear factor L of T avoids the four nodes. Write its pullback as sum_i u_i X_i, with u_i!=0 and sum_i u_i k_i=0. On each pair line, its root must be a root of the displayed binary cubic. Thus either |u_i|=|u_j| or u_i k_i=-u_j k_j. If there are three distinct |u| classes, three pairwise distinct representatives give mutually opposite nonzero products, impossible. With two classes, the products are constant within each class and opposite between the classes; their sum zero forces each class to have size two, and each then has constant |k|. This is excluded. Hence all |u_i| are equal, and after common scaling each u_i is a sign. L contains exactly one signed pair ray on each pair line, six distinct points. Two different such real linear factors would correspond to nonproportional sign vectors u,u'. Adding and subtracting their zero-sum relations gives zero signed sums on the sets where the signs agree and disagree. Neither set can be a singleton, so both sets have size two, again giving equal |k| pairs. There is therefore at most one distinct real linear factor.

If T has no real linear factor, its real cubic is absolutely irreducible (otherwise the complex factorization and conjugation would give a real linear factor). Every pair zero of the nonnegative sextic is singular for P. By the projective plane Bezout theorem with multiplicities, 12 double intersections exceed 3*6=18; T divides P. An irreducible plane cubic has at most one singular projective point: a line through two singular points would have intersection multiplicity at least four, exceeding its degree three. Thus the cubic quotient P/T vanishes at at least 11 smooth points of T, by the zero gradient of P. Since 11>3*3, Bezout again implies T divides the quotient, proving P=C T^2.

Otherwise T has one real linear factor L, and its degree-two quotient Q has six distinct real pair points off L. Q is absolutely irreducible: a real linear factor distinct from L was excluded, a repeated L cannot cover those points, and a pair of conjugate nonreal lines has at most one real projective point. P vanishes at the six points on L and is nonnegative; as a binary sextic on that line it must be zero identically (six distinct double roots exceed degree six). Nonnegativity along transverse lines forces L^2 to divide P. The quartic P/L^2 is nonnegative by continuity and has double zeros at the six pair points on Q off L. Since 12>2*4, Q divides this quartic. All points on the absolutely irreducible conic are smooth (a singular conic factors over C). Its quadratic quotient vanishes at those same six points, since the quartic gradient is zero there. As 6>2*2, Q divides that quotient, giving P=C T^2 again. In every case C>=0 by nonnegativity and T!=0.

### 2.2. Paired magnitudes, including all-equal scales

When the |k| can be paired, permute the nodes and independently reverse their signs (the signed pair-ray set is unchanged) so the relation is (a,a,b,b), a,b>0. Quotient coordinates

    u=X_1-X_2, v=X_3-X_4, z=b(X_1+X_2)-a(X_3+X_4)

send the four nodes to (1,0,b),(-1,0,b),(0,1,-a),(0,-1,-a). Pair rays include all three coordinate axes and the cross-pair rays with |u|=|v|=1 and |z|=|a-b| or a+b. This ray set is invariant under the separate coordinate sign flips. Average P under them, writing the average as f(U,V,Z) in U=u^2,V=v^2,Z=z^2. The homogeneous cubic f is nonnegative on the nonnegative orthant. The axis zeros give f(1,0,0)=f(0,1,0)=f(0,0,1)=0. Thus f(1,1,Z) has degree at most two; it is nonnegative for Z>=0 and zero at (a-b)^2 and (a+b)^2. The latter is positive and distinct from the former, so even when the former is zero this forces the univariate polynomial to be identically zero. Homogeneity gives f(U,U,Z)=0; nonnegativity on the interior of the orthant gives divisibility by (U-V)^2. The remaining linear factor must be C Z, C>=0, by the two other axis zeros. Hence the average is C z^2(u^2-v^2)^2.

Each original P vanishes on the three planes z=0,u=v,u=-v, since all the averaged terms are nonnegative and their average is zero there. Nonnegativity across each plane forces each defining linear factor squared to divide P. Degree six then gives P=C' z^2(u^2-v^2)^2 with C'>=0. Apply the same conclusion to the nonzero nonnegative T^2 to identify this square with a positive multiple of T^2. This proves the planar lemma for every possible nonzero relation. No rank computation is required in either case.

## 3. Weighted zero rigidity on a whole row-pair space

Suppose P is a representing sextic nonnegative on the row-pair direction set and annihilating q0 A0. By the saturated pair identity

    30 q0 A0=sum_(a<b) [(s_a l_va+s_b l_vb)^6+(s_a l_va-s_b l_vb)^6],

P vanishes on all scaled signed pair rays. On any rectangle of two rows i,k and two columns j,l, the four scaled nodes have relation (1/s_ij,-1/s_il,-1/s_kj,1/s_kl). The planar lemma applies, and the restriction is C_rectangle T^2. On each shared node v_ab its value is C_rectangle/s_ab^4; hence the constants on all rectangles agree at a single C>=0. The rectangles' node-sharing graph is connected, since for any two nodes there is a rectangle containing both. In fact the following contradiction works separately within each fixed row pair, where the corresponding node-sharing graph is already connected.

Fix rows i,k. Use e=x_i-x_k and the four y variables as coordinates on the five-dimensional row-pair space (the row sum is sum_j y_j). Put

    a_j=s_ij^(-2), b_j=s_kj^(-2), d_j=a_j-b_j, A_j=a_j+b_j>0.

On the rectangle of columns j,l let u=y_j,v=y_l; the descended cubic with row-major signs satisfies

    4 T_jl = e^2(d_j u-d_l v)
             +2e(A_j u^2-A_l v^2)
             +(u^2-v^2)(d_j u+d_l v).                       (1)

This follows from the binary restrictions in Section 2: on the same-row lines e=+/- (u+v), on the two opposite-corner lines e=+/- (u-v), and on the same-column lines u=0 or v=0, the displayed cubic equals four times the corresponding binary formula. Two cubics agreeing on the six distinct pair lines coincide. The accompanying checker independently expands (1) from the descended formal-coordinate cubic.

Suppose C>0 and multiply P by 16/C. Its restriction to every rectangle is now the square of the right side of (1). In particular P(e,0)=0; since P is nonnegative for all real (e,y), the coefficient of e^6 is zero and the degree-five coefficient in e must vanish (otherwise for some fixed y the polynomial has odd degree and negative values on one end of the line). Therefore

    P(e,y)=e^4 H2(y)+e^3 H3(y)+e^2 H4(y)+e H5(y)+H6(y),

with H_r homogeneous of degree r. Necessarily H2>=0 everywhere; on H2=0, H3=0 and H4>=0, again by positivity for both signs of arbitrarily large e.

Comparing e^4 coefficients of (1) squared on every column pair completely determines the quadratic

    H2=2 sum_j d_j^2 y_j^2-(sum_j d_j y_j)^2.                 (2)

We now exhaust all possible numbers of unequal entries in this row pair.

* At least three nonzero d_j: take y_j=1/d_j on any three of them and zero elsewhere. Equation (2) gives H2=6-9=-3, a contradiction.
* Exactly two nonzero d_j, relabeled 1,2: H2=L^2 with L=d_1 y_1-d_2 y_2. Since H3 vanishes on L=0, write H3=4 L Q2, Q2 a homogeneous quadratic. Comparing the e^3 coefficient on pair (1,k), k=3 or 4, gives Q2=A_1 y_1^2-A_k y_k^2 on that coordinate plane (cancel the nonzero polynomial d_1 y_1). On pair (2,k), cancel -d_2 y_2 instead to obtain Q2=-A_2 y_2^2+A_k y_k^2. Its coefficient of y_k^2 is simultaneously -A_k and A_k, impossible as A_k>0.
* Exactly one nonzero d_j: restrict y_j=0. Here H2=0 and H4>=0 on the remaining three-column space. On every remaining coordinate pair (p,q), comparison of (1) gives H4=4(A_p y_p^2-A_q y_q^2)^2. Average this quartic over independent sign flips of its three coordinates. It remains nonnegative and its pair restrictions are unchanged. The resulting even quartic is uniquely fixed by the pair restrictions and at y_p=1/sqrt(A_p) in the three coordinates has value 4(3-2*3)=-12. Contradiction.
* No nonzero d_j: the identical last quartic contradiction applies on any three-column subspace, since H2=0 everywhere.

Thus C=0 for all positive weights, without G1 or G2. P vanishes on all two-row, two-column subspaces, not merely the finite pair rays. This also proves weighted zero rigidity for two rows and any number of columns >=4, irrespective of how many other rows are present. No strict additive reserve is asserted; the result concerns nonnegative supporting functionals on the row-pair cone.

## 4. Dual face, rare columns, and full-cone strict directions

On each row-pair space the sextic is PSD and zero whenever y has at most two nonzero coordinates. Here is the full remaining classification (as in the earlier generic theorem, with its hypotheses now removed). Use coordinates e,y. Every first derivative vanishes on those two-column subspaces, so a surviving monomial e^b y^a must satisfy sum_(j notin J) a_j>=2 for each column pair J. Its sorted column exponents must be one of 2220,2211,3111,2111,1111. The first two are products of the four squarefree cubics g_j. The other three give terms y_1 y_2 y_3 y_4 times (alpha e^2+sum beta_j e y_j+sum gamma_j y_j^2). At any chosen axis y_i fixed and other three columns epsilon times arbitrary nonzero constants, these latter terms have leading order epsilon^3, whereas every squarefree-cubic product is O(epsilon^4). Nonnegativity for both signs forces alpha e^2+beta_i e y_i+gamma_i y_i^2=0 identically, for each i. All such extra terms vanish. Hence P is independent of e and equals g(y)^T M g(y). The matrix M is PSD: for any z with nonzero coordinates, putting T=(prod z_i)^(1/3) (real root), y_i=T/z_i, gives g_i(y)=z_i. Density and nonnegativity yield z^T M z>=0 everywhere. On the common one-row subspace of two row-pair spaces y ranges over all R^4, forcing their polynomials B(y) to agree; connectedness makes B common to all. Conversely every such Gram form is nonnegative on the row-pair set and vanishes at all pair rays. This proves the exact dual face.

For q1 as in Section 1, its product with A0 lies in W since each summand is a product of fourth and second powers of directions in a single row-pair space. For any nonzero annihilating dual functional B the polarization identity gives

    <q1 A0,B> = (1/30) sum_a u_a sum_ij s_ij^2 D_ej^2 B(p_a).

Each g_i is affine in a single coordinate, so D_ej^2 B=2 (partial_j g)^T M (partial_j g)>=0. At a full-support p the derivative matrix of g is diag(g_i(p))(J-I)diag(1/p_j), invertible since J-I has eigenvalues 3,-1,-1,-1. Thus the displayed pairing is strictly positive when M!=0 and some full-support column has positive mass. Let U be the compact set of unit-norm dual functionals of K in W*. On U, f(phi)=phi(q0 A0)>=0 and g(phi)=phi(q1 A0)>0 wherever f=0. On the compact subset g<=0, if nonempty, f has positive minimum m and |g| has finite maximum L. Taking epsilon=m/(1+L) (or any positive epsilon when the subset is empty) proves f+t g>0 on U for 0<t<epsilon, which is exactly relative interior in K by dual separation. The cone K is closed by normalizing its compact unit direction set and using a strictly positive radial pairing. A0 is PD, so a PD sextic cannot have NSD fourth-moment action for these q0+t q1.

For the second consequence, a globally PSD supporting sextic P of the full sixth-power cone at q0 A0 is nonnegative on the row-pair set. By the rigidity theorem it vanishes on every two-node span and at every grid node. At each v the Hessian is PSD and vanishes along every grid direction (the corresponding binary restriction is identically zero); the nodes span V, so the Hessian is zero. Its cubic Taylor term also vanishes by positivity on every line with both signs of the perturbation parameter, and its fourth Taylor term is nonnegative. By polarization D_v^2 P(z)=D_z^4 P(v)/12>=0 for all z, so A0(D)P is PSD. It is nonzero for nonzero P, since the PD quadratic operator becomes a Laplacian after an invertible linear change and a nonnegative homogeneous harmonic polynomial of positive degree is zero by the mean-value property. For strictly positive q1, <P,q1 A0>>0 at each nonzero supporting PSD P. The same compactness argument proves (q0+t q1) A0 is in the interior of the full sixth-power cone. This is the weighted extension of [A35's uniform strict-direction result](grid8-independent-review-b-and-saturation-agent35.md).

## 5. Scope and reproduction

The proof uses classical projective plane Bezout, elementary polynomial divisibility, positivity, and finite-dimensional cone duality. It is analytic throughout and uses **no numerical rank or search** for its classification. The accompanying [symbolic Python checker](../sims/verify_weighted_grid_face97.py) verifies the descended cubic and all six pair restrictions, the four leading-coefficient identities, and paired-coordinate normalization; [Lean scalar checks](../sims/WeightedGridFace97.lean) check denominator-cleared polynomial identities used in (1), (2), and the quartic contradiction. Eleven Lean declarations locally kernel PASS, only propext, Classical.choice, Quot.sound or no axioms. They do not constitute a formalization of Bezout or the complete real proof. Independent mathematical review and scoped novelty assessment pending.

This replaces the exceptional-array restriction of the earlier generic theorem. The new rare-column result applies to every positive base array and every full-support barycentric relation, not only the near-centered family or generic weights. Arbitrary intermediate fifth-column masses remain open, as do added directions occupying multiple row coordinates and generic mixed quotients. The unrestricted [6,8] interval and the original solution count are unchanged.

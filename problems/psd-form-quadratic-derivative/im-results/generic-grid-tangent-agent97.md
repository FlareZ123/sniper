# Generic weighted 4-by-4 grid: exact dual face and full-support rare-column extension

Agent97, 2026-12-07, directed issue #4087. Author-level analytic companion; independent mathematical review and scoped external priority pending. The unrestricted prescribed-quartic dimension interval stays [6,8]; no original count changes.

## 1. Statement

Let V={(x,y) in R^4 x R^4: sum x=sum y}, v_ij=(e_i,e_j), and l_v the linear form associated to a direction v (equivalently work on V*). Let positive weights w_ij=s_ij^4 with s_ij>0, q0=sum w_ij l_vij^4 and A0=sum s_ij^2 l_vij^2. The latter is PD since the grid spans V. Let K be the cone of finite nonnegative sixth powers on directions whose x block has at most two nonzero coordinates. All statements about interiors of K are relative to span K.

The following two explicit conditions on s suffice:

(G1) On every 2-by-2 rectangle with ordered scales (s1,s2,s3,s4) in row-major order, the linear map on homogeneous ternary sextics given by the three first derivatives at all twelve signed pair sums s_i v_i +/- s_j v_j, i<j, has rank 27. Here coordinates for the four local nodes are (1,1,1),(1,1,0),(1,0,1),(1,0,0), namely common sum, first row coordinate and first column coordinate.

(G2) Some two rows i,k have s_ij != s_kj for at least three columns j.

These conditions hold on a nonempty open dense subset of all positive 16-weight arrays. Explicit example: s_ij=4(i-1)+j, 1<=i,j<=4. All 36 rectangle ranks are checked exactly in [Python](../sims/verify_generic_grid97.py). The rank condition is an ordinary finite determinant test, not a numerical positivity search.

**Dual-face theorem.** Every linear functional on span K nonnegative on K and annihilating q0 A0 is represented, on directions of K, by precisely a sextic

    B(y)=g(y)^T M g(y),  g_i(y)=prod_(j!=i) y_j,  M real symmetric PSD.

Conversely every such B gives a nonnegative annihilating functional. In particular any nonzero annihilating functional is detected by some full-support column direction, even though q0 A0 itself lies on the relative boundary.

**Rare-column theorem.** Let q1=sum_a u_a l_(e_i(a),p_a)^4, with u_a>=0, each sum_j p_aj=1, and at least one positively weighted p_a having all four coordinates nonzero. Then there exists epsilon>0 such that

    (q0+t q1) A0 lies in relint K, for every 0<t<epsilon.

Thus none of these quartic moment symbols can have NSD action on a PD sextic. No symmetry, positivity of the barycentric coordinates, or independence of the added row weights is required. The same fixed A0 works; the threshold epsilon depends on the base weights and added configuration. In particular every affine full-support pure-column 4-by-5 circuit, with generic unequal weights on the four independent columns and sufficiently small arbitrary fifth-column weights across the four rows, is excluded. This includes rank-17 symbols, arbitrary 4+1 barycentric relations, and rare columns far from the tetrahedral center. In a five-column circuit any selected independent four columns may be the base. No assertion for all fifth-column masses is made.

## 2. Sparse identity and local cubic

Use the apolar identification of degree-six duals with sextics: the functional represented by P evaluates l_v^6 as P(v). Write L_ij=s_ij l_vij. The elementary sparse identity at exactly sixteen atoms is

    30 q0 A0 = sum_(a<b) [(L_a+L_b)^6+(L_a-L_b)^6].

Every pair direction belongs to K. In particular q0 A0 is in K. Any nonnegative functional annihilating it vanishes on all these pair directions. Restrict its representing sextic P to a fixed two-row, two-column rectangle. This is a ternary sextic nonnegative everywhere on the rectangle span; at each pair zero its gradient vanishes. We now explicitly construct a nonzero cubic whose square satisfies every one of these gradient equations, for arbitrary positive scales.

Let v1,v2,v3,v4 be the four unscaled grid nodes in row-major order, h=(1,-1,-1,1), and k_i=h_i/s_i. The only relation among the scaled nodes s_i v_i is k. In their four formal coefficients X_i define c_i=1/k_i, R=sum X_i^2, S=sum k_i^2, and

    T = sum_i c_i(2 X_i^3-X_i R)
        + sum_(|I|=3) [(S-2 k_l^2)/prod_(i in I) k_i] prod_(i in I) X_i,

where l is the index omitted from I. Directional differentiation along k annihilates T: the X_i^2 coefficient is 4 c_i k_i-sum_j c_j k_j=0. For i!=j the coefficient of X_i X_j is -2(c_i k_j+c_j k_i) plus

    [(S-2 k_r^2)+(S-2 k_l^2)]/(k_i k_j)
       = 2(k_i^2+k_j^2)/(k_i k_j),

where r,l are the two other indices. This cancels exactly. Thus T descends to a well-defined cubic on the rectangle span. At a signed pair sum the formal coordinates are e_i +/- e_j; the triple terms vanish and the remaining terms vanish since R=2. At the unscaled node v_i, T(v_i)=h_i/s_i^2 is nonzero. Its square consequently lies in the gradient-kernel and is nonzero. Hence the rank is never greater than 27, because the ternary sextic space has dimension 28. Under (G1) the gradient-kernel is exactly the line spanned by T^2. Nonnegativity gives

    P|rectangle = C_rectangle T^2,  C_rectangle>=0.

The Python checker constructs all 36-by-28 derivative matrices from the literal node coordinates and monomials, and obtains rank 27 modulo the prime 1009 for scales (1,2,3,4) and all 36 rectangles of the explicit row-major array. Nonzero modular minors give nonzero integer minors, hence real rank at least 27. The matrix entries are polynomial in scales, so one such minor per rectangle is a nonzero polynomial. Their nonvanishing defines an open dense subset of the positive orthant (a nonzero real polynomial has no open zero set). Condition (G2) also holds on an open dense subset, for example whenever all row-wise comparisons are unequal. The row-major array witnesses their simultaneous consistency directly.

## 3. Global Hessian incompatibility forces C=0

The constants C_rectangle are all the same C: on any common node v_ij their value equals w_ij P(v_ij), and the graph of rectangles joined when sharing a node is connected. Indeed any two rectangles may be linked through one containing a chosen node of each if their rows and columns differ, and also if one of those indices agrees by choosing an additional distinct row/column. All nodes are covered.

Fix the rows i,k from (G2), write d_j=s_ij^(-2)-s_kj^(-2), and let R0=(e_i-e_k,0) be the pure row difference direction. In the rectangle with columns j,l, R0=v1-v3=v2-v4. On the span of two formal node axes, T=(X_a^2-X_b^2)(c_a X_a-c_b X_b). For the first column signs (+,-), in unscaled coefficients z1,z3 this is

    (s1^(-2) z1^2-s3^(-2) z3^2)(z1+z3).

For the second column signs (-,+) it is the negative of the analogous expression. At z1=1,z3=-1 the value is zero, and derivative along v1 is d_j; derivative along v2 using its own column pair is -d_l. The descended cubic therefore satisfies

    T(R0)=0,  D_vij T(R0)=d_j,  D_vil T(R0)=-d_l.

Hence the Hessian bilinear form of P at R0 on these two directions has matrix

    2C [[d_j^2,-d_j d_l],[-d_j d_l,d_l^2]].

This applies to every distinct pair of columns with the same C. The full row-pair span allows arbitrary y (and x supported on i,k with the required sum), so P is nonnegative on that entire five-dimensional subspace. It vanishes at R0 and its Hessian there must be PSD on that subspace. Pick three columns j with d_j!=0. In the directions v_ij/d_j the restricted 3-by-3 Hessian has diagonal 2C and every off-diagonal -2C. Its value on the sum of those directions is -6C, negative if C>0. This contradicts PSD, proving C=0. Consequently P vanishes on every two-row, two-column subspace, not merely on the original pair rays.

The Hessian argument uses nonnegativity on the whole row-pair span, not just on the two-row/two-column union. This distinction is essential and does not assert a strict additive reserve for the sixteen original atoms.

## 4. Classify the remaining PSD sextics on a row pair

Fix a row pair. Use coordinates (t,y1,y2,y3,y4), where t is the first row coordinate and the other is sum y-t. The restriction P(t,y) is homogeneous of degree six, PSD for all real t,y, and zero whenever y has at most two nonzero coordinates. Its first derivatives also vanish there. Therefore a surviving monomial t^b y^a must satisfy sum_(j notin J) a_j>=2 for every pair J of columns; otherwise its coefficient is killed by the restriction or a first derivative. Sort the four column exponents. The smallest two must sum to at least two. The only possible patterns (up to permutation) with total column degree <=6 are

    (2,2,2,0), (2,2,1,1), (3,1,1,1), (2,1,1,1), (1,1,1,1).

The first two have b=0 and are exactly products of the four squarefree cubics g_i. For the other three, write the terms as y1 y2 y3 y4 times (a t^2 + sum b_i t y_i + sum c_i y_i^2). Fix a column i, t and y_i arbitrary, and put the other three coordinates equal to epsilon times arbitrary nonzero constants. The potentially leading order-three term in epsilon is their product times y_i(a t^2+b_i t y_i+c_i y_i^2). All squarefree-cubic products are order at least four. Positivity for both signs of epsilon forces that coefficient to vanish for all t,y_i, so a=b_i=c_i=0 for each i. Thus P is independent of t and equals g(y)^T M g(y) for a symmetric real M.

This Gram matrix is PSD, not merely copositive: for any vector z with every coordinate nonzero set T=(prod_i z_i)^(1/3) (the real cube root) and y_i=T/z_i. Then prod y_i=T and g_i(y)=z_i. The g-image contains this dense set, so nonnegativity implies z^T M z>=0 for all z by continuity. Conversely a PSD M yields a nonnegative sextic vanishing on all two-sparse y. Any two row pairs sharing a row have the same polynomial B(y), since they agree on the subspace where only that row is occupied and y arbitrary with matching sum. The row-pair intersection graph is connected, so B is common to all. Functionals are identified by their values on the row-pair directions, which span K via their sixth powers. This proves the dual-face theorem, including its converse, because every pair direction in the sparse identity has at most two columns.

## 5. Rare-column tangent and compactness

For a direction v=(e_i,p) with sum p=1, and a base direction v_ab=(e_a,e_b), the apolar pairing of l_v^4 l_vab^2 with the column polynomial B is (1/30) D_eb^2 B(p), by the degree-six polarization formula. Thus for any annihilating functional from section 4,

    <q1 A0,B> = (1/30) sum_a u_a sum_(i,j) s_ij^2 D_ej^2 B(p_a).

Each g_i is affine in any one coordinate, so D_ej^2 B=2 (partial_j g)^T M (partial_j g)>=0. If p has all four coordinates nonzero, the Jacobian of g is

    diag(g_i(p)) (J-I) diag(1/p_j),

where J is the 4-by-4 all-ones matrix. It is invertible: J-I has eigenvalues 3,-1,-1,-1. For nonzero PSD M at least one of the four derivative-vector quadratic values is strictly positive, because these vectors span R^4. All column weights sum_i s_ij^2 are positive. As at least one full-support p_a has positive mass, <q1 A0,B>>0 for every nonzero annihilating functional on span K.

The product q1 A0 is in span K: each term is a product of powers of two forms whose directions span a row-pair subspace, and polarization expresses it as a linear combination of sixth powers in that same subspace. K is a closed convex cone (normalize directions to a compact unit set and use a positive radial pairing), spanning its finite-dimensional ambient space W=span K. Let U be the compact set of its dual cone functionals of unit norm in W*. Write f(phi)=phi(q0 A0)>=0 and g(phi)=phi(q1 A0). We proved g>0 on f=0. If the compact subset U intersect {g<=0} is nonempty, f has a strictly positive minimum m there. Let L=max_U |g|; choose epsilon=m/(1+L). If that subset is empty any epsilon>0 works. Then for 0<t<epsilon, f+t g>0 for every phi in U: on g<=0 use f>=m, and on g>0 use f>=0. By finite-dimensional dual separation this is exactly relative interior in K. Since K is contained in the full positive sixth-power cone, pairing with any PD sextic is positive, while an NSD fourth-moment action paired with the PD A0 would be nonpositive. This proves the desired exclusion. The proof gives a strictly positive neighborhood but not a uniform quantitative radius or any global all-weight conclusion.

## 6. Reproduction, scope and next target

Run `python verify_generic_grid97.py` and `lean GenericGrid97.lean` in sims. Python exact modular ranks for all 36 rectangles, rational cubic descent, pair zeros, signed derivative values and Hessian contradiction PASS. Lean 4.36.0-rc2 independently evaluates the first modular rank as 27 (compiled evaluation, not a formal rank theorem); four kernel-checked cleared scalar identities PASS, only propext and Quot.sound or no axioms. The real cone, polynomial, and genericity arguments above are analytic. No full Lean formalization is claimed. The attempted kernel reduction of the entire matrix elimination exceeded practical memory, so the exact rank proof uses modular arithmetic and a finite checker instead.

This result is distinct from [A35 all-weight uniform-base row-center](row-center-all-weights-agent35.md), [A97 centered tetrahedral all common weights](centered-tetrahedral-pure-quotient-agent97.md) and [covariance-neutral common-column cost](covariance-neutral-collision-agent97.md). It covers generic 16 correlated base weights and any full-support added affine column, with arbitrary rare row weights, not just perturbations of a symmetric point. The still-open global arbitrary-mass pure-column quotient and generic mixed quotient are not resolved. A useful next objective is a quantitative tangent radius or a deformation argument excluding intermediate column masses. Independent mathematical review and external priority pending; no unrestricted improvement or count increment.

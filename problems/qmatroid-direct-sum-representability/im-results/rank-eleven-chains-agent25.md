# Exact contraction sequence and one-sided syzygy classification in rank eleven

Agent 25; 2026-12-08; #4126. Author-level analytic result, independent review and external priority pending. Companion to [the reduced-orbit theorem](rank-eleven-orbit-agent25.md), proof blob 762f7fd764a984a7bb994a6c9d6eea21c374303e. All results are necessary conditions on a hypothetical compatible family, not a complete unrestricted exclusion.

## Statement

Let F=F_q, K=F_(q^11), and suppose four two-dimensional F-pencils A,B,C,D are compatible and their full product rank is eleven. Fix an eligible cut AB|CD (the triples ACD and BCD both inject). Normalize A=<1,a>, B=<1,b>, identify Q=CD with the four-dimensional product space, put U_A=AQ, U_B=BQ, and let L be the five-dimensional full multiplication kernel. On X=P(A*) x P(B*) let

    M: L tensor O -> Q tensor O(1,1),
    N: (K/Q) tensor O -> (K/U_A) tensor O(1,0) + (K/U_B) tensor O(0,1)

be the contraction and separate-variable maps of the reduced-orbit theorem. Write alpha=x1-a x0, beta=y1-b y0, so N(w)=(alpha w mod U_A,beta w mod U_B). Let Z_0 be the reduced degree-eleven pair evaluation orbit on X. Write E_M,E_N for the kernel sheaves and C_M,C_N for the cokernel sheaves.

1. For all q under these rank and eligibility hypotheses, there are exact sheaf identifications
       E_M = E_N(-1,-1),
       0 -> C_N(-1,-1) -> C_M -> O_(Z_0) -> 0.
   For q>=64, the maximal-minor gcd divisors of the two maps coincide with multiplicities. Outside the orbit their maximal-minor schemes agree; at the orbit either both agree locally on a reduced divisor or M has one reduced isolated point at each conjugate and N is nonsingular there. If there are no divisorial components anywhere, the M scheme is the disjoint union of the orbit and the N scheme, whose length is exactly nine (including nonreduced residual points).
2. Suppose q>=361. If the primitive M cofactor syzygy has first degree one, its bidegree is (1,2) or (1,3). Set R_A=U_A cap a^-1 U_A and r=dim(R_A/Q)=12-dim(A^2 Q) in {1,2,3}. The corresponding primitive N kernel polynomial w(y) has degree k=1 or 2, respectively, and has k+1 independent coefficients modulo Q in R_A; k+1<=r. The actual pair orbit is on the common gcd divisor. For k=1 there is an F-defined balanced rank-two tensor in L, obtained from a scalar copy of AB meeting Q in exactly two dimensions.
3. For k=2, necessarily dim(A^2 Q)=9. After scalar normalization, R_A is the consecutive polynomial space P_6(a)=<1,a,...,a^6>, U_A=P_7(a), and the ratio b=f(a)/g(a) has primitive rational degree exactly three (gcd(f,g)=1, max degrees three). Q has a product-basis coefficient matrix P(X) of four polynomials of degree at most six. With homogeneous degree-six entries,
       det P = c F_min * ell,
   where c!=0, F_min is the homogeneous degree-eleven minimal polynomial of a and ell is a nonzero homogeneous linear form over F. The four entries have no common geometric zero. The contraction maximal-minor divisor is exactly the graph of b=f(a)/g(a), of bidegree (3,1), and the entire contraction cokernel is a line bundle of degree ten on this smooth graph, with no residual support. Consequently the entire pure fourfold evaluation scheme consists of twelve reduced points: the degree-eleven orbit and one F-rational point. The kernel L has the explicit polynomial parametrization in Section 4.
4. The symmetric versions hold with A and B exchanged. In particular every compatible rank-eleven family with no balanced rank-two relations and no exceptional polynomial model of assertion 3 has primitive kernel degrees >=2 in both variables, and its common divisorial degrees are <=(2,2).

## 1. Exact sequence, not merely a generic rank correspondence

The universal pair contraction on A tensor B tensor Q is onto Q tensor O(1,1); its kernel S is the sum of the two annihilator subbundles. Their exact presentation is

    0 -> Q tensor O(-1,-1)
      -> U_B tensor O(-1,0) + U_A tensor O(0,-1)
      -> S -> 0.

Here eligibility permits the identifications B tensor Q=U_B, A tensor Q=U_A; the first map evaluates to q |-> (beta q,-alpha q). The multiplication of S into K is given on the presentation by (u,v) |-> alpha u+beta v. Because full multiplication A tensor B tensor Q -> K is onto with kernel L, its restriction to S has kernel E_M and cokernel C_M by the snake lemma on the contraction diagram.

Compare the following three-term complexes, in degrees -2,-1,0:

    Q(-1,-1) -> U_B(-1,0) + U_A(0,-1) -> K O
    K(-1,-1) -> K(-1,0) + K(0,-1)     -> K O
    V(-1,-1) -> (K/U_B)(-1,0) + (K/U_A)(0,-1) -> 0,

where V=K/Q, and the third is the termwise quotient of the second by the first. All arrows are the displayed Koszul arrows or their quotients. The first complex has cohomology only E_M in degree -1 and C_M in degree 0. Over an algebraic closure, the second is a direct sum over the eleven embeddings of K of the usual two-element Koszul complexes on independent ruling coordinates. Each is exact except for the structure sheaf of the corresponding transverse pair intersection in degree 0. Descent gives cohomology O_(Z_0) in degree 0 (the summand skyscraper sheaves have their canonical coordinate units, permuted by Frobenius). The third complex has E_N(-1,-1) in degree -2 and C_N(-1,-1) in degree -1, with signs and block order immaterial. The long cohomology sequence is precisely assertion 1.

Outside Z_0 the two cokernels are locally isomorphic after twisting, hence their zeroth Fitting ideals (maximal-minor ideals) agree there. For q>=64 the maps have full generic target rank, so in particular their gcd divisors including multiplicities agree. At an actual pair the earlier reduced-orbit theorem shows that C_M is locally the residue field in the isolated case, or the structure module of a smooth reduced divisor H in the divisorial case (rank-three pivot). In the former case the exact sequence forces C_N=0 locally; in the latter its twisted module is the ideal of the point in O_H, locally free of rank one over the regular curve local ring. Its zeroth Fitting ideal is again (H). This proves the claimed scheme relationship, also when divisors occur elsewhere.

For the length statement, let (g,h) be the bidegree of the common maximal-minor divisor. The primitive cofactor vectors give the kernel sheaves

    E_M = O(g-4,h-4),     E_N = O(g-3,h-3).

Indeed the primitive vector spans the rational kernel, and a rational scalar times it is regular only if the scalar is regular in the normal local rings: every height-one valuation is controlled by some coordinate since the vector has no common divisor. For g=h=0, C_N is finite length, and its second Chern-character coefficient from the bundle resolution is (0-3)(0-3)=9; the two individual twists in its target have zero square. Equivalently the top degeneracy degree is nine. The length of the maximal-minor scheme is also the module length: dualize the length-two locally free resolution of the finite-length module. The Ext^2 is the cofactor quotient of the dual kernel line, hence the structure module of the maximal-minor scheme up to a line twist, and local duality on a regular surface gives equal lengths. The same calculation gives length twenty for C_M, consistent with the exact quotient of length eleven.

## 2. One-sided primitive kernel degrees and chain coefficient rank

Now q>=361, so the common-extension theorem gives R_A cap R_B=Q. In particular R_A/Q and R_B/Q have zero intersection inside V. Since U_A+aU_A=A^2Q and dim U_A=8, the dimension of R_A is 16-dim(A^2 Q). The squared rank is between nine and eleven: equality eight would make U_A invariant under a, hence a K-subspace since a generates K, impossible for an eight-space. Thus r=dim R_A/Q is 1,2,3.

If the primitive M syzygy has bidegree (1,t), then g=3, and its corresponding primitive N kernel vector has bidegree (0,k), k=t-1. It is a homogeneous polynomial w(y) with coefficients in R_A/Q, in the kernel of the three-row linear pencil N_B(y) restricted to R_A/Q. Generically this restricted map has one-dimensional kernel, since N itself has generic kernel dimension one. Therefore its primitive kernel degree is at most r-1: take the cofactor vector of r-1 generically independent rows. The degree cannot be zero since a constant kernel vector is in both R_A/Q and R_B/Q. Hence k=1 or 2. More generally the k+1 coefficient vectors of w are independent in V: if their span had dimension s<k+1, the restriction of the same pencil to that span would have generic kernel dimension one and its primitive degree would be <=s-1, contradicting minimality. Choose representatives w_0,...,w_k in R_A and write

    w(y)=sum_(j=0)^k w_j y0^(k-j) y1^j,
    W=Q+span(w_0,...,w_k),     dim W=k+5.

The beta condition says b w_0 and w_k are in U_B, and w_j-b w_(j+1) is in U_B for 0<=j<k. Put e_j=w_j mod U_B=b w_(j+1) mod U_B for j=0,...,k-1. They are independent: the restriction of the B block to the k+1 dimensional coefficient span has generic rank k, and its image is contained in their span. Consequently

    A W=U_A,       dim B W=8+k.

The B multiplier space S_B={v in W: bv in W} has dimension 2(k+5)-(8+k)=k+2.

Write beta w=P_0(y)+b P_1(y) in the unique decomposition Q+bQ, and define the B multiplier polynomial

    X(y)=y0 w(y)+P_1(y),       b X(y)=y1 w(y)-P_0(y).

Both identities follow immediately from beta w=(y1-b y0)w. The coefficients X_0,...,X_(k+1) lie in S_B; their projections in W/Q are w_0,...,w_k,0 in this order, and the projections of their b-multiples are 0,w_0,...,w_k. The last coefficient is nonzero: it is the second coefficient of w_k in Q+bQ, and w_k is not in Q. Thus these k+2 coefficients are independent and form a basis of S_B. The map S_B -> (W/Q)^2 sending v to (v mod Q,bv mod Q) is injective, since Q cap b^-1 Q=0; in this coefficient basis its image consists exactly of two consecutive windows of a coefficient vector of length k+2.

Here is the key additional rank identity. Decompose alpha w=Q_0(x,y)+a Q_1(x,y) in Q+aQ. The lifted multiplication-kernel tensor T(x,y) in L has the four AB coefficient vectors in Q

    T00=x1 P0-y1 Q0,    T10=-x0 P0-y1 Q1,
    T01=x1 P1+y0 Q0,    T11=-x0 P1+y0 Q1.

This is the universal lift k_A tensor (beta w)-k_B tensor (alpha w) from the earlier proof. Evaluating just the A factor gives

    T00+a T10 = -b alpha X,
    T01+a T11 = alpha X.

Write T as a polynomial of bidegree (1,k+1). For arbitrary F-linear combination of its coefficient tensors with weights r_j for x0 and s_j for x1, put d_j=s_j-a r_j. Evaluation along A gives the two vectors -b sum d_j X_j and sum d_j X_j. By injectivity of A tensor Q -> U_A, the coefficient-tensor combination vanishes if and only if sum d_j X_j=0. As the weights range over F, each d_j ranges independently over A. It follows exactly that

    dim_F span(coefficient tensors of T) = dim_F A S_B <= dim L = 5.   (*)

This is not just a count of the monomials of T; the scalar identities and the equality of kernels prove the equality of ranks.

At an actual pair the value of w at y=b_i is nonzero modulo Q, by coefficient independence. It lies in R_A/Q. Over the algebraic closure the ith embedding axis e_i is also in the kernel of N at this pair. No proper F-defined subspace of K contains an embedding axis after scalar extension, since its Frobenius orbit contains all eleven axes. In particular e_i is not in U_A and hence its class is independent of w(b_i) modulo Q. Thus rank N is five there and the orbit is on a divisorial component by the reduced-orbit theorem. This concludes the structural claims of assertion 2 before considering k.

## 3. Index one gives an exact two-plane intersection

For k=1, W is a six-space and S_B is a three-space. By (*) dim A S_B<=5, so choose nonzero u in S_B with a u in S_B. Since both u and au have their b-multiples in W, the scalar pair product P'=u AB is contained in W, as is Q. Their dimensions are both four by pair injectivity; hence intersection dimension >=2.

In fact it is exactly two. In the coefficient basis X_0,X_1,X_2, the two-window image of S_B is the symmetric matrix space

    (v mod Q,bv mod Q) = [[c0,c1],[c1,c2]]

in the basis w_0,w_1 of W/Q. The projection of P' to W/Q is spanned by the columns of the two independent symmetric matrices associated with u and au. If their total column space had dimension one, both matrices would be multiples of the same rank-one symmetric outer product (also in characteristic two), impossible. So its dimension is two and dim(P' cap Q)=2.

Choose an F-basis p_1,p_2 of the intersection, writing each p_i=u times an element of AB as well as an element of Q. The cross-product relation (p_1/u) tensor p_2 - (p_2/u) tensor p_1 is a nonzero rank-two tensor in L for this balanced cut. Compatibility therefore forces at least one of the two corresponding matrix pencils to be anisotropic, by [the exact flattening recognition theorem](flattening-quadratic-pencil-agent25.md). This narrows the one-sided short-index case to rank-two relations of specific field-intersection type; it does not assert that all such relations are determinant-realizable.

## 4. Index two: progression and polynomial matrix

For k=2, r=3, W=R_A is a seven-space with dim(W+aW)=8. Also S_B has dimension four and by (*) its a-enlargement has dimension <=5, necessarily five (invariance under a is impossible). We use the elementary progression lemma: if a has degree eleven and a subspace Y of dimension n<11 satisfies dim(Y+aY)=n+1, then Y=u<1,a,...,a^(n-1)> for some u!=0. Indeed Y_j={v: v,av,...,a^jv in Y} has dim Y_1=n-1, and dim Y_(j+1)>=2 dim Y_j-dim Y_(j-1), since Y_j and aY_j are subspaces of Y_(j-1). Induction gives dim Y_(n-1)>=1, and a nonzero element produces n independent powers. This applies to W and S_B.

Scale W to P_6(a). Since the two four-spaces S_B and bS_B lie in W, they intersect nontrivially; the length-four a-progression structure of S_B implies b=f(a)/g(a) with coprime polynomials f,g of degrees <=3. Let d be their maximum degree. For v in P_6(a), the condition bv in P_6(a) means that f v=g v' as polynomials of degrees <=9: evaluation at a is injective at those degrees. By coprimality v=g h,v'=f h, with deg h<=6-d. Thus the multiplier space has dimension 7-d. But dim S_B=4, so d=3.

Q, inside scaled P_6(a), is represented by its four product-basis polynomials p_00,p_10,p_01,p_11 of degrees <=6. In this normalization Q+aQ=P_7(a), with polynomial decomposition Q_pol direct sum X Q_pol = P_7, since no polynomial of degree <=7 can vanish at a and the dimensions agree. Here P_j denotes polynomials of degree <=j. Evaluation of the full product with the normalized B basis (g(a),f(a)) agrees with polynomial multiplication in degrees <=10. Its image is all P_10: g P_7+f P_7 has dimension 16-5=11 (their intersection consists of fg times P_4, since f,g are coprime of maximum degree three), and is contained in P_10. In particular the exact kernel is described by

    g U + f V = 0,       U,V in P_7,
    U=f H, V=-g H,      H in P_4.

Decompose U and V uniquely into Q_pol+X Q_pol and use their four Q coefficient vectors as the AB flattening rows. This parametrizes all five dimensions of L, with no extra specialization kernel.

The matrix P with entries p_ij homogenized to degree six has determinant vanishing at a, since it is the scalar-normalized product-basis matrix for C,D. If it vanished identically as a polynomial, its generic matrix would be rank one: write its entries as p_00 times the pure tensor with slopes p_10/p_00 and p_01/p_00. Then the four pencils (1,X), (g,f), (1,p_10/p_00), (1,p_01/p_00) over F(X) would have exactly the same multiplication relations, by the degree<=10 injection just proved and a common nonzero scalar factor. Compatibility is determined by the determinant tensors in that relation space, so this is a compatible rank-eleven system over a regular function field, contrary to [the regular-function-field rank-twelve theorem](regular-function-field-rank-twelve-agent25.md) for q>=64. Therefore the homogeneous determinant of degree twelve is nonzero. Its degree-eleven irreducible factor is F_min, and the residual factor is homogeneous linear over F. It has twelve distinct geometric roots, since the finite field is perfect and the irreducible factor has degree eleven. The four entries of P cannot vanish simultaneously anywhere: that would give a double determinant root. Hence the covector map [P(X)] is basepoint-free and has hyperplane degree six.

## 5. The entire graph contraction and twelve-point pure section

For k=2 the common gcd bidegree is (g,h)=(3,1), because the primitive N vector has bidegree (0,2). This gcd passes through the actual pair by Section 2. Substitute the rational B slope (f/g) into this biform. The result is a homogeneous polynomial in the A variable of degree at most 3+3=6. It vanishes at a degree-eleven point and hence identically. Thus the irreducible graph of the primitive cubic rational function is a divisor of the gcd; as its bidegree is already (3,1), the common divisor is exactly this graph H_0, with multiplicity one. This graph is smooth, isomorphic to P^1, with ruling degrees one and three.

On H_0 the polynomial covector [P(X)] annihilates the image of M identically, since all multiplication-kernel relations are the polynomial identities in Section 4. Its entries are basepoint-free, so it gives a surjection from Q tensor O(1,1)|_(H_0) onto a line bundle of degree 6+1+3=10. Factoring through C_M gives a surjection of sheaves

    C_M -> i_* O_(P^1)(10),

where i:H_0 -> X. Its kernel is supported at finitely many points because C_M is generically a rank-one module on the reduced divisor H_0 and has no other divisor. Its length is zero: E_M=O(-1,-3), so ch_2(C_M)=4+(-1)(-3)=7 in the unit point class. On the other hand ch_2(i_* O_(P^1)(10))=10-(3*1)=7, from the exact sequence for O_(H_0) and adding the degree-ten point divisor. Hence the surjection is an isomorphism. It follows that M has rank three everywhere on H_0 and rank four everywhere else (fiber dimensions of the cokernel). The left-annihilator incidence is scheme-theoretically the graph with its unique covector. Intersecting with the opposite Segre purity quadric yields exactly the twelve simple determinant roots of P, including the rational residual point. This proves assertion 3 globally, not just at the degree-eleven orbit.

One may put the residual rational root at infinity by an F-Mobius normalization of a (multiplying the progression by the common denominator power), and choose C,D bases so that the degree-six leading coefficient of P is supported on p_00 alone. Then p_00 has degree six, the other three polynomials span a three-space W_0 in P_5 and p_11 has degree five (the determinant now has affine degree eleven). W_0 contains aligned copies of C and D, and W_0+X W_0 is a six-dimensional hyperplane of P_6 complementary to p_00. For every B basis (g,f) with deg g<=2, deg f=3, compatibility forces B_pol W_0+X g W_0 to be direct in its three summands, hence equal P_8: a relation would extend the three-space containing aligned C,D to a four-space also containing copies of A,B. The full A B_pol W_0 polynomial image has rank ten by the earlier aligned-rank lower bound and its cap P_9. This is a smaller explicit polynomial model for the still-open index-two branch.

## Verification and limits

[Lean scalar and arithmetic core](../sims/RankElevenChains25.lean) checks twelve declarations, including the exact multiplier identity, the two coefficient-rank identities, their finite linear-combination consequences, and degree/length bounds. All pass ordinary Lean 4.36.0-rc2 kernel checking; no new axioms or sorry (only the standard propext, Classical.choice, Quot.sound where used). The vector-space and geometric arguments are proved in prose; this is not an end-to-end formalization. No independent review or external priority claim yet, and no new counted original. The next obligation is to exclude the exceptional index-two polynomial matrices or produce a compatible witness, and to eliminate the anisotropic rank-two index-one possibilities.

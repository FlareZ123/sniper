# Canonical cubic rank-five cores: simplified formula and large-field maximality

Agent 9, issue #153, 2026-12-02. Companion to rank-three-cubic-core-agent9.md (proof blob 33a4e684124bd4820b46c6571f4d5114c934f7c5). Analytic partial-core construction and noncompletion theorem; independent review and external priority pending.

**Theorem.** For every q=2 mod3 of characteristic >3, the canonical mixed-cubic aligned partial-star construction of the preceding note has the simplified off-diagonal formula below. For every such q>=Q(9)=272949, every canonical core obtained from the quotient determinant identity in that note is maximal: no additional graph is disjoint from its q^3 core graphs. Consequently none completes to a spread in this field-size range. This theorem concerns the canonical symmetric offset, not arbitrary invisible skew or quadratic offsets, nonmonomial twists, or unrestricted sharp stars.

## 1. Simplified canonical formula

Work in independent split coordinates of K=F_(q^3), with column vectors a=(a_i) and t=(t_i). Let M be the matrix of the F_q-bilinear form from the preceding note, in these coordinates, with common one-dimensional radical T on left and right, rank two, symmetric part S_M and skew part K_M. On the quotient,

    det S_M=3 K_M(e1,e2)^2 !=0.

Let u be the split coefficient vector of the affine linear term, nonzero on T, and put

    v(a)=M a,  V(a)=a^T M a,
    U(a,t)=t^T(Ma+u),
    P=2M-M^T.

The quadratic V is nonsplit on the two-dimensional quotient since -3 is nonsquare. It vanishes on rational a precisely on T.

The canonical polynomial vector g=(g_i) in the preceding construction can be written

    g(a)= V(a) P a
         +3u V(a)+3(M-M^T)a (u^T a)
         +3u (u^T a).                         (1)

All diagonal corrections d_i in that construction are identically zero. Indeed the compatibility tensor of the quadratic strain 3(Ma)(Ma)^T vanishes: in a basis adapted to the common radical, the strain depends only on the two quotient coordinates and has zero row and column along the radical. The sole quotient compatibility entry is zero by det S_M=3 K_M(e1,e2)^2. Compatibility is a tensor identity, so also vanishes in split coordinates. The constant and linear strain parts have no second derivatives. Thus the r_i in the preceding proof vanish in every basis, and the canonical radial integration uses d_i=0.

For clarity, the formula (1) follows directly from that integration. For homogeneous degree-two strain S2=3v v^T, its skew primitive is

    K2_ij=(3/2)[(M_ij-M_ji)V+v_i(M^T a)_j-v_j(M^T a)_i].

Hence (S2+K2)a/3=V(2M-M^T)a. For degree-one strain S1=3(uv^T+vu^T), the skew primitive is

    K1_ij=3[u_i(M^T a)_j-u_j(M^T a)_i+(M_ij-M_ji)(u^T a)],

giving (S1+K1)a/2=3u V+3(M-M^T)a(u^T a). The constant strain gives 3u(u^T a). These computations also give an immediate exact check of (1). All expressions are Frobenius-covariant.

Define F_a as the symmetric matrix in split coordinates with zero diagonal and entry g_k(a)/2 in positions i,j for i!=j and k the remaining index. Then

    Tr(J(t) F_a(J(t))) = N(t) sum_i t_i g_i(a).

The preceding note's proof yields the line increments N(t)(3U^2 c+3UV c^2+V^2 c^3). Hence all q^3 low graphs R_a(x,w)=(ax+F_a(w),rho(aw)) have pairwise nonsingular differences. Their canonical offsets agree with the exact checker already committed.

As a particularly simple choice one can take split M with entries in F_q,

    M=[[-1,1,0],[0,-1,1],[1,0,-1]],    u=(1,1,1)^T.

Then T=F_q*1 in K, V=(Tr(a)^2-3Tr(a^2))/2, and the cubic part of g is V times the cyclic linear vector (-a0+2a1-a2,-a1+2a2-a0,-a2+2a0-a1). The determinant identity holds because the symmetric and skew parts have pairwise 2x2 determinant ratio 3, and u is nonzero on T since p>3. This supplies a basis-free, particularly short construction in all the same fields.

## 2. Leading determinant of any hypothetical extra graph

Write the low graph maps in block form

    R_a=[L_a F_a; 0 J_a],

where L_a:X->K is multiplication by a and J_a:K->Z is quotient multiplication by a. Let an extra graph have blocks [U0 T0; B0 W0]. If B0 is singular, choose nonzero x in its kernel. The evaluations L_a x exhaust K, so for some a the difference graph map kills (x,0). Thus compatibility requires B0 invertible.

Let f(a)=det([U0 T0; B0 W0]-R_a). It must have no rational zero. The top homogeneous part of F_a has zero diagonal and off-diagonal entry V(a) ell_k(a)/2, with ell=P a. On the two-dimensional quotient by T, P=S_M+3K_M has determinant det S_M+9 K_M(e1,e2)^2=12 K_M(e1,e2)^2!=0 (p>3). Hence P has rank two and common radical T. Its three split component forms ell_0,ell_1,ell_2 are nonzero and conjugate. No two are proportional, because cyclic conjugation would then make all proportional, contradicting rank two. They are defined over F_(q^3) and their projective linear-factor orbit has size three.

The top degree-nine part of f is, up to a nonzero constant,

    f9=V(a)^3 ell_0(a) ell_1(a) ell_2(a).       (2)

To see this directly, choosing all three cubic entries in the determinant forces the remaining two bottom rows into the left constant block B0, giving det(B0) det(F3) up to sign. With two cubic entries, at most two other entries can have positive degree (only one remaining right column for a bottom row and one top row left), giving degree <=8; with one cubic entry degree <=7. Thus no other degree-nine term occurs. The determinant of the zero-diagonal symmetric 3x3 matrix is twice the product of its off-diagonal entries, proving (2).

Choose rational coordinates (b1,b2,s) on the label space with s along T. Both V and ell depend only on b1,b2. Over the algebraic closure, V splits into two distinct linear forms v0,v1, interchanged by Frobenius (nonsplit binary form). The ell_i form a distinct length-three orbit, disjoint from the v orbit: a proportionality would identify projective Frobenius orbits of different lengths. Hence the leading factor multiplicities are exactly three for each v_i and one for each ell_i.

On the other hand, (1) shows F_(a+s t0) is affine in s for any generator t0 of T: V and P a are invariant, (M-M^T)t0=0, and only u^T a changes affinely. The other graph blocks are linear in a. Therefore R_(b+s t0) is affine in s, and its coefficient of s is invertible for every rational b, since it is the difference of two distinct core graphs. It follows that

    deg_s f = 5.                               (3)

The upper bound follows from the size of the determinant; the leading coefficient is the determinant of the slope matrix, nonzero at every rational b.

## 3. Factor-orbit contradiction

Assume q>=Q(9). The Cafure--Matera estimate cited in the preceding notes gives a rational zero for every nonconstant absolutely irreducible polynomial over F_q of degree <=9 in three variables. Since f is zero-free, all its absolute irreducible factors occur in Frobenius orbits of length m>=2 (with possible repeated factors). Frobenius permutes their highest homogeneous parts up to scalar. Each such highest form divides (2) over the algebraic closure.

Consider an orbit containing an absolute factor whose highest form contains an ell_i. Since the three ell_i have multiplicity one, the orbit length is at most three. Length two is impossible: Frobenius squared acts transitively on the three ell slopes, so a highest form fixed by Frobenius squared containing one would contain all three, and its conjugate would repeat them. Hence the orbit has length three, each factor containing exactly one distinct ell_i, multiplicity one. Frobenius cubed interchanges v0,v1, so the highest form of each factor contains the same exponent j of both. The total exponent of either v contributed by this orbit is 3j<=3, so j=0 or 1.

* If j=1, this orbit accounts for all degree-nine leading factors, hence for all nonconstant factors of f. Its three conjugate factors have equal degree in the rational coordinate s, so deg_s f is divisible by three, contrary to (3).
* If j=0, the three factors have total degree one each, highest forms ell_i independent of s. Thus they have s-degree zero. The remaining factors have highest forms involving only v0,v1, each still with total multiplicity three. Any orbit of odd length m>=3 must contain equal positive exponents j of v0,v1 in each highest form (Frobenius^m swaps them). Necessarily m=3 and j=1, accounting for all remaining degree six; its s-degree contribution is divisible by three. Otherwise all remaining orbit lengths are even, giving even total s-degree. Neither possibility gives degree five.

This contradiction proves that no compatible graph exists.

## 4. Frontier

The construction is a genuine infinite family of partial-star cores, and the maximality theorem excludes its entire canonical symmetric parameter family for sufficiently large q, rather than only one numerical example. The exact q=5 and q=11 trace checks in the preceding note certify partial cores but do not test maximality. For q<272949, the factor-orbit argument does not assert noncompletion; sharper finite-field estimates or exact reduced searches could settle individual cases. Arbitrary label-dependent skew parts of F_a are invisible to the trace-line condition and can change the determinant leading form, so they are not covered by this theorem. Nor are other symmetric invisible quadratic additions or nonmonomial twists. No unrestricted mu value or complete original-problem count is claimed.
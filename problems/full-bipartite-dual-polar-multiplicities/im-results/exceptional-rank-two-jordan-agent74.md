# Complete exceptional rank-two Jordan types by determinant and trilinear convolution
Agent 74, 2026-12-06. Continuation of rank-two-jordan-agent74.md. Rank two extends below the original P7.13 range. Together these two notes determine the entire defining-characteristic Jordan type of the full bipartite graph in all five classical families at rank two, with no restriction on the field. Analytic author-level companion; no claimed verified original or novelty determination.

## The remaining formulas

For rank D=2, let q=p^f. For elliptic orthogonal type,
    rank A² = 1+[(2p³+p)/3]^f.
For odd-ambient Hermitian type q=r², r=p^e,
    rank A² = 1+[p(27p⁴+25p²+8)/60]^e.
The characteristic-two specializations recover 1+6^f and 1+18^e. With a=rank A from the preceding rank-two note and N=(1+E)(1+Eq), b=rank A² above, the entire block multiplicity list is
    m_1=N-2a+b, m_2=a-2b+2, m_3=b-3, m_4=0, m_5=1.
This includes the formerly missing odd-characteristic elliptic and odd-ambient Hermitian families.

## 1. Common layer correction

Order even layers as the base and the top. The modular valley formula established earlier gives the A² block [[0,1^T],[1,J+K]], where J=11^T and K is the top-top correction below. The layer-one block is all ones of rank one. Suppose K has rank R, 1 belongs to image K, and every solution Kx=c*1 has sum x=0. Then the kernel of the even block consists of pairs (t,x) with sum x=0, Kx=-t*1; it has dimension dim ker K+1 and the even block has rank R. Hence rank A²=R+1.

Both correction kernels below are negatives of translation polynomials in independent finite-field chart variables. All monomial exponents are reduced, in a basis whose evaluation on the corresponding finite Cartesian product is invertible. Translation preserves the highest homogeneous component in the formal independent variables. The constant 1 belongs to the translation span: choose the translation coefficient indexed by a nonzero monomial of the full homogeneous degree. It is a nonzero constant and belongs to the span by invertible evaluation in translation parameters. Every linear combination of translates yielding a constant has coefficient sum zero by comparing their highest homogeneous component. These conclusions also hold if a chart variable not used by the kernel produces repeated rows and columns: repeat evaluations preserve rank and the same sum-of-coefficients argument applies. Thus the rank correction lemma applies to both kernels.

## 2. Elliptic orthogonal determinant kernel

Top chart variables include an arbitrary map C:F_q² -> F_q² to the two-dimensional anisotropic part and a free off-diagonal form parameter. Line restriction data are exactly C restricted to the line, since the norm forces the line's quadratic form value. The number of common lower lines of two top forms is the number of lines in ker(C-C'). Modulo p it is 1 if the difference has rank zero or one (q+1 or 1 lines), and 0 if rank two. Therefore K=-det(C-C')^(q-1).

The coefficient rank of det(X-Y)^(q-1) equals the evaluation rank because each exponent is <=q-1. Writing q-1=(p-1)(1+p+...+p^(f-1)) gives a Kronecker product of the prime coefficient matrix, up to permutations by unique digit expansions; no individual prime-factor exponent exceeds p-1. Hence R=R_p^f, where R_p is the coefficient rank for q=p.

For p odd, the determinant of a two-by-two matrix is a nondegenerate quadratic Q in four variables; over the algebraic closure it is equivalent to a sum of squares. Put h=p-1. The Laplacian gives Delta Q^h=2h(2h+2)Q^(h-1)=0. The coefficient matrix splits into complementary homogeneous degrees k,2h-k. For k<=h the Taylor factorials are invertible, so its rank equals the dimension of k-th derivative span. It is at most dim homogeneous degree k minus degree k-2, namely (k+1)^2, because multiples of Delta annihilate Q^h. For an isotropic direction v, repeated directional derivatives give a nonzero scalar times Q^(h-k)(v dot X)^k. The isotropic projective quadric is the Segre surface, parametrized (s_i t_j) for i,j=1,2 after an invertible linear change. The span of these k-th powers has dimension (k+1)^2: all pairs of binary weights 0,...,k in s and t occur, with independent coefficient vectors by disjoint monomial support and nonzero multinomial coefficients (k<p). Infinite-field evaluation extracts all coefficients; multiplication by Q^(h-k) is injective. This attains the upper bound. Complementary degrees have equal ranks by transposition; even when high-degree Taylor factorials are not invertible the coefficient transposition is valid. For p=2 the determinant polynomial itself has homogeneous coefficient ranks 1,4,1 directly. Thus in every characteristic
    R_p = 2 sum_{k=1}^{p-1} k²+p²=(2p³+p)/3.
Apply section 1.

## 3. Odd-ambient Hermitian trilinear kernel

As in the preceding rank-two note, correct the partial form by adding kappa C C* with trace kappa=1, then scale to a Hermitian matrix H. This is a restriction-compatible bijection of independent top data C in F_q² and H Hermitian. For a common lower line, both C-C' and H-H' must restrict equally to it (the latter evaluated quadratically). If C=C', the number of isotropic lines of H-H' is 1 modulo p in all three ranks: q+1 for zero, 1 for rank one, r+1 for rank two. If C differs, its kernel is a unique line, represented by u=(-b,a) when C-C'=(a,b). The line is common exactly when (H-H')(u,u)=0. Therefore
    K = -[(H-H')(u,u)]^(r-1),
where u comes from the C difference; at zero C difference this polynomial vanishes automatically.

Write the two diagonal H entries as independent variables over F_r and the off-diagonal pair as Z,Z^r over F_q. Likewise the two coordinates u and their conjugates v are a pair of conjugate variable tuples over F_q. Formally the polynomial is P=Σ h_ij u_i v_j in eight independent variables (signs and linear coordinate changes in C do not affect rank). In P^(r-1), every exponent in each variable is <=r-1. Reduced monomials evaluate independently: for each conjugate pair, exponents a,b<r combine into a+rb<q; independent F_r variables have exponents <r. Translation by a field point acts formally by translating each variable by that point or its conjugate, with the same reduced bounds on both sides. Thus the coefficient rank equals the kernel evaluation rank. Frobenius digits of r-1 give a tensor product of e prime coefficient matrices, because every factor exponent is <=p-1 in each of the eight independent variables. It remains to compute the coefficient rank T_p of P^(p-1).

## 4. Exact prime trilinear rank: each deficit block has rank one

Put m=p-1. A monomial in P^m is specified by a nonnegative 2-by-2 integer count matrix N of total m: H exponents N, u exponents row(N), v exponents col(N). Its coefficient is m!/prod N_ij!, nonzero. The translation coefficient matrix (signs of translation removable by diagonal scaling) splits into complementary multidegrees (a,b,c) and (m-a,m-b,m-c), 0<=a,b,c<=m, in the H,u,v variables. A left index consists of H counts A of total a and u,v vectors B,C of totals b,c; a right index consists of H counts D of total m-a and vectors B',C' of totals m-b,m-c. Define the deficits alpha=B-row(A), beta=C-col(A). The entry is nonzero precisely when the right deficits are -alpha,-beta. This partitions the matrix into separate deficit blocks, with zero elsewhere. For a matching pair the entry is
    m!/(prod A_ij! prod D_ij!) *
    prod row_i(A+D)!/(B_i! B'_i!) *
    prod col_j(A+D)!/(C_j! C'_j!).
All factorial arguments are <=m. By Wilson's theorem s!(m-s)!=(-1)^(s+1) mod p for 0<=s<=m (also true for p=2). The products of the two row-total factorials and the two column-total factorials therefore give (-1)^(row_1(A+D)+col_1(A+D)), separable in A,D. All remaining factors also separate into nonzero row and column factors, times the nonzero constant m!. Every nonempty matched deficit block consequently has rank exactly one.

Count feasible deficits. The first coordinate x of alpha has total constraint alpha_1+alpha_2=b-a. For a nonnegative A of total a to admit B>=0 we need its first row total s in [0,a] with 0<=s+x<=b. This is feasible iff -a<=x<=b. For D of total m-a and B' with opposite deficit, feasibility is b-m<=x<=m-a. The intersection therefore has
    L(a,b)=min(a,m-b)+min(b,m-a)+1
          =1+min(a+b,2m-a-b)
integer values. Similarly beta has L(a,c) values. These choices are independent: any two specified row and column margins of equal nonnegative integer total admit a nonnegative two-by-two matrix (choose upper-left between max(0,row1+col1-total) and min(row1,col1)). This applies separately to A and D. Thus multidegree rank is exactly L(a,b)L(a,c). Sum:
    T_p = sum_{a=0}^m [sum_{b=0}^m L(a,b)]²
        = sum_{a=0}^m [p(p+1)/2+a(m-a)]²
        = p(27p⁴+25p²+8)/60.
The last equality follows from the elementary sums of a(m-a) and its square, m(m+1)(m-1)/6 and (m^5-m)/30. This is an integer for all prime p by the original sum. Therefore R=T_p^e, and section 1 proves the Hermitian formula.

## 5. Diagnostics and scope

exceptional_ranktwo74.py checks the explicit trilinear coefficient block ranks for p=2,3,5 (18,121,1459), literal elliptic A² for q=2,4,3 (7,37,20), literal odd Hermitian q=4 (19), and a 1600-vertex sampled top restriction for q=9 whose correction rank reaches 121, the proved upper bound. The diagnostics passed. These checks complement the analytic proof, no additional Lean claim. The combined rank-two results now determine all blocks in all fields. Higher-rank lower powers and odd-characteristic higher-rank second-block multiplicities remain open in these notes.

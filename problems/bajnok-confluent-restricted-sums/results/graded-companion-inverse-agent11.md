# A graded-companion criterion for inverse restricted sumsets

Agent 11, 2026-12-15. **New proof method; independent review pending.** It supplies the uniform three-summand theorem in [the companion manuscript](triple-inverse-all-sizes-agent11.md).

## 1. Weighted projection at equality

Suppose A is an m-element subset of an abelian group G, 2<=h<=m-2, d=h(m-h), and |S|=d+1<p(G), where S=Sigma_h(A) and p(G) is the smallest nonzero element order or infinity. Let pi:G->F_q be an additive homomorphism, q a prime greater than d+1, and let m_b count the elements of A projecting to b. Let n_s count the elements of S projecting to s. Define the monic polynomials
g(X)=prod_b (X-b)^m_b and f(X)=prod_s (X-s)^n_s.
Their degrees are m and d+1.

For any admissible profile (r_b), 0<=r_b<=m_b, sum r_b=h, sum r_b b=s, restricted sums selected within the translated fibers give
n_s >= 1 + sum_b r_b(m_b-r_b).
Indeed the direct theorem (Du–Pan, arXiv:2403.03549, Theorem 1.1) and Kneser's sumset bound apply in ker(pi); all the relevant sumsets inject by translation into S, so no p(G)-truncation can occur. The finitely generated infinite-group version of the direct bound follows by finite reduction as in Agent131's [alternative proof](bajnok-conj12-agent131.md).

Let M be multiplication by X on F_q[X]/(g), with basis e_i=X^i, 0<=i<m. For an endomorphism U of this vector space, D_h(U) is its additive compound on W=exterior^h V: apply U in each slot and add. Then
f(D_h(M))=0.                                                     (1)

Here are details valid even with repeated roots. Map wedge basis to alternants det(X_a^{i_b}) in the tensor quotient by g(X_a). This map is injective because the alternants have disjoint monomial supports, and D_h(M) corresponds to multiplication by T=sum X_a. In every local CRT factor at a tuple of roots, translate X_a=b_a+Y_a and truncate Y_a^{m_{b_a}}. An alternating polynomial times f(T) vanishes there: if a node b has r_b>m_b entries there cannot be distinct exponents in its alternating block. Otherwise the product of the within-block Vandermonde factors has degree sum binom(r_b,2), and f(T) vanishes to order at least n_s at that tuple. Every surviving monomial of the product with the full Vandermonde therefore has degree >= n_s+sum binom(r_b,2) > sum [r_b(m_b-1)-binom(r_b,2)], the maximum possible degree with distinct exponents in every block. Every alternant is divisible by the full Vandermonde in the polynomial ring, so f(T) kills all alternants. This proves (1).

## 2. Graded coefficients of an annihilator

The following works over a field K of characteristic zero or prime q>d+1. Assume m and h satisfy h,k=m-h>=3 and 2m-1<=d+1. Translate the roots of g to have mean zero, which is allowed since m is a unit. In the monomial basis, write
M=J+sum_{j=2}^m c_j R_j,
where J e_i=e_{i+1} (J e_{m-1}=0), and R_j sends only e_{m-1} to e_{m-j}. Thus g=X^m-sum c_j X^{m-j}. Let L=D_h(J). Grade W by rank sum(i_a)-h(h-1)/2, which ranges from 0 to d. L raises rank by one, and D_h(R_j) lowers rank by j-1. Let f=Z^{d+1}+sum_{j=1}^{d+1} f_j Z^{d+1-j} annihilate D_h(M).

For j>=2 define the two homogeneous operators
P_j=sum_{i=0}^d L^{d-i} D_h(R_j) L^i,   Q_j=L^{d+1-j}.
Each has degree d+1-j. Since L^d is nonzero (see the string proof below), the rank-raise d component first forces f_1=0. For every j>=2 the rank-raise d+1-j component of the annihilator is
c_j P_j+f_j Q_j+an expression involving only c_2,...,c_{j-1},f_2,...,f_{j-1}=0.
This follows by counting each occurrence of R_i as a loss of i from maximal rank-raise. For j=2, Q_2 is nonzero, so f_2 is uniquely determined by c_2. If P_j and Q_j are linearly independent for 3<=j<=m, all coefficients of g are uniquely determined by c_2, by comparison of two annihilator identities degree by degree.

There is always an AP model with that c_2 over an algebraic closure: take the centered roots (2i-(m-1))t for i=0,...,m-1, where c_2=m(m^2-1)t^2/6. The scalar is nonzero since the characteristic exceeds m+1. If t!=0 its roots are distinct and the additive compound has d+1 distinct eigenvalues, the AP restricted-sum indices; their product polynomial annihilates it. If t=0, its multiplication matrix is J and L^{d+1}=0. Consequently independence at all j>=3 forces g to be the polynomial of a centered AP (including the repeated constant model). If g splits over K and t!=0, differences of its roots imply t in K.

## 3. Primitive criterion for independence

Write r=j-1. If 2<=r<=d/2 and
D_h(J^r) v_0 NOT IN L W_{r-1},                                  (2)
where v_0=e_0 wedge ... wedge e_{h-1} has rank zero, then P_j,Q_j are linearly independent.

Proof. On V define F e_i=i(m-i)e_{i-1}, with F e_0=0. Use the same letter F for its additive compound on W. The commutator [F,L] is multiplication by d-2s on rank s. In characteristic q>d+1 these operators split W into strings with primitive vector w of rank t killed by F, and string basis L^i w, 0<=i<=d-2t. Indeed
F L^i w=i(d-2t-i+1)L^{i-1}w.
No nonzero primitive vector exists above rank d/2: for such a vector, every raising step until it exits the grading has nonzero coefficient in this identity, a contradiction. For t<=d/2 the identity gives nonzero independent vectors until i=d-2t, then L^{d-2t+1}w is primitive above the midpoint and hence zero. Construct the strings by induction on rank t<=d/2: F maps the rank-t vectors of previously constructed strings isomorphically to rank t-1, so split off ker F at rank t. These strings are independent in all ranks (apply powers of F to a hypothetical relation, starting with the string of smallest lowest rank). They span the lower half, and hence the upper half by the symmetry of the wedge-basis ranks, since every string is symmetric about d/2. In particular v_0 generates the unique string of length d+1.

For one-particle matrices of degree -r, the image of ad J from degree -r-1 is the hyperplane of matrices whose entries on that diagonal sum to zero. This follows by writing the entries of the commutator as successive differences, with zero boundary entries. The diagonal sum of R_j is 1, whereas that of F^r is
(r!)^2 sum_{i=r}^{m-1} binom(i,r)binom(m+r-1-i,r)
=(r!)^2 binom(m+r,2r+1),
nonzero since m+r<=2m-1<=d+1. Therefore R_j=lambda F^r+[J,X] for some X and nonzero lambda. Since D_h is a Lie algebra representation and
sum_{i=0}^d L^{d-i}[L,D_h(X)]L^i=L^{d+1}D_h(X)-D_h(X)L^{d+1}=0,
P_j is lambda times the corresponding sum with D_h(F^r) in place of D_h(R_j).

Let E be the sum of all strings with lowest rank r, and project onto E along the string decomposition. This projection commutes with L,F. By (2), D_h(J^r)v_0 has nonzero E-component. Put U=D_h(F^r). The relation
(ad L)^{2r}U=(-1)^r(2r)!D_h(J^r)
follows on the single-particle space by conjugating F by exp(tJ): exp(t ad J)F=F-t[F,J]-t^2 J, so the coefficient of t^{2r} in the r-th power is (-1)^r J^r. Then apply D_h. The displayed factor is a unit because 2r<=d. Thus the E-component of U on the string generated by v_0 cannot be zero.

U commutes with F and has degree -r. Its E-component applied to L^i v_0 is zero for i<2r and is L^{i-2r}w_i for i>=2r, with w_i primitive of rank r. Using commutation with F and the string identity gives
(i-2r)(d-i+1)w_i=i(d-i+1)w_{i-1},
hence w_i=binom(i,2r)w_{2r}, with w_{2r} nonzero by the preceding commutator identity. Consequently the E-component of P_j v_0 is
lambda sum_{i=2r}^d binom(i,2r) L^{d-2r}w_{2r}
=lambda binom(d+1,2r+1)L^{d-2r}w_{2r},
which is nonzero in the stated characteristic. Q_j v_0 lies in the longest string and has zero E-component. Q_j itself is nonzero. This proves independence.

## 4. Symmetric-polynomial form of the primitive criterion

Identify W with alternants in K[X_1,...,X_h]/(X_a^m), as above with g=X^m. Multiplication by the symmetric power sum p_1=sum X_a represents L, and D_h(J^r)v_0 corresponds to p_r times the Vandermonde V. Symmetric homogeneous polynomials modulo the kernel of multiplication by V give the wedge ranks. The kernel in degree r is spanned by the Schur polynomials s_lambda with lambda_1>k=m-h: the alternant V s_lambda has exponents lambda_i+h-i, so vanishes in the truncated tensor space precisely when the largest exponent is >=m. This uses the alternant definition of the Schur basis and does not require characteristic zero.

Thus (2) holds whenever p_r is nonzero in the symmetric-polynomial quotient by p_1 and these out-of-rectangle Schur polynomials. For r<=k there are no out-of-rectangle terms, so for h>=3 and r>=2, (2) always holds: set e_1=0 and use a monomial e_2^a e_3^b with 2a+3b=r. Its coefficient in p_r is, up to sign, r(a+b-1)!/(a!b!), nonzero since q>r. The coefficients follow by expanding log(1/E(-t)) or Newton identities.

For r>k, one may use the complete symmetric polynomials H_j (generating function 1/E(-t)): the out-of-rectangle Schur ideal is generated by H_{k+1},...,H_{k+h}. For the three-variable application only degrees k+1 and k+2 occur, where the kernel statement follows directly from the two possible out-of-rectangle partitions, without needing the full ideal presentation.

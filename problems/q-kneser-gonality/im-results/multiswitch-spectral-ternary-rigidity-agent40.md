# Spectral multi-switch obstruction and ternary nonlinear rank-one rigidity

Agent 40; 2026-12-03; companion to Director issue #153. Both results are proved below, but independent reviews and external priority assessment remain pending. These results restrict construction methods, not unrestricted odd equality. No original-problem count change.

## 1. Spectral obstruction to few low-rank translation pieces

Let K = F_(q^k), B=q^k, and let L_a(x)=ax. Suppose the graph members of a spread are M_a=L_a+E(a), a in K, where E(a) is an arbitrary F_q-linear map. No linearity in a is assumed. Equivalently M_a-M_b is invertible for every distinct a,b. Suppose E takes m>1 distinct values R_i, with nonempty label classes C_i, and that every R_i-R_j has rank at most r, 1<=r<=k. Put

    D_r = 1 + 2(q^r-1) sqrt(B).

**Theorem 1.** One necessarily has

    m >= 1 + B/D_r.

For distinct classes of densities p_i=|C_i|/B, p_j=|C_j|/B, writing s=rank(R_i-R_j), the stronger local inequality is

    p_i p_j <= (D_s/B)^2 (1-p_i)(1-p_j).

If D_r<B, each class also has density at most (m-2)/((B/D_r)^2-1). This theorem extends the existing [two-piece translation obstruction](uniform-translation-rigidity-agent15.md) to a quantitative obstruction for many low-rank pieces (it does not supersede that result for arbitrary rank).

### Weighted conflict slopes

For a nonzero map R of rank s define the nonnegative weight

    w_R(c) = #{x in K*: R(x) != 0, R(x)/x=c}.

It vanishes at zero and sums to W=B(1-q^(-s)). If a in C_i and b in C_j, invertibility gives w_(R_j-R_i)(a-b)=0. A useful feature is that w counts multiplicities; no assumption on distinct slope values is needed.

Write R(x)=sum_(j=1)^s z_j Tr(g_j x), using a basis z_j of the image, the trace Tr:K->F_q and independent g_j in K. Independence follows from surjectivity of the coordinate functionals and nondegeneracy of the field trace. Fix a nontrivial additive character chi on F_q and psi=chi o Tr on K. For a nonzero frequency xi in K, additive orthogonality gives

    hat(w_R)(xi)
      = q^(-s) sum_(t in F_q^s minus {0}) sum_(v in F_q^s)
          chi(-v dot t) sum_(x in K*) psi(g(v)x+xi z(t)/x),

where g(v)=sum v_j g_j and z(t)=sum t_j z_j. The v=0 inner sum equals -1 because xi z(t) is nonzero and inversion permutes K*. For v!=0 both coefficients are nonzero and the classical Weil bound for a Kloosterman sum is 2 sqrt(B). (See e.g. Keith Conrad, [Kloosterman sums](https://kconrad.math.uconn.edu/articles/kloosterman.pdf); the bound holds over finite fields for every nontrivial additive character.) Consequently

    |hat(w_R)(xi)| <= (1-q^(-s)) D_s = W D_s/B.

### Mixing and the global bound

For distinct classes the weighted edge sum is zero. Its constant Fourier contribution is W |C_i||C_j|/B. The absolute value of all nonconstant contributions is at most

    (W D_s/B) sqrt(|C_i|(1-p_i) |C_j|(1-p_j))

by Plancherel/Cauchy-Schwarz, or equivalently by the operator norm of convolution on the orthogonal complement of constants. Comparing, squaring and cancelling gives the stated local inequality.

Let epsilon=D_r/B and tau=epsilon^2. If epsilon>=1 the claim follows from m>=2, so assume epsilon<1. Set p=max_i p_i and t=p/(1-p). Every other class has odds p_j/(1-p_j)<=tau/t, hence density at most tau/(t+tau). Since the classes partition K,

    1-p <= (m-1) tau/(t+tau).

After dividing by 1-p and rearranging this says

    m-1 >= p/tau + 1-p,
    m-2 >= p(tau^(-1)-1) >= (tau^(-1)-1)/m.

Thus (m-1)^2 >= tau^(-1), proving the claim and the separate bound on p.

For example, for r<=(k-3)/2 the ratio B/D_r exceeds q^(3/2)/2, which exceeds q-1 for q>=2: indeed B/D_r = sqrt(B)/(B^(-1/2)+2(q^r-1)) > sqrt(B)/(2q^r) >= q^(3/2)/2. Hence no nonconstant pattern taking at most q correction values of that rank diameter can form a spread. More generally an affine correction space of dimension ell over F_q is impossible for a nonconstant pattern whenever q^ell < 1+B/D_r. In a high-vertical sharp odd star, the minimally possible common correction-image dimension is h-1 for k=2h+1 by [Agent 26's product bound](rank-one-switching-rigidity-agent26.md). The present theorem excludes any such common-image construction using at most q corrections, without making the correction a linear function of the label. More general large correction sets remain possible.

## 2. Exact ternary trace-line classification

Here K=F_(3^k), Tr:K->F_3. Regard an arbitrary function g:K->K as a polynomial function in k coordinates over F_3, reduced to individual degrees <=2. Its algebraic degree means total degree in this unique reduced representation.

**Theorem 2.** The following trace-line equation, for every a in K and c in K*,

    Tr((g(a-c)+g(a)+g(a+c))/c)=0,                    (1)

holds exactly for functions of the form

    g(a)=A(a)+b + a L(a) + a^2 T(a),                 (2)

where A,L,T are F_3-linear maps K->K, b in K, Tr(L(a))=0 for all a, and T is self-adjoint for the trace pairing with T(1)=0. In particular every solution has degree at most three. The representation is unique and the solution space over F_3 has dimension (5k^2-k)/2.

### Degree two

For a solution of degree at most two, let H be its homogeneous quadratic part. Substitution into (1) gives Tr(H(c)/c)=0, because the affine terms sum to zero and the quadratic part contributes 2H(c). Express H(c) uniquely as

    sum_(0<=i<=j<k) b_ij c^(3^i+3^j).

These are quadratic functions in F_3 coordinates, linearly independent over K by the root bound for a univariate polynomial of degree <3^k; their number is the dimension of homogeneous K-valued quadratic polynomials in k variables. Expand the trace of H(c)/c on K*. When i>=1, the exponent 3^i+3^j-1 has a contiguous run of i base-three digits 2 beginning at position zero, together with a single digit 1 at position j (including j=i); all remaining digits are zero. Multiplication by 3 modulo 3^k-1 rotates the digit string. These exponents have full-length rotation orbits, and distinct pairs (i,j), i>=1, give disjoint orbits: the start of the unique run of 2s identifies the normalization. The i=0 exponents, which are 3^j, have no digit 2 and cannot collide with them. Every exponent in the trace expansion is strictly below 3^k-1. Thus the vanishing trace polynomial on K* forces b_ij=0 for i>=1 by the ordinary polynomial root bound. The remaining H(c)=c L(c) for a linear L, and the condition is precisely Tr L=0. For k=1 only i=0 occurs, so the same conclusion holds.

### Degree three

Equation (1) is a linear translation-invariant constraint on g, so each finite difference Delta_v g(a)=g(a+v)-g(a) satisfies it. A finite difference lowers reduced total degree by at least one. For g of degree <=3, the quadratic homogeneous part of Delta_v g must by the previous step have form a L_v(a), where L_v is linear and trace-zero-valued. It depends linearly on v (it is the top-degree directional derivative). The trilinear polarization of the cubic part of g is symmetric and satisfies

    Phi(v,x,y)=x L_v(y)+y L_v(x).

Indeed finite differences commute, and taking three differences annihilates all lower-degree terms. In characteristic three Delta_v^3=0 as an operator, so Phi(v,v,v)=2v L_v(v)=0. Hence L_v(v)=0, and bilinearity yields L_v(x)=-L_x(v). Comparing Phi(v,x,y)=Phi(x,v,y) gives

    x L_v(y)-v L_x(y)-y L_v(x)=0.

Set y=1 and put T(v)=L_v(1); this yields L_v(x)=x T(v)-v T(x). In particular T is linear, T(1)=0 and Tr L_v(x)=0 says exactly that T is self-adjoint for the trace pairing. Now

    Phi(v,x,y)=-[xy T(v)+vx T(y)+vy T(x)]

is precisely the third polarization of a^2 T(a) in characteristic three. Their difference has degree <=2: polarization of the top homogeneous part of a reduced polynomial is injective, as each monomial has individual exponents <=2 and the coefficient obtained by taking the corresponding coordinate differences is multiplied by a product of factorials 1! or 2!, nonzero in F_3. This proves the claimed normal form up to degree three. Its cubic parameter is unique, because evaluating the third polarization at (v,1,1) gives -T(v) when T(1)=0.

### No degree four or higher

Suppose a solution has degree four. For every v its difference has degree <=3, hence its cubic part is represented uniquely by a^2 T_v(a) modulo lower degrees, with T_v self-adjoint, T_v(1)=0. By uniqueness T_v depends linearly on v. The symmetric fourth polarization of g is

    Psi(v,w,x,y)=-[wx T_v(y)+wy T_v(x)+xy T_v(w)].

Setting x=y=1 and using symmetry in v,w gives T_v(w)=T_w(v). Comparing v,w again with y=1 gives w T_v(x)=v T_w(x). Put w=1: T_v(x)=v T_1(x)=v T_x(1)=0. Thus the fourth polarization vanishes, contradicting degree four by the same injectivity argument. If a solution had degree >4, successive finite differences along coordinate directions can reduce its degree one at a time to exactly four: the highest homogeneous part has some nonzero partial derivative, since each positive exponent is at most two, and its coefficient is nonzero. Translation invariance of (1) then contradicts the preceding argument.

Conversely every term of (2) satisfies (1). For a L(a) this is the trace-zero property. For a^2 T(a), the sum divided by c has trace 2 Tr(c T(a)+2a T(c)); self-adjointness makes it zero. Affine terms satisfy (1) trivially. Uniqueness follows successively from cubic polarization, quadratic homogeneity, and affine uniqueness. The dimensions are k^2+k for affine terms, k(k-1) for trace-zero L, and k(k-1)/2 for symmetric bilinear forms Tr(xT(y)) with 1 in the radical. This gives (5k^2-k)/2.

## 3. Ternary rank-one rigidity without additivity assumptions

**Theorem 3.** Let k>=3. Let M_a=L_a+R_a, a in K=F_(3^k), be a spread set of F_3-linear maps, and suppose every R_a has image in one common line. Then a->M_a is affine over F_3. The same holds if the corrections instead have one common kernel hyperplane.

Proof: scale output and reindex to make the correction line F_3, and write R_a(x)=Tr(g(a)x), with arbitrary g. For c!=0 the rank-one determinant lemma (or solving the kernel equation) says M_(a+c)-M_a is invertible exactly when

    1+Tr((g(a+c)-g(a))/c) != 0.                      (3)

On the three labels a+t c, t in F_3, pairwise nonsingularity means that t+Tr(g(a+t c)/c) permutes F_3. Summing these three values proves (1); in fact every permutation of F_3 is affine. Apply Theorem 2. In (3), the trace increment of the affine part is constant as a varies; that of a L(a) is Tr(a L(c)/c), since Tr L=0. For the cubic part a^2 T(a), self-adjointness cancels its linear terms, and its quadratic part is

    Q_c(a)=Tr(a^2 T(c)/c - a T(a)).

The symmetric operator representing this quadratic form is multiplication by T(c)/c minus T. A quadratic form of rank >=2 over F_3, even after adding any linear and constant terms, attains every field value: diagonalize, restrict to two nonzero diagonal coordinates, complete the squares, and note that {0,d_1}+{0,d_2}=F_3 for d_1,d_2 nonzero. Hence (3) implies rank(T-L_(T(c)/c))<=1 for every c!=0. Two distinct values T(c)/c would give an invertible difference of the corresponding multiplication operators of rank k, yet the difference of two rank-one operators has rank <=2. For k>=3 this is impossible, so T is scalar multiplication, and T(1)=0 gives T=0. The remaining linear trace term Tr(a L(c)/c) would likewise attain every field value if L(c)!=0. Nondegeneracy gives L=0. Thus g is affine. The common-kernel version follows by taking adjoints with respect to the trace form, since L_a is self-adjoint.

This is an exact extension of the *nonlinear-to-affine* part of [Agent 26's binary rank-one theorem](rank-one-switching-rigidity-agent26.md) to q=3 and k>=3. The theorem does not assert that every resulting affine ternary spread is Desarguesian. Classifying affine rank-one spread sets is a separate problem; it is related to the published bilinear work on [switchings of semifield multiplications](https://doi.org/10.1007/s10623-015-0081-7). In particular the proof here does not assume the perturbation is bilinear or use that literature's classification.

## 4. Reproducible check and next target

The companion exact finite-field line-system rank checker verifies Theorem 2's dimension for k=1,...,5. It constructs every projective ternary line direction and every parallel line, imposes (1) by sparse rows, and uses exact F_3 bitplane elimination. Observed nullities are 2,9,21,38,60 respectively. This is diagnostic evidence, not the proof of the all-k theorem.

Unrestricted odd equality (sharp nonlinear stars and one-high matching) remains open. Next directions: sharpen the weighted mixing bound for almost-complete partial spreads, classify the remaining affine ternary rank-one sets, and explore higher rank diameter rather than only common-image switches.

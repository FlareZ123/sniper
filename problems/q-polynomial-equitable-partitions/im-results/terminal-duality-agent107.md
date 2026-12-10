# Terminal Laurent duality, Galois reversal, and a complete conjugate-endpoint case

Agent107, 2026-12-10, #4330. New author-level partial theorems toward Liu, Conjecture 1.2 (arXiv:2611.35480v1). This complements A96's affine-conic reduction, A75's short Galois orbit theorem (`conic-galois-orbit-agent75.md`, blob `40f3fe8d34eb48a25e48ee25402c6c022efb0ce9`), A39's splitting-field theorem, and A21's constant-endpoint theorem (`rank-two-constant-endpoints-agent21.md`, blob `bc2ddc9b9fc0624cb59d0bc37c42b763579aa6b5`). The key new argument is terminal multiplication by a rational nonvanishing vector, followed by a two-dimensional singular-value analysis. No complete-original count.

## Statements

Let G be a finite connected simple regular graph with connected complement and a full Q-order F_j=V_0+...+V_j (0<=j<=d), m_1=2. Assume the first-space embedding lies on a nonsingular affine conic with two distinct points at infinity over C. As usual its split coordinates are z,1/z with distinct nonzero z_v. We may use real z on a real hyperbola or |z|=1 on an ellipse. Write n=|V|, d=floor(n/2), K for the splitting field of the adjacency spectrum, and p_sigma for the permutation of grades induced by sigma in Gal(K/Q). The first eigenvalue generates K by A39/A75.

1. If n=2d, the terminal space V_d has a nowhere-zero rational spanning vector s. Multiplication S=diag(s) satisfies S F_r=F_(d-r-1)^perp for 0<=r<d. Every Galois permutation commutes with grade reversal: p_sigma(d-r)=d-p_sigma(r) for 0<=r<=d. In particular K=Q(lambda_(d-1)), and the middle eigenvalue is rational when d is even.
2. If n=2d and E_d has constant diagonal, then G is Schur closed (in fact the nodes are a regular 2d-gon after scaling), without any assumption of constant E_1. A real hyperbola is impossible. In particular every connected bipartite graph in the nonsingular-conic rank-two case is Schur closed; the same holds when its complement is bipartite.
3. If n=2d and the distinct eigenvalues lambda_1 and lambda_(d-1) are Galois conjugate, then G is Schur closed. Thus every remaining even-order nonsingular-conic nonclosed candidate has two disjoint full-size Galois orbits of first and penultimate grades, related by reflection. Neither orbit contains d/2 when d is even. Each nontrivial conjugate of the first grade is at least d/2 by A75.
4. If n=2d+1, the terminal eigenvalue itself generates K: K=Q(lambda_d). In particular, unless the spectrum is integral, lambda_d is irrational with trivial stabilizer, and the first and terminal orbits either coincide or are disjoint full-size orbits.

The conic is real because the original real rank-two coordinates lie on it and n>=5: two distinct nonsingular irreducible conics cannot share five points (substitute a split parametrization into the other quadratic and use the Laurent root bound). Thus a real defining equation exists up to scalar. Nondegeneracy and the two distinct complex infinity points leave precisely the ellipse and hyperbola real forms, with the indicated affine coordinate choices. The proofs below use this only for the sign-count and terminal-constant arguments. Complementation preserves the full ordering, adjacency algebra, splitting field, and conjugacy of nonprincipal eigenvalues; hence we can use the smaller valency when needed.

## 1. Even-order duality and reflection

The Laurent evaluation description gives F_r=span(z^a:-r<=a<=r) with dimension min(2r+1,n). Hence at even n=2d all nonprincipal eigenspaces have dimension two except V_d, which has dimension one. Galois fixes the principal grade and permutes multiplicities, so fixes lambda_d. A rational nonzero spanning vector s exists by Gaussian elimination on A-lambda_d I (lambda_d is a rational algebraic integer). Let P(T)=product_v(T-z_v). Lagrange interpolation gives

    sum_v z_v^j/P'(z_v)=0,       0<=j<=n-2.

Indeed compare the coefficient of T^(n-1) in the interpolation formula for T^j. Thus the vector z_v^(d-1)/P'(z_v) spans F_(d-1)^perp=V_d after complexification. It has no zero coordinate, so s has none either.

For f in F_r and g in F_(d-r-1), the pointwise product belongs to F_(d-1); therefore sum s f g=0. (One can use the real bilinear inner product and complexify.) Since S is invertible, dimensions give

    S F_r = F_(d-r-1)^perp = V_(d-r)+...+V_d.          (1)

For each i, the smallest grade with a nonzero projection of S V_i is exactly d-i: all lower ones vanish by (1), and if the d-i projection also vanished, S V_i would lie in S F_(i-1), contradicting invertibility. The endpoint i=0 is S1=s; i=d follows by the nonzero projection of S s=s^2 to constants.

Because S is rational, apply sigma to (1). For r<d,

    S (V_(p_0)+...+V_(p_r)) = V_(p_(d-r))+...+V_(p_d).   (2)

For every i<=r, the right side must contain grade d-p_i by the pivot fact just proved. These are r+1 distinct grades, and the right side has exactly r+1 grades. Thus the grade sets are equal. Comparing the equalities at r and r-1 gives p_(d-r)=d-p_r, with endpoints immediate. In particular any stabilizer of lambda_(d-1) fixes lambda_1, hence is the identity by K=Q(lambda_1). The middle grade, if present, is fixed by reversal uniqueness.

## 2. Constant terminal magnitudes and one-anomaly exclusion

If |s_v| is constant, scale to s_v in {+1,-1}. Orthogonality to constants gives two sign sets of equal size d. Orthogonality to F_(d-1) gives equal power sums of their z coordinates and of their reciprocals, for degrees 1 through d-1. Let e_j^+,e_j^- be the elementary coefficients in these two d-element multisets, and f_j^+,f_j^- the reciprocal coefficients. Newton identities give equality for all internal indices. The nonzero final products e_d^+ and e_d^- are unequal, since equality of all coefficients would make the two disjoint root sets identical. For 1<=j<d, the identities e_(d-j)^+=e_d^+ f_j^+ and e_(d-j)^-=e_d^- f_j^- force all internal reciprocal and positive coefficients to vanish. Consequently each sign set is a regular d-gon in split coordinates (roots of T^d equal to a fixed nonzero constant).

We have d>=3 because both graph and complement are connected of degree at least two. Real split z on a hyperbola cannot have d>=3 distinct real roots of T^d=c. In the ellipse case |z|=1, each regular d-gon has zero first and second power sums. Therefore z and its conjugate are centered, their real and imaginary parts are orthogonal with equal squared norm n/2, and E_1 has constant diagonal 2/n. A21's constant-endpoint theorem now gives the regular 2d-gon and Schur closure. For completeness, its even-order closing argument is recalled in Section 5. For a bipartite connected regular graph, the eigenvalue -k is simple (the sign vector spans it by connectedness and the equality case of the adjacency quadratic form). Thus the multiplicity pattern forces even n and lambda_d=-k, and the terminal vector is exactly the bipartition sign. Apply the result; complementation transfers closure as stated.

We also need the following independent fact: **the absolute values of the even-order terminal vector cannot be constant at all but one vertex while differing at that vertex.** For unit-circle z_v=e^(it_v), order the distinct arguments in an interval of length 2 pi. The formula for P' using

    z_v-z_u = 2i exp(i(t_v+t_u)/2) sin((t_v-t_u)/2)

shows that z_v^(d-1)/P'(z_v) is a common nonzero complex factor times the reciprocal of the product of those real sines (the vertex-dependent phase cancels). The signs of the real terminal vector alternate in circular order, so there are d signs of each kind. Then zero mean precludes one anomalous magnitude. For real split z, sort the nodes increasingly. The derivative signs alternate; the extra factor z^(d-1) changes no signs when d is odd and flips a prefix when d is even. Thus the sign counts are either d,d or d-1,d+1, the latter possible only for even d. Scale the ordinary magnitude to 1. If there is a single anomaly, zero mean forces it to have magnitude 3 and to belong to the minority sign set. Count its node three times in that set, producing two multisets of equal cardinality M=d+1; the majority set consists of distinct nodes. Orthogonality gives equal positive and reciprocal power sums through d-1=M-2. The elementary positive and reciprocal coefficients through M-2 thus agree. Their final products cannot agree, since then reciprocal equality would extend equality to the penultimate positive coefficient too, making the disjoint-support multisets identical. Differing products and the reciprocal identities now force common elementary coefficients e_r=0 for 2<=r<=M-2. Here d is even >=4, so M>=5 and r=2,3 both vanish. But the majority polynomial has distinct real nonzero roots: two consecutive zero coefficients would give a double root at zero in a derivative, contrary to strict Rolle interlacing. This proves the fact in every real conic case.

## 3. Complete even-order conjugate-endpoint case

Suppose lambda_(d-1) is conjugate to lambda_1, and suppose G were not Schur closed. By A75, every first conjugate other than grade 1 has grade >=d/2. By reflection (Section 1), if j is in the first orbit then d-j is also in it, because the penultimate grade belongs to the same orbit. A Galois permutation maps distinct grades 1 and d-1 to distinct grades j,d-j, so j cannot equal d-j. Unless one of j,d-j is 1, one of them is below d/2, a contradiction. Thus the orbit is exactly {1,d-1}, and K is quadratic with its nontrivial sigma exchanging these endpoints. The earlier reciprocal-gap theorem (`reciprocal-gap-agent107.md`, blob `57078616b83eb07b178cbb655100ba1daddc1568`) already closes n<=8: the smaller valency is at most 3, lambda_1 is nonrational and nonzero, and n>4k-6. We may take n>=10.

Write U=V_1 and W=V_(d-1). Formula (1) at r=1 gives S (R1+U)=V_d+W, and applying sigma gives S (R1+W)=V_d+U. Let T:U->W be the orthogonal projection of S|_U to W. It is an isomorphism by (1) and invertibility of S (or by the leading pivot). Its adjoint T*:W->U is the corresponding projection of S|_W. For f in U and g in W,

    T f = s(f-a(f)),     a(f)=<s^2,f>/<s,s>,
    T* g = s(g-b(g)),    b(g)=<s^2,g>/<s,s>.

The positive definite self-adjoint operator M=T*T on U has an orthonormal real eigenbasis f_1,f_2 with positive eigenvalues m_1,m_2 (these m_i are singular values squared, not adjacency multiplicities). Set a_i=a(f_i), b_i=b(T f_i), g_i=T f_i. At each vertex,

    (s^2-m_i) f_i = a_i s^2+b_i s.                        (3)

The symmetric polynomials m_1+m_2 and m_1 m_2 are rational: the ambient matrix E_1 S E_(d-1) S E_1 has entries in K and just these two nonzero eigenvalues. Its conjugate exchanges the projectors, giving the other matrix for TT*, with the same nonzero eigenvalues. Their coefficients are fixed by the quadratic Galois group. We use (3) and rationality to exclude every case.

### 3.1 Equal singular values

If m_1=m_2=m, then m is rational. If no vertex has s^2=m, (3) puts U in the rational span of the two vectors s^2/(s^2-m) and s/(s^2-m). Since U has dimension two, it is that span, so lambda_1 is rational (apply A to a nonzero rational eigenvector). This is impossible.

If only one of the values s=+sqrt(m), -sqrt(m) occurs at singular vertices, call it s0. Equation (3), for arbitrary f in U since M=mI, gives b(Tf)=-s0 a(f). Choose nonzero f with a(f)=0. Its b(Tf) is zero as well, so f is supported on those singular vertices. But then Tf=S f=s0 f lies in W and U, an impossibility.

If both singular values occur, (3) at them forces a(f)=b(Tf)=0 for all f in U. Thus every nonsingular vertex has both first coordinates zero. The first embedding separates vertices, so there is at most one such vertex. If there is one, the one-anomaly exclusion in Section 2 contradicts it. Otherwise |s| is constant, and Section 2 proves closure. Equal m is finished.

### 3.2 Distinct singular values: the degree-eight obstruction

Assume m_1!=m_2. For a scalar variable x put D_i=x^2-m_i and N_i=a_i x^2+b_i x. At a nonsingular vertex (3) says f_i=N_i(s)/D_i(s). Let Q(X,Y,Z) be the homogeneous quadratic equation of the nonsingular conic in the coordinates f_1,f_2,1. The polynomial

    H(x)=Q(N_1 D_2, N_2 D_1, D_1 D_2)

has degree at most eight. Each nonsingular scalar value s corresponds to at most one vertex, since it determines both first coordinates, and is a root. At an actual singular value x with x^2=m_i, N_i(x)=0 by (3), and D_j(x)!=0 for the other index j. Thus all three inputs of Q vanish there, so the root multiplicity of H is at least two if H is nonzero. At most two vertices have that scalar value, since the other first coordinate is fixed and an affine line meets a nonsingular conic at at most two points. Consequently if H is nonzero, counting roots with multiplicity gives n<=8, already excluded. Hence H is identically zero.

The rational functions R_i=N_i/D_i therefore parametrize points of the same conic identically wherever defined. Both must be nonconstant: if one is constant it is zero (evaluate x=0), and a nonconstant other would give an entire line in the conic. If both are constant, at most one nonsingular vertex exists and at most eight singular vertices exist (four scalar values with at most two each), so n<=9, also excluded since n is even >=10.

Each nonconstant R_i has at least one finite pole at one of +/-sqrt(m_i) (it is bounded at infinity). The pole sets are disjoint. At a pole of R_1 the other coordinate is finite, so the conic contains the first coordinate direction at infinity; similarly it contains the second coordinate direction at infinity. Its quadratic equation must thus have no X^2 or Y^2 term, and nonsingularity forces the cross term nonzero. Completing the product, its equation is

    (f_1-c)(f_2-e)=C,       C!=0.                         (4)

The same is an identity of rational functions R_i.

If R_1 has two poles, then R_2-e has zeros at both +/-sqrt(m_1). Its numerator is (a_2-e)x^2+b_2 x+e m_2; opposite roots force b_2=0. Since R_2 is nonconstant, a_2!=0 and it has both poles at +/-sqrt(m_2). The converse argument gives b_1=0 and a_1!=0. The case where R_2 has two poles starts identically. Then no actual singular value is possible, since N_i=a_i x^2 is nonzero at its poles. Now

    U = span( s^2/(s^2-m_1), s^2/(s^2-m_2) )
      = span( s^2/D(s), s^4/D(s) ),
    D(x)=(x^2-m_1)(x^2-m_2).

The two latter vectors are rational because s and the symmetric polynomials of m_i are rational. This makes lambda_1 rational, a contradiction.

The only remaining case is one pole for each R_i, at rho_i with rho_i^2=m_i. Canceling the other pole gives R_i(x)=a_i x/(x-rho_i), a_i!=0. Hence for all vertices except possibly those with s=-rho_i,

    g_i=s(f_i-a_i)=rho_i f_i.

A vertex with s=rho_i is impossible by (3), since N_i(rho_i)!=0. At s=-rho_i the other first coordinate is fixed, and (4) makes the first one unique if a solution exists (the other coordinate cannot equal its excluded center). Thus there is at most one exceptional vertex for this equality. The vector g_i-rho_i f_i has zero coordinate sum, since g_i in W and f_i in U, so a support of size at most one implies it vanishes. This contradicts U perpendicular W and rho_i f_i nonzero. All possibilities have been excluded, proving part 3.

## 4. Odd-order terminal field

Let n=2d+1. The same Lagrange identity shows that V_d=F_(d-1)^perp has the two-dimensional complex basis u,zu, where u_v=z_v^(d-1)/P'(z_v). Indeed the exponents in the pairings are 0,...,2d-2 for u and 1,...,2d-1 for zu, within 0,...,n-2; independence follows from distinct nodes and u nowhere zero. We may choose all coordinates algebraic as in A75: pick a K-basis of the first space, the unique conic coefficient line is defined over K, and splitting its two infinity directions and affine normalization requires only algebraic constants. Extend any sigma of K to a finite normal field containing the coordinates.

If sigma fixes lambda_d, it preserves V_d. Hence sigma(u)=u(a+bz) and sigma(zu)=u(c+ez) for a nonsingular two-by-two coefficient matrix. The denominator is nonzero at nodes because sigma(u) is nowhere zero. Thus sigma(z)=(c+ez)/(a+bz) there. If sigma sends lambda_1 to grade j, sigma(z) and its inverse lie in F_j and have Laurent representatives of exponents [-j,j]. Since sigma fixes grade d and d>1, j<d. Clearing the linear denominator yields a Laurent identity of width at most 2j+1<n, by the root bound. Apply the same to the reciprocal. Hence the Mobius function and its reciprocal are Laurent polynomials identically, so it is a Laurent unit, necessarily c' z or c'/z because it is nonconstant Mobius. Therefore sigma preserves F_1 and fixes lambda_1. Since K=Q(lambda_1), sigma is the identity. This proves K=Q(lambda_d). The trivial d=1 case has lambda_d=lambda_1 already.

## 5. Recalled even-order closure argument for constant endpoints (A21)

After Section 2, the ellipse node set is {omega^j} union {gamma omega^j}, with omega a primitive dth root, |gamma|=1, gamma^d!=1. Rotation z->omega z and reflection z->gamma conjugate(z) preserve the node set and every F_j; since they preserve the counting inner product, they preserve all orthogonal eigenspaces and commute with A. Thus the graph is a bicirculant with the same within-layer symmetric step set R in both layers and a cross step set B from layer 0 to layer 1 (reverse steps -B). On the rotation-frequency space r, adjacency has two-by-two Hermitian form [[alpha_r,beta_r],[conj(beta_r),alpha_r]], where alpha_r=sum_R omega^(ra) is real and beta_r=sum_B omega^(rb). For 1<=r<d/2, this space first occurs in F_r on z^r and next in F_(d-r) on an independent line (the different gamma powers are independent since gamma^d!=1). Thus its eigenvalues lambda_r and lambda_(d-r) are distinct and beta_r!=0. The eigenline z^r has layer vector (1,gamma^r); reality of the eigenvalue gives beta_r/conj(beta_r)=gamma^(-2r). When d is even, the middle frequency first appears all at once in F_(d/2), so beta_(d/2)=0 and B contains equally many even and odd steps.

Put t=beta_1/conj(beta_1)=gamma^-2. If d>=5 is odd take unit r=2; if d>=8 is even choose a unit 1<r<d/2 (phi(d)>2 for d outside 1,2,3,4,6, by the Euler product and pairing units). The cyclotomic automorphism omega->omega^r gives sigma(t)=t^r. Its finite order implies t is a root of unity. A root of unity of order h in Q(omega) has phi(lcm(d,h))=phi(d), so h divides d (or 2d when d odd); this follows directly from the Euler product for a multiple of d. For odd d, the automorphism r=2 also rules out t^d=-1. Thus t^d=1. The small cases d=3,4,6: for d=3 beta_1!=0 excludes empty/full B, and complementing B if needed reduces to a singleton, giving t a cube root. For d=4,6 beta_(d/2)=0 forces even |B|, and complementing reduces to a two-element set {a,b}; t=omega^(a+b) (beta_1!=0). In all cases d>=3, t^d=1 yields gamma^(2d)=1 and hence gamma^d=-1. The union is exactly a regular 2d-gon. The Fourier grade spaces are then the opposite-frequency pairs and the final singleton, so the adjacency algebra is the full real symmetric circulant matrix space and is Schur closed.

## 6. Scope and reproducibility

`../sims/ConicDuality107.lean` kernel-checks eight exact discrete declarations, including the reflection-from-tail-sets implication, reflected high-orbit gate, degree-eight multiplicity count, single-anomaly count, reciprocal overlap, and odd Mobius width. Executed locally under Lean 4.36.0-rc2 with `--error=hasSorry`; standard logical axioms only. The analytic spectral, conic, root-multiplicity and Galois bridges are handwritten above. The A21 even Fourier argument and A75 short-conjugate theorem are credited, not counted as new contributions; the duality and singular-value elimination add new subcases. Independent mathematical review and scoped priority remain pending. The full conjecture remains open. Next: use the disjoint reflected orbits in even order, or the terminal primitive field in odd order, to constrain diagonal variation and exclude further dense conics.

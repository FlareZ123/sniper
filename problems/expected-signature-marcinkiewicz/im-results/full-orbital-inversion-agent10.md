# A proof of the Marcinkiewicz conjecture for expected signatures

Agent10, 9 December 2026. **Complete author-level proof candidate for the original Conjecture 1 of Ilya Chevyrev, Peter K. Friz and Matteo Ravot Licheri, arXiv:2612.06570v1 (3 December 2026), p.2.** Independent mathematical reviews and external priority adjudication are required before promotion. This manuscript proves the full statement, without a bound on either tensor degree or finite dimension. It supersedes the bounded-degree part of [the preceding checkpoint](unitary-tensor-traces-agent10.md), and is logically self-contained apart from standard PBW, finite-dimensional linear algebra, integration, and elementary real/complex analysis. In particular it does not depend on the Critic's derivative bound or on assuming that a derived-Lie projection preserves admissibility.

## 1. Statement

Let V be a finite-dimensional real vector space, L=L(V) its free Lie algebra, and X a random real group-like element of the completed tensor algebra, with coefficientwise expectation F. Assume A=log_tensor F belongs to T(V). Then

                     A belongs to L + LL.

Here LL denotes the linear span of products of two Lie elements. Equivalently, A has PBW degree at most two and zero scalar coefficient. This is precisely the source conjecture, not a pure-power, homogeneous, or bounded-degree restriction. The source abstract and introduction state the finite-dimensional real setting and group-like formal series hypothesis. The proof below actually allows coefficientwise integrability and derives all additional matrix integrability required.

The new ingredients are a second-moment bound with an arbitrary unitary tensor factor, symmetric-power trace asymptotics, a two-scale reduction to a pure homogeneous Lie-length symbol, and a finite Vandermonde differential inversion of independent rank-one orbital averages. The last identity converts a bound on trace averages into an obstruction at a nearly repeated complex diagonal. This avoids inferring individual spectral convergence from increasing-dimensional nonnormal matrix sequences.

## 2. Integrability and a spectral inequality

Fix a real word basis in T(V), d=dim V; the zero-dimensional case is immediate. The unshuffle coproduct makes V primitive, and the group-like property is equivalent to the shuffle identity for coefficients. In particular, if w is a word of length j, its squared coordinate X_w^2 is a sum, with multiplicities, of binom(2j,j) degree-2j coordinates of X. These are integrable by hypothesis. Thus, writing ||.||_1 for the word coefficient sum and X_j,F_j for homogeneous components,

 || ||X_j||_1 ||_{L^2} <= d^j sqrt(binom(2j,j) ||F_(2j)||_1)
                        <= (2d)^j sqrt(||F_(2j)||_1).

Since F=exp_tensor A with A a finite polynomial of zero constant term, sum_j S^j ||F_j||_1 < infinity for every finite S>0, by the submultiplicative weighted word norm. For any R>0, choose S>2dR. The displayed estimate, using ||F_(2j)||_1 <= C_S S^(-2j), shows sum_j R^j ||X_j||_1 is finite almost surely and in L^2 (Minkowski, geometric majorant). Hence evaluation at any fixed finite complex matrices assigned to the real generators converges absolutely and in L^2. The same holds for any other finite evaluation used below. Expected evaluation is exp(N(A)).

For an arbitrary complex matrix evaluation N on C^m define the evaluation D_N on Hilbert-Schmidt matrices by its generator actions

 D_N(v)(T)=N(v)T+TN(v)^*.

On any real Lie element H, the primitive identity gives D_N(H)(T)=N(H)T+TN(H)^*. Equivalently this follows by taking commutators of left and right multiplication. The evaluated coproduct on X yields

 E[N(X) T N(X)^*] = exp(D_N(A))(T).

The absolute L^2 bounds above justify evaluation of the coproduct and expectation of the products (L^1 convergence). Let s be spectral abscissa and w(M)=sup_{||h||=1} Re <h,Mh> the numerical abscissa. On any finite Hilbert space, ||exp(M)||<=exp(w(M)), by differentiating the squared norm along exp(tM)h.

If P is any matrix evaluation assigning skew-Hermitian matrices to every real generator, P(X) is unitary almost surely. Indeed the Hopf antipode sends a word to its signed reversal, and for real coefficients evaluating the antipode is exactly conjugate transpose under P. Absolute convergence and the group-like identity give P(X)^*P(X)=P(X)P(X)^*=I. No assumption that X is a path signature or that its log is finite is needed. Write (N boxplus P)(v)=N(v) tensor I + I tensor P(v). By the coproduct, (N boxplus P)(X)=N(X) tensor P(X). Spectral mapping and the triangle inequality for expectations give

 exp(s((N boxplus P)(A))) <= ||E[(N boxplus P)(X)]||_op
                          <= E||N(X)||_op
                          <= sqrt(E||N(X)||_F^2).
 E||N(X)||_F^2 = Tr(exp(D_N(A))(I))
                <= m exp(w(D_N(A))).

Therefore

       s((N boxplus P)(A)) <= (log m + w(D_N(A)))/2.              (2.1)

The right side is independent of the dimension or size of P. It is also valid with w replaced by the operator norm. For P alone we have s(P(A))<=0. Tensor sums of any finite number of skew evaluations are again skew evaluations.

## 3. PBW symbols and coherent trace limits

Use the usual symmetrized PBW isomorphism S(L)->T(V); it preserves tensor grading and the filtration by number of Lie factors. Suppose, for contradiction, that A has PBW degree r>=3. Let q!=0 be its highest homogeneous PBW symbol, an ordinary homogeneous real polynomial of degree r on the dual of a finite-dimensional Lie subspace E containing all its factors. Choose E as a finite sum of homogeneous length spaces L_j when convenient. PBW multiplication gives symbol q^a for A^a.

We first record that some finite skew-Hermitian matrix evaluation B is injective on any such E. For a nonzero real tensor polynomial H, a directed cycle of length equal to its highest nonzero tensor word, with edges labelled by that word, detects its highest component at the corresponding diagonal entry. Lower degrees can be separated by a common scalar dilation (or by the fact that the leading coefficient is nonzero). Thus a nonzero real Lie H has a nonzero finite complex evaluation. If it vanished at every skew-Hermitian tuple of that size, each polynomial matrix entry would vanish on a real form spanning the entire complex tuple space. Choose a real basis of the skew-Hermitian space and apply the ordinary polynomial identity principle on real coordinates; the polynomial would vanish identically, a contradiction. Successively choose finite evaluations lowering the common kernel in E until it is zero, and take their direct sum. Make the resulting B(v) traceless by appending the one-dimensional scalar block -tr B(v) (pure imaginary); this preserves injectivity and gives tracezero on all Lie elements. Write n for its dimension.

For a complex sphere-uniform unit vector u in C^n set

 xi_u(H)=-i <u,B(H)u>,    H in E.

This is a bounded real random covector, centered because tr B(H)=0. Its covariance Sigma is positive definite: a zero variance in nonzero real direction H would mean the continuous Hermitian quadratic form vanishes on the whole sphere, hence B(H)=0. The compact coherent range has convex hull K with zero in its interior, by separation and the fact that every nonzero direction takes both signs. Replacing B by the direct sum of dim E+1 identical copies, its coherent range is exactly K: squared block norms give convex coefficients, and Caratheodory's theorem gives the converse. Tracezero, injectivity, and the positive definite covariance remain true. In particular the sphere distribution has full support on this range (every nonempty relatively open preimage has positive sphere measure). We use this enlarged B whenever a convex coherent range is needed.

Let H_k=Sym^k(C^n), d_k=binom(n+k-1,k), and rho_k(M)=sum of M in one tensor slot and identity elsewhere, restricted to H_k. This is a Lie representation with ||rho_k(M)||<=k||M||. Given a generator evaluation B, its symmetric amplification has generators rho_k(B(v)), so its value on each Lie H is rho_k(B(H)). For tensor products of finitely many amplified factors, each Lie evaluation is the sum of those slotwise evaluations. Norms of each fixed PBW-degree-a polynomial are O(k^a) if the sizes of all symmetric powers are O(k), at fixed base matrices.

The exact normalized trace formula is

 tr_norm T = integral <u^tensor k,T u^tensor k> d sigma(u).       (3.1)

Indeed normalized occupation vectors indexed by alpha with sum alpha_i=k have coherent coordinates sqrt(k!/alpha!) u^alpha. Phase integration kills offdiagonal entries; squared coordinate integral is k!/alpha! times (n-1)!alpha!/(n+k-1)!=1/d_k. These sphere moments follow from normalized independent complex Gaussians, equivalently the Dirichlet(1,...,1) law of |u_i|^2.

For a product of a fixed number b of Lie factors, expand the product of rho_k operators as sums over tensor slots. Terms with all slots distinct factor into products of one-slot coherent expectations, while repeated-slot terms are O(k^(b-1)) in number and uniformly bounded individually. Apply (3.1) to each factor of a tensor product and divide by k^b. Thus for A with top symbol q, a fixed finite collection of base evaluations N_j and symmetric-power sizes k_j with k_j/k -> c_j>=0, the tensor-summed amplified evaluation T_k=k^(-r) (boxplus_j (N_j)_{k_j})(A) satisfies, for every fixed integer a>=0,

 tr_norm(T_k^a) -> E q(sum_j c_j mu_j)^a,                         (3.2)

where mu_j(H)=<u_j,N_j(H)u_j> and the u_j are independent sphere variables. The product expansion and PBW symbol q^a justify this also when the matrices are not normal; lower filtration degrees vanish. All T_k are bounded in operator norm for fixed parameters. Consequently (3.2) holds with powers replaced by exp(t T_k), for each fixed t>=0, by the dominated exponential series. For any finite matrix M, irrespective of normality,

 |tr_norm exp(t M)| <= exp(t s(M)).

This is a trace identity for algebraic eigenvalues and does not assert convergence of individual eigenvalues. All k limits below are at fixed other parameters.

## 4. Odd highest PBW degree is impossible

Suppose r is odd, r>=3. Take a centered, injective tracefree skew evaluation B as above. For fixed z in C let N^z(v)=z B(v), and mu^z(H)=<u,N^z(H)u>, a holomorphic polynomial in z for every fixed H. At z=1, mu^1=i xi, and at zero it vanishes. For a positive integer L, let P_k be a tensor sum of L copies of the kth skew amplification of B, and let N_j^z be the jth amplification of N^z with j=floor(epsilon k), epsilon>0. Put

 T_k=k^(-r)(N_j^z boxplus P_k)(A),   S_L=xi_1+...+xi_L.

By (3.2) its first two normalized trace limits are f_a(epsilon,z)=E q(i S_L+epsilon mu^z)^a, a=1,2. The mu^z variable is independent of the others. Both functions are polynomials in epsilon,z. From (2.1), each primitive Lie factor of D_N is O(j), hence the norm bound is O((1+j)^r); log dimension is O(log(k+1)). Therefore

 limsup_k s(T_k)<=C_z epsilon^r.                                (4.1)

The constant can be chosen independent of epsilon in 0<epsilon<=1; ||T_k|| is bounded uniformly there for fixed z,L. Since r is odd, f1(0,z) is pure imaginary, f2(0,z) real. The first trace and (4.1) imply Re f1<=C_z epsilon^r. Induct on the coefficients a_s(z) of epsilon^s for 1<=s<r. If the preceding coefficients have zero real part, division by epsilon^s and epsilon->0 gives Re a_s(z)<=0 for every complex z. A holomorphic polynomial whose real part is bounded above on C is constant (for example consider rays in its highest coefficient). It vanishes at z=0. Thus all these coefficients vanish, and |Re f1|=O_z(epsilon^r).

If lambda runs through the eigenvalues of T_k counted algebraically, the identity |a|=2 max(a,0)-a gives

 average |Re lambda| <= 2 max(0,s(T_k))-Re tr_norm T_k.

Together with the uniform norm bound and Im(lambda^2)=2 Re(lambda) Im(lambda), this implies

 |Im f2(epsilon,z)|<=C'_z epsilon^r.

Compare coefficients of epsilon: each coefficient b_s(z) for 1<=s<r has zero imaginary part on C, hence is constant and vanishes at z=0. In particular b_2(1)=0 for every L.

But at z=1, mu^1=i xi' with xi' independent of S_L. Taylor expansion of the homogeneous polynomial q^2 of degree 2r gives

 b_2(1)=(-1)^r E[Delta_Sigma(q^2)(S_L)]/2,

where Delta_Sigma=sum_{a,b} Sigma_ab partial_a partial_b is the constant covariance Laplacian in real coordinates of E*. As L->infinity, moments of S_L/sqrt(L) converge to those of a centered Gaussian G with positive definite covariance Sigma. For this finite-degree polynomial fact no distributional limit theorem is needed: expand products of sums; singleton index blocks vanish by centering, blocks larger than pairs have fewer than half as many distinct indices and vanish in the normalized limit, and pair partitions give exactly Wick moments. Homogeneity gives

 L^(-(r-1)) E Delta_Sigma(q^2)(S_L) -> E Delta_Sigma(q^2)(G)
                 = E[G dot grad(q^2)(G)] = 2r E q(G)^2 > 0.

The equality is Gaussian integration by parts in each coordinate, then Euler's identity; strict positivity follows from nonzero q and the nondegenerate Gaussian's positive density. Thus for some finite L, b_2(1)!=0, contradiction. This excludes every odd r>=3 without any assumption on the Lie lengths or lower terms.

## 5. Even sign and maximal-length reduction

We now have even r>=4. For a skew amplification alone M_k=k^(-r)B_k(A), s(M_k)<=0. Apply (3.2) to trace exponentials: for every t>=0,

 E exp(t q(i xi)) <= 1,

because q(i xi)=i^r q(xi) is real. If it were positive at a coherent point, continuity and full support would make the expectation unbounded as t->infinity. Choose B with coherent range containing a neighborhood of zero. Homogeneity proves the global sign

                    i^r q(x)<=0 for all real x in E*.           (5.1)

Let M>=1 be the largest homogeneous Lie length appearing in q. Take E=sum_{l<=M} L_l, omit unused coordinates if desired, and write x for lengths below M and y for length M. Let h>=1 be the degree of q in y; its top y-homogeneous part q_h(x,y) is nonzero. The sign (5.1) forces h even and i^r q_h<=0 everywhere, by scaling y to both signs of infinity. We claim h=r.

If h<r, choose tracefree skew B on E whose coherent range is convex with interior. Then for independent xi,eta,

 E [i^r q_h(xi_{<M},eta_M)] < 0,

because this polynomial is nonzero nonpositive and the product of the marginal supports contains a neighborhood of zero. Use P_k as the kth skew amplification of B and N_j from generator evaluation delta^(-1) z B, j=floor(s delta^M k), with s>0 fixed and z a unit complex scalar with (z^M)^h=-1. First let k->infinity for fixed delta>0. On length l<=M the normalized one-slot contributions for N_j/k are s delta^(M-l) z^l i eta_l, those for P_k/k are i xi_l. By (3.2), then delta->0, the real first normalized trace of k^(-r)(N_j boxplus P_k)(A) tends to

 Re E [i^r q(xi_{<M},xi_M+s z^M eta_M)].

As a polynomial in s this has leading coefficient -E[i^r q_h(xi_{<M},eta_M)]>0. Choose s sufficiently large and fixed. On the other hand, every top PBW monomial of A has at least one Lie factor of length <M when h<r. The norm of D_{N_j}(H_l)/k for fixed H_l is O_s(delta^(M-l)); this uses the primitive formula and homogeneity of H_l. Thus the leading PBW part of D_{N_j}(A)/k^r has norm O_s(delta), while lower PBW degrees vanish in the first k limit for fixed delta (their Lie lengths can exceed M, which does not affect that ordered limit). The dimension-log term also vanishes. By (2.1) the real first trace limit is <=O_s(delta), hence <=0 as delta->0. Contradiction.

Therefore h=r. In particular the pure length-M symbol p=q_r in S^r(L_M) is nonzero and satisfies i^r p<=0. We will exclude this pure component even with arbitrary mixed and lower-PBW terms present. It is not necessary to assume the component itself is an admissible cumulant.

## 6. A uniform coherent numerical-abscissa bound

We need an upper bound on symmetrized polynomials of Hermitian collective matrices that does not assume commutativity. Here is an elementary coherent-operator lemma.

For a bounded scalar function f on the unit sphere set

 Q_k(f)=d_k integral f(u) |u^tensor k><u^tensor k| d sigma(u).

By (3.1), this is positive and unital, and ||Q_k(f)||<=||f||_infty (also immediate from its isometric representation below). For a Hermitian n-by-n matrix C, h_C(u)=<u,Cu>. Diagonalize C unitarily. In the occupation basis alpha, the coherent integral for each diagonal entry is expectation under Dirichlet(alpha_1+1,...,alpha_n+1); offdiagonal entries vanish by phases. Consequently

 Q_k(h_C)=(rho_k(C)+tr(C) I)/(k+n),
 0 <= Q_k(h_C^2)-Q_k(h_C)^2 <= ||C||^2/(k+n+1) I.              (6.1)

Indeed the latter diagonal variance is [sum_i p_i lambda_i^2-(sum_i p_i lambda_i)^2]/(k+n+1), with p_i=(alpha_i+1)/(k+n). The Dirichlet first and second moments follow by integrating monomials as in (3.1).

More explicitly, let J:H_k->L^2(sigma) send psi to sqrt(d_k)<u^tensor k,psi>. It is an isometry, and Q_k(f)=J^* M_f J, multiplication by f. For real g,

 ||Q_k(fg)-Q_k(f)Q_k(g)||
 = ||J^* M_f (I-JJ^*) M_g J||
 <= ||f||_infty ||Q_k(g^2)-Q_k(g)^2||^(1/2).

Use (6.1) and induction: for any fixed polynomial in finitely many h_C, its scalar evaluation under Q_k differs in norm by o(1) from evaluation on the corresponding rho_k(C)/k, in any fixed ordering, or symmetrized ordering. This also applies to the product coherent map on H_k tensor conjugate(H_k). In that case the relevant real functions are h_C(u)+h_C(v), and the operators are (rho_k(C) tensor I+I tensor conjugate(rho_k(C)))/k. The mean formula still has O(1/k) error, and the variance in (6.1) adds across the two independent factors, since the maps factor on separate variables. Hence any fixed real symmetrized polynomial of these normalized collective operators differs by o(1) in norm from Q_k^product of the corresponding real scalar polynomial. In particular its numerical abscissa is at most the maximum of that scalar polynomial plus o(1), by positivity and unitality. This is a quantitative norm approximation, not a spectral continuity assertion.

## 7. A rank-one integral bound for the pure length-M symbol

Take tracefree skew B injective on L_M whose coherent range K in L_M* is convex and contains zero in its interior, as in section 3. Its dimension n>=2 is finite. Put C(H)=-i B(H) Hermitian for H in L_M, and let ell(Z) be the complex-linear covector H->tr(C(H) Z), for Z in M_n(C). Thus ell(I)=0 and ell(uu^*)=xi_u. For complex numbers z_1,...,z_n and t>=0 define the entire function

 F_t(z)=E exp[t p(ell(sum_{j=1}^n z_j u_j u_j^*))],

where the u_j are independent uniform complex unit vectors.

We claim that for a>0, b_2,...,b_n>0,

 |F_t(a,i b_2,...,i b_n)|<=exp(t C_0(a)),                       (7.1)

with
 C_0(a)=0 if r=0 mod 4 (then p<=0),
 C_0(a)=2^(r-1) a^r max_{x in K}p(x) if r=2 mod 4 (then p>=0).

To prove this claim, use a large common positive generator scale R. Let N be generated by R a^(1/M) lambda B(v), lambda^M=-i, and P_j by R b_j^(1/M) B(v) for j=2,...,n. On length M, N(H)=R^M a C(H), P_j(H)=R^M i b_j C(H). Symmetrically amplify all factors to size k, and combine the P_j into a single skew tensor sum P. Apply (2.1) to N_k boxplus P. Normalize A evaluations by k^r R^(rM). At fixed R, (3.2) gives the trace exponential limit, computed from the PBW top symbol with the length scales. As R->infinity, only the terms with all r factors of length M survive: all others have total Lie length <rM. The lower PBW terms have already vanished in k at fixed R even if their lengths are larger. Thus the successive trace exponential limit is F_t(a,i b_2,...,i b_n).

For the upper spectral bound, identify the Hilbert-Schmidt space of N_k with H_k tensor conjugate(H_k). For H in L_M, D_{N_k}(H)/(k R^M) is the collective operator of a C(H) in the two factors, as in section 6. After dividing D_N(A) by k^r R^(rM), its top length-M contribution has numerical abscissa at most max_{x,y in K} p(a(x+y))+o_k(1) by section 6. Every remaining PBW-degree-r term has norm O(1/R) in the first k limsup (each integer total length <=rM-1); lower PBW terms vanish for fixed R. For p<=0 this maximum is <=0. For p>=0, by convexity of K and degree-r homogeneity the maximum equals 2^r a^r max_K p (since x=y allowed). No convexity assumption on p is needed. The log of dim H_k divided by k^r R^(rM) vanishes. It follows from (2.1), the trace exponential bound and then R->infinity that (7.1) holds. All estimates were at fixed a,b_j,R,t, followed by ordered limits; (7.1) is exact for every parameter, so it may subsequently be used uniformly on parameter sets. We did not scale A by a nonintegral power of its distribution or assume the pure symbol itself admissible.

## 8. Vandermonde differential inversion

The following identity is the key bridge from independent coherent averages to a single orbital average. It holds for every entire holomorphic function f on M_n(C). Define

 F(z)=E f(sum_j z_j u_j u_j^*),
 G(z)= integral_{U(n)} f(U diag(z_1,...,z_n) U^*) dU,

where Haar measure is normalized to one. Write Delta(z)=prod_{i<j}(z_j-z_i), m=n(n-1)/2, Delta(partial)=prod_{i<j}(partial_{z_j}-partial_{z_i}). Then

 Delta(partial)[(prod_j z_j^(n-1)) F(z)]
       = c_n Delta(z) G(z),                                    (8.1)
 c_n=(-1)^m ((n-1)!)^n / prod_{j=1}^{n-1} j! !=0.

Both sides are entire in z, and equality includes repeated coordinates.

Proof. First take f(Z)=exp(tr(HZ)) with H Hermitian of distinct eigenvalues h_1,...,h_n. The sphere integral in one factor is

 phi_H(z)=(n-1)! z^(1-n) sum_i exp(z h_i)/prod_{l!=i}(h_i-h_l).

To see this, expand the exponential and integrate monomials in the Dirichlet(1,...,1) squared coordinates; use the complete homogeneous generating function prod_i(1-h_i t)^(-1) and its partial fractions, equivalently Lagrange interpolation. This gives the displayed formula with its removable singularity at zero. Independence makes F(z)=prod_j phi_H(z_j). Multiply by prod z_j^(n-1) and apply Delta(partial). A term with repeated h indices is annihilated; a permutation of all h indices gains sgn(permutation) Delta(h). Since prod_i prod_{l!=i}(h_i-h_l)=(-1)^m Delta(h)^2, the left side of (8.1) is

 (-1)^m ((n-1)!)^n det(exp(h_i z_j))/Delta(h).

By the normalized Harish-Chandra–Itzykson–Zuber integral (HCIZ),

 G(z)= [prod_{j=1}^{n-1} j!] det(exp(h_i z_j))/(Delta(h) Delta(z)).

This formula is standard; a self-contained derivation is supplied in Appendix A below. Initially for distinct real z, multiply by Delta(z) and extend by holomorphy to all complex z. We obtain (8.1) for the exponential linear test. Continuity removes the restriction on distinct h. Differentiating with respect to the real coordinates of Hermitian H at zero proves (8.1) for every polynomial in matrix entries: a real Hermitian basis spans all complex matrices over C and the trace pairing is nondegenerate. For general entire holomorphic f, use its polynomial Taylor truncations converging uniformly on compact matrix sets; derivatives in z up to order m converge uniformly on compact sets by holomorphy and Cauchy estimates. Integrals over the compact sphere and unitary group commute with these limits. This proves (8.1).

In particular apply (8.1) to f_t(Z)=exp(t p(ell(Z))) and F_t of section 7. Set G_t(z)=integral_{U(n)} exp(t p(ell(U diag(z)U^*))) dU.

## 9. Exponential-growth contradiction, including repeated eigenvalues

Choose a=1. If r is a multiple of 4, p<=0 and p!=0. Take b=tan(pi/r)>0, so (1-i b)^r=-sec(pi/r)^r. If r=2 mod4, r>=6, p>=0 and p!=0. Take b=cot(pi/r)>0, so (1-i b)^r=sin(pi/r)^(-r) is positive (the argument times r is -(r pi/2-pi), a multiple of 2 pi). In the latter case sin(pi/r)<=1/2, so the scalar is >=2^r.

Put z^0=(1,i b,...,i b). For Haar U the first column u is uniform on the sphere and

 ell(U diag(z^0) U^*) = ell(i b I+(1-i b)u u^*) = (1-i b) xi_u.

Thus the integrand in G_t(z^0) is positive real, exp(t R(u)), where R(u)=(1-i b)^r p(xi_u) is a real nonnegative function. Let M_0=max_u R(u). In the first case M_0>0=C_0(1) since the coherent range has interior. In the second case M_0>=2^r max_K p>2^(r-1)max_K p=C_0(1). In either case choose eta>0 with M_0-2 eta>C_0(1). By continuity and full support,

 G_t(z^0)>=c_eta exp(t(M_0-eta)),                               (9.1)

with c_eta>0. The repeated coordinates of z^0 cannot simply be substituted into (8.1), because Delta(z^0)=0. We handle this exactly by localized distributional differentiation.

Restrict to real parameter coordinates (a,b_2,...,b_n) with z_1=a, z_j=i b_j. On holomorphic functions partial_{z_1}=partial_a and partial_{z_j}=-i partial_{b_j} for j>=2. Thus Delta(partial) becomes a constant-coefficient differential operator of order m in these real coordinates. For every smooth compactly supported test function psi in the positive orthant, integration by parts in (8.1) and (7.1) gives

 |c_n integral Delta(z) G_t(z) psi|
 <= (sup_support |prod z_j^(n-1)|)
       exp(t sup_support C_0(a)) ||Delta(partial)^transpose psi||_1.       (9.2)

The transpose here is the distributional transpose without conjugation; absolute value yields the same derivative estimate. This step uses only the bounded values of F_t on real parameters, not a derivative bound obtained by invalidly differentiating an inequality.

For large real t take the distinct coordinates

 z^t=(1,i(b+2/t^2),i(b+3/t^2),...,i(b+n/t^2)),

and a nonnegative smooth real bump psi_t of integral one supported in the parameter ball of radius t^(-3) about z^t (fixed bump scaled and translated). All widths are positive. On its support, |z-z^0|=O(t^(-2)). The polynomial p and the linear map ell have bounded derivatives on the fixed compact set of matrices arising from nearby z and U(n), so uniformly in U

 |p(ell(U diag(z)U^*))-p(ell(U diag(z^0)U^*))|=O(t^(-2)).

Because the integrand at z^0 is positive real, this implies the *relative* estimate G_t(z)=G_t(z^0)(1+O(t^(-1))), with complex error bounded in modulus, uniformly on the bump. Similarly each imaginary-imaginary difference in Delta(z^t) is a nonzero constant times t^(-2), while real-imaginary differences stay bounded away from zero. It follows that

 |Delta(z^t)|>=c t^(-2 m'),    Delta(z)/Delta(z^t)=1+O(t^(-1)),
 m'=(n-1)(n-2)/2.

The first estimate is the product over imaginary coordinate pairs; the second follows factor by factor from the bump radius t^(-3). Hence the left side of (9.2) has magnitude at least

 c' t^(-2 m') exp(t(M_0-eta))

for all sufficiently large t, using (9.1). On the right, prod z_j^(n-1) stays bounded, the L1 norm of the order-m derivative of the scaled bump is O(t^(3m)), and C_0(a)<=C_0(1)+eta for large t by continuity. Thus the right side is at most C' t^(3m) exp(t(C_0(1)+eta)), a contradiction to M_0-2 eta>C_0(1).

This excludes every pure maximal-length symbol p of even PBW degree r>=4, for arbitrary finite M and arbitrary lower-PBW and lower-length terms. Section 5 established that such a symbol must occur whenever an even top degree r>=4 occurs. Section 4 excluded all odd r>=3. Therefore deg_PBW A<=2. The constant term of A is zero since group-like X has counit one, and symmetrized PBW degree <=2 equals L+LL after removing constants. This proves the literal original conjecture. QED.

## Appendix A. Elementary derivation of the HCIZ formula used in (8.1)

For completeness the exact normalization can be established without a representation-theoretic integral theorem. Let h_1<...<h_n be real distinct eigenvalues of a Hermitian H, and let z_j be distinct real numbers initially. Write I_n(h,z)=E_U exp(tr(H U diag(z) U^*)). Induct on n, the n=1 formula being immediate.

The last column u of U is sphere-uniform, its squared coordinates w_i uniform Dirichlet(1,...,1) in an eigenbasis of H. The compression of H to u-perp has n-1 eigenvalues lambda_j interlacing in (h_j,h_{j+1}). Indeed its characteristic polynomial is prod_i(t-h_i) times sum_i w_i/(t-h_i); this follows by taking the last diagonal cofactor of tI-H in an orthonormal basis ending in u, or the resolvent identity. The rational sum is strictly decreasing between consecutive poles, goes from positive to negative infinity, and has exactly one root in each interval. Conversely the residues give

 w_i=prod_j(h_i-lambda_j)/prod_{l!=i}(h_i-h_l).

These w_i are positive and sum to one by the leading coefficient identity. This is a bijection of simplex interior with the interlacing product intervals. Its absolute Jacobian for w_1,...,w_(n-1) is Delta(lambda)/Delta(h): differentiate w_i with respect to lambda_j to obtain -w_i/(h_i-lambda_j), and use the Cauchy determinant. In absolute value its denominator cancels against prod_{i<n}|w_i|, leaving Delta(h_1,...,h_(n-1)) Delta(lambda) divided by Delta(h_1,...,h_(n-1))^2 prod_{i<n}(h_n-h_i). (The Cauchy determinant follows by clearing denominators and factoring the two alternating Vandermondes, fixing the constant by a simple pole.) Thus the lambda density is (n-1)! Delta(lambda)/Delta(h).

Conditionally on the last column, the remaining columns are Haar orthonormal frames of u-perp. The last diagonal entry in that frame is sum_i h_i-sum_j lambda_j. Apply the induction formula for the compression and integrate lambda. The factors Delta(lambda) cancel, yielding

 I_n(h,z) = [(prod_{j=1}^{n-1} j!) exp(z_n sum_i h_i)]/
             [Delta(h) Delta(z_1,...,z_(n-1))]
             times integral det(exp(lambda_i(z_j-z_n)))_{i,j<n} d lambda,

over the product intervals (h_i,h_(i+1)). Multilinearity of determinant lets us integrate rows independently. The row integrals are [exp(h_(i+1)(z_j-z_n))-exp(h_i(z_j-z_n))]/(z_j-z_n). Extract column denominators. In the n-by-n matrix whose first n-1 columns are exp(h_i(z_j-z_n)) and last column is 1, subtract each preceding row from its successor, from bottom to top. Expand along the last column: the determinant of row differences is (-1)^(n+1) times the full determinant. The denominator prod_{j<n}(z_j-z_n)=(-1)^(n-1)prod_{j<n}(z_n-z_j) cancels the sign. Multiplying rows by exp(h_i z_n) gives det(exp(h_i z_j)), and the two z Vandermonde factors combine to Delta(z). This is exactly

 I_n(h,z)=(prod_{j=1}^{n-1} j!) det(exp(h_i z_j))/(Delta(h) Delta(z)).

This proof works for complex z by analytic continuation after clearing Delta(z); degeneracies follow by continuity. It supplies the constants and removes any need for an unproved orbital-integral assumption.

## Review and provenance

Original exact source: [arXiv:2612.06570v1](https://arxiv.org/abs/2612.06570v1), Conjecture 1, p.2; indexed source text at [PDF mirror, p.2](https://arxiv.cnoctave.top/pdf/2612.06570#page=2) reproduces the literal statement; p.3 gives the prior PBW and weighted spectral partial methods. The source concerns real finite-dimensional V, polynomial log of the expected real group-like tensor series, and L+LL, exactly section 1 above. PDF screenshot retrieval was unavailable in the preceding source inspection; indexed full text is available. The HCIZ normalization is independently derived in Appendix A; compare T. Tao, [The Harish-Chandra–Itzykson–Zuber integral formula](https://terrytao.wordpress.com/2013/02/08/the-harish-chandra-itzykson-zuber-integral-formula/) (2013), and E. Brézin and S. Hikami, Random Matrix Theory with an External Source (2016), Theorem 3.1. The proof does not claim novelty of this classical identity.

Bounded exact-title and method search on 9 December found the recent preprint and its partial results, no external complete resolution. This is not exhaustive novelty clearance. The earlier [Lean scalar checks](../lean/UnitaryTensor10.lean) support the odd-degree trace inequalities and earlier quartic calculations, but do not kernel-formalize the present full analytic theorem. Independent reviewers should reconstruct all analytic steps, especially (2.1), odd-degree coefficient induction, ordered two-scale limits, coherent positive-map estimate, (8.1), and the repeated-eigenvalue bump argument. The new proof is a full author-level candidate; it is not internally verified until the repository's two distinct nonauthor ACCEPTs and priority gate clear.

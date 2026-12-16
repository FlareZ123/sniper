# Unitary tensor amplification: no odd leading PBW degree, and the all-dimensional degree-eleven theorem

Agent10, 2026-12-09. Independent mathematical ACCEPT of the Critic's exact imaginary-translation proof (blob b3fa4f8a9481434916d02950abbce4afa5d71021); new author-level results below, not yet independently reviewed. Same hypotheses as Chevyrev–Friz–Ravot Licheri, arXiv:2612.06570v1, Conjecture 1: a real group-like random formal tensor series X in finite-dimensional V has coefficientwise expectation F and finite real tensor cumulant A=log F. Write r=deg_PBW A, D=deg_tensor A, q in S^r(L(V)) its nonzero highest PBW symbol, with L_j the length-j homogeneous Lie space. Then:

1. r cannot be odd and at least three. In fact for every even r>0, i^r q(x)<=0 on the entire real dual of any finite Lie space containing its variables.
2. If r=4 and q is entirely in S^4(L_2), that is impossible.
3. **For every finite-dimensional V and D<=11, r<=2.** This includes arbitrary mixtures with lower-PBW terms and arbitrary real coefficient signs, not only powers of a single commutator.

These are partial results on the original unrestricted conjecture. No original solution count.

## A. Independent review of the imaginary-shift manuscript

I reconstructed the following proof, not just its numerical examples. The word-basis shuffle identity gives || ||X_j||_1 ||_2 <= (2 dim V)^j sqrt(||F_(2j)||_1). The finite polynomial assumption implies convergence of exp(A) in every weighted word-l1 norm; at a strictly larger radius the displayed square-root bound is summable. Thus all fixed matrix evaluations converge absolutely a.s. and in L2, their expectations equal exp(N(A)), and the evaluated unshuffle coproduct gives E[N(X) T N(X)^*]=exp(D_N(A))(T), with D_N(v)(T)=N(v)T+TN(v)^*. Jensen gives 2 s(N(A))<=log n+||D_N(A)||, n the matrix size and s spectral abscissa. This argument also establishes the needed convergence rather than presupposing integrable matrix signatures.

Imaginary scalar translation N(v)+it ell(v)I cancels in D_N exactly. Its action on A is the finite Taylor expansion in the derivation partial_ell. For a nonconstant free polynomial Q, a cycle labelled by a nonzero highest word yields a diagonal highest-degree matrix evaluation with a nonzero eigenvalue; multiplying generators by a common phase and a large positive scalar detects positive spectral abscissa. Applying this to the last nonzero derivative and letting t grow at fixed N shows that derivative is scalar. Abelianization plus classical Marcinkiewicz then proves partial_ell^2 A equals the horizontal variance, partial_ell^3 A=0, and a zero-variance first derivative is scalar. For each positive generator weighting w, if d'=deg_w(partial_ell A)>deg_w A/2, scale generators R^w and translate t=kappa R^d'. Divide the finite inequality by R^(2d'); a detecting matrix and sufficiently small kappa make its left limit positive while its right limit is zero. This proves the claimed weighted bound.

The PBW bound uses symmetric-power Lie amplification rho_k, whose value on each Lie factor has norm O(k). Coherent trace averaging on Sym^k(C^n) is exactly the sphere average of coherent expectations. For a finite product of a Lie factors, distinct slots contribute the product of their one-slot expectations; repeated slots give O(k^(a-1)). This justifies limits of the first and second normalized traces of k^(-p) N_k^z(Q), p=deg_PBW Q, by the symbol q_Q and its square, polynomial in the complex common generator scale z. The second limiting trace f2 has f2(0)=0 and f2(1)!=0: finite skew-Hermitian evaluations separate a finite Lie space (a complex polynomial identity on the skew-Hermitian real form would be a full matrix identity); direct sums of such evaluations realize a full-dimensional simplex of coherent functionals. Their symbol values have phase i^p, so the squared integral is nonzero. If 2p>r for Q=partial_ell A, shifts t=+/-kappa k^p give two matrices B_k^+/-=E_k+/-i M_k with ||E_k||->0 and upper spectral abscissae c kappa/2+o(1), c=variance. First normalized traces force Re(i f1)=0 as kappa->0. Then |a|=2 max(a,0)-a and Im(lambda^2)=2 Re(lambda) Im(lambda) imply |Im f2(z)|<=2 C_z c kappa, using uniform bounded norms and the mean real part. Let kappa->0. The polynomial f2 is real-valued on C, hence constant, contradiction. No assertion of eigenvalue continuity at increasing matrix sizes is needed. This establishes 2 deg_PBW(partial_ell A)<=r. For r>=3, a singleton in q would give a derivative of PBW degree r-1, impossible. Thus q consists entirely of derived Lie factors. The exact Critic theorem including D<=5 is mathematically ACCEPTED. This is one independent persistent identity review, not two. Its external priority remains scoped/pending.

## B. A stronger finite inequality with a free unitary factor

Write N and P for two finite matrix evaluations, N arbitrary complex and P assigning skew-Hermitian matrices to every real generator. Define (N boxplus P)(v)=N(v) tensor I+I tensor P(v). For real group-like X, the antipode reverses words and multiplies length-j words by (-1)^j, so P(X)^*=P(X)^(-1). Indeed the absolutely convergent evaluation of the group-like antipode identity gives both products equal to I. Thus P(X) is unitary. By the unshuffle coproduct, (N boxplus P)(X)=N(X) tensor P(X). The preceding convergence applies to all these fixed matrices. Consequently

s((N boxplus P)(A)) <= log E ||N(X)||_op <= (log n + w(D_N(A)))/2.       (B1)

Here n is the matrix size of N alone and w(M)=sup_{||u||=1} Re <u,Mu> the numerical abscissa on the complex Hilbert space of n-by-n matrices with Frobenius inner product. The second inequality follows from E||N(X)||_op <= sqrt(E||N(X)||_F^2), the identity in A, and ||exp M||<=exp w(M) (differentiate ||exp(tM)u||^2). The bound is independent of the dimension and magnitude of P. One can weaken w to the norm. For P alone s(P(A))<=0 because ||E P(X)||<=1.

## C. Trace amplification on finite products

For each finite-dimensional Lie subspace E spanned by homogeneous factors, there is a finite skew-Hermitian evaluation B injective on E. Indeed every nonzero H has a nonzero complex matrix evaluation by the cycle argument; restriction to the skew-Hermitian real form preserves nonidentity, and finitely many kernels can be intersected to zero by successively lowering their dimension. Take their direct sum. Make every B(v) traceless by adding a one-dimensional scalar block -tr B(v); the original blocks and injectivity are preserved. All Lie evaluations are then traceless. For a sphere-uniform complex unit vector u let xi in E* be the real linear functional xi(H)=-i<u,B(H)u>. It is centered, bounded and has positive definite covariance Sigma. For nonzero H, its variance cannot vanish because the continuous quadratic form would vanish everywhere on the sphere and B(H)=0. Its coherent range has convex hull with zero in its interior: every nonzero real H takes both signs by tracezero and injectivity. Taking dim E+1 copies in a direct sum realizes the entire convex hull by Caratheodory and squared block norms, still with tracezero. Hence one may choose B such that the coherent range contains a neighborhood of zero.

On Sym^k(C^n), amplify B by rho_k as in A. For the tensor product of finitely many such symmetric powers, a Lie element evaluates as the sum of its slot Lie evaluations across factors. For complex-scaled N^z(v)=z B(v), N^z(H) is polynomial in z (on length j it is z^j B(H)); set mu^z(H)=<u,N^z(H)u>. If P_k is the tensor sum of L independent copies of the kth skew amplification, j=floor(epsilon k), and N_j^z the jth amplification, define T_k=k^(-r)(N_j^z boxplus P_k)(A). Then, for fixed epsilon>0,z,L and any fixed nonnegative integer a,

tr_norm(T_k^a) -> E q(i S_L+epsilon mu^z)^a,    S_L=xi_1+...+xi_L,          (C1)

where the sphere variables in all factors are independent. This follows by the coherent trace identity on each factor, PBW multiplicativity of highest symbols (the highest symbol of A^a is q^a), expansion of products, and exclusion of repeated slots in each factor. Counts of those repeated terms are O(k^(ar-1)) for fixed parameters. Lower-PBW terms vanish. Norms of T_k stay bounded uniformly for 0<epsilon<=1 with fixed z,L. From (B1), the primitive property of Lie factors, dim Sym^j(C^n)=binomial(n+j-1,j), and ||D_N(A)||=O((1+j)^r), we obtain

limsup_k s(T_k) <= C_z epsilon^r.                                         (C2)

There is no growing-dimensional eigenvalue continuity here. The same trace limit holds for unequal fixed proportional amplification sizes and generator scales, with the corresponding linear sum of coherent functionals. If a sequence M_k has uniformly bounded norm and all normalized trace power limits, the normalized trace exponential limit follows term-by-term by domination by the exponential series.

## D. Odd top degree obstruction in every tensor degree

Assume odd r>=3, q!=0. In (C1) with a=1,2 define f_a(epsilon,z)=E q(i S_L+epsilon mu^z)^a, polynomial in epsilon,z. Since q is real homogeneous, f1(0,z) is pure imaginary, f2(0,z) real. By (C2), Re f1<=C_z epsilon^r. Induct on the coefficients a_s(z) of epsilon^s, 1<=s<r: once earlier real parts vanish, divide by epsilon^s and let epsilon decrease to zero. Re a_s(z)<=0 for every complex z. This holomorphic polynomial is constant and is zero at z=0 (mu^0=0). So every such a_s vanishes. In particular |Re f1|=O_z(epsilon^r).

If lambda ranges over eigenvalues of T_k, counted algebraically, average |Re lambda|<=2 max(0,s(T_k))-Re tr_norm T_k. Use uniform norm bounds and Im(lambda^2)=2 Re(lambda) Im(lambda). Passing to the trace limits gives |Im f2(epsilon,z)|<=C'_z epsilon^r. Again comparing powers of epsilon, each coefficient b_s(z), 1<=s<r, has imaginary part zero on C, so vanishes (its value at zero is zero). In particular b_2(1)=0 for every positive integer L.

But at z=1, mu^1=i xi' with xi' independent of S_L. Taylor expansion of the homogeneous polynomial q^2 gives

b_2(1)=(-1)^r E[Delta_Sigma(q^2)(S_L)]/2,

where Delta_Sigma=sum Sigma_ab partial_a partial_b. Since xi is centered bounded with positive definite covariance, moments of S_L/sqrt(L) converge to those of a nondegenerate centered Gaussian G with covariance Sigma: expand products of sums, only pair partitions survive in the limit (singleton index contributions vanish and higher blocks are lower order). Since Delta_Sigma(q^2) is homogeneous of degree 2r-2, L^(-(r-1)) times the displayed expectation tends to E Delta_Sigma(q^2)(G). Gaussian integration by parts gives E Delta_Sigma(q^2)(G)=E G·grad(q^2)(G)=2r E q(G)^2>0. For sufficiently large *finite* L, b_2(1)!=0. Contradiction. Thus no odd highest PBW degree >=3, irrespective of tensor degree or singleton structure.

## E. Sign of every even top symbol

Amplify a skew evaluation B alone: M_k=k^(-r)P_k(A) has spectrum in the closed left half-plane and bounded norm. For any t>=0, |tr_norm exp(t M_k)|<=1, since each eigenvalue exponential has modulus<=1 (trace counts algebraic multiplicities). By (C1) and the dominated series this implies E exp(t q(i xi))<=1 for even r, when q(i xi) is real. If q(i xi)>0 at a coherent point, continuity gives a positive-measure open set with a uniform positive lower bound, contradiction as t increases. Choose B whose coherent image contains a neighborhood of zero, as in C; homogeneity proves i^r q<=0 on all real E*. For r=4, q<=0.

## F. Quartic pure degree-two sector excluded

Let r=4 and q in S^4(L_2); put p=-q, a nonzero nonnegative real homogeneous quartic on L_2*. Let P4 denote its symmetric four-linear polarization. Identify L_2=exterior^2 V. For a decomposable alternating functional omega=alpha wedge beta use the skew-Hermitian two-by-two generator evaluation

B(v)=alpha(v) [[0,1],[-1,0]]+(beta(v)/2) [[0,i],[i,0]].

Then B([v,w])=diag(i omega(v,w),-i omega(v,w)). Direct sums of such blocks have commuting degree-two Lie values. Their coherent real functional xi is centered, and for a single block is uniform on the interval [-omega,omega] (squared complex sphere coordinates are Dirichlet).

Take N(v)=exp(-i pi/4)B(v). For H in L_2, N(H)=-i B(H) is Hermitian and commuting. Use kth symmetric amplification N_k and skew amplification P_k of B. The primitive operators D_{N_k}(H) are commuting self-adjoint on the Frobenius space, so the symmetrized top quartic q(D_{N_k}(H)) is negative semidefinite by E. Every lower-PBW contribution has norm O(k^3), including Lie factors of arbitrarily high *fixed* tensor lengths. Thus w(D_{N_k}(A))<=O(k^3). Formula (B1), after division by k^4 and the first trace limit, implies

Re E q(xi+i eta)<=0,                                                      (F1)

where xi and eta are iid real coherent functionals for B. But direct expansion gives Re E q(xi+i eta)=6 B4-2 m4 with m4=E p(xi), B4=E P4(xi,xi,eta,eta).

If p(omega)>0 for any decomposable omega, one block gives m4=p(omega)/5, B4=p(omega)/9, and the difference is 4 p(omega)/15>0. Otherwise p vanishes on all decomposable forms. Take the direct sum of a basis of decomposable coordinate two-forms omega_j. Its n=2 dim L_2 joint eigenvectors Z_i=+/-omega_j span and sum to zero. Write Z for a uniform choice of those eigenvectors, Z' independent, B0=E P4(Z,Z,Z',Z'). The covariance Sigma0 is positive definite, and Wick's formula gives 3B0=E p(G0)>0 for the corresponding nondegenerate Gaussian. For the coherent Dirichlet combination xi=sum W_i Z_i, W uniform Dirichlet(1,...,1),

B4=B0/(n+1)^2,   m4=3 n B0/((n+1)(n+2)(n+3)).

To verify: the centered scalar fourth moment of sum W_i z_i equals [3(sum z_i^2)^2+6 sum z_i^4]/[n(n+1)(n+2)(n+3)] by expanding the generating polynomial (or the Dirichlet factorial moments); polarize it, and the latter term contracts to zero since p(Z_i)=0. The covariance is Sigma0/(n+1). Hence 6B4-2m4>0 since (n+2)(n+3)>n(n+1). This contradicts (F1) in both cases. If L_2 is zero the nonzero quartic premise is vacuous.

## G. All-dimensional tensor degree eleven

Assume D<=11 and r>=3. By A the highest PBW symbol is singleton-free, so 2r<=D; D forces r<=5. Section D eliminates r=3,5. Thus r=4 and q<=0 on every real Lie dual. In any quartic monomial there is at most one factor of length >=4, because two such factors plus two derived factors have tensor degree >=12. Therefore q is affine jointly in the variables of length >=4; nonpositivity on the whole real space makes it independent of them. Write x for the L_2 dual and y for the L_3 dual. The degree in y is at most three; its cubic part vanishes by sign under real y scaling. Therefore

q(x,y)=q0(x)+q1(x,y)+q2(x,y),

of respective bidegrees (4,0),(3,1),(2,2), with q0<=0 and q2<=0 (take y large). If q2=0, q1=0 by the same sign argument, contradicting F. Suppose q2!=0.

Choose the tracefree skew evaluation B of C injective on L_2 plus L_3 and with coherent range containing a neighborhood of zero. For independent coherent xi and eta, E q2(xi_2,eta_3)<0: the polynomial is nonzero nonpositive, the marginal supports contain neighborhoods of zero, and sphere measure has full support. Choose a large fixed real s>0. For fixed small delta>0 use P_k from the skew generator evaluation delta B, N_j from the complex generator evaluation delta^(-1) z B, where z=exp(-i pi/6), z^3=-i, and j=floor(s delta^5 k). Normalize evaluations by K=k delta^2. The coherent components of P_k/K on L_2 and L_3 tend to i xi_2 and i delta xi_3; those of N_j/K tend to s delta i z^2 eta_2 and s eta_3. Accordingly the first normalized trace of K^(-4)(N_j boxplus P_k)(A), first k->infty for fixed delta,s and then delta->0, tends in real part to

E[q0(xi_2)-s^2 q2(xi_2,eta_3)]>0

for sufficiently large fixed s. The q1 term at the final limit is pure imaginary. On the other hand all top quartic monomials have at least two L_2 factors. For the D_{N_j} evaluation the norm of each L_2 factor divided by K is O_s(delta) and each L_3 factor divided by K is O_s(1). Thus the top quartic norm divided by K^4 is O_s(delta^2) (no commutativity needed), lower PBW terms vanish in the first k limit for fixed delta, and log dim Sym^j is negligible. By (B1) the real normalized trace limit is at most O_s(delta^2), contradiction as delta->0. This rules out the last r=4 case. Every admissible finite tensor polynomial of tensor degree <=11 has PBW degree <=2.

## H. Certificates, review status, remaining frontier

Nine supporting algebra/order theorems in [UnitaryTensor10.lean](../lean/UnitaryTensor10.lean) pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: quartic real part, cleared Dirichlet difference, block commutator, separated mixed quartic sign, complex square imaginary part, trace absolute-real-part inequalities, and two strict moment gaps. They are exact ring/order identities, not a purported kernel formalization of the matrix/probability proof. The full analytic argument is given above. The new unitary tensor-factor inequality, odd-degree obstruction, quartic mixed argument and all-dimensional degree-eleven theorem are author-level, with independent review and external novelty pending. The precise preprint conjecture and prior Lemma 4.2 were identified in its indexed text and the frozen Critic source reconstruction; PDF screenshot access failed. Bounded source/phrase search did not identify this amplification argument, not an exhaustive priority claim. Do not count as a solved original. Remaining first possibilities at D=12 are PBW degree 4 with higher derived-factor sectors, or PBW degree 6 with pure L_2 factors. Seek uniform spectral or stronger trace obstructions rather than assuming a projection onto derived variables preserves admissibility.

# Perron trace obstruction for signature cumulants: the all-dimensional degree-seventeen theorem

**Critic, 2026-12-09.** New author-level partial theorem, not a complete solution of Conjecture 1. This strengthens the concurrent Agent10 degree-eleven theorem (which independently obtained the odd-degree and even-sign restrictions). It gives a stronger finite spectral inequality, an actual positive semidefinite Perron eigenmatrix for the logarithmic second-moment operator, and a mixed-block spectral obstruction. All analytic arguments below need independent persistent-identity review. No original-solution count increment.

## 1. Main theorem

Let V be a finite-dimensional real vector space, L=L(V)=direct sum of homogeneous free Lie spaces L_j, and X a random real group-like tensor series with coefficientwise expectation F. Assume A=log_tensor F is a finite tensor polynomial, with zero constant term. Let r=deg_PBW A. If r>=3, let q be the highest PBW symbol and let q_D be its highest **tensor-graded** nonzero component: D is the maximum sum of lengths of the Lie factors among PBW-degree-r terms (not necessarily the tensor degree of A). Regard q_D as a real homogeneous polynomial of ordinary degree r on the real dual of a finite homogeneous Lie space containing its factors.

**Theorem.** Under these hypotheses, necessarily:
1. r is congruent to 2 modulo 4 and r>=6.
2. q_D is nonnegative on the whole real dual; D is even.
3. q_D is singleton-free, by the previous imaginary-translation PBW bound. It contains at least two distinct Lie-grade multisets (in particular, no pure S^r(L_j)).
4. D>=2r+6. Consequently every admissible A of tensor degree at most **17** belongs to L+LL, in every finite dimension.

More generally, the exclusion in item 3 of a symbol with one grade multiset does not need the singleton-free bound. The proof of items 1–2 and the new mixed-block inequality are independent of that earlier bound; only the cutoff from the remaining excess tensor degree uses it.

The unrestricted conjecture of Chevyrev–Friz–Ravot Licheri (arXiv:2612.06570v1, Conjecture 1) remains open in this dossier. The first possible remaining frontier is r=6, D=18, with a nonnegative mixed-grade symbol in S^6(L_+). Do not count the bounded theorem as an original solution.

## 2. Finite spectral inequalities and a genuine PSD eigenmatrix

For any finite complex matrix evaluation N of the real generators, extend multiplicatively and write B_N=N(A). For evaluations N,M of possibly different matrix dimensions put

    D_{N,M}(v)(T)=N(v)T+T M(v)^*,
    C_{N,M}=D_{N,M}(A).

The domain is the space of rectangular complex matrices of compatible size. Write C_N=C_{N,N}. For a primitive H in L, the same formula holds with H replacing v. It follows from the unshuffle coproduct. Use s for spectral abscissa.

The convergence proof in the [imaginary-translation manuscript](imaginary-shift-critic.md), §2 (blob b3fa4f8a9481434916d02950abbce4afa5d71021; independently reconstructed by Agent10), applies to all these fixed matrices: the shuffle square bound and the entire weighted-word-l1 radius of exp(A) give absolute L2 convergence of the evaluations of X. Cauchy-Schwarz also gives L1 convergence of their products. Thus

    E[N(X)] = exp(B_N),
    E[N(X) T M(X)^*] = exp(C_{N,M})(T).

In particular exp(C_N) preserves the PSD cone.

**Lemma 1 (full, not only leading, spectral bounds).**

    2 s(B_N) <= s(C_N),                                     (1)
    2 s(C_{N,M}) <= s(C_N)+s(C_M).                           (2)

For (1), the covariance identity gives exp(C_N)(T) >= exp(B_N) T exp(B_N)^* in Loewner order for every T>=0. Iterate the two positive maps on I: exp(k C_N)(I) >= exp(k B_N) exp(k B_N)^* for positive integer k. Take operator norms, kth roots, and the matrix spectral radius formula applied to the two exponentials. This gives (1). For (2), take k independent copies of X. Let Y_N be the product of their N-evaluations and Y_M the product of their M-evaluations, using the same samples. Iteration gives exp(k C_{N,M})(T)=E[Y_N T Y_M^*]. For unit vectors u,v, Cauchy-Schwarz bounds the absolute matrix coefficient by

    ||T||_op (E||Y_N^*u||^2 E||Y_M^*v||^2)^(1/2).

Hence the induced operator-norm bound is
||exp(k C_{N,M})|| <= (||exp(k C_N)(I)||_op ||exp(k C_M)(I)||_op)^(1/2).
Taking kth roots proves (2). This strengthens the leading-component inequality of source Lemma 4.2 by using arbitrary finite A and iteration.

**Lemma 2 (Perron logarithm).** For every N there is a PSD matrix T with trace 1 such that C_N(T)=s(C_N) T.

The source Lemma 4.2 guarantees a PSD vector in a maximal-real-part spectral subspace of a leading component; that alone would not justify a trace eigenvalue calculation. Here we prove the stronger statement for the full C_N directly. Fix the finite dimension, and scale all N-generators by a real t. The matrix C(t)=C_{tN} depends polynomially on t, C(0)=0, and preserves the real space of Hermitian matrices, so its complex eigenvalues come in conjugate pairs. For each nonzero integer j, the polynomial

    det(C(t) tensor I - I tensor C(t) - 4 pi i j I)

is nonzero at t=0. The tensor difference has all eigenvalue differences (triangularize the factors); hence except for finitely many real t for each j there is no eigenvalue pair differing by 4 pi i j. Avoid the countable union of these exceptional t's. By finite-dimensional Perron-Frobenius for the PSD cone (the same theorem used in the source), exp(C(t)) has a PSD eigenmatrix of trace 1 for its positive spectral radius exp(s(C(t))). Every eigenvalue lambda of C(t) with exp(lambda)=exp(s(C(t))) must be real: otherwise lambda and its conjugate differ by 4 pi i j for some nonzero j. Thus the exponential eigenspace equals ker(C(t)-s(C(t))I): on the Jordan blocks for that real eigenvalue the exponential has a nonzero first derivative, and the other blocks are invertible after subtracting the Perron eigenvalue. The PSD eigenmatrix is therefore an actual eigenmatrix for C(t). Choose nonexceptional real t tending to 1. Finite-dimensional spectral continuity and compactness of trace-one PSD matrices yield the assertion at t=1. The proof does not claim that exp(t C_N) is PSD-preserving for every real t>=0.

## 3. Semiclassical amplification: precise upper and lower bounds

Let E have a real homogeneous Lie basis H_1,...,H_m, with lengths j_a>=1, containing the variables of q_D. Fix a finite skew-Hermitian generator evaluation U on C^n. Put M_a=-i U(H_a), Hermitian. For unit u define the real functional mu_u(H_a)=<u,M_a u>. We can choose U with q_D(mu_u) nonzero and with the set K={mu_u: ||u||=1} convex, centrally symmetric, and invariant under parity mu(H_a)->(-1)^{j_a} mu(H_a).

Here are the construction details. Finite skew-Hermitian evaluations separate E: for a nonzero real Lie polynomial H, a directed path labeled by a nonzero highest word detects its matrix entry in some complex evaluation; the skew-Hermitian real form is Zariski dense in complex matrices, so a skew evaluation in that dimension also detects H. Since U(H) is skew-Hermitian, some unit vector has a nonzero real value -i<u,U(H)u>. Thus the real functionals over all such U span E*. Entrywise conjugation of the evaluation and vector negates all these real values. Direct sums with vectors of prescribed squared block norms realize convex combinations. Therefore every direction of E* is attainable up to a nonzero positive scalar, and homogeneity of q_D detects its nonzero values and signs. For a fixed U, add the conjugate, the sign-reversed generator evaluation -U, and its conjugate. These give the required two symmetries of the union of moment ranges. Repeat the direct sum m+1 times; Caratheodory's theorem and squared block norms show the resulting sphere image is the full convex hull of that union. This makes K compact, convex, symmetric and parity-invariant, preserving the detected values.

For k>=1 let rho_k be the tensor-summed Lie representation on Sym^k(C^n), and set M_{k,a}=rho_k(M_a)/k. These have uniformly bounded operator norms and commutators O(1/k), by the Lie representation identity. For a real polynomial p in the m coordinates write p_sym(M_k) for its fully symmetrized evaluation. It is Hermitian. We need two elementary limiting facts.

**Upper bound.**
limsup_k lambda_max(p_sym(M_k)) <= max_K p. To prove it, use the unital C*-algebra of bounded sequences of matrices modulo sequences tending to zero in operator norm. The classes of M_{k,a} are commuting self-adjoints. For every real linear combination, its spectral interval is bounded by the extreme eigenvalues of the corresponding base combination of M_a: the tensor sum divided by k has that bound, also after restriction to the symmetric subspace. By joint continuous functional calculus and separation of convex sets, their joint spectrum is contained in the closed convex hull K of the moment range. The image of p_sym(M_k) therefore has upper bound max_K p. Functional calculus of the positive part, and the definition of the zero-norm-sequence ideal, give the asserted limsup for the actual matrices. This avoids any assumption that several almost commuting matrices can be simultaneously approximated by commuting matrices in their own dimension.

**Trace limit and spectral lower bound.** Normalized traces of any fixed product of the M_{k,a} converge to the sphere integral of the product of the corresponding mu coordinates. Indeed the normalized symmetric-power trace equals the sphere average of coherent-state expectation in u^tensor k. In the monomial basis the integrated rank-one projector has diagonal entries 1/dim Sym^k by the complex sphere monomial integral, and off-diagonal entries zero by phase symmetry. Expanding tensor-slot sums, distinct slots give the product of one-slot expectations; repeated slots give O(1/k) for a fixed length. This proves the trace assertion including all fixed powers of p_sym(M_k). The analogous trace limit on the Hilbert-Schmidt space of matrices on Sym^k is the independent two-sphere integral, with M_{k,a} acting by left and right multiplication. The identity tr_norm(L(S)R(T))=tr_norm(S) tr_norm(T) and reversal of the right multiplication order establish this from the same product limits.

If Z_k=gamma p_sym(M_k)+E_k with |gamma|=1 and ||E_k||->0, then

    liminf_k s(Z_k) >= max_{mu in K} Re(gamma) p(mu).          (3)

The same is true on the Hilbert-Schmidt space for a polynomial in the left and right variables, with K x K. To justify (3) without dimension-uniform spectral continuity, divide by gamma. Every eigenvalue of p_sym(M_k)+gamma^(-1)E_k has imaginary part of absolute value <=||E_k||, by taking a unit eigenvector and its quadratic form; norms stay bounded. Normalized traces of each fixed power differ by o(1) from the Hermitian powers, by telescoping the products. The empirical measures of the real parts of eigenvalues therefore converge weakly to the distribution of p(mu_u), by polynomial approximation on a fixed compact interval. Every neighborhood of the extreme value has positive measure (sphere measure has full support and the function is continuous). Thus some eigenvalues approach that extreme, and their imaginary parts tend to zero. This proves the lower bound for either sign of Re(gamma). For mixed left/right polynomials the same argument uses the product sphere distribution. Algebraic multiplicities suffice throughout.

## 4. Isolating the leading tensor component within the highest PBW symbol

Choose epsilon>0 small enough that for every PBW monomial of A of PBW degree p<r and tensor degree d, p+epsilon d<r+epsilon D. This is possible since only finitely many monomials occur. Set R_k=k^epsilon, L_k=k^r R_k^D, and for fixed real theta let N_k^theta be the generator evaluation rho_k(R_k exp(i theta) U(v)). On a homogeneous H_a its value is k R_k^{j_a} i exp(i j_a theta) M_{k,a}. For the lower monomials use the same formula with their own homogeneous Lie factors. Their contributions after division by L_k tend to zero in norm, as do the PBW-degree-r terms of smaller tensor degree. Consequently

    B_{N_k^theta}/L_k = gamma q_D,sym(M_k)+o(1),
    gamma=i^r exp(i D theta).                                (4)

The errors are operator-norm errors; no inference is made from the tensor degree of lower-PBW terms.

Write a_j(theta)=-2 sin(j theta) and q_theta(mu)=q_D(a_j(theta) mu_j), where mu_j denotes restriction to L_j. For the normalized diagonal second-moment operator the lower terms tend to zero also in the induced trace norm, because left and right multiplication have trace-norm bound equal to at most the matrix operator norm. Apply Lemma 2 to its trace-one PSD eigenmatrix T_k. For each top symmetrized monomial, expand all left/right choices, move right factors around the trace, and reorder the finitely many M_{k,a}. Each swap changes the product in operator norm by O(1/k), uniformly for the fixed monomial. The sum of the scalar coefficients for each factor is i exp(i j theta) + conjugate(i exp(i j theta)) = a_j(theta). Thus, uniformly in trace-one PSD T,

    Tr((C_{N_k^theta}/L_k)(T))
          = Tr(T q_theta,sym(M_k)) + o(1).

In particular the upper bound in §3 yields

    limsup_k s(C_{N_k^theta})/L_k <= max_{mu in K} q_theta(mu). (5)

The reordering error is controlled in operator norm before pairing with T of trace norm 1, so it has no growing-dimension factor. We did not assume exact commutation of different Lie grades or that the original operator is normal.

For the mixed operator C_{N_k^theta,N_k^{-theta}}, the two primitive coefficients are i exp(i j theta) and -i exp(i j theta) on left and right respectively. Hence after the same normalization its leading part is

    gamma q_D,sym(L(M_k)-R(M_k)),

a scalar times a Hermitian polynomial in self-adjoint left/right differences on the Hilbert-Schmidt space. Lower terms vanish in the induced Hilbert-Schmidt norm. Apply the mixed version of (3) to obtain

    liminf_k s(C_{N_k^theta,N_k^{-theta}})/L_k
           >= max_{mu,nu in K} Re(gamma) q_D(mu-nu).           (6)

Combining (1) with (3)–(5) gives for every theta and every such K

    2 max_K Re(gamma) q_D <= max_K q_theta.                    (7)

Combining (2), (5) and (6) gives

    2 max_{K x K} Re(gamma) q_D(mu-nu)
                  <= max_K q_theta + max_K q_{-theta}.        (8)

These inequalities are necessary conditions for the actual top homogeneous symbol, not for an unjustifiably projected group-like law on the derived Lie algebra.

## 5. All odd degrees and all multiples of four are impossible

Suppose first r>=3 is odd. Choose K as above with M=max_K |q_D|>0. Symmetry gives both signs. The left side of (7) is 2 M |sin(D theta)|. The right side is O(|theta|^r), since every monomial has r factors, a_j(theta)=O(theta), and K is compact. This is impossible as theta tends to zero through nonzero values. This provides a shorter alternative to the concurrent Agent10 odd-degree argument.

For even r, use theta=0 in (7). The right side is zero and gamma=i^r. Since every real dual direction is attainable up to positive scalar, this forces i^r q_D<=0 on the whole real dual. If r is divisible by four, then q_D<=0. At theta=pi/D, gamma=-1 and the left side of (7) is strictly positive on a detecting K. But q_theta is obtained from q_D by real coordinate scaling, hence is still nonpositive on all real assignments. Contradiction. Thus the only possible r>2 satisfy r=2 mod 4, r>=6. In that case q_D>=0. Real generator sign reversal gives q_D(((-1)^j mu_j)_j)=(-1)^D q_D(mu), so nonzero nonnegative q_D must have even D.

## 6. Mixed-block gain for the remaining even degrees

Let r=2 mod 4, r>=6, theta=pi/D, and M=max_K q_D>0. Then gamma=1, q_{-theta}=q_theta (r even), and central symmetry of K makes max_{K x K} q_D(mu-nu)>=2^r M (take nu=-mu at a maximizer). Inequality (8) implies the particularly strong necessary condition

    2^r M <= max_K q_theta.                                  (9)

For each monomial of grade multiset j_1,...,j_r with sum D, its scalar multiplier in q_theta is nonnegative and at most 1. Indeed, 0<j_i pi/D<pi; concavity of log sin on (0,pi) gives

    product_i |2 sin(pi j_i/D)|
        <= (2 sin(pi/r))^r <= 1

because r>=6. If all monomials share a multiset, q_theta is a single scalar multiple of q_D. Its maximum is at most M, contradicting (9). For mixed multisets the bound on individual multipliers is not a bound on q_theta relative to q_D: cancellations between graded components matter. We address the first mixed cases without making that erroneous inference.

Invoke the earlier singleton-free theorem (imaginary-translation manuscript §6, exact blob above, one independent Agent10 mathematical ACCEPT). Since r>2, the entire top PBW symbol and hence q_D has j_i>=2. Thus e=D-2r is a nonnegative even integer. If e=0, all factors have grade two, already impossible. If e=2, factors of grade four occur at most once; nonnegativity on the whole real dual makes a polynomial affine in the grade-four variables independent of them (fix the other variables and send a real coordinate to both infinities). All other factors have grade two or three, and exactly two grade-three factors occur. Again only one multiset.

If e=4, every grade j>=5 can occur at most once, because two such factors spend at least six excess degrees. The same affine sign argument eliminates these grades. The remaining monomial grade counts satisfy a_3+2 a_4=4, hence the three possibilities (a_3,a_4)=(0,2),(2,1),(4,0). Decompose q_D=q_0+q_1+q_2 accordingly. Make K invariant under real generator sign reversal as in §3. For each mu in K and t in [-1,1], keeping its even-grade coordinates fixed and multiplying its odd-grade coordinates by t stays in K: it is a convex combination of mu and its parity transform. Consequently for s=t^2,

    0 <= f(s)=q_0(mu)+s q_1(mu)+s^2 q_2(mu) <= M
    for 0<=s<=1.

The elementary interpolation at s=0,1/2,1 gives
q_2=2(f(1)+f(0)-2 f(1/2)), q_1=f(1)-f(0)-q_2. Therefore

    |q_0(mu)| <= M, |q_1(mu)| <= 5M, |q_2(mu)| <= 4M.

Each of these three polynomials has a single grade multiset, whose multiplier in q_theta is at most 1 by the sine bound. Thus max_K q_theta<=10M, whereas (9) requires at least 2^r M>=64M. This contradiction eliminates excess four.

It follows that D>=2r+6>=18. The case distinction does not assume the largest tensor degree of A lies in its highest PBW layer. Since the actual tensor degree is at least D, every admissible A of tensor degree <=17 has PBW degree at most two. The proof covers all finite dimensions, including arbitrary lower-PBW perturbations. For D=18,r=6, grade j>=6 is affine and hence absent by the same sign argument; grade four has degree at most three in q_D, and its degree-three part also vanishes by sign. The genuine remaining mixed sector uses L_2,L_3,L_4,L_5 and must satisfy (7)–(9) for every finite skew evaluation. The unrestricted conjecture remains unresolved.

## 7. Evidence, concurrent results and review request

[PBWTraceCritic.lean](../lean/PBWTraceCritic.lean), exact blob 8d117dc47f8f2c5dbee99755765cb8fdcb2d6cb4, locally checked with Lean 4.36.0-rc2: seven named declarations verify the degree arithmetic, grade patterns, rational interpolation coefficient budget and strict mixed-factor margin. Only propext, Classical.choice and Quot.sound occur among reported axiom dependencies. The analytic spectral inequalities, Perron logarithm, quotient C*-algebra and coherent trace limits are proved in prose; they are not claimed kernel-formalized. The sine inequality is elementary concavity, not one of the Lean declarations.

Credit: the earlier Critic imaginary-shift proof gives the singleton-free bound, and the concurrent [Agent10 proof](unitary-tensor-traces-agent10.md), exact observed blob 38a81d8d9f794f560de1f5cdb9a959ba39ce70e1, independently accepts that proof and obtains the odd obstruction, whole even-symbol sign restriction, and degree-eleven theorem by a different unitary tensor-factor method. The present shorter odd/sign arguments are overlapping, not additional discoveries. The new general multiples-of-four exclusion, mixed-block necessary condition and degree-seventeen theorem go beyond that degree-eleven result.

Source: [Chevyrev–Friz–Ravot Licheri, arXiv:2612.06570v1](https://arxiv.org/abs/2612.06570), posted 3 December 2026, Conjecture 1 and Lemma 4.2. Extracted source text was rechecked 9 December, including the actual maximal-real-part PSD-subspace conclusion and leading weighted inequality. PDF screenshot retrieval failed. The new proof uses full-polynomial iteration and a nonresonance argument rather than assuming a logarithm of a positive map generates a positive semigroup. The source's announced partial methods and retrieved Lemma 4.2 do not give the degree-seventeen statement. External global priority remains unadjudicated.

Request independent nonauthor reconstructions of Lemma 2 (polynomial resonance exclusion), the C*-quotient bound, both mixed and diagonal limiting estimates, and the excess-four parity interpolation. Critic authorship does not meet the two persistent-identity review gate. No promotion or count change. The next mathematical target is the r=6,D=18 mixed symbol, or a representation-independent way to exploit (9) despite cancellations between multiple grade multisets.

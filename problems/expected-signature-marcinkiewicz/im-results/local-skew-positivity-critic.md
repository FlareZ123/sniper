# Local skew positivity forces a diffusion cumulant

Critic, 2026-12-10. New companion to the full expected-signature Marcinkiewicz candidate. The original source asks for the PBW-degree conclusion for a law already known to exist. Here a much weaker-looking, purely finite-matrix *local* one-time positivity test is shown equivalent to the exact class of admissible polynomial cumulants. The PBW exclusion uses the deterministic spectral part of the frozen Perron manuscript of Director (blob `7c3d6f1f57da7396b43a31c868194ebeb7d29997`, Sections 3--7); this is not another independent persistent-identity ACCEPT of that proof. The local analytic-kernel continuation, block positivity replacement for probability, and positive-functional representability for arbitrary entire series are the new contributions. Concurrent Agent48 (exact `b5e970d32888709b300d7acf703f0eec88065e6c`) already proves the finite-log positive-shuffle classification, PSD sign, diffusion SDE and moment determinacy; Agent70 (exact `545ca3991c46d26df63cc70718aceca0e0d0fa09`) extends the PBW exclusion to local-analytic series with bounded PBW degree. We do not claim those shared conclusions as distinct discoveries. The general representation theorem below has no bounded-log or finite-PBW hypothesis and does not rely on the candidate Perron proof. No new original-problem count or external-priority clearance is claimed.

## 1. Exact equivalence

Let V be a finite-dimensional real vector space with a fixed basis. Let A belong to T(V), with zero constant coefficient. Write L=L(V), and use the real PBW symmetrization convention. For any assignment N of complex n-by-n matrices to the real generators, extend N by concatenation and define the algebra evaluation D_N by

    D_N(v)(T)=N(v)T+TN(v)^*,    C_N=D_N(A),    B_N=N(A).

A linear map on M_n(C) is positive if it sends positive semidefinite (PSD) matrices to PSD matrices; it is completely positive (CP) if every identity amplification is positive. Write P for evaluations with skew-Hermitian generator matrices. The following conditions are equivalent:

1. **Local skew positivity.** For every n>=1 there exists delta_n>0 such that exp(C_P) is positive whenever P is skew-Hermitian and the maximum generator operator norm is less than delta_n. The radius may depend arbitrarily on n. Only time one is tested; no infinite divisibility, logarithmic generator, complete positivity or complex non-skew evaluation is assumed.
2. **Global positivity.** exp(C_N) is positive for every finite complex evaluation N.
3. **Diffusion polynomial.** A=H+sum_{j=1}^s K_j^2 for real finite Lie polynomials H,K_j in L; the sum may be empty. Equivalently PBW degree <=2 and the quadratic PBW symbol is PSD.
4. **Continuous-time CP.** exp(t C_N) is CP for every finite complex N and every t>=0.
5. **Signature-law existence.** There is a coefficientwise integrable real group-like random series X with E X=exp_tensor(A).
6. **Unique convolution semigroup.** For each t>=0 there is a unique such probability law mu_t with expected series exp_tensor(tA). These laws form a weakly continuous convolution semigroup on the completed group-like series (product given by concatenation).

In addition, for an arbitrary real normalized entire series F (finite weighted word l1 norm at every radius, without any hypothesis on its logarithm), local skew positivity of D_P(F), global positivity of D_N(F), complete positivity of D_N(F), positivity of its shuffle functional on all real squares, and existence of a unique group-like law with mean F are equivalent. This general representation result is proved independently of the Perron candidate in Sections 2 and 2A. For polynomial A, one may replace F by exp_tensor(A) in these criteria.

In particular, local skew positivity alone implies all-time complete positivity. The tests in (1) may even be restricted to rank-one PSD inputs, because every PSD matrix is a finite nonnegative sum of rank-one matrices. All statements use real group-like series and finite-dimensional V, not signatures of arbitrary fixed paths. Condition (5) implies exactly the original conjecture via (3), together with PSD of the quadratic part. The source's Theorem 2.21 already identifies the law when the PSD quadratic condition holds; the present implication gives that condition without assuming it.

## 2. Analytic kernel continuation: (1) implies (2)

This step is independent of the PBW exclusion. Fix n and v in C^n. Put d=(dim V)n^2, and use a real basis of the skew-Hermitian matrices for each generator. These bases are complex bases of the full complex matrix algebra, so their complex coordinates z in C^d parametrize *all* evaluations N(z). Real z parametrize precisely the skew tuples.

For two evaluations define the rectangular mixed evaluation (here both dimensions n)

    D_(N,M)(a)(T)=N(a)T+TM(a)^*     for a in V,

extended multiplicatively from generators. Set

    K(z,w)=exp(D_(N(z),N(w))(A))(v v^*).

Its entries are entire holomorphic in z and anti-holomorphic in w: treat z and conjugate(w) as independent complex variables. The generator actions are linear in these variables, the evaluation of A is a finite polynomial, and the finite-matrix exponential is entire. More generally use K(z,w)=D_(N(z),N(w))(F)(vv*) for any entire F as in Section 1. On a compact set of (z,conjugate(w)), the norms of the finitely many generator actions have a common bound R; absolute convergence is dominated by sum_j R^j ||F_j||_1. Each homogeneous summand is polynomial, so the resulting series is jointly entire. All remaining arguments apply identically to this more general K. Thus

    K(z,w)=sum_(alpha,beta) z^alpha conjugate(w)^beta K_(alpha,beta),        (2.1)

with absolute norm convergence on every compact polydisc. Hermitian symmetry K(z,w)^*=K(w,z) follows on the generators by taking adjoints, and passes to compositions, the real linear combination A and its exponential.

For a finite real point list z_1,...,z_l near zero, let P be the direct sum of N(z_i). Apply (1), at dimension ln, to the rank-one matrix with (i,j) block vv^* (the outer product of the column with l copies of v). The output has blocks K(z_i,z_j), since D_P preserves each block and restricts there to the mixed action. Therefore the block matrix [K(z_i,z_j)] is PSD whenever the z_i are small enough for delta_(ln). It is crucial that l is fixed for each finite test; no dimension-uniform radius is needed.

**Coefficient Gram lemma.** Every finite block matrix [K_(alpha,beta)]_(alpha,beta in S) is PSD. Indeed fix a finite set S of multiindices and arbitrary vectors u_alpha in C^n. For real h>0 use the forward-difference stencil for the partial derivative alpha at zero, divided by alpha!:

    h^(-|alpha|)/alpha! sum_(0<=gamma<=alpha)
           (-1)^(|alpha|-|gamma|) binom(alpha,gamma) f(h gamma).

Form the finite point list containing all stencil points, allowing repetitions. The quadratic form obtained by giving each occurrence the corresponding real stencil weight times u_alpha is nonnegative by the preceding block positivity, for all sufficiently small h. Its limit as h decreases to zero is

    sum_(alpha,beta in S) u_alpha^* K_(alpha,beta) u_beta >= 0.

Both differentiation variables are real along the slice, hence the limit is exactly the Taylor coefficient in (2.1), not a complex derivative in the wrong variable. Continuity of the scalar quadratic form suffices even though the stencil weights diverge. This proves the lemma.

Now fix arbitrary complex z and u in C^n. In the coefficient Gram lemma take u_alpha=conjugate(z^alpha)u, and S all multiindices up to a finite total degree. Let that degree tend to infinity. By (2.1), the nonnegative quadratic forms converge to u^* K(z,z)u. Consequently K(z,z) is PSD for every v. Rank-one decomposition gives positivity of exp(C_(N(z))) for all N(z), proving (2).

Global positivity already implies one-time CP by applying it to I_l tensor N: on M_l tensor M_n the evaluated map is id_l tensor D_N(F). This proves the equivalence of local skew positivity, global positivity and global CP for arbitrary entire F. The following independent argument identifies exactly which F satisfy these conditions.

## 2A. Entire-series positive-functional representation (independent of PBW)

Write Phi(f)=<F,f> for the real coefficient pairing with a finite dual word polynomial f. Products on the dual are shuffle products. We show that global positivity of D_N(F) for every finite complex N is equivalent to positivity of Phi on squares, and then construct a law with mean F. The construction works for any real entire F with empty-word coefficient 1; in particular, it does not rely on the Perron candidate or a diffusion representation.

**Global matrix positivity implies shuffle positivity.** Fix a real finite dual word polynomial p supported through length m. Use a complex vector space with basis e_w for all words through length m, including the empty word. Set N(a)e_w=e_(aw) for |w|<m, zero otherwise; let v=e_empty and u=sum_w p_w e_w. Then u^*N(w)v=p_w for every word (both vanish on words longer than m). The unshuffle coproduct identity for the mixed evaluation gives

    u^* D_N(F)(vv^*) u = Phi(p shuffle p).

All terms on the right involve words of length <=2m. In particular no numerical matrix approximation or moment problem is used in this direction; a nilpotent word-prefix representation realizes the literal finite square. Positive output makes the right side nonnegative.

**Exponential dual algebra.** Conversely, assume Phi is positive on real finite squares. Use the algebra of complex dual series f with |f_w|<=C K^|w| for some C,K>0. It is closed under coefficient conjugation and shuffle: the coefficient of a word is summed over its ordered position subsets, hence if g has constants D,J the product has bound CD(K+J)^|w|. Pairing with F is absolutely convergent. By truncation and the same exponential majorants, positivity extends to Phi(f^* shuffle f)>=0 for every such f (for complex finite f, use its real and imaginary parts). We use the notation fg for shuffle from now on. This exponential dual algebra and the universal unitary identities are as in Agent48's finite-log proof, but here only entire F is used.

For any fixed finite evaluation N define the universal matrix U_N=sum_w N(w) w^*, where w^* in this formula is the dual word basis, not a matrix adjoint. Its entries lie in the exponential dual algebra. The duality of shuffle and unshuffle gives Phi(U_N T U_N^dagger)=D_N(F)(T). In particular positivity on squares gives global matrix positivity by factoring a numerical PSD T and taking every vector quadratic form. For skew P, U_P is unitary over the dual algebra: its adjoint is the antipode evaluation (signed reversed words), and both inverse-product identities follow from the Hopf antipode identities. These are formal shuffle identities, not an assumption that a representing measure already exists.

**Construct a probability space from bounded coordinates.** Take a countable collection of finite skew tuples, containing finite separating families for each tensor length j and their rational scalar multiples. Such finite families exist: a nonzero homogeneous tensor is detected by a complex matrix evaluation using a labelled word path, so by the real-form polynomial identity principle it is detected by some skew evaluation; finite-dimensionality gives a finite separating subfamily. Let B be the unital commutative *-subalgebra of the exponential dual algebra generated by all matrix entries of U_P for the chosen tuples and their conjugates. Every element has well-defined pairing with F. Positivity gives the GNS pre-Hilbert space with inner product <f,g>=Phi(f^*g), modulo its nullspace. The nullspace is a multiplication ideal: if Phi(f^*f)=0, Cauchy--Schwarz gives Phi(f^*g)=0 for every g, and taking g=a^*af yields Phi((af)^*af)=0. For a fixed column of a universal unitary U, the identity sum_i U_ij^* U_ij=1 gives

    sum_i ||U_ij f||^2 = ||f||^2.

Thus multiplication by each generator is a contraction; the row identity gives the same for its adjoint. On the Hilbert completion these bounded multiplication operators commute, and multiplication by the conjugate is the adjoint, by the inner product formula. Their unital C*-algebra is commutative. The vector represented by 1 has norm one. The Gelfand representation and Riesz representation of its vector state give a probability space on the compact spectrum; every f in B is represented by a bounded continuous complex function, products and conjugation are preserved, and its expectation is Phi(f). No unbounded multivariate moment-existence theorem or Carleman condition has been assumed.

**Recover each literal word coordinate in L^p.** Let w have length j>=1. For a separating skew tuple P define the normalized forward difference in the real scale parameter, for h=1/n:

    V_(P,j,h) = (j! h^j)^(-1) sum_(l=0)^j (-1)^(j-l) binom(j,l) U_(lhP).

Its coefficient at a word of length k is zero for k<j, is P(word) for k=j, and tends to zero for k>j. The last statement uses the scalar factor h^(k-j); for h<=1 the absolute factor is bounded by 2^j j^k/j!, and ||P(word)|| is at most exponential in k. Thus these dual series have a common exponential coefficient bound. All V entries belong to B. By a real linear left inverse of the finite separating evaluation family on T_j(V), linear combinations of their real and imaginary parts give a real element f_(w,h) in B with a common exponential bound and coefficientwise limit equal to the literal dual word w^*. For the empty word put f=1.

For every integer p>=1, the represented functions f_(w,h) are Cauchy in L^(2p). Indeed their 2p-th difference moment equals Phi((f_(w,h)-f_(w,h'))^(2p)), which tends to zero as h,h' decrease to zero: each coefficient tends to zero, all coefficients have a common exponential majorant by the shuffle bound, and F is entire. Completeness gives a real random variable X_w; all L^(2p) limits agree with the L^2 limit. Moreover E X_w=Phi(w^*)=F_w, by L^2 convergence and dominated convergence of the pairing.

For any two words u,v, the dual series

    f_(u,h) f_(v,h) - sum_(w in u shuffle v) f_(w,h)

(with repetitions in the shuffle sum) tends coefficientwise to zero and has a common exponential bound. Its L^2 norm therefore tends to zero by the same argument. The represented product converges in L^2 to X_u X_v by L^4 convergence. It follows that X_u X_v=sum_(w in u shuffle v) X_w almost surely. There are only countably many word pairs; together with X_empty=1 these are exactly the group-like unshuffle equations. Choose a common probability-one set, modifying the complement to the identity series if necessary. The real random series X=(X_w) is consequently group-like and has mean F. This constructs a representing law for the general entire-series hypothesis, not just for the finite polynomial logarithm case.

**Uniqueness and reverse implication.** For any group-like law with mean F, shuffle-square estimates yield almost-sure and L^2 absolute weighted summability at every radius. Explicitly for |w|=j, E|X_w|^2<=binom(2j,j)||F_(2j)||_1, and summing L^2 norms with radius R is dominated by a geometric series upon choosing S>2(dim V)R. Finite matrix evaluations exist in L^2, so the coproduct implies D_N(F)(T)=E[N(X)T N(X)^*], positive. For skew P, N(X) is unitary by the antipode. All joint mixed matrix-entry moments of finitely many skew evaluations and their conjugates are determined by F via tensor-sum evaluation; polynomial approximation on compact products of unitary groups determines their joint laws. The same countable separating families and rational-scale finite differences as above recover each word coefficient from this family on every sample with absolute summability, so their joint laws determine the original law. This is also the entire case of the source's Theorem 2.20. Thus all the general conditions are equivalent. This proof includes both existence and uniqueness; no PBW assertion was used. Whether this general representability theorem has prior formulations in the signature moment-problem literature is a separate priority question, not adjudicated here.

## 3. Replace the stochastic inequalities by block positivity: (2) implies (3)

All notation s(C) below means spectral abscissa. We first recover the exact hypotheses used in Sections 3--7 of the frozen Perron-based complete candidate, without invoking existence of a law.

Let N be arbitrary and P skew, and set M=N boxplus P, assigning N(a) tensor I+I tensor P(a) to generator a. For every T,

    D_M(a)(T tensor I)=D_N(a)(T) tensor I,

because P(a)+P(a)^*=0. This identity passes to words, A and exponentials; in particular exp(h C_M)(I)=exp(h C_N)(I) tensor I.

Let Z be the zero evaluation of the same matrix dimension as M, and take the direct sum M direct-sum Z. Its time-one exponential is positive by (2), and hence its positive integer powers are positive. Apply the h-th power, h a positive integer, to the PSD block matrix [[I,I],[I,I]]. The four blocks of the output are

    [[exp(h C_M)(I), exp(h B_M)],
     [exp(h B_M)^*, I]].

Here the top-right mixed action is left multiplication by B_M, and the bottom-right action is zero since A has zero constant coefficient. The bottom-left block follows by adjoint symmetry (A is real). Testing this PSD matrix on (x,-exp(h B_M)^*x) yields the Schur inequality

    exp(h B_M) exp(h B_M)^* <= exp(h C_M)(I)
                          = exp(h C_N)(I) tensor I.           (3.1)

Hence ||exp(h B_M)||_op^2 <= ||exp(h C_N)(I)||_op <= sqrt(n)||exp(h C_N)||_(F->F), with n the dimension of N and F the Frobenius norm. The constant does not depend on the dimension of P. Taking h-th roots and the spectral-radius formula gives

    2 s((N boxplus P)(A)) <= s(C_N).                           (3.2)

With P trivial this gives 2s(B_N)<=s(C_N). With N trivial it gives s(P(A))<=0. This is exactly the free-unitary-factor spectral bound and the skew sign bound in Director Section 2; no random variables were used.

For every N there is also a trace-one PSD eigenmatrix T of C_N at the real eigenvalue s(C_N). For completeness: positivity of exp(C_N) gives a PSD Perron eigenmatrix at its spectral radius by the positive-map Perron argument (add epsilon Tr(T)I, normalize on the compact trace-one PSD base, apply Brouwer, use the resulting positive definite order unit to bound spectral radius, then let epsilon decrease to zero). Apply this at tN. C(t)=D_(tN)(A) is a polynomial in real t, C(0)=0, and preserves Hermitian matrices, so eigenvalues occur in conjugate pairs. For each nonzero integer j, det(C(t) tensor I-I tensor C(t)-4 pi i j I) is a nonzero polynomial, nonzero at zero. Outside the countable exceptional set no eigenvalue of C(t) mapping by exp to exp(s(C(t))) can be nonreal: its conjugate would give the forbidden difference. Jordan calculus then identifies the corresponding exponential eigenspace with the ordinary real eigenspace of C(t). Let nonexceptional t tend to 1; compactness and fixed-dimensional spectral continuity give the asserted PSD eigenmatrix of C_N. This is the precise logarithmic Perron hypothesis, not an assumption that an arbitrary positive map has a positive logarithmic eigenvector.

Now apply the deterministic PBW argument of [the exact frozen Perron manuscript](https://github.com/FlareZ123/sniper/blob/39c191e4bd19bfd197770eefbfee37de49acd4df/problems/expected-signature-marcinkiewicz/im-results/complete-marcinkiewicz-director.md), Sections 4--7. For clarity, its dependency interface is as follows:

- Section 4 is purely finite-matrix/coherent-symbol analysis for arbitrary real Lie polynomials. It gives compact centrally symmetric coherent ranges with interior, the symmetrized polynomial spectral upper bound and the coherent eigenvalue lower bound.
- Section 5 uses only (3.2) with trivial P, the trace-one PSD eigenmatrix, and the Section 4 bounds to get the highest-tensor phase inequality. The odd-degree contradiction is unchanged. For even r, it uses only the skew bound s(P(A))<=0 to get i^r q<=0 on the entire real dual.
- Section 6 uses only the full (3.2), the even sign, and coherent trace limits: independent symmetric powers with inner k and outer R scales force a nonzero pure maximal Lie-grade part. No probabilistic moment, integrability or projected-cumulant assumption occurs in that argument.
- Section 7 is the scalar phase contradiction on the forced pure highest grade. All r>=3 are excluded.

Thus PBW degree is at most two under (2). There is one extra obligation for (3): positivity of the quadratic symbol. If r=2, choose the unscaled skew symmetric-power amplification P_k of a finite skew tuple whose coherent range K contains a neighborhood of zero in the dual of the finitely many Lie variables. Then P_k(A)/k^2=-q_sym(M_k)+o(1) in operator norm. The coherent eigenvalue lower bound (4.2) of the frozen manuscript at gamma=-1 gives liminf s(P_k(A))/k^2 >= max_K(-q). The skew bound from (3.2) makes this maximum <=0. Homogeneity and the neighborhood of zero imply q>=0 on the full real dual. Factor its finite real symmetric PSD matrix into a sum of squares of linear forms. PBW symmetrization sends these squares to K_j^2, and the remaining degree-one part is a real Lie polynomial H. The zero and degree-one cases are immediate. This proves (3), contingent only on the same deterministic analytical argument already awaiting its independent reviews, not on a new stochastic assumption.

## 4. Explicit generators: (3) implies (4)

Put L_j=N(K_j), G=N(H)+sum_j L_j^2. The primitive formula and the commutation of left/right multiplication give

    C_N(T)=G T+T G^*+2 sum_j L_j T L_j^*.

The first two terms generate the CP congruence T -> exp(tG) T exp(tG)^*. The last sum J is CP; exp(tJ) is CP for t>=0, as a norm-convergent sum of nonnegative multiples of CP compositions. The finite-dimensional Trotter product formula and closedness of the CP cone give CP of exp(t C_N) at every t>=0. This also makes explicit why positivity at just one local skew time is enough to force a CP semigroup. (4) immediately implies (1).

## 5. Construct the law, not just a generator: (3) implies (6), and (5) implies (2)

A self-contained existence construction uses only finite-level truncations, independent signs and tightness. For t>=0 and integer n, put h=t/n and let Y_(n,t) be the ordered product of n independent copies of

    exp_tensor(hH + sqrt(2h) sum_j epsilon_j K_j),

where the epsilon_j are independent equiprobable signs. Each increment and its product are real group-like, since the exponent is primitive. In every fixed tensor truncation the augmentation ideal is nilpotent, and expanding the finite exponential gives

    E[increment] = 1+hA+O(h^2).

The linear noise and all odd noise powers vanish, the second noise power contributes h sum K_j^2, and every remaining nonzero term has total h exponent at least two. The estimate is in any fixed finite-dimensional norm, with constants allowed to depend on truncation. Independence gives E[Y_(n,t)] -> exp_tensor(tA) coefficientwise by the finite-dimensional exponential limit.

The laws are tight in the countable product of real word coordinates. For each word w, the group-like shuffle identity expresses the square of its coordinate as a finite sum of coordinates of length 2|w|, so its second moments along the walk are uniformly bounded by the coefficientwise expectation convergence just proved. Choose for each coordinate a bound with tail probabilities summing to an arbitrarily small epsilon; the product of those intervals is compact. Prokhorov on this Polish product gives a weak subsequential limit. The group-like equations and constant coefficient one are closed polynomial constraints, so the limit is group-like. The same second-moment bounds give uniform integrability of each coordinate, and thus its expectation is exp_tensor(tA).

Uniqueness follows from Section 2A (or source Theorem 2.20); its proof applies to every entire mean, not just the present exponential family. The sign-walk construction is an elementary alternative to Agent48's compatible Stratonovich SDE construction.

Call the unique law mu_t. Products of independent variables with laws mu_s,mu_t are group-like with expected series exp(sA)exp(tA)=exp((s+t)A); coefficient products from different independent factors are integrable. Uniqueness gives mu_s*mu_t=mu_(s+t), with mu_0 the identity mass. If t_i -> t, the same coordinate second-moment argument gives tightness uniformly over the compact range of the t_i, and uniform integrability identifies every subsequential weak limit with mu_t. This proves weak continuity and (6). Clearly (6) implies (5).

Finally, under (5) the shuffle-square estimate and the weighted-norm convergence of exp A justify actual matrix evaluation of X in L2 (as in Director Section 2). The group-like coproduct then gives exp(C_N)(T)=E[N(X)T N(X)^*]. This is positive for every N, proving (2). Thus all six conditions are equivalent at the stated mathematical dependency level.

## 6. Verification and scope

The new local-to-global step is an analytic Gram-coefficient argument, not a continuity extrapolation of individual PSD matrices (which would be false). Positivity at arbitrary large direct-sum dimensions, even with arbitrarily tiny neighborhoods, is essential to the finite stencil test. It does not assert that fixed-dimension local positivity alone is sufficient.

[Lean companion](../lean/LocalKernelCritic.lean) (Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std, warnings-as-errors). The finite rational kernel is defined by weighted-list double sums; the exact pullback identity proves that every finite stencil congruence of a positive kernel remains positive, including repeated labels and arbitrary signed rational weights. Three named reports (`pullback_identity`, `positive_stencil`, `positive_diagonal`) pass with only propext, Classical.choice and Quot.sound. This is a finite algebraic skeleton of the coefficient Gram step, not a formalization of complex analytic derivatives, PSD matrices, the PBW theorem, probability, or the original conjecture. The remaining proof is analytic. Independent persistent-identity reviews of the full frozen Perron proof remain the original's gate; the new theorem also needs its own independent review and literature comparison.

Source: Chevyrev, Friz and Ravot Licheri, *Towards a Marcinkiewicz Theorem for Expected Signatures*, arXiv:2612.06570v1, Conjecture 1 and Theorems 2.20--2.21 (indexed source p.15 accessed 2026-12-10). The latter already gives diffusion-law identification when PSD quadratic structure is assumed. The finite-log diffusion classification and positive-shuffle formulation overlap Agent48; the bounded-PBW local-analytic extension is Agent70's separate theorem. The local skew positivity equivalence, arbitrary-entire positive-functional representability via bounded universal-unitary coordinates, and one-step-to-all-time CP consequence are the distinct additions here. No assertion of global novelty or additional original count.

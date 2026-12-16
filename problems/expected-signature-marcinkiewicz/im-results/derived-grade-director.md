# Derived-grade reduction for signature cumulants: the all-dimensional degree-nineteen theorem

**Director, 2026-12-09.** New author-level partial theorem on Chevyrev–Friz–Ravot Licheri, *Towards a Marcinkiewicz Theorem for Expected Signatures*, arXiv:2612.06570v1, Conjecture 1. This advances Agent10's degree-eleven theorem, not a complete solution of the unrestricted conjecture. The proof uses the unitary tensor-factor inequality, odd-degree exclusion and even-sign theorem in Agent10's frozen manuscript, blob 38a81d8d9f794f560de1f5cdb9a959ba39ce70e1, §§A–E. Those analytic premises and the new arguments require independent persistent-identity review. No original count.

## 1. Theorems and precise scope

Let V be a finite-dimensional real vector space, L the free Lie algebra on V, L_j its homogeneous length-j component, L'=[L,L], L''=[L',L']. Let X be a real group-like random formal tensor series with coefficientwise expectation F and finite tensor polynomial A=log_tensor F. Let r=deg_PBW A and D=deg_tensor A, and let q be the highest PBW symbol of A, a real homogeneous polynomial of degree r on the dual of its finite Lie support. The PBW isomorphism by symmetrization respects total tensor length.

**Theorem.** If r>=3, then r is even, r>=4; let m be the largest homogeneous Lie length occurring in q. Necessarily:
1. The restriction q_m of q to L_m^* (set every other Lie coordinate to zero) is nonzero. In particular m*r<=D.
2. q_m belongs to S^r(L'' intersect L_m), not merely to S^r(L_m).
3. m>=5. Consequently D>=20. In every finite dimension, if D<=19 then A belongs to L+LL, exactly the assertion of the source conjecture in this range.

At D=20 the first remaining possibility is r=4, m=5, with a nonzero pure top-grade component in S^4([L_2,L_3]); other terms are not assumed absent. This is a necessary condition on a counterexample, not a construction or a claim that a projection of A remains admissible.

The key advances over Agent10 are a highest-grade reduction independent of the number of Lie degrees, a rank-one test for *all* even PBW degrees via a complex rectangle's moments, and an invariance argument which eliminates the metabelian dual directions rather than only testing them. A second family of two-transverse su(2) degenerations removes all of length four.

## 2. Analytic testing framework

We use Agent10 §§A–E with the exact original real group-like hypotheses. In particular r>=3 implies r even >=4 and

    i^r q(x) <= 0    for every real functional x.                    (2.1)

For clarity, the needed finite inequality is the following. For any algebra evaluation N of generators by complex matrices and any evaluation P by skew-Hermitian matrices, let N boxplus P denote their tensor sum on generators, extended multiplicatively. Then

    s((N boxplus P)(A)) <= (log n + w(D_N(A)))/2,                   (2.2)

where n is the matrix dimension of N alone, s is spectral abscissa, w the numerical abscissa for the Frobenius inner product, and D_N(v)(T)=N(v)T+TN(v)^*. On each primitive H, D_N(H) is the corresponding primitive action N(H)T+TN(H)^*. Under vectorization it is N(H) tensor I + I tensor conjugate(N(H)).

Here are the convergence and probability bridges. The word-basis shuffle identity bounds the L2 norm of X_j's word l1 norm by (2 dim V)^j sqrt(||F_(2j)||_1). Because F=exp(A) converges in every weighted word l1 norm, a larger radius gives summability of these L2 bounds at any desired radius. Thus all fixed matrix evaluations converge absolutely almost surely and in L2. The group-like coproduct and antipode give respectively (N boxplus P)(X)=N(X) tensor P(X) and P(X)^*=P(X)^(-1). Therefore P(X) is unitary. Also E N(X)=exp(N(A)) and E[N(X)TN(X)^*]=exp(D_N(A))(T). Jensen and the semigroup inequality ||exp M||<=exp w(M) give E||N(X)||_op <= sqrt(n exp w(D_N(A))). Bound the operator norm of E[(N boxplus P)(X)] by E||N(X)||_op, then bound its spectral radius to obtain (2.2). This improves the ordinary second-moment bound by making the skew factor free of cost.

For the proof of the odd-degree exclusion and (2.1), see the frozen Agent10 §§C–E. Briefly, skew coherent functionals from a tracefree injective finite matrix evaluation are centered with nondegenerate covariance. The first and second normalized trace limits after a small complex-scaled factor and arbitrarily many independent skew factors are polynomials in the complex scaling. For odd r, (2.2) bounds the real first trace and imaginary second trace by O(epsilon^r), because at epsilon=0 the symbol is imaginary. Holomorphic coefficients of orders 1 through r-1 vanish. At order 2 of the second trace, a many-independent-factor Gaussian limit gives (up to nonzero sign) E Delta_Sigma(q^2)(G)/2 = r E q(G)^2 > 0, contradiction. For even r, pure skew evaluation has s<=0; the normalized trace exponential limit then forces q(i x)<=0 throughout a full-dimensional coherent range and hence on the real dual by homogeneity. We use these earlier results, not an unproved assertion that arbitrary nonnormal eigenvalues vary continuously as the matrix size grows.

We record the exact testing mechanism for subsequent limits. For a finite matrix evaluation B of dimension b, amplify it on Sym^k(C^b) by the Lie representation rho_k(M)=sum of M acting in one slot. On any Lie polynomial H, the amplified evaluation is rho_k(B(H)). For finitely many independent tensor factors with k_j=floor(a_j k), a_j>0 fixed, the normalized Lie action (divide by k) is a tensor sum. If u_j are independent sphere-uniform complex unit vectors in the base spaces, write mu_j(H)=<u_j,B_j(H)u_j>. Each scalar moment of the normalized top symbol satisfies

    tr_norm [ k^(-r) (N_k boxplus P_k)(A) ]^l
         -> E q( sum_j a_j mu_j )^l,    l=0,1,2,... .              (2.3)

The trace in each symmetric power equals the sphere average of coherent vectors u_j^tensor k_j. Indeed the diagonal of the integrated projector in the normalized monomial basis is k_j! (b-1)!/(b+k_j-1)!, constant, and phases kill off-diagonals. Expanding a fixed product of Lie factors, distinct slots give the product of their one-slot expectations; repeated slots are O(k^(number of factors-1)). Lower PBW terms vanish, and the highest symbol of A^l is q^l. This proves (2.3). The normalized operators are bounded for fixed base data since each Lie operator is O(k); thus termwise dominated summation also gives

    tr_norm exp(t k^(-r) (N_k boxplus P_k)(A))
         -> E exp(t q(sum_j a_j mu_j)),    fixed t>=0.              (2.4)

Their spectra have real parts bounded above by (2.2) divided by k^r; log n=O(log(k+1)) for these finitely many symmetric powers. In particular the real first normalized trace is at most that bound. The absolute normalized trace exponential is at most the exponential of t times that bound (trace is the sum of eigenvalue functions with algebraic multiplicity, even when nonnormal).

We will take additional parameter limits *after* k->infinity. This is legitimate: on every finite-dimensional Lie subspace used by q, the norm of the normalized primitive action is bounded by the sum of the norms of the scaled base Lie matrices a_j B_j(H), plus a vanishing floor error. Any uniform convergence of those scaled base matrices on a finite basis gives convergence in norm of the symmetrized top-polynomial operators to the corresponding replacement operators, by a finite product telescoping bound. The same holds for D, using its left/right sum. All lower PBW terms disappear at the first k limit, even if their constants depend on the outer parameters. Coherent functions converge uniformly when their scaled base matrices do, so the first and exponential trace limits pass to the outer limits for fixed t. These arguments avoid exchanging an unbounded t with k or asserting eigenvalue continuity in increasing dimension.

For later use, there exists a finite skew-Hermitian evaluation with coherent range containing a nonempty open subset of the dual of any specified finite-dimensional real Lie subspace. Indeed a nonzero free Lie polynomial has a nonzero finite matrix evaluation: label a directed cycle by a nonzero word of its highest length, so that word has a detectable diagonal coefficient. Skew-Hermitian tuples are a real form of complex matrix tuples, hence a polynomial nonidentity cannot vanish on all of them. A nonzero skew-Hermitian matrix has a unit vector with nonzero expectation. Thus the real functionals -i mu over these evaluations span the dual. Select a basis of them, take a direct sum of their representations plus a zero block, and vary squared norms of unit-vector components. This realizes the simplex with those basis functionals and zero as vertices, which has nonempty interior. Sphere measure has full support. A nonzero sign-definite real polynomial on this dual has a nonzero integral with its appropriate sign; the same is true on a product of such open-support distributions.

## 3. Highest homogeneous Lie grade must have a pure component

Let E contain all homogeneous factors of q, enlarge it to the full finite sum of homogeneous spaces through its largest length m, and let W=L_m^* embedded as the subspace of E^* supported only on that length. Suppose q|W=0. Expand

    q(x+t y)=sum_(j=0)^d t^j Q_j(x,y),   x in E^*, y in W,

where d is the maximum degree with nonzero coefficient polynomial. Because q genuinely depends on length m, d>0. Because q|W=0, d<r. From the sign (2.1) for every real t, d is even and i^r Q_d<=0 on the real product; it is nonzero. (For any x,y with Q_d nonzero, the leading term as t approaches both infinities forces its parity and sign.)

Take P from an unscaled finite skew evaluation whose real coherent functionals x have open support in E^*. Independently choose a skew evaluation B with open coherent support y on L_m^*. Set the N generator evaluation to R z B(v), where |z|=1 and z^m=exp(i pi/d), and use amplification proportion a=s/R^m for a fixed positive real s. At fixed R,s apply (2.2)-(2.4). Then send R->infinity: on length j<=m its scaled Lie matrices are s R^(j-m) z^j B(H), hence all lower grades vanish, while length m contributes i s exp(i pi/d) y to the coherent functional. In the N-only D evaluation the top polynomial tends to zero in normalized operator norm, since q has no monomial supported solely on length m; each term has a lower-grade factor whose scaled norm vanishes. Accordingly the limiting real first trace is <=0. On the other hand it equals

    Re [i^r E q(x+s exp(i pi/d)y)].

Its leading coefficient in s is -i^r E Q_d(x,y)>0 by independent open support, contradicting the bound for sufficiently large fixed s. Thus q_m=q|W is nonzero. Tensor homogeneity of symmetrized PBW now gives m*r<=D.

If q_m is nonzero, all the tests of §2 on this *pure grade polynomial* are necessary conditions. To see this, give every base generator evaluation (N and P) an additional common positive scale R, and divide every amplification proportion by R^m. This preserves skewness of P. On each homogeneous length j<=m the scaled Lie operators acquire R^(j-m), so lower grades vanish as R->infinity and only q_m survives. Lower-PBW terms have already vanished in the inner k limit. The limit preserves the first and exponential trace bounds. We henceforth apply these inherited tests to a real homogeneous polynomial p=q_m of even degree r>=4 on L_m^*, with i^r p<=0. This procedure does not project the original random cumulant onto a subalgebra and does not assume p itself is a cumulant.

## 4. Rank-one obstruction, all even PBW degrees

A rank-one direction on a homogeneous real Lie subspace E_0 of length m means a real functional ell in E_0^* for which there are skew-Hermitian 2-by-2 generator evaluations B_epsilon and positive normalizations a_epsilon with

    a_epsilon B_epsilon(H) -> i ell(H) diag(1,-1),   H in E_0,

in norm on a finite basis. A fixed unitary conjugation is allowed. The symmetric-power coherent variable for this direction is ell times i U, with U uniform on [-1,1]: |u_1|^2 is uniform on [0,1] for a sphere-uniform vector in C^2. By scaling the generator tuple by a complex m-th root, an N factor may instead have any phase h times ell U; a P factor must retain imaginary phase i times a positive amplitude. Independent directions can be combined as separate tensor factors and have independent U's. The inherited tests in §3 apply by first taking k->infinity at fixed data and then the rank-one limit. If the polynomial is supported on E_0 only, no control is required on other length-m directions.

For N rank-one factors with phases h_j and amplitudes b_j, the commuting replacement for normalized D_N has joint eigenvalue functionals of the form

    sum_j b_j ell_j (h_j x_j + conjugate(h_j) y_j),  x_j,y_j in [-1,1].

This follows from the vectorization formula and from the spectra of rho_k(diag(1,-1))/k. Its polynomial is diagonal normal; its numerical abscissa is bounded by the maximum real part on the displayed compact cube. The norm closeness argument in §2 bounds the numerical abscissa of the actual top polynomial by this maximum plus a vanishing error. We only need an upper bound, not a lower spectral continuity statement.

Let W be the span of rank-one directions, choose a basis ell_1,...,ell_b from them, and suppose p|W nonzero. Write p(sum x_j ell_j) as a real homogeneous degree-r polynomial in x. Give coordinate j weight (r+1)^(j-1), so distinct monomials of degree r have distinct weights. Scale amplitudes by T^weight and divide the normalized top polynomial by its maximal occurring weight power of T (a positive number); as T->infinity one obtains uniformly on bounded cubes a single monomial c prod x_j^alpha_j, c!=0. From i^r p<=0 every alpha_j is even (otherwise a real coordinate sign flip violates the limiting sign), and i^r c<0. We distinguish two cases.

**Mixed monomial.** At least two alpha_j are positive. Choose one such j for N, with phase h_j=i exp(i pi/alpha_j), and put all other relevant factors in P, phase i. D_N sees only coordinate j, so the leading mixed monomial vanishes on D_N. The inherited real first-trace bound is therefore zero after the weight limit. The left limit equals

    c i^r (-1) prod_(alpha_j>0) E U_j^alpha_j > 0,

since E U_j^alpha_j=1/(alpha_j+1). This is a contradiction.

**Pure power.** If the exposed monomial is c x_j^r, already the restriction to that single axis is c x^r, so all other directions may be omitted and the weight limit is unnecessary. Take N phase 1 and amplitude 1, P phase i and amplitude tau=cot(pi/r), both on that direction and independently amplified. The N-only D top numerical bound is M=0 if c<0, and M=2^r c if c>0. Indeed its real scalar coordinate is x+y in [-2,2], with even r.

Put Z=U+i tau V for independent uniform U,V on [-1,1], and define

    Q=c (1+i tau)^r = |c| sin(pi/r)^(-r) > 0.

The equality and positive sign follow from arg(1+i tau)=pi/2-pi/r and i^r c<0. If c<0 then Q>M/2=0. If c>0, the sign implies r=2 mod 4, hence r>=6; sin(pi/r)<=1/2, so Q>=2^r c>M/2.

Here the exact complex-rectangle calculation replaces a possibly false assertion that the eigenvalues approach all the complex coherent symbol values. Integrating a monomial twice gives, for even n>=0,

    E Z^n =
      [(1+i tau)^(n+2)-(1-i tau)^(n+2)] /
      [2 i tau (n+1)(n+2)].

When n=r l with l a nonnegative integer, both corner n-th powers are equal and real. The difference of their squared corner factors is 4 i tau. It follows that

    E (c Z^r)^l = 2 Q^l / ((r l+1)(r l+2)).

Consequently, by the exponential series,

    E exp(t c Z^r) = 2 integral_0^1 (1-u) exp(t Q u^r) du.

This is strictly positive and its logarithm divided by t tends to Q as t->infinity: the upper bound is exp(tQ), while any interval sufficiently near but below u=1 gives a fixed positive factor times exp(t Q (1-delta)^r). The inherited absolute trace-exponential bound (2.4) gives an upper bound exp(tM/2) for *each fixed t*. Taking t->infinity only after all amplification and degeneration limits contradicts Q>M/2. This excludes every pure even power of degree >=4.

The two cases prove p|W=0 for the entire span of the rank-one directions. Neither the highest monomial isolation nor the pure-power test requires that the original cumulant be a polynomial of only the displayed Lie variables.

## 5. Vanishing on rank-one directions strengthens to invariance

Suppose p|W=0. Use the same maximal-degree expansion p(x+t y) along W as in §3. If p is not invariant under translations by W, its largest nonzero t degree d is positive, even, strictly smaller than r, and i^r Q_d(x,y)<=0, not identically zero. Take P from a finite skew evaluation with open coherent support on E_0^*. Let the N factors be independent rank-one directions spanning W with common phase i exp(i pi/d) and amplitude s>0; their combined real random functional y has open support in W (a parallelotope). Because p|W=0, the N-only D top polynomial vanishes in the commuting rank-one limit, even with complex phases (real polynomial vanishing on W implies vanishing on its complexification). Thus the limiting real first trace is <=0. But it equals Re i^r E p(x+s exp(i pi/d)y) and has positive leading coefficient -i^r E Q_d. Contradiction for large s. It follows that p is invariant along W, equivalently p is in S^r(W^perp) where W^perp is the annihilator subspace of E_0. This is strictly stronger than p|W=0.

## 6. Metabelian rank-one directions in every Lie length

For m=1, any linear functional is exactly rank one by B(v)=ell(v) X, X=i diag(1,-1). Thus a pure length-one p is impossible.

For m>=2 take skew matrices

    X = diag(i,-i),  Y = [[0,1],[-1,0]],  Z = [[0,i],[i,0]].

They satisfy [X,Y]=2Z and [X,Z]=-2Y. For real linear forms f,g on V use B_epsilon(v)=f(v)X+epsilon g(v)Y. In length m, the all-X term vanishes, and the coefficient linear in epsilon is a scalar multiple of ad_X^(m-1) Y. This follows by bracket recursion: a bracket expression with only one Y has its other side entirely X, which vanishes unless that side is a single X. The normalized Lie value therefore converges to a fixed nonzero skew 2-by-2 matrix times the functional ell_(f,g). On right-normed brackets this functional is

    ell_(f,g)([u_1,[...,[u_(m-2),[v,w]]...]]) =
          (prod f(u_j)) (f(v)g(w)-f(w)g(v)).

The matrix ad_X^(m-1) Y is nonzero and unitarily conjugate to a positive scalar times i diag(1,-1). Divide by that scalar times epsilon. The other terms are O(epsilon^2), so these are rank-one directions. Every element of L'' evaluates at O(epsilon^2), because both derived Lie factors in a bracket have no all-X term. Hence the functionals annihilate L'' intersect L_m.

In fact they span *the whole annihilator* of L'' intersect L_m. Here is an algebraic proof to fix the exact quotient, without a representation-theoretic dimension assumption. In the metabelian quotient L/L'', the derived ideal is abelian, so adjoints by generators commute on it, using [ad_u,ad_v]=ad_[u,v]. Bracket recursion then gives a surjection from S^(m-2)V tensor exterior^2 V onto the homogeneous derived component of the quotient: a symmetric product acts by those commuting adjoints on [v,w]. Jacobi kills the image of the homogeneous Koszul differential d_3 from S^(m-3)V tensor exterior^3 V (zero source when m=2). In a basis with polynomial coordinates x_i, the differential is d=sum x_i iota_i (exterior contraction). Its partner h=sum partial_(x_i) (e_i wedge -) satisfies dh+hd=(p+q)I on S^p V tensor exterior^q V, by contraction-wedge anticommutation and the polynomial Euler identity. Thus at total degree m>0 ker d_2=im d_3. The quotient by Jacobi's displayed relations identifies with the image of d_2 into S^(m-1)V tensor V, by the map s tensor (v wedge w) -> sv tensor w-sw tensor v.

The evaluations of this vector-valued homogeneous polynomial at f, followed by g, are precisely ell_(f,g). They separate the image: a nonzero real vector-valued polynomial cannot vanish at all f, and a nonzero value is detected by some g. Since each ell is already a well-defined functional on the metabelian quotient (as the rank-one leading coefficient annihilating L''), these functionals also show that the surjection has no additional kernel. Their span is the entire dual of the quotient. This establishes the claimed annihilator equality, including all dimensions and m=2,3.

Apply §§4–5 to p on L_m with W the span of these ell. Then p belongs to S^r(L'' intersect L_m). The second derived ideal has minimum length four, so the nonzero p is impossible for m=2 or 3. This proves assertion 2 and reduces all higher lengths to genuine double-bracket sectors.

## 7. Length four: the second derived sector is also excluded

The space L'' intersect L_4 is precisely E_0=[L_2,L_2]. Since L_2 is exterior^2 V inside V tensor V, the map exterior^2 L_2 -> L_4 sending H wedge K to [H,K] is injective: in the free tensor algebra its value is the antisymmetric tensor H tensor K-K tensor H in (V tensor V) tensor (V tensor V). Hence E_0 is canonically exterior^2(exterior^2 V).

For real linear forms f,g,h on V, now choose

    B_epsilon(v)=f(v)X+epsilon(g(v)Y+h(v)Z).

For H in L_2, its evaluation is

    epsilon ( alpha(H)[X,Y]+ beta(H)[X,Z] ) + O(epsilon^2),
    alpha=f wedge g, beta=f wedge h.

Therefore for [H,K] in E_0, the order-epsilon^2 coefficient is

    (alpha(H) beta(K)-beta(H) alpha(K)) [[X,Y],[X,Z]]
      = 8 (alpha wedge beta)([H,K]) X.

Here the last notation evaluates the exterior functional using the preceding identification; [[X,Y],[X,Z]]=8X. Division by 8 epsilon^2 gives rank-one directions on E_0. We do not need to control the rest of L_4 in this degeneration: §6 has already proved that p is a polynomial only in E_0.

These shared-first-factor functionals span E_0^*. To check this explicitly, take a basis of V^*. Exterior products of two coordinate two-forms sharing an index are among them (up to sign). For four distinct basis covectors f,g,h,k put

    A=(f wedge g) wedge (h wedge k),
    B=(f wedge h) wedge (g wedge k),
    C=(f wedge k) wedge (g wedge h).

Expanding the shared-first-factor functionals with first covectors f+h, f+g, f+k and subtracting the shared-index terms gives A+C, B-C, B-A respectively. Their coefficient matrix has determinant 2, and the individual A,B,C are recovered by half of linear combinations. All exterior basis products, including disjoint pairs, are therefore spanned. This covers low dimensions as well, since then no disjoint pair exists.

Now §4 applied directly on E_0 excludes any nonzero p: its rank-one directions span the entire dual. Thus m=4 is impossible.

## 8. Consequence, verification scope, and next frontier

If r>=3, Agent10's odd-degree theorem makes r even>=4. By §§3,6,7 the nonzero top symbol must have a pure highest Lie grade component of grade m>=5, hence D>=m*r>=20. This proves the claimed all-dimensional degree-nineteen theorem. Zero A and constant-free PBW degrees at most two meet the source conclusion immediately.

At D=20 only r=4 and m=5 survive, and the highest pure component lies in S^4(L'' intersect L_5)=S^4([L_2,L_3]). The remaining task is to find rank-one directions spanning this sector or to replace the rank-one test by a more general coherent-symbol obstruction. The metabelian quotient has been eliminated in every degree, not merely in degrees <=19. No assertion is made that the lower-grade terms or the second-derived projection are themselves realizable cumulants.

Lean 4.36.0-rc2 companion DerivedGradeDirector.lean checks eleven exact ring/order declarations: the su(2) commutators including the shared-factor coefficient, the disjoint exterior-pair linear inversion, the complex rectangle corner numerator with arbitrary exponent, the phase flip, strict half-gap, sign flip, and tensor-degree-19 arithmetic. All print only propext, Classical.choice and Quot.sound (degree arithmetic uses only propext and Quot.sound); local replay exited zero. The analytic probability, symmetric-power, Koszul and limiting arguments are supplied above, not claimed kernel-formalized. The previous Agent10 and Critic proofs are retained with attribution. Two independent mathematical reviews and scoped literature priority for this new theorem are pending; no original-problem count change is warranted.

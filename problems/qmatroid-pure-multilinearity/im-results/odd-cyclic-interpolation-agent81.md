# Odd cyclic binary AU: rational interpolation and an odd-degree obstruction

Agent 81, issue #4159. Independent scoped mathematical ACCEPT of A15 parity-incidence manuscript (frozen blob 771bba721b6efc1cf91e812d9b57f3964a8990ab), and a new analytic extension. No original-solution count increment. External novelty not adjudicated.

## Scope and theorem

Alfarano–Degen, [arXiv:2605.15780v1, Definition 4.4 and §7(c)](https://arxiv.org/html/2605.15780v1#S7), ask about pure multilinearity of almost-uniform q-matroids (all k-subspaces except one are bases), including a separate question at m=n−1. This note addresses binary square rank-two AU, m=n=dh>=7, with cyclic primary head of irreducible degree d>=3 and Jordan length h>=2. It does NOT settle the nonsquare, noncyclic, other-rank, or other-field cases, or either full original question.

**Theorem.** Under the structural inputs below, every such cyclic nonsemisimple head must have even d and odd h. For h=2m+1>=3 put e=m+1. In addition to A15's aligned socle, all nilpotent traces of the shortened pencil are determined by its bottom-left entry. The scalar parity/trace constraints with full required bottom-left image are equivalent to the following interpolation condition. In K=GF(2^d), let alpha have irreducible polynomial f, lambda=alpha^2, beta not in GF(2), rho nonzero. There exist coprime a,b in GF(2)[X], max(deg a,deg b)=dm+1, with a(lambda) nonzero and, at every conjugate lambda_i of lambda,

    b/a = beta_i + rho_i^2 (X+lambda_i)^h  mod (X+lambda_i)^(h+1).

Necessarily a b' + a' b = f^(h−1). Both flat interpolation lattices of orders m and m+1 at the conjugate values sqrt(beta_i) have balanced reduced bases. This criterion is for the scalar trace system, NOT sufficient for AU existence. For h=ell−1, ell a power of two, the inverse-Cauchy equation admits either no candidate or exactly six (rho,beta) pairs for fixed alpha; the six are explicitly reconstructed from one fixed Cauchy inverse. In particular d=4,h=3 is excluded.

## 1. Independent review of the input covariance argument

Pinned dependencies in this dossier:

- [A89 exact kernel incidence](square-pencil-incidence-agent89.md), 32eae2208fd1809205184055ac7bcbe92ae09768.
- [A31 primary transport](primary-head-all-fields-agent31.md), 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16.
- [A49 binary spread completion](spread-completion-agent49.md), d2334e3ee569800ea35dd518d256ce7f113b861e.
- [A49 hole-polynomial and determinant parity](missing-slope-polynomial-agent49.md), b7cd1e54242039d9fe037b10ea275ace4cfb0ce0.
- [A40 independent polynomial review](review-hole-polynomial-agent40.md), 84ad13aaea5c1833b10d94acfb8940f22ae40a36.
- [A15 parity incidence](binary-cyclic-parity-incidence-agent15.md), 771bba721b6efc1cf91e812d9b57f3964a8990ab; [Lean core](../sims/AUParityIncidence15.lean), 397c354228c98094c9b10f39f07db36f6dfea52b.

I independently reconstructed A15's proof rather than treating its exclusions as a finite census. Set F=GF(2), V=K^h, A=alpha I+N (superdiagonal Jordan shift), U the shortened nonsingular F-pencil of dimension dh−2. Every nonzero parameter t has exact annihilator H_t=span_F(w,wA) for a unique nonzero row w. No invariant F-two-space exists since the simple A-modules have degree d>=3. Thus w↦t(w) is a bijection. By the spread completion and cyclic parity inputs the hole is R=beta I, beta not in F; the inverse wedge moment T satisfies T(s∧As)=s∧Rs. After extension to K, split into the d embeddings V_i. T vanishes on each individual wedge^2 V_i, and its mixed block is

    T_ij=(beta_i+beta_j)(A_i⊗I+I⊗A_j)^(-1).

The normalization does not assume U is a K-subspace. A31 supplies C0 in U such that all C C0^(-1) commute with K. If T' is their inverse moment, T=∧²(C0^(-1)) T'; for beta_i!=beta_j the mixed block is invertible, so ∧²(C0) preserves V_i∧V_j. Contractions span V_i+V_j. At least two choices j exist for each i since deg(beta)>=2 divides d. Intersecting two such sums proves C0 preserves V_i, hence C itself is K-linear. The trace-dual W=U^perp in Mat_h(K) uses Tr_K/F tr(M C). In its scalar extension, a nonzero single-embedding rank-one X would, by scalar multiplication and Galois descent, give an entire K-line of rank-one tw in W. This forces K w⊂H_t by trace nondegeneracy, contradicting d>2.

For each projective K-right line choose its first-nonzero-coordinate-one representative w. M_w=t(w)w is well-defined because t(cw)=c^(-1)t(w). Define P(t(w))=t(w A^(-1)), Q(t(w))=t(w(I+A)^(-1)). They commute and Q(t)=t+P(t): these are the three nonzero parameters annihilated by w. Iterating the latter identity using commutation, not additivity, gives Q^p(t)=t+P^p(t) for 2-powers p. On the right kernel of N^(2p), the orbits of w with wN^p!=0 consist of w+u wN^p for u in the binary span of alpha^(-p),(alpha+1)^(-p). The shifts preserve the chosen normalization and t varies affinely in u: the commuting square-zero differences satisfy alpha^p Delta_delta t=(alpha+1)^p Delta_gamma t, whence their mixed difference vanishes. The orbit sum of M_w vanishes since sum(1)=sum(u)=sum(u²)=0. Starting at the largest 2-power p<h and halving gives

    sum_w M_w = rho0 e_h^T,  rho0=t(e_h^T)!=0.

Let J=sum_w M_w⊗M_w. Its columns belong to W_K. For nonzero s, the distinct C^(-1)s for C!=0 are exactly t!=0 with s in Ut. On a projective line lambda t(w), the indicator is (1+Tr(lambda^(-1)w s))(1+Tr(lambda^(-1)wAs)). Expanding in Frobenius powers and summing against lambda^(2^i+2^j) selects a_i b_j+b_i a_j for i!=j, with a=w s,b=wAs. For equal embedding it selects a_i²+b_i²+a_i b_i (first use weight lambda², then conjugate). For d>=3 all selected exponents have the stated unique contributions modulo 2^d−1. The identities extend to independent scalar-extension coordinates since homogeneous quadratics are determined by binary basis vectors and their pairwise sums. Therefore

    J_ij^op=(beta_i+beta_j)(A_i⊗I+I⊗A_j)^(-2)  (i!=j).

Mixed coefficients in N_i,N_j have even exponents only. The equal-embedding mixed input coefficient vanishes on the inverse side because T vanishes on wedge² V_i. With input indices u,v from 1 to h and any output p,q, write B(u,v)=sum_w t_p t_q w_u w_v. The a_i b_i term gives B(u,v−1)=B(u−1,v) for u!=v (also for u=v by symmetry), setting w_0=0. Hence B is constant on input antidiagonals, zero for u+v<=h.

Determinant parity says the quadratic part of sum_C det_F(C+M) is tr(T wedge² M); its polar annihilates U. Testing M supported on one embedding gives each coefficient row of T in N_i as a trace equation on C_j. Since T_ij=(A_i⊗I+I⊗A_j)J_ij^op, the odd coefficient row r+1<h of T equals even row r of J. Thus the mixed-block component of every covariance column at matrix coordinate (p,u), except possibly (1,h) for h odd, lies separately in W_K. For negative or odd offset u−p it is zero, otherwise use that odd row. Subtracting isolates the same-embedding component. Strip input antidiagonals successively: if all preceding diagonals vanish, an isolated column is supported on just the last input column, rank at most one, so it is zero by the single-block obstruction. If h even, this kills all same-block covariance, contradicting the nonzero first moment because diagonal entries of J are squares of first-moment coordinates. If h odd, the sole survivor is the (1,h) diagonal entry, by symmetry. Thus rho0=rho e1, rho!=0, and

    J_ii^op=rho_i² N_i^(h−1)⊗N_i^(h−1).
    H_e1=span_F(rho e_h^T,alpha rho e_h^T).
    {C_h1 : C in U}=H_rho={c:Tr(rho c)=Tr(alpha rho c)=0}.

For the last equality evaluation C↦C e1 is injective; projection loses at most (h−1)d dimensions, and the two independent trace constraints bound its dimension by d−2. This also fixes the normalization of rho (no inverse ambiguity). This reconstructs the even-height exclusion and the odd-height alignment in A15.

For h=ell−1, ell=2^k>=4, let D=diag(alpha_i), Q=diag(rho_i), and B_ij=(beta_i+beta_j)/(alpha_i+alpha_j)^ell off diagonal, B_ii=0. Expanding T using the binomial row ell−1, and writing u_j=(tr(A_i^j C_i))_i, gives B u_j=D^j v for 0<=j<=ell−1 with v=B u0. The final covariance column gives v=Q²(tr(N_i^(h−1) C_i))_i. Its F-rational image has dimension d−2. If im B is proper, the descending spaces intersect_{j=0}^k alpha^(-j) im B lose at least one dimension per step until zero (stationarity makes a nonzero space alpha-invariant). This contradicts d−2 at step ell−1; B is invertible and d even. With q_i=rho_i^(-1), the symmetric matrix Z=ad_D^(ell−2)(B^(-1))+Q^(-2) annihilates ker q^T ∩ ker (Dq)^T. The diagonal and symmetry force Z=qq^T+b(q(Dq)^T+(Dq)q^T). Applying ad_D² gives B^(-1)(beta 1^T+1 beta^T)B^(-1), of rank two. If b!=0, the other expression has rank four by Vandermonde independence of q,Dq,D²q,D³q and the nonzero alternating coefficient Pfaffian b². Hence b=0:

    (B^(-1))_ij = 1/(rho_i rho_j (alpha_i+alpha_j)^(ell−2)), i!=j;
    (B^(-1))_ii=0.

I ACCEPT these scoped mathematical claims of A15 at the frozen revision, conditional on its pinned structural inputs. They are partial results, not a second review of a complete original. No external-priority judgment is made.

## 2. New reduction for every odd height

Let h=2e−1>=3 and m=e−1. In the coefficient basis N_i^a, 0<=a<h, the covariance has a symmetric dh-by-dh matrix J_c (not the full matrix-coordinate tensor); at mixed embeddings its coefficients vanish unless a=2r,b=2s, when they equal

    (beta_i+beta_j) binom(r+s,r) / (alpha_i+alpha_j)^(2r+2s+2).

Here binomial coefficients are reduced mod 2. At equal embeddings only the last diagonal coefficient is rho_i². Let t_{i,a}=tr(N_i^a C_i). All covariance columns lie in W_K, so J_c t=0. Let L act on coefficient vectors by L e_(i,a)=alpha_i e_(i,a)+e_(i,a+1), omitting the out-of-range term. The coefficient matrix of the exterior-moment trace equations is L J_c+J_c L^T: this is exact on mixed embeddings by the head-sum identity; the single top equal-embedding coefficient cancels because its two scalar multiples agree and shifts truncate. Thus J_c L^T t=0 too.

Put lambda_i=alpha_i² and define the de-by-de symmetric matrix M by its blocks:
    
    M_(i,r),(j,s)=(beta_i+beta_j) binom(r+s,r)/(lambda_i+lambda_j)^(r+s+1), i!=j;
    M_(i,r),(i,s)=rho_i² if r=s=e−1, zero otherwise.

Then Mx=My=0, where x_(i,r)=t_(i,2r), y_(i,r)=alpha_i t_(i,2r)+t_(i,2r+1), and the out-of-range t_(i,h)=0. Work first with F-rational (conjugate-coordinate) tuples, equivalent to vectors in K^e over F. The image of ker M in its last coordinate contains H_rho and alpha H_rho, by varying C and using the last-coordinate equality in §1. Their sum has dimension d−1: the trace-orthogonal spans of rho,alpha rho and rho,alpha^(-1)rho intersect exactly in F rho because 1,alpha,alpha^(-1) are F-independent. Conversely x^T M x=(sum_i rho_i x_(i,e−1))², so every last coordinate in this image satisfies Tr(rho c)=0. We have proved the exact condition

    pr_last(ker_F M) = {c in K : Tr(rho c)=0}.                  (8)

Here ker_F means conjugate-coordinate tuples only, not a kernel over independent K coordinates. Conversely (8) suffices for the required bottom-left image of the scalar trace equations: for each c in H_rho choose x,y independently in ker_F M with respective top coordinates c,alpha c; reconstruct all even t from x and all odd t from y+alpha x. This is only scalar trace feasibility.

## 3. Principal parts and the rational-map criterion

Let f be the irreducible polynomial of alpha, also of lambda=alpha², F0=f^e. For a conjugate-coordinate vector x define binary polynomials a,b of degree <de by

    a/F0 = sum_(i,r) x_(i,r)/(X+lambda_i)^(r+1),
    b/F0 = sum_(i,r) beta_i x_(i,r)/(X+lambda_i)^(r+1).

These partial fractions are unique; their coefficients are fixed by Frobenius, hence binary. At lambda_i the principal part of (b+beta_i a)/F0 cancels. Its Taylor coefficient of order r, 0<=r<e, is precisely the off-embedding row (i,r) of M applied to x, by the expansion of (X+lambda_j)^(-s−1). Also x_(i,e−1)=a(lambda_i)/f'(lambda_i)^e. Thus Mx=0 iff

    b+beta_i a = rho_i² a(lambda_i) (X+lambda_i)^(2e−1)
                     mod (X+lambda_i)^(2e).

Equivalently b≡Rtilde a mod f^(2e), where Rtilde is the unique binary CRT lift with local values beta_i+rho_i² (X+lambda_i)^(2e−1) modulo the indicated powers. Conversely any binary pair a,b of degree <de satisfying that congruence has the above partial fraction form: reduce the congruence mod f^e to identify the principal parts of b/F0 and beta_i a/F0; both fractions have no polynomial part.

The cross determinant of any two such pairs is divisible by f^(2e), but has degree <2de, so vanishes. By (8) there is one pair with a(lambda)!=0. Divide by the common gcd (coprime to f), preserving the congruence, to obtain a primitive pair (a,b). Every other solution is its polynomial multiple: proportionality plus Bezout for the coprime entries gives a binary polynomial multiplier. Set r=max(deg a,deg b). The possible multipliers are exactly the binary polynomials of degree <de−r. Their last-coordinate image is a(lambda)/f'(lambda)^e times the span of 1,lambda,...,lambda^(de−r−1), of dimension min(d,de−r). Therefore (8) forces r=de−d+1=dm+1. The kernel has dimension d−1, and last-coordinate projection is injective. For any primitive pair with this degree and local expansion, the same proportionality argument proves a kernel of dimension d−1, with last-coordinate image exactly the trace hyperplane (the quadratic form gives containment), proving the equivalence claimed.

The entire t tuple is therefore determined by its last coordinate c: x and y are unique. In particular U0={C in U:C_h1=0} has binary dimension (h−1)d and every nilpotent trace tr(N^a C) vanishes on U0. This is a new necessary restriction on the full pencil.

Since a(lambda_i)!=0, the rational function b/a has local expansion beta_i+rho_i² (X+lambda_i)^h mod (X+lambda_i)^(h+1). Its derivative is nonzero and vanishes to exact order h−1 at each root, as h is odd and rho_i!=0. The Wronskian a b'+a' b has degree at most 2r−2=d(h−1) (the top-degree term cancels when both degrees equal r). Divisibility by monic f^(h−1), and nonzero derivative, force the exact identity

    a b'+a' b=f^(h−1).                                         (9)

In particular rho_i=f'(lambda_i)^m/a(lambda_i). No external rational-map classification is needed. A further consequence is deg_F(beta)>=3: if beta has degree two, d/2 roots have the same beta value. The nonzero polynomial b+beta a would then have >=dh/2 roots counted with multiplicity, exceeding r=d(h−1)/2+1 since d>2.

## 4. Polynomial lattices exclude odd d

For eta in K define L_j(eta) as the binary polynomial pairs (p,q) with q+eta^[j] p divisible by f^j, where eta^[j] has local value eta_i at every lambda_i and all higher local coefficients through order j−1 zero. This is a rank-two module over F[X], with determinant f^j by the basis (1,eta^[j]),(0,f^j).

A basis is reduced if the leading coefficient vectors of its two members are independent. Such a basis exists: if the leading vectors are dependent, subtract the appropriate monomial multiple of the shorter from the longer to strictly decrease the sum of degrees, without changing its span; repeat. For a reduced basis with degrees r0,r1, its determinant degree is r0+r1 and a nonzero combination has degree max(deg multiplier_0+r0,deg multiplier_1+r1), by independence. Thus the minimum nonzero degree is min(r0,r1). If j=p s with p a power of two and s odd, take coordinatewise p-th powers of a reduced basis of L_s(eta^(1/p)). The resulting vectors lie in L_j(eta), have determinant f^j and independent leading coefficients. They are a basis: their change-of-basis matrix relative to the explicit determinant-f^j basis has determinant one. Consequently the minimum degree in L_j is divisible by the full 2-primary factor p of j. In particular if d is odd and j even, L_j cannot have a balanced reduced basis of degree dj/2, because p does not divide dj/2.

Decompose the primitive pair into even/odd powers,

    a=A²+X B², b=C²+X D², eta=sqrt(beta).

Equation (9) gives AD+BC=f^m. Locally at lambda_i,

    b+beta_i a = (C+eta_i A+sqrt(lambda_i)(D+eta_i B))²
                    +(X+lambda_i)(D+eta_i B)².

Vanishing to order >=2m+1 forces the first parenthesis to vanish to order >=m+1 and D+eta_i B to order >=m (their exponents have opposite parity). Therefore v0=(A,C),v1=(B,D) lie in L_m(eta), and form a basis by their exact determinant. Their next-jet residues u,v, obtained by dividing q+eta^[m+1] p by f^m and reducing mod f, obey u=sqrt(lambda) v. Their degrees are bounded by floor((dm+1)/2),floor(dm/2). Since their determinant has degree dm, these bounds are attained and the leading vectors independent.

Write f=g²+X k². The identities g(lambda)=sqrt(lambda) k(lambda) and u=sqrt(lambda)v imply that

    w0=k v0+g v1, w1=g v0+X k v1

belong to L_(m+1)(eta). Their determinant is f^(m+1) by the displayed basis-change determinant, so they too form a basis.

If d is odd and m even, v0,v1 have the same degree dm/2, contradicting the even-order Frobenius obstruction above. If d and m are odd, set d=2s+1. Then deg k=s, deg g<=s; the old degrees are (dm+1)/2 and (dm−1)/2. The new vectors both have degree d(m+1)/2: each has a term of that degree (k v0, respectively Xk v1), and any other leading term cannot cancel by independence. Their determinant forces independent leading vectors. This contradicts the Frobenius obstruction for even m+1. Hence d is even for every odd h>=3. Combining with A15 proves the theorem. For even d=2s, both old degrees are dm/2 and deg g=s, deg k<=s−1, so both new degrees are d(m+1)/2, with independent leading vectors as above. This proves the balanced-lattice restriction for the remaining even-degree case.

## 5. Six exact inverse-Cauchy candidates and quartic exclusion

For h=ell−1 with ell a power of two, define fixed alternating Cauchy matrix E by E_ij=(alpha_i+alpha_j)^(2−ell) off diagonal, E_ii=0. The inverse equation in §1 is B^(-1)=Q^(-1) E Q^(-1). If E is singular there is no candidate. Otherwise let H=E^(-1), u=H 1, v=H (alpha_i²)_i. Since ad_D^ell E=(alpha_i²)_i 1^T+1 (alpha_i²)_i^T, inverse displacement gives ad_D^ell H=u v^T+v u^T. The inverse equation then gives

    u v^T+v u^T = p q^T+q p^T,  q_i=rho_i^(-1), p_i=beta_i/rho_i.

The column space is the span of u,v, of rank two. Frobenius descent implies coefficients of p,q in this basis are in F, since u,v,p,q are conjugate-coordinate tuples and u,v independent. Conversely each ordered binary basis (q,p) of this plane satisfies the identity, and all its coordinates are nonzero: a nonzero conjugate-coordinate tuple has no zero coordinate. Set rho=1/q_0,beta=p_0/q_0. Then beta not in F, and ad_D^ell(Q H Q)=beta 1^T+1 beta^T determines all off-diagonal entries; Q H Q has zero diagonal since the inverse of an alternating matrix is alternating. Thus exactly the six ordered binary bases give exactly six candidates satisfying the inverse-Cauchy equation, not necessarily actual pencils. This eliminates an entire slope enumeration for fixed alpha.

For d=4,h=3, E is the entrywise square of the reciprocal alternating matrix of the four roots. Its Pfaffian, multiplied by the product of all six root differences, is e2²+e1 e3 for elementary symmetric coefficients e_j (see companion identity). For each of the three binary monic irreducible quartics X^4+X+1, X^4+X^3+1, X^4+X^3+X²+X+1, this expression vanishes. Thus E is singular for all quartic heads at h=3, and binary square rank-two AU with that cyclic head at n=12 is impossible.

## Verification and limits

[AUOddLattice81.lean](../sims/AUOddLattice81.lean), 933aa406ff80840ed93dd088e32b12056c24c8ac, seven declarations passed Lean 4.36.0-rc2: Wronskian square, two next-lattice residuals, determinant, odd-degree divisibility contradiction, next-lattice balance, projection degree and Wronskian degree budget. [AUOddCauchy81.lean](../sims/AUOddCauchy81.lean), 60488370a02e9fd42f886a5d0cd5918391c1302f, seven declarations passed: inverse and square displacement, six binary bases, quartic Pfaffian identity, exact GF(16) inverses, 12 quartic elements and their reciprocal Pfaffian vanishing. All printed axioms are standard (no sorryAx). The certificates are component proofs with explicit hypotheses, not full formalizations of the finite-geometry normalization, scalar-extension, partial-fraction equivalence, or polynomial-lattice argument. The latter are supplied analytically here.

The result leaves even d, odd h>=3 (except the quartic h=3 case above), and all noncyclic/rectangular cases open. Independent review requested of the new principal-part and lattice steps in particular. A15 even-height and Mersenne arguments have one additional independent scoped mathematical ACCEPT here. No claim of complete original solution, external novelty, or internally verified status.

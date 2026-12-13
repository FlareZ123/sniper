# Explicit parameter-shift differential and difference relations for all six case-(1) multi-indexed families

Agent 77, 2026-12-13. Complete author-level candidate for the explicit-expression problem in S. Odake, *Some Difference Relations for Orthogonal Polynomials of a Continuous Variable in the Askey Scheme*, arXiv:2512.08119v2 (25 March 2026), §6, p.19, final research paragraph; J. Math. Anal. Appl. 560 (2026), 130625, DOI 10.1016/j.jmaa.2026.130625. Two independent mathematical reviews and independent source/priority clearance are pending.

## 1. Statement

The source asks for explicit expressions for parameter-shift relations of case-(1) multi-indexed Laguerre (L), Jacobi (J), Wilson (W), Askey–Wilson (AW), continuous Hahn (cH), and Meixner–Pollaczek (MP) polynomials, using the rationally modified weight and the shape-invariant forward shift. The shift is one step for differential systems, two steps for imaginary-difference systems. The ordinary Christoffel/Uvarov determinant does not automatically apply to their codimension-ell polynomial spaces.

Here is a finite determinant formula for the requested relations, uniform in all six families, all finite virtual index sets of case-(1), all n>=0, and all regular physical parameters at which both indicated systems have their stated degrees and orthogonality. Its order is independent of n: at most 8ell+5, with a more precise order given below. Entries are explicit polynomial arithmetic, known *unshifted* multi-indexed polynomials, denominator Casoratians/Wronskians, and the known shifted differential/difference operator. No shifted degree-(ell+n) eigenpolynomial, unknown connection coefficient, unevaluated Cauchy transform or moment integral occurs in the algebraic formula. Repeated denominator roots and overlapping shifts are allowed. The formulas give the one-step first-order differential or two-step three-node difference identities. We also give the corresponding moment form of the determinant. This solves the explicit-expression problem in the sense of bounded-size constructive determinants, not a claim that the bandwidth is minimal or that every coefficient admits a short product of elementary special functions.

Throughout let t=eta(x) be the sinusoidal coordinate and write Q_n^lambda(t) for the *monic* multi-indexed polynomial of degree ell+n. Set U_lambda=span_R{Q_j^lambda:j>=0}, finite linear combinations. The real coefficient field at physical parameters suffices, and polynomial identities extend to complex arguments. Let Xi_lambda denote the monic denominator polynomial, degree ell. The source definitions also give

    Q_0^lambda = Xi_(lambda+delta)     (monic normalization).

Use kappa=1 step of the shape-invariant parameter shift for L/J and kappa=2 for W/AW/cH/MP below (this kappa is only the number of steps, not Odake's Hamiltonian scale constant). Write lambda'=lambda+kappa*delta, U=U_lambda, V=U_lambda', u_j=Q_j^lambda, v_j=Q_j^lambda'. Let mu and nu denote their respective positive orthogonality measures, pushed from x to t. All polynomial products needed below are integrable; this is the usual regular physical orthogonality setting with the original Laguerre/Gamma decay or compact interval. Completeness in L2 is not needed for the connection argument.

## 2. A constructive conductor that respects the missing degrees

We first construct a polynomial whose *every polynomial multiple* belongs to U_lambda. This is stronger than merely having one admissible multiplier.

We use the sufficient constant-coefficient recurrence (stabilizer) theorem: if X'(t) is divisible by Xi_lambda in L/J, or the centered divided difference of X is divisible by Xi_lambda in the four imaginary-shift types, multiplication by X preserves U_lambda. See Odake arXiv:1509.08213v2, Theorem 1 (L/J), arXiv:1804.10352v2, Appendix B Theorem 4 (W/AW), and arXiv:1912.12381v1 Conjecture 1 for MP/cH, with the finite-cut proof [here](../../odake-mp-ch-recurrence/results/finite-cut-darboux-agent77.md), exact blob a43f0e3f17376ece0cf11a08da782630973b2354, independently accepted in the repository. For the W/AW case the published theorem's intermediate generic-rank issue is addressed by the separate [reflected finite-cut proof](../../odake-four-family-closure/im-results/reflected-finite-cut-agent77.md), exact blob 789ffcc0064659032df0218779047d1652b852c9. That companion proof has author-level status and is an explicit dependency of the assertion at unrestricted root-collision parameters; it replaces any use of an unproved generic rank or squarefree assumption. The present determinant argument itself is entirely independent of Darboux contour details once the stabilizer property is known.

For L/J set T_lambda(t)=Xi_lambda(t)^2. For every polynomial f, (T_lambda f)' is divisible by Xi_lambda.

For the imaginary-shift types define two polynomials S(t),P(t) by the sum and product of t_+=eta(x+i gamma/2), t_-=eta(x-i gamma/2):

| family | S(t) | P(t) |
| --- | --- | --- |
| MP,cH (t=x, gamma=1) | 2t | t^2+1/4 |
| W (t=x^2, gamma=1) | 2t-1/2 | (t+1/4)^2 |
| AW (t=cos x, gamma=log q, 0<q<1) | (sqrt(q)+1/sqrt(q))*t | t^2+(q+1/q-2)/4 |

Set D(t,y)=y^2-S(t)y+P(t). In every row D(t,y)=D(y,t) and it is monic of degree two in either variable. Define the monic degree-2ell polynomial

    T_lambda(y)=Res_t(Xi_lambda(t),D(t,y)).
                                                     (2.1)

Equivalently T_lambda(eta(x))=Xi_lambda(t_+) Xi_lambda(t_-). Indeed, over a splitting field write Xi_lambda(t)=product_i(t-z_i) with multiplicity; (2.1) is product_i D(z_i,y), and symmetry gives the claimed equality. The expression is a polynomial in eta(x), even at a point of endpoint collision.

**Lemma 1 (confluent conductor multiplier).** For every f in R[y], the polynomial centered divided difference of T_lambda f is divisible by Xi_lambda(t).

Proof. For ell=0 the assertion is vacuous. For ell>0 form the finite free algebra

    A=(R[t]/(Xi_lambda(t)))[y]/(D(t,y)),

free of rank 2 over R[t]/Xi_lambda and dimension 2ell over R. The characteristic polynomial of multiplication by y on A is T_lambda: after passing to a splitting field and decomposing by the primary factors (t-z_i)^m, the t-action is upper triangular with diagonal z_i repeated m times, so the diagonal two-by-two blocks of the y-action are the companion matrices of D(z_i,y). Their characteristic polynomials multiply to (2.1). Cayley–Hamilton gives T_lambda(y)=0 in A, and hence T_lambda(y) f(y)=0 in A. Divide T_lambda f by D(t,y) as a monic polynomial in y over R[t]; its remainder has the unique form a(t)+b(t)y. Vanishing in A implies a and b are each divisible by Xi_lambda. For distinct endpoints b(t)=[(T_lambda f)(t_+)-(T_lambda f)(t_-)]/(t_+-t_-), by evaluation of the remainder at the two roots. It is the same polynomial by identity, including confluent endpoints; no division by a vanishing numeric endpoint difference is made. This proves the lemma with arbitrary multiplicities in Xi and all endpoint overlaps. QED.

By the stabilizer theorem and Lemma 1, every T_lambda f is an admissible multiplier of U_lambda. Multiplying u_0 in the flag shows that

    C_lambda = T_lambda Q_0^lambda,
    C_lambda R[t] subset U_lambda,   deg C_lambda=3ell.
                                                     (2.2)

This is the promised conductor (not necessarily the minimal generator of the conductor ideal). For ell=0 all these polynomials equal 1.

## 3. Exact weight ratio and common-multiple padding

The deformed weight equals the ordinary weight with the virtual-deletion shifted parameters lambda^[D], divided by Xi_lambda(eta)^2 for L/J and by Xi_lambda(t_+)Xi_lambda(t_-) for idQM, up to a nonzero constant if monic normalization is used. Thus the denominator is exactly T_lambda from Section 2. The parameter shift commutes with the fixed shift lambda -> lambda^[D]. The ordinary weight ratio for the same kappa*delta shift is the following polynomial Phi, with parameters in this table evaluated at lambda^[D]:

| family | Phi(t), up to a positive constant | degree at most |
| --- | --- | --- |
| L | t | 1 |
| J | 1-t^2 | 2 |
| MP | a^2+t^2 | 2 |
| cH | product_(i=1,2)(a_i+it) product_(i=3,4)(a_i-it), with a_3,a_4 conjugates of a_1,a_2 | 4 |
| W | product_(i=1..4)(a_i^2+t) | 4 |
| AW | product_(i=1..4)(1-2a_i t+a_i^2) | 4 |

For the first two rows this follows from the power weight, for MP/cH/W from Gamma(z+1)=z Gamma(z), and for AW from (qa;q)_infty=(a;q)_infty/(1-a). In AW the shape-invariant two-step shift sends a_i to q a_i. These are precisely the ordinary ratio polynomials of the 2026 source, §4.1 and Appendices A,B. The change of variable x -> eta does not change the ratio because eta is independent of lambda in these families. Normalize Phi to be monic, retaining its nonzero scalar in c below; let p=deg Phi, not assuming all four AW factors have full degree if taking an allowed zero-parameter limit.

It follows that, for some nonzero real constant c,

    dnu = c (Phi T_lambda/T_lambda') dmu.

Set H=u_0 v_0, and define two monic polynomials

    M=Phi T_lambda H,      N=T_lambda' H,
    m=deg M=p+4ell,        d=deg N=4ell.                (3.1)

Then

    N dnu = c M dmu,
    M R[t] subset U,       N R[t] subset V.             (3.2)

Indeed M is a multiple of C_lambda=T_lambda u_0, and N a multiple of C_lambda'=T_lambda' v_0. The polynomial measure equality is used, so neither division by a zero of a polynomial on the support nor a principal-value integral is required.

## 4. General exceptional rational-connection theorem

This step is abstract. Suppose U,V have real monic orthogonal polynomial bases u_j,v_j of degrees ell+j, with respect to positive measures mu,nu, and suppose monic M,N satisfy (3.2) with finite polynomial moments. Let n>=0. Define

    a=max(0,n-d), b=n+m, r=min(n,d),
    K=b-a+1=m+r+1.

**Lemma 2 (finite band).** M v_n belongs to span{u_a,...,u_b}, with coefficient 1 at u_b.

Proof. M v_n is in U by (3.2) and has degree ell+n+m. Since degrees ell+j are strictly successive, its unique finite expansion uses u_0,...,u_b, with top coefficient 1. For 0<=j<n-d, (3.2) gives

    integral (M v_n)u_j dmu = c^(-1) integral v_n (N u_j) dnu = 0:

N u_j belongs to V and has degree ell+j+d<ell+n, hence is a combination of v_k for k<n. Orthogonality in U removes u_j. No use of ordinary polynomials of the absent degrees is made. QED.

We now give exactly K-1 explicit row functionals on the K old polynomials. Let C=C_lambda' (or any monic conductor of V of degree c_V>=ell). Construct monic w_0,...,w_(c_V-ell-1) in V of degrees ell,...,c_V-1 without using any target eigenpolynomial of degree ell+n: use the known polynomial Darboux/Wronskian/Casoratian map from ordinary to exceptional polynomials at lambda', replacing its last ordinary-polynomial argument by t^j, and normalize its leading coefficient. This map is linear. Since it sends each ordinary polynomial of degree j to a nonzero scalar multiple of v_j, and ordinary lower degrees span all lower polynomials, its action on t^j has degree ell+j with a nonzero leading coefficient. Alternatively the fixed low v_j give the same projection if those are already available.

For any polynomial f define rho_V(f) by reducing f modulo C, then for h=c_V-1,...,ell successively subtracting its coefficient of t^h times w_(h-ell). The result has degree <ell. This is a linear map. Since multiples of C and all w_j lie in V, f-rho_V(f) is in V; since V contains no nonzero polynomial of degree <ell, rho_V(f)=0 iff f is in V. Denote pi_V(f)=f-rho_V(f). Both construction and membership remain valid if C has repeated roots. They only use Euclidean division and coefficient subtraction.

For each j=a,...,b perform Euclidean division

    u_j=M q_j+s_j,     deg s_j<m.

Then s_j belongs to U, because M q_j is in U. It vanishes iff all its coefficients at degrees ell,...,m-1 vanish. Form the following K-1=m+r rows R of a rectangular matrix indexed by j=a,...,b:

* m-ell divisibility rows: [t^h]s_j for h=ell,...,m-1;
* ell shifted-flag rows: [t^h]rho_V(q_j) for h=0,...,ell-1;
* r lower-orthogonality rows: L_k(pi_V(q_j)) for k=0,...,r-1.

Here, for f in V of degree <=ell+n, L_k(f) is its coefficient at v_k. This is a concrete functional, computable without the target eigenbasis at high indices by Section 5. For a moment-form formula it is equivalently integral f v_k dnu / integral v_k^2 dnu. In particular these moment entries are polynomial integrals; using the Euclidean quotient q_j instead of u_j/M avoids all potential singular Cauchy transforms.

**Theorem 3 (exceptional Uvarov determinant).** Let Rhat be the matrix R with its last column deleted. Then det Rhat is nonzero (empty determinant 1) and

    v_n(t) =
      det [ R ; u_a(t) ... u_b(t) ] / (M(t) det Rhat).  (4.1)

The last row of the numerator is the displayed list of old polynomial values. Equivalently for j=a,...,b define

    c_j = (-1)^(b-j) det R_(delete column j) / det Rhat.

Then c_b=1 and M v_n=sum_j c_j u_j. This is a polynomial identity, so the apparent singularities of (4.1) at the zeros of M are removable by exact polynomial division.

Proof. For any column coefficient vector c in the kernel of R write F=sum_j c_j u_j. The first rows imply divisibility by M, because the remainder sum lies in U and has no coefficient of degree >=ell; write F=M g with g=sum_j c_j q_j. The second rows imply g in V. Its degree is <=ell+n. The final rows imply that its coefficients at v_0,...,v_(r-1) vanish, hence g is orthogonal to these low polynomials. If n>=d, then also g is orthogonal to N u_i for i=0,...,n-d-1: the polynomial measure equality (3.2) gives integral g (N u_i) dnu=c integral F u_i dmu=0 since i<a. These additional polynomials belong to V, are monic, and have degrees ell+d,...,ell+n-1. Together with v_0,...,v_(r-1) they are a basis of V intersect polynomials of degree <ell+n, by their distinct successive degrees. For n<d the first r=n low v_k already form this basis. Thus positivity and orthogonality imply g is a scalar multiple of v_n in every case. Conversely Lemma 2 gives the expansion of M v_n with top coefficient 1; it satisfies every row. The kernel is therefore precisely one-dimensional and contains a vector with last entry 1. Restricting to the first K-1 columns is injective, so their square minor is invertible. Expansion of the determinant along its last row gives the unique normalized kernel vector, proving (4.1). QED.

The actual determinant order for our six-family M,N is

    K=p+4ell+min(n,4ell)+1 <= p+8ell+1 <= 8ell+5.

When ell=0, V=U=R[t], d=0, m=p, only the usual p remainder rows remain and (4.1) is the standard monic Christoffel determinant in coefficient rather than root-evaluation form. Repeated roots are handled without an additional limiting argument.

## 5. Completely algebraic entries (no unknown modified moments)

Let L'=Htilde_D(lambda') be the known similarity-transformed polynomial eigenoperator, so L'v_s=E_s(lambda') v_s. Its eigenvalues are pairwise distinct in the regular physical region. The operator preserves V; its action on any polynomial in V is a polynomial of no higher degree. For each k=0,...,r-1, compute the explicit functional

    L_k(f) =
      [t^(ell+k)] (product_(s=k+1)^n (L'-E_s(lambda'))) f
          / product_(s=k+1)^n (E_k(lambda')-E_s(lambda')).
                                                     (5.1)

The numerator means composition applied to f, followed by coefficient extraction. To prove (5.1), expand f in the monic basis v_s up to n. All s>k terms are killed by a factor. Terms with s<k have degrees below ell+k. Only v_k contributes, with the displayed nonzero denominator. Thus (5.1) is exactly the required coefficient and uses only the known operator and known eigenvalues. In particular the determinant does not presume knowledge of v_n or any other high shifted polynomial. The products can be computed successively down from n, extracting a coefficient at each desired k. On V all rational denominators in each operator application cancel identically. For W/AW use the invariant coordinate t=x^2 or t=(z+z^(-1))/2 and extract polynomial coefficients after expressing the invariant rational result in t. This is exact algebraic computation.

An alternative direct formula useful for exact numerical parameters dispenses with the spectral products. Use the same first two row sets and add the coefficients of a common-denominator-cleared (L'-E_n) q_j in the natural variable (t, x, or z after multiplying by a common Laurent power in AW). This is a finite rectangular matrix B whose kernel equals the kernel of R: the membership rows ensure g in V and the eigenvalue equation singles out v_n. Over the real physical field, let B0 be its first K-1 columns, B1 its last. The normalized kernel coefficients are

    c_(a:b-1)=-(B0^T B0)^(-1) B0^T B1,    c_b=1,        (5.2)

with Cramer's rule giving explicit determinant entries. If using a complex-variable representation for real polynomials, split real and imaginary parts or use conjugate transpose. Invertibility follows from full column rank. This is an independent algebraic implementation check, not an assumption of positivity of a new measure. The order of the square solve in (5.2) is K-1 regardless of n.

The source operator L' and the forward shifts used next are explicit, not spectral definitions. For L/J set Xi=Xi_D(t;lambda), Xi1=Xi_D(t;lambda+delta) in the source normalization. The formulas are

    F_lambda = c_F (Xi1/Xi) (d/dt - Xi1'/Xi1),
    B_lambda = -4 c_F^(-1) c2(t) (Xi/Xi1)
                  (d/dt + c1(t;lambda^[D])/c2(t) - Xi'/Xi),
    L_lambda = B_lambda F_lambda.

Here c_F=2 for L and -4 for J in Odake's convention; c2=t, c1=g_eff+1/2-t for L and c2=1-t^2, c1=h_eff-g_eff-(g_eff+h_eff+1)t for J. See arXiv:1509.08213v2 (B.35)–(B.37), whose equivalent similarity-transformed Hamiltonian is the same operator. Energies 4n (L), 4n(n+g+h) (J).

For idQM use h=i gamma/2 and the checked source normalization (arXiv:1207.5584v2 (3.50)–(3.54); arXiv:1907.12218 (3.39)–(3.43)). Write X0(x)=Xi_D(eta(x);lambda), X1(x)=Xi_D(eta(x);lambda+delta). The shift action is

    F_lambda f(x) =
       i [X1(x+h) f(x-h)-X1(x-h) f(x+h)]/(varphi(x) X0(x)),
    L_lambda f(x) =
       V_eff(x) X0(x+h)/X0(x-h) *
           ( f(x-2h)-X1(x-2h)/X1(x) f(x) )
       + V_eff^*(x) X0(x-h)/X0(x+h) *
           ( f(x+2h)-X1(x+2h)/X1(x) f(x) ).

Here V_eff=V(x;lambda^[D]); the star conjugates coefficients but not x. The ordinary potentials and coordinate functions are

| type | V(x;lambda) | varphi(x) | E_n |
| --- | --- | --- | --- |
| MP | exp(i(pi/2-phi))(a+ix) | 1 | 2n sin(phi) |
| cH | (a_1+ix)(a_2+ix) | 1 | n(n+b_1-1) |
| W | product_i(a_i+ix)/(2ix(2ix+1)) | 2x | n(n+b_1-1) |
| AW | product_i(1-a_i z)/((1-z^2)(1-q z^2)), z=exp(ix) | 2sin x | (q^(-n)-1)(1-b_4 q^(n-1)) |

b_1 is the sum of the four ordinary spectral parameters, b_4 their product; eigenvalues use lambda, not lambda^[D]. For MP 0<phi<pi. These expressions are also the source data in 2512.08119v2 §4.1 and Appendix A. Use L_lambda' in (5.1)–(5.2).

## 6. The requested differential and difference expressions

Let c^D_j(lambda) be the nonzero leading coefficient of the source-normalized P_D,j(t;lambda), known from the original multi-indexed determinant formulas, or calculated as its coefficient of t^(ell+j). Then the monic forward scalar is

    fbar_j(lambda) = f_j(lambda) c^D_(j-1)(lambda+delta)/c^D_j(lambda),

where f_j is the ordinary forward scalar of the source deformed system. Equivalently fbar_j is the leading coefficient of the explicit F_lambda u_j. The scalar is nonzero for j>=1 in the regular physical domain. The shape-invariance identity is F_lambda u_j=fbar_j Q_(j-1)^(lambda+delta).

For L/J, with the coefficients c_j from (4.1), the following first-order differential relation is the answer:

    M(t) c_F [Xi1(t) u_(n+1)'(t)-Xi1'(t) u_(n+1)(t)]/Xi(t)
       = fbar_(n+1)(lambda) sum_(j=a)^b c_j u_j(t).      (6.1)

For idQM put
    A_lambda(x)=i X1(x+h)/(varphi(x) X0(x)),
    B_lambda(x)=-i X1(x-h)/(varphi(x) X0(x)).
The forward operator is A_lambda times shift by -h plus B_lambda times shift by +h. Write A'=A_(lambda+delta), B'=B_(lambda+delta). For f(x)=u_(n+2)(eta(x)), the three-node difference expression is

    M(eta(x)) * [
       A'(x) A_lambda(x-h) f(x-2h)
       + (A'(x) B_lambda(x-h)+B'(x) A_lambda(x+h)) f(x)
       + B'(x) B_lambda(x+h) f(x+2h)
    ]
    = fbar_(n+2)(lambda) fbar_(n+1)(lambda+delta)
         sum_(j=a)^b c_j u_j(eta(x)).                   (6.2)

This is the explicitly composed two-step forward shift followed by (4.1); for the step-two target lambda', the right hand coefficients are calculated without shifted degree-(ell+n) polynomials by (5.1). Since the equations are rational/polynomial identities, they extend across removable coordinate and denominator singularities by algebraic cancellation. If source rather than monic polynomial normalization is desired, insert u_j=P_D,j/c^D_j, with all scalar factors explicit. The same scalar convention applies in (6.1).

This completes the construction for all six types. In contrast with applying the ordinary Uvarov determinant directly to missing-degree sequences, the m-ell divisibility and ell flag-membership constraints are separate and their rank is proved. The polynomial equality N dnu=c M dmu makes the proof valid even when roots coincide, so no regularity of Cauchy-transform evaluations at individual roots is presupposed.

## 7. Scope, evidence and next checks

This addresses the exact open-ended explicit-expression request of the 2026 source via bounded-size determinants and explicit coefficient operations. It does not assert an optimal bandwidth, a short closed product for every coefficient, or the distinct source paragraph about the alternative AW backward parameter shift (which is a separate question). Physical orthogonality of both flags and nonzero stipulated leading coefficients are hypotheses, as in the source. The all-parameter nonorthogonal extension is not claimed. In the W/AW case, the repeated-root scope additionally depends on the reflected finite-cut sufficiency proof linked in Section 2; review that dependency rather than assuming generic rank.

Exact reproducible tests in the accompanying shift_exact.py cover the quadratic-resultant conductor with repeated and branch-collision roots and monic Laguerre/Meixner–Pollaczek examples, including exact determinant rank, direct source-Casoratian comparison, and the independent residual method (5.2). They are checks of implementation and signs, not substitutes for the general proofs. The primary-source PDF text was accessible for §6 and the operator formulas; screenshot retrieval failed. An initial targeted search on 2026-12-13 for arXiv:2512.08119, its title and explicit multi-indexed Uvarov/forward shift relations found the source and general orthogonal-polynomial transformations but no exact later six-family solution. This is not independent or exhaustive priority clearance.

Review requests: (i) verify the two conductor/stabilizer inputs and the mixed deletion source normalization; (ii) check the rectangular-to-square determinant proof and explicit spectral coefficient entries; (iii) check the source's intended meaning of explicit expressions and prior work on rationally modified exceptional flags; (iv) independently reproduce the one-step and two-step example checks. Candidate only until those independent gates pass.

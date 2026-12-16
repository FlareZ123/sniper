# Arbitrary-deletion generic q-Racah residual degree spectrum

Agent 79, 2026-12-13. **New companion theorem; independent review requested.** This does not increment the already verified combined 2019 C1/C2 original count. The source setting is Odake, [arXiv:1804.10352v2](https://arxiv.org/abs/1804.10352), (2.18)-(2.31), (4.25), (4.27)/(4.31), (4.33), (5.9)-(5.14), (A.1)-(A.2), (A.7). We use the source's recurrence input, exactly as A19 and A145, and do not claim independently to have established the earlier generic-root assumptions of Theorem 2.

## Theorem

Fix a real 0<q<1, an arbitrary finite set D of distinct positive deletion indices, M=|D|, and ell=sum(D)-M(M-1)/2. Put L>=ell+1, J=L-ell and fix N>=2L, a=q^(-N). On a nonempty relatively Zariski-open dense subset of the regular physical (b,c,d) region, the possible exact degrees of the closure residual Q=-I for admissible multipliers X of exact degree L are precisely

    L+ell+1, L+ell+2, ..., 2L.

Equivalently the achievable drops from degree 2L are exactly 0,...,J-1. Thus for every nonempty deletion set and every L>=ell+2 there are generic physical counterexamples to the literal exact-degree assertion, and the minimal multiplier (J=1) has full degree generically. For rational q and rational parameters in this set, the multipliers can be chosen rational. For N>=2L the polynomial degree is intrinsic to the physical data, since a polynomial of degree at most 2L is uniquely determined by N+1 distinct spectral values.

This extends the ordinary D=empty theorem of A145 (dual-interpolation-degree-agent145.md, exact blob 7bd53e6d04dcafc8fe5ee63e5ab08119b1e2b758). No classification on the exceptional parameter loci is asserted.

## 1. Jet reformulation with fixed nominal L

Write h=abc/(dq), E(y)=1/y+h y-1-h, and let G_L(u,z)=product_{k=1}^L (u^2-S_k(z)u+P_k(z)), where
    s_k=q^k+q^(-k)-2,
    S_k(z)=s_k(z+1+h),
    P_k(z)=s_k((s_k+4)h-(z+1+h)^2).
Put D_L(z)=G_L(0,z). Its exact degree is 2L, leading coefficient product_k(-s_k), which is nonzero and independent of h. The allowed space V_L of multipliers of degree <=L normalized at X(0)=0 is the image of Y of degree <=J-1 under X=I_{lambda+M delta}[Xi_D Y]. The divided-difference map is triangular with nonzero leading factors for q in (0,1), and Xi_D has degree ell, so the polynomials X_j=I[Xi_D eta^(j-1)], j=1,...,J, form a basis, with exact degrees ell+j. The final coordinate is nonzero exactly for degree L.

Use the following finite moment form of the A145 interpolation, with all recurrences padded to nominal L even for the lower-degree basis vectors. At each integer x let H=A_x T+B_x+C_x T^(-1) be the gauged spatial operator (2.30), with C_0=0. Define monic f_0(z)=1 and
    f_{i+1}(z)=(z-B_i)f_i(z)-A_{i-1} C_i f_{i-1}(z),
with the second term omitted at i=0. For i<=2L these satisfy f_i(E_n)= (product_{r<i} A_r) Pcheck_D,n(i), by the normalized eigenfunction equation. All A_r for r<2L are nonzero on the regular physical grid. For the linear map Lambda_z(f_i(w))=Xcheck(i) f_i(z) on polynomials of w-degree <=2L, its w-monomial moments have z-degree at most their w-degree. Interpolation of the padded recurrence at x=0,...,2L gives

    Q_{L,X}(z)=Lambda_z(G_L(w-z,z)),    deg Q_{L,X}<=2L,
    Q_{L,X}(E_n)=D_L(E_n) r_{n,0}.

Indeed G_L(E_{n+k}-E_n,E_n)=0 for k=+-1,...,+-L. This identity is multiplied, so it remains valid at coincident formal gaps. For the ordinary rational continuation, or the generic multi-index setting, the diagonal rational function is
    r_X(y)=Q_{L,X}(E(y))/D_L(E(y)).
The same equality at physical y=q^n follows directly from finite recurrence interpolation (and generically D_L(E_n) is nonzero). No off-grid uniqueness is needed here, since Q_{L,X} is canonical and N>=2L. Multiplication by y^(2L) shows analyticity at y=0, with fixed nonzero denominator constant. For nonzero r_X,
    deg Q_{L,X}=2L-ord_{y=0}(r_X).

It suffices to show that the J x J matrix of the first J Taylor coefficients on the above basis is invertible generically, as is its leading (J-1)x(J-1) submatrix (empty determinant 1).

## 2. A physical degeneration of every denominator Casoratian

Take c=d=epsilon, b=epsilon^2/a, with epsilon positive and sufficiently small. Then h=epsilon^2/q; ab=epsilon^2<d q^(max(D)+1), qd<c, and h<q^(2L-1) for small enough epsilon. All the source physical inequalities and the strict paired-gap regime hold. For D=empty omit the deletion restriction.

The virtual twisted parameters (2.17)-(2.18) are
    a'=epsilon q/a, b'=a q/epsilon, c'=d'=epsilon,
    h'=a'b'c'/(d'q)=q.
Let (t;q)_k=product_{i=0}^{k-1}(1-t q^i) and s(x)=eta_epsilon(x)=(q^(-x)-1)(1-epsilon q^x). The virtual polynomial of deletion degree v has the terminating-series expansion

    xi_v(x)=sum_{k=0}^{v} c_{k,v}(epsilon) B_k(s(x)),
    c_{k,v}=(q^(-v);q)_k (q^(v+1);q)_k q^k /
                ((a';q)_k (b';q)_k (epsilon;q)_k (q;q)_k),
    B_k(s)=product_{i=0}^{k-1}(1+epsilon q^(2i)-q^i(s+1+epsilon)).

In fact each paired spatial factor follows by multiplying (1-q^i q^(-x))(1-q^i epsilon q^x); B_k has degree k and fixed nonzero leading coefficient (-1)^k q^(k(k-1)/2). Extend coefficients by zero for k>v. For every fixed k,
    epsilon^(-k)c_{k,v} -> gamma_k (q^(-v);q)_k(q^(v+1);q)_k
with gamma_k nonzero independent of v: the (b';q)_k denominator has leading factor epsilon^(-k)(-a q)^k q^(k(k-1)/2), and the other factors have nonzero limits.

The paired spectral product is a degree-k polynomial in u_v=q^(-v)+q^(v+1) with nonzero leading coefficient, since q^(-v) q^(v+1)=q. The u_v are distinct for distinct nonnegative v (their successive difference is (1-q)(q^(-v-1)-q^(v+1))>0).

For any fixed integer x, expand the M-row determinant det(xi_{v_i}(x+j)) (j=0,...,M-1) by Cauchy-Binet through the coefficient matrix indexed by k=0,...,max(D). The unique index subset with least sum of indices is {0,...,M-1}, sum K=M(M-1)/2; every other minor is O(epsilon^(K+1)). On dividing by epsilon^K, the leading minor of the coefficient matrix is a Vandermonde in the distinct u_v times nonzero leading factors. The leading spatial minor is a Vandermonde in the distinct limiting coordinates s_0(x+j)=q^(-x-j)-1, times the nonzero leading factors of B_k. By (A.7), the source phi_M(x;lambda) is exactly the spatial Vandermonde at epsilon divided by product_{i<j} eta_epsilon(j-i); the latter has a finite nonzero limit independent of x. Thus
    epsilon^(-K) det(xi_{v_i}(x+j)) / phi_M(x;lambda) -> C
for a nonzero constant C independent of fixed x. The denominator normalization (2.20),(2.22) divides by this same ratio at x=0, giving

    Xicheck_D(x;lambda) -> 1.

The proof also works at lambda+delta. There a',b' remain unchanged, c',d' become epsilon q, h' stays q, and the same leading coefficient argument applies. Hence Xicheck_D(x;lambda+delta)->1 for every fixed x. For M=0 both statements are identically true.

For sufficiently small positive epsilon avoiding the finitely many virtual Pochhammer poles relevant to the fixed D, the denominator has the correct degree ell: each virtual polynomial has nonzero top coefficient (the k=v term above). At w=q^x ->0 its Casoratian has leading power w^(-sum D) with coefficient the product of those leading coefficients times det(q^(-j v_i)), a nonzero Vandermonde. The source phi_M has leading power w^(-K) with nonzero coefficient. Normalization is nonzero as just established, so the polynomial Xi_D in the shifted coordinate has degree sum D-K=ell. The same holds for lambda+delta. This argument proves the needed degree-preserving branch rather than assuming it at the degenerate endpoint.

## 3. Degeneration of the moment and multiplier maps

For every fixed integer x used in the moment calculation, the ordinary spatial potentials with parameters lambda+M tilde delta tend to
    Bpot(x) -> -(1-a q^x), Dpot(x) -> 0.
The shifted parameters c,d become epsilon q^M, while h remains epsilon^2/q; the sole potentially unbounded numerator factor in Dpot is proportional to d/b=O(1/epsilon). All denominator factors tend to 1. The Xi ratios in (2.30) tend to 1 by Section 2; consequently the gauged coefficients tend to A_x=1-a q^x, B_x=-1+a q^x, C_x=0. These are precisely the ordinary qR boundary coefficients at the same degeneration, and A_x is nonzero for x<2L<=N. Thus each monic f_i and each basis change from w^j to f_i is coefficientwise continuous; the latter involves only unit triangular elimination. The gap polynomial also has a finite limit.

By the source discrete primitive (4.33), the values of X_j satisfy X_j(0)=0 and
    X_j(x)-X_j(x-1)
      = (eta_{d q^M}(x)-eta_{d q^M}(x-1))
           Xicheck_D(x;lambda) eta_{d q^(M-1)}(x)^(j-1).
Here X_j(x) denotes evaluation at the shifted sinusoidal coordinate. For every fixed nonnegative x these values converge to those of a polynomial bar X_j in s=q^(-x)-1, of degree exactly j, with bar X_j(0)=0 and
    bar X_j(s)-bar X_j(q(s+1)-1)=(1-q)(s+1)s^(j-1).
Existence and degree follow from triangularity of the divided-difference map on normalized polynomials: division by (1-q)(s+1) is exact since s and q(s+1)-1 agree at s=-1; on s^j the leading factor is (1-q^j)/(1-q), nonzero. Thus the bar X_j, j=1,...,J, form a basis of all normalized polynomials of degree <=J.

It follows from the finite transfer formula in Section 1 that the coefficients of Q_{L,X_j} converge to exactly the ordinary transfer for bar X_j and the same nominal gap polynomial at epsilon=0. To identify the latter diagonal rational function, apply ordinary three-term recurrence (A.2) before the limit, padding the polynomial multiplier bar X_j to width L. Its coefficients as rational functions of y are regular at y=0:
    A(y)=(1-ay)(1-by)(1-cy)(1-hy)/((1-h y^2)(1-h q y^2)),
    C(y)=d(1-hy/a)(1-hy/b)(1-hy/c)(1-y)/((1-h y^2/q)(1-h y^2)),
    B(y)=-A(y)-C(y).
They and each finite Taylor jet tend to A(y)=1-ay, C(y)=0, B(y)=-1+ay (h/b=a/q and h/c=epsilon/q stay bounded). For a degree-j polynomial of this tridiagonal matrix, the diagonal is a finite sum of weighted closed paths, using coefficients at shifts q^s y; at the boundary C=0 all paths with a nonzero shift vanish. The diagonal is therefore bar X_j(-1+a y). The ordinary interpolation identity, first with generic a and then specialized to a=q^(-N), equates this diagonal to the ordinary polynomial transfer divided by D_L(E(y)); both expressions are rational, and the monic transfer at x<=2L is regular on this branch. Equivalently, on the finite grid the ordinary polynomial transfer agrees at every physical node and has degree <=2L, so N>=2L forces the same polynomial.

The denominators y^(2L)D_L(E(y)) have a fixed nonzero constant; taking the Taylor quotient therefore commutes coefficientwise with the limit. The J-jet matrix on X_j tends to the J-jet map on bar X_j given by
    bar X -> ([y^0],...,[y^(J-1)]) bar X(-1+a y).

## 4. Full rank and sharp exact-degree range

This limiting J-jet map is invertible: its kernel would have (s+1)^J dividing bar X(s), yet deg bar X<=J and bar X(0)=0, forcing bar X=0. The identical argument on the first J-1 polynomials proves invertibility of the leading (J-1)x(J-1) minor, interpreted as 1 for J=1. Both determinants are rational functions of (b,c,d) for each fixed q,a: all data come from finitely many terminating series, polynomial operations, and finite Taylor quotient with a nonzero constant denominator. The nonzero limits imply simultaneous nonzero at all sufficiently small regular positive epsilon, hence neither determinant is identically zero. Their common nonvanishing locus, after removing denominators and degree-degenerate loci, is relatively Zariski-open dense in the open physical region.

For any parameter in that set, no nonzero X has all first J jets zero. For each k<J choose the unique coefficient vector whose first J jets are e_k. The solution v for k=J-1 has nonzero last coefficient: otherwise the lower-space rank would force v=0, contradicting its last jet 1. If a solution for k<J-1 has last coefficient zero, add v. This preserves order k and makes the last coefficient nonzero. Therefore each vanishing order k=0,...,J-1 occurs with exact multiplier degree L, and no greater order can occur. Substituting in deg Q=2L-k proves the theorem, with minimal degree 2L-(J-1)=L+ell+1. For rational data every linear solve is rational.

## 5. Reproduction, formal scope, and remaining work

- experiments/multiindex_jets79.py (exact blob 8c2400d621407bfa003571a3cb4c5fc246aece33) evaluates the virtual terminating series and normalized determinant directly, constructs the monic spatial transfer, Taylor jets and both rank determinants using Fraction, solves every requested vanishing order with exact last coefficient, and independently checks the finite eigenbasis multiplication entries for bandedness and diagonal residual equality. Exact PASS for D=empty,J=3; D=(1),J=3; D=(2),J=2; D=(1,2),J=3; D=(1,3),J=2; D=(2,4),J=2; D=(1,2,3),J=2. These finite checks are not the generic proof.
- formal/MultiIndexJets79.lean (exact blob 5acfdf3627fde880ddb34b73dd19d22f7293ab4b), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: seven named standard-axiom reports PASS. Formalized unique least index subset used in the leading Cauchy-Binet term, paired factor algebra, maximal-order exact coordinate, realization of each jet order under full and lower ranks, exclusion of full vanishing, exact interval arithmetic in both directions. The Casoratian asymptotics, source polynomial identities and determinant nonzero limits are a prose proof, not fully Lean formalized.
- The result is a new extension of A145's ordinary classification, not another original. Request independent mathematical review of the degeneration and monic transfer. Further work: characterize exceptional parameter strata, and remove or precisely scope the earlier generic-root assumptions of the source recurrence theorem. No external publication or absolute novelty claim.

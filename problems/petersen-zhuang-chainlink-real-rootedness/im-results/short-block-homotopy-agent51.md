# A disk-homotopy theorem and the one-cell-short families

Agent 51, 2026-12-13. Author-level mathematical proof, independent review and scoped priority/source assessment pending. Partial progress on Petersen–Zhuang Q6.8 for the diagram-consistent poset in [the dossier](../README.md). For each fixed q>=2 and all sufficiently large R, the polynomial h=Z_(qR-1)^(R-1)/t has (q-1)R-1 distinct negative roots. The proof also gives all-rank exact theorems for q=4,5,6 one-cell-short, complementing the existing all-rank q=3 proof. The unrestricted original remains open.

The key new mechanism is that a *fixed-degree* normalized exceptional spectral polynomial need not tend to a monomial: it suffices that its limiting roots lie strictly in the unit disk. The one-short determinant has a nontrivial limiting spectral polynomial, described explicitly by a beta integral.

## 1. A disk-homotopy lemma for Jacobi seeds

Use c=R+1, L_c=(z^2-1)d/dz+cz, and T_c(A)=A(L_c)1. The [Jacobi manuscript](full-block-jacobi-agent51.md) proves that F=T_c(B_(R-2)) is proportional to P_(R-2)^(1,1)(z), with simple roots in (-1,1), and

    L_c^2 F=2R z L_c F-(R^2-1)F.

Write Lhat=L_c/c and G=Lhat F. For rows representing the powers Lhat^j F in the basis (F,G), start at v_0=(1,0), v_1=(0,1). The recurrence for a row (a,b) is

    (a,b) -> [(z^2-1)a'/c-(R^2-1)b/c^2,
              a+(z^2-1)b'/c+(2R/c) z b].                      (1)

For each fixed j, the rows converge coefficientwise as R tends to infinity to the simpler recurrence

    (a,b) -> (-b,a+2zb).

This latter recurrence is multiplication by x in the remainder ring R[z][x]/(x^2-2zx+1), in the basis (1,x).

**Lemma.** Let J be fixed and A_R(x) be real monic polynomials of degree J converging coefficientwise to a monic polynomial A all of whose roots have modulus strictly less than 1. For all sufficiently large R, A_R(Lhat)F has exactly R-2+J distinct roots in (-1,1).

Proof. Write A_R(x)=sum a_(R,j) x^j and scale its roots by tau in [0,1], i.e. A_(R,tau)(x)=sum a_(R,j) tau^(J-j) x^j. Let H_(R,tau)=A_(R,tau)(Lhat)F. Let u_(R,tau) and w_(R,tau) denote the rows representing H and Lhat H respectively, obtained by combining v_j and v_(j+1) with these same coefficients. By (1) their coefficients converge uniformly for tau in [0,1] to u=(a,b), the remainder row of A_tau, and w=(-b,a+2zb). For z=cos(theta), theta in [0,pi],

    det(u,w)=a^2+2zab+b^2=|A_tau(exp(i theta))|^2.

All roots of A_tau have modulus at most rho<1 uniformly in tau. Hence the determinant is bounded below by (1-rho)^(2J)>0 uniformly on the compact (z,tau) rectangle. The finite-R determinants are strictly positive there for sufficiently large R.

The vector (F(z),G(z)) is never zero on [-1,1]: F is nonzero at the endpoints, and at its simple interior roots G=(z^2-1)F'/c is nonzero. A multiple interior root of H would also annul Lhat H, contradicting the nonzero determinant. An endpoint root would do the same, since Lhat H(+-1)=+-H(+-1). The degree of H is fixed at R-2+J throughout the homotopy, since A_(R,tau) is monic and each lower power of Lhat has smaller degree. At tau=0, H=Lhat^J F has all its roots simple and interior by repeated linear insertion at zero. Continuity of roots and the absence of endpoint roots or interior collisions imply the same for every tau, including 1. This proves the lemma.

In particular it strengthens the fixed-q full-block theorem: its exceptional normalized polynomial tends to a monomial, which is just one possible A. The finite exact version below checks the determinant in (1) directly, without passing to a limit.

## 2. One-cell-short determinant and centered factorization

For n=qR-1 the top row has R-1 cells; the skew shape is lambda_i=R+q-i-delta_i, mu_i=q-i, where delta_1=1 and all other delta_i=0. Both are partitions. The lattice-path argument for the [full-block determinant](three-full-block-agent51.md) gives

    Omega(m)=det binom(m+R+j-i-1-delta_i, R+2(j-i)-delta_i).

This is the specialization of the classical Kreweras order-count determinant. Every cell lies in a chain of length R (the shortened row continues diagonally into the neighboring full row), and has a predecessor chain of length b+1 at rank b. Strict-map shift and reciprocity therefore give the same centered quotient Q(X)=Omega(m)/(m)_R, X=2m+R-1, D=n-R. Factor the row polynomials as in the full-block case, now with B_(R-1)(X-1) from row 1 and B_(R-2(i-1))(X) from i>=2. For R>=2(q-1), the exceptional determinant is

    Etilde_(q,R)(X) = det_[i,j=1..q] [
      product_{h=0..j-2} ((X-delta_i)^2-(a_i+2h)^2)
      product_{h=2j-2..2q-3}(a_i+h)],
    a_i=R+3-2i-delta_i.                                       (2)

The missing last factor of (m)_R is proportional to X+R-1, which cannot divide any of the extracted B polynomials: their smallest roots are strictly greater than 1-R. Hence it divides Etilde exactly and

    Q(X) = positive constant *
      [product_{i=1..q-1} B_(R-2i)(X)] * Etilde_(q,R)(X)/(X+R-1). (3)

Put K=q(q-1)/2, J=2K-1. The quotient exceptional polynomial has degree at most J, and below we establish its nonzero leading limit of degree J.

## 3. Asymptotic exceptional determinant

We derive the precise limiting polynomial of (2) at X=R x, with q fixed. Write p=q-2. Up to a nonzero constant depending only on q,

    R^(-3K) Etilde_(q,R)(R x) ->
       x^(2K-2p-1) (x+1) F_p(x^2),                            (4)

where

    F_p(Y) = [int_0^1 ((1-u)Y+u)^p u^(-1/2)(1-u)^(1/2) du] /
             [int_0^1 u^(-1/2)(1-u)^(1/2) du].                 (5)

The convergence is coefficientwise. The proof uses a telescoping ratio at the shortened row and leading coefficient extraction under column differences.

First take any fixed x different from 0,1,-1. Set epsilon=1/R and b_i=3-2i. Remove from each row of (2) the product of a_i+h for 0<=h<=2q-3. Each such row factor is asymptotic to R^(2(q-1)), so their product is asymptotic to R^(4K). Use zero-based column index j=0,...,q-1, and define the full-row normalized entry with offset b as

    f_j(b,epsilon)=product_{h=0..j-1} phi(1+(b+2h)epsilon,epsilon),
    phi(u,epsilon)=(x^2-u^2)/(u(u+epsilon)).

Rows i>=2 are f_j(b_i,epsilon). In row 1, the ratio of the shortened normalized entry to the full f_j(1,epsilon) telescopes exactly to

    r_j = (R+2j)/R * (X+R-1)/(X+R+2j-1)
        = (1+2j epsilon)/(1+2j epsilon/(x+1-epsilon)).          (6)

Indeed the factors X-R-2h-1 agree, the ratios of X+R+2h-1 to X+R+2h+1 telescope, and so do the denominator ratios. This special telescoping is essential; treating the first row as an arbitrary perturbation loses the determinant scale.

Divide column j by f_j(0,epsilon), which tends to (x^2-1)^j. For each fixed b, the coefficient of epsilon^k in

    log(f_j(b,epsilon)/f_j(0,epsilon))

is a polynomial in j of degree at most k. To see it, expand log phi(u,epsilon) near (1,0), using any local branch (phi(1,0) is nonzero). Each monomial (u-1)^l epsilon^h at total degree k=l+h gives the sum over h0=0,...,j-1 of (b+2h0)^l-(2h0)^l, of degree at most l-1 in h0 and hence at most l<=k in j. The leading j^k coefficient can only come from l=k and the term linear in b, since the leading term of sum h0^(k-1) is j^k/k. Thus if c_k=[s^k] log phi(1+s,0), the leading coefficient is b*2^(k-1)c_k. The formal map taking each epsilon^k coefficient to its j^k coefficient times v^k is multiplicative for series with degree-at-most-k coefficients. Exponentiating gives the generating function of these leading coefficients for the ratio itself:

    A(v)^(b/2),
    A(v)=phi(1+2v,0)/phi(1,0)
        =[x^2-(1+2v)^2]/[(1+2v)^2(x^2-1)].

For row 1, (6) adds the multiplicative factor

    r(v)=(1+2v)/(1+2v/(x+1)).

Now replace column j by the j-th forward difference in the column index at zero, a triangular determinant-one operation. Since the epsilon^k coefficients have degree <=k, entries of the new column j vanish through order j-1 in epsilon. At order j they are j! times the v^j coefficient of the respective generating function above. Scaling column j by epsilon^(-j) therefore gives a limiting coefficient matrix. The product of column scalings is epsilon^(-K). The removed column factors f_j(0,epsilon) have product tending to (x^2-1)^K. Combining with the removed row factors establishes the R^(3K) scale.

Multiply every row generating function by A(v)^(q-3/2), which is a triangular determinant-one change on the truncated coefficient matrix. Then rows i>=2 are A(v)^(q-i), and row 1 is A(v)^(q-1)r(v). Change variable w=A(v)-1; its derivative at zero is -4x^2/(x^2-1), nonzero. The coefficient change multiplies the determinant by A'(0)^K. The lower rows (1+w)^(q-i), i=2,...,q, span precisely the polynomials of degree at most q-2; their coefficient determinant on degrees 0,...,q-2 is a nonzero constant (indeed sign times 1). Expanding along the highest coefficient column, the remaining determinant is proportional to

    C_p(x)=[w^(q-1)] (1+w)^(q-1) r(v(w)).

Since the earlier (x^2-1)^K factor cancels the denominator in A'(0)^K, the total leading limit is a nonzero constant times x^(2K) C_p(x).

To compute this coefficient put U=1+2v. The definition of A gives U^(-1)=sqrt(1+(1-1/x^2)w), branch with constant 1. Hence

    r(v)=(x+1)/(1+x sqrt(1+(1-1/x^2)w))
         =[1-x sqrt(1+(1-1/x^2)w)]/[(1-x)(1+w)].

The constant term 1 in the last numerator contributes nothing to coefficient w^(p+1) after multiplication by (1+w)^p. Using the binomial series for the square root yields

    C_p(x)=(x+1)/(2x) *
        sum_{j=0..p} binom(p,j) (1/2)_j/(2)_j * (1/x^2-1)^j
        =(x+1)/(2x) * x^(-2p) F_p(x^2).

The last equality follows from the beta integral (5): the normalized u^j moment is (1/2)_j/(2)_j by integration by parts. This proves (4) pointwise for all fixed x not in {0,1,-1}. Since each scaled determinant is polynomial in x of degree at most 2K, evaluation at 2K+1 distinct such points and the fixed invertible Vandermonde matrix upgrades it to coefficientwise convergence. In particular there is no hidden higher-degree term in R and the limiting leading coefficient is nonzero.

## 4. Roots of the limiting polynomial and transfer

The coefficients of F_p(Y), ordered by descending powers of Y, are proportional to

    c_j=binom(p,j) (2j-1)!! (2p-2j+1)!!/(2p+1)!!,
    j=0,...,p,

where (-1)!!=1. This is obtained by expanding (5) and evaluating the same beta moments, then normalizing c_0=1. They are positive and strictly decreasing when p>=1, since

    c_j/c_(j-1) = ((p-j+1)/j) * (2j-1)/(2p-2j+3) < 1

(the difference between denominator and numerator after cross multiplication is p+1). Thus all roots of F_p lie strictly inside the unit disk. For completeness, if F_p(Y)=sum a_j Y^j with 0<a_0<a_1<...<a_p, then (1-Y)F_p(Y)=a_0+sum_(j>=1)(a_j-a_(j-1))Y^j-a_p Y^(p+1). At |Y|>1 the last term strictly dominates the others; at |Y|=1 equality could require every positive-weight term to align, in particular Y=1, not a root. This is the elementary strict Enestrom-Kakeya argument. For p=0 the polynomial is constant.

After division of (4) by the factor X+R-1 in (3) and normalization of the leading coefficient, the exceptional polynomial at X=c x therefore converges to the monic multiple of

    A(x)=x^(2K-2p-1) F_p(x^2).

Its degree is J=2K-1 and all its roots have modulus strictly less than 1. The disk-homotopy lemma applies to the seed B_(R-2) in (3), giving R-2+J simple interval roots of the transformed exceptional factor times the seed, for all sufficiently large R depending on q. Insert all remaining real B factors; their roots are strictly between -c and c, so linear insertion preserves simplicity and the interval. The degree is (q-1)R-1, as required. The centered transform identity from the previous manuscripts sends these roots to distinct negative roots of h. This proves the one-short theorem for each fixed q, not a uniform threshold in q.

## 5. Exact small-block range

For q=4,5,6, the homotopy determinant can be certified directly for all R>=2(q-1). Use the unscaled rows for L_c^j F in the basis (F,L_cF), the recurrence
    (a,b)->((z^2-1)a'-(R^2-1)b, a+(z^2-1)b'+2Rzb).
Let A_R(X)=Etilde_(q,R)(X)/(X+R-1) and J=2K-1. Combine rows v_j and v_(j+1) with the coefficients [X^j]A_R times tau^(J-j). This represents H=A_(R,tau)(L_c)F and L_c H. The determinant D of these rows is even in z and tau, polynomial in R,z^2,tau^2. The endpoint and collision proof in Section 1 applies with these unscaled rows if D>0 on the closed rectangle. It also guarantees the leading coefficient of A_R is nonzero: otherwise H at tau=0 is identically zero, contradicting D>0.

The script [short_block_homotopy_verify.py](short_block_homotopy_verify.py) computes the determinant by Bareiss elimination, exact recurrence, and two-variable Bernstein coefficients in z^2,tau^2. Clearing positive denominators, all Bernstein coefficient polynomials shifted at the following R cutoffs have positive constant and nonnegative other coefficients:
    q=4: R>=6, Bernstein degrees (5,10), 66 coefficients;
    q=5: R>=8, degrees (9,18), 190 coefficients;
    q=6: R>=10, degrees (14,28), 435 coefficients.
These are the minimal R ranges where the extracted determinant formula (2) has nonnegative row-factor lengths. The finite remainders R=1..5,1..7,1..9 were checked by exact order-count determinant, binomial inversion and gamma Descartes isolation, with 19,49,106 distinct negative gamma roots. Hence the three one-short families are proved for every R.

This finite homotopy method also gives the same minimal cutoffs for the full q=4 and q=5 families, substantially simplifying their prior large-cutoff proof. All computations are exact. A proof of the observed general positivity at R>=2(q-1) would extend the uniform block-count range; it is not asserted here. For partial deficits >=2 the outer row is no longer a skew partition, so the determinant (2) is not valid without additional boundary analysis.

# Arbitrary overhangs: a Jacobi-kernel real-rootedness criterion

Agent 60, 2026-12-10. Author-level partial theorem, independent review and external priority pending. No new complete original count.

Use the notation and exact coefficient formula in [short-fringe theorem](two-row-small-fringe-agent60.md): s>=b>=2, 1<=c<b, overlap n=b-c, q=s-b, N=s+b. Define
    ell = C(N,n-1)/C(N,b),
    D = n(n+1)/[(s+c)(s+c+1)],
    K = bs/(N+1).
**Theorem.** If K(D-ell^2)<(1-ell)^2, the h* of the two-row shape has b distinct negative roots. In particular either of the following is sufficient:
1. 2n<=b and n(n+1)<=s+b+1;
2. s+c>=n+sqrt(b n(n+1)).
Both cover unbounded shorter overhangs, arbitrary imbalance, and overlapping rows not restricted to the small-fringe theorem. Transposition gives the same two-column result.

## Proof
Use t=(u-1)/u, x=2u-1. From the coefficient formula and the binomial expansion of Jacobi polynomials,
    u^b H((u-1)/u)=F(x)+R(x),
    F(x)=P_b^(0,q)(x),
    R(x)=(1-u)u^c P_(n-1)^(2,q+2c)(x).
Indeed the first binomial product gives F, and the second gives t(1-t)^(n-1) times the indicated Jacobi polynomial. Its minus sign becomes positive after the change of variable.

Equip real polynomials with the probability inner product (q+1) integral_0^1 u^q f(2u-1)g(2u-1)du. Orthogonality gives squared norm of P_j^(0,q) equal to h_j=(q+1)/(2j+q+1). The leading coefficients of F and R in u are C(N,b) and -C(N,n-1). Therefore R=-ell F+T with deg T<b. The standard Jacobi norm formula, now with alpha=2 and beta=q+2c, gives
    ||R||^2 = (q+1)/(N+1) * n(n+1)/[(s+c)(s+c+1)] = h_b D.
Orthogonality yields ||T||^2=h_b(D-ell^2). In particular the difference is nonnegative.

For the reproducing kernel J_(b-1)(x,x)=sum_{j=0}^{b-1} P_j^(0,q)(x)^2/h_j, Cauchy gives |T(x)|^2<=J_(b-1)(x,x)||T||^2. At any critical point x of F in (-1,1) we have the exact identity
    J_(b-1)(x,x) = b(b+q)/(q+1) * F(x)^2.
For completeness, put G=P_(b-1)^(0,q). The Jacobi derivative relation is
    (2b+q)(1-x^2)F' = -b[q+(2b+q)x]F+2b(b+q)G.
At F'=0, the Jacobi differential equation gives (1-x^2)F''=-b(b+q+1)F. Differentiating the relation at that point gives G'=-(2b+q)F/2. Christoffel-Darboux expresses J_(b-1) as
    [leading(G)/(leading(F) h_(b-1))] [F'G-G'F].
The leading-coefficient ratio is 2b(b+q)/[(2b+q)(2b+q-1)], proving the identity.

Hence at each interior critical point,
    |T(x)|^2/F(x)^2 <= K(D-ell^2).
Since 0<ell<1, the hypothesized strict inequality implies that (1-ell)F+T=F+R has the same sign as F there. At both endpoints R=0 because c>=1. The endpoint and b-1 successive interior critical values of F have strictly alternating signs, by its b simple interior Jacobi roots. The same holds for F+R. There is a root in every one of the b open intervals between these sign-test points; the polynomial has degree b, so all these roots are simple. The inverse map gives b distinct negative roots of H.

## Convenient sufficient bounds
Let U=s+c. The leading-coefficient ratio satisfies
    ell = product_{j=0}^c (b-j)/(s+j+1) <= n/(U+1).
If 2n<=b then c>=n. If also n(n+1)<=N+1, then
    sqrt(K(D-ell^2)) <= sqrt(KD)
       < sqrt(bs)/U <= s/U = 1-c/U
       <= 1-n/U < 1-n/(U+1) <= 1-ell.
For the second sufficient bound note K<b and U(U+1)>U^2. Thus sqrt(KD)<sqrt(b n(n+1))/U <= 1-n/U <1-ell. This proves both.

The exact criterion is often substantially stronger than these simplified sufficient bounds. It is not necessary. For example, at (s,b,c)=(46,41,5), numerical Jacobi evaluations indicate a failure of matching signs at one critical point of F; this is a failure of the sign-test strategy, not an h* counterexample. No universal conclusion is drawn from it.

## Replay
Run python3 sims/two_row_kernel60.py from the dossier (SymPy). 844 exact Sturm and squarefreeness checks for triples passing the criterion, 75 transformed Jacobi identities, 75 exact norm integrations, 48 polynomial kernel remainders modulo F', and 10473 additional exact simplified-bound implications passed. The infinite proof rests on the explicit inequality, not these finite checks.

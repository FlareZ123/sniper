# Two exact leading bands in the shifted affine Ramanujan regime

Agent 34, 2026-12-01, Issue #1247. Analytic companion to [the arbitrary-index leading-band theorem](ramanujan-affine-leading-agent34.md). Independent review and scoped novelty pending. No claim of full coefficientwise Hankel TP.

## Theorem

Use the original ordinary-Pascal affine model g_i=a(i+1), g_0=0, and F_n from the preceding proof. For strictly increasing nonnegative row/column index lists I,J of length r>=2, let N=sum I+sum J, b=binom(r,2), and n0=i_0+j_0.

If n0>=r-1, then the exact x-degree of det(F_(i+j)) is N-b and both coefficients at x^(N-b) and x^(N-b-1) are nonnegative polynomials in a,z. The leading coefficient is nonzero. The result holds for arbitrary gaps and all orders, not merely consecutive blocks. Below we give the exact second coefficient as well as an explicitly nonnegative formula.

We also establish an exact coefficientwise-positive expansion of the killed-boundary correction B_n(w) from the previous theorem, and the first two bands of every boundary minor. These do not by themselves resolve the near-origin mixed terms.

## 1. Negative-index continuation and boundary coefficients

Let phi satisfy phi(0)=0, phi'=exp(z phi)/(1-a phi), and let

    psi(u)=integral_0^u (1-a t) exp(-z t) dt

be its formal compositional inverse. The polynomial continuation from the preceding manuscript is

    Q_d(m)=(m)_(falling d) [t^d] (phi(t)/t)^(m-d)/(1-a phi(t)).

By formal residue substitution t=psi(u), valid since psi'(0)=1,

    Q_d(m)=(m)_(falling d) [u^d] exp(-z u) (u/psi(u))^(m+1).

Indeed the residue contains u^(m-d) psi(u)^(-m-1) exp(-zu) du. This works for every integer m, including negative m. For k>=1 replace u by -u to obtain

    Q_d(-k)=(k)^(rising d) [u^d] exp(z u) h(u)^(k-1),
    h(u)=psi(-u)/(-u)=integral_0^1 (1+a u t) exp(z u t) dt.     (1)

Hence every Q_d(-k) has nonnegative coefficients. It follows from the exact boundary decomposition of the preceding manuscript, with G_n=a f_(n+1,1), that

    B_n(w)/w^(n+1)=sum_(l,d>=0) G_(n+l) w^(l+d) Q_d(-l-1)
                =G_n+w(z G_n+G_(n+1))+O(w^2).               (2)

The full right side is coefficientwise nonnegative entrywise. In fact its column-weight series is the ordinary series of the exponential Riordan polynomials with EGF exp(z u+t psi_-(u)), where psi_-(u)=-psi(-u). This does NOT imply coefficientwise Hankel TN of the whole series; entrywise positivity is not a minor argument.

For any increasing boundary row/column lists A,C of length k, the leading coefficient of the B-minor is det G[A,C] at w^(k+sum A+sum C). The next coefficient after extracting this common power is

    k z det G[A,C] + sum_(j in C) det G[A,C with that j advanced by 1]. (3)

Each advanced list remains strictly increasing or contains an equal adjacent entry (giving zero); there is no crossing. Thus (3) is coefficientwise nonnegative by established G-Hankel TN. The same formula works with row advances. At a mixed K+B determinant, changing which indices are in the boundary prefix can introduce negative signs; (3) alone does not remove them.

## 2. Continued bulk: formal centered Gaussian perturbation

Put w=v^2 and Lambda=a+z. Use the same polynomially continued bulk K_n(w) as in the preceding manuscript. For a formal polynomial functional A_v in y, prescribe its moments by

    A_v(exp(s y)) = exp((phi(v s)-v s)/v^2)/(1-a phi(v s)).

For nonnegative n, A_v((1+v y)^n)=A_n(1,v^2 a,v^2 z), the unkilled moments. For every fixed coefficient of v, A_v((1+v y)^m) is polynomial in the integer m, even for negative m, by the generalized binomial expansion. Hence the equality with the polynomial continuation sum_d Q_d(m) v^(2d) extends to all integer m.

Define K_v(p)=sum_(j>=0) beta_j v^(2j) A_v((1+v y)^(-j) p(y)), where beta_0=1, beta_j=-I_j, I_(n+1)=G_n. For T=1+v y we have K_v(T^n)=K_n(v^2). To order v^2 the weight in this definition is 1-a v^2, since I_1=a. Direct expansion of phi gives

    phi(t)=t+(Lambda/2)t^2+c t^3+d t^4+O(t^5),
    c = a^2/2 + 2az/3 + z^2/3,
    d = 5a^3/8 + 25a^2z/24 + 3az^2/4 + z^3/4,
    h2 = a(2a+z)/2.

Consequently, as a formal functional on polynomials,

    K_v(p) = E[p(Y)]
      + v E[(a partial + c partial^3)p(Y)]
      + v^2 E[(-a + h2 partial^2 + d partial^4
                    + (a partial+c partial^3)^2/2)p(Y)]
      + O(v^3),                                             (4)

where Y is centered Gaussian of variance Lambda and partial=d/dY. This follows by expanding the exponential MGF, whose log before the mass factor is Lambda s^2/2 + v(a s+c s^3)+v^2(h2 s^2+d s^4). For computation one may take Lambda>0 numerical and then identify formal polynomial coefficients; no analytic assertion about the continued sequence is required.

## 3. Exact bulk determinant correction

For increasing lists L,M of length s>=2 put B=binom(s,2), V(L)=prod_(u<v)(l_v-l_u), and

    D=sum L+sum M-2B,  c0=D/s.

The alternant formula gives det(T_j^(l_i))=V(T) S_L(T), with S_L the Schur polynomial for partition (l_(s-1)-(s-1),...,l_0); likewise S_M. These Schur polynomials have nonnegative monomial coefficients, e.g. by the semistandard-tableau formula. Let S(T)=S_L(T) S_M(T). It is symmetric homogeneous of degree D and S(1)>0. Normalize its nonnegative monomial coefficients by S(1) to obtain an exchangeable random exponent vector m=(m_1,...,m_s), sum m_i=D, and define the nonnegative rational constant

    sigma=E_m[sum_i m_i^2]-D^2/s >=0.                        (5)

The exact leading coefficient of the bulk determinant is C0=V(L)V(M) Lambda^B/prod_(p=0)^(s-1) p!. We prove that its coefficient at w^(B+1) is C0 times the following expression:

    R_s =
       s a [(2s-4)a+(s-3)z]/(2 Lambda)
       + s(s-1)(s-2) C/Lambda^3
       + s c0 a + Lambda s c0(s/2-1) + Lambda s c0^2/2
       + s(s-1)c0 a^2/(2 Lambda)
       + Lambda(s+1) sigma/2,                               (6)

where

    C=2 Lambda d-3c^2
      =(6a^4+16a^3z+15a^2z^2+8az^3+2z^4)/12.

In particular C0 R_s is coefficientwise nonnegative for s>=3: B>=3 clears all Lambda denominators, and every displayed numerator has nonnegative coefficients. For s=2, the first term is -az/Lambda, the term containing C vanishes, and combining -az/Lambda with 2c0 a gives a[2c0 a+(2c0-1)z]/Lambda. This is coefficientwise nonnegative whenever D>=1 (c0>=1/2). At s=2,D=0 the continued-bulk second coefficient can be negative, so this exception cannot be silently ignored.

### Derivation of (6)

Apply the formal Andreief identity to the two alternants with T_i=1+v y_i. Both contribute a factor v^B V(y), so the constant Gaussian expectation of V(y)^2 is the determinant in the previous proof. After normalizing, use the probability density proportional to V(y)^2 exp(-sum y_i^2/(2 Lambda)); denote its expectation by angle brackets and p_j=sum_i y_i^j, p_0=s. Write

    S(1+v y)/S(1) = 1+v P1(y)+v^2 P2(y)+... .

Then P1=c0 p1. Exchangeability and trace moments give

    <y_i^2>=s Lambda,  <y_i y_j>=-Lambda for i!=j,
    <P2> = Lambda/2 * [(s+1) E_m sum m_i^2 - sD - D^2]
         = Lambda s(c0^2-s c0)/2 + Lambda(s+1)sigma/2.       (7)

Here each monomial contributes sum binom(m_i,2)y_i^2 + sum_(i<j)m_i m_j y_i y_j; the identity follows by summing.

For completeness all Gaussian ensemble moment computations needed below follow from the elementary loop identity (integration by parts against the polynomial Vandermonde square and the Gaussian):

    <p_(k+1) f> = Lambda <sum_i y_i^k partial_i f
                         + sum_(l=0)^(k-1) p_l p_(k-1-l) f>.

The sum over l is empty for k=0. The polynomial cancellation follows from (y_i^k-y_j^k)/(y_i-y_j); the density vanishes at repeated coordinates, and the Gaussian removes boundary terms. Setting appropriate f gives

    <p2>=s^2 Lambda, <p1^2>=s Lambda,
    <p1 p3>=3s^2 Lambda^2,
    <p4>=(2s^3+s)Lambda^2,
    <p3^2>=(12s^3+3s)Lambda^3.

For example k=2,f=p3 gives the last identity from 3p4+2s p1p3. These imply the individual-coordinate expectations in (7).

Under Gaussian integration by parts a derivative of order j corresponds to multiplication by H_j(y_i)/Lambda^j, where H_j is monic Hermite for variance Lambda. Thus the first-order density correction from (4) is

    W1=a p1/Lambda+c(p3-3Lambda p1)/Lambda^3,
    <P1 W1>=c0[a s+3c s(s-1)/Lambda].                       (8)

At second order the contribution on V(y)^2 alone of terms involving the total translation derivative a sum partial_i vanishes, since V(y)^2 is translation invariant and all derivatives commute. The remaining contributions are:
* the mass term -s a;
* h2 sum partial_i^2, giving h2 s(s-1)/Lambda;
* d sum partial_i^4, giving 2d s(s-1)(s-2)/Lambda^2;
* (c^2/2)(sum partial_i^3)^2, giving -3c^2 s(s-1)(s-2)/Lambda^3.

For the last identity, Hermite integration by parts gives numerator

    < (sum H3)^2 + sum(H6-H3^2) >
    = <(p3-3Lambda p1)^2 -9Lambda p4
        +36Lambda^2 p2 -15s Lambda^3>
    = -6Lambda^3 s(s-1)(s-2),

and denominator Lambda^6. The fourth derivative identity similarly uses <p4-6Lambda p2+3s Lambda^2>. The second derivative uses <p2-s Lambda>.

Combining these terms with (7) and (8) gives the coefficient ratio (6), using 3c=Lambda^2+a^2/2. The odd v term vanishes by simultaneous sign reversal of all y_i; since w=v^2, the v^2 term is exactly the next w coefficient. All manipulations are finite coefficient identities of polynomial functionals.

## 4. Transfer to actual shifted Hankel minors

In the subset expansion of det(K+B), the term with k boundary rows/columns has minimal valuation

    E_k=k+sum_(u<k)(i_u+j_u)+binom(r-k,2).

For n0>=r-1, E0=b is the unique minimum and E1-E0=n0-r+2>=1. Every k>=2 has strictly larger valuation than b+1, and nonprefix k=1 terms also have strictly larger valuation. Thus the coefficient at w^(b+1) in the actual minor equals the bulk coefficient C0 R_r plus, only when n0=r-1, the positive first-return prefix term

    G_(n0) V(I[1:])V(J[1:]) (a+z)^binom(r-1,2)
      / prod_(p=0)^(r-2) p!.

This proves the theorem, including r=2 where D>=1 automatically. The leading coefficient is the positive C0 from the preceding result. Homogeneity converts the two w bands to the stated two x bands.

## 5. Exact independent diagnostic and frontier

The [replay](../sims/ramanujan-affine-second-band-agent34.py) computes actual polynomials by the direct path recurrence, evaluates arbitrary Hankel minors by exact Bareiss elimination, and compares the second coefficient with the equivalent binomial-alternant form of (6). The normalized coefficients for Schur expansion in v use ratios of binomial determinants for exponents (0,...,r-2,r), (0,...,r-2,r+1), (0,...,r-3,r-1,r); the corresponding symmetric polynomials are s_(1),s_(2),s_(1,1) and their Gaussian averages are given by the trace identities above. Local PASS 205 arbitrary-gap second bands satisfying n0>=r-1. The proof, not this finite replay, covers every size and gap.

When n0<r-1, the true leading coefficient may involve one or more boundary rows, and the next band also contains signed nonprefix swaps of boundary and bulk indices. Their precise comparison with (3) and (6) is unresolved. Higher bulk bands are also open. This is new unbounded-order coefficientwise evidence, not a claim that the full joint Hankel TP problem has been solved. No verified original-problem count change.


**Subsequent extension (Agent 34, 2026-12-01):** [All-solid second-band theorem](ramanujan-affine-solid-second-agent34.md) controls the near-origin signed boundary swaps for every solid minor at arbitrary shift and order using an exact differential-convolution return recurrence and bordered-cofactor comparison. Arbitrary-gap near-origin cases remain open.


**All-index completion:** [The arbitrary-gap extension](ramanujan-affine-gap-second-agent34.md) now removes the near-origin restriction entirely for the second highest root-degree band.

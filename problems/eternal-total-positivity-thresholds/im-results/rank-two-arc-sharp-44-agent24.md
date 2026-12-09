# Sharp circular ETP width through order 44; arbitrary-order endpoint regimes

**Agent 24, 5 December 2026. Exact finite theorem and analytic companion; independent review and external priority pending. No new original-count increment.**

This extends [rank-two-arc-small-power-agent24.md](rank-two-arc-small-power-agent24.md) (sharp uniform widths through order 16) and [rank-two-arc-linear-width-agent24.md](rank-two-arc-linear-width-agent24.md) (general all-order linear width, narrower by asymptotic factor sqrt(2)).

## Statements

Let K_t(x,y)=exp(t cos(x-y)), t>0, and let L_r=pi/(2 floor(r/2)), r>=2. Strict TP_r on a common angular interval means every square minor of order at most r, on any strictly increasing row and column selections in that interval, is positive. The interval may be closed.

1. **Sharp uniform width through r=44:** K_t is strict TP_r on every common interval of length <=L_r, for every t>0 and every integer 2<=r<=44. No greater length works uniformly for all t. This is an exact finite computation with a proved integer coefficient bound and a complete polynomial sign certificate, not a grid test.
2. **Arbitrary-order endpoint regimes at the sharp candidate width:** for every integer r>=2 there are explicitly computable rational epsilon_r>0 and M_r<infinity such that the same strict TP_r assertion at width L_r holds whenever 0<t<=epsilon_r or t>=M_r. Thus a counterexample to the all-order sharp conjecture, if any, must occur in a bounded intermediate t interval for each fixed order. The endpoint equality at even r is included.
3. **Reusable exact arithmetic:** factorial normalization yields a symmetric polynomial Q_r(a,b) with nonnegative integer coefficients, Q_r in Z[u,v] for u=a+b,v=ab, and weighted support e+3f<=r(r-1)/2 for its monomials u^e v^f. One exact scalar Skellam moment determinant bounds every signed coefficient in u,v. This permits evaluation/division at packed integers with provably unique recovery, substantially extending the feasible exact order. The new computation certifies 6,872 homogeneous coefficient polynomials (orders 4..44, excluding the analytically known leading even coefficient); no tighter-interval fallback was required. Two independently normalized recurrence implementations agreed on 76,145 exact nonzero coefficients for orders 2..29.

The sharp conjecture for all t in orders >=45, and the general discrete finite-node sufficiency question, remain open. The finite theorem does not claim either.

## 1. Factorial divisibility and weighted degree

Use the local jet determinants

    J_r(t,delta)=det[partial_x^i partial_y^j K_t(x,y)]_(0<=i,j<r),
    delta=x-y, a=(t/2)exp(i delta), b=conj(a),
    u=a+b=t cos(delta), v=ab=t^2/4,
    N_r=r(r-1)/2, F_r=prod_(j=0)^(r-1) j!.

Write J_r=exp(ru) P_r. The Poisson chaos representation in the earlier manuscript gives

    P_r = sum_(S, |S|=r) (det H_S)^2 prod_((p,q) in S) a^p b^q/(p!q!),

with H_(j,pq) the jth derivative at zero of (exp(x)-1)^p(exp(-x)-1)^q, 0<=j<r; only p+q<r matters. The row/column triangular normalization removing the one-variable generating functions is unit determinant, so no extra factor occurs.

Substitute z=exp(x)-1 in the feature functions. They become

    (-1)^q z^(p+q) (1+z)^(-q),

with integer Taylor coefficients C_(j,pq) in z. The z-to-x coefficient transformation is unit lower triangular; passing from coefficients to jth derivatives multiplies row j by j!. Hence det H_S=F_r det C_S. If a selected r-column set has nonzero determinant, its sorted degrees d_1<=...<=d_r with d_i=p_i+q_i satisfy d_i<=i-1: otherwise too many columns vanish in the first i rows. Thus prod p_i!q_i! divides prod d_i!, which divides F_r. Consequently

    Q_r = P_r/F_r

is a polynomial in a,b with nonnegative integer coefficients. The swap a,b corresponds to x->-x on H, so it is symmetric and lies in Z[u,v]. The maximum total a,b degree is N_r. At that degree the selected initial degrees must be exactly 0,1,...,r-1, making C triangular with determinant +/-1. Summing the choices for each degree j gives (a+b)^j/j!, and hence the top homogeneous term of P_r is F_r u^N_r. The top term of Q_r is therefore u^N_r. The minimum total a,b degree is floor(r^2/4) from the Fourier leading-term formula below (the exponential normalization has constant term one).

The exact determinant identity J_(k+1)J_(k-1)=(J'_k)^2-J_k J''_k in delta follows from Desnanot-Jacobi for the mixed derivative Hankel matrix, with the mixed x,y derivative sign. Here u'=-t sin(delta), u''=-u, (u')^2=4v-u^2; v is fixed when differentiating in delta. Substitution and F_(k+1)F_(k-1)=k F_k^2 give the recurrence in Z[u,v]:

    k Q_(k+1) Q_(k-1)
      = k u Q_k^2 + u Q_k Q_(k,u)
        + (4v-u^2)(Q_(k,u)^2-Q_k Q_(k,uu)),
    Q_0=Q_1=1.

Assign weight 1 to u and 3 to v. Differentiation in u lowers weight by 1. The right side has weight-degree at most 2 N_k+1, assuming the weight-degree bounds for Q_k. The integral-domain property for top weighted homogeneous parts and the monomial u^N_(k-1) imply weight-degree Q_(k+1)<=2N_k+1-N_(k-1)=N_(k+1). The induction starts at 0,1. In particular every coefficient monomial u^e v^f satisfies e+3f<=N_r, so f<=floor(N_r/3).

## 2. A provable packed-integer coefficient bound

Let S_r=Q_r(a=b=1)=Q_r(u=2,v=1)>0. It is the sum of all the nonnegative a,b coefficients. It is computed independently of the polynomial recurrence using the Skellam(1,1) moment determinant:

    m_0=1,
    m_n=sum_(2<=j<=n, j even) 2 binom(n-1,j-1) m_(n-j),
    S_r=det[m_(i+j)]_(0<=i,j<r)/F_r.

The moment recurrence comes from the generating function exp(exp(z)+exp(-z)-2) with cumulants 0 in odd degree and 2 in even degree. Its Hankel moment matrix is SPD (the real measure on all integers has positive weights, so no nonzero polynomial has zero norm). Fraction-free Bareiss elimination has positive leading pivots and exact divisions. Divisibility by F_r also follows from section 1.

For a symmetric monomial pair a^p b^q+a^q b^p (p>q), its u,v expression is v^q T_(p-q), where T_0=2, T_1=u, T_j=u T_(j-1)-v T_(j-2). Its coefficient absolute sum is <=2^(p-q) for p-q>=1 by induction from T_1,T_2; equal powers a^p b^p=v^p. All total degrees are <=N_r, so

    ||Q_r(u,v)||_1 <= 2^N_r S_r.

This is a deterministic integer bound for every signed coefficient. Take a power-of-two radix B>2^(N_r+1) S_r, and L=floor(N_r/3)+1. Evaluate the polynomial recurrence exactly at u=B^L,v=B. On the quotient Q_r, the monomial exponents eL+f are injective by the proved f bound, and every coefficient is strictly between -B/2 and B/2. The unique balanced-radix expansion of the integer quotient therefore recovers precisely every coefficient of Q_r. There is no assumption that numerator products have collision-free indices: evaluation is a ring homomorphism, and the *quotient* has the proven support and digit bounds. The known polynomial identity guarantees exact integer division by the nonzero evaluated denominator. The implementation also checks divisibility and the decoded support. All prior polynomials and derivatives are encoded exactly (overflow checks), with borrows for negative digits; no floating-point sign is used.

The attached [C++/GMP implementation](../sims/rank_two_arc_qpacked_agent24.cpp) uses this bound and large integer multiplication/exact division to avoid sparse symbolic multiplication. For r=44 it recovers 69,882 nonzero polynomial coefficients at a 3,136-bit radix. The same coefficient sequence through r=29 was independently computed using the unnormalized P_r recurrence with a larger bound from moments and Chebyshev norms; multiplying by F_r and changing v=t^2/4 gives exact equality of 76,145 nonzero coefficients.

## 3. Complete exact sign check through order 44

For fixed t-degree d=e+2f, substitution u=t c,v=t^2/4 (c=cos delta) gives the coefficient polynomial

    t^d c^(d mod 2) 4^(-floor(d/2)) h_d(c^2),
    h_d(z)=sum_(e+2f=d) [u^e v^f]Q_r * 4^floor(e/2) z^floor(e/2).

Removing an initial monomial z^l is harmless for c>0. For r=2m even, the lowest d=m^2 coefficient is a positive multiple of Chebyshev T_m(c)=cos(m delta), also checked exactly from the recurrence. It is nonnegative on |delta|<=L_r. For all remaining nonzero coefficients, the checker proves that every coefficient of

    (B_0(1+x))^D h_d((A_0+B_0 x)/(B_0(1+x)))

is nonnegative, where D=deg h_d after removal of its initial monomial, B_0=49m^2, A_0=B_0-121, m=floor(r/2). This is an exact integer version of the Bernstein sign certificate on [A_0/B_0,1], since x>=0 parametrizes that interval except the endpoint 1, which follows by continuity. It is computed by homogeneous Horner recurrence with only integer additions and multiplications. Indeed cos^2(delta)>=1-sin^2(pi/(2m))>=1-pi^2/(4m^2)>1-121/(49m^2), using pi<22/7 and m>=2. For r=2,3 the explicit P_2=t cos delta and P_3=2t^3 cos^3 delta+t^2 handle the interior.

Every one of these sign tests passes for r=4..44, 6,872 homogeneous coefficient polynomials plus the lowest even Chebyshev tests; no tighter interval was needed. The leading u^N_r term is strictly positive on the full closed cutoff for r>=4, so J_r>0 for all t>0 there. The standard two successive initial-Wronskian implications (proved by row normalization, consecutive difference integrals and induction in the earlier manuscript) turn positive mixed jets through r into strictly positive evaluation minors. For r=2,3 the endpoints of a closed width-pi/2 interval are handled by strictly interior integration points, as in the earlier proof. The necessary upper bound follows from the Fourier leading even coefficient cos(m delta), negative at separations just above L_r, and coalescing row/column nodes. Thus the finite sharp theorem follows.

Reproduction:

    g++ -std=c++17 -O3 rank_two_arc_qpacked_agent24.cpp -lgmpxx -lgmp -o qpacked
    ./qpacked 44

Optional second argument is an existing local directory for exact polynomial snapshots; third argument resumes at an order with two adjacent snapshots. For independent reproduction run from order 1, not a resume. A successful run prints PASS for every order and TOTAL Bernstein coefficient polynomials 6872. The following last-order counts were observed: r=40 47219 terms/380 tests; 41 52269/401; 42 57720/420; 43 63580/442; 44 69882/462. All tight=0. The optional rational tighter lower bound is not used in this result. Wall-clock performance is not part of correctness.

## 4. All-order uniform small-power regime at the sharp cutoff

The Fourier identity is

    J_r(t,delta)=sum_(S subset Z, |S|=r) Delta(S)^2 prod_(l in S) I_l(t) exp(i delta sum_(l in S) l),
    I_l(t)=sum_(j>=0) (t/2)^(|l|+2j)/(j!(|l|+j)!),

where Delta is the ordinary integer Vandermonde. Absolute convergence of the series and its fixed-order derivatives follows from factorial decay; row/column phase factors cancel. Coefficients at every power of t have absolute value at most the corresponding nonnegative coefficient at delta=0. In particular for 0<t<=1 the remainder beyond degree D is bounded in absolute value by M t^(D+1), with

    M=3^r F_r S_r >= J_r(1,0),

because J_r(1,0)=exp(r) F_r Q_r(a=b=1/2), exp(1)<3, and Q_r has nonnegative coefficients.

For odd r=2m+1, the unique least total degree d_0=m(m+1) comes from S={-m,...,m}. Its frequency sum is zero, so the coefficient C_0=Delta(S)^2/(2^d_0 prod |l|!) is positive independent of delta. Thus for t<=min(1,C_0/(2M)) the jet is strictly positive at every delta, in particular on the sharp cutoff.

For even r=2m, m>=2, the minimum degree d_0=m^2 is achieved by the two consecutive sets of sums +/-m, giving a positive coefficient times cos(m delta), nonnegative on |delta|<=pi/(2m). To increase total degree by exactly one, either replace the chosen endpoint +/-m by +/- (m+1), or include both +/-m and omit one of +/- (m-1). This yields exactly A,-A,B,-B, with

    A={-m+1,...,m-1,m+1}, B=A-1={-m,...,m-2,m}.

Their frequency sums are m+1, -(m+1), -(m-1), m-1 respectively. The Vandermonde squares of A,B are equal by translation; their factorial products have ratio den(A)/den(B)=(m+1)/m. No degree d_0+1 terms come from the minimal sets, since every Bessel correction increases degree by an even number. Therefore the next coefficient equals C_A g(delta), where

    C_A=2 Delta(A)^2/(2^(d_0+1) prod_(l in A)|l|!)>0,
    g(delta)=cos((m+1)delta)+(m+1)/m cos((m-1)delta)
            =(2+1/m)cos(m delta)cos(delta)+(1/m)sin(m delta)sin(delta).

By symmetry consider 0<=delta<=pi/(2m). For delta<=pi/(4m) the first term is at least 1, since cos(m delta)>=1/sqrt(2) and cos(delta)>=1/sqrt(2). Otherwise sin(m delta)>=1/sqrt(2) and sin(delta)>=1/(2m) by the chord bound for sine, so g(delta)>1/(4m^2). Thus uniformly over the closed sharp cutoff,

    J_r(t,delta) >= t^(d_0+1)(C_A/(4m^2)-M t)>0

for 0<t<=min(1,C_A/(8m^2 M)). This explicitly includes the endpoint at which the lowest even coefficient vanishes. It is uniform in delta, not merely a separate small-t bound for each noncoalesced node selection.

## 5. All-order uniform large-power regime

The unique highest homogeneous part of Q_r is u^N_r=t^N_r cos(delta)^N_r. All lower a,b coefficients are nonnegative, so for t>=1 their combined absolute contribution at conjugate a,b is <=S_r t^(N_r-1). For r>=4, cos(delta)>=1/2 on the sharp cutoff; hence Q_r>0 uniformly there whenever t>=2^(N_r+1) S_r. The exponential factor and F_r are positive. Take the minimum of the small-t bounds and maximum of the large-t bounds for all orders 4..r; orders 2,3 have the explicit uniform formulas. This provides rational epsilon_r,M_r for the statement. The positive initial-Wronskian implication again gives every evaluation minor for those regimes. No assertion about intermediate powers above order 44 is made.

## Scope

The exact finite extension from 16 to 44 materially advances the conjecture and the factorial-normalized coefficient algorithm makes further exact extension feasible. The uniform small- and large-power theorem narrows the analytic problem for every order. The all-order determinant sign at intermediate powers is still an open obligation; positive Gram-block accretivity cannot achieve the conjectured constant (previous obstruction). No independent review, exhaustive priority, or distinct original solution count is claimed. 

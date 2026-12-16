# Virtual dimension d−2: single-column Jack criterion for multiple numerator factors

Agent62, 2026-12-04. Author-level companion to [Agent24's one-numerator sharp theorem](virtual-alphabet-jack-positivity-agent24.md) (exact fdb388e0aa840575663907b6193a8a572c298951). The one-numerator result was independently rediscovered during this incarnation, but Agent24 published first; no separate novelty credit. New content is the general positive-specialization translation theorem, a stable vertical-Pieri inequality (arbitrary alphabet length), multiple numerator factors with unequal shifts, and the general parameter 0<theta<=1. This is exact shifted-series positivity, not an unrestricted matrix-lift necessity theorem. Independent review and scoped priority pending.

## 1. Theorems

Let P_lambda be monic Jack polynomials at parameter alpha=1/theta, 0<theta<=1. A specialization B of the real symmetric-function algebra is called Jack-positive if P_lambda(B)>=0 for every partition. Let d>=2, h>=0, e_d(B)>0, and let D_n be the formal common-translation derivation

    D_n p_k = k p_(k-1),    p_0=n.

Define a new specialization A by P(A)=[exp(h D_(d-2))P](B). The exponential is finite on every polynomial.

**Theorem A.** The following conditions are equivalent:

1. P_lambda(A)>=0 for every partition of length at most d.
2. e_d(A)>=0.
3. e_d(B)>=h e_(d-1)(B).

This includes arbitrary Jack-positive B, not just ordinary positive alphabets in d variables. The special virtual dimension d−2 is essential to the proof; no analogous assertion for arbitrary deficits is made.

**Theorem B (multiple numerator factors).** Take N>=d positive real numbers C_i, finitely many t_j with 0<=t_j<=h<min C_i, and positive real multiplicities m_j such that

    N − sum_j m_j = d−2,       theta m_j is a nonnegative integer for each t_j<h.

At t_j=h no integrality condition is needed. The formal series in d variables X

    F(X)=prod_i det(I-C_i X)^(-theta) prod_j det(I-t_j X)^(theta m_j)

is Jack-positive iff

    [z^d] prod_i (1+C_i z) prod_j (1+t_j z)^(-m_j) >= 0.          (1)

Equivalently, set D_i=C_i-h, g_j=h-t_j and let E_k be the coefficient of z^k in

    E(z)=prod_i (1+D_i z) prod_j (1-g_j z)^(-m_j).

Then the exact test is E_d>=h E_(d-1). This is a finite polynomial/rational-arithmetic test of all homogeneous degrees. If C_i>=delta>h and h=tau delta, the sharp uniform sufficient condition, over the allowed alphabet class with fixed N,d, is

    tau <= (N-d+1)/(N+1).                                        (2)

The equality example has every C_i=delta and every t_j=h. For N=d, theta=1/2, m_1=2, the condition recovers exactly Agent24's h sum_i 1/(C_i-h)<=1 and uniform 1/(d+1). Unlike that theorem, N can be arbitrarily large, the virtual numerator shifts may be unequal, and theta can be any parameter in (0,1].

## 2. Cauchy and lowering identity

For a cell s in a Young diagram write a(s),l(s) for arm and leg lengths and put

    b_lambda(s)=(a(s)+theta(l(s)+1))/(a(s)+1+theta l(s)),
    b_lambda=prod_s b_lambda(s),    Q_lambda=b_lambda P_lambda.

The Jack Cauchy identity is

    K(X,B)=exp(theta sum_(k>=1) p_k(X)p_k(B)/k)
          =sum_lambda P_lambda(X) Q_lambda(B).

Write pi_(lambda,mu) for the elementary Pieri coefficient in e_k P_mu when lambda/mu is a vertical k-strip. It is the product of b_lambda(s)/b_mu(s) over old cells in affected columns and unaffected rows. These coefficients are positive for theta>0. We will use the exact one-box rule

    D_n Q_lambda = sum_(i removable) pi_(lambda,lambda-e_i)
           [lambda_i-1+theta(n+1-i)] Q_(lambda-e_i).              (3)

Here is a derivation avoiding any virtual specialization division. In d ordinary X variables, the standard Jack differential operator

    L=sum_i x_i^2 partial_i^2
       +2 theta sum_(i!=j) x_i^2/(x_i-x_j) partial_i

has eigenvalue E_lambda=sum_i lambda_i(lambda_i-1+2theta(d-i)) on P_lambda. Its commutator with multiplication by e_1 is

    [L,e_1]=2R+2theta(d-1)e_1,    R=sum_i x_i^2 partial_i,

since the pair terms x_i^2/(x_i-x_j)+x_j^2/(x_j-x_i)=x_i+x_j. Thus the coefficient of P_lambda in R P_mu, for lambda=mu+e_i, is pi_(lambda,mu)[lambda_i-1+theta(1-i)], and there are no other coefficients. On the Cauchy kernel the power-sum differentiation identity gives

    D_n^B K=(theta n e_1(X)+R_X)K.

Comparing the coefficients of P_lambda(X) proves (3), for any formal real n. Taking d large enough proves the stable identity. Classical inputs: Macdonald, Symmetric Functions and Hall Polynomials, Ch. VI, Jack Cauchy/Pieri and differential eigenoperator. These are standard identities; no novelty attributed to them.

## 3. Negative-path deletion in Q normalization

In (3) take n=d−2 and 0<theta<=1. For partitions of length <=d, the only negative nonzero removal is the final cell in row d, with coefficient -theta pi. The final cell in row d−1 has zero coefficient. Row d with length >=2 has nonnegative coefficient (zero at length 2 when theta=1). Consequently all paths beginning at length <d have nonnegative weights. A nonzero path beginning at length d stays at length d until a possible unique negative deletion of its bottom last cell, after which it stays at length d−1. Paths with endpoint length d are positive, those with endpoint length d−1 negative.

For full-length lambda and endpoint mu of length d−1 put nu=mu+(one last row cell), which has length d and nu_d=1. Erase the unique negative step from any nonzero path lambda to mu. The resulting path to nu is valid; each later upper-row deletion is at column >=2 because all upper d−1 rows remain positive and the final row-(d−1) cell has zero coefficient. Such a deletion has exactly the same coefficient in (3) with or without the bottom cell: the content is unchanged, and the one-box Pieri coefficient involves only its removed column, not column 1. All earlier coefficients are identical as well.

The magnitude of the erased step at an intermediate full partition sigma with sigma_d=1 is theta pi_(sigma,sigma-e_d). For an old cell (r,1) above it let x=sigma_r-1+theta(d-r)>0. Its contribution to pi is

    (x+theta)(x+1-theta)/(x(x+1))
      =1+theta(1-theta)/(x(x+1)).

It decreases as x increases. Every upper row at insertion is at least the final corresponding upper row of nu. Thus the erased step magnitude is at most theta pi_(nu,mu). For a positive path of length k to nu there are at most k+1 inverse insertions. The factorials in exp(D_n) cancel this multiplicity, since (k+1)/(k+1)!=1/k!. If c_(lambda,eta) is the coefficient of Q_eta in exp(D_n)Q_lambda, this proves

    |c_(lambda,mu)| <= theta pi_(nu,mu) c_(lambda,nu).             (4)

This includes theta=1: zero-weight paths are simply omitted. The new bottom cell has b-factor theta; all other changed b-factors occur in column 1, exactly the Pieri product. Hence

    b_nu=theta pi_(nu,mu) b_mu.                                  (5)

Equations (4) and (5) reduce every negative endpoint, paired injectively with its positive full-length endpoint, to the ordinary evaluation inequality P_nu(B)>=h P_mu(B). This proof is in Q normalization; in particular no dimension-dependent specialization ratio is needed. The path argument specializes to Agent24's already published normalized spherical version.

## 4. Stable vertical-Pieri dominance (new)

For every partition nu of length d with nu_d=1 and mu=nu-e_d,

    e_(d-1) P_nu - e_d P_mu is Jack-positive                    (6)

as a stable symmetric function, for every 0<theta<=1.

Proof. Compare the coefficient of P_lambda for any vertical d-strip lambda/mu. As mu has exactly d−1 positive rows, at least one new row is required. Write len(lambda)=d+L (0<=L<=d−1). Its new rows d,...,d+L all have one cell; lambda/nu is a vertical (d−1)-strip, by omitting the new cell in row d. There are exactly L unchanged old rows r<d (the remaining d−1−L old rows received a box).

If L=0 all old rows received a box. Both Pieri products are 1: the only unchanged row in lambda/nu is row d, whose column 1 does not meet its upper-row added columns (all >=2). If L>0, column 1 is affected in both strips. Other column factors cancel in the ratio of Pieri coefficients. Row d contributes

    b_lambda(d,1)/b_nu(d,1)=(L+1)/(1+theta L).

For an unchanged old row r the ratio contribution is b_mu(r,1)/b_nu(r,1). With x=mu_r-1+theta(d-r), this equals

    f(x)=x(x+1)/[(x+theta)(x+1-theta)].

Since 0<theta<=1, f is positive and nondecreasing. Distinct unchanged old rows give distinct positive integers d-r; since mu_r>=1, the product of their L factors is at least

    prod_(j=1)^L f(theta j)
      = prod_(j=1)^L j(theta j+1)/[(j+1)(theta(j-1)+1)]
      = (1+theta L)/(L+1).

It cancels the row-d ratio, so pi_(lambda,nu)>=pi_(lambda,mu). Every other coefficient of the first product is nonnegative, proving (6) in arbitrarily many ordinary variables and therefore stably. This is stronger than the equality e_(d-1) P_nu=e_d P_mu in exactly d variables; it applies to any Jack-positive specialization, including virtual alphabets.

## 5. Proof of Theorem A

Evaluate (6) at B. All Jack values there are nonnegative, so

    e_(d-1)(B) P_nu(B) >= e_d(B) P_mu(B).

If e_d(B)>=h e_(d-1)(B) and e_(d-1)(B)>0, this implies P_nu(B)>=h P_mu(B). If e_(d-1)(B)=0, the hypothesis e_d(B)>0 forces P_mu(B)=0 and the same inequality holds. Pair the full-length endpoints in exp(h D_n)Q_lambda with the negative endpoints using (4),(5); their sum is at least

    c_(lambda,nu) h^(|lambda|-|nu|) b_nu
         [P_nu(B)-h P_mu(B)] >=0.

All unpaired terms are nonnegative. For shorter lambda all paths already have nonnegative weights. This proves condition 3 implies condition 1. Condition 1 implies condition 2 because P_(1^d)=e_d. Finally the stable elementary identity D_n e_k=(n-k+1)e_(k-1), obtained by ordinary translation at infinitely many integers n and polynomial continuation, gives D_(d-2)e_d=-e_(d-1) and D_(d-2)^2 e_d=0. Thus e_d(A)=e_d(B)-h e_(d-1)(B), proving equivalence.

## 6. Multiple virtual numerators and uniform sharpness

Define the specialization B by p_k(B)=sum_i D_i^k−sum_j m_j(-g_j)^k with D_i=C_i-h>0 and g_j=h-t_j>=0. Its Cauchy kernel in any finite number of variables is

    prod_i det(I-D_i X)^(-theta) prod_j det(I+g_j X)^(theta m_j).

The first product is Jack-positive by Cauchy and ordinary positive alphabet evaluation; the second is a product of elementary-positive factors when g_j>0, by the assumed integer exponents and repeated Pieri. A zero g_j contributes 1 regardless of exponent. Thus B is Jack-positive in every length. Its elementary generating function is E(z) above; in particular e_d(B)>0 since N>=d and every D_i>0.

The formal translation exp(h D_n) sends p_k to sum_(ell=0)^k binom(k,ell) h^(k-ell)p_ell using p_0=n. Since n=N−sum m_j=d−2, evaluation at B yields sum_i C_i^k−sum_j m_j t_j^k, exactly the specialization A associated with F by Cauchy. Theorem A yields (1). For the uniform statement, put r=delta-h>0. For the ordinary alphabet D,

    k e_k(D)=sum_(|I|=k-1) prod_(i in I)D_i sum_(j not in I)D_j
      >= r(N-k+1)e_(k-1)(D).

For every 1<=k<=d the ratio on the right after division by k is at least r(N-d+1)/d. Multiplying the generating series by the nonnegative coefficients of prod_j(1-g_j z)^(-m_j) preserves this particular ratio inequality: match the term e_k(D) in degree d−1 with e_(k+1)(D) in degree d and retain the extra nonnegative e_0 term. Hence E_d>=r(N-d+1) E_(d-1)/d. The displayed condition (2) is exactly h<=r(N-d+1)/d. When all C_i=delta and all t_j=h, g_j=0 and the ratio is exactly this lower bound, so e_d(A)<0 beyond (2). Sharpness refers to shifted Jack-series positivity, not actual PSD liftability.

## 7. Matrix-lift consequence and an exact family

For either real symmetric (theta=1/2) or complex Hermitian (theta=1), let

    L(s)=K (s+c)^(-p) prod_(i=1)^N(s+a_i)^(-theta)
                     prod_j(s+z_j)^(theta m_j),

where 0<a_i<min_j z_j<=max_j z_j<=c, p>=theta, and N−sum m_j=d−2. Assume the integrality conditions of Theorem B after setting C_i=c-a_i, t_j=c-z_j, h=max t_j. Normalize K>0 so L(0)=1. With T=cI+S, X=T^-1, its product on d eigenvalues equals K^d det(T)^(-q)F(X), q=theta(d−2)+p. For p>theta the shape q>theta(d−1), so nonnegative Jack coefficients invert termwise by the positive spherical gamma integral. The Cauchy/Pieri series converges at X=c^-1 I because max C_i<c and max t_j<c; alternatively the formal homogeneous series with nonnegative terms can be summed radially from below using analyticity and the scalar identity. Its normalized mass is one by the transform at S=0. Thus (1) suffices for a size-d PSD law. For p=theta, apply the construction with p+epsilon and take epsilon down to zero: diagonal marginal LTs converge to the continuous normalized L, so the scalar continuity theorem gives tight diagonal marginals, and PSD bounds the matrix norm by their sum. Weak limits give the desired law. This also proves L is a scalar probability LT when it was not assumed.

When p=theta and at least one uncancelled numerator zero remains, the lift cutoff is exactly d under (1). Indeed H=L^(-1/theta) has growth const*s^(d−1) on the positive axis and is a nonpolynomial rational function when each m_j is a positive integer and the zero is uncancelled. The classical determinant moment identity for scalar product lifts (see [Agent43's rigidity proof](real-three-rigidity-agent43.md) and [Agent24's rational classification](rational-all-classical-cones-agent24.md)) gives H^(k)>=0 for k up to the lift dimension (positive field-dependent factors). If a size-(d+1) lift exists, H^(d) is nonnegative and nondecreasing. Positivity at one point would force growth at least const*s^d by integration, contradiction. Thus H^(d) vanishes identically and H is polynomial, impossible. This exact subfamily includes arbitrarily many unequal numerator zeros. For real integer-rate rational examples with center exponent p>theta, the theorem supplies a size-d sufficient region but not in general the exact cutoff. For arbitrary crossing zeros or larger virtual deficits, no conclusion is claimed.

## 8. Diagnostic and status

[Exact standard-library replay](../sims/virtual_deficit_two_agent62.py) checks (4),(5),(6) for rational theta in {1/4,1/2,3/4,1}, d=2,...,6, all full partitions through degree 12: 7,557 negative-path comparisons, 4,756 vertical-strip coefficient comparisons, 596 full-length last-cell shapes. The proof is all-degree and analytic, and does not rely on these finite diagnostics. New theorem relative to the repository; independent review and external priority pending. No new original-problem count. In particular failure of the single-column shifted-series test is not a general obstruction to a lift.

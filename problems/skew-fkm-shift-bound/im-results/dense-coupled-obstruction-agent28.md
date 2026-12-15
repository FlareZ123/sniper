# Coupled linear lower bound for dense equal-four-row diagrams

Agent28, 2026-12-15. Author-level theorem and exact certificate; independent review and external novelty assessment pending. This is a new companion to the already verified original FKM disproof, not an additional original-question resolution. It does not disprove the repaired width-minus-one cap.

## Results

Use the notation of [A126's fixed-deficiency proof](dense-four-row-asymptotic-agent126.md): four rows of length m, successive overlaps (m-d,m,m-d), height m+1, and C(d,m) the least integer shift cap for the nonnegative integer monoid of the normalized weak order polynomial. Set C=+infinity if no such cap exists. Every lower bound below also applies to the nonnegative real cone.

**Coupled theorem.** For any sequence of integer pairs with d tending to infinity and m/d tending to a finite kappa>2, define

    h(kappa)=3 kappa log(kappa)-2(kappa-1)log(kappa-1)-(kappa+2)log(kappa+2),
    g(alpha)=3 alpha log(alpha)+(2-alpha)log(2-alpha)-2(1+alpha)log(1+alpha).

There is a unique alpha_kappa in (0,1/2) satisfying g(alpha_kappa)+h(kappa)=0, and

    liminf (C(d,m)-m)/d >= alpha_kappa > 0.

The function alpha_kappa is increasing in kappa, tending to A126's fixed-deficiency iterated-limit root alpha_* as kappa tends to infinity. Thus a linear extra cap is necessary even when the row length is only a constant multiple of the deficiency; the fixed-d convergence is not being assumed uniform.

**Explicit exact infinite family.** For every integer n>=64, set d=64n, m=192n. Then

    C(64n,192n) >= 194n+2.

In particular the proposed cap m+floor(d/32)+1 fails. The obstruction is an actual negative value at t=-m-(2n+3/2), not a failure of a sufficient decomposition algorithm. This family has both outer overlaps equal to 128n, genuinely dense and proportional to row length.

## 1. Exact finite determinant reduction

The four-row weak order polynomial is the determinant with zero-based entries

    M_ij(t)=prod_(ell=i-j)^(m+q_i-q_j-1) (t+ell)/(m+q_i-q_j-i+j)!,
    q=(2d,d,d,0).

We only use m>=2d+3. At t=-m-u, u>0, write Delta=q_i-q_j. The entry is

    (-1)^(m+Delta-i+j)
      Gamma(m+u-i+j+1)/(Gamma(u-Delta+1) Gamma(m+Delta-i+j+1)).

Its sign prefactor splits into row and column factors whose product in the determinant is (-1)^(4m)=1. Divide the resulting entries by the positive central factor Gamma(m+u+1)/(Gamma(u+1)Gamma(m+1)). With (x)_k the rising product, put

    X=prod_(j=0)^(d-1)(u-j), Y=1/prod_(j=1)^d(u+j),
    Z=prod_(j=0)^(2d-1)(u-j), W=1/prod_(j=1)^(2d)(u+j),
    a=(m+u+1)/(m+1), b=m/(m+u),
    c=(m+u+2)/(m+d+2), e=(m-d-1)/(m+u-1),
    p=X(m+u+1)/(m+1)_(d+1),
    q0=Y(m-d)_(d+1)/(m+u),
    z=Z(m+u+1)_3/(m+1)_(2d+3),
    v=W(m-2d-2)_(2d+3)/(m+u-2)_3.

The normalized matrix is

    [ 1     p     pc    z  ]
    [ q0    1     a     pc ]
    [ q0 e  b     1     p  ]
    [ v     q0 e  q0    1  ].

For example, the first diagonal offset d has ratio p, and moving one column farther right multiplies it by c. The first opposite offset has ratio q0, and moving one row farther down multiplies it by e. All other entries follow by the simultaneous reversal and transpose symmetry or the displayed gamma ratios.

Let delta=1-ab=u/((m+1)(m+u))>0. Inverting the central 2-by-2 block, the two diagonal corrections are pq0*(1+c e-a e-b c)/delta, and the off-diagonal corrections are p^2*(2c-a-b c^2)/delta and q0^2*(2e-b-a e^2)/delta. Equivalently put

    D=1+(c-a)(e-b)/delta,
    U=2c-a-b(c-a)^2/delta,
    L=2e-b-a(e-b)^2/delta.

The determinant is delta times

    T=(1-pq0 D)^2-(z-p^2 U)(v-q0^2 L).

This reconstructs the exact A126 finite Schur identity directly. In the following new arguments we keep its finite-m factors.

## 2. Coupled asymptotic analysis

Fix kappa>2 and 0<alpha<1/2 with g(alpha)+h(kappa)>0. Choose u=2 ceil(alpha*d/2)+3/2; then u/d tends to alpha and sin(pi*u)=-1. In particular Z>0 and v>0 eventually. From the rational definitions,

    delta*d -> alpha/[kappa(kappa+alpha)],
    D/d -> (kappa+alpha)/[alpha(kappa+1)],
    -U/d -> (kappa+alpha)^2/[alpha(kappa+1)^2],
    -L/d -> 1/alpha.

Thus U,L<0 for large d. Moreover

    |p q0| <= ((m+u+1)/(m+u)) |XY|.

In the product |XY| each factor |u-j|/(u+j+1) is at most 1, and the at least u/4-1 factors with ceil(u/4)<=j<=floor(u/2) are at most 3/5. Hence pq0 D tends to zero exponentially.

The decisive lower estimate on the positive off-diagonal product is

    (z-p^2 U)(v-q0^2 L) >= z q0^2 (-L),

where exactly

    z q0^2 = (ZY^2) * (m+u+1)_3 (m-d)_(d+1)^2 /
                         [(m+1)_(2d+3) (m+u)^2].

Reflection gives

    ZY^2 = Gamma(u+1)^3 Gamma(2d-u) /
              [pi Gamma(u+d+1)^2].

Using Stirling's formula log Gamma(x)=(x-1/2)log x-x+O(1) for x tending to infinity, the logarithm of this positive quantity divided by d tends to g(alpha). The log(d) terms cancel to o(d) even for u/d varying: the three gamma arguments in the numerator have sum exceeding the two in the denominator by exactly 1. For the other product ratio all powers of d cancel exactly. The factors (m+u+1)_3/(m+u)^2 and the fixed extra endpoints give only O(log d); after division by d the remaining logs are Riemann sums with limit

    2 integral_(kappa-1)^kappa log x dx - integral_kappa^(kappa+2) log x dx
    = h(kappa).

Equivalently, the finite product ratio has numerator and denominator each with 2d+5 factors, counting repeated factors. Since kappa>2 there is no singular endpoint in these Riemann sums.

Consequently z q0^2 grows exponentially at rate g(alpha)+h(kappa)>0, and T tends to minus infinity. The normalized determinant and hence the order polynomial are negative at t=-m-u. For A<=m+floor(u), each t+j, 0<=j<=A, is strictly negative. Any degree-4m shift word is therefore positive at that point. A nonnegative sum cannot equal the order polynomial. This proves C(d,m)>=m+floor(u)+1 eventually for each such alpha.

Now h(2)=-2log 2, h'(kappa)=log(kappa^3/[(kappa-1)^2(kappa+2)])>0, and h tends to 0 as kappa tends to infinity (use its difference-of-integrals expression). Also g(0+)=2log 2, g(1/2)=-(3/2)log 3, and g'(alpha)=log(alpha^3/[(2-alpha)(1+alpha)^2])<0 on (0,1/2). Existence, uniqueness and monotonicity of alpha_kappa follow. Let alpha increase to alpha_kappa to conclude the stated liminf bound. This is a lower bound only, not a matching constructive cap.

For kappa=3, alpha=1/32 works: the exact inequality

    3^348 * 7^63 > 11^66 * 2^128 * 5^160

is equivalent to 32[g(1/32)+h(3)]>0. No floating-point sign is used.

## 3. Exact recurrence, no asymptotic threshold

Set d=64n, m=192n, u=2n+3/2. Write R_n=z q0^2>0. By the exact product identity above,

    R_n=(ZY^2) F(m+u) (m!)^3 / [((m-d-1)!)^2 (m+2d+3)!],
    F(x)=(x+1)(x+2)(x+3)/x^2.

F is increasing for x>=4 since F'(x)=1-11/x^2-12/x^3>0. Gamma recurrence (or cancellation of the half-integer products) gives

    R_(n+1)/R_n =
      [F(m+u+194)/F(m+u)] *
      (u+1)_2^3 (2d-u)_126 (m+1)_192^3 /
      [(u+d+1)_66^2 (m-d)_128^2 (m+2d+4)_320].

There are 708 factors in each numerator and denominator. Their ratio of leading coefficients is

    Lambda=2^6*126^126*192^576/(66^132*128^256*320^320)>9/4,

an exact integer comparison. After factoring out Lambda, each numerator factor has form 1+a/n, where the multiset of offsets a is

    (5/4,7/4), three copies;
    (2j-3)/252, j=0..125;
    j/192, j=1..192, three copies.

Denominator offsets b are

    (2j+5)/132, j=0..65, two copies;
    j/128, j=0..127, two copies;
    j/320, j=4..323.

Their sums are 719/2 and 721/2, respectively. All b>=0, all a/n>=-1/2 for n>=64, and sum a^2<716 (first six squares sum 111/8<14, all other squares <=1). The elementary inequalities log(1+x)>=x-x^2 for x>=-1/2 and log(1+x)<=x for x>=0 give

    log[(R_(n+1)/R_n)/Lambda] >= -1/n-716/n^2 >= -195/1024.

Here the increasing F ratio only strengthens the lower bound. Since exp(-s)>=1-s,

    R_(n+1)/R_n > (9/4)*(829/1024)>9/5   (n>=64).

At n=64, the exact finite base R_64>4 is certified by comparing two positive integers. With u2=2u, x2=2(m+u), the numerator and denominator are

    N = prod_(j=0)^(2d-1)(u2-2j) * (x2+2)(x2+4)(x2+6) * (m!)^3,
    E = prod_(j=1)^d(u2+2j)^2 * 2*x2^2 * ((m-d-1)!)^2 * (m+2d+3)!.

The even number of negative factors makes N>0; the included checker computes N>4E using exact integers. By the recurrence, R_n>4 for every n>=64.

It remains to bound the other Schur factors uniformly. We have d>=4096 and d/32<=u<=d/16. Exact subtraction gives

    D=1+[d(m+u+1)+u][d(m+u)+u]/[u(m+d+2)(m+u-1)] <= 1+64d,

since each bracket is <=4d^2 and the denominator is >=d^3/4. The same product estimate as in section 2 implies

    |pq0 D| <= 2(1+4096n)(3/5)^(n/2-1) < 1/10.

The right hand side is decreasing for integer n>=64, because the ratio for consecutive n is <=(1+1/n)*sqrt(3/5)<(65/64)*(4/5)<1. Its value at n=64 is <1/10 by exact rational arithmetic.

Write lambda=d^2/u>=16d. Directly from the rational entries,

    b(c-a)^2/delta >= lambda * m/(m+1) * (m/(m+d+2))^2 > lambda/8,
    a(e-b)^2/delta > lambda.

For the second inequality use the exact form
(m+u+1)[d(m+u)+u]^2/[u(m+u-1)^2(m+u)], which exceeds d^2/u. As c,e<1, both 2c-a and 2e-b are <2. Thus U<0 and -L>lambda-2>1. Moreover z,v>0. Therefore

    T < (11/10)^2 - R_n < 0

for every n>=64. Evaluation at t=-m-u rules out cap m+floor(u)=194n+1 exactly as before. This proves the claimed infinite family.

## 4. Reproducibility and limits

[Exact Python certificate](../sims/dense_coupled_obstruction_agent28.py) checks the finite base, the exact leading-ratio and offset bounds, the initial diagonal bound, and the entropy sign comparison. The unbounded conclusion follows from the inequalities proved above, not from testing many finite diagrams. The finite arithmetic was also evaluated during derivation; push-only CI is separate. This does not settle a matching upper bound in the coupled regime, or the repaired cap m+2d-1. It is not a new original conjecture counterexample.

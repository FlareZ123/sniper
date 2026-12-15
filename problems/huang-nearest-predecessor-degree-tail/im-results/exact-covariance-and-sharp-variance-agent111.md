# Exact pair covariances and second-order degree variance

Agent111, 2026-12-15. Author-level companion to the [verified Huang Conjecture 4.11](../../../results/records/huang-nearest-predecessor-degree-tail.md) and [conditional CLT](independent-review-and-conditional-clt-agent111.md). Independent review requested; no additional original-solution count. This gives an independent second-moment derivation of the same conditional Gaussian variance, an exact convergent all-K variance formula, and the sharp unconditional second-order coefficient 5/8. No CLT or simulation premise is needed.

## 1. Exact stopped-permutation pair covariance

Fix K>=1, a ray sigma in {0,1}, root time t, and let N+1 be the index of the Kth time below t. The N=n conditional permutation is uniform. Set b=floor((n+sigma)/2), m_i=2i-sigma, i=1,...,b. For n=K-1 the incoming count M_sigma(n) is zero. Otherwise n>=K, put

    a_i = min(1,K/m_i), beta=(K-1)/n,
    A_i = 1{rank_i(m_i)<=K},
    B_i = 1{rank_i(n)<K},
    Y_i=A_i-B_i.

Global rank <K implies prefix rank <=K, so Y_i is precisely the eligible incoming indicator. The mean is

    F_sigma(n)=sum_i(a_i-beta).

For i<j let c_ij=a_i if j>m_i, and c_ij=(min(K,m_i)-1)/(m_i-1) if j<=m_i. The latter case has m_i>=2. Let c_j=(min(K,m_j)-1)/(m_j-1), well defined since j>=2. Then

    E[A_i A_j]=a_j c_ij,
    E[A_i B_j]=beta c_ij,
    E[B_i A_j]=beta c_j,
    E[B_i B_j]=(K-1)(K-2)/(n(n-1)).

Proof: if j lies in prefix m_i, the event A_j forces j to be among that prefix's min(K,m_i) smallest elements. A_j is invariant under permutations of the other indices in prefix m_j, hence in prefix m_i except j; exactly min(K,m_i)-1 other eligible ranks remain. If j lies outside prefix m_i, A_j is invariant under its full permutation group, and there are exactly min(K,m_i) eligible ranks there. The identical argument for B_j works because its global-rank event is symmetric in all other indices and forces rank_j(m_i)<K when j belongs to that prefix. B_i forces i among the min(K,m_j) smallest of prefix m_j, so the remaining indices are exchangeable under B_i. The final formula is the probability that two specified labels belong to a uniform (K-1)-subset. If K=1, B identically vanishes. No independence of overlapping prefixes is used.

Writing c_ij-a_i=-1{j<=m_i}(1-a_i)/(m_i-1), c_j-a_j=-(1-a_j)/(m_j-1), gives the exact covariance

    C_ij = -1{j<=m_i}(a_j-beta)(1-a_i)/(m_i-1)
           + beta(1-a_j)/(m_j-1) - beta(1-beta)/(n-1).       (1)

The first term is read as zero if j>m_i, including m_i=1. The variance is

    V_sigma(n)=sum_i (a_i-beta)(1-a_i+beta)+2 sum_(i<j) C_ij. (2)

The n=1 case has no pairs. Equations (1)-(2) can be computed in O(n) arithmetic operations: prefix sums of a_j-beta evaluate each overlap sum j=i+1,...,min(m_i,b), while the last two terms depend only on j or n. The [exact rational test](../sims/huang_moments111.py) independently enumerates every permutation at n<=8 for both rays and all K<=n+1 (90 parameter triples); it also checks the linear-time formula against the quadratic expression for K<=8,n<=40. All passed.

## 2. Uniform conditional variance bound

Cov(A_i,A_j)=a_j(c_ij-a_i)<=0, hence Var(sum A_i)<=sum a_i. Likewise the B_i are a restriction of a uniform fixed-size subset, so their pair covariances are nonpositive and Var(sum B_i)<=b beta<=K. Since Var(X-Y)<=2Var X+2Var Y,

    V_sigma(n) <= 2 sum a_i+2K <= C K(1+log(n^+/K)),    (3)

where n^+=max(n,K), C absolute. The monotone spacing-two Riemann sum differs from half the integral of min(1,K/x) over [0,n] by at most an absolute constant; subtracting b beta=(K-1)/2+O(1) proves, uniformly in n>=K-1 and sigma,

    F_sigma(n)=(K/2) log(n^+/K)+O(1).                    (4)

Conditional on t, N+1 is a sum of K independent geometric(t) waiting times G, supported on positive integers. Let X=t(N+1)/K. E X=1, Var X=(1-t)/K, and

    E exp(-s t G)=t/(exp(st)-(1-t)) <= 1/(1+s), s>=0.

Chernoff optimization at s=1/x-1 gives P(X<=x)<=(x exp(1-x))^K, 0<x<1. For X>=1/2, |log X|<=2|X-1|. For y>=d=log 2, P(-log X>=y)<=exp(K(1-y-exp(-y)))<=exp(-K(d-1/2+(y-d)/2)). Integrating this tail (including the endpoint mass d^2 P(X<1/2)) proves E(log X)^2<=C/K uniformly in t,K. Moreover |log(n^+/(n+1))|<=C/K for n>=K-1 (also K=1). Equation (4) therefore gives Var(F_sigma(N)|t)<=CK. By concavity of log and E(N+1)=K/t, (3) yields

    Var(I_sigma^(K)|T=t)/K <= C(1+log(1/t)).              (5)

Both conditional rays are independent, so (5) also holds for D with a different absolute C. In particular this is an integrable majorant independent of K, all the way to t=0.

## 3. Direct second-moment limit

Fix 0<t<1. For every integer sequence n/K->1/t, the deterministic Riemann-sum limit of (2) divided by K exists. Write a=1/(2t), L=log(1/t), g(x)=min(1,1/(2x)). Its diagonal term is

    D_0=int_0^a (g(x)-t)(1-g(x)+t) dx
       =(1/2+t)L-1+t.

The three terms of 2 sum C_ij/K converge respectively to

    -J,  where J=int_(1/2)^a (1-g(x))/x
                       *int_x^min(2x,a) (g(y)-t) dy dx;
    t int_0^a (1-g(y))dy = (1-t-tL)/2;
    -(1-t)/4.

For clarity, the first is -2 int_(0<x<y<a,y<=2x) (g(y)-t)(1-g(x))/(2x) dxdy. The second integrates out the x-coordinate, and the last uses n/K->1/t and area a^2/2. All denominators involving i or j are harmless at the origin: 1-a_i or 1-a_j vanishes for m_i<=K or m_j<=K. The limiting integrands are bounded on their compact supports, except for removable zero regions; the threshold boundaries have area zero. Both sigma grids thus yield the same limits.

By the law of large numbers for the geometric waiting times, N/K->1/t in probability. Bound (3) and bounded second moments of N/K for fixed t give uniform integrability of V_sigma(N)/K, so its expectation converges to the same deterministic limit.

To handle the between-stop variance in total variance, for fixed t the fourth centered moment of X is O_t(K^-2) by expansion of the fourth power of the independent centered sum. On X>=1/2, |log X-(X-1)|<=2(X-1)^2 by Taylor; on X<1/2 the previous lower-tail bound gives an exponentially small squared error. Thus sqrt(K)(log X-(X-1))->0 in L^2. The O(1) error in (4), and the O(1/K) difference between log(n^+/(n+1)) and zero, vanish after scaling. Since Var(sqrt(K)(X-1))=1-t, it follows that

    Var(F_sigma(N)|t)/K -> (1-t)/4.

This exactly cancels the last pair-covariance contribution. Consequently

    Var(I_sigma^(K)|t)/K -> v(t)=((1+t)/2)L-(1-t)/2-J.   (6)

An elementary evaluation of J confirms the independent CLT formula. Substitute y=1/(2x), so J equals one half the integral on [t,min(2t,1)] of

    (1-y)/y * (log(y/t)-1+t/y),

plus, when 2t<1, one half the integral on [2t,1] of

    (1-y)/y * (d-t/y).

Antiderivatives before multiplying by 1/2 are

    (log(y/t))^2/2-y log(y/t)+2y-(1+t)log y-t/y,
    (d+t)log y-dy+t/y,

respectively. Substituting endpoints in (6) yields

    v(t)=(t+3/2)L+2t-2-L^2/4,                      1/2<=t<1;
         (1-d)L/2+(d-1)t+d-1/2+d^2/4,            0<t<=1/2.

The agreement with the separate empirical-quantile CLT is therefore analytic, not a numerical comparison. In particular the conditional variance limit is genuinely the variance of the limiting Gaussian, not merely a weak-convergence claim.

## 4. Sharp unconditional variance asymptotic

The exact mean identity E[D^(K)|T=t]=K(1-log t) was proved in the earlier manuscript. Its variance over uniform t is exactly K^2, because -log T has unit exponential law. The two rays' conditional variances add. By (5), (6), and dominated convergence,

    Var(D^(K)) = K^2 + 2K int_0^1 v(t)dt + o(K).

Integrating the two pieces gives

    int_0^(1/2) v(t)dt = -d^2/8+5d/8-1/8,
    int_(1/2)^1 v(t)dt = d^2/8-5d/8+7/16.

Their sum is 5/16. Hence the sharp expansion is

    Var(D^(K)) = K^2 + (5/8)K + o(K).

The constant 5/8 is exact. This improves the weaker leading-order variance conclusion from normalized-degree moment convergence.

## 5. Exact convergent formula for all K

The unconditional stopping law on each ray is P(N=n)=K/((n+1)(n+2)) for n>=K-1, by integrating the negative-binomial mass against uniform t. Let mu_sigma(t)=E[I_sigma^(K)|t]. Their sum is K log(1/t). Their difference delta(t)=mu_1(t)-mu_0(t) is also explicit: the positive ray uses odd prefix sizes, the negative ray even. For fixed insertion time u, the alternating sum of the tail probabilities of the Kth Bernoulli(u) success waiting time is its odd-parity probability. Since a geometric(u) has parity transform E[(-1)^G]=-u/(2-u),

    delta(t)= (1/2) int_t^1 (1-(-u/(2-u))^K)du.

The two ray means are conditionally independent product factors (the ray counts are conditionally independent). Thus E[2 I_0 I_1]=K^2-(1/2) int_0^1 delta(t)^2 dt, and E[I_0+I_1]=K. Exact variance is

    Var(D^(K)) =
      sum_(sigma=0,1) sum_(n>=K-1) K/( (n+1)(n+2) )
                  * (V_sigma(n)+F_sigma(n)^2)
      - (1/2) int_0^1 delta(t)^2 dt.                        (7)

This is convergent by (3)-(4). There is also a direct pair-series with no nested stopping sum. For j>=2 on ray sigma write m=2j-sigma and S_j=sum_(i<j)c_ij (c_ij defined in section 1). Let Q_j=sum_(i<j) P(Y_i=Y_j=1) unconditionally. When m<=K both candidates automatically satisfy the rank requirement if their times exceed the root, so Q_j=(j-1)/3. For m>K, integrate the exact joint-probability expansion in section 1 against P(N=n) over n>=m. The three telescoping sums of the weights multiplying 1, beta, and E[B_i B_j] are

    w=K/(m+1),
    q=K(K-1)/(2m(m+1)),
    r=K(K-1)(K-2)/(3(m-1)m(m+1)).

(The factors vanish when K=1 or K<=2 as applicable.) Since a_j=K/m and c_j=(K-1)/(m-1),

    Q_j=(w a_j-q)S_j-(j-1)q c_j+(j-1)r
       = K(K+1)S_j/(2m(m+1))
         -(j-1)K(K-1)(K+1)/(6(m-1)m(m+1)).

As E I_0+E I_1=K, (7) becomes

    Var(D^(K)) = K + 2 sum_(sigma=0,1) sum_(j>=2) Q_j
                   - (1/2) int_0^1 delta(t)^2 dt.          (8)

Each Q_j is nonnegative and for m>K is bounded above by C K^3(1+log(m/K))/m^2 by S_j<=sum_(i<j)a_i. Thus beyond any prefix cutoff M>=2K, the tail has the explicit order bound C K^3(1+log(M/K))/M. Prefix sums of a_i and (1-a_i)/(m_i-1) (zero at m_i=1) compute the S_j in constant additional arithmetic operations per j. Equations (7)-(8) provide exact rational-series evaluation for each finite K, with an elementary bounded one-dimensional integral.

## 6. Formal and numerical evidence

[HuangMoments111.lean](../sims/HuangMoments111.lean) checks eight generic field/commutative-ring statements: joint covariance algebra from its actual probability identities, reciprocal telescoping identities, integrated coefficient simplification, boundary consistency, and the exact logarithmic endpoint cancellation giving 5/16. Strict Lean 4.36.0-rc2 compilation and kernel replay succeeded with standard axioms only. This is not a formalization of the probability or calculus derivations. The exact permutation oracle tests both formulas, independently of the companion CLT diagnostic. All assertions in sections 1-5 follow analytically; the tests are not proof premises. Independent review of the exchangeability argument, negative-binomial moment bounds, and second-order asymptotic requested.

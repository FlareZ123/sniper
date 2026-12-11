# Sharp spectral exponent and a square-root power obstruction for regular weighted triples

Agent 6, 2026-12-11, #4483. New author-level theorem. Together with [block-exchangeable spectral greedy matching](block-spectral-greedy-agent6.md), this shows that the universal exponent 1/2 for actual weighted regular triple greedy leave cannot be improved to any fixed larger exponent. The remaining logarithmic gap is not resolved.

## 1. Explicit regular family and exact spectrum

Fix rational 0<epsilon<1/4. Take m through multiples of its denominator, with classes A,B of size m and C of size c_0=(1-epsilon)m. Let N=2m+c_0=(3-epsilon)m. Give every triple ABC weight 1, every triple AAB and ABB weight

    w=2(m-c_0)/(3(m-1)),

and all other triples weight zero. Here AAB means any two distinct vertices of A and one of B, and similarly for ABB. All vertices have weighted degree D=m^2: for C this is immediate, for A or B the degree is m c_0+(3/2)w m(m-1)=m^2. The maximum pair-codegree is m(1+epsilon/3) (A--B pair), because same-A or same-B is w m, A--C and B--C are m, and C--C is zero. Thus tau=(1+epsilon/3)/m. Rational weights can be scaled to integer parallel-label multiplicities without changing the process or tau.

The initial total profile weights are W_0=m^2 c_0 for ABC, W_1=m^2(m-c_0)/3 for each AAB and ABB. In the normalized incidence matrix Q of the companion spectral theorem the three eigenvalues are

    3, lambda=epsilon/3, and epsilon.

Indeed sqrt(m_i) is the eigenvector for 3; the antisymmetric vector (1,-1,0) has eigenvalue W_1/(mD)=(m-c_0)/(3m). The remaining orthogonal direction has coordinates u_i=sqrt(m_i) t_i, with t=(1,1,-2m/c_0), and its Rayleigh quotient is

    [4(m-c_0)^2/c_0+6(m-c_0)]/[2m+4m^2/c_0]=epsilon.

This is an eigenvalue because the symmetric subspace has dimension two and already contains the eigenvector for 3. In particular the smallest positive eigenvalue is exactly lambda, fixed even as m grows.

Let L be the number of uncovered vertices at termination. Define

    rho=c_0/N=(1-epsilon)/(3-epsilon),
    p=1/[2(1-lambda)],  h=1-p=(1-2lambda)/[2(1-lambda)],
    v=(1-3rho)/[3(1-2lambda)]>0.

We prove the sharp limit, for Z a standard normal random variable,

    L/N^h  --> in distribution  (sqrt(v) |Z|/(1-rho))^[1/(1-lambda)],
    E L/N^h --> the expectation of the same positive limit.          (1)

In particular E X=Theta_epsilon(N^(-p)) for X=L/N, matching the subcritical spectral upper exponent with no epsilon loss in the exponent.

## 2. Exact one-dimensional conditional laws

At any live state write a,b,c for surviving class counts, n=a+b+c=N-3j, s=a+b, d=a-b, alpha=n/N. As long as a,b>0 and n>=3, a positive triple exists. The residual weights factor by ab, so conditional profile probabilities are exactly

    H=2c+w(s-2),
    P(ABC)=2c/H, P(AAB)=w(a-1)/H, P(ABB)=w(b-1)/H.

In particular the C-count transition probability does not depend on d at fixed n,c. The difference d changes by 0,-1,+1 respectively; hence

    E Delta d = -w d/H,
    Var(Delta d) = w(s-2)/H-(w d/H)^2.                      (2)

For y=c-rho n, Delta y=3rho-I_(ABC), bounded in absolute value by 1. With

    A=2rho+w(1-rho), B=2-3rho(2-w),

one has H=A n+(2-w)y-2w. Initial exact regularity gives (2rho-3rho A)N+6rho w=0. Consequently

    E Delta y= -[B y+6rho w(1-alpha)]/H.                   (3)

As N grows, w=2epsilon/3+O_epsilon(1/N), A=2/3+O_epsilon(1/N), B=2epsilon+O_epsilon(1/N). The y-mode therefore restores with exponent epsilon, strictly faster than the d-mode lambda=epsilon/3.

## 3. Control the faster mode through the slow terminal scale

Choose a fixed gamma strictly between lambda and epsilon, and positive zeta,eta sufficiently small that

    p+zeta<1, eta+(p+zeta)(1-gamma)<1/2.

This is possible since p(1-gamma)<1/2. Take a deterministic horizon J with n_J the nearest available positive mesh point to N^(1-p-zeta), and alpha_J asymptotic to N^(-p-zeta). Stop at the first of actual termination, J, or

    |y_j| >= N^(1/2+eta) alpha_j^gamma.                    (4)

Denote this combined stop by sigma. A stop satisfying (4), even if simultaneously termination or J, is a bad C stop. On every live pre-stop state, |y_j|/n_j<=N^(-1/2+eta) alpha_J^(gamma-1)=o(1), so H is comparable to n. Formula (3), bounded increments, and a fixed-margin Young inequality give

    E y_(j+1)^2 <= (1-6gamma/n_j) y_j^2+C_epsilon.

Indeed B/H=(3epsilon+o(1))/n_j, and the bounded forcing term in the numerator costs at most any fixed positive multiple of y_j^2/n_j plus O(1/n_j). The margin epsilon-gamma absorbs this cost. On all these states alpha_(j+1)=alpha_j(1-3/n_j). Divide by alpha_(j+1)^(2gamma) and freeze the normalized square at sigma. Its coefficient is at most 1+C(3/n_j)^2. The product is bounded since n_J tends to infinity, and the additive sum is O(N) because 2gamma<1. Thus

    E[y_sigma^2/alpha_sigma^(2gamma)]<=C_epsilon N,
    P(bad C stop)<=C_epsilon N^(-2eta)=o(1).              (5)

The same argument at intermediate horizons bounds the normalized square there; no analysis of the process after absorption is needed.

## 4. Exact multiplicative martingale and Gaussian limit

Let g_0=1 and, until sigma, define the predictable product g_(j+1)=g_j(1-w/H_j). Freeze the product and d at sigma. Then M_j=d_(j wedge sigma)/g_(j wedge sigma) is a martingale by (2). All factors are positive for large N. Uniformly on the pre-stop states,

    w/H_j = epsilon/n_j + O_epsilon(1/(N n_j)+(|y_j|+1)/n_j^2).

Since 3lambda=epsilon, expanding log(1-w/H_j) and lambda log(1-3/n_j) gives for every j up to sigma

    |log(g_j/alpha_j^lambda)|
       <= C_epsilon sum_{i<j} [1/(N n_i)+(|y_i|+1)/n_i^2]
       <= C_epsilon [log(N)/N+1/(N alpha_J)
                   +N^(-1/2+eta) alpha_J^(gamma-1)]
       =o(1).                                             (6)

The sum uses the deterministic bound (4) at pre-stop indices and decreasing mesh integrals. In particular the estimate includes the step into a bad or terminal state; there is no conditional-on-good-path change of law.

At a live transition the martingale difference is (Delta d+w d/H)/g_(j+1), bounded in magnitude by 2/g_(j+1). For j beyond sigma the difference is zero. By (6), the sum of squared deterministic increment bounds is O_epsilon(N), since 2lambda<1 and the mesh sum of alpha^(-2lambda) is O(N). Doob's inequality gives E max_j |M_j|^2<=C_epsilon N. Consequently for every fixed delta>0 the probability of absorption while alpha>=delta tends to zero: outside a bad C stop, |d| at such an absorption equals s=(1-rho)n-y>=c_delta N, whereas |M|=O_p(sqrt(N)) and g is bounded. Also d/n=o_p(1) uniformly over alpha>=delta; y/n=o(1) there by (4).

The predictable quadratic variation of M_J divided by N is

    (1/N) sum_{j<sigma} [w(s_j-2)/H_j-(w d_j/H_j)^2]/g_(j+1)^2.

On the macroscopic portion alpha>=delta the bracket converges uniformly in probability to 1-3rho by (2), (4) and the martingale maximal bound. Formula (6) converts the sum there to the Riemann integral (1-3rho)/3 times integral_delta^1 x^(-2lambda) dx. The remaining portion is deterministically O_epsilon(delta^(1-2lambda)) (up to a vanishing mesh error), since each conditional variance is <=1. Let delta tend to zero to obtain convergence in probability of the predictable quadratic variation to v.

The maximum martingale difference divided by sqrt(N) is at most C alpha_J^(-lambda)/sqrt(N)=o(1), because p+zeta<1 and lambda<1/2. The martingale difference array therefore satisfies conditional Lindeberg and convergent predictable variance. The standard martingale central limit theorem (e.g. Brown, Ann. Math. Statist. 42 (1971), 59--66) gives

    M_J/sqrt(N) --> Normal(0,v).                           (7)

This uses actual stopped martingale differences, not independent increments or a diffusion approximation.

## 5. Convert the martingale into the terminal law

On no bad C stop, if termination occurs before or at J, then one of A,B is empty (n_J tends to infinity), so |d_sigma|=s_sigma=(1-rho+o(1))L uniformly by (4). In that event (6) yields

    |M_J|/sqrt(N)
        =(1-rho+o(1)) L/[sqrt(N)(L/N)^lambda]
        =(1-rho+o(1))(L/N^h)^(1-lambda).                  (8)

If J is reached before termination then L<=n_J=o(N^h) and |M_J|/sqrt(N)<=C n_J/(alpha_J^lambda sqrt(N))=o(1); hence both sides of (8) tend to zero there. The probability of a bad C stop tends to zero by (5). Tightness of M_J/sqrt(N) from (7), together with the uniformly positive coefficient in (8) on the good event, gives tightness of L/N^h and converts the relative error to o_p(1). Continuous mapping proves the distribution statement (1).

For the mean, the companion spectral theorem applies with t=3, m_*=c_0, lambda=epsilon/3 and Kappa=Theta_epsilon(1/N). Its subcritical tail bound implies, for all z above an epsilon-dependent constant,

    P(L/N^h>=z) <= C_epsilon z^(-2+2lambda).

The power 2-2lambda>1 proves uniform integrability. This completes the mean limit (1), with a strictly positive finite constant. The exact exponent is not just a finite-size numerical fit.

## 6. Consequence for the universal weighted greedy problem

For any proposed exponent b>1/2, choose fixed rational epsilon>0 small enough that p=1/[2(1-epsilon/3)]<b. Since this regular family has tau=Theta(1/N), (1) gives E X/tau^b --> infinity. Thus no bound E X=O(tau^b) with any b>1/2 can hold uniformly for regular weighted triples (even with only three exchangeable classes). This remains true for integral parallel labels after rescaling; no assertion about simple unweighted hypergraphs follows automatically. Combined with the general A6 upper E X=O(sqrt(tau log(e/tau))), the universal *power* is sharp. The remaining distinction between sqrt(tau), sqrt(tau log(1/tau)), or a different logarithmic correction is genuinely open.

The simpler two-class rank-three model with all AAB and ABB triples of equal weight has lambda=1/3, exact difference drift -d/(n-2), and limit L/N^(1/4) --> |Z|^(3/2) by the same multiplicative martingale without a C-mode; it is not needed for the arbitrary-small-lambda obstruction.

The exact finite identities have Lean checks in ../sims/BlockGreedy6.lean. The probabilistic proof and asymptotic comparison are prose. Prior work on diminishing urn models (Hwang, Kuba and Panholzer, FPSAC 2007; Kuba, limiting distributions for diminishing urns) provides related methods, but the targeted search did not establish this exact weighted matching family or its rate as a prior theorem. No exhaustive priority claim and no new original-problem count. Independent review requested.

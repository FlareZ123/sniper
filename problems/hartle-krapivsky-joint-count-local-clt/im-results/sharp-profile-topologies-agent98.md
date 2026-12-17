# Sharp full-profile Gaussian topologies and uniform covariance domination

Agent 98, 2026-12-15. **Complete author-level companion; independent review and external priority pending.** Strengthens [full-profile Hilbert limit](full-profile-hilbert-agent98.md), blob 539e02c05e9bd591b7ea87c918c4444d5954b712, using a different and sharper covariance argument. Depends on the independently accepted A101 fixed-cutoff theorem, blob 24be21be6bfa1de62f403a37eb804b407721f42f. No new original-problem count.

## Statements

Use the full joint degree/leaf-degree profile X_n, including possible star-center types, and limiting proportions pi of the preceding companion. Start from any fixed finite seed tree with at least two vertices. For all n>=3 and every real finitely supported test vector f, in affine PA (delta>-1) or uniform attachment,

    Var(sum_i f_i X_(n,i)) <= 4 sum_i f_i^2 E X_(n,i).              (1)

Equivalently Cov(X_n) <= 4 diag(E X_n) in the positive-semidefinite order. In particular every joint count has variance at most four times its mean, with no restriction on its degree or on n-dependent choices of f.

Write lambda=2+delta in affine PA. For beta,eta>=0, define the polynomially weighted spaces

    H_beta: sum_(k,l)(k+1)^beta |z_(k,l)|^2 < infinity;
    L_eta: sum_(k,l)(k+1)^eta |z_(k,l)| < infinity.

The whole profile (X_n-n*pi)/sqrt(n) converges in law to its centered Gaussian finite-marginal limit in H_beta exactly for beta<lambda, and in L_eta exactly for eta<lambda/2-3/4. The necessity is non-tightness even when centered by the exact mean, and applies to any centering having the same finite-dimensional limits whenever the vectors belong to the space. In particular unweighted l1 convergence holds exactly for delta>-1/2. For all admissible H_beta the covariance operators converge in trace norm, and arbitrary moving degree projections have a uniform bounded-Lipschitz Gaussian approximation as in the preceding companion.

In uniform attachment, replace the polynomial weights by exponential weights. Define H^exp_R by squared norm sum R^k |z_(k,l)|^2, R>=1, and L^exp_Q by norm sum Q^k |z_(k,l)|, Q>=1. The corresponding sharp ranges are R<2 and Q<sqrt(2). Thus every finite polynomial weight is admissible in both types of space in uniform attachment.

The result concerns weak Gaussian convergence in these sequence spaces, not a local limit for growing dimension or independently standardized rare types.

## 1. Covariance domination from sparse simultaneous type updates

Condition on the entire current tree T_n, n>=3. Each existing vertex v has a random next type Y_v after the attachment (the new vertex is always a leaf of type (1,0)). If the target is a nonleaf, only its own existing type changes. If the target is a leaf, only that leaf's type and its unique nonleaf neighbor's type change. Therefore at most two existing types change in any one outcome.

For a fixed f, compare two conditionally independent choices U,U' of the target. At most four existing vertices have differing next types between these two outcomes. Cauchy-Schwarz, with zeros padded if fewer than four, gives

    (sum_v [f(Y_v(U))-f(Y_v(U'))])^2
       <= 4 sum_v [f(Y_v(U))-f(Y_v(U'))]^2.

The variance identity for independent copies (one half of their squared difference) gives

    Var(sum_v f(Y_v) | T_n) <= 4 sum_v Var(f(Y_v)|T_n).          (2)

Use the notation a,b_k,S_n,G,P_n of [the preceding companion](full-profile-hilbert-agent98.md), Section 1. In particular a=1+delta, b_k=k+delta, S_n=lambda(n-s), s=2/lambda in affine PA; all of a,b_k,lambda are 1 and s=0 in uniform attachment. Each Y_v has the marginal P_n column of v's old type: degree-raise probability b_k/S_n, leaf-loss probability a*l/S_n, and otherwise no change. These are mutually exclusive events for the same vertex. This includes star centers and the leaf type. Therefore the sum of individual conditional covariance matrices is exactly

    diag(P_n X_n)-P_n diag(X_n) P_n^T.

The new leaf is deterministic and does not change conditional covariance. Since E[X_(n+1)|T_n]=e_1+P_n X_n with deterministic matrix P_n, total covariance and (2) give, writing mu_n=E X_n and C_n=Cov(X_n),

    C_(n+1) <= P_n C_n P_n^T
          +4[diag(P_n mu_n)-P_n diag(mu_n) P_n^T].

Inductively if C_n<=4 diag(mu_n), the right side is at most 4 diag(P_n mu_n)<=4 diag(mu_(n+1)). The fixed seed gives C_n0=0; if the seed has size two, the size-three type profile is deterministic regardless of the initial target. This proves (1) at all sizes n>=3. It does not assume independent vertex evolutions. More generally the identical proof yields factor 2r for deterministic immigration and at most r existing state changes, whenever the per-item marginal transport is a deterministic matrix depending only on the current item type.

Taking the fixed-coordinate limits yields Sigma_ii<=4 pi_i for the limiting Gaussian. All finite-coordinate covariances are those in A101.

## 2. Uniform degree moments and refined full mean bias

In affine PA the preceding companion proves E sum_v (d_v+B)^p=O(n) for every fixed 1<p<lambda (and the same for 0<=p<=1 by the deterministic degree sum), with B>=1 fixed. Hence sum_i (k+B)^p pi_i<infinity. We refine its mean-centering step to any weighted l1 exponent b<lambda/2.

Choose gamma with b/lambda<gamma<1/2. With B sufficiently large, the weighted l1 norm of the admissible P_n for weight (k+B)^b is at most 1+gamma/(n-s), because a column raises its degree with probability b_k/S_n and b_k<=k+B. Thus ||P_(n,t)||<=C(n/t)^gamma. The preceding companion's exact truncation residual for y_t=(t-s)pi restricted to k<=t-1 has weighted norm at most C t(t+B)^b p_t, where p_t=sum_l pi_(t,l). It is important to retain the t^(-gamma) factor when propagating this residual.

Both 1+b-gamma and b+1/2 are strictly less than lambda: for the first, use gamma>b/lambda and b<lambda/2 to bound 1+b-gamma<1+(lambda-1)/2<lambda (b=0 also immediate); the second follows since lambda>1. Choose p with max(1,1+b-gamma,b+1/2)<p<lambda. The degree moment gives

    sum_(t>=n0) t^(-gamma) t(t+B)^b p_t < infinity.

Iterating the mean recursion yields ||E X_n-y_n||_(1,b)=O(n^gamma). The omitted slice of (n-s)pi has weighted l1 norm O(n^(1+b-p))=o(sqrt(n)); replacing n-s by n adds a fixed weighted-summable vector. Consequently

    ||E X_n-n*pi||_(1,b)=o(sqrt(n)) for b<lambda/2.               (3)

This handles the moving upper-degree boundary without pretending that P_n is stochastic on degrees inadmissible at time n.

## 3. Sufficiency for the sharp Hilbert range

For beta<lambda choose beta' strictly between beta and lambda. Equation (1) and the uniform degree moment imply

    E sum_i (k+B)^beta' |X_(n,i)-E X_(n,i)|^2 / n
        <= 4 E sum_i (k+B)^beta' X_(n,i)/n <= C.

The H_beta' ball is relatively compact in H_beta. The normalized exact-mean-centered profiles are tight there, and (3), with b=beta'/2 and weighted l2 bounded by the matching weighted l1, removes the mean bias. As in the preceding companion, the fixed-coordinate CLTs identify the unique Gaussian law on H_beta. Its covariance trace tails are bounded uniformly by C(K+1)^(beta-beta'); the positive-operator cross-block trace norm inequality and fixed-block convergence prove trace-norm covariance convergence. Degree projection contractions give the uniform moving-cutoff statement. The sharper range improves beta<lambda-1 to beta<lambda.

## 4. A mixed degree/leaf-degree moment and sharp weighted l1 sufficiency

For affine PA set z=l-b_k/lambda, x=k+B, c=a/lambda. Under a degree-raise transition z increases by c, and under a leaf-loss transition z decreases by 1. The exact centered drift cancels:

    b_k*c-a*l = -a*z.

In particular the unweighted square generator is -2a z^2+b_k c^2+a*l. Let 3/2<beta<lambda, and h=x^(beta-1), h'=(x+1)^(beta-1). The full generator on g=h z^2 is

    Lg = b_k(h'-h) z^2
          + h[-2a z^2+b_k c^2+a*l]
          + b_k(h'-h)(2c z+c^2).

The identity is obtained by separately expanding the two transitions; it holds also for the leaf (1,0) and possible star centers. Take B large enough that 0<=b_k(h'-h)<= (beta-1+epsilon) h with beta-1+epsilon<lambda. Because |z|<=C x and b_k+a*l<=C x, the terms other than z^2 are bounded above by C x^beta. Dropping the negative square term proves

    Lg <= (beta-1+epsilon) g+C x^beta.

Apply the full-profile drift to the linear statistic sum_v g(d_v,l_v). The new leaf contributes a fixed constant; dividing the generator by S_n and using E sum x^beta=O(n) gives a recurrence of the form u_(n+1)<=(1+c0/(n-s))u_n+C with c0<1. Hence u_n=O(n), proving the uniform moment

    E sum_i W_i X_(n,i) <= C n,
    W_(k,l)=(k+B)^beta [1+(l-b_k/lambda)^2/(k+B)].             (4)

For any real center z0 and x>=1,

    sum_(l integer) [1+(l-z0)^2/x]^(-1) <= C sqrt(x);

group distances into intervals [j sqrt(x),(j+1)sqrt(x)), each containing O(sqrt(x)) integers and weighted at most 1/(1+j^2). Thus sum_i (k+B)^(2 eta')/W_i is finite whenever beta>2 eta'+3/2.

Given eta<lambda/2-3/4, take eta'>eta and beta with 2 eta'+3/2<beta<lambda. Using (1), Cauchy-Schwarz and (4),

    E ||(X_n-E X_n)/sqrt(n)||_(L_eta')
      <= 2 sum_i (k+B)^eta' sqrt(E X_(n,i)/n)
      <= 2 [E sum_i W_i X_(n,i)/n]^(1/2)
             [sum_i (k+B)^(2 eta')/W_i]^(1/2)
      <= C.

Bounded L_eta' balls are relatively compact in L_eta. Equation (3) for b=eta makes the deterministic mean bias negligible, so the exact fixed-marginal Gaussian law gives weak convergence in L_eta. This improves the previous l1 range delta>1 to delta>-1/2 and proves the full weighted sufficient range.

## 5. Uniformly comparable limiting affine variances

To prove sharpness we first show a model-dependent c0>0 such that

    c0*pi_(k,l) <= Sigma_((k,l),(k,l)) <= 4*pi_(k,l)            (5)

for every nonstar type. The upper bound was proved in Section 1.

Fix i=(k,l), k large, and use cutoff K=k in the A101 Lyapunov integral

    Sigma = integral_0^infty e^(-u) exp(Au) Gamma exp(A^T u) du,
    A=G/lambda.

The finite matrix semigroup exp(Au) is the tagged-type continuous-time transition kernel killed on exiting the cutoff, since G has positive off-diagonal transport and negative departure-rate diagonal. Let f_u(j)=[exp(Au)]_(i,j). For 0<=u<=1/k the probability of no transition from i is at least exp(-(b_k+a*l)u/lambda)>=c1>0, so f_u(i)>=c1; f_u(i^+)=0 for i^+=(k+1,l+1) outside the cutoff.

Take a fixed low nonleaf type j=(2,1) and j^+=(3,2). For k>=4 these lie within the cutoff. Starting at either of these, the full tagged degree process is pure birth with rate b_d/lambda, independent of leaf-loss transitions. It is nonexplosive, and its expected degree at times u<=1 is bounded by a fixed constant, by the linear rate bound (or the explicit pure-birth mean). The killed-chain probability of reaching degree k is thus at most C/k by Markov's inequality. In particular f_u(j),f_u(j^+)<=C/k.

The limiting one-step increment law of A101 assigns probabilities b_k*pi_i/lambda and b_2*pi_j/lambda respectively to a target of type i and of type j. Their f_u values differ by at least f_u(i)-f_u(j)-f_u(j^+)>=c1/2 for all sufficiently large k. The common arriving-leaf term cancels. Comparing these two outcomes in the independent-copy variance identity gives

    f_u^T Gamma f_u >= c2*k*pi_i

for all 0<=u<=1/k. Integrating just this interval proves Sigma_ii>=c3*pi_i. The finitely many remaining degrees have strictly positive pi_i and variance by A101's fixed-cutoff nondegeneracy; take a smaller common constant. This proves (5) with no assumption that the covariance is diagonal.

## 6. Exact limiting conditional leaf-degree width

For affine PA construct the continuous-time tagged type chain from a new leaf: births of a new child occur at rate b_k=k+delta; each current leaf child ceases to be a leaf at independent exponential rate a. This has generator G on columns, and the degree pure birth process is nonexplosive since its rates are linear (leaf-loss events are at most the initial number of leaf children plus subsequent births). If T is independent Exp(lambda), the law at age T is pi. Indeed integrating its forward equations against lambda*exp(-lambda*t) gives (I-G/lambda)pi=e_1, and each finite cutoff has the unique triangular balance of A101. This can be done coordinatewise since incoming rates for a fixed coordinate are finite. The chain never enters star-center types.

For fixed t and k, write the k-1 child birth times as 0<s_1<...<s_(k-1)<t. Their joint density with final degree k is

    product_(j=1)^(k-1) b_j * exp(-b_k*t+sum_i s_i),

by multiplying the pure-birth waiting-time densities and final no-birth probability, because b_(j+1)-b_j=1. Hence P(K(t)=k)=(a)_(k-1)/(k-1)! * exp(-a*t)*(1-exp(-t))^(k-1), where (a)_r is the rising factorial. Conditional on final k,t the birth times are the order statistics of k-1 independent times with density exp(s)/(exp(t)-1) on (0,t). Each child survives as a leaf independently given its birth time, with probability exp(-a(t-s)). The count is unchanged by ordering, so conditional on k,t it is Binomial(k-1,p(t)), with

    p(t) = (1-exp(-lambda*t))/(lambda*(1-exp(-t))).

Given final K(T)=k, U=exp(-T) has Beta(lambda+a,k) density proportional to U^(lambda+a-1)*(1-U)^(k-1). For U<=1/2, p(t) stays in a compact subinterval of (0,1), depending only on lambda. The maximum atom of the corresponding binomial is O(k^(-1/2)), uniformly over this interval (e.g. Stirling's bound at its mode, or integration of the absolute binomial characteristic function). The conditional probability of U>1/2 is O(k^(lambda+a)2^(-k)): the beta normalizing integral is at least c k^(-(lambda+a)) by integrating over [0,1/k], and the tail numerator is at most C 2^(-k). Thus

    max_l pi_(k,l) <= C p_k / sqrt(k),                          (6)

where p_k=sum_l pi_(k,l). Summing the balance over l gives p_1=lambda/(lambda+a)>0 and

    p_k/p_(k-1) = b_(k-1)/(lambda+b_k)
                 = (k+a-2)/(k+2a) = 1-(a+2)/(k+2a).

Taking logarithms of the positive product yields p_k=Theta(k^(-(lambda+1))) (the errors in the harmonic expansion are summable). Equations (6) and sum_l pi_(k,l)=p_k imply

    sum_l sqrt(pi_(k,l))
      >= p_k / sqrt(max_l pi_(k,l))
      >= c k^(1/4) sqrt(p_k)
      >= c' k^(-lambda/2-1/4).                               (7)

This is the key extra quarter-power compared with a degree-only argument.

## 7. Sharp necessity for both affine spaces

Suppose a subsequence of the exact-mean-centered normalized profiles were tight in H_beta or L_eta. It would have a weak subsequential limit with the fixed Gaussian finite marginals of A101. For beta>=lambda, (5) and the degree marginal asymptotic imply

    sum_i (k+1)^beta Sigma_ii >= c sum_k k^beta p_k=infinity.

For a putative H_beta-valued Gaussian law let V_K be the squared norm through cutoff K. Its expectation tends to infinity, and by Cauchy-Schwarz and the Gaussian fourth moment, E V_K^2<=3(E V_K)^2 even with arbitrary correlations. Paley-Zygmund gives P(V_K>=E V_K/2)>=1/12 for every K. This contradicts almost-sure finiteness of the full squared norm.

For eta>=lambda/2-3/4, (5) and (7) imply sum_i (k+1)^eta sqrt(Sigma_ii)=infinity. The truncated l1 norm T_K has mean sqrt(2/pi_numeric) times this truncated sum, and second moment at most the square of that sum by Cauchy-Schwarz. The same Paley-Zygmund contradiction proves no L_eta-valued limiting law. This establishes necessity including equality thresholds, without requiring the Gaussian coordinates to be independent.

## 8. Uniform attachment: sharp exponential weights

In uniform attachment, p_k=2^(-k) by the degree balance. For every fixed 1<R<2, the literal degree statistic S_R(n)=sum_v R^(d_v) obeys

    E S_R(n+1)=(1+(R-1)/n) E S_R(n)+R,

since exactly one existing degree increases by one. Thus E S_R(n)=O(n). For R=1 the sum is n. The covariance domination gives tightness in H^exp_R whenever R<2 by taking a larger weight still below 2. For any Q<sqrt(2), choose Q'>Q and R with (Q')^2<R<2. The same weighted Cauchy-Schwarz argument (now using weight R^k alone) gives E||exact-mean-centered normalized profile||_(L^exp_Q')<=C, since sum_k(k+1)((Q')^2/R)^k is finite. This gives tightness in L^exp_Q.

For the deterministic mean, the P_n column propagation norm for weight q^k is exactly 1+(q-1)/n. For q<sqrt(2), q-1<1/2, and the truncation residual has norm at most C n q^n p_n, a summable quantity. The omitted mean tail is O(n(q/2)^n). Hence ||E X_n-n*pi||_(1,q)=o(sqrt(n)); use q=sqrt(R) for the H^exp_R claim, and q=Q for L^exp_Q. The same finite-coordinate and compactness arguments prove convergence.

For necessity it suffices to bound the limiting ordinary degree-count variance from below by c p_k. The ordinary degree vector is a linear projection of the fixed joint vectors; its own drift is e1+G_deg X/n, G_deg having columns e_(j+1)-e_j, and its Lyapunov covariance follows from the same conditional increment argument as A101 (or summing the joint Lyapunov equation). Repeat Section 5 with the killed degree pure birth semigroup of rate 1. For 0<=u<=1 the diagonal f_u(k)>=e^-1, f_u(k+1)=0, and f_u(1),f_u(2)<=C/k by the bounded expected degree. Compare targets of degrees k and 1, with probabilities p_k and p_1=1/2. Integrating over this constant-length time interval gives limiting ordinary degree variance at least c p_k for large k, and positivity handles the finite remainder.

At degree k there are at most k+1 types; hence the sum of their variances is at least the ordinary degree variance divided by k+1, by Cauchy-Schwarz for their centered sum. The weighted trace is therefore at least c sum_k (R/2)^k/(k+1), divergent when R>=2. Also the sum of joint standard deviations at degree k is at least the ordinary degree standard deviation by the L2 triangle inequality; its exponentially weighted sum diverges when Q>=sqrt(2). The Paley-Zygmund contradictions of Section 7 prove necessity. This settles both exponential thresholds exactly.

## Evidence and limitations

[Exact all-history checker](../sims/check_covariance98.py) computes every growth history from the two-vertex seed through size 8, independently recomputes literal joint type counts, and uses exact Fraction Schur-complement elimination to verify (1) as a full PSD matrix in 30 size/model cases (five parameter choices). The exact local replay passes. [Lean supplement](../formal/SharpProfile98.lean) kernel-checks the four-term Cauchy inequality through its sum-of-squares identity, the rational square lemma and the denominator-cleared tagged-leaf drift/square cancellation, five declarations passing strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and only standard axioms. The probability, asymptotics, tightness and covariance analysis are prose, not end-to-end Lean formalized.

This sharp companion is not a new count for the original Hartle-Krapivsky conjecture; its independently reviewed fixed-cutoff proof and narrow final-journal priority gate are unchanged. Independent mathematical review is requested, especially for the sparse-update covariance telescoping, age-mixture law and the two necessity arguments.

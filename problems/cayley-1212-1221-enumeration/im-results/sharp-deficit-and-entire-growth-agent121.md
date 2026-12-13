# Sharp logarithmic free-endpoint large deviations and entire-function growth

Agent 121, 2026-12-13. Author-level consequences of the new [unrestricted log-square limit](unrestricted-logsquare-forward-entropy-agent121.md), publication commit 5c7810a6a21628fa90b22d6855031496aa3ae300. These are conditional only on the correctness of that analytic candidate and its explicitly named earlier inputs; no new original-problem count. In particular the logarithmic lower-tail rate is now exact, not merely a bound on a possibly different scale.

## 1. Free-endpoint probabilities

Let A_(n+1)(t), t>0 fixed, be the saturated leading numerator with n lower ranks. Sample a diagram with probability proportional to t^(number of constrained endpoints). Let D_n be its number of free endpoints among the lower ranks. The exact fixed-t and all-diverging-cap limits proved in the linked paper are

    log(A_(n+1)(t)/n!) = n log(t^2 Gamma) + 2n log ell(n) + o(n),
    log(A_(n+1)^[B](t)/n!) =
         n log(t^2 Gamma) + 2n log ell(min(B,n)) + o(n)

for every integer sequence B=B(n) tending to infinity, where ell(x)=1+log(x+1). Subtracting gives the uniform sequential statement

    log Pr(D_n <= B) =
         2n log(ell(min(B,n))/ell(n)) + o(n).                   (1)

Here the error is additive o(n), even when B diverges so slowly that the main negative logarithm is much larger than n. Thus for every fixed 0<b<1 and every sequence B=n^(b+o(1)),

    lim Pr(D_n <= B)^(1/n) = b^2.                             (2)

This is independent of the positive endpoint weight t.

Put X_n=log(max(1,D_n))/log n. Then X_n satisfies a full large deviation principle of speed n on R with good rate function

    I(x) = -2 log x,     0 < x <= 1;
    I(x) = +infinity,   otherwise.

Proof: X_n lies in [0,1+log 2/log n]. For 0<b<1, (2) gives the cumulative probability rate -I(b). For 0<a<b<1, subtract the cumulative probabilities at a and b: their ratio is exponentially small, so the probability of a<X_n<=b has rate -I(b). These give the local lower bound for each x in (0,1). At x=1 every fixed neighborhood has probability tending to one by (2). For a closed set F, if its supremal limiting feasible point b lies in (0,1), bound by Pr(X_n<=b+epsilon) and let epsilon decrease to zero; if b=0 this same argument gives arbitrary negative exponential rate; if b=1 the upper bound is trivial; if F is separated from [0,1] the probability is eventually zero. Compact support in a fixed bounded interval gives exponential tightness. This proves the full closed-set/open-set formulation.

In particular log D_n/log n -> 1 in probability, whereas the previously proved endpoint tail gives D_n=O_t(n/loglog n) with probability 1-exp(-Omega(n)). These assertions are compatible: they do not establish concentration on any particular n/polylog(n) scale. Bounded caps also have superexponentially small probability, by comparison with an arbitrary slowly growing cap in (1). For a fixed productive B with its positive factorial rate K_B(t), the exact exponent is separately

    log Pr(D_n<=B) = -2n log ell(n)
                     + n log(K_B(t)/(t^2 Gamma)) + o(n).

## 2. Exact positive-real growth of the entire series

Define

    J_t(z) = sum_(n>=0) A_(n+1)(t) z^n/(3n)!,
    kappa_t = t sqrt(Gamma)/3^(3/2).

The coefficients are nonnegative and the series is entire by the previously established factorial order. We now prove

    lim_(R->infinity) log J_t(R)/(sqrt(R) log R) = kappa_t.      (3)

This strengthens the earlier Theta_t(sqrt(R) log R) bound to its exact leading constant. Since the coefficients are nonnegative, the same statement holds for the maximum modulus on |z|=R.

Write a_n=A_(n+1)(t)/(3n)!. Stirling and the full limit give, for n->infinity,

    log a_n = 2n [1+log kappa_t+log log n-log n] + o(n).         (4)

Set N=(kappa_t/2) sqrt(R) log R. For any compact positive interval of x, uniformly for integers n with n/N=x,

    (log(a_n R^n))/N -> 2x(1-log x).                            (5)

Indeed sqrt(R) kappa_t log n/N = 2 log n/log R -> 1 uniformly there, and the o(n) coefficient remainder is uniformly o(N). The lower bound in (3) follows from the term n=floor(N), whose log is 2N+o(N).

For the upper, split the summation into n<epsilon N, epsilon N<=n<=K N, n>K N, where epsilon>0 is small and K>1 large. For all sufficiently large n, (4) is bounded above by 2n[1+log((kappa_t+delta) sqrt(R) log n/n)] after adding n log R, for arbitrary fixed delta>0. For n<=epsilon N the logarithm of each term is at most O(epsilon N log(e/epsilon)) (finitely many fixed n contribute only O(log R)); this uses log n<=log N and monotonicity of x log(eC/x) near zero. For epsilon N<=n<=K N, (5) gives maximum <=2N+o(N) and the number of terms is O(N). For n>K N, log n/n decreases, and for K chosen sufficiently large the displayed upper is <=-c n uniformly, with c>0. Thus the tail is geometric. Take epsilon small, K large, and delta fixed, then use (5) on the compact middle. This proves log J_t(R)=2N+o(N), equivalent to (3).

## 3. Saddle-size LDP

Sample an integer N_R with probability a_n R^n/J_t(R). The preceding proof also yields a full speed-N large deviation principle for N_R/N on [0,infinity), with good rate

    L(x) = 2(x log x-x+1),  x>=0,

where x log x=0 at zero. On positive compact intervals (5) supplies the local lower bound from a single integer term, and the local upper bound by summing O(N) terms. At zero the n=0 coefficient is A_1(t)=1, so its rate is exactly -2; the small-n upper bound in Section 2 gives the matching local bound as epsilon decreases to zero. For exponential tightness, take K arbitrarily large: for n>K N the coefficient upper gives at most exp(-c_K n), with c_K tending to infinity as K increases (since the ratio bound at K N is O(1/K)). These bounds and (3) give the full LDP. In particular N_R/N -> 1 with exponentially small fixed-relative deviations. No differentiability or second-order asymptotic of individual coefficients is assumed, so this is not a Gaussian or local limit theorem.

## 4. Scope

This establishes exact free-endpoint logarithmic lower tails and exact entire maximum-modulus growth at fixed positive t, beyond the previously proved rough scale. Fine free-endpoint scales, Gaussian saddle fluctuations, numerical evaluation of Gamma, and the original full 1221 Cayley generating series question are not settled by these consequences. Independent review of the upstream full-limit proof remains necessary.

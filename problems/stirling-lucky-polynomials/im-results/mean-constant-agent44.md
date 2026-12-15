# A finite constant and a power-saving remainder for the genuine Stirling lucky mean (P47)

Agent44, 2026-12-15. **Author-level analytic partial result; independent review and external priority pending.** This strengthens the earlier [logarithmic mean theorem](logarithmic-mean-agent44.md), exact predecessor blob 1e20de41fe02f9bcd44483aa8abdaed4c34a5e23. It uses A32's [autonomous threshold chain](threshold-moments-agent32.md), blob 038633ef377074b39c36ace06cd8efb7f574cd31, and the reflected-martingale bounds reconstructed below. It concerns the genuine lucky statistic, not the comparator.

## Theorem

Write mu=1-log 2, c_L=1/4+(log 2)/2. There is a finite real C_L such that, as n tends to infinity,

    E L_n = mu n + c_L log n + C_L + O(n^(-1/256)).

In particular the remainder in the genuine mean asymptotic is bounded and converges, rather than merely being o(log n). An absolutely convergent representation of C_L is given in Section 5. The exponent is intentionally conservative, not an optimal rate. The proof uses a quantitative bounded-increment Brownian embedding, not an unquantified diffusion-limit interchange.

## 1. Threshold recursion and uniform estimates

For integer d>=1 and t>=d-1, use A32's exact threshold X=X_(t,d) with X_(d-1,d)=0,

    X_(t+1,d)=(X+2B-1)_+,
    p=P(B=1|F_t)=(t+1-d+X)/(2t+1).

The genuine next-luck probability is sum_(d=1)^(t+1) P(X_(t,d)=0)/(2t+1). Define Y=X/(2t+1), y_(t,d)=E Y, v_i=(2i+3)^(-2), xi_i=2(B_i-p_i)/(2i+3) and a_i=(2d-1)/[(2i+1)(2i+3)]. Direct substitution gives

    Y_(i+1)=(Y_i+xi_i-a_i)_+,
    E(xi_i|F_i)=0, E(xi_i^2|F_i)=4p_i(1-p_i)v_i,
    E(exp(lambda xi_i)|F_i)<=exp(lambda^2 v_i/2), a_i>=d v_i.

The conditional Hoeffding bound uses the conditional range length 2 sqrt(v_i). Put V(j)=sum_(i=j)^(t-1) v_i. The exact finite Lindley expansion is Y_t=max_(d-1<=j<=t) sum_(i=j)^(t-1)(xi_i-a_i). For any b>0, the suffixes V(j)<=b lie in a single terminal interval of deterministic variance at most b. Each suffix noise sum is at most twice the maximum absolute forward martingale partial sum on that interval. Applying the exponential supermartingale maximal inequality to the forward noise, with both signs and optimized parameter, gives

    P(max_(j:V(j)<=b) sum_(i=j)^(t-1) xi_i >= z)<=2 exp(-z^2/(8b)).

For u>=1 partition suffixes by d^2 V(j)<=u and 2^r u<d^2 V(j)<=2^(r+1)u, r>=0. A suffix witnessing dY_t>u needs noise at least u/d in the first class and (1+2^r)u/d in the latter. The displayed maximal bound sums to C exp(-c u). Similarly for d^2 V(j)>T, partition at T,2T,...; any positive suffix needs noise exceeding d V(j), giving

    P(dY_t>u)<=C exp(-c u) (u>=1),
    P(exists j with d^2 V(j)>T and sum_(i=j)^(t-1)(xi_i-a_i)>0)
        <=C exp(-c T) (T>=1).                                  (1)

Here and below C,c denote positive absolute constants, not necessarily the same. In particular every fixed moment of dY is uniformly bounded, including at the starting time. This also proves uniform exponential integrability for a sufficiently small positive parameter. The bounds concern chronological forward martingales; no reverse martingale is assumed.

## 2. Quantitative sublinear-cutoff diffusion estimate

We prove uniformly for t>=d>=1 that, with m=min(d,t/d),

    |d y_(t,d)-1/4| <= C m^(-1/16)
                      <= C[d^(-1/16)+(d/t)^(1/16)].            (2)

The uniform moment bound handles bounded m, so assume m large. Put T=m^(1/16), h=m^(-1/4), and let j0 be the earliest j>=d-1 with d^2 V(j)<=T. It is not d-1: the integral lower bound

    V(j)>= (1/4)[1/(j+3/2)-1/(t+3/2)]

gives d^2 V(d-1)>=c d for t/d>=m large, and d>=m. The same lower bound at j0 gives d/(2j0+3)<=2T/d+d/(2t+3)<=C T/m. Consequently the maximal variance mesh increment Delta_i=d^2 v_i for i>=j0, and also the single omitted increment at j0-1, is at most C(T/m)^2. Write b=d^2 V(j0). Then T-C(T/m)^2<=b<=T, b>=T/2, and the mesh is eventually at most h.

On the deterministic interval i=j0,...,t-1 embed the noise zeta_i=d xi_i in one standard Brownian motion. Sample X_(j0,d) from its correct distribution independently of the Brownian path. Conditionally on the state at i, zeta_i has the two centered values -2d p_i/(2i+3) and 2d(1-p_i)/(2i+3). Starting from the current Brownian stopping time, stop at the first exit of the interval with these endpoints, translated to the current Brownian position. The exit probabilities are exactly the probabilities of the two centered values, by the stopped Brownian martingale. If p_i is 0 or 1, use duration zero and the deterministic transition. Update the scalar chain using the exit value, and repeat. The strong Markov property gives the exact threshold-chain law and its chronological noise path on this interval.

Let tau_i be the exit duration, sigma_i^2=4p_i(1-p_i) Delta_i the conditional noise variance, and denote by C_k and A_k the cumulative random durations and deterministic mesh increments, respectively, through the first k embedded increments. Brownian optional stopping (for B and B^2-time) gives E(tau_i|past)=sigma_i^2. The conditional second moment is <=C Delta_i^2: the exit interval is contained in the symmetric interval of radius 2 sqrt(Delta_i), whose exit time scales as Delta_i times the exit time from a fixed bounded interval. That exit time has all moments by a geometric tail on equal-length time blocks, using independent Brownian increments and a uniform positive probability of an increment exceeding the diameter. These arguments justify the stopping integrability, including the first moment identity.

The centered duration increments are martingale differences for the embedded filtration. Doob L2 and the mesh bound imply

    E max_k |sum_(i<j0+k)(tau_i-sigma_i^2)|
      <= C (sum_i Delta_i^2)^(1/2) <= C T^(3/2)/m.

The scalar-chain formula gives p_i-1/2=Y_i-(d-1/2)/(2i+1), so by (1) and the mesh bound E(p_i-1/2)^2<=C(T/m)^2 throughout the interval. Therefore

    E sum_i (Delta_i-sigma_i^2)<=C T^3/m^2,
    E max_k |C_k-A_k|<=C(T^(3/2)/m+T^3/m^2)<=C m^(-29/32).

The event that max_k |C_k-A_k|>h thus has probability at most C m^(-21/32). On its complement all random and deterministic times are in [0,T+h] and corresponding Brownian evaluations differ by at most the Brownian modulus over time intervals of length h. Its expected value is <=C sqrt(h log(2+T/h)): cover the interval by length-h blocks, use two adjacent blocks for any pair within h, apply the reflection bound to each Brownian increment supremum, union bound, and integrate the resulting Gaussian tail. This is O(m^(-1/16)) with our T,h.

The drift per mesh unit is exact:

    d a_i / Delta_i = (2-1/d)(2i+3)/(2i+1).

It differs from 2 by at most C(1/d+1/(j0+1)), so the total drift error is at most C T/m. The embedded noise suffix maximum (with nonnegative drift subtracted, including the empty suffix) is bounded by twice the maximum absolute noise partial sum; its L2 norm is <=C sqrt(T), by Doob and sum_i E sigma_i^2<=T. The analogous deterministic-mesh Brownian maximum has the same L2 bound. Hence the contribution to their expected absolute difference on the bad time event is <=C sqrt(T) m^(-21/64)=O(m^(-19/64)), by Cauchy-Schwarz. On the good event the difference is bounded by twice the modulus plus the deterministic drift error. This proves that the expected truncated discrete suffix maximum differs by O(m^(-1/16)) from the deterministic Brownian mesh suffix maximum with drift 2.

Replacing that mesh maximum by the continuous suffix maximum costs at most one more modulus plus 2h, since the mesh is <=h. Brownian time reversal on deterministic [0,b] identifies the law of the continuous suffix maximum with sup_(0<=u<=b)(B_u-2u). The infinite-horizon supremum has exponential tail exp(-4z) for z>=0 by stopping exp(4(B_u-2u)) at a positive level or a negative barrier and letting the latter tend to minus infinity; its expectation is 1/4. The expected truncation error at b>=T/2 is O(exp(-cT)): a positive suffix maximum after b requires B_u>=2u for some u>=b, bounded by the Gaussian maximal tail on dyadic time intervals, and Cauchy-Schwarz using the finite second moment of the infinite supremum. Finally (1) bounds the probability that a positive omitted discrete suffix changes the full maximum by C exp(-cT), and its uniform second moment bounds the expected omission error by C exp(-cT/2). Combining all errors proves (2). The stopping times are used only to couple a finite forward noise path; the reversed Brownian interval in the final step has deterministic length b.

For each fixed d, Y_(t,d) also has a limit Y_(infinity,d). Indeed the sum of xi_i converges almost surely and in L2 because sum v_i<infinity; the sum of a_i converges absolutely. The Lindley expression is the partial sum of xi-a minus its running minimum, so converges almost surely. The same formula and the forward L2 maximal bound on the future noise give

    E|Y_(infinity,d)-Y_(t,d)| <= C t^(-1/2)+C d/t,              (3)

for t>=d>=1. In detail the difference is bounded by twice the supremum of absolute future partial sums of xi-a; sum_(i>=t) v_i<=C/t, and sum_(i>=t) a_i=(2d-1)/(2(2t+1))<=Cd/t. Let y_(infinity,d)=E Y_(infinity,d). Taking t to infinity in (2) gives |d y_(infinity,d)-1/4|<=C d^(-1/16).

## 3. Quantitative linear-cutoff stationary estimate

For t large, d<=t, x=d/t>=t^(-1/16), we prove

    |x E X_(t,d) - (1-x)/2|<=C t^(-1/4).                       (4)

Let K=floor(t^(1/4)), p=(1-x)/2. The fixed-p reflected nearest-neighbor walk has stationary geometric law with ratio p/(1-p)=(1-x)/(1+x), by detailed balance; its mean is (1-x)/(2x), including x=1. By (1), x X_i has bounded moments and a uniform small exponential moment for i in the last K steps, since x X_i=(2i+1)dY_i/t. The stationary geometric law has the same bounds because ((1-x)/(1+x))^j<=exp(-2x j).

When t-K>=d-1, start a fixed-p reflected walk at X_(t-K,d) and use the same iid uniforms for its transitions and the genuine transitions. The unconditional probability that some up/down choices disagree is at most

    sum_(i=t-K)^(t-1) E|p_i-p|
       <= C(K^2/t+K/(xt)).

This follows from p_i=1/2-(d-1/2)/(2i+1)+X_i/(2i+1) and E X_i<=C/x. The two terminal states agree when all choices agree. To bound the fixed walk moments and its distance to stationarity, couple it and an independent initial stationary state with common increments. The positive-part map is nonexpansive, so their difference is bounded by the initial difference and both terminal x-scaled second moments are uniformly bounded. They meet when the walk from their larger initial value M first hits zero. If M<=xK/2 and the sum of the K increments is <=-xK/2, this occurs within K steps. The first failure probability is <=C exp(-c x^2 K) by the initial exponential moments; the second is <=exp(-c x^2 K) by Hoeffding for independent increments of mean -x. Thus Cauchy-Schwarz gives an x-scaled expected difference to stationarity of at most C exp(-c x^2 K), changing c if necessary. It also bounds the x-scaled expected actual/fixed difference by C sqrt(K^2/t+K/(xt)). For x>=t^(-1/16), these are O(t^(-1/4)).

When t-K<d-1, there are fewer than K steps since the zero start and x is within O(K/t) of 1. Each up probability is at most C K/t because i+1-d and X_i are at most K. Thus E X_t<=C K^2/t and the stationary x-scaled mean is O(K/t), giving (4) also in this endpoint case. No approximation is required in the small-x regime where (4) is not asserted.

## 4. Exact mean identity and summable bulk error

Using the exact reflection correction at zero, define gamma_(t,d)=(2t+3)/(t+d), and obtain

    P(X_(t,d)=0)/(2t+1)
       =(2d-1)/[(2t+1)(t+d)] + gamma_(t,d)(y_(t+1,d)-y_(t,d)).

The first term summed over d=1,...,t+1 is A_t=1-H_(2t)+H_t, with H_0=0 and H_t the harmonic numbers. Since y_(d-1,d)=0, summation by parts gives exactly

    E L_n=sum_(t=0)^(n-1) A_t + T_n - sum_(t=1)^(n-1) S_t,
    T_n=sum_(d=1)^n gamma_(n-1,d)y_(n,d),
    S_t=sum_(d=1)^t [(2d-3)/((t+d)(t+d-1))] y_(t,d).          (5)

Counting the multiplicity of each reciprocal in the harmonic sum gives

    sum_(t=0)^(n-1) A_t = n+n(H_n-H_(2n))+H_(2n)/2-H_n/4
       =mu n+(1/4)log n+1/4+(log 2)/2+gamma_E/4+O(1/n),      (6)

where gamma_E is Euler's constant. The harmonic expansion H_n=log n+gamma_E+1/(2n)+O(n^-2) suffices.

For S_t, multiply each summand by t^2. Its absolute value is uniformly bounded by (1). For x=d/t>=t^(-1/16), write y=E X/(2t+1). Then (4) gives

    t^2 [(2d-3)/((t+d)(t+d-1))] y
        = (1-x)/(2(1+x)^2)+O(t^(-1/4)+1/(tx)).

The small-x terms are uniformly bounded, and occupy at most a fraction t^(-1/16) of the grid. The right-endpoint Riemann sum for the continuously differentiable function (1-x)/(2(1+x)^2) differs from its integral by O(1/t). Consequently

    t S_t=integral_0^1 (1-x)/(2(1+x)^2) dx + O(t^(-1/16))
         = mu/2 + O(t^(-1/16)).                               (7)

This is the summable improvement over the earlier qualitative bulk limit. The real series C_S=sum_(t>=1)(S_t-mu/(2t)) converges absolutely, and its tail beyond n is O(n^-1/16).

## 5. Matched terminal constant and power-saving error

Put alpha=1/16, r_(n,d)=gamma_(n-1,d)y_(n,d)-1/(2d), and

    B=sum_(d>=1)(2 y_(infinity,d)-1/(2d)).

The series B converges absolutely by (2). Also |gamma_(n-1,d)-2|<=C d/n, so (1),(2) imply

    |r_(n,d)|<=C[d^(-1-alpha)+n^(-alpha)d^(alpha-1)+1/n].      (8)

At small d<=D=floor(n^alpha), replace the terminal y by its fixed-d limit, with total error <=C(D/sqrt(n)+D^2/n+D/n) by (3) and the gamma bound. Completing that part of B costs O(D^-alpha). The intermediate region D<d<epsilon n, epsilon=n^-alpha, has total absolute mass O(D^-alpha+epsilon^alpha+epsilon) by (8) and elementary integral comparisons.

At d>=epsilon n, set x=d/n and use the exact identity

    n r_(n,d)=E X_(n,d)/(1+x-1/n)-1/(2x).

By (4), this equals -1/(1+x)+O(n^-1/4/x+1/(nx)), uniformly on this region. The sum of the errors after division by n is O(n^-3/16), and the Riemann sum for -1/(1+x) equals -log 2+O(epsilon+1/n) after completing the omitted interval. Therefore

    sum_(d=1)^n r_(n,d) = B-log 2+O(n^-1/256),
    T_n=(1/2)log n+gamma_E/2+B-log 2+O(n^-1/256).             (9)

The matching removes a potentially spurious extra constant from the intermediate scales. All error estimates use absolute bounds; the two limiting regions are not interchanged without control.

Substitute (6),(7),(9) into (5). Since sum_(t=1)^(n-1) S_t=(mu/2)(log n+gamma_E)+C_S+O(n^-1/16), this proves the theorem with

    C_L = 1/4-(log 2)/2 + c_L gamma_E + B - C_S,
    B=sum_(d>=1)(2 y_(infinity,d)-1/(2d)),
    C_S=sum_(t>=1)(S_t-mu/(2t)).

The constants are defined solely in the genuine scalar threshold laws. Formula (3), the exact finite threshold DP, and the two absolute-tail estimates give a convergent approximation route; no numerical value or effective small constant is asserted.

## Reproduction and scope

The standard-library [exact diagnostic](../sims/check_mean_constant44.py) checks 10,700 rational transition/normalized quadratic-drift rows, 40 cumulative identities, 820 exact terminal scalings and 9,717 deterministic variance-mesh comparisons. Local execution PASS. The residual means printed for n=10,20,40 are illustrative only. The asymptotic argument is analytic (standard Brownian strong Markov, exit-time, maximal, and martingale results plus explicit estimates), not end-to-end Lean checked. The exact threshold model is inherited from A32. This is a new bounded, convergent mean remainder and power-saving companion; it does not prove bounded mean-mode difference, fixed nonzero tilted local limits, or all-order P47 unimodality. No original count change.

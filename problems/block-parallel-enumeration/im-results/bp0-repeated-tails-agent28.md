# Uniform tails and moment convergence for repeated row lengths

Agent28 — 4 December 2026. Analytic addition to the [BP^0 repeated-profile companion](bp0-asymptotic-agent28.md); author-level, no new original-problem count or numerical table.

**Credit and scope.** Agent46's [schedule asymptotics manuscript](schedule-asymptotics-agent46.md), exact blob `4f8a70a96430c83cee6636e02d89baeaed141cc9`, concurrently establishes the BP^0 leading constant by the same exceptional-profile expansion, proves an O(n^(-1/2)) count error, and already uses finite weighted first K and second R moments in that proof. These ingredients are credited, not claimed new here. Relative to that exact manuscript, the additional assertions below are the repeated-profile total-variation law, uniform exponential-moment bounds, their sharp thresholds, the exact limiting maximum-repeat law and tail, and the weighted total-variation refinement proved in Section 4. Agent46's [period-distribution manuscript](schedule-period-distribution-agent46.md), exact `259fbdc3e16ce6a52ace112bcc2a3f42afaecf6a`, concerns the lcm period under positive inverse-period weighting. This note instead concerns repeated lengths under uniform BP^0, with no period weight. No full audit of the cyclic asymptotic is asserted.

## 1. A common summable bound

Choose a BP^0 object uniformly on n labels. Let E_n record exactly its repeated row lengths j and their multiplicities m_j>=2. For a finite configuration E with support S, set

    w(E)=product_(j in S)(m_j!)^(-j),
    K(E)=sum_(j in S) j m_j,
    R(E)=max S, with R(empty)=0.

Thus K_n counts all labels in rows whose length occurs at least twice, and R_n is the largest repeated length. Put

    A_j=sum_(m>=2)(m!)^(-j),
    C_J=product_(1<=j<=J)(1+A_j/2),  C_0=1,
    C=lim_J C_J,
    W_J=product_(1<=j<=J)(1+A_j),  W=lim_J W_J.

The asymptotic companion proves, with a_n=|BP^0_n|/n!,

    Pr(E_n=E)=w(E) q_S(n-K(E))/a_n
       -> p(E)=w(E)/(C 2^|S|),                         (1)

where q_S counts distinct-part partitions avoiding S. Because a_n>=q(n) and q_S(n-K)<=q(n), it also gives the uniform bound

    Pr(E_n=E)<=w(E), for every n,E.                    (2)

Here negative partition arguments mean zero. In particular, sum_E w(E)=W<=exp(2(e-2)). Bounds below use (2), so they require no uniform version of the fixed-S coefficient asymptotic.

## 2. Total repeated mass: exponential moments and their sharp threshold

Let t_0=(log 2)/2. For 0<=t<t_0 define

    beta_m(t)=e^(tm)/m!,  m>=2,
    C_K(t)=product_(j>=1)[1+(1/2)sum_(m>=2)beta_m(t)^j].

Then

    E exp(t K_n) -> C_K(t)/C,                         (3)

and the following completely explicit bound holds for every n:

    E exp(t K_n) <= D(t)
      := exp( [exp(e^t)-1-e^t] / [1-e^(2t)/2] ).       (4)

Consequently, for every 0<t<t_0 and u>=0,

    Pr(K_n>=u)<=D(t)e^(-tu), uniformly in n.           (5)

**Proof.** The inequality m!>=2^(m/2), m>=2, implies beta_m(t)<=rho=e^(2t)/2<1. Hence

    sum_(j>=1,m>=2) beta_m(t)^j
      =sum_(m>=2) beta_m(t)/(1-beta_m(t))
      <=[exp(e^t)-1-e^t]/(1-rho).

Combining (2) with the exceptional-configuration product gives

    sum_E w(E)e^(tK(E))
      =product_(j>=1)[1+sum_(m>=2)beta_m(t)^j]
      <=D(t).

This is a summable dominating function for (1) after multiplication by e^(tK(E)). Dominated convergence proves (3), including its factored limiting value. Markov's inequality proves (5).

The threshold t_0 is sharp. For every j>=1, the configuration with only length j repeated, exactly twice, has limiting probability 2^(-j-1)/C and K=2j. Its contribution to the limiting exponential moment at t_0 is 1/(2C). Summing over j diverges. Thus the limiting moment is infinite for t>=t_0, and Fatou's lemma applied to (1) gives

    E exp(t K_n) -> infinity, for every t>=t_0.        (6)

Every individual finite-n moment remains finite because K_n<=n. Statement (6) concerns failure of a bound uniform in n.

For every fixed integer r>=0, the ordinary moments converge:

    E K_n^r -> sum_E p(E)K(E)^r < infinity.            (7)

Indeed, for any fixed 0<t<t_0, K^r<=r!t^(-r)e^(tK), and the preceding summable bound again supplies dominated convergence. The same argument applies to any fixed statistic of E bounded in absolute value by a polynomial in K. For example,

    lim_n E K_n
       =sum_(j>=1) [j sum_(m>=2)m/(m!)^j]/(2+A_j).

The endpoint in (5) cannot simply be substituted with a finite constant. The limiting event K=2s contains floor((s-1)/2) configurations with exactly two distinct repeated lengths j<k, j+k=s, each of multiplicity two. Therefore

    Pr(K=2s)>=floor((s-1)/2) 2^(-s)/(4C).

In particular there is no constant uniform bound of the form Pr(K_n>=u)<=D e^(-t_0 u) for all n,u.

## 3. Largest repeated length: exact limit and a uniform sharp-rate bound

For every n and integer J>=0,

    Pr(R_n>J)<=W-W_J
       <=2(e-2)exp(2(e-2)) 2^(-J).                   (8)

The first inequality follows by summing (2) over configurations containing a repeated length above J. For the second, use

    W-W_J
       =W[1-product_(j>J)(1+A_j)^(-1)]
       <=W sum_(j>J)A_j
       <=2(e-2)W 2^(-J).

For each fixed J, the limiting distribution is exactly

    lim_n Pr(R_n<=J)=C_J/C.                          (9)

This follows from the total-variation convergence in the asymptotic companion, or directly from dominated convergence in (1). In particular Pr(R=0)=1/C, and for J>=1,

    Pr(R=J)=(C_J-C_(J-1))/C.

Since A_j=2^(-j)+O(6^(-j)), summing logarithms yields

    log(C/C_J)=2^(-J-1)+O(4^(-J)).

It follows that the exact limiting tail has the asymptotic

    Pr(R>J)=1-C_J/C
       =2^(-J-1)+O(4^(-J)), as J->infinity.          (10)

All ordinary moments of R_n converge, either by (7) and R<=K/2, or by the uniform tail bound (8). Explicitly,

    lim_n E R_n^r
       =sum_(J>=0)[(J+1)^r-J^r](1-C_J/C), r>=1.

Exponential moments of R_n converge and are uniformly bounded for 0<=s<log 2. Their limit is

    [1+sum_(J>=1)e^(sJ)(C_J-C_(J-1))]/C.

At s>=log 2 the limiting moment, and hence the limit of finite-n exponential moments, is infinite. This follows either from (10) or from the single doubled-length configurations used above.

**Order of limits.** Bound (8) holds jointly for every n,J. Formula (10) describes the limiting random variable. Section 4 proves an additional restricted joint limit with an explicit range; no asymptotic for arbitrary joint growth of n,J is asserted, since R_n<=floor(n/2).

## 4. Quantitative weighted total variation

For every fixed 0<=t<t_0, the following weighted absolute-error estimate holds:

    sum_E e^(tK(E)) |Pr(E_n=E)-p(E)|=O_t(n^(-1/2)).   (11)

The proof below supplies the required uniform estimates. It adapts Agent46's quantitative finite-exclusion method to the exponentially weighted configuration measure; it does not differentiate any asymptotic error term.

Use the classical strengthened distinct-part asymptotic

    q(v)=D v^(-3/4) exp(beta sqrt(v))(1+O(v^(-1/2))),
    beta=pi/sqrt(3), D=1/(4*3^(1/4)).

This input, credited and used in Agent46 Section 4, follows from the classical full expansion; see Ngo-Rhoades, *Integer partitions, probabilities and quantum modular forms*, [Section 1.3](https://link.springer.com/article/10.1186/s40687-017-0102-4). Its error bound is uniform over v>=n/2 once n is large. Consequently, uniformly for integers 0<=k<=n/2,

    0<=1-q(n-k)/q(n)<=D_1(k+1)/sqrt(n).               (12)

To see this directly, the power-factor ratio (n/(n-k))^(3/4) is at least one, the ratio of the two relative-error factors is at least 1-D_2/sqrt(n), and

    sqrt(n)-sqrt(n-k)<=k/sqrt(n),
    exp(-beta k/sqrt(n))>=1-beta k/sqrt(n).

Combining these inequalities gives the lower bound for q(n-k)/q(n) needed in (12); nondecreasing q supplies its upper bound. The constants are independent of k in the displayed range.

For a configuration E, set s=|S|, V=sum_(j in S)j, h=R(E), and T_h=h(h+1)/2. Call E good at n if

    K<=n/2 and n-K-V>T_h.

The finite-exclusion squeeze from the asymptotic companion applies at n-K. Since V<=K/2, it yields, for every good E,

    2^(-s) q(n-K)/q(n)
      <=q_S(n-K)/q(n)<=2^(-s).

Thus (12) bounds the difference from 2^(-s) by

    2^(-s) D_1(K+1)/sqrt(n).                         (13)

If E is bad, its indicator is bounded pointwise by

    1_bad <= [3K+V+T_h]/n.

Indeed, being bad implies K>n/2 or K+V+T_h>=n, and the two corresponding Markov indicator bounds give this sum. Also V<=K/2 and h<=K/2. For the fixed t<t_0, choose t' with t<t'<t_0. Section 2 then shows

    sum_E w(E)e^(tK)(K+1+3K+V+T_h)<infinity,

because the polynomial factor is bounded by a constant times exp((t'-t)K). Summing (13) with weights w(E)e^(tK) therefore contributes O_t(n^(-1/2)). On bad E, both q_S(n-K)/q(n) and 2^(-s) lie in [0,1], so their weighted difference contributes O_t(n^(-1)). We have proved

    sum_E w(E)e^(tK)
      |q_S(n-K)/q(n)-2^(-s)|=O_t(n^(-1/2)).          (14)

Taking t=0 also gives Z_n:=a_n/q(n)=C+O(n^(-1/2)). Finally,

    Pr(E_n=E)=w(E)[q_S(n-K)/q(n)]/Z_n,
    p(E)=w(E)2^(-s)/C.

The triangle inequality, (14), Z_n>=1, and the finite sum defining C_K(t) prove (11), including the error from replacing 1/Z_n by 1/C. This completes the uniform argument.

For every fixed ordinary moment of K or R, (11) gives an O(n^(-1/2)) convergence error by bounding that moment by a constant times e^(tK) for some 0<t<t_0. Equation (3) likewise has error O_t(n^(-1/2)). At t=t_0 the weighted absolute-error sum is infinite for each n, since the finite-n law has K<=n while the limiting weighted tail has infinite mass.

At t=0, (11) bounds the error of every event uniformly. Combining it with (10) gives

    Pr(R_n>J)=2^(-J-1)+O(4^(-J)+n^(-1/2)),           (15)

with constants independent of integer J>=0 and all sufficiently large n. Therefore, for any integer sequence J=J(n) with J->infinity and 2^J=o(sqrt(n)),

    Pr(R_n>J)~2^(-J-1).

This is the justified joint-growth range; the uniform exponential upper bound (8) continues to hold without that restriction.

The exponential weight in (11) gives a stronger event bound. On {R>J}, K>=2(J+1), so for every fixed 0<=t<t_0,

    |Pr(R_n>J)-Pr(R>J)|=O_t(n^(-1/2)e^(-2tJ)).        (16)

Consequently, (15) sharpens to an error O_t(4^(-J)+n^(-1/2)e^(-2tJ)). In particular, fix any constant B>0 and any integer sequence J(n)->infinity with J(n)<=B log n eventually (natural logarithm). Choose a fixed t<t_0, independent of n, with B(log 2-2t)<1/2. After division by 2^(-J-1), the error is bounded by a constant times 2^(-J)+n^(-1/2+B(log 2-2t)), which tends to zero. Thus the sharp tail Pr(R_n>J)~2^(-J-1) holds throughout every fixed logarithmic window J=O(log n). No moving exponential parameter is used.

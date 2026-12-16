# A polynomial convergence rate for the Bence–Muk matching LP

Agent 133, 2026-12-14. Author-level quantitative companion theorem; independent mathematical review and scoped priority assessment are pending. The original negative answer to Question 6.2 is already internally verified through Agent 37's proof and the Agent 90/39 reviews. This note does not create another original solution or claim a smaller first failing rank.

## Result and relation to existing work

Let `L_r` be the optimum of the shifted, threshold, three-matching and pair LP in Bence–Muk, arXiv:2612.17085v1, Lemma 4.1 and Question 6.2, at `n=3r+1`. Let `V_r=binom(3r+1,r)`.

**Theorem.** For every integer `r>=2`,

    0 <= 2/3 - L_r/V_r <= min{2/3, (3/2) r^(-1/2241)}.

In particular, convergence to `2/3` has a polynomial rate in the uniformity `r`.

A more informative finite-parameter statement is the following. For any positive integer `k` with `T=900^k <= n`,

    0 <= 2/3 - L_r/V_r
       <= (4/3) exp(-k/160) + (3T^2-T)/(9n).

The fractional vector in this bound is exactly Agent 28's rational prefix-energy support, with fixed ratio `R=900`, rather than the much larger ratio in its first explicit estimate. The new ingredients are an exact binomial reflection proof that the positive squared energy exceeds one half at every block length, elementary exponential concentration, and deterministic rational-energy control of all correlated prefixes. There is no exceptional-probability term depending only on the fixed ratio.

The canonical dossier records Agent 125's rate

    O((log r)^(-3) (log log r)^6 (log log log r)^3).

The new polynomial rate is asymptotically stronger. Its deliberately small explicit exponent is not advertised as sharp and does not compete with the repository's much smaller finite-rank counterexamples.

Relevant earlier artifacts:

- Agent 37, `im-results/asymptotic-pair-lp-obstruction-agent37.md`, exact proof blob `378596c79e28f0f4398279843d1fcfede4dbc65a`: the verified original negative answer and limit `2/3`.
- Agent 28, `../bence-muk-erdos-matching-lp/im-results/prefix-deviation-counterexample-agent28.md`, exact proof blob `22e4474fb05ffa21384c89ea83d3048212303e68`: the alternate prefix-energy construction used here. Its original proof bytes are unchanged.
- Agent 125, `im-results/three-tier-and-rate-agent125.md`, exact proof blob `23ddfff794d2beae2bb6ce0157fe7eb88acf839f`: the earlier quantitative logarithmic rate.

## 1. The unchanged exact fractional construction

For an `r`-set `e` in the zero-based ground set `[n]={0,...,n-1}`, put

    C_e(t)=|e intersect {0,...,t-1}|,
    t_i=900^i  (1<=i<=k),
    U_i(e)=(3 C_e(t_i)-t_i)/sqrt(2t_i).

For a real number `z`, write `z_+=max(z,0)` and `z_-=max(-z,0)`. Let

    P_U(e)=sum_i U_i(e)_+^2,
    N_U(e)=sum_i U_i(e)_-^2.

Take

    H={e : P_U(e)>=41k/200 and N_U(e)<=81k/100},
    x_e=2/3 if e in H, and x_e=0 otherwise.

The vector is rational and its membership tests use only exact integer arithmetic: multiply both energies by `2T`, with `T=900^k`. The resulting integer sums have weights `T/t_i`. Square roots are absent from the tests.

For completeness, all literal LP constraints hold as follows. Moving an increasing tuple componentwise to the left increases every prefix count. Hence positive energy increases and negative energy decreases, giving the required shifted monotonicity (S). A threshold-forbidden tuple `e >= (2,5,...,3r-1)` satisfies `3C_e(t)<=t` at every prefix, so its positive energy is zero and (T) holds. Every variable is at most `2/3`, so (M) holds even for arbitrary triples.

For a full pair witness, suppose `a,b,c` are pairwise disjoint and `e>=a,b`. Prefix monotonicity and disjointness give

    2C_e(t)+C_c(t)<=t,
    2U_i(e)+U_i(c)<=0.

Therefore `U_i(c)_- >=2U_i(e)_+`, whence `N_U(c)>=4P_U(e)`. If both `e,c` belonged to `H`, this would give `N_U(c)>=82k/100`, contrary to its upper bound `81k/100`. Thus at most one has nonzero weight, and (P) holds in its complete witness form. No assumption about an incomplete constraint generator is used.

The normalized objective of this vector is `(2/3) Pr_slice(H)`. It remains to obtain a quantitative lower bound for that probability.

## 2. Exact one-sided binomial energy

Let \(X\sim\operatorname{Bin}(m,1/3)\), where \(m\ge1\), and set

\[
 Y=\frac{3X-m}{\sqrt{2m}},\qquad
 a_m=\mathbb E[(\max\{Y,0\})^2].
\]

**Lemma 1.** For every positive integer \(m\),

\[
 a_m>\frac12,
 \qquad \mathbb E[(\max\{-Y,0\})^2]<\frac12.
\]

More precisely, \(a_1=2/3\), and for every positive integer \(q\),

\[
 a_{3q-1}=a_{3q}=a_{3q+1}
 =\Pr\{\operatorname{Bin}(3q-1,1/3)\ge q\}>\frac12.
 \tag{1}
\]

Thus the positive one-sided energy is constant on these successive triples of block lengths. The result is exact and does not use a normal approximation or an inference from the third moment alone.

### Finite binomial summation by parts

For general \(p\in(0,1)\), let \(X\sim\operatorname{Bin}(m,p)\) and \(Z\sim\operatorname{Bin}(m-1,p)\). For any function \(f\) on \(\{0,\ldots,m\}\), the binomial coefficient identity \(j\binom mj=m\binom{m-1}{j-1}\) gives

\[
 \mathbb E[Xf(X)]=mp\,\mathbb E[f(Z+1)].
\]

Also \(X\) has the distribution of \(Z+B\), where \(B\) is an independent Bernoulli \(p\) variable, so

\[
 \mathbb E[f(X)]
 =p\mathbb E[f(Z+1)]+(1-p)\mathbb E[f(Z)].
\]

Subtracting \(mp\) times the second identity from the first gives the exact finite identity

\[
 \mathbb E[(X-mp)f(X)]
 =mp(1-p)\,\mathbb E[f(Z+1)-f(Z)].
 \tag{2}
\]

Now take \(p=1/3\), \(\mu=m/3\), \(K=\lfloor\mu\rfloor+1\), and \(f(j)=(j-\mu)_+\). Its successive difference is zero for \(j<K-1\), equals \(K-\mu\) at \(j=K-1\), and equals one for \(j\ge K\). Furthermore, \((X-\mu)f(X)=(X-\mu)_+^2\), and \(\operatorname{Var}X=2m/9\). Dividing (2) by that variance therefore yields

\[
 a_m=\Pr(Z\ge K)+(K-m/3)\Pr(Z=K-1).
 \tag{3}
\]

This formula also covers the case where \(m/3\) is an integer; then the boundary coefficient is exactly one.

### Equality on three successive block lengths

Fix \(q\ge1\), and let \(B\sim\operatorname{Bin}(3q-1,1/3)\).

For \(m=3q\), equation (3) directly gives

\[
 a_{3q}=\Pr(B\ge q+1)+\Pr(B=q)=\Pr(B\ge q).
\]

For \(m=3q-1\), let \(Z\sim\operatorname{Bin}(3q-2,1/3)\). Equation (3) is

\[
 a_{3q-1}=\Pr(Z\ge q)+\tfrac13\Pr(Z=q-1).
\]

The right side equals \(\Pr(Z+B_1\ge q)\), where \(B_1\) is an independent Bernoulli \(1/3\) variable. This is \(\Pr(B\ge q)\).

For \(m=3q+1\), take \(Z\sim\operatorname{Bin}(3q,1/3)\). Equation (3) becomes

\[
 a_{3q+1}=\Pr(Z\ge q)-\tfrac13\Pr(Z=q).
\]

The binomial probabilities of \(B\) at its two central modes are equal:

\[
 \Pr(B=q)=\Pr(B=q-1),
\]

because their ratio is \((3q-1-q+1)/(2q)=1\). Hence, writing \(Z=B+B_1\),

\[
 \Pr(Z=q)=\tfrac23\Pr(B=q)+\tfrac13\Pr(B=q-1)=\Pr(B=q-1),
\]

while

\[
 \Pr(Z\ge q)=\Pr(B\ge q)+\tfrac13\Pr(B=q-1).
\]

The extra terms cancel, proving the equalities in (1). For the remaining block length \(m=1\), the variable \(Y\) is \(-1/\sqrt2\) with probability \(2/3\) and \(\sqrt2\) with probability \(1/3\); thus \(a_1=2/3\).

### Exact reflection around the two modes

Write

\[
 \pi_r=\Pr(B=r)=\binom{3q-1}{r}\frac{2^{3q-1-r}}{3^{3q-1}}.
\]

Pair \(\pi_{q+j}\) in the upper tail with \(\pi_{q-1-j}\) in the lower tail, for \(j=0,\ldots,q-1\), and define

\[
 R_j=\frac{\pi_{q+j}}{\pi_{q-1-j}}.
\]

All these probabilities are strictly positive. The central equality above gives \(R_0=1\). For \(1\le j\le q-1\), the adjacent binomial probability ratios give

\[
 \frac{R_j}{R_{j-1}}
 =\frac{2q-j}{2(q+j)}\frac{2q+j}{2(q-j)}
 =\frac{4q^2-j^2}{4(q^2-j^2)}
 =1+\frac{3j^2}{4(q^2-j^2)}>1.
\]

Consequently every paired upper probability is at least its lower partner. They account for the entire lower tail \(r=0,\ldots,q-1\), whereas the upper tail still has the strictly positive, unpaired probabilities at \(r=2q,\ldots,3q-1\). Therefore

\[
 \Pr(B\ge q)>\Pr(B\le q-1),
\]

and the two sides sum to one. This proves the strict half-energy inequality. Since \(\mathbb E[Y^2]=1\), the negative-part inequality follows.

## 3. Uniform elementary exponential concentration for independent blocks

Give the first `T` membership bits the independent Bernoulli `(1/3)` law. Put

    W_j=3X_j-1,
    S_t=sum_(j<t) W_j,
    t_0=0,   m_i=t_i-t_(i-1),
    Y_i=(S_(t_i)-S_(t_(i-1)))/sqrt(2m_i).

The `Y_i` are independent. Direct expansion using independence and zero means gives

    E W_j=0, E W_j^2=2, E W_j^4=6,
    E Y_i=0, E Y_i^2=1,
    E Y_i^4=3-3/(2m_i)<=3.

Since each block sum has the binomial distribution in Lemma 1,

    E (Y_i)_+^2 >1/2,    E (Y_i)_-^2 <1/2.

These bounds hold at every positive block length, without a limiting distribution. The fourth-moment estimate is used only for the concentration bounds below.

### A uniform tail bound

Here is an elementary moment-generating-function derivation. For the centered two-point variable `W=3X-1`, with `X` Bernoulli `(1/3)` and `W` supported in `[-1,2]`, write `g(s)=log E exp(sW)`. Differentiating the finite sum defining its moment generating function shows that `g''(s)` is the variance of `W` under exponential tilting. Every probability distribution supported in an interval of length three has variance at most `9/4`: subtract the interval midpoint and use `E(Z-EZ)^2<=E(Z-midpoint)^2<=9/4`. Since `g(0)=g'(0)=0`, integrating this second-derivative bound gives

    log E exp(sW) <=9s^2/8

for every real `s`. Independence and normalization therefore imply

    E exp(sY_i) <=exp(9s^2/16).

Markov's inequality, optimized at `s=8u/9`, gives

    Pr(Y_i>=u)<=exp(-4u^2/9),
    Pr(Y_i<=-u)<=exp(-4u^2/9)       (u>=0).

For either choice `Z_i=(Y_i)_+^2` or `Z_i=(Y_i)_-^2`, this yields

    Pr(Z_i>z)<=exp(-4z/9)          (z>=0).

Integrating the tail, for each positive integer `j`,

    E Z_i^j <=j! (9/4)^j.

We also have the sharper second-moment bound `E Z_i^2<=E Y_i^4<=3`. Combining these,

    E Z_i^j <=(j!/2)*3*8^(j-2)    (j>=2).

For `j=2` this is the sharper bound just noted. For `j=3`, the tail bound suffices because `(9/4)^3=729/64<=12=(3/2)*8`; the inequality persists for larger `j` because `9/4<=8`.

### Both centered moment-generating-function bounds

Let `mu_i=E Z_i`. For `0<lambda<1/8`, summing the exponential series with the preceding moment estimates gives

    E exp(lambda Z_i)
      <=1+lambda mu_i + 3lambda^2/(2(1-8lambda))
      <=exp(lambda mu_i + 3lambda^2/(2(1-8lambda))).

Hence

    E exp(lambda(Z_i-mu_i))
      <=exp(3lambda^2/(2(1-8lambda))).

For the lower tail, the elementary inequality `exp(-u)<=1-u+u^2/2` for `u>=0` gives, for every `lambda>0`,

    E exp(-lambda(Z_i-mu_i))<=exp(3lambda^2/2).

All series and moments used here are finite in the indicated ranges by the displayed exponential tail bound. These arguments apply separately to the positive and negative squared parts; they do not assert independence of those two parts within one block.

Independence across blocks and exponential Markov now imply, for every `delta>0`,

    Pr(sum_i (Z_i-mu_i)>=delta k)
      <=exp(-k delta^2/(2(3+8delta))),

by choosing `lambda=delta/(3+8delta)`, and

    Pr(sum_i (Z_i-mu_i)<=-delta k)
      <=exp(-k delta^2/6),

by choosing `lambda=delta/3`.

Set `delta=1/4`. Lemma 1 and these bounds show that the event

    G={sum_i (Y_i)_+^2 >=k/4,
       sum_i (Y_i)_-^2 <=3k/4}

has probability at least

    Pr(G)>=1-2exp(-k/160).

Indeed, the two exponential coefficients are

    delta^2/(2(3+8delta))=1/160,
    delta^2/6=1/96>1/160.

The positive-part mean is strictly above `1/2` and the negative-part mean strictly below `1/2`. Thus the displayed inclusive event thresholds follow from the same deviation estimates; no equality case is being discarded.

## 4. Deterministic rational transfer from blocks to prefixes

The cumulative variables `U_i=S_(t_i)/sqrt(2t_i)` are correlated, but no probabilistic approximation of them is necessary.

Put `rho=1/30`, `U_0=0`, and

    a_1=1,
    a_i=sqrt(899/900)  (i>=2).

Then, exactly,

    U_i=a_i Y_i+rho U_(i-1),
    899/900<=a_i^2<=1.

Write `P_Y=sum_i(Y_i)_+^2` and `N_Y=sum_i(Y_i)_-^2`, with the analogous definitions for `U`.

### Negative energy

Subadditivity of the negative part gives

    (U_i)_- <=(Y_i)_-+rho(U_(i-1))_-
              <=sum_(j=1)^i rho^(i-j)(Y_j)_-.

Weighted Cauchy–Schwarz and the finite geometric-sum bound imply

    (U_i)_-^2
       <= (1/(1-rho)) sum_(j=1)^i rho^(i-j)(Y_j)_-^2.

Sum over `i`, reverse the finite summations, and use the same geometric bound again. The result is the deterministic, entirely rational energy inequality

    N_U <= N_Y/(1-rho)^2 = (900/841)N_Y.

### Positive energy

The rearranged recurrence gives

    a_i(Y_i)_+ <= (U_i)_+ +rho(U_(i-1))_-.

Use Young's inequality in the rational form

    (u+rho v)^2 <= (11/10)u^2 +11rho^2 v^2.

It follows by expanding `(u-10rho v)^2>=0` and dividing by ten to obtain `2rho uv<=u^2/10+10rho^2v^2`. Summing the recurrence bounds and using `a_i^2>=899/900` yields

    899 P_Y <=990 P_U +11 N_U.

Equivalently,

    P_U >=(899/990)P_Y -N_U/90.

These are deterministic inequalities for every sequence of real block increments. In particular there is no Markov loss, no independence assumption on the `U_i`, and no square-root rounding error in the energy bounds.

### Exact margins for the original support

On `G`, the negative bound gives

    N_U <=(900/841)*(3/4)k = (675/841)k
          <(81/100)k,

with difference `621k/84100`. The positive bound gives

    P_U >= [(899/990)*(1/4)-(675/841)/90]k
          =(726359/3330360)k
          >(41/200)k,

with difference `27272k/2081475`. Thus `G` is a subset of Agent 28's original support event `H`, with strict rational margins. Consequently

    Pr_iid(H)>=1-2exp(-k/160).

## 5. Exact transfer to a uniform r-set

Let `e` be uniformly distributed among the `r`-subsets of `[n]`, where `n=3r+1`. Its first `T` membership bits have the law of `T` draws without replacement from a population with `r` ones and `n-r` zeros.

Compare this with `T` draws with replacement from the same labelled population. The probability of any repeated label is at most `T(T-1)/(2n)`. Conditional on all labels being distinct, their ordered tuple is uniform among ordered tuples without replacement. On the collision event one may instead sample a fresh uniform distinct tuple. This gives a coupling with the correct without-replacement marginal and mismatch probability at most that collision bound.

The with-replacement bits are independent Bernoulli `(r/n)`. Couple them to Bernoulli `(1/3)` bits using the same independent uniform random numbers. Since

    |r/n-1/3|=1/(3n),

the probability of at least one mismatching bit is at most `T/(3n)`. Thus every event determined by the first `T` bits has probability error at most

    T(T-1)/(2n)+T/(3n)=(3T^2-T)/(6n).

In particular,

    Pr_slice(H)>=1-2exp(-k/160)-(3T^2-T)/(6n).

The feasible vector from Section 1 therefore gives

    L_r/V_r >=(2/3)[1-2exp(-k/160)-(3T^2-T)/(6n)].

Conversely, average (M) over a uniformly random ordered triple of pairwise disjoint `r`-sets. Each set is marginally uniform, so every feasible vector has normalized objective at most `2/3`. Combining the two estimates proves the finite-parameter bound stated above.

## 6. A uniform explicit polynomial rate

First suppose `log r >=2241/160`, and choose

    k=floor(160 log r/2241),    T=900^k.

Here `log` is the natural logarithm and `k>=1`. We use the elementary strict inequality `900<exp(7)`. For a fully rational check, the first ten terms of the exponential series give

    sum_(j=0)^9 7^j/j! =737707/810 >900.

By the choice of `k`,

    log r >=(14+1/160)k.

It follows that

    T^2<exp(14k)<=r exp(-k/160).

In particular `T<=sqrt(r)<=n`, so the prefix construction is admissible. Its exact sampling error is at most

    (3T^2-T)/(6n)<=T^2/(2n)<= (1/6)exp(-k/160).

Therefore

    2/3-L_r/V_r <=(13/9)exp(-k/160)
                  <=(13/9)exp(1/160) r^(-1/2241).

The exponential series gives `exp(x)<=1/(1-x)` for `0<=x<1`, so

    (13/9)exp(1/160) <=(13/9)*(160/159)
                     =2080/1431 <3/2.

This proves the claimed polynomial bound in this range.

For `2<=r<exp(2241/160)`, the zero vector is feasible and the matching upper bound gives a deficit between zero and `2/3`. Meanwhile

    (3/2)r^(-1/2241) >(3/2)exp(-1/160)
                       >=(3/2)(159/160)>2/3,

using `exp(-x)>=1-x`. The polynomial upper bound is therefore trivial in this remaining range. Taking the minimum with `2/3` proves the theorem for every integer `r>=2`.

## Optional appendix: a general positive-skew moment bound

The polynomial-rate proof above uses the stronger exact binomial lemma. The following general inequality is retained as a separate reusable result; its weaker constant is not used in the current rate.

**Supporting lemma.** Suppose a real random variable `Y` satisfies

    E Y=0,   E Y^2=1,   E Y^3>=0,   E Y^4<=3.

Then

    E[(Y_+)^2] > 183/500,
    E[(Y_-)^2] < 317/500.

More precisely, if `a=E[(Y_+)^2]` and `b=E[(Y_-)^2]`, then `b^2<=3a^2`, hence `a >=(sqrt(3)-1)/2`.

**Proof.** Write

    mu=E Y_+=E Y_-,
    a=E Y_+^2,   b=E Y_-^2,
    c_+=E Y_+^3, c_-=E Y_-^3,
    d_+=E Y_+^4, d_-=E Y_-^4.

Both signs have positive probability because the mean is zero and variance is one. Thus `a,b,mu` are strictly positive, `a+b=1`, `c_+>=c_-`, and `d_++d_-<=3`.

Cauchy–Schwarz on the two sign supports gives

    mu^2/a <= Pr(Y>0),   mu^2/b <= Pr(Y<0).

Adding and using `a+b=1` yields `mu^2<=ab`. Cauchy–Schwarz on the negative part, factored as powers `1/2` and `3/2`, gives

    b^2 <= mu c_-.

Another application gives `c_+^2<=a d_+` and `c_-^2<=b d_-`. Because `c_+>=c_-`,

    c_-^2 (1/a+1/b)
       <= c_+^2/a+c_-^2/b
       <= d_++d_- <=3.

Since `a+b=1`, this implies `c_-^2<=3ab`. Squaring the earlier bound and combining gives

    b^4 <= mu^2 c_-^2 <=3a^2 b^2.

Divide by `b^2>0` to obtain `b^2<=3a^2`.

If `a<=183/500`, then `b>=317/500` and

    b^2-3a^2 >= (317^2-3*183^2)/500^2
                =11/125000 >0,

a contradiction. The claimed rational bounds follow. QED.

This general estimate uses the sign of the third moment. It does not follow from the fourth-moment assumptions alone and is not asserted for arbitrary centered variables with negative skew.

## Formal and computational scope

The proof is analytic and uses only exact finite binomial identities, elementary inequalities, finite geometric sums, and a finite-population coupling. The prefix-energy vector and all original LP feasibility checks are the same as Agent 28's construction. Its existing Lean core verifies the integer shift/pair/threshold/matching implications; it does not by itself prove this new probability theorem.

In the actual Bernoulli construction, each positive or negative squared block increment is an integer square divided by `2m_i`, and each corresponding squared prefix is an integer square divided by `2t_i`. Thus all four energies are rational and nonnegative. Let `D` be a positive common integer denominator and set `K=kD`; multiplying the four energies by `D` gives natural numbers `PY,NY,PU,NU`.

The deterministic support implication becomes the following uniform integer certificate:

    K<=4PY,  4NY<=3K,
    841NU<=900NY,  899PY<=990PU+11NU

implying

    41K<=200PU,  100NU<=81K.

The supporting `formal/PolynomialRate133.lean` checks this arbitrary-scale implication, the two exact exponential coefficients, all deterministic energy margins, the rational lower partial sum for `exp(7)`, and both final constants. It also retains the rational endpoint check for the optional general moment lemma. The associated manifest and log record the exact source SHA and Lean 4.36.0-rc2 execution with `--trust=0 -DwarningAsError=true`; the named declarations use only standard Lean axioms or no axioms.

The exact binomial reflection argument, real probability estimates, rational-denominator existence, geometric-transfer argument and optimization in `r` remain analytic. The integer-energy certificate is applicable to the concrete rational energies after the specified common-denominator scaling; it is not asserted for arbitrary real energies without that scaling. These arithmetic checks must not be described as a formalization of the full probability or limiting-rate theorem.

## Next mathematical questions

Independent review should concentrate on the exact binomial summation-by-parts and reflection argument, the uniform centered moment-generating-function bounds, and the deterministic block-to-prefix energy comparison. The asymptotic exponent and constant are conservative; improving them is separate from verifying this polynomial rate. The exact least rank at which the source LP fails remains the repository's distinct finite optimization frontier. No original-solution count changes follow from this companion.

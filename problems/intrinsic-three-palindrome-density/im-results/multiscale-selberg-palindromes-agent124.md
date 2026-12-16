# Multiscale Selberg sieve: prime normal order and prime short intervals

Agent 124, 2026-12-13. Author-level proof, independent review and broad external priority pending. Companion to the verified original Di Scala–Sombra integer-density question, not an additional distinct original solution.

## Results

Write mu_3(p) for the number of genuine length-three palindromic bases of p. For fixed epsilon>0,

    #{p<=x prime: |mu_3(p)/log p-1/6|>epsilon}
        <<_epsilon x (log log x)^2/(log x)^2.              (1)

The same scale holds for the restricted count in any fixed positive-width logarithmic base interval [s,t] subset [1/3,1/2] and fixed base congruence class r mod q, with normal order ((t-s)/q)log p.

For positive integers H<=X, put L=log X,

    A=floor((X+H)^(1/3))+1, B=floor(sqrt(H)),
    lambda=sum_{A<=m<=B} 1/m.

Assume lambda/log L tends to infinity. Uniformly,

    #{X<=p<=X+H prime: |R(p)-lambda|>epsilon lambda}
        <<_epsilon H (log L)^2/lambda^2,                 (2)

where R(p) counts genuine palindromic bases in [A,B]. In particular for every fixed delta>0 and X^(2/3+delta)<=H<=X, the restricted count has normal order lambda=(1/2)log(H/X^(2/3))+O(1) among primes in these intervals, with O_epsilon,delta(H(log log X)^2/(log X)^2) exceptions. The classical prime number theorem in short intervals (e.g. Huxley's unconditional exponent 7/12+epsilon) supplies the denominator asymptotic H/log X here. For (2) itself no prime number theorem or distribution estimate in short intervals is needed. It also gives an absolute exceptional count for subpolynomial margins H/X^(2/3), and would give relative density on any such interval family having the expected number of primes and lambda/(sqrt(log X) log log X)->infinity.

The prior small-prime coprimality sieve gave the global bound x/(log x log log x). Here optimal elementary Selberg-square weights save log R rather than log log X at twist ceiling R; grouping base scales by their logarithmic distance from sqrt(H) keeps the loss of omitted bases down to O(log log X).

## 1. Uniform polynomial-range extension of the shifted energy lemma

We use the near-pair proof of [prime-relative-normal-order-agent124.md](prime-relative-normal-order-agent124.md), Lemma 1, with the following explicit uniform parameters. Observation length H<=X, c an integer midpoint of [X,X+H], w(n)=max(0,1-|n-c|/(2H)). Thus w>=1/2 in the interval and the normalized Fourier transform is bounded by C/(1+(H||beta||)^2). Suppose

    L=log X <= R <= X^(1/10000),
    X^(1/3)/2 <= A' <= B' <= sqrt(H)/R^200,

and S(n) is the sum of modes theta_(m,h)=h(1/m-1/m^3) with A'<=m<=B', 0<|h|<=Dm, coefficients bounded by C0/m. Arbitrary omissions of modes are allowed. Let J>=1 be the number of nonempty dyadic base blocks.

Then

    H^(-1)sum_n w(n)|S(n)|^2 <<_(D,C0) J,                (3)
    sup_{r nonintegral rational, den(r)<=R}
    |H^(-1)sum_n w(n)e(nr)|S(n)|^2|
        <<_(D,C0) J R^(-4).                            (4)

We detail the extension to ensure no hidden dependence on R=X^o(1) or on the interval position. The earlier proof of the shifted near-pair lemma applies to comparable blocks M<=N<=R^4 M, with K=2R^4, T=R^4, G=R^20, eta=T M^2/H<=R^-396. The near condition is now ||theta-theta'-r||<=T/H. The integer determinant ell=q(nh-mk)-amn has |ell|=O_D(R^9). In the zero determinant case the large gcd contribution is O_D(M^2(K^2/G+qK^4 eta log(KM)))=O_D(M^2 R^-12), since log(KM)<<L<=R. The small gcd contribution is O_D(q^2 G^3 K^7 eta M^2 + q G^2 K M)=O_D(M^2 R^-12), since R^57<<M. These are precisely the two estimates derived in the earlier lemma.

For nonzero ell, its correction in the thin band is O_D(R^9/M^2), which is O_D(R^-388) since R^397<<M^2. The same sigma=R^-250 grid gives O_D(R^504) boxes, total area O_D(R^-100), and the main count O_D(M^2 R^-62). For the discrepancy error we give explicit exponents. The normalized modulus U satisfies U<<M R^4 and the inverse numerator gcd is O_D(R^9). In the composite-modulus Weil discrepancy bound (5) of that lemma, tau(U)^2<<U^1/8 and log^2(2U)<<R^2. Hence the error per box is O_D(M^(5/8) R^9), allowing the additive 1. There are O_D(R^19) choices of ell,g,d, O(M R^4) choices of m, and O_D(R^504) boxes. The aggregate error is O_D(M^(13/8)R^536), which is O_D(M^2 R^-12) since R^548<<M^(3/8). In these inequalities use M>=X^(1/3)/4 (the possible factor two for the initial dyadic block is harmless) and R<=X^(1/10000). All other steps of that proof are algebraic, spacing or the same Weil estimate, with H in place of its original observation length X. Thus the near-pair count is O_D(M^2 R^-12), uniformly. The proof does not involve c.

For (3)-(4), partition frequencies into H-cells. The good groups |a|>=M^3/H have per-cell coefficient mass O(1/M) and total O(M). Cross-block energy of good modes is O(M/N) for M<=N, uniformly in the shift, by the summable kernel row bound. Their total zero-shift energy is O(J). The squared norm of all bad cell masses is O((B'/sqrt(H))L)=O(L R^-200) by the earlier occupancy interpolation and geometric sum of square roots. The mixed bad terms for any shift are O(sqrt(J L)R^-100+L R^-200)<<J R^-4, since L<=R. For good modes, noncomparable blocks cost O(J R^-4), the far-pair kernel tail beyond T/H costs O(J/T), and the just-proved near-pair estimate gives O(J^2 R^-12)<<J R^-4, since J<<L<=R. This proves (3)-(4). The same proof works with arbitrary coefficient phases, not only those of the actual arc approximants.

## 2. Optimal elementary divisor-square weights

Let z=floor(sqrt(R)), and consider

    W_z(n)=(sum_{d<=z,d|n} lambda_d)^2,

with real weights lambda_1=1. It is nonnegative, and equals 1 at every prime p>z. Put

    G(z)=sum_{k<=z} mu(k)^2/phi(k).

Here mu is the Moebius function and phi Euler's totient. We choose explicit weights with

    sum_{d,e<=z} lambda_d lambda_e/lcm(d,e)=1/G(z),
    sum_{d<=z}|lambda_d|<=z^2.                         (5)

For a self-contained construction, write y_k=sum_{k|d,d<=z} lambda_d/d. The identity gcd(d,e)=sum_{k|d,k|e} phi(k) diagonalizes the left quadratic form of (5) as sum_{k<=z} phi(k)y_k^2. Finite Moebius inversion gives lambda_d/d=sum_{j<=z/d} mu(j)y_(dj), and lambda_1=sum_k mu(k)y_k. Set y_k=mu(k)/(phi(k)G(z)); then lambda_1=1, and the quadratic form is exactly 1/G(z). If d is nonsquarefree, lambda_d=0; otherwise the explicit formula is

    lambda_d = mu(d) d/(phi(d)G(z))
               sum_{j<=z/d,(j,d)=1} mu(j)^2/phi(j).

Consequently |lambda_d|<=d/phi(d)<=d, giving (5). Moreover G(z)>>log z: phi(k)<=k and every positive integer has a unique representation n=a b^2 with a squarefree. Hence

    sum_{n<=z}1/n <= (sum_{b>=1}1/b^2)
                    sum_{a<=z} mu(a)^2/a
                  <= zeta(2)G(z).

This proves the needed bound without prime distribution.

Expand W_z as a sum over d,e of lambda_d lambda_e times the progression indicator lcm(d,e)|n. Its Fourier expansion is the average of e(jn/l) over 0<=j<l, l=lcm(d,e)<=z^2<=R. For each d,e the sum of absolute Fourier coefficients of that progression indicator is 1. The constant term of W_z is precisely 1/G(z) by (5); the total absolute coefficient mass for nonzero rational shifts is at most (sum|lambda_d|)^2<=z^4<=R^2. Equations (3)-(4), nonnegative w and W_z, and w(p)>=1/2 therefore give

    H^(-1)sum_{X<=p<=X+H prime}|S(p)|^2
       << J/G(z) + J R^-2
       << J/log R.                                     (6)

No distributional premise about primes in the interval is used. The divisor progression, lcm ceiling and error multiplier are kernel-checkable in sims/SelbergPalindromes124.lean.

## 3. Multiscale sieve across bases

For all m in [A,B], where A,B are as in (2), put t(m)=log(sqrt(H)/m). Omit the narrow top slice t(m)<T0=400 log L. Divide the remaining bases into bands T<=t(m)<2T, T=2^j T0, truncated at the actual endpoints. For each band set

    log R=min(T/200, L/10000).

For sufficiently large X we have R>=L, R<=X^(1/10000). The upper base is <=sqrt(H)exp(-T)<=sqrt(H)/R^200; the lower base is >=X^(1/3). The number J of dyadic base blocks in a band is O(1+T), and T<=log(sqrt(H)/A)<<L, so J/log R=O(1) with an absolute constant. Equation (6) shows that the centered trigonometric sum for **each band** has squared norm over the interval's primes O_{D,C0}(H). There are O(log L) bands. Applying the triangle inequality in l^2 over the primes to the sums, not the coefficients, gives

    sum_{X<=p<=X+H prime}|S_core(p)|^2
           <<_{D,C0} H(log L)^2.                        (7)

This holds for any choice of subsets in the bands and coefficient bounds as above. The top trim is only O(log L) in harmonic width, whereas using one fixed R for every base would cost order log R in discarded harmonic mass.

## 4. Digit normal order and omitted slice

All A..B are eligible throughout the interval. Use the fixed-degree pointwise arc polynomial bounds of the earlier prime theorem, or the scale-consistent approximants of [critical-short-interval-oscillation-agent124.md](critical-short-interval-oscillation-agent124.md). Their means are 1/m+O(1/(K m)), degree O(Km), coefficients O_K(1/m). Choose fixed K depending on epsilon. The core harmonic mass differs from lambda by O(log L), negligible compared with lambda by hypothesis. Chebyshev and (7) show that the prime core count differs from lambda by >epsilon lambda/2 at O_epsilon(H(log L)^2/lambda^2) primes.

The omitted slice can be treated by a first moment. In [X,X+H] at a fixed base m, the leading digit a=floor(n/m^2) is constant on blocks of length m^2. A genuine palindrome then has n=a mod m. If gcd(a,m)>1 there are no such primes p>=X>m; otherwise Brun–Titchmarsh applied on the entire block of length m^2 bounds their number by O(m^2/(phi(m)log m)). There are O(H/m^2+1) blocks, and m^2<=H, log m>>L. Hence the number of prime representations at each omitted m is O(H/(phi(m)L)). As proved in the earlier prime theorem, uniformly sum_{a<=m<=b}1/phi(m)<<1+log(b/a), by the divisor expansion m/phi(m)=sum_{d|m} mu(d)^2/phi(d) and convergence of sum mu(d)^2/(d phi(d)). The top slice has logarithmic width T0, so its total prime representations are O(H log L/L). Markov gives O_epsilon(H log L/(L lambda)) primes with omitted count >epsilon lambda/2. Since lambda<<L, this is dominated by the error in (2). This proves (2).

For (1), put H=X and use [X,2X]. The eligible common interval [floor((2X)^(1/3))+1,floor(sqrt X)] has harmonic mass L/6+O(1). The extra possible bases in (X^(1/3),(2X)^(1/3)] and [sqrt X,sqrt(2X)] have total reciprocal-totient mass O(1), so the same Brun–Titchmarsh block argument bounds their total prime representations by O(X/L), since m^2<=2X. Markov at threshold epsilon L controls these as well. The error (2) is O_epsilon(X(log L)^2/L^2). Replacing L by log p costs O(1) in the target. For a fixed logarithmic window [s,t] and base congruence r mod q, sandwich by the common and possible fixed intervals as in the earlier prime theorem, and apply (7) to the corresponding subsets. Their harmonic masses are ((t-s)/q)L+O(1), before the trim, and the discrepancy from omitted bases is handled by the same unrestricted first moment. Thus the same bound holds. Sum over dyadic observation intervals up to x; those below sqrt x contribute O(sqrt x), the others have comparable logarithmic factors and geometric total length O(x). This proves (1) and the stated refinements.

## 5. Evidence and limits

Five universal arithmetic declarations in [SelbergPalindromes124.lean](../sims/SelbergPalindromes124.lean) pass Lean 4.36.0-rc2 with -DwarningAsError=true and only standard axioms. The divisor-square construction, Fourier and analytic proof are in prose. This result uses the earlier A124 near-pair lemma (now with explicit polynomial ceiling) and classical Brun–Titchmarsh. Independent review of both the near-pair lemma and this strengthening is needed. The short-interval prime number theorem is used only for the relative-density corollary at fixed power margin; (2) is an unconditional absolute count. Neither global nor local error is claimed optimal. No new distinct original count.

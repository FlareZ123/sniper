# Direct endpoint linear tail and complete row cores through 32

Agent 77, 2026-12-15 UTC. Continuation of the [arbitrary-core quotient](three-interior-cell-punctures-agent77.md), [interlacing correction](row-core-quadratic-agent77.md), and [short-arm endpoint conductor](row-core-short-and-eight-agent77.md), #4441. Author-level companion; independent review and external priority assessment pending.

## Statements

For the NW-punctured shape (r+1,b+1,1^(s-1))/(1), r>=b, s>=1, N=r+s+b, R=max(r,s), m=min(r,s), h=max(r,s,b+1), the exact unscaled INTEGER and real shift cap h-1 holds for every b<=32, all admissible r,s.

The main new analytic theorem, independent of fixed-b computations, is that for m>=b>=5,

    R>=8b and alpha=s(r+1-b)(r+s+b+1)/[b(s+b)(r+1)]>=4          (A)

suffice for the exact sharp cap. In particular R>=8b suffices whenever r>=2b-1, and also whenever r=R. The previous all-order quadratic bound is thus reduced to a linear tail except for a narrow upper-arm-near-core sector. For each b, the still-untreated both-arm finite region has O(b^2 log b) parameter pairs, instead of O(b^4). In addition, an exact common factor and a signed-residue argument reduce all exceptional roots to at most four, uniformly in b and both arms.

## 1. Endpoint transform of the continuous residue quotient

Use q=r+s, n=q+1, B=binom(q,s), W=(N!/n!)B, mu=rs/q, w_k=(k+1)^2 binom(r,k+1)binom(s,k+1)/B, P=product_(i=1)^(b-1)(t+i)/(b-1)!, V=V_b, U=P/(s+b)-V. Assume (A), so K=R-1. Let E(t)=N! Omega/(L_r L_s), L_i=product_(j=0)^(i-1)(t+j). The previous proof gives

    E/W = alpha tP+(s/(r+1)-mu)P+nV+ntU+sum_(k=0)^(m-1) w_k P/(t+k).

Remove each true pole using a fractional main word, only to estimate the residual. At k=0 use w0*(t+K)^(b+1)/(K^(b+1)t); at k>=b use w_k beta_k t^(b+1)/(t+k), beta_k=P(-k)/(-k)^(b+1). For 1<=k<b there is no pole. Write Q0=[P-(t+K)^(b+1)/K^(b+1)]/t. For k>=1 the regular contribution is Q_k=(P-beta_k t^(b+1))/(t+k), beta_k=0 for k<b.

Apply the unscaled endpoint map T_d(f)=(1-z)^d f(Kz/(1-z)), and put E_P=T_(b-1)(P), E_V=T_(b-1)(V), E_U=T_(b-2)(U). Write e_k=k+(K-k)z. For k<b set S_k=P/(t+k), xi_k=0. For k>=b, expand every t+i as (i/k)(t+k)+(1-i/k)t. This gives P=(t+k)S_k+xi_k t^(b-1), where S_k is a nonnegative real sum of degree-(b-2) words of shifts 0,k, and xi_k>=0. Here beta_k=xi_k/k^2. Let E_S=T_(b-2)(S_k). Then E_P=e_k E_S+xi_k K^(b-1)z^(b-1), and direct substitution gives

    T_b(Q_k)=(1-z) E_P/k - (K/k)z(1-z) E_S
              - xi_k K^b z^b/k^2.                         (1)

All E_S coefficients are nonnegative, E_P>=_c k E_S, and its top coefficient is >=xi_k K^(b-1). The negative part after the first term of (1) is bounded coefficientwise by (K/k^2)z E_P: for indices 1,...,b-1 use the E_S bound; at index b the negative E_S term is zero and use the top-coefficient bound. At zero,

    T_b(Q0)=[(1-z)^2 E_P-1]/(Kz).                          (2)

Write E_j=[z^j]E_P (zero outside 0,...,b-1), J_l=sum_(k>=1) w_k/k^l, delta=s/(r+1)-mu+J_1. Vandermonde gives 1-2w0-1/B<=J_1-mu<=2. In (A), B is large and w0<1/100 as shown below, so 0<s/(r+1)<=delta<=s/(r+1)+2.

The transformed normalized continuous regular quotient has coefficients M_j. By (1),(2),

    M_0>=delta-2w0/K,
    M_j >= K(alpha-J_2) E_(j-1) - delta E_(j-1)
           -n [z^(j-1)] E_V -nK [z^(j-2)] E_U - 2w0 E_j/K
              for 1<=j<=b.                              (3)

This keeps endpoint alignment instead of charging the monomial carry exponential.

## 2. Interlacing transfer and uniform constants

The preceding interlacing theorem puts V's shifts in [i-1,i], i=1,...,b-1, and U's shifts in [i,i+1], i=1,...,b-2. Their leading coefficients are respectively 1/[(b-1)!(s+b)] and (s-1)/[(b-2)!(s+b)(s+b-1)]. Compare each transformed factor with that of P (or P/e_1), keeping its intercept upper bound and enlarging its slope by at most 1. The slope ratios telescope:

    E_V <=_c (8/7) E_P/(s+b),
    E_U <=_c (8/7)(b-1)(s-1) (E_P/e_1)/[(s+b)(s+b-1)].

Indeed K/(K-b+1)<8/7 for R>=8b; the U ratio uses (K-1)/(K-b+1). Since e_1=1+(K-1)z, replace z E_U by its corresponding upper bound times E_P/(K-1). Also E_j/E_(j-1)<=sum_(i=1)^(b-1)(K-i)/i<=Kb for j>=1. Every E_j for 0<=j<b is at least 1: the normalized constant is 1 and every slope/intercept ratio (K-i)/i>=1.

For the moment J_2, use the hypergeometric stochastic monotonicity of the preceding quadratic proof. L with Pr(L=l)=binom(r,l)binom(s,l)/B dominates the model (40,5), since R>=8b>=40,m>=5. Take phi(l)=(l/(l-1))^2 for l>=2, phi(0)=phi(1)=4. In the model (40,5), F=5-L is the failure count and E binom(F,j)=binom(5,j)^2/binom(45,j). Thus

    J_2<=E phi(L_(40,5))
      <=25/16+(16/9-25/16)*25/45
          +(9/4-16/9)*100/binom(45,2)
          +(4-9/4)*100/binom(45,3) < 2.

Moreover B>=R^b/b!, hence w0<=b!/(8b)^(b-2)<=120/40^3<1/100; this bound decreases (successive ratio <1/8). In (3) divide the losses for j>=1 by K E_(j-1). The contributions other than J_2 are bounded by

    delta/K <= R/[(b+1)K]+2/K <1/4,
    (8/7)n/[K(s+b)] <= (8/7)*81/(39*10)<1/4,
    (8/7)n(b-1)(s-1)/[(s+b)(s+b-1)(K-1)]
                 <= (8/7)*81/(4*38)<2/3,
    2w0 b/K <1/100.

Here (b-1)(s-1)/[(s+b)(s+b-1)]<=1/4. The sum is less than 3/2. With alpha>=4, (3) implies M_j>=K E_(j-1)/2>=K/2 for j>=1. At zero, M_0>=b/(R+1)-2/(R-1)>=1/R (R>=40).

## 3. Integer lifting with a polynomial, not exponential, reserve

Actual endpoint coefficients of the continuous quotient are W M_j/K^b. Since W>=R^(b-1)B, all are >=B/R^2. Now

    B/R^3 >= (8b)^(b-3)/b! >= 2b+1     (b>=5).

At b=5 the middle bound is 40/3>11; its successive ratio is 8(1+1/b)^(b-3)>=8. Consequently each endpoint coefficient has reserve at least (2b+1)R.

Transport the true residues by integer radix digits as in the earlier notes. Compared to the fractional all-zero or all-K main word, each digit word's regular excess is multiaffine in its shifts. At vertices of [0,k]^(b+1) (k>=b), or [0,K]^(b+1) (k=0), it is zero or a degree-b permitted word. For each endpoint coordinate such a word has weight in [0,1], since t+x=(x/K)(t+K)+(1-x/K)t. Thus each digit costs at most 1 per endpoint coordinate. There are at most b+1 digits per true pole and at most m such poles. Integral main multiplicities exactly match their share of the fractional count. The actual residual is integral with all endpoint coordinates >=(2b+1)R-(b+1)m>=b(K-1). Apply the exact degree-b integer endpoint conductor (section 2 of the short-arm proof). This proves (A) at the original normalization.

## 4. Explicit finite region and a faster exact certificate

When r=R>=8b, (r+1-b)(r+s+b+1)/(r+1)>=r for s>=b (use r+1>=2b); hence alpha>=R/(2b)>=4. When s=R>=8b, alpha>=R(r+1-b)/[b(r+1)], which is >=4 if r+1>=2b or R>=4b(r+1)/(r+1-b). Therefore all cases with s>b that are not analytically settled are included in

    b<=r<8b,
    b<s<stop(r),
    stop(r)=8b if r+1>=2b,
            max(8b,ceil(4b(r+1)/(r+1-b))) otherwise.

This has <=49b^2+4b^2 H_(b-1)+b pairs, H_j the harmonic number. The former square b<=r,s<8b^2 is no longer necessary.

For the finite checks we use [rowlinear77.cpp](../sims/rowlinear77.cpp), exact GMP integers/rationals. It computes the exact regular polynomial after subtracting the FLOOR of each fractional main multiplicity. For k>=b the regular all-zero main quotient is sum_(j=0)^b (-k)^(b-j)t^j, whose endpoint coordinate at i has absolute value <=sum_(j=0)^i binom(b-j,i-j)<=2^(b+1), since k<=K. At k=0 the all-K regular quotient has endpoint polynomial [1-(1-z)^(b+1)]/z, with the same bound. The difference between the floor quotient and the continuous estimate therefore costs <=m*2^(b+1) per coordinate. Actual integer digit transport costs a further <=m(b+1). It suffices to check every endpoint coordinate of the floor quotient is >=b(K-1)+m(2^(b+1)+b+1). The code checks this inequality in integers after multiplication by K^b, using

    [z^i]T_b(f)=sum_(j=0)^i f_j K^j (-1)^(i-j) binom(b-j,i-j).

A conservative reserve failure is NOT a counterexample; use the original exact radix constructor on the printed MISS pair. The code computes the regular polynomial directly from the proved rational identity with the integer-scaled recurrence U_i=(i-1)!V_i, U_(i+1)=[t P_i^monic+i(i+1)U_i]/(s+i+1). It precomputes pole divisions, uses exact binomial products and checks all exact divisions. In diagnostic mode `./rowlinear77 b r s` prints the exact floor polynomial. 24 such floor polynomials agreed coefficient-for-coefficient with the independent earlier Fraction constructor.

### Completed core sizes

b<=5 were already proved. b=6 has all 79,524 finite square pairs passed by rowfinite77.py, with 255 reference comparisons. Before replacing the old square enumeration for b=7,8, the completed prefixes had outputs `b 7 r 288 pairs 108570 bad 0` and `b 8 r 224 pairs 109368 bad 0` (all s in [b,8b^2), inclusive r prefixes). These contain every point of the new smaller domain: r<8b, s<4b(b+1), hence the proofs for b=7,8 are complete without finishing the redundant old square. For b=9,...,32 the new smaller-domain exact results are:

| b | pairs | conservative reserve misses |
|---:|---:|---:|
|9|4500|1|
|10|5604|1|
|11|6833|1|
|12|8186|1|
|13|9669|1|
|14|11276|1|
|15|13009|1|
|16|14876|1|
|17|16870|0|
|18|18988|0|
|19|21244|0|
|20|23623|0|
|21|26133|0|
|22|28779|0|
|23|31557|0|
|24|34459|0|
|25|37500|0|
|26|40671|0|
|27|43973|0|
|28|47412|0|
|29|50982|0|
|30|54679|0|
|31|58525|0|
|32|62495|0|

Total 671,843 finite pairs. The eight MISS pairs are exactly (r,s)=(b,b+1) for b=9,...,16. All eight pass the literal degree-preserving integer radix constructor (including 24 independent conditional-count evaluations). Reproduction: compile with `g++ -O3 -std=c++17 rowlinear77.cpp -lgmpxx -lgmp -o rowlinear77`, run `./rowlinear77 b` for each b, and use `rowfinite77.construct(b,b+1,b)` on the eight printed misses. The symbolic short-arm theorem handles every s<=b for these core sizes. The exact height obstruction makes the cap sharp. All statements are author-level, not independently accepted proofs or new original resolutions.

## 5. All-order common factor and at most four exceptional roots

This additional structural reduction applies to arbitrary b, including outside (A). Put C=binom(N,b-1), P_mon=product_(i=1)^(b-1)(t+i). The rational identity and exact partial fractions give

    N! Omega_b/(L_R P_mon) = C B L_m(t) g(t),
    g(t)=alpha t+gamma+sum_(k=0)^(m-1) eta_k/(t+k),

with gamma and eta as in the interlacing proof; eta_0=w0>0, eta_k=w_k>0 for k>=b. In particular L_R P_mon is an exact common monic integer factor: L_m cancels the simple poles, and monic division of N! Omega_b in Z[t] leaves an integer polynomial of degree m+1. For 1<=k<min(b,s), the ratio of the two positive terms in eta_k is

    rho_k = [bs D/(n B)] binom(r,k+1)/(k binom(b,k+1)),
    D=binom(b+s,b).

Its successive ratio is k(r-k-1)/[(k+1)(b-k-1)], >=1 precisely when k(r-b+1)>=b-1. Thus the negative eta's form a single contiguous block (ignoring zero residues); the full nonzero sequence has at most two sign changes. If r=b, it has at most one.

Let z0 be the number of zero residues, p=m-z0, c<=2 the number of sign changes in the nonzero sequence. Every pair of consecutive nonzero poles with the same residue sign gives opposite infinite limits of g on the intervening interval, hence a real root there by continuity. There are p-1-c such disjoint intervals. Each zero residue also gives a root at its missing pole in L_m g; if an intervening root coincides with such a pole, multiplicities add. Thus at least m-1-c roots, with multiplicity, have shifts in [0,m-1], leaving at most 2+c<=4 exceptional roots. For r=b this is at most three; if also s<=b then reciprocity gives the additional root -b outside the pole intervals, reducing the exception degree to at most two. All these real shift factors are within the height cap.

This does not itself prove the exceptional roots lie in the cap disk (or that the residual factor is in the positive endpoint cone). The signed-pole reduction gives a concrete fixed-degree obstruction for a possible general proof. Do not treat numerical disk containment as a theorem. No new verified-original count.

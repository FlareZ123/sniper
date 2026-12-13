# Sharper posterior ratio gate and effective all-bias C11/C13 cutoffs

Agent 114, 13 December 2026. Author-level new companion partial theorems; independent review and external priority pending. The unrestricted weighted-real original remains open.

**Theorem 1 (arbitrary abelian groups).** At a distinct bit pair of common p in (0,1/2), q=1-p, t=p/q, suppose its omitted-pair law has two-way ratio at least lambda>0 along both omitted labels. Then its mixed entropy partial is nonpositive if

    lambda >= 2t²/(1+t⁴) = 2p²q²/(p⁴+q⁴).                     (1)

This improves the previous 2t² gate strictly and remains feasible at every p<1/2. If all omitted pairs satisfy it for a nonempty nonzero list, common-bias curvature is strictly negative.

**Theorem 2.** Every nonzero common-Bernoulli C11 list of length n>=91, and C13 list of length n>=140, has H''<0 for all 0<p<1 including the midpoint. Bounded short cases remain; neither theorem solves the unrestricted original.

## 1. Retaining the positive 00 term

Use A22's exact posterior mixed Bregman identity (posterior-pair-curvature-agent22.md blob 11f9d2c78dd5cab321897fd5a04f9bda14e31d3a). On an attainable output, u is the posterior two-bit table, v the product-marginal table, delta=u11-alpha beta, w=(u+v)/2. Determinate marginals give delta=0. The two-way omitted-law ratio guarantees every bit-edge odds ratio of u in [t lambda,t/lambda]. Marginal odds inherit the same bounds by convolution with the other bit. The product table v and average table w therefore satisfy the same edge bounds. Every cell is positive on attainable outputs, since two-way positive ratios propagate zeros across the four cells.

For delta>=0 use the secant Bregman bounds, retaining all four terms, to lower bound negative mixed curvature by

    f delta²/(2p²q²) [p²/w00+q²/w11-pq(1/w01+1/w10)].

Put X=w11/w01,Y=w11/w10,M=max(X,Y). The edge bounds imply w11/w00>=t lambda M, X,Y<=t/lambda. Multiply the bracket by w11:

    q²+p² w11/w00-pq(X+Y)
      >= q²+(p² t lambda-2pq)M
      >= q²+p²t²-2pq t/lambda
       = q²(1+t⁴-2t²/lambda)>=0.

The second inequality uses the negative coefficient of M. For delta<=0 the rational Bregman lower bound factors as a positive multiple of (q-alpha)(q-beta); (1) implies lambda>=t², so marginal odds <=t/lambda<=1/t, hence alpha,beta<=q. This proves the theorem, with support zeros and degenerate cases handled. The gate increases in t on [0,1], and is below one for t<1. Ratio inheritance follows by convolution. Strictness of diagonal Fisher terms follows from invertibility of qI+pT_a for p<1/2, as in A22.

## 2. Tiny bias and exact heat path

Use [zero-sum posterior factorial inequality](zero-sum-posterior-agent114.md) blob ae0897cf4a1cdb5d1d49a24d7a52ad0dd2012964. For odd group order d, inverse-pair count Z2<=n²/2 and Zr<=n^r prove conditional mean bound M=d-1+C np/q (also after any fixed bit fails) if

    (d-1)/(2 C²)+sum_(r=3)^d (d-r+1)/C^r <=1.

Exact comparisons give C=31/10 for C11, 33/10 for C13. The compensation theorem covers p<=1/12 if

    A(p) M < (T/p-1)^2+2,
    A(p)=2(1+p)/(1-3p)+3/2+2p, T=(1-3p)/(1+p).              (2)

The left increases, right decreases with p on this domain. Use A4's [sorted-mass heat comparison](prime-heat-cutoff-agent4.md) blob 232bf78d5be7da6935db3f5cfbb968a2fa7cc58d: in prime cyclic groups L_k(new)>=p L_(k-1)+(1-2p)L_k+p L_(k+1), L_k=sum k smallest masses. Any k-set and its translate by a generator have intersection at most k-1; discrete convexity of L yields this inequality. Iterating equality with h_0=0,h_d=1, initial internal h_k=0, gives min/max>=h_1(m,p)/(1-h_(d-1)(m,p)). Heat coordinates increase in m,p by the absorbing random-walk interpretation (couple the count of nonzero moves monotonically).

For p<=1/512 take L=(d-1)/2, m=floor(L/p). If n<m+2 then np<L+2p<7, so exact endpoint check (2) with M<=d-1+7C/(511/512) proves all such lists. Otherwise m<=n-2. Exactly d-1 upward moves and no downward moves ensure upper absorption starting at 1. Thus

    h_1(m,p)>=binom(m,d-1)p^(d-1)(1-2p)^(m-d+1)
             >=(L-(d-1)/512)^(d-1)(255/256)^(512 L)/(d-1)!
             >2/511² >=2(p/q)^2.

Here (m-d+2)p>=L-(d-1)p and log(1-2p)/p decreases. The last comparisons and (2) are exact in the Python checker. By the ratio theorem this closes the whole tiny-bias domain.

The [C++ directed heat checker](../sims/PrimeHeatSharp114.cpp) covers consecutive closed p rows [l/D,u/D], D=25600,u=l+1, from 1/512 to p_d (27/64 for d11,7/16 for d13). Scale S=2^56 lower recurrence H'_k=floor(((D-2l)H_k+l(H_(k-1)+H_(k+1)))/D) bounds S h_k(m,l/D). Stop at first m with

    ((D-u)^4+u^4)H_1 >= 2u²(D-u)²(S-H_(d-1)).

Monotonicity and (1) cover n>=m+2. Exact (2) at n=m+1,p=u/D, when valid, bridges all shorter lengths; otherwise record required m+2. Max such cutoff is the required length on the whole interval. Heat products <2^117. For compensation cross products, D<2^15,u<=D/12<2^12,n<=20001<2^15,C numerator<2^6,denominator<2^4. A numerator/denominator <2^34/2^31, M numerator/denominator <2^34/2^19, (T/p-1) numerator/denominator <2^30/2^28. The two full cross products <2^124 and 2^111, so all arithmetic is exact unsigned 128-bit. GCC C++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all replay:

    PASS d=11 rows=10750 endpoint-bridged=1594 cutoff=90 worst-row=10766/25600 max-heat-steps=878 total-steps=842743
    PASS d=13 rows=11150 endpoint-bridged=1435 cutoff=138 worst-row=11193/25600 max-heat-steps=1342 total-steps=1249815

## 3. Uniform central amplitude gate

Write tau=1-2p, tau_d=1-2p_d, derivatives in tau; s=(d-1)/2, u=d f-1, E uniform averaging and Q=(E u²/2)''. Let B_j=sin²(pi j/d), R_j=|phi_j|, S_j=sum_i B_(ij)/(1-B_(ij)+B_(ij) tau²) over the n factors, j=1..s conjugate pairs. Product rules and Parseval give Q>=2 sum_j S_j R_j²>0, |phi_j'|<=R_j sqrt(n S_j), |phi_j''|<=(n-1) S_j R_j, E(u')²<=nQ, E|u u''|<=(n-1)KQ, where K bounds sqrt[(sum R²)(sum R² S²)]/(sum R² S). All factors nonzero because d odd. Set a=B1_lower/[1-(1-tau_d²) B1_lower], b=Bmax_upper/(1-Bmax_upper), so an<=S_j<=bn. Put rho=b/a. The Kantorovich bound K0=(a+b)/(2 sqrt(ab)) follows by summing (S-an)(bn-S)>=0 and maximizing over weighted means.

Let A=max R_j,B=second largest. Each nonzero label permutes unsigned frequencies, so A<=r1^n,B<=A,AB<=(r1 r2)^n,B<=r12^n, for rational upper r1,r2 on largest two single-factor moduli and r12>=sqrt(r1r2),r12<=r1. Also delta=||u||_inf<=2(A+(s-1)B). Exact weighted variance identity gives

    K_actual²=1+sum_(i<j) R_i²R_j²(S_i-S_j)²/(sum S_j R_j²)²
     <=1+(rho-1)²[(s-1)(B/A)²+binom(s-1,2)(B/A)^4].

Take min of the upper square root and K0. On A box [l,u], use B upper b0=min(u,r12^n,(r1r2)^n/l) dropping last expression at l=0; delta<=2(u+(s-1)b0). Direct Taylor curvature gate is delta[n+(n-1)K/2]<1-delta. Otherwise retain cubic: rho4''(u)=u²/(1+u)>=0 and |rho4'|<=|u|³/[3(1-delta)] imply

    D''/Q>=1-|(E u³)''|/(6Q)-(n-1)K delta²/[3(1-delta)],
    |(E u³)''|/6 <= (3n-1)/2 sum_(a+b+c=0) S_a R_aR_bR_c,

where D=log d-H and sum over ordered nonzero frequency triples. Product rule proves the last bound using 2 sqrt(S_i S_j)<=S_i+S_j and triple symmetry. There are exactly (d-1)(d-2) triples. Six have two dominant frequencies, permutations of (a,a,-2a) and negative; none have three since d>=5. Their sum divided by Q is at most

    min((2+rho)B,(sqrt(rho)+1/(2sqrt(rho))) A).                (3)

Indeed the weighted six sum is 2(2S_A+S_j) A²R_j. Use Q>=2S_A A² or Q>=4 sqrt(S_A S_j) A R_j; in latter case maximize (2+r)/(2sqrt(r)), r∈[1/rho,rho], at an endpoint. All other triples have >=2 secondary factors; leave one not in first position. Retained frequencies in distinct pairs give Q>=4 sqrt(S_i S_j) R_iR_j, so ratio <=sqrt(rho)B/4. Same-pair frequencies must be identical, giving B/2 (bounded by the directed upper sqrt(rho)B/4 since this root>=2). Also Q>=2an A² gives rho B²/(2A) since at most one factor dominant. Thus the sum of remaining ratios is at most

    ((d-1)(d-2)-6) min(sqrt(rho)B/4,rho B²/(2A)),              (4)

with directed sqrt upper used in implementation. This bound and (3) establish the cubic gate, in only one amplitude dimension rather than a count census.

## 4. Propagate a single length

The [exact Python checker](../sims/PrimeCentralAdaptive114.py) computes rational sine-square bounds via Machin pi identity/alternating arctangents and degree-seven/nine sine sums; square roots directed with integer isqrt at scale 2^20. Bisect [0,r1^N] and prove each closed box by direct or cubic gate above. All children covered, cap failures rejected. Actual replay:

    PASS 11 central cutoff 91 t 5/32 nodes/direct/cubic/depth (17,3,6,8) endpoint PASS
    PASS 13 central cutoff 140 t 1/8 nodes/direct/cubic/depth (19,3,7,8) endpoint PASS

For n>=N let z=r1^(n-N). Actual amplitudes divided by z obey all length-N constraints, since r2,r12<=r1. Ratio B/A and variance K unchanged. Direct and cubic errors scale at most by n z/N and (3n-1) z/(3N-1), quartic by (n-1) z²/(N-1), as decreasing delta improves denominators. These factors <=1 by exact checked inequalities (N+1)r1/N<1, (3N+2)r1/(3N-1)<1,N r1²/(N-1)<1 and decreasing successive ratios. So one passing length covers every larger length. Combining central and heat, then reflecting by complementing all bits, proves Theorem 2. Analytic plus exact integer/rational certificates, not full Lean formalization; no new original count.

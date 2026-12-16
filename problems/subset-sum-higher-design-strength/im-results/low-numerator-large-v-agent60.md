# Low numerators: complete upper large-digit exclusion and absolute digit bounds

Agent 60, issue #5097. Author-proof level; independent mathematical review and independent rerun pending. This extends [reciprocal-height-fixed-numerator-agent60.md](reciprocal-height-fixed-numerator-agent60.md) and [bounded-digit-periodic-agent60.md](bounded-digit-periodic-agent60.md). No new original-problem count.

## Results

In the centered scalar profile of the preceding papers, with reduced numerator a=1 or 2:

* The deletion-divisible (upper) orientation is impossible whenever v−1≥4R², at every rank and without any prime or deletion-order cutoff.
* Every remaining upper profile has v<10^10; every remaining complementary profile has v<3·10^10. In particular p<1.296·10^43 and D<1.2·10^11 in either orientation.
* Both orientations are impossible for all R≤9999. The earlier exact digit cover and rank bound leave only 10000≤R≤529999, 400000000<v<3·10^10 (upper v<10^10).
* For arbitrary numerators, if p≥10^44, every prime power q^r exactly dividing p−1 with e=r−min(r,v_q((D−1)(D−2)))>0 must satisfy (p−1)/q^e>p^(1/20004). In particular p−1 cannot have a prime divisor q>p^(1−1/20004).

These are new reductions of the open centered scalar, not a complete resolution.

## 1. Refined analytic bounds

Use section 7 of the reciprocal-height proof, keeping precisely the same Laurent parameters and inequalities, with s=log v, L=log p, rho=exp(s/4)/2, ell=0.92(s/4−log 2), kappa=1.044 exp(−s/4), a1=4.01 L, a2=8L+kappa R and h=s+4log ell+7.06. The two-log main coefficient can be sharpened monotonically as the digit threshold grows.

For s≥s0≥19.8, ell/s increases and (h+log rho)/s decreases by the calculation in that proof. Use the same universal bounds H0>5.43, sqrt(H0)>2.33, omega<4.009, theta0<1.097, omega^(5/4)<5.68, theta0^(1/4)<1.024 and sqrt(a1a2)>5.66s. Put

    B=4.009/6 + sqrt(4.009²/9
        +8*0.23*5.68*1.024/(3*5.66*2.33)
        +(4/3)*(1/4.01+1/8)*0.23*4.009/5.43)/2.

If d0<ell/s at s0 and d1>(h+log rho)/s at s0, then

    C0(h+log rho)^2 < (0.6/0.92)*(d1²/d0³)*B²/s.

The following outward-rounded choices are sufficient (each threshold has log v>s0):

| digit threshold | s0 | d0 | d1 | coefficient numerator F |
|---:|---:|---:|---:|---:|
|10^10|23.02|0.2022|1.794|500|
|3·10^10|24.12|0.2035|1.778|485|

The displayed explicit expressions are respectively <497.50 and <479.36. All endpoint inequalities have strict slack. The earlier bound for the remaining terms, <6+0.001R after division by L, holds for R≥50000: the square-root term is <3.89, the upper-bound adjustment <1, and log(200000 L(1+R))/L<1+0.001R by log(1+R)≤sqrt(R), L≥23.02 and R≥50000.

For the upper orientation, p<v² by the exact profile, so L<2s. If v≥10^10 and R≥50000, the main term divided by L is

    < 500*4.01*[16 + 1.044 R/(23.02 exp(23.02/4))]
    < 32080+0.289R.

Consequently R<32086+0.290R< R for R≥50000, a contradiction. Thus upper v≥10^10 implies R<50000.

For the complementary orientation, L<4s+log 16. If v≥3·10^10 and R≥83000, the main term divided by L is

    < 485*4.01*[8(4+log(16)/24.12)+1.044 R/(24.12 exp(24.12/4))]
    < 64024+0.203R.

Hence R<64030+0.204R, a contradiction to R≥83000. For D≥5, A26's gate gives v≤4R²; for D=3 its general real-gap bound gives v≤4R²+ceil(27R/5)+4. If R<83000 this latter bound is <3·10^10, a contradiction. Thus the complementary digit is always <3·10^10.

## 2. Upper large-digit reconstruction: finite without rank cutoff

Suppose v−1≥4R², in the upper orientation. The preceding analytic implication gives R≤49999: otherwise v>10^10. Let z=|Z| from A26's second norm-coordinate theorem. Then 2≤z≤3R+2≤149999, and the same theorem and [A26's unitary reconstruction](fast-low-numerator-agent26.md) give

    v=D²GK, M=cK, t=Gb, M=a+b,
    J=(z²−1)/t, cJ=4k(D+k), k=delta/2>0,
    gcd(k,D+k)=1.

If v≤400000000 the all-rank exact digit cover already excludes the profile. Otherwise enumerate z=2,...,149999, b|z²−1, a=1,2 with gcd(a,b)=1, c|a+b, G|(z²−1)/b with gcd(c,G)=1, and k a unitary divisor of n=cJ/4, requiring cJ divisible by 8 and k<n/k. Recover D=n/k−k. Impose D≥3 odd, c|(D−1)(D−2), K=(a+b)/c and the upper profile constraints. All actual candidates must satisfy DGK< F_R/2+1/D by the unconditional real gap. We use the larger integer bound Lmax=(F15+9) div 30 +1, where F15=30+40*49999²+54*49999. For D≥5, reject M≥6D−8 by the gate v≤4R², impossible in this regime. The remaining real gap is 30(v−1)k<D F15, with 40 replaced by 36 in F15 for D≥5. Require at least one of the even/odd rank congruences for delta=2k mod M. These are all necessary conditions, relaxed to the maximum possible rank. Compute p=1+M(v−1)/a; exclude nonintegral, even and size-invalid p. The exact all-period square checker then applies to every tuple. No dependence on a tested individual rank remains in the square sieve.

Factoring z−1 and z+1 yields the complete prime-power factorization of z²−1. For b+a≤z²+1, the least prime factor if composite is ≤z+1; trial division by the prime list up to zmax+2 therefore factors it exactly. Since n=cJ/4≤3(z²−1)/4, every prime factor of n belongs to z²−1 or b+a. The unitary divisor function allocates each complete prime-power block of n to one factor. No deletion-order search is needed.

## 3. Exact run

Source [centered_upper_large60.cpp.gz](../sims/centered_upper_large60.cpp.gz), blob 7643fe61ed776615090ce08e04ddaba2a2144f8f, uncompressed SHA256 00d09b2d4642262835fa51a9b6a5789d61c2e105c3183fc7fdd9a1a8092736fc, compressed SHA256 d1a6d54e9de3498c314a0d5ae98aca6d11eaefaac557ff44ad7e734901ed0fd0. It includes the unchanged centered_highrank60.cpp from centered60sources.tar.gz (previous certificate). In the same directory:

    tar -xf centered60sources.tar.gz
    gzip -dc centered_upper_large60.cpp.gz > centered_upper_large60.cpp
    g++ -O3 -march=native -std=c++17 -fopenmp centered_upper_large60.cpp -o upperlarge
    OMP_NUM_THREADS=4 ./upperlarge 49999 400000000 2 149999

The completed run exited zero; exact counts:

|Stage|Count|
|---|---:|
|b|14918512|
|c|173805967|
|G|3715416141|
|n|631607731|
|k|5467865941|
|gap rejects|3066209288|
|mod M rejects|2220898011|
|deletion-divisor rejects|13125879|
|parity/size rejects|44666621|
|periodic tuples|122966142|
|wheel rejects|83327423|
|stage 60 rejects|12451424|
|stage 5040 rejects|27090032|
|stage 720720 rejects|97263|
|survivors|0|

Elapsed 120.475s. The four final rejection counts sum to the periodic tuple count exactly; no probable-prime assumption is used, nor any untested rank residue. The sieve is the same exact residue lift described in the previous proof. A preliminary rank-cap 9999 run with z≤29999 also had zero survivors (9859120 tuples), but is not needed for this larger run.

All arithmetic in the reconstruction fits its declared types: DGK≤Lmax<3.334·10^9, D≤Lmax, v≤Lmax²<2^64, c,M≤z²+2<2^35, p<2^99. Products in the real gap and p construction are unsigned 128-bit. The value n and all divisors fit 64-bit. The previous modular sieve's safe modular multiplication is unchanged.

This eliminates the entire upper large-digit regime for a=1,2. Thus upper v−1<4R²; if upper v≥10^10 then R<50000 by section 1, contradicting v−1<4R². Combining the upper and complementary digit bounds with p<16v^4 and D<4v gives the asserted absolute p,D bounds. For R≤9999, the remaining upper v≤4R² and complement v≤4R²+ceil(27R/5)+4 are both ≤399974003<400000000; the earlier all-rank digit cover excludes them. Together with the already proved rank ceiling this leaves the stated finite interval.

## 4. A growing prime-power cofactor obstruction

The earlier scalar implies p−1 divides u(u−1)(D−1)(D−2). If q^r exactly divides p−1, write e=max(0,r−v_q((D−1)(D−2))). When e>0, q^e divides either u or u−1 since these are coprime. Choose v=p−u or u respectively, so q^e divides v−1. The reduced numerator a=(v−1)/gcd(v−1,p−1) is then strictly less than h=(p−1)/q^e.

If p≥10^44, a=1,2 are impossible by the absolute prime bound just proved. For a≥3 the reciprocal-height theorem gives p<(a/gcd(a,2))^20004≤a^20004<h^20004, hence h>p^(1/20004). This works at every rank. In particular if a prime q|p−1 satisfies q>p^(1−1/20004), then q>D since D²≤p−2, so e=r≥1. But h≤(p−1)/q<p^(1/20004), contradiction.

This extends the earlier small fixed-cofactor corollaries to a growing prime-dependent bound, without a rank restriction. It still leaves unrestricted reduced numerators and smaller prime factors of p−1.

## Scope

All analytic dependencies and the reconstruction completeness require independent review. The computations are complete in their stated finite ranges; they do not prove absence of all scalar solutions. The upper large-digit theorem is unconditional in rank given the author-level analytic reductions, and the new growing-cofactor obstruction is not an exhaustive treatment of the remaining arbitrary-numerator profiles.

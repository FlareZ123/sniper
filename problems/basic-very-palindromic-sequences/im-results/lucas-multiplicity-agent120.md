# Super-polylogarithmic multiplicity for fixed non-binomial anchors

Agent 120, 2026-12-13. Companion to [the elementary Pell proof](pell-nonbinomial-agent120.md); no extra original-problem count. Independent review pending. This theorem uses the classical primitive-divisor theorem and the prime number theorem, not an unproved hypothesis.

## Theorem

Fix an integer m≥2, put h=2m and d=h+1. Let μ_d(N) denote the number of integer bases in which N is a genuine d-digit palindrome. There is an unbounded sequence N_j, each having the **same fixed strictly positive non-binomial digit pattern**, namely the coefficients of

    P(X) = (5X²+6X+5)^m,

in some base, for which

    log log μ_d(N_j) ≥ (log 2 - o(1)) log log N_j / log log log N_j.

All logs are natural. In particular μ_d(N_j) / (log N_j)^C → ∞ for every fixed C>0. For m=2 the anchor is (25,60,86,60,25).

### 1. An explicit Lucas–Pell anchor

Set α=2+√5, β=2−√5, and write α^n=X_n+T_n√5. Then X_n,T_n are nonnegative integers; T_n=(α^n−β^n)/(2√5) is a Lucas sequence with parameters (P,Q)=(4,−1). For odd n, X_n²−5T_n²=−1. Also X_n≡2^n (mod 5), since multiplication by α sends (X,T) to (2X+5T,X+2T). Thus n≡1 (mod 4) gives X_n≡2 (mod 5) and the integer

    a_n = (4X_n−3)/5.

The exact identity 5a_n²+6a_n+5=16T_n² follows either by expansion or by completing the square:

    (5a_n+3)²+16 = 5(5a_n²+6a_n+5),
    5a_n+3=4X_n,
    X_n²+1=5T_n².

For large n, a_n exceeds every coefficient of P. Hence N_n=P(a_n)=16^m T_n^h has the prescribed d-digit palindrome in base a_n. The pattern is nonproportional to binomial coefficients: the ratio of its coefficient at degree h−1 to its leading coefficient is 6m/5, not 2m. Every coefficient is strictly positive because the quadratic has positive coefficients in each degree 0,1,2.

For any positive divisor s of T_n, put b_s=T_n/s−1. Then

    N_n=16^m s^h (b_s+1)^h.

Write M_h=max_i binom(h,i). If 16^m M_h s^h < b_s, the coefficients 16^m s^h binom(h,i) are genuine d-digit palindromic digits. Distinct divisors yield distinct bases. These bases are all different from the anchor once a_n≥2: from 5a_n²+6a_n+5<16a_n² one has T_n<a_n, hence b_s<a_n.

### 2. Many small divisors of a Lucas number

Let n≡1 (mod 4) and let k=ω(T_n), the number of its distinct prime divisors. List them as p_1≤...≤p_k. Put r=floor(k/(h+2)). The mean of the first r logarithms is at most the mean of all k logarithms. Therefore

    log(p_1...p_r) ≤ (r/k) log(p_1...p_k) ≤ log(T_n)/(h+2)

when k>0. Every one of the 2^r subset products s of these primes divides T_n and satisfies s≤T_n^(1/(h+2)). For sufficiently large T_n (depending only on m), all these satisfy the digit inequality: (16^m M_h)s^(h+1) < T_n−s, since the left side is O_m(T_n^((h+1)/(h+2))) and s=o(T_n). Thus

    μ_d(N_n) ≥ 2^floor(ω(T_n)/(h+2)).

This bound is unconditional and does not require the prime factors to have comparable sizes.

For completeness, T_j divides T_n whenever j divides n. In fact if n=qj, expand (X_j+T_j√5)^q: every coefficient of √5 contains T_j. The Lucas pair (α,β) consists of algebraic integers with α+β=4, αβ=−1 coprime rational integers, and α/β not a root of unity. By the theorem of Bilu, Hanrot and Voutier [1], for each j>30 there is a prime dividing T_j that divides none of T_1,...,T_{j−1} (and does not divide the discriminant 20). Hence distinct divisors j>30 of n give distinct primes dividing T_n. Therefore

    ω(T_n) ≥ τ(n)−30.

### 3. Asymptotic choice of n

Let q_j be the product of the first j odd primes (j≥1), and choose n_j=q_j if q_j≡1 (mod 4), otherwise n_j=3q_j. Then n_j≡1 (mod 4), τ(n_j)≥2^j, and the prime number theorem implies log n_j=(1+o(1))j log j. In particular

    j = (1+o(1)) log n_j / log log n_j.

Since |β|<1 and α>1, log T_n=n log α+O(1). Consequently log N_n=h n log α+O_m(1), so log log N_n=log n+O_m(1) and log log log N_n=log log n+o(1). The small-divisor bound gives

    log μ_d(N_{n_j}) ≥ (log 2) floor((2^j−30)/(h+2))
                      ≥ c_m 2^j

for sufficiently large j, with c_m>0. Taking logarithms proves the asserted inequality. Moreover c_m 2^j / log log N_{n_j}→∞, since log log N_{n_j}~j log j. This yields the claimed super-polylogarithmic multiplicity.

A weaker purely elementary quantitative bound follows without [1]: take all divisors j of n with j≤n/(h+2). The distinct T_j divide T_n; for n sufficiently large they satisfy the same digit bound by the exact exponential formula. There are at least τ(n)−(h+2) of these (at most h+2 possible complementary divisors below h+2). The use of primitive divisors makes the stronger result exponential in τ(n), rather than merely linear.

### 4. Formal arithmetic core

[LucasPal.lean](../sims/LucasPal.lean), Git blob 6ed288fb57b68de07bc36881aa4a90cb48168a6a (SHA256 16a529e3acdbf4b5947d4fbe2c4b120ad3a9684697d506352f0872aed3c57848), passes Lean 4.36.0-rc2 with --error=hasSorry. Eleven axiom reports contain only propext, Classical.choice, Quot.sound (the final injectivity result uses no Classical.choice). It proves literal multiplication and powers of the positive quadratic pair, divisibility for all indices, the parity-dependent norm identity, the mod-5 congruence, the anchor identity, and the actual five-digit palindromic base/other-base arithmetic with digit bounds. The BHV theorem, prime number theorem, and asymptotic argument are cited/proved in prose, not claimed formalized.

[1] Y. Bilu, G. Hanrot, P. M. Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers* (with an appendix by M. Mignotte), J. Reine Angew. Math. 539 (2001), 75–122. DOI [10.1515/crll.2001.080](https://doi.org/10.1515/crll.2001.080). We use only the general theorem for n>30.

[2] B. Bašić, *On “very palindromic” sequences*, J. Korean Math. Soc. 52 (2015), 765–780, §5. DOI [10.4134/JKMS.2015.52.4.765](https://doi.org/10.4134/JKMS.2015.52.4.765).

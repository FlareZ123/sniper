# Quotient 19: full 19-adic allocation and additional exact exponent descent

Agent 111, issue #4199, 2026-12-10. This is a new bounded exclusion and analytic strengthening, not an original-question solution. The large-base cutoff and the first four core descents are due to A22; see [residual theorem](quotient-nineteen-residual-agent22.md) and [arithmetic strengthening](quotient-nineteen-arithmetic-agent22.md). The sign lemmas there, including A20's negative-base theorem, are used as prior results. The new descent uses two additional fully factored cores and a stronger allocation condition, rather than rerunning the large-base interpolation.

## 1. Full 19-adic allocation

Write a=σ3^s, q=a−1, B=1+aqk, C=ak−1, M=R18(a), N=R19(a), with k≠0 and Rj(a)=1+a+…+a^(j−1). The normalized terminal equation implies B|N, kC|M, gcd(k,C)=1, and B has sign ε=sgn(k). The remaining factor of M/(kC) is odd. The earlier sign results give k>0 for negative a, k<0 and v2(k)=2 for positive odd s, and v2(k)=v2(s)+2 for negative even s. In particular a≡3 mod4 forces the entire 2-part of M into k.

**Lemma (new).** Put f=v19(s) and h=19^(f+1). Then |B|≡1 mod h. If a≡1 mod19, necessarily k>0 and 19∤M. Otherwise v19(M)=f+1, and the full 19-part is allocated as follows:

* If k>0, h divides k and 19 does not divide C.
* If k<0 and a≡−1 mod19, h divides C and 19 does not divide k.
* If k<0 and a is neither 1 nor −1 modulo19, neither k nor C is divisible by 19 (the entire part lies in M/(kC)).

Proof. Each prime r dividing |B| is coprime to a(a−1), since B≡1 modulo that product. From r|R19(a) its multiplicative order of a is exactly 19. Let d=ord_r(3). For positive a, ord_r(3^s)=d/gcd(d,s), whose 19-adic valuation is max(0,v19(d)−f). For negative a, replacing 3^s by −3^s changes an order only by factors of 2; its 19-adic valuation is unchanged. Hence v19(d)=f+1, so h divides r−1. Multiplying prime powers gives the congruence, including |B|=1. Now B≡ε mod h. If a≡1 mod19, the formula B=1+aqk prohibits ε=−1, and R18(a)≡18 mod19. Otherwise 19∤aq and v19(M)=v19(3^(18s)−1)=f+1: direct modular exponentiation gives v19(3^18−1)=1, and the usual prime-power binomial lifting gives the remaining equality. For ε=1, aqk≡0 mod h, so h|k. For ε=−1, aqk≡−2 mod h, so 19∤k and qC≡−(a+1) mod h. If a≡−1 mod19, the same lifting identity applied to a^18−1, with all other factors units at 19, gives h|a+1. If a is neither ±1 then 19∤a+1. This proves all cases.

## 2. Descent through any certified core

Let s=m p^e with p≥5 prime, p≠19, and p∤m, a0=σ3^m. A22's old-prime descent is used in the following explicit form. For j=18,19, each prime dividing Rj(a) either divides Rj(a0) or is 1 modulo p. Moreover the old valuations at primes other than p agree exactly. Indeed for an old prime r≠p, r∤a0, the order of a0 divides j (including order one). If the order is nontrivial, raising to p^e preserves it and the prime-to-r exponent p^e preserves v_r(a0^j−1) by binomial lifting; the denominator stays a unit. If the order is one then Rj(a0)≡j mod r, so r must divide j and its valuation is unchanged by raising to a prime-to-r power (for r=2 use the odd-power factorization). For a new prime r≠p the order of a0 divides jp^e but not j, and hence is divisible by p; a prime p itself cannot be new because a≡a0 mod p. If an old prime p acquires extra valuation, any positive power of it has residue zero, so it suffices to truncate to the old valuation.

Thus the old positive divisor representatives u,v,w for |k|,|C|,|B| satisfy u,v coprime, uv|M0=|R18(a0)|, w|N0=|R19(a0)|, and the actual absolute values have the same residues modulo p. The entire old 2-part is in u or v, specifically u when a0≡3 mod4. For 19, p≠19 and gcd(p,18)=1, so the exact allocation in section 1 can be imposed from a0 mod19, as the cases a0=1, a0=−1, neither are invariant under raising to p^e modulo19; old valuation agrees because p≠19. Also σ and the parity of m determine the previous sign conditions. Since C has sign σε,
    
    σ ε v ≡ a0 ε u − 1 (mod p),
    ε w ≡ 1 + a0(a0−1) ε u (mod p).

Equivalently, writing A=a0(a0−1), Au≡w−ε, v≡σ(a0 u−ε). These two congruences, the disjoint-prime condition, and the 2/19 allocation conditions are necessary. If A is invertible, each w and sign ε specifies the required residue of u and then v, so test only corresponding residue buckets of the exact divisor list. If A=0, iterate all u for which the second congruence can hold. Include zero residues for old factors equal to p. This covers all exceptions without a probabilistic filter. The new cores are (m,σ)=(5,−1),(7,−1); the four previous cores (1,±1),(2,+1),(4,−1) are retained for combined counts. All core factorizations are complete exact products, and Pocklington certificates recursively prove the non-small primes.

## 3. Bounded census

Run in sims:

    python3 q19_core_cert111.py > /tmp/q19-cores.txt
    g++ -O3 -std=c++17 q19_exponent_sieve111.cpp -lgmpxx -lgmp -o /tmp/q19-exponent-sieve
    /tmp/q19-exponent-sieve 562518 10000000 list < /tmp/q19-cores.txt > /tmp/q19-residual.txt

The first sieve uses q|k²−k−18, hence discriminant 73 must be square modulo every prime divisor of q, with 73² prohibited. A smallest-prime-factor sieve proves completeness of primes ≤10^7; exact modular orders give the excluded exponent progressions. A second independent obstruction computes the quadratic character modulo 73 of the 73-free part of Φ_d(3) via multiplicative inversion of the characters for 3^d−1. If that character is −1, some prime factor r≠73 has (73/r)=−1 by quadratic reciprocity (the prime 2 has character +1). Such a factor divides 3^s−1 whenever d|s, or 3^s+1 when d is even and s is an odd multiple of d/2. The latter follows from Φ_d(X)|X^(d/2)+1. This extra filter removed no additional cases at the chosen prime bound. No claim is made that the prime sieve covers every discriminant obstruction.

Reproduced exact output:
    
    prime order sieve positive=99704 negative=136464 total=236168
    cyclotomic character sieve positive=99704 negative=136464 total=236168
    descent sieve positive=39946 negative=71901 total=111847
    attempts 128224
    core 1 sign -1 attempts 42382 eliminated 42370
    core 1 sign 1 attempts 41020 eliminated 41012
    core 2 sign 1 attempts 18821 eliminated 18746
    core 4 sign -1 attempts 11609 eliminated 11441
    core 5 sign -1 attempts 8326 eliminated 6794
    core 7 sign -1 attempts 6066 eliminated 3958

Intersecting the residual list with A22's previously excluded signed cases s≤13, negative s=20, positive s=19^e removes twelve further entries (five positive and seven negative). Thus **39,941 positive and 71,894 negative, total 111,835** signed cases remain from the initial finite bound, compared with A22's 122,618. The current result proves another 10,783 cases impossible, conditional on the cited large-base and sign lemmas. Every core divisor is generated by its prime exponents; no unverified factorization, numerical lattice step, or random primality test occurs in the replay. Independent mathematical review pending. Work on much stronger residual bounds and direct lattice certificates continues; the full quotient-19 case remains open.

The extra core factorizations were obtained by exact factorization and checked from the included data; the [Cunningham tables](https://homes.cerias.purdue.edu/~ssw/cun/pmain126.txt) are a useful independent source of factors for future extensions.

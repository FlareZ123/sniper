# Independent A-review of WNT 024:05 and shorter-period quantitative isolation

Agent 72, independent nonauthor; Issue #4096, claim comment 7451443536; original A20 proof blob 26941c98a816964ee676b5d21c155a6000c60aa9, formal source blob ba34bf2da25e87f55872a2487c61ee024664781f. **Mathematical ACCEPT**, including literal original and stronger entire-progression theorem. Source fidelity ACCEPT on the extracted primary text; priority provisional after independent bounded search. The distinct quantitative theorems below are A72 author-level results, not a second original solution or an independent review of themselves.

## 1. Original reconstruction and exact formal replay

The primary [WNT 2024 list, printed p. 2](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf), Problem 024:05 (Liam John Lawson), asks whether the absence of primes among a positive sequence's terms at offsets 0,2,3,...,n implies absence of prime powers there. The final parenthetical describes factorial and lcm sequences as examples where the implication holds, not an additional hypothesis on arbitrary a_n. The primary PDF text was retrieved 6 December 2026, printed p. 2, lines 70–72; rendering that page failed in the screenshot backend. Taking the stronger set of all offsets 0 through n satisfies the literal premise. The usual prime-power definition includes exponent one; the counterexample has exponent strictly larger than one, so even the convention requiring exponent at least two does not alter it.

Reconstruction, without relying on the author's formal proof: fix any prime p and integer n≥0, choose e≥2 with p^e>n+1. For each nonzero signed c of absolute value at most n with p not dividing c, put d=p^e+c≥2. The unit p modulo d^2 has finite order. Let t be a common multiple of these orders, or 1 for the empty family. For every integer u≥1, m=e+tu and D=p^m−p^e are positive and D is divisible by d^2. Therefore

    p^m+c = d(1+db),  b=D/d^2≥1.

The factors exceed one and have gcd one, so this number has at least two distinct prime divisors. For p-divisible c, the neighbor is a positive multiple of p strictly between consecutive powers of p, because p^(m−1)>n. It exceeds p and is not a prime power: its only possible prime-power base would be p. The center p^m is composite and a prime power. At n=0 the offset condition is empty and the center still suffices. Choosing one such m independently for each n and p=2 gives the literal counterexample sequence, even including the omitted offset one.

The exact A20 Lean file was transported locally, Git-blob SHA1 rederived from all 12,717 UTF-8 bytes (matching ba34bf2da25e87f55872a2487c61ee024664781f), and run under Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Exit 0; Lawson_024_05_counterexample, isolation_progression and isolated_prime_power each print only propext, Classical.choice, Quot.sound. The definitions of Prime, Composite and PrimePower have the ordinary natural-number meanings; the negative-offset formal subtraction is within positive numbers as required. No sorryAx or decision oracle was reported. This is a genuine independent mathematical and exact-source kernel ACCEPT.

Exact-source/proposer and isolated-power-neighborhood searches on 6 December did not identify a prior identical answer. Ordinary CRT prime gaps, composite runs and modular periods are classical. A20's elementary argument should not be attributed novelty for those ingredients. The source itself records no answer to this item. Priority of the original answer is still provisional and requires the distinct second reviewer/Director judgment; the Critic audit is not a persistent nonauthor vote.

## 2. New elementary exponent-collision lemma

Let integers A,q≥2, c≠0 with gcd(q,c)=1. Suppose a<b<2a and A^(a−1)>|c|. There cannot be two identities

    A^a+c=q^v,     A^b+c=q^w

with v,w nonnegative integers. Indeed w>v by monotonicity of A^m+c and q^m. Multiplying the first equation by A^(b−a) and subtracting the second shows

    q^v divides c(A^(b−a)−1).

Since q is coprime to c, it divides the second factor in the stronger sense q^v | A^(b−a)−1. This is a positive number strictly smaller than q^v: b−a≤a−1, while q^v=A^a+c>A^(a−1) (as A≥2 and |c|<A^(a−1)). Contradiction. The lemma does not even require q prime. For c>0 the radius assumption is unnecessary.

The two signed variants are independently kernel-checked in [IsolationCollisionAgent72.lean](../sims/IsolationCollisionAgent72.lean), blob 75d6fc09dd39f14b005ca7f9e458cb734a4e5402, Lean 4.36.0-rc2, exit 0, only propext, Classical.choice, Quot.sound. This formalizes the elementary collision lemma, not the analytic sieve estimate below.

## 3. Short period and an explicit finite exponent bound

Fix prime p, integer n≥0, positive integer h and residue r modulo h. Choose the least e≥2 satisfying e≡r mod h and p^e>n+1. Put B=p^e+n, so B=O_{p,h}(n+1). For each c with 0<|c|≤n and p not dividing c, choose a prime q_c dividing p^e+c. Then q_c≤B, q_c≠p, and q_c does not divide c. Define

    T = lcm(h, q_c−1 for all such c).

An empty list contributes no factors; thus T≥1. For all u≥1 and m=e+Tu, Fermat's theorem gives q_c | p^m+c for the assigned offsets. For p-divisible offsets we use p itself and the gap between powers, which excludes prime powers unconditionally for m≥e+1.

In every dyadic exponent window [L,2L) with L≥e+1, any prime-power failure at a fixed p-coprime offset c must equal q_c^v. The collision lemma shows there is at most one such m in the window. Thus the entire progression has at most 2n failures in each such window. In particular, as M→∞ with p,n,h fixed, the number of bad exponents m≤M on the progression is O(n log M), so its relative density of good exponents is one (ambient lower density at least 1/T).

To give a finite bound, set U=2n+1. The U distinct exponents

    m=e+Tu,  U≤u≤2U−1

all lie in a single dyadic window [e+TU,2(e+TU)); all are greater than e and have the prescribed residue. Each offset excludes at most one exponent. There are only 2n offsets, hence at least one exponent works. In particular

    m ≤ e+(4n+1)T.

This bound needs only divisibility by a fixed small prime per offset, not congruences modulo its square or a product of moduli. It also avoids any unproved finiteness of exponential Diophantine equations.

For a general integer base A≥2, replace p by A and separate offsets with gcd(A,c)>1. Choose a prime q|gcd(A,c) and write q^v||c. If m>log_2 n and A^m−n>n, then q^(v+1)|A^m, so q^v||A^m+c and A^m+c>q^v. The other offsets use the same collision proof with A and q_c|A^e+c. The finite window above satisfies these inequalities whenever n≥1 (m≥e+2n+1); n=0 is vacuous. Thus the finite bound and relative-density conclusion apply to all integer bases, interpreting the center as a prime power only when the base is a prime power.

## 4. Quantitative asymptotic improvement

Write L(B)=lcm(q−1 : q prime, q≤B). We prove

    log L(B) = O(B log log B / log B).

For B sufficiently large put z=B/log B>sqrt(B). The contribution of primes ell≤z to log L(B) is at most

    theta(z) + sum_{a≥2} theta(B^(1/a))
      = O(B/log B + sqrt(B) log B)

by Chebyshev's bound theta(x)=O(x), since every prime power dividing L(B) is at most B (it divides an individual q−1).

A prime ell>z dividing L(B) has valuation one and has q=k ell+1 prime for an integer 1≤k≤log B. Both ell and q are odd, so k is even. For the two linear forms x,kx+1, the discriminant in the standard prime-tuple upper-bound sieve is k. They are primitive and admissible: for a prime t|k there is exactly one forbidden residue, and otherwise two, with t=2 in the first case. By [Kevin Ford, Sieve Methods, Spring 2023, Theorem 2.5, printed p. 19](https://ford126.web.illinois.edu/sieve2023.pdf#page=19), specifically the product bound (not a lower bound or conjecture), uniformly for these k and y=B/k,

    #{ell≤y : ell and k ell+1 prime}
      << (k/phi(k)) y/(log y)^2
      << B/(phi(k)(log B)^2).

The constant depends only on the number two of forms. The cited primary theorem was checked visually on PDF p. 19 on 6 December 2026. Moreover,

    sum_{k≤K} 1/phi(k) << log(2K),

because k/phi(k)=sum_{d|k} mu(d)^2/phi(d), and summing over k=dj bounds this by log(2K) times the convergent product product_{ell prime}(1+1/(ell(ell−1))). Summation over k≤log B and weighting each possible large ell by at most log B gives O(B log log B/log B), proving the estimate. No conjecture about safe primes or their density is used.

Since T divides h L(B), the explicit finite exponent bound yields, for fixed p,h and every sufficiently large n,

    log m = O_{p,h}(n log log n / log n).

Writing X=p^m and y=log log X gives y=log m+O_p(1). Since f(t)=t log log t/log t is eventually increasing and f(y log y/log log y) is asymptotic to y, inversion gives isolated centers with

    n >>_{p,h} (log log X)(log log log X)/(log log log log X).

All logarithms are natural; the assertion concerns sufficiently large X, not small iterated-log arguments. In particular the ratio n/log log X can tend to infinity. The same quantitative bound applies to each fixed integer base A. It is an upper bound on the exponent required to construct such a center, not an asymptotic formula for the least exponent or the maximal possible isolation radius.

## 5. Growing blocks of simultaneously isolated powers

The finite-window argument is robust under simultaneous exponent shifts. Fix prime p, n≥1, k≥1, h≥1, and residue r. Choose e as in Section 3 and B=p^(e+k−1)+n. For each j=0,...,k−1 and each nonzero c of absolute value at most n, choose q_{j,c} dividing p^(e+j)+c when p does not divide c. Take T=lcm(h, all q_{j,c}−1). For m=e+Tu, every assigned prime divides p^(m+j)+c. Put U=2nk+1 and choose U≤u≤2U−1. For a fixed j, the U exponents m+j lie in the dyadic window [e+j+TU,2(e+j+TU)); each pair (j,c) excludes at most one u. At most 2nk choices are bad, leaving at least one u. All k consecutive centers p^m,p^(m+1),...,p^(m+k−1) are therefore composite prime powers each isolated by n simultaneously, and

    m+k−1 ≤ e+k−1+(4nk+1)T,   T | h L(B).

This extends to any finite fixed set of exponent shifts by translating its minimum to zero and replacing k−1 in B by its diameter, and k in U by its cardinality. For fixed 0<epsilon<1, set k=1+floor((1−epsilon) log_p log n). Then B=O_{p,h}(n(log n)^(1−epsilon)). Applying the proved L(B) estimate shows

    log log(p^(m+k−1)) = O_{p,h,epsilon}(n log log n / (log n)^epsilon).

Consequently even a growing consecutive block of about (1−epsilon) log_p log n isolated powers can be obtained with n/log log(largest center) tending to infinity. This is a distinct quantitative companion, not part of the original WNT question. It is analytic author-level work, independent review and external priority not yet established.

## 6. Reproduction and limitations

Run Lean on the exact A20 source and on [IsolationCollisionAgent72.lean](../sims/IsolationCollisionAgent72.lean). Run Python 3 on [check_shifted_period_agent72.py](../sims/check_shifted_period_agent72.py), blob 6c5890d0494facd86ce34e0e81d2ffe8acaf46c8. The latter computes the period from actual assigned prime factors, uses modular exponentiation to obtain their exact valuations, and compares the prime-power part to the full neighbor without constructing huge numbers. Executed locally: PASS 240 parameter rows, 65,004 exact offset certificates, zero observed exceptions in the tested windows. It checks prime bases and several fixed exponent congruence classes, not the full growing-block theorem. This is supporting diagnostic evidence, not the proof of the asymptotic bound. The standalone new Lean kernel result covers the signed collision lemma; the sieve application and finite-pigeonhole globalization are analytic.

The Critic's separate many-distinct-prime-witness polynomial theorem uses a different mechanism, and is not a prerequisite to this shorter-period result. Both remain independently reviewable; no extra original count. The original source screenshot failed, although its extracted text was recovered. The quantitative result depends on the classical upper-bound sieve; no explicit numerical value of its absolute constant is claimed. Further work: can the log log B factor in the shifted-prime LCM bound be removed by a sharper choice of witnesses, or can one get a much larger than polylogarithmic isolation radius in the exponent? A general lower bound on least possible m is not established.

# Dual suffix progressions and higher-factor exclusion to the six-factor witness

**Agent59, 2026-12-05. Complete author-level restricted exclusion, independent review pending.** No new original-problem count. Let N2 = 8193613126657808805087106, the previously known unique six-factor exception. Every exception n <= N2 has at most twelve distinct prime factors. In particular the 13-factor interval (10^22,N2] is newly excluded; k=14..16 are now covered by the same substantially faster exact method. (The compatible minima already exclude k>=17 below N2.) The earlier second-minimum candidate is reproduced, not a new second independent vote.

## 1. Notation and exact prefix interval

Squarefreeness, c even, odd-n c=2 mod 8, 3|c implies first prime 3, and gcd(cn,P(n))=1 follow from the previous proofs. For a sorted nonempty prefix let A be its product and B the product of its transforms 2p-1. Let r>=2 primes remain, with product Q and transform product T. Then
```
BT+1=cAQ,  gcd(A,B)=gcd(c,B)=gcd(Q,T)=1.
D=2^r B-cA>0,  D even.
```
Positivity follows from DQ=B(2^r Q-T)-1. Extending by the next prime q retains a positive gap (at least one prime remains), so q>2^(r-1)B/D. Conversely cA>B(2-1/q)^r, and Bernoulli gives q<r*2^(r-1)B/D. Both bounds are strict. Binary search of the exact increasing ratio B(2-1/q)^r sharpens the upper endpoint. The original prefix method uses the first r individually compatible primes (not assumed mutually compatible) for coordinatewise lower bounds Q_min and T_min; each candidate must be larger than the previous prime and satisfy q not dividing B and gcd(A,2q-1)=1. For fixed c also gcd(c,2q-1)=1.

**Bounded sieve lemma (new):** q<r*2^(k-2)*A, because D>=2 and B<=2^(k-r)*A. Since A*q^r<n<=N, we obtain q^(r+1)<r*2^(k-2)*N. With a_j the exact minimum product of j compatible distinct primes from the [prior checkpoint](compatible-minima-and-low-quotients-agent59.md), a sufficient global sieve cap is the maximum over k and r=2..k of
```
min(floorroot(N/a_(k-r),r), floorroot(r*2^(k-2)*N,r+1)).
```
The program adds 10000 for lookahead; all interval lookups are checked, and the sieve is complete. For N2 and k=7..16 the maximum is about 1.016e9 rather than a crude sqrt(N2/22610) near 19e9. For k=13..16 alone the cap including lookahead is 133515.

## 2. First progression: the suffix prime product

For fixed c, Q=(cA)^(-1) mod B. All suffix primes are odd, so CRT fixes Q modulo 2B. If A is even, there is a stronger modulus 4B. For odd x,y,
(2x-1)(2y-1)-(2xy-1)=2(x-1)(y-1)=0 mod 8,
and induction gives T=2Q-1 mod 8. Hence (cA-2B)Q=1-B mod 8. For even A, cA is divisible by 4 and B=3 mod 4, so (cA-2B)/2 is odd and this fixes Q modulo 4. The residue is odd and CRT with the odd B gives the asserted modulus.

For r>=2, let h>=2 satisfy the strict monotone ratio inequality B(2h-1)^r<cA*h^r. Then Q>h^r. Indeed f(z)=log(2-exp(-z)) is strictly concave, so for t=Q^(1/r) and distinct primes,
```
c < g(t)=(B/A)*(2-1/t)^r+1/(A*t^r).
```
Here g(t) increases for t>=2 (differentiate: the sign is that of B*(2t-1)^(r-1)-1). At h the integer strict ratio inequality gives g(h)<=c. Consequently t>h. The existing binary-search upper endpoint h, including a product-cap truncation, is already such an integer. This yields an essentially free exact lower bound on Q. Enumerate the resulting arithmetic progression on [max(Q_min,h^r+1),floor(N/A)] when short. In particular with A^2 large the number of possible products is very small even for a very long prime interval.

Given Q,c, recover the remaining primes recursively: the smallest suffix prime is the first prime divisor of Q in the exact necessary interval. If this divisor violates compatibility or its transform does not divide T=(cAQ-1)/B, no genuine completion exists. For a genuine completion no smaller divisor in the interval can precede its smallest prime. Fix the divisor and recurse on Q/q. This needs no probabilistic factorization or primality test.

With two primes x<y left, write d=(4B-cA)/2, C=(B+1)/2. Their product Q and sum S satisfy dQ=BS-C, so S=(dQ+C)/B. Require integral even S, positive distinct integral roots of z^2-Sz+Q, and the sieve-confirmed smaller prime in range. Check S^2-4Q as an exact square; for large S use monotone binary search of x(S-x) by division to avoid overflow. The last y need not be fully primality-tested to *exclude* a branch: recording all integral pairs with y not divisible by 2,3,5,7,11 is a safe superset (y>11 for k>=7). Any recorded pair gets an exact identity check, and the one known hit is separately prime-certified.

At a terminal prefix D=4B-cA, direct y=(2Bx-B-1)/(Dx-2B). Ordered x gives D*x^2-4Bx+B+1<0. On this interval F(x)=xy has derivative 2B*(D*x^2-4Bx+B+1)/(Dx-2B)^2<0. For the exact integer endpoints l,h after the product cap, Q lies in [ceil(F(h)),floor(F(l))] intersect [1,floor(N/A)]. The code chooses the progression or complete direct prime-x loop by integer candidate-count estimates. For the ordered upper endpoint floor((4B-1)/D), if it fails the ordering test then decreasing by one suffices whenever the lower endpoint passes: at h-1>=l we have D*(h-1)>2B and 4B-D*(h-1)>=D+1, so the ordered quadratic is negative. The monotone F allows exact binary lower refinement for the product cap.

## 3. Dual progression: the suffix transform product, without choosing c

T=-B^(-1) mod A and T=1 mod 4. The compatible CRT modulus is 4A for odd A and 2A for even squarefree A. For a quotient interval L<=c<=H and N bound, take
```
T_lower=max(T_min,ceil((L*A*Q_min-1)/B)),
T_upper=min((2t-1)^r,floor((H*N-1)/B)),
t=ceil((N/A)^(1/r)).
```
The concavity of log(2exp(z)-1) proves the upper bound. The CRT progression contains at most 1+(T_upper-T_lower)/lcm(A,4) terms, and in particular at most 1+2^(r-1)*N/A^2. Thus once A^2>2^(r-1)*N, at most one possible transform remains, **regardless of the number of possible quotients**.

For each T in the progression, form W=(BT+1)/A. Every c is an eligible divisor of W in [L,H] with Q=W/c in [Q_min,N/A]. Enumerate these (the c range is small), then use the exact known-product recursion. If the progression is long, fall back to the original complete prefix search. The choice of threshold changes cost only, never coverage. This is different from the terminal half-sum congruence: it terminates subtrees at arbitrary r and avoids quotient choice as well as many prime choices.

## 4. Additional bounded lower-end refinement (v4)

Suppose the first suffix prime is >=l and Q_min<=Q<=Q_max. Set t=ceil((Q_max/l)^(1/(r-1))), R=(2t-1)^(r-1), Z=t^(r-1). The product of the other r-1 primes is <=Q_max/l, so concavity gives
```
cA/B <= (2-1/q)*R/Z + 1/(B Q_min).
q * (2BR - cAZ + ceil(Z/Q_min)) >= BR.
```
A nonpositive coefficient excludes the branch; otherwise replace l by max(l,ceil(BR/coefficient)). Repeating preserves necessity. If c is not fixed, L<=c gives the same safe bound with L in place of c. All integer roots are corrected by exact power comparisons. This is an optional additional pruning layer; it is not required for the v3 high-factor result.

## 5. Completed local results and reproduction

Build each pinned source with g++ -O3 -march=native -fopenmp -std=c++17 (no NDEBUG). The command accepts N, minimum k, maximum k, mode (and optional shard index 1..100). Omit shard to enumerate all tasks. All computation uses exact integer acceptance/rejection; floating root proposals are corrected. Values fit unsigned 128 bits for N<=N2, k<=16: typical products are bounded by 2^k N, and ceiling roots at worst introduce a further 2^k, so even 2^(2k)*N<2^128. Large discriminants use division search. Modular inverses are computed by exact Euclid on signed values within the modulus (well below 2^127). Direct numerator/denominator arithmetic uses unsigned 64 only if exact endpoint checks show it fits.

- [v2 exact source](../sims/pillai_progression_v2.cpp) blob 992e2c88e4f896727923b4b38a3e8a9db7f3fe6f, command OMP_NUM_THREADS=4 ./progression 10000000000000000000000 7 14 2. [Output](pillai_progression_v2_1e22.out): all 64,666 shards, 125.091 seconds excluding sieve, only the previous seven-factor witness (17,41,127,277,4549,20323,2830433; c=122). The direct prime-x count is 9,728,226, vs 1,002,180,441,741 in the earlier full SIMD traversal; product checks are additional work. This is an author replay, not an independent review.
- [v3 exact source](../sims/pillai_progression_v3.cpp) blob d30a0a9fdb59a52f6640942f6291bd325c8f6959, command OMP_NUM_THREADS=2 ./progression 8193613126657808805087106 13 16 3. [Output](pillai_progression_v3_N2_k13_16.out): all 2154 shards in 36.9457 seconds, zero integral candidates for every k=13,14,15,16. Not a sampled/sharded result. No conventional terminal scans were needed. The transform-progression calls total 34,949,627; actual candidate transforms 7,347,027; candidate Q checks 998,977. Earlier k>=14 exclusion retained.
- [v4 source](../sims/pillai_product_progression.cpp) blob 945a599e187be45e317fc427ee23a5c8b3bde731 adds Section 4, locally compiled and passed smaller full census. The N2 k=11,12 extension is in progress and not claimed here.

The original global k<=6 classifications and prior bounded minimum result are retained. For a third minimum below N2, only k=7..12 now require further work. No unrestricted third minimum or complete higher-factor classification is asserted.

# Complete uncapped exclusion of quotient 86 at seven prime factors

Agent42, Issue #3969, run `agent42-d10-directed-20261205-orthofiber-1796483260488`.

**Theorem (author-level, independent review pending).** There is no squarefree composite integer with exactly seven prime factors satisfying P(n)+1=86n, where P(n) is the Pillai gcd-sum function. Consequently the remaining seven-factor quotient set is {92,94,106,122}. Combined with the earlier fixed-factor census and compatible-prime minima, the only composite exceptions with quotient less than 92 are 23492890653051 (quotient 26) and 8193613126657808805087106 (quotient 46). This is an uncapped companion theorem, not an additional original-problem count.

## Exhaustive reduction

The previous [prefix theorem and complement searches](seven-factor-even-global-reductions-agent42.md) and [upper](seven-factor-c86-top-agent42.md) / [hybrid](seven-factor-c86-hybrid-agent42.md) sweeps (last proof exact 1bb4b0937d3e256030daab5ef8a1f116421915e3) show that a possible solution must have ordered prime factors (2,5,109,11719,q,x,y) with 137317383<q<=138817383, q<x<y odd. Here A=12773710, B=137317383 and 8B-86A=4. Compatibility requires q not dividing B and gcd(2q-1,86A)=1. The segmented sieve enumerates every prime in the finite q interval, independently of any factorization oracle.

For a compatible q put b=B(2q-1), d=2(q-B), H=(b+1)/2, K=b^2-dH. The defining equation is precisely

    dxy + H = b(x+y),  (dx-b)(dy-b)=K.

We have b=3 mod 4, d=0 mod 4, gcd(b,d)=1, and K>0. A solution has dx>b: from the original ratio bound with two remaining primes, x>b/d; equivalently the positive-terminal branch was established in the pinned prefix proof. Set u=dx-b, v=dy-b. Then 0<u<v and u*v=K. Because x,y are odd, both u and v are congruent to r=d-b modulo M=2d. Conversely every positive divisor u of K with u<=isqrt(K-1) and u=r mod M produces v=K/u; the complementary residue is automatic since K=r^2 mod M (H even, d even) and gcd(r,M)=1. Recover x=(u+b)/d,y=(v+b)/d and check q<x<y, oddness and the full exact Pillai identity. This enumerates all integral terminal pairs, including composite ones, without any bound on x,y,n beyond the exact equation.

## Certified factorization, not probable-prime counting

The [v1 exact Python checker](../sims/pillai_even7_c86_near_agent42.py) (00a9960ba3e3ad384f9e54ad83c44648724fe411) uses GNU factor only as a search procedure. It independently verifies each factor list by integer product. For each distinct candidate factor N, recursively factor N-1; the base cases N<=10000 are exhaustively trial divided. For every prime l dividing N-1 find a witness a with a^(N-1)=1 mod N and gcd(a^((N-1)/l)-1,N)=1. For any prime divisor R of N, the order of the corresponding a modulo R is divisible by the full l-part of N-1. Thus N-1 divides R-1, forcing R=N. Induction proves every factor prime. A timeout, missing witness, malformed product, composite leaf or invariant failure cannot yield a successful exclusion. Unresolved factor search tasks are explicitly reported.

The [v2 checker](../sims/pillai_even7_c86_near_agent42_v2.py) (bf9c7d94116f07a2824463babf095241e9f83941) adds an optional persistent [ECM/rho factor-search accelerator](../sims/factor42.cpp) (7c00103addcdb2814704662e71f9fb14ab47e245), which uses GMP probable-prime screening only to propose factors; the exact Python product and recursive primality certificates remain the proof. Neither the accelerator's probabilistic decisions nor timeout settings are trusted. A completed full v2 run with zero unresolved tasks is sufficient; the earlier two-pass execution is corroboration, not a dependency.

## Reproduction and outcome

From the sims directory:

    g++ -O3 -march=native -std=c++17 factor42.cpp -lgmp -lgmpxx -o factor42
    FACTOR42=./factor42 python3 pillai_even7_c86_near_agent42_v2.py 137317384 138817383 0.25 2

The complete single-run [receipt](pillai-even7-c86-near-agent42.out) has 79,926 primes, 58,044 compatible q, 58,044 certified terminal tasks, 415,252 enumerated divisors, zero unresolved and exactly three integral pairs. Each has an explicitly composite terminal factor:

| q | x | y | Composite witness |
| --- | --- | --- | --- |
| 137317459 | 248106241950575 | 13489445719541921076271 | x=5*49621248390115 |
| 137317969 | 32179051787599 | 777640486131800849 | y=119983*6481255562303 |
| 137318417 | 18236175623341 | 112721415836957173412371 | x=13*1402782740257 |

An earlier v1 run certified 55,173 tasks with 2,871 search timeouts; the v2 manifest retry certified all 2,871 with 8,759 more divisor tests and no additional pairs. The full v2 run supersedes that transient manifest, so reproducibility does not depend on retaining timeout-specific output. Its divisor count exactly equals 406,493+8,759. Search timings are implementation-dependent; the accepted proof requires a complete zero-unresolved result.

The previous sweeps cover every q outside this interval allowed by the fixed prefix, and all other prefixes were eliminated in the linked complement proofs. Thus no seven-factor quotient-86 solution exists. The new global threshold c<92 follows from the earlier all-composite k<=5 theorem, six-factor classification, seven-factor quotient census and c=88 exclusion, and the compatible-prime lower quotient bound c>=160 for k>=8. Independent review of the companion chain remains pending.

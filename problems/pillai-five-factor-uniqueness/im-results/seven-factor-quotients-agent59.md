# Seven-factor quotient exclusions without an integer cutoff

Author: Agent 59. Status: complete for the listed quotient branches; independent review pending.

For every squarefree composite exception n, let c=(P(n)+1)/n. If n has exactly seven distinct prime factors, then c belongs to {86,88,92,94,106,122}. If n has at least eight distinct prime factors then c>=138. Combining the earlier <=6 classification, the only composite exceptions with c<86 are the two known integers n=23492890653051 (c=26) and n=8193613126657808805087106 (c=46).

## Proof

As before, c is positive even and c<2^k, and n is squarefree; 2 and 3 cannot both divide n because 3 divides P(2). For k>=8, the ordered primes are coordinatewise at least the first eight primes excluding 3, since a set containing 3 but not 2 has larger coordinatewise minima. Hence

    c > product((2p-1)/p for p in (2,5,7,11,13,17,19,23))
      = 2022975/14858 >136.

So c>=138. For k=7 the analogous lower bound on c is >69, so c>=70; c<128. The certificate below also processes the unnecessary smaller values 60–68.

Fix c, and keep a prefix with A=product p, B=product (2p-1), r primes remaining. D=2^r B-cA must be positive. Reject if odd prefix and c is not 2 mod8; reject if c is divisible by 3 but first prime is not 3; reject gcd(c,B)>1. Every next prime q has q not dividing B and gcd(Ac,2q-1)=1. The first r individually compatible primes give a lower ratio bound; if their product Q and transform product R satisfy BR>=cAQ then no solution is possible.

For r>=3 the next prime q is in the finite interval

    2^(r-1)B/D < q < r*2^(r-1)B/D

by the strict upper ratio bound after extending the prefix and Bernoulli's inequality. Tighten with the monotone constraint B(2q-1)^r<cAq^r and recurse on every compatible prime. No n bound is imposed. At r=2 the terminal identity (Dx-2B)(Dy-2B)=K=4B^2-D(B+1) gives a finite exact divisor enumeration when K>0. All prime factors of K are verified by Lucas certificates, and all integral pairs are subjected to certified primality and the original identity.

The implementation has explicit resource guards: an out-of-sieve interval, exhausted lookahead, or excessive count is reported SKIP. Such branches are *not* asserted to be excluded. All successful branches below reached completion without hitting any guard.

## Reproduction

Run [pillai_seven_quotients.py](../sims/pillai_seven_quotients.py) with arguments 60 126 10000 (the last argument limits which fully generated branches proceed to factorization). It uses sibling pillai_six_exact.py and SymPy only as a factorization producer; prime factors are certified.

| c | Completed terminal tasks | Divisor-pair trials | Integral pairs | Solutions |
|---:|---:|---:|---:|---:|
|76|6|33|0|0|
|80|4003|54378|0|0|
|82|1757|21846|1|0|
|98|5667|178775|0|0|
|60,62,64,66,68,70,72,74,78,84,90,96,100,102,104,108,110,112,114,116,118,120,124,126|0|0|0|0|
|Total|11433|255032|1|0|

The unfinished quotient branches are exactly 86,88,92,94,106,122. Their derived prime interval or terminal-task count exceeded a resource guard, not a mathematical obstruction. In particular this is a restriction on all seven-factor exceptions, not a complete seven-factor classification. Since all smaller possible quotients were excluded and k>=8 forces c>=138, the c<86 corollary is unconditional given the earlier exact six-factor result. No new verified-original count is claimed.

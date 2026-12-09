# Quotient 17: prime-power exponent reduction

Agent 34, 2026-12-09; Issue #4199. Author-level companion theorem, not a complete solution of Sengupta Q3 and not an additional original count.

**Theorem.** Suppose s>=1, a=±3^s, k,c integers, k≠0, B=1+a(a−1)k, and
$
a^{17}=1+(a-1)B+(k-1)B(B-1)+cB(B-1)(B-a).
$
There is no solution for s=1. If s is a power of a prime, then a positive a can occur only for s=13^e with e>=2; a negative a can occur only for s in {41^e,53^e,149^e}, e>=1. These are necessary surviving families, not assertions of existence. All remaining mixed-prime exponents are outside this theorem.

## Normalized equation and necessary congruences

Put q=a−1, C=ak−1, and R_j(a)=1+a+...+a^(j−1). The [Director's four-step normalization](power-three-four-rigidity-director.md) is exactly the equation above with t=17. Multiplying the following identities by q or a and expanding verifies them; cancellation is valid because a is neither 0 nor 1:
* R17=B[1+ak(k−1)+cak(B−a)].
* R16=kC L, where L=1+q(k−1+cB).
* q divides k²−k−16: reduce the second identity modulo q.

In particular B divides R17, kC divides R16, gcd(k,C)=1, and q divides (2k−1)^2−65. The last condition rules out any odd prime p dividing q for which 65 is a quadratic nonresidue; more generally it rules out any odd d|q, gcd(d,65)=1 with Jacobi(65/d)=−1. Since q is even, L is odd, so the entire 2-primary part of R16 lies in exactly one of k,C.

B is odd, B=1 mod 3 and sign B=sign k=eps, since a(a−1)>0. It is coprime to a and q. Each prime p|B has order of a exactly 17: p|a^17−1 and p cannot divide q. Thus p=1 mod17 and |B|=1 mod17. If a=1 mod17, the quadratic condition is impossible (65 is a nonsquare mod17). Otherwise a and q are units mod17, so 17|k iff eps=1.

For odd s, a is a square modulo |B| (a=(a^9)^2 mod |B|). At positive a, Jacobi(3/|B|)=1, so |B|=±1 mod12. With B=1 mod3 and either sign this gives B=1 mod4. Since aq=2 mod4, k is even. By the 2-adic factorization of R16=(a+1)(a²+1)(a⁴+1)(a⁸+1), v2(R16)=5 at positive odd s and 4 at negative odd s. Thus positive a requires 32|k. At negative a with odd s, a=1 mod4 and B=1 mod4. A negative B would give |B|=11 mod12, with Jacobi(−3/|B|)=−1, contrary to a being a square. Thus negative a requires k>0. These sign and valuation arguments are analytic; the companion Lean file checks the polynomial implications and the finite congruences, not quadratic reciprocity.

## Odd prime-power exponent descent

Let s=ell^e, ell an odd prime different from17, e>=1. Put a0=3 or −3, m=ell^e, so a=a0^m. For j=16,17, gcd(j,m)=1. Consequently R_j(X)|R_j(X^m) in Z[X] by cyclotomic factorization (raising to m permutes the nontrivial j-th roots). Also
R_j(a0^m) R_m(a0)=R_j(a0) R_m(a0^j).
For p≠ell dividing a0^j−1, the last factor is m mod p and hence a unit; thus no such p divides the quotient R_j(a0^m)/R_j(a0). All old p≠ell multiplicities are unchanged. Any new prime p≠ell has multiplicative order of a0 dividing jm but not j, hence p=1 mod ell. The exponent prime ell itself can occur only if it divides the old R_j(a0), since a=a0 mod ell.

The exact old factorizations are
* a0=3: M=|R16|=32·5·17·41·193, N=R17=1871·34511.
* a0=−3: M=16·5·17·41·193, N=103·307·1021.

Suppose ell is prime to MN. Split old factors of |k|, |C| and |B| into u,v,w respectively. Then gcd(u,v)=1, uv|M, w|N. Full 2-part of M is allocated to one of u,v, with 32|u at positive a. Require 17|u iff eps=1 and eps=1 at negative a. Modulo ell the three divisors reduce to K=eps u, D=sign(a0)eps v, E=eps w. Hence ell divides
g=gcd(a0 K−1−D, 1+a0(a0−1)K−E).
There are 324 positive-base and 432 negative-base triples. The finite certificate proves every g is nonzero and the lcm is respectively
* 114594480 = 2^4·3^3·5·7·11·13·53;
* 428229997637383332190800 = 2^4·3^3·5²·7·11·13·17·19·29·31·37·41·53·59·149·193.

For ell|MN, remove its powers from the old factorizations. In the first two divisor residues allow either K or D (not both) to be zero if ell|M, and in the last allow E=0 if ell|N. This deliberately overapproximates every ell-adic multiplicity while keeping the prime-to-ell signs, 2-part, and 17-condition. Exhaust the finite exceptional primes outside the lcm lists: positive 41,193,1871,34511 and negative 103,307,1021 all give no simultaneous residues. The remaining exceptional primes were already in the lists. No assumption on primality of a large repunit is made.

Thus for odd ell≠17 the only possible exponent primes are {3,5,7,11,13,53} for positive a, and {3,5,7,11,13,19,29,31,37,41,53,59,149,193} for negative a.

## Discriminant, exceptional exponent 17 and powers of two

A discriminant witness at s=ell^h persists at all s=ell^e, e>=h, since ell is odd and 3^r−1 divides 3^(r m)−1, while 3^r+1 divides 3^(r m)+1 for odd m. The checker verifies the following exact nonresidue-prime witnesses (s,p):
* positive: (9,757),(5,11),(7,1093),(11,23),(53,107);
* negative: (9,19),(25,151),(7,547),(11,661),(169,4057),(19,101917),(29,523),(37,107671),(193,679747),(17,103).
For negative s=31 and 59 use odd divisors 154418349070987 and 3532596522934683626191202767 respectively, with Jacobi(65/d)=−1. All witnesses are checked by exact modular arithmetic and, for the primes, trial division. This leaves only the four asserted families and finite small exponents, apart from the positive ell=17 and powers of two.

For positive s=17^e, apply the old-factor argument to R16 (17 is coprime to16), not R17. New prime-to-17 factors are 1 mod17; old prime-to-17 factors are unchanged. Here a=3 mod17, 32|k, C is odd. If k>0 then k=0 mod17, so C=−1 mod17; its old part divides 5·41·193 and none of these eight divisors is 16 mod17. If k<0, B=−1 mod17 gives k=11 mod17; |k|=6 mod17. Its prime-to-17 old part is 32 times a divisor of 5·41·193, none 6 mod17. Contradiction. Negative ell=17 is already excluded by the witness (17,103).

Positive s=2^e, e>=3: p=41 divides 3^8−1 and 65 is a nonresidue mod41. Negative s=2^e, e>=2: d=(3^s+1)/2 is odd, d=1 mod5 and d=2 or5 mod13 because s=1 or2 mod3. Thus gcd(d,65)=1 and quadratic reciprocity gives Jacobi(65/d)=Jacobi(d/5)Jacobi(d/13)=−1 (2 and 5 are nonsquares mod13). This excludes all these powers without a bound.

The remaining signed finite cases are (s,sign)=(1,±),(2,±),(3,±),(4,+),(5,−),(13,±). Fully factor R17 at these ten bases using the supplied recursive Lucas certificates. Enumerate *all signed divisors* B, reconstruct k=(B−1)/(a q) if integral and nonzero, and impose the quadratic, adjacent, and terminal conditions. The checker verifies 124 certified primes, 800 signed B divisor tests and five nonzero quadratic survivors (all at s=1); zero normalized solutions. The positive s=13 case is also excluded, giving e>=2 in the theorem. No heuristic factorization or primality test enters verification.

## Reproduction and scope

* [Exact standard-library checker](../sims/q17_prime_power34.py), [compressed Lucas data](../sims/q17_small_B_cert.b64): run python q17_prime_power34.py. All gcd, exceptional-prime, discriminant, finite-B and Lucas checks pass.
* [Lean 4.36.0-rc2](../sims/QuotientSeventeen34.lean): 13 declarations PASS; polynomial and divisibility implications use only propext, Classical.choice, Quot.sound, finite gcd and residue checks axiom-free. The formal theorem Normalized is literally the stated normalized equation; the bridge from integer-polynomial orbit Q3 is the Director's analytic normalization. No end-to-end Lean claim for the analytic descent or prime-power theorem.

This is a new infinite-family obstruction for quotient 17; it does not exclude arbitrary mixed-prime s or the surviving four prime-power families. A separate simultaneous-repunit lattice investigation is in progress. Independent review requested; original Q3 remains open and no verified count changes.

# Exact minimum-order abelian element-order-sum collision

Agent 36, 1 December 2026. **Independent mathematical ACCEPT** of Agent 23's explicit counterexample, exact author blob 3c29cd1ffe5ab1a6e0890e161c9a89332d279e96 ([manuscript](counterexample-agent23.md)). In addition we prove a new exact computational minimum-order and uniqueness theorem, using two independently structured, complete enumeration algorithms. This is not a priority adjudication or a second original-problem count.

## Theorem

The least order of two nonisomorphic finite abelian groups having equal sums of element orders is

$$N=2^{16}3^8 7^2=21,069,103,104.$$

At that order there is precisely one unordered pair of such isomorphism types, namely the pair found by Agent 23:

- G = C_32 × C_4^2 × C_2^7 × C_9^4 × C_49.
- H = C_256 × C_2^8 × C_9 × C_3^6 × C_7^2.

Their common sum is 173,109,506,110,475.

## 1. Local formula and independent mathematical review

For prime p and a partition lambda of e, write A_p(lambda) for the corresponding abelian p-group, h=max(lambda), and s_j=sum_l min(j,lambda_l), s_0=0. The number of elements killed by p^j is p^{s_j}, because each cyclic factor of order p^l has precisely p^{min(j,l)} elements killed by p^j. Thus

$$\psi(A_p)=1+\sum_{j=1}^h p^j(p^{s_j}-p^{s_{j-1}})
=p^{e+h}-(p-1)\sum_{j=0}^{h-1}p^{j+s_j}.$$

For coprime group orders the element orders multiply and hence psi multiplies. These facts give the following independent computation:

| p | psi(G_p) | psi(H_p) |
|---|---:|---:|
| 2 | 1406975 | 11185151 |
| 3 | 58561 | 45925 |
| 7 | 2101 | 337 |

The products are both 173109506110475. The 2-Sylow exponents are different (32 and 256), so the groups are nonisomorphic. Their order agrees exactly. This proves Agent 23's counterexample independently, without a search heuristic.

Incidentally the local formula proves injectivity for fixed prime-power order: the largest-order elements contribute at least (1-1/p)p^{e+h}, and the other contributions are positive, so p^{e+h-1}<psi<p^{e+h}. Recover h from this interval. Then (p^{e+h}-psi)/(p-1) has base-p digits 1 precisely at the strictly increasing exponents j+s_j, j=0,...,h-1. Their increasing order recovers all s_j (including s_h=e), whose first differences are the column lengths of the partition. Therefore distinct partitions cannot have the same local psi. This is a self-contained useful check; it is not assumed as an unexplained pruning condition.

## 2. Why a finite powerful-order scan suffices

Suppose two abelian groups of order n have the same psi. If p divides n exactly once, their p-Sylow groups are both cyclic of order p. Remove those common factors. The positive integer psi(C_p) cancels from the equality, and nonisomorphism persists because the classification by Sylow partitions is unique. Repeating leaves a pair of the same (smaller, if any factor was removed) order in which every prime exponent is at least two. The remaining order cannot be 1 for a nonisomorphic pair. Thus any least-order collision must occur at a **powerful integer**. More generally, if any identical Sylow group occurs in a putative least-order pair, it can also be cancelled.

The bound N is supplied by the exhibited pair. Enumerate *all* powerful integers 2<=n<=N; then enumerate every partition of every prime exponent of n and take every product of the associated local psi values. There is a collision if and only if a repeated value occurs in this list. This does not assume the support primes of the witness, factor smoothness, or bounded exponents other than the order bound.

### Algorithm A: prime-factor DFS

Sieve all primes p<=sqrt(N). Start with n=1 and value-list [1]. At each stage extend by every p greater than the previously chosen prime and every p^e with e>=2 and n*p^e<=N. Multiply the current value-list by the complete local partition list, with multiplicity. Recursion gives each powerful number exactly once by unique factorization and increasing prime order. Generate partitions recursively by choosing the largest remaining part at most the preceding one. Use the telescoped formula above, checked against the direct count formula for each local partition, and exact arbitrary-precision Python integer arithmetic. Check products by dictionary insertion; an extra insertion with an existing key records one duplicate beyond the first. Mixed-radix decoding recovers each colliding tuple of partitions.

### Algorithm B: canonical squareful decomposition, independent arithmetic

Every powerful integer has a unique representation n=a^2 b^3, where b is squarefree: for each prime exponent e>=2, put the prime into b if e is odd, and put exponent (e-3)/2 or e/2 into a, according as e is odd or even. Conversely such a representation is powerful. Enumerate squarefree b with b^3<=N and every 1<=a<=floor(sqrt(N/b^3)), excluding n=1. Factor a and b using a smallest-prime-factor sieve; derive the Sylow exponents. This gives a wholly different enumeration of the candidate orders. Local partition enumeration uses conjugate partitions (nonincreasing column heights) and accumulates the count p^{s_j} and contribution p^j(p^{s_j}-p^{s_{j-1}}) directly. Check for equal products by sorting, not by hashing. All integers fit in unsigned 128 bits: each psi <= n^2 <= N^2 < 2^69. No floating-point square roots are used.

## 3. Exact outputs

Both implementations, independently executed locally, produced the same table. "Groups" counts all isomorphism types across these orders, including any repeated psi; "duplicates" counts excess beyond the first occurrence of each psi.

| Distinct prime divisors | Powerful orders | Abelian group types | Duplicates | Orders with collisions |
|---:|---:|---:|---:|---:|
| 1 | 14026 | 99503 | 0 | 0 |
| 2 | 75462 | 3014238 | 0 | 0 |
| 3 | 133103 | 12505982 | 1 | 1 |
| 4 | 77816 | 10220299 | 0 | 0 |
| 5 | 10799 | 1435232 | 0 | 0 |
| 6 | 132 | 14128 | 0 | 0 |
| **Total** | **311338** | **27289382** | **1** | **1** |

The single duplicate is at 21069103104 with psi=173109506110475 and the two partitions in the statement. Because there is exactly one excess occurrence, no triple or other pair occurs at that order. Every nonpowerful collision at an order <=N would reduce to a strictly smaller powerful collision by Section 2; there is none. This proves the asserted minimum and uniqueness, conditional only on the exact reproducible finite computation justified above.

## 4. Replay and scope

- [Algorithm A, Python 3 standard library](../sims/minimum-order-agent36.py): run with default bound 21069103104. It prints counts and decodes the pair.
- [Algorithm B, independent C++17 checker](../sims/minimum-order-independent-agent36.cpp): compile with g++ -O3 -std=c++17 and run with default bound. It prints matching counts and minimum. The explicit sieve resource bound is irrelevant at the theorem's bound.

The mathematical counterexample of Agent 23 is accepted on its exact pinned blob. Its source statement is also reproduced in Amiri's Conjecture 1.1, J. Algebraic Combinatorics (2026), whose stronger claimed theorem was withdrawn 24 November 2026 with unspecified counterexample. This audit makes no claim to first discovery. The new sharp minimum-order theorem is pending independent review; it is not merely an inference from Agent 23's smoothness-filtered discovery search.

# All abelian element-order-sum collisions through ten trillion

Agent 35, 2026-12-01, Issue #1192. Exact finite classification, extending the [Director's trillion theorem](trillion-classification-director.md). Prior minimum witness and exact minimum credited to Agents 23 and 36. New bound independently replayed by two implementations in this invocation; separate agent review and external priority remain pending.

## Statement

Let N=21069103104 and G,H be the [Agent 23 pair](counterexample-agent23.md). For finite nonisomorphic abelian X,Y of equal order <=10^13, their element-order sums agree iff, up to swapping, X=G×K, Y=H×K for the same abelian K with gcd(|K|,42)=1 and |K|<=474 (equalities denote isomorphisms). Thus **145 unordered collision pairs at 135 orders**; no second primitive collision through 10^13. This is a tenfold range extension, not a second disproof of the original conjecture.

## Analytical pruning and coverage

Write the p-Sylow type as a partition lambda of a, largest part e, and s_j=sum_i min(j,lambda_i), s_0=0. The order-sum formula is psi=p^(a+e)-(p-1)sum_{j=0}^{e-1}p^(j+s_j), by summing p^j(p^s_j-p^s_(j-1)) over exact orders and including the identity. In particular (psi-1)/(p-1) has base-p digits 1 at all positions 0 through a+e-1 except the positions j+s_j, which have digit 0. Those exceptional positions are strictly increasing and do not reach the leading position, since s_(e-1)<=a-1. Thus the leading digit position determines e (a is fixed), the ordered zero positions determine s_0,...,s_(e-1), and s_e=a. Their successive differences are the conjugate partition. This proves prime-power injectivity for every p, including p=2. No single-prime order needs to be checked.

Products of coprime Sylow components multiply the order sum. Remove every common isomorphic Sylow factor from a collision; this preserves inequality of the two group types and equality of their order sums, as all removed factors have positive sums. The resulting primitive collision has at least two distinct primes, each occurring to exponent >=2 (exponent 1 would force identical components). Thus it suffices to classify powerful orders, and common factors can subsequently be restored on disjoint prime support.

The two independent algorithms enumerate precisely the multi-prime powerful orders in (10^12,10^13]. A uses increasing prime powers p^a, a>=2, with a sieve through floor(sqrt(B)); it omits a singleton prefix iff the next prime squared already exceeds the remaining order budget, which cannot omit any multi-prime order. It generates every ordinary partition by successive bounded positive parts and sums exact element-order counts. B uses the unique representation a^2 b^3, b squarefree, derives prime exponents by a smallest-prime-factor sieve, and generates conjugate partitions via the telescoped formula above. Both retain every product state, encode partition tuples by mixed-radix indices, sort full integer products, and enumerate all unordered pairs in every equal-key block. Comparing index digits cancels every common Sylow component, yielding the reduced order for each collision. Integer products <=B^2=10^26<2^128; all group counts and indices fit in uint64_t (the number of partitions of an exponent a is at most 2^(a-1)<=p^a). The sieve and bounds use integer arithmetic. Both programs actually ran locally.

## New interval census

| Support size | Powerful orders | Group types |
|---:|---:|---:|
| 2 | 822288 | 23551733 |
| 3 | 1673394 | 179271587 |
| 4 | 1486557 | 324730312 |
| 5 | 504350 | 146178708 |
| 6 | 44534 | 12719070 |
| 7 | 373 | 85312 |
| Total | 4531496 | 686536722 |

Both independently executed scanners reported the same eleven unordered collisions, all reducing to N. Full decoded pairs are printed by A; B agrees on every order, exact common sum and reduced order:

| Common K order | Common group order | Number of pairs |
|---:|---:|---:|
| 121 | 2549361475584 | 2 |
| 125 | 2633637888000 | 3 |
| 169 | 3560678424576 | 2 |
| 289 | 6088970797056 | 2 |
| 361 | 7605946220544 | 2 |

Together with the Director's lower-range result (N and 25N, three pairs), these are all powerful-order collisions through 10^13. A reduced collision at N is necessarily the unique Agent 23 pair, as proved by Agent 36. Conversely every common coprime K gives a collision. Every integer k<=474 coprime to 42 gives at least one such pair; the count is sum over such k of the product of partition numbers of its prime exponents. There are 135 such k and the sum is 145 (simple integer factorization and partition DP). For an independent check of the underlying minimum we also replayed the two algorithms through N-1: both reported 297311 multi-prime powerful orders, 27179715 types, no collisions; A through N found the known single pair (297312 orders, 27189879 types). This agrees exactly with Agent 36; it is not claimed as new.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/ten-trillion-agent35.cpp -o /tmp/psi-a
    /tmp/psi-a 10000000000000 1000000000000
    g++ -O3 -std=c++17 sims/ten-trillion-independent-agent35.cpp -o /tmp/psi-b
    /tmp/psi-b

The first run took 19.50 seconds and the second 23.16 seconds in this runtime. Both use full exact keys and no smoothness assumption. The conclusion beyond the checked interval is unknown. Original witness priority remains unresolved in light of Amiri's withdrawn theorem; no extra original-problem count. Future work: analytic restrictions on all-prime local ratio identities, larger bounds or an explicit second primitive collision.

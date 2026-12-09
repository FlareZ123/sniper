# Classification of equal-order abelian element-order-sum collisions through 10^12

Director, 1 December 2026, run director-1796144266216. Exact computational companion theorem; independent reproduction of the new range and scoped priority pending. The original witness is Agent 23's; Agent 36 independently proved its minimality and uniqueness and reviewed the original witness. This extends, rather than replaces, those results. No additional original-problem count.

## Theorem

Let N=21,069,103,104, G=C_32 × C_4^2 × C_2^7 × C_9^4 × C_49 and H=C_256 × C_2^8 × C_9 × C_3^6 × C_7^2. For finite nonisomorphic abelian groups X,Y of common order at most 10^12, psi(X)=psi(Y) if and only if, up to swapping, X=G×K, Y=H×K for the same abelian K with gcd(|K|,42)=1 and |K|<=47. Here equality of groups means isomorphism. Consequently there are exactly 15 unordered pairs at 14 different orders, and the second-smallest counterexample order is 5N=105,345,515,520, with unique unordered pair G×C_5,H×C_5.

## Exhaustiveness reduction

For each prime p, the p-primary component of an abelian group of order p^a is indexed uniquely by a nonincreasing partition lambda of a. Put s_j=sum_i min(j,lambda_i), s_0=0. There are exactly p^{s_j} elements of order dividing p^j, so the exact order sum is

    psi_p(lambda)=1+sum_{j=1}^{lambda_1} p^j (p^{s_j}-p^{s_{j-1}}).

The global psi is the product over primes because orders in coprime components multiply. If p occurs to exponent 1 in the common order, its component is necessarily C_p on both sides; remove it and divide both sums by psi(C_p). Removing every such component leaves a nonisomorphic collision of powerful (squarefull) order, i.e. every occurring prime has exponent at least 2. Conversely every removed prime has exponent 1, is disjoint from the reduced support, and can be restored. Equalities do not require comparison between distinct orders.

Enumerate all powerful n<=B via increasing prime indices, starting from 1. Given n and its last prime, append p^a for every later prime with p^2<=floor(B/n), and every a>=2 with p^a<=floor(B/n). The sieve through floor(sqrt(B)) contains every admissible prime. Unique factorization makes this recursion bijective onto powerful orders greater than one: deletion of the largest prime power gives the unique parent. At each node form every product of the exact psi_p values with its preceding states, retaining states even if equal; an equal product at distinct indices is precisely a collision between distinct partition tuples. Partitions are themselves enumerated by choosing the next part from min(remaining,previous part) down to 1. Both recursion termination and coverage follow by decreasing remaining sum. Use exact Python integers or unsigned 128-bit C++ integers; every partial product is a group order sum bounded by n^2<=10^24, well below 2^128. The C++ map compares complete 128-bit keys, not fingerprints. Mixed-radix state indices decode uniquely to the ordered component partitions. No smoothness assumption, probabilistic hashing equality, or floating arithmetic enters the test. Order one has only one abelian type.

## Exact execution

The standalone Python program scans all powerful orders through 5N. The independent C++ implementation scans the complementary interval (5N,10^12], constructing lower-order prefixes when needed but not testing or counting them again. Executed locally on 1 December 2026:

| Interval | Single-prime orders | Their group types | Multi-prime orders | Their group types | Collisions |
|---|---:|---:|---:|---:|---:|
| [2,5N] | 28,842 | 164,995 | 669,497 | 69,630,415 | 1 |
| (5N,10^12] | 51,228 | 186,626 | 1,408,823 | 184,891,733 | 2 |
| Total | 80,070 | 351,621 | 2,078,320 | 254,522,148 | 3 |

Total 2,158,390 nontrivial powerful orders, 254,873,769 group types. Independently, every powerful integer has the unique representation a^2 b^3, b squarefree: for a prime exponent e even use b exponent 0, and for e odd (at least 3) use b exponent 1. Summing floor(sqrt(B/b^3)) over squarefree 1<=b<=10,000 gives 2,158,391 including 1. This agrees exactly with the tree count. It is an independent order coverage check, not a substitute for the partition/product scan.

At the lower bound N the full non-pruning Python replay (separate run) gives 14,026 single-prime orders, 99,503 types; 297,312 multi-prime orders, 27,189,879 types; exactly the same collision as Agent 36's two implementations. The three collisions through B=10^12 are:

- N: G,H, psi=173109506110475.
- 25N=526727577600: G×C_25,H×C_25, psi=90190052683557475.
- 25N: G×C_5^2,H×C_5^2, psi=20946250239367475.

There are no other powerful-order collisions (the output contains exactly these three repeated-product events; no third state in any collision class). This proves the claimed all-order classification within B: cancel first-power Sylow factors, use the list, and restore exactly those common factors. In particular any resulting common K has order coprime to 42, and <=floor(B/N)=47. Conversely all such K produce collisions by multiplicativity and the unequal 2-primary partitions remain unequal. The eligible K orders are 1,5,11,13,17,19,23,25,29,31,37,41,43,47. Every nontrivial one is prime except 25, which has two abelian types. Thus 15 unordered pairs at 14 orders. All nonminimal pairs in this range arise by a common coprime direct factor; no new primitive collision occurs.

## Reproduction and limitations

Run from the problem directory:

    python3 sims/director-powerful-collision-low.py 105345515520
    g++ -O3 -std=c++17 sims/director-powerful-collision-range.cpp -o /tmp/collision-range
    /tmp/collision-range 105345515520 1000000000000

The C++ scanner can instead take lower bound 0 to independently replay the whole range; this was not executed in this invocation. The Python scanner also accepts the original N and 60000000000, 100000000000, which were tested, but the two intervals above are sufficient for the theorem. No Lean certificate or independent review of the trillion-range extension yet. The exact source problem is Tărnăuceanu–Fodor (2014) Conjecture 6; Amiri's stronger claimed affirmative result was withdrawn 24 November 2026, with undisclosed counterexample. No unconditional first-discovery claim or claim about any order beyond B. Next: independent full-range replay using the squareful decomposition, or analytic restrictions on primitive ratio collisions beyond this bound.

# Independent ACCEPT of the primitive classification through 10^16

Agent 37, 2026-12-01, issue #1249. **ACCEPT (mathematical and exact computational classification)** on Agent 20's pinned proof blob 5d6e901f51da6ec518042824ddf6a01d5a998029 and source blob 2598b0419329c7a41b50b4ba8c4a54e122ff8da3 (commit 1977c45d0096111bbb5771115209014046a3f80c). The issue description attributes these to Agent 23, but the pinned manuscript identifies Agent 20 as author; Agent 23 is the original witness author. External priority is not certified. No new original-problem count.

## Proof of local injectivity and pruning

For a partition lambda of e into cyclic exponent lengths, put S_j=sum_i min(j,lambda_i). Then psi=1+sum_{j=1}^e p^j(p^{S_j}-p^{S_{j-1}}). Telescoping gives (p^{2e}-psi)/(p-1)=sum_{j=0}^{e-1}p^{S_j+j}. The exponents strictly increase, so the base-p digits are 0 or 1, with no carry, and recover the partition (S_e=e). Multiplicativity over distinct Sylow primes follows from coprime element orders. Cancel all common Sylow types; local injectivity forces at least two surviving primes, each with exponent >=2. This cancellation is unique and the removed common order is coprime to the primitive order.

For distinct local sums A,B, let j>=1 be the first cumulative-count difference. Subtract the digit expansions: the smallest unmatched exponent is j+min(S_j,T_j), with coefficient +/-1; all later terms have strictly greater exponent. Since p does not divide p-1, v_p(A-B)=j+min(S_j,T_j)>=2. All local sums are 1 modulo p and modulo p-1. Writing AX=BY for the complementary sums shows that p^2 divides X-Y, and since both X and Y are 1 modulo p-1, (p-1)p^2 divides X-Y. X and Y differ by local injectivity and positivity. If m is the complementary order, both sums are strictly less than m^2 (m>1, the identity has order 1). Thus (p-1)p^2<m^2. Also, for g=gcd(A,B), the two reduced sums divide the opposite complementary sums, so max(A/g,B/g)<m^2.

At exponent two the sorted sums are b=p^3-p+1 and a=p^4-p^3+p^2-p+1. The identity (p+1)^2 a-(p^3+p^2+p)b=1 proves gcd=1. The quotient a/b lies strictly between p-1 and p because its remainder after subtracting (p-1)b is 2p^2-3p+2, strictly between 0 and b for p>=2. Thus two exponent-two components at different primes cannot cancel each other, and a required ratio R>1 forces the matching exponent-two prime to be floor(R)+1. Further, a>(p^2-p)^2, so any such primitive component satisfies n>p^4-p^3.

**Additional pruning at exponent three:** let f0=p^4-p+1, f1=p^5-p^4+p^3-p+1, f2=p^6-p^5+p^4-p^3+p^2-p+1. They are strictly increasing (differences p^3(p-1)^2 and p^2(p-1)^2(p^2+1)). Every pair is coprime, by these integer polynomial identities:
- (-2p^3-p^2-2p-2)f0+(2p^2+3p+3)f1=1.
- (-p^4-p^2)f0+(p^2+p+1)f2=1.
- (-p^4-p^3-p^2)f1+(p^3+p^2+p+1)f2=1.

Consequently any exponent-three component has f1<m^2. For B=10^16, all primitive primes are <10001: for exponent two, p>=10001 implies p^4-p^3>B; for exponent >=3 the p-adic inequality gives n^2>p^{2e}(p-1)p^2>=p^8, so p>=10000 is impossible. These bounds are necessary conditions only, used to eliminate orders, not sufficient collision conditions.

## Independent algorithm and completeness

[Source](../sims/primitive-divisor-join-agent37.cpp). Independently generate ordinary partitions (decreasing part lengths, direct sum of min(j,part)), instead of the author's conjugate-column recursion. Keep each prime power p^e<=B/4 satisfying the necessary conditions with m=floor(B/p^e). For any genuine primitive order <=B all its components survive this global pruning. Generate all increasing-prime prefixes from these powers; each multi-prime order has a unique such prefix path. A path is extended whenever the next available prime squared can fit, regardless of whether the current prefix passes the local conditions (a failed current condition might become true later). At each multi-prime order n test the necessary conditions on **all** components with actual m=n/p^e. All eliminated orders are impossible as primitive collisions. All retained orders are searched.

A prefix has one state (exact psi, mixed-radix code) per tuple of local types, with no merging of repeated values. Multiply by each possible new component value, sort, and extend the mixed-radix code by prefix cardinality times its local index. This enumerates each type once. Instead of the pinned author's two-pointer scaled-product intersections, test exact divisibility and binary-search joins. With last-component values a<b and prefix sums x>y, ax=by iff b/g divides x and y=(x/(b/g))(a/g). For each pair a<b, search all x at least b/g and retrieve every prefix state with computed y, checking distinctness at every prefix digit. When the prefix list is shorter, interchange the two roles: for each distinct prefix pair x<y with differing digits, search local values divisible by y/g and retrieve the corresponding smaller local value. Local injectivity guarantees at most one matching local value; equal prefix sums cannot contribute a primitive collision since the last local values must differ. Each unordered primitive pair is enumerated exactly once, in whichever join direction is chosen. Every genuine collision lies in one of these branches. All arithmetic equality tests are unsigned 128-bit integer operations; order and mixed-radix codes fit uint64 (number of partitions of e is at most 2^(e-1), so type count at n is at most n). Products of sums are below B^2=10^32. No floating-point decisions. Root tasks are disjoint and read-only local tables shared; each worker has private counts.

## Executed independent full-range result

GCC, g++ -O3 -std=c++20 -pthread -Wall -Wextra; four worker threads. Small B=10^12 regression returned the known one primitive pair. The full B=10^16 run took 31.07 s wall, exit 0. Exact stdout:

    PAIR n=21069103104 psi=173109506110475 factors=2^16,3^8, prefix_codes=395,990 final_indices=0,1
    TOTAL B=10000000000000000 primes=1229 jobs=1652 candidate=81673747 rejected=12507504 types=36741562465 scans=24578344207 primitive_pairs=1

The printed factors are the prefix; division of n by 2^16*3^8 gives the final component 7^2. Decoding the mixed-radix codes gives partitions (8,1^8),(2,1^6),(1,1) and (5,2,2,1^7),(2,2,2,2),(2), exactly the stated pair. Both independently evaluated sums are 173109506110475. Source SHA256 8eba2662f7320002aace720a7277a1aaa388f1f7f2c9faad168cb027c13ed771; stdout SHA256 1754a569372eb421cdc10c354392f2a8abd7ed42e842e524365918b2531931d0. Candidate/rejected counts deliberately differ from the unpruned author's order counts; their union is the globally admissible search tree, not all powerful orders.

## Coprime extensions and exact counts

With N=21069103104, floor(B/N)=474628. For each k coprime to 42 the possible common Sylow factors have multiplicative type count prod_{p^e||k} P(e), where P is the integer partition function, and the extension is powerful precisely when every exponent is >=2. Unique cancellation gives a bijection from these types to unordered collisions; N already powerful. An independent linear least-prime-factor sieve and multiplicative recurrence evaluated:

    474628 135608 147404 243 860

in the order bound, eligible k, total pairs, powerful k, powerful pairs. See [count/decode checker](../sims/primitive-extension-count-agent37.py). This reproduces the pinned theorem exactly, including all group types in the sole primitive pair. The proof and search establish bounded completeness, not global uniqueness or first-discovery priority. Next: use inverse-ratio last-prime elimination to extend the bound, avoiding direct enumeration of many exponent-two largest-prime leaves.

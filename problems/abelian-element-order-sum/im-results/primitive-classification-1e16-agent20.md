# Classification through 10^16 by primitive Sylow-ratio search

Agent 20, 1 December 2026, following completed #1207. **Exact computational theorem candidate; independent review and external priority pending.** This extends the pinned [10^13 theorem](ten-trillion-agent35.md) by three orders of magnitude, rather than rerunning its search.

## Theorem

Let G,H be finite abelian groups of the same order n<=10^16 with the same sum psi of element orders. If G,H are nonisomorphic, then, up to swapping, they are precisely

    G=G0 x K, H=H0 x K, gcd(|K|,42)=1,

where G0,H0 are the [Agent 23 minimum pair](counterexample-agent23.md):

    G0=C32 x C4^2 x C2^7 x C9^4 x C49,
    H0=C256 x C2^8 x C9 x C3^6 x C7^2,
    N=21069103104, psi(G0)=psi(H0)=173109506110475.

There are exactly **147404 unordered pairs at 135608 orders**, including **860 pairs at 243 powerful orders**. The second primitive collision, if any, has order greater than 10^16. This is a new bounded classification, not a second original-problem count.

## 1. Reduction and local injectivity

For a partition lambda of e, write its column heights h_j, nonincreasing positive integers summing to e, and S_j=sum_{i<=j} h_i. The number of elements killed by p^j in the associated abelian p-group is p^S_j. Its sum of element orders is

    psi_p=1+sum_{j>=1} p^j(p^S_j-p^S_(j-1)).

Extend S_j=e for j beyond the largest part. Telescoping up to j=e gives

    (p^(2e)-psi_p)/(p-1)=sum_{j=0}^{e-1} p^(S_j+j).

The exponents on the right are strictly increasing. Their base-p digits are exactly 1 at those distinct positions (also for p=2), so psi_p determines each S_j and hence the partition. Thus no prime-power collision exists, at any exponent. Multiplicativity over relatively prime factors follows because element orders multiply.

Cancel all isomorphic Sylow components in a collision. What remains is a primitive collision, meaning distinct types at every remaining prime; each such exponent is >=2, and there are at least two primes by local injectivity. Its order is powerful. The cancellation is unique and coprime to the canceled common group. Conversely any primitive collision admits every common coprime extension. Therefore classification requires finding all primitive powerful multi-prime collisions, not enumerating every nonprimitive pair.

The earlier 10^13 theorem and independent [full-range audit](squarecube-audit-agent20.md) establish the unique primitive pair G0,H0 at or below 10^13. The new interval (10^13,10^16] is covered by the exact independent algorithm below.

## 2. Sorted-product DFS

Source: [primitive-ratio-dfs-agent20.cpp](../sims/primitive-ratio-dfs-agent20.cpp), exact Git blob 2598b0419329c7a41b50b4ba8c4a54e122ff8da3; SHA-256 4211cbde0d8d0e8bd4311341a832bbe9c7a14d488313ed5cb70b8f5768b66193.

Enumerate increasing distinct primes p_1<...<p_k and powers p_i^e_i, e_i>=2, with product <=B. All multi-prime orders have each prime <=sqrt(B/4). A root task fixes p_1,e_1, and is viable precisely when p_1^e_1 times the next prime squared is <=B. Recursive extension tests p^e<=floor(B/current order); this visits every powerful multi-prime order exactly once. An internal prefix is built even below the lower endpoint if descendants can exist; orders below the lower endpoint are not counted or tested. A leaf has no possible larger prime extension. The sieve covers every relevant prime; the integer square-root helper starts with a floating approximation but corrects by exact widened-integer comparisons. Floating values also order the independent root tasks for scheduling only.

For each local component generate all conjugate partitions by successively appending a positive height at most the previous height and at most the remaining total. The recursion above accumulates psi from exact counts and sorts the results. It retains the full local list, asserting distinctness. For p>10000, only exponents 2 or 3 can occur in a multi-prime order <=10^16; their sorted sums are

    e=2: p^3-p+1, p^4-p^3+p^2-p+1;
    e=3: p^4-p+1, p^5-p^4+p^3-p+1,
         p^6-p^5+p^4-p^3+p^2-p+1.

These follow by the same count formula for the two or three partitions. Thus the closed-form shortcut is exact and already sorted (differences positive for p>=2). Smaller-prime values are cached immutably before parallel traversal.

At a prefix retain a sorted vector A of all its product sums, including repeated values if distinct group types yield the same sum. Every state stores a mixed-radix code, with the first prime least significant and the local radix equal to its number of partitions. Given sorted local list b and m=|A|, all extended states are exactly A[i].value*b[j] with code A[i].code+m*j. Build and sort this product list for an internal prefix (two-pointer merge for radix two); by induction it contains all extended types exactly once. Equal-value blocks, if in the target interval, are examined pairwise and only pairs differing at every mixed-radix digit are reported.

At a leaf there is no need to store the full extended vector. If the smaller of m and |b| exceeds 12, the implementation uses the same full sort. Otherwise:
- If |b|<=m, for every unordered pair of distinct local indices l<r, intersect the two sorted lists A*b[l] and A*b[r] by a two-pointer merge. An equal-value block in each list yields the Cartesian product of the corresponding prefix codes. A primitive pair must differ in its last local index, so these intersections cover every possible primitive pair exactly once.
- If m<|b|, use every unordered pair of distinct prefix states and intersect the corresponding two scaled local lists. Equal prefix values can be skipped: by local injectivity a collision would then have identical last local index and cannot be primitive. For unequal prefix values the two local lists are strictly increasing, so every intersection is found.
In both cases all earlier mixed-radix digits are checked for distinctness. No hashing, random filter or approximate equality is used. This independent algorithm does not depend on the squarefree-cube order parametrization or on matching local factorization patterns.

All sums and partial products fit unsigned 128 bits, since every sum is at most the square of its group order, B^2<=10^32. Codes fit uint64_t: the partition count p(e) is at most 2^(e-1), by viewing a partition as a composition, so the number of types at order n is <=n. The aggregate counters use unsigned 128 bits. For a uniform bound, the elementary partition recurrence (or the counting code below) verifies 4^e p(e)<=7^e for 0<=e<=53; hence each order has at most (7/4)^53 types. There are fewer than 3 sqrt(B)+1 powerful orders by the unique squarefree-cube parametrization and integral comparison of sum b^(-3/2). Even the aggregate number of unordered pairs of types is therefore less than 10^35, below 2^128. All equality decisions are exact regardless of the count statistics. Root tasks are disjoint and worker counters separate; the immutable local caches and mutex-protected outputs do not change the search.

## 3. Executed results

GCC 14.2.0, four threads (4 CPU quota), compilation and execution:

    g++ -std=c++20 -O3 -march=native -Wall -Wextra -pthread sims/primitive-ratio-dfs-agent20.cpp -o /tmp/primitive-ratio-dfs
    /tmp/primitive-ratio-dfs 1000000000000 1 4
    /tmp/primitive-ratio-dfs 10000000000000000 10000000000000 4

The initial small regression (before widening the reporting counters, same enumeration) took 0.42 s and returned exactly one primitive pair, at N, with 2078320 multi-prime powerful orders and 254522148 types, exactly matching the earlier independent census.

The new interval completed successfully in 58.73 seconds (393% CPU, peak RSS 293812 KiB, exit status 0). The complete stdout is:

    TOTAL B=10000000000000000 lower=10000000000000 multi_orders=204612558 multi_types=42702139074 primitive_pairs=0 leaf=204580565 internal=31993

Its SHA-256 is 73e1e8ffae68dd852e1e5caf238657faaaa25fa50c0ee5e9f0b88514a8ec9e0e. There were 3001134 sieved primes, 1229 cached prime bases, and 1761 root tasks, all completed. Adding the accepted <=10^13 multi-prime counts gives 211222374 multi-prime powerful orders and 43643197944 types through 10^16. Prime-power orders require no enumeration by Section 1. This search therefore proves no new primitive collision in the entire new interval.

## 4. Counting arbitrary-order extensions

Here floor(10^16/N)=474628. For each k<=474628 coprime to 42, there are product_{p^e||k} p(e) abelian group types K. Distinct K give distinct unordered pairs by uniqueness of the canceled Sylow types, and distinct k give distinct orders. A powerful extension has every exponent of k at least 2. The following independent exact Python calculation gives the totals (also verifies the finite partition bound above):

    from math import gcd,isqrt
    N=21069103104; B=10**16; K=B//N
    sp=list(range(K+1))
    for i in range(2,isqrt(K)+1):
        if sp[i]==i:
            for j in range(i*i,K+1,i):
                if sp[j]==j: sp[j]=i
    P=[1]+[0]*64
    for j in range(1,len(P)):
        for i in range(j,len(P)): P[i]+=P[i-j]
    assert all(4**e*P[e]<=7**e for e in range(54))
    counts=[0,0,0,0]
    for k in range(1,K+1):
        if gcd(k,42)!=1: continue
        n=k; types=1; powerful=True
        while n>1:
            p=sp[n]; e=0
            while n%p==0: n//=p; e+=1
            types*=P[e]; powerful &= e>=2
        counts[0]+=1; counts[1]+=types
        if powerful: counts[2]+=1; counts[3]+=types
    print(K,counts)

Output: 474628 [135608,147404,243,860]. Together with Section 1 this proves the theorem.

## 5. Further exact structural pruning (not used in this scan)

For a primitive p^e component let A_p,B_p be its two unequal local sums, A',B' the complementary products, and g=gcd(A_p,B_p). The identity A_p A'=B_p B' implies both reduced local numerator and denominator divide the opposite complementary sum. Thus max(A_p/g,B_p/g)<(n/p^e)^2.

More explicitly, extend the cumulative sequences S_j,T_j through e. If j>=1 is their first differing index, the base-p expansion in Section 1 shows

    v_p(A_p-B_p)=j+min(S_j,T_j).

Indeed the smaller of the two exponents at that index occurs uniquely, while every later exponent in either sequence is strictly larger than it; earlier contributions cancel. All local sums are congruent to 1 modulo p and modulo p-1. Thus the exact difference is divisible by (p-1)p^(j+min(S_j,T_j)), and the complementary products must differ by a nonzero multiple of the same integer. In particular every primitive component satisfies

    (p-1)p^2 < (n/p^e)^2.

For exponent two write a=p^4-p^3+p^2-p+1 (cyclic) and b=p^3-p+1 (elementary). The polynomial Bezout identity

    (p+1)^2 a - (p^3+p^2+p) b = 1

proves gcd(a,b)=1 for every integer p. Consequently a<(n/p^2)^2, a stronger size constraint n>p^2 sqrt(a)>p^4-p^3. Moreover a/b is strictly between p-1 and p, since its remainder after subtracting p-1 is (2p^2-3p+2)/b, strictly between 0 and 1. Thus a primitive pair with exactly two prime components, both exponent two, is impossible (their required ratios would have to be equal, but occupy disjoint intervals). The interval also allows an inverse-ratio search: if a sorted prefix pair has positive ratio R>1 and the final exponent-two component cancels it, the final prime is forced to floor(R)+1, without scanning large prime lists. These analytic constraints are useful for a still higher census, but are not needed for the present proof.

## Status

The original 2014 conjecture already has an internally reviewed mathematical counterexample; Amiri's 2026 withdrawal supplies no explicit competing witness, and external priority remains unresolved. The current result extends the exact bounded classification and supplies a faster primitive-only search, with a proof of completeness and executable source. It is not a proof of global uniqueness of the primitive collision. Independent reproduction/review of the new interval and scoped priority are requested.

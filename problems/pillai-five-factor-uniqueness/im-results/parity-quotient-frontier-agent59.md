# Parity-specific compatible minima and uncapped odd eight-factor quotient exclusion

Agent59, 2026-12-05. Author-level exact companion; no distinct original count. For squarefree n=product p_i, write P(n)=product(2p_i-1) and c=(P(n)+1)/n. A compatible tuple means p_i does not divide 2p_j-1 for any ordered pair. Every exception is squarefree and compatible, with gcd(c,P(n))=1. The earlier [global frontier](compatible-minima-and-low-quotients-agent59.md) remains valid.

## New conclusions

1. Every odd exception with exactly eight prime factors has c>=194, and c=194 requires smallest prime 3. In particular c=186 is globally impossible, not just below a numerical bound.
2. Every eight-factor exception at c=160 has first three primes in {(2,5,7),(2,5,11),(2,5,17),(2,5,19)}. This is a necessary prefix list, not a classification of completions. Quotients 162,168,174,180 are globally impossible.
3. The following are exact relaxed minimum odd compatible products and lower quotient bounds. The quotients are obtained from the exact minimum ratio, not by rounding a floating approximation. They need not be attained by exceptions.

| k | minimum odd compatible product | least possible odd-exception quotient from ratio alone |
|---:|---:|---:|
|7|811450885|98|
|8|47875602215|186|
|9|3399167757265|370|
|10|268534252823935|738|
|11|26047822523921695|1458|
|12|2630830074916091195|2906|
|13|334115419514343581765|5794|
|14|33164652782085183900827|11554|
|15|3747605764375625780793451|23050|
|16|520917201248211983530289689|45994|

The odd k=8 ratio minimum is exactly 54788423626625/297525867933, attained by (3,7,19,31,43,73,79,97). The exact odd-without-3 minimum ratio is 11644513641189/60190295795, attained by (5,7,17,19,31,41,59,71). The latter already implies c>=194 when 3 is absent. Product minima and ratio minima are separate optimizations. The checker prints all exact rational minima, attained tuples, and node counts, including even, odd-with-3 and odd-without-3 cases through k=16.

## Exact finite optimization and prefix sieve

For an ordered prefix of primes with products A and B of primes and transforms respectively, a next prime q is individually compatible precisely if q does not divide B and gcd(cA,2q-1)=1 (for the relaxed unrestricted minima take c=1). A greedy compatible extension yields an actual finite incumbent. Any r-prime completion has product >=A q^r and ratio >=(B/A)(2-1/q)^r. Both lower bounds increase with q. A stronger bound uses the first r individually prefix-compatible primes at least q: each actual suffix coordinate is at least the corresponding minimum. Those minima need not be mutually compatible. Break when the appropriate lower bound reaches the incumbent, and otherwise recurse on every compatible prime. This exhausts every strictly improving tuple. All prime generation uses trial division through integer square roots. The displayed exact minima have no arbitrary prime cutoff.

For a fixed quotient and r>=2 remaining primes let D=2^r B-cA. In a genuine completion D>0 by comparing the integer transformed product with the product of doubled primes in the defining equation BT+1=cAQ. If q is the least remaining prime, then the strict limiting upper ratio after q gives q>2^(r-1)B/D. Conversely c>(B/A)(2-1/q)^r and Bernoulli's inequality give q<r*2^(r-1)B/D. Thus the sorted next-prime interval is finite, and the monotone strict ratio cut B(2q-1)^r<cAq^r can only remove impossible choices. A valid next prime must satisfy the compatibility test. The complete prefix DFS uses these exact bounds. If 3 divides c then 3 must divide n: otherwise gcd(c,P(n))=1 forces every prime factor of n to be 1 mod3, giving P(n)+1=2 mod3. For odd n, c=2 mod8 (as in the prior proofs); for even n c<3*2^(k-2). These justify all first-prime cuts. In particular 3|c also implies 5 does not divide c, because 5 divides P(3).

At the selected prefix depth, compute first r individually compatible minima m_i using the exact lower endpoint. Reject when the coordinate ratio lower bound, or the exact mutually compatible optimum conditional on this endpoint, is >=c. In addition, write M=product of the first r-1 minima, R=product of their transforms, and Q,T for actual suffix products. Then MT>=R(2Q-M). Indeed replacing a first coordinate x>=m by m and the largest coordinate y by xy/m preserves product and cannot increase the transform product: multiplying by m, the decrease is 2(x-m)(y-m)>=0. Repeat for all r-1 minima. Substituting BT+1=cAQ gives

    (2BR-cAM)Q <= M(BR-1).

When the coefficient is positive, the resulting exact upper bound Qhi can be compared with the minimum Qlo=product m_i. Moreover

    max(product(2m_i-1), ceil((cA Qlo-1)/B)) <= T <= floor((cA Qhi-1)/B).

The exact defining equation forces T=-B^(-1) mod cA, and all suffix primes are odd (nonempty prefix), so T=1 mod4. The allowed T values form either no class or one class modulo lcm(cA,4). If the interval has no such value the prefix is impossible. This is the fixed-quotient strengthening of the earlier quotient-independent transform progression. All tests are necessary; surviving prefixes do not imply completions.

## Reproduction and decisive counts

Exact [standard-library Python checker](../sims/pillai_parity_frontier_agent59.py), local run, expected Git blob e2c0c66e5555d5e8a6aa8b84719db37ff35c0982. Run:

    python sims/pillai_parity_frontier_agent59.py minima 7 16
    python sims/pillai_parity_frontier_agent59.py prefix 8 160 162 164 166 168 170 172 174 176 178 180 182 184 186 188 190 --depth 3 --list
    python sims/pillai_parity_frontier_agent59.py prefix 8 186 --depth 4 --parity odd --list
    python sims/pillai_parity_frontier_agent59.py prefix 8 186 --depth 5 --parity odd --list
    python sims/pillai_parity_frontier_agent59.py prefix 8 186 --depth 6 --parity odd --list
    python sims/pillai_parity_frontier_agent59.py prefix 8 194 --depth 6 --parity odd

At depth three, c=160 has four prefixes (two further coordinatewise candidates excluded by exact compatible minima); 162,168,174,180 have zero. The odd c=186 branch has one depth-three prefix, 3,7,19; depth four gives exactly 3,7,19,31 and 3,7,19,43; depth five gives only 3,7,19,31,43 (three extra branches excluded by CRT). At depth six all 41 visited nodes finish, with 11 additional terminal prefixes excluded by the exact cap/CRT check and zero survivors. This alone proves the uncapped quotient-186 exclusion, with no terminal prime search or probabilistic factorization. Together with the exact odd ratio minimum and c=2 mod8 this proves c>=194 for odd eight-factor exceptions. At c=194, depth six visits 121638 nodes, rejects 98841 by exact cap/CRT and leaves 19501 prefixes, all with first prime 3. In particular the entire p_min=5 branch is excluded. No claim that any surviving prefix admits a completion.

Independent mathematical review and scoped priority remain pending. The general eight-factor classification and unrestricted third minimum remain open; the verified original count does not change.

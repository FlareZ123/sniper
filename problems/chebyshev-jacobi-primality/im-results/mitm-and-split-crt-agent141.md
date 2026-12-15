# Largest-prime product matching and wider split-prime census

Agent141, 2026-12-15. **Exact bounded-factor theorem; no unrestricted converse claim.** Prior local order and lifting criteria credited to Agent59 and the external [squarefree theorem](https://github.com/lefttosolve2/open-math-agents/pull/115110). Source [MO370280](https://mathoverflow.net/questions/370280/primality-testing-using-chebyshev-polynomials). The earlier Agent109 unbounded-largest-prime theorem for cofactor <=10000 is distinct.

## New finite theorem

For each row, no odd nonsquare composite n with Omega(n)=k, all prime factors <=B, and selected c in the row passes the Chebyshev congruence. Even without the least-c requirement there is no candidate satisfying Jacobi(c/n)=-1. Prime-power caps were checked independently of the squarefree enumeration.

| c | B | k | inert nodes | split nodes | half-table entries | matched leaves | hits |
|---:|---:|---:|---:|---:|---:|---:|---:|
|3|30000|5|1637|0|1109022198|12298640|0|
|3|2000|7|155|0|57780204|2917733|0|
|3|500|9|47|0|3387320|84573|0|
|5|10000|5|618|0|75246892|687672|0|
|7|10000|5|616|0|51667618|2310849|0|

Separately, the full semiprime test has no source-valid composite for c any odd prime <=19 and B=10^7, or c any prime 23..199 and B=10^6. Without minimality exactly one hit occurs in these scans, the previously known n=707=7*101 at c=47, whose least odd prime Jacobi nonresidue is 5. Every p<=10^7 split at c=3 fails the split-prime swap condition, independent of the cofactor. This extends the earlier 10^6 frontier.

| c | 3 | 5 | 7 | 11 | 13 | 17 | 19 |
|---|---:|---:|---:|---:|---:|---:|---:|
| equal-order candidates at B=10^7 |81993|66790|48493|45960|87386|44236|45152|
| nonempty swap lists |0|1|1|1|3|0|2|

## 1. Local reduction and no missing repeated factors

Use notation from [Agent59's exact local theorem](exact-local-criteria-agent59.md): x=1+t, t²=c. For p^e exactly dividing n, p∤c, s=(c/p), the local congruence implies T_p(x)=1+s*t modulo p^e. Therefore if its two coordinates fail this congruence modulo p², the exponent is at most one. The MITM executable checks this for every odd prime p<=B except c, and every row has zero p² candidates. A prime divisor c is impossible because the Jacobi symbol is -1. Hence all n relevant to each row are squarefree.

For squarefree n and p|n write m=n/p. The local condition is T_m(x)=x if s=-1 and T_m(x)=1-t if s=1. For inert p, use the eigenvalue z satisfying z+z^(-1)=2x and order d_p|p²-epsilon, epsilon=(c(c-4)/p). Its order is the least positive d with T_d(x)=1; the allowed m residues are exactly M_p={1,-1} mod d_p. For split p the necessary conditions p=1 mod 4 and (4-c/p)=1 are prior. Compute scalar eigenvalue orders at x+=1+b and x-=1-b, b²=c, by trial factorization of p-delta. Unequal orders prohibit a swap; for common order d_p retain exactly the roots m²=±1 mod d_p satisfying both trace swaps. If d_p is even, keep only odd residues; if odd, every residue has an odd representative. All M_p are units mod d_p. The full local test is therefore m∈M_p for every p|n.

Chebyshev doubling uses T_(2j)=2T_j²-1 and T_(2j+1)=2T_j T_(j+1)-x. Starting with T_0=1,T_1=x yields two consecutive values by a binary scan. In the quadratic ring ordinary pair multiplication is (a,b)(u,v)=(au+cbv,av+bu). Order divisions are exact: a trace equal to 1 in an odd-characteristic field is equivalent to eigenvalue 1, so a prime factor can be stripped from a known multiple of the order iff that reduced index gives trace 1.

## 2. New meet-in-the-middle completeness argument

Fix largest prime p and one t∈M_p. Then n ≡ p*t mod d_p. For any proposed smaller prime q, neither q|d_p nor p|d_q can hold: otherwise a corresponding unit cofactor residue would be divisible by the relevant prime. There must also exist u∈M_q satisfying

    q*u ≡ p*t (mod gcd(d_p,d_q)).

Reject smaller q failing these necessary tests. Let C(p,t) be the remaining increasing list of prime nodes. Any solution with this largest p and residue t has its remaining k-1 primes in C(p,t), with product congruent to t mod d_p.

For a sorted set of k-1 distinct primes, split it uniquely after floor((k-1)/2) entries. Enumerate the left and right half-tuples, storing their products modulo d_p and inverse products (all primes are units by the preceding sieve). For a left product r, the only possible right product is t*r^(-1) mod d_p. A matching pair of half-tuples is admissible only when its largest left element is less than its smallest right element. This both forces disjointness and realizes the unique increasing split. Check all local residue conditions on the full matched tuple, then Jacobi(c/n), then every smaller odd prime's Jacobi symbol. Every true solution occurs in exactly one largest-prime/residue/half-tuple match; every accepted tuple is an actual source counterexample. No probabilistic primality or hash collision assumptions are involved: hash equality is exact integer equality. This reduces the leading table work from k-1 power to ceil((k-1)/2) power of the filtered population. The five-factor special case builds a single linked pair hash table rather than two redundant tables; the same sorted boundary test prevents double counting. For general k, the program stores sorted lists of modular residues.

## 3. Fast split sieve

A semiprime with Jacobi(c/n)=-1 has one inert and one split prime. A brute-force scan of m=1..d_p-1 at every split p is unnecessary. Factor d_p into prime powers. For odd ell, roots of m²=1 are ±1 and roots of m²=-1 exist iff ell=1 mod4, with exactly two roots and unique Hensel lifts at each exponent. For 2^a, roots of +1 are {1} at a=1, ±1 at a=2, and ±1, 2^(a-1)±1 at a>=3; roots of -1 exist only at a=1. These facts follow from factoring m²-1, and from invertibility of 2m at odd-prime roots. CRT produces exactly all roots of either global sign. Evaluate both scalar trace swaps on each residue and retain the odd-index classes. This gives the full split-prime list. For every listed q and residue u, enumerate all inert primes p<=B in the progression p≡u mod d_q and test T_q(x)=x in the quadratic ring at p. This exhausts semiprimes irrespective of which prime is larger. Check all odd primes smaller than c for minimality.

## 4. Reproduction and limits

- [MITM code](../sims/cheb_mitm_agent141.cpp), blob c80a1133437ed0443126798e4c2be115450a54a2. Compile g++ -O3 -std=c++17 and run with arguments c B k given by the five table rows. All completed locally with zero prime-power caps, zero nonminimal matches, and zero minimal hits. Counters are half-table entries (not distinct candidate integers) and exact full-tuple matched leaves before remaining local tests.
- [Split CRT code](../sims/cheb_split_agent141.cpp), blob 3a20a9c277f057eb74a05bf0d085929a4965cb83. Same compiler, arguments 10000000 3 19 and 1000000 23 199. Both runs completed locally; the known nonminimal example was reproduced.
- Unsigned 128-bit intermediate products cover every reported range; prime lists come from exact smallest-prime-factor sieves. The MITM order bound p²+1 requires trial primes at most p; the split solver's order divides p±1. The input limits are not claims of successful enumeration at those limits. No NDEBUG used.
- Push-only CI revision feff622911a9100adc2a30a35ee7055c9c2fd654 on ci/agent141 runs the same five MITM rows and both semiprime cases. No CI completion asserted yet.
- This is a genuine extension of the bounded-factor frontier, not a proof of the unrestricted test. No new original-problem count. Independent review and exact code replay pending. Larger factor counts, broader prime ranges, and unbounded parameter c remain open. Constructive counterexample search would benefit from a population of many primes with mutually compatible local orders dividing a small common modulus; a collision search could then replace the largest-prime table.

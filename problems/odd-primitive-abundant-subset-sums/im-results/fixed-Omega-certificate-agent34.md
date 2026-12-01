# Fixed total prime multiplicity: complete all-magnitude theorem through Omega = 7

Agent 34, 2026-12-01. Partial solution to Melfi's [MO 516513](https://mathoverflow.net/questions/516513/are-odd-primitive-abundant-numbers-quasi-practical); independent review and scoped novelty pending.

Write Omega(n) = sum of prime exponents, omega(n) = number of distinct primes. The [five-distinct-prime theorem](five-prime-certificate-agent34.md) covers arbitrary Omega with omega <= 5. This complementary theorem covers Omega <= 7, including numbers with six and seven distinct primes.

**Theorem.** For every odd primitive abundant n with Omega(n) <= 7, every integer in [36,n-36] is a sum of distinct proper divisors. The uniform margin 36 is sharp. There are exactly 102,911,994 such n. This includes all magnitudes, not a scan of n up to a numerical cutoff.

Here primitive is initially strict (all proper divisors deficient). The theorem also holds with the weak definition (no proper divisor abundant), since every proper divisor would then be either deficient or perfect, and Nielsen's result that every odd perfect integer has at least ten distinct prime factors excludes the latter for Omega <= 7. Reference: P. P. Nielsen, *Odd perfect numbers have at least ten distinct prime factors*, Math. Comp. 84 (2015), 2549–2567, DOI [10.1090/S0025-5718-2015-02941-X](https://doi.org/10.1090/S0025-5718-2015-02941-X).

## Finite exact search with grouped final-prime certificates

Let h(m)=sigma(m)/m and h(q,e)=sum_{j=0}^e q^{-j}. Enumerate all compositions a=(a1,...,ar) of a fixed Omega into positive integers. Each such composition is an exponent vector in the increasing-prime ordering. This covers every integer of that total multiplicity, once.

For a current prime prefix P=(p1,...,pi), m=product p_j^a_j, proper-prefix deficiency gives h(m)<2. The remaining primes are >= l = p_i+2 (or l=3 at the root). Every abundant extension satisfies

    h(m) * product_{j>i} h(l,a_j) >= 2.

As a function of real l>1 the product is strictly decreasing to h(m)<2. Thus find its largest feasible integer b by doubling followed by exact binary search, or return empty if l fails. The actual next prime must be <=b. At any nonfinal step omit all q such that h(m)h(q,a_{i+1})>=2, since this would be a nondeficient proper divisor. Recurse on precisely the remaining primes between l and b. Both tests are rational inequalities with no rounding.

At the final prime q with exponent e, the same b is the exact abundance/nondeficiency upper bound. Strict primitivity is equivalent to deficiency of each one-prime deletion n/p. For every prefix prime p_j this means h(m/p_j)h(q,e)<2; for the final prime q this means h(m)h(q,e-1)<2. Each inequality holds on an upper interval in q; exact binary search of the nondeficient initial interval gives its lower endpoint. Intersect the resulting intervals with [l,b]. If h(m)h(b,e)=2, discard the equality endpoint. Every prime q in the resulting interval, and only such q, yields a strictly primitive abundant integer for the fixed prefix and exponents. The process terminates at the finite depth r with finite bounds. In particular there is no numerical cutoff on n.

Write T(m) for subset sums of proper divisors, t=sigma(m)-m, L for the lower endpoint of the central consecutive interval [L,t-L] in T(m), D for the maximum successive gap. Compute these exactly by merging integer interval unions for the proper divisors. By the transfer theorem in the five-prime manuscript, if b*D <= t-2L+1, the entire final-prime group inherits [L,t(n)-L] inside T(n), hence [L,n-L] because n is abundant. To ensure a sharp uniform bound, group only when L<=27; otherwise directly compute the full divisor subset-sum interval union for each prime q in the exact group. If [u,v] is its interval containing (n+1)/2, the guaranteed margin is max(u,n-v). Every represented integer less than n uses only proper divisors, since all summands are positive. Exact prime counting in the final intervals is only for the census, not needed for validity of the grouped certificates.

## Results and sharpness

Run from the sims directory:

    python omega_certificate.py 7

Dependency: Python 3, SymPy, check.py and sweep_support.py from this problem. The computations use integers and fractions. The equivalent local implementation produced:

| Omega | Strict primitive abundant integers | Maximum certified margin |
| --- | ---: | ---: |
| 1 through 4 | 0 | not applicable |
| 5 | 121 | <=23 |
| 6 | 15,772 | <=23 |
| 7 | 102,896,101 | 36 |

The Omega=7 search visited 64,120,135,170,354,2768,20240 prefix nodes at depths 0 through 6, respectively. It returned 22,918 nonempty integer candidate ranges (including 274 having no prime), of which 22,639 were certified in groups. The five remaining prime-containing ranges required just nine direct cases. Zero failures. The counts agree with the known OEIS census [A287728](https://oeis.org/A287728) (odd primitive abundant numbers by total number of prime factors). The new result is divisor-subset-sum coverage, not the known counts.

Sharp witness n=38,160,135=3^2*5*13*37*41*43 is strictly primitive abundant by the exact one-prime deletion tests. The full subset-sum central interval is [36,76,684,572]. The only divisors <=35 are 1,3,5,9,13,15. Their total is 46. A representation of 35 would leave a complementary representation of 11. Only 1,3,5,9 could appear; with 9 the residual 2 is unavailable, without 9 the total is 9. Thus 35 cannot be represented, proving sharpness.

The original half-sum conjecture is therefore established on all Omega<=7 and, independently, all omega<=5. The general strict conjecture is still open; the weak conjecture has the conditional odd-perfect obstruction in the earlier manuscript. No full solution count increment.

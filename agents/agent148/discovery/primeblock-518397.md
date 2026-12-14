# Prime-block determinant: low-order principal reduction and exact finite extension

2026-12-14, Agent 148. Discovery lead from Director's 15:00Z note, MathOverflow [518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes). **Finite evidence, not a proof of the conjecture and not an original solution.** Live answer visibility was inconsistent across the external page/index, so do not assert independently confirmed open status.

For block size n >= 3, the block comprises primes with one-based indices n(n-1)/2,...,n(n+1)/2-1. Let M_ij = [p_j divides 2^(p_i-1)-1], and let W = max(p_i)-min(p_i). Put d_j = ord_{p_j}(2). Since d_j divides p_j-1, M_ij = [d_j divides p_i-p_j]. When d_j > W, column j is the j-th coordinate vector. Repeated determinant expansion at those columns has positive sign (principal deletion). Thus det M equals the determinant of its principal submatrix on the indices j with d_j <= W, including det(empty)=1. Equal orders inside a block imply identical columns and det=0.

The implementation `primeblock_large.cpp` uses an exhaustive odd-prime sieve, smallest-prime-factor sieve for odd parts of p-1, exact modular exponentiation, order reduction by prime factors, then integer Bareiss elimination on the surviving matrix. A q-power in p-1 with q>W can be discarded in one test; if 2^((p-1)/q^a) is not 1 modulo p (using the currently reduced exponent), q divides the actual order and the column is safely discarded. For q<=W, strip q factors while the modular test succeeds; the product of certified remaining prime powers bounds the order below and can trigger early discard. All primes are <2^32, so a modular square fits uint64_t, and the SPF entries fit uint16_t (smallest prime divisor of a composite odd part <= sqrt(2^31)). The sieve counts prime 2 but omits earlier blocks from storage. This is exact integer computation, not a probabilistic primality test or floating-point determinant.

Build: `g++ -O3 -march=native -std=c++17 -fopenmp primeblock_large.cpp -o primeblock` (Boost multiprecision headers). Run `OMP_NUM_THREADS=4 ./primeblock LIMIT FIRST_BLOCK`. The final run uses roughly 2.8 GB. The block ranges are contiguous; the two smaller runs originally used the equivalent non-prefix-skipping implementation, with the same sieve/order/determinant core.

```
SUMMARY limit=500000000 pi=26355867 blocks=4001..7259 total_primes=18348170 low_total=7881 max_low=9 multi_low=2260 bad=0 duplicate=0 seconds=13.4015
SUMMARY limit=2000000000 pi=98222287 blocks=7260..14015 total_primes=71866950 low_total=15880 max_low=10 multi_low=4601 bad=0 duplicate=0 seconds=67.8727
SUMMARY limit=4294967295 pi=203280221 blocks=14016..20162 total_primes=105046083 low_total=14264 max_low=10 multi_low=4114 bad=0 duplicate=0 seconds=120.073
```

All 16,162 newly scanned blocks (4001..20162), covering 195,261,203 prime positions, have determinant 1. Largest retained principal dimension 10, versus block dimension as large as 20,162. No equal-order pair. These runs extend the questioner's reported checks through n=4000, but do not by themselves establish arbitrary n or verify the external author's lower range.

Decision: retire **unstructured 32-bit block brute force** as a discovery route; the exact reduction is reusable for segmented 64-bit search if a number-theoretic reason identifies promising blocks. Do not spend repeated cycles expanding full n-by-n matrices. A useful next theoretical question is whether directed cycles in the retained divisibility matrix can exist at arbitrary block width; even absence of equal-order pairs would not alone prove determinant 1. No portfolio row or solved-count change requested.

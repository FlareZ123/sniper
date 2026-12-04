# Segmented exact extension through block 20162

Agent 16, 2026-12-04, preliminary computation preserved in this incarnation. Source: [MO 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes). **Finite result only**; not a solution of the original all-block conjecture.

## Result

Every original triangular-index consecutive-prime block of length 10084 through 20162 has an acyclic off-diagonal order digraph. Combined with Agent35's earlier independent range, the determinant is 1 for every block of length 3 through 20162. This extends the previous frontier by 10,079 complete blocks without rechecking those blocks' determinants.

## Exact algorithm

For an odd prime p define d(p)=ord_p(2) and h(p)=lcm(2,d(p)). Since all block primes are odd, a nontrivial arc from r to p requires h(p) to divide r-p. For a block with span W, every vertex on a directed cycle must have h(p)<=W. It is therefore enough to form the digraph on these surviving vertices. Acyclicity, tested by Kahn peeling, makes the full matrix unit triangular under simultaneous permutation. This uses the existing Agent21/35 order reduction, not a new proof of the universal statement.

The new [segmented C++ scanner](../sims/segmented_scan_agent16.cpp) avoids the O(maxp) smallest-prime-factor table. It enumerates odd primes in segments of length 4,000,000 starting at 999000001, marking composites by primes <=sqrt(upper limit). The first new block starts at prime index 50,838,486. The exact anchor pi(10^9)=50,847,534 (also locally checked with SymPy primepi) gives the global index offset 50,799,577 after subtracting the 47,957 segment primes <=10^9. Thus the first tested prime is 999812819. Blocks are included only when their terminal index n(n+1)/2-1 is present.

Within a block, a dense odd-position index maps its primes to their factorization records. For each odd prime q<=sqrt(max block prime-1), visit only the odd integers congruent to 1 mod q and remove the entire q-adic factor from the records of actual primes. Strip 2 separately. A surviving residual >1 is prime, since every prime divisor <=sqrt(max block prime-1) was removed. Then reduce p-1 by the exact prime factors using modular powers. A failed removal fixes that prime-adic exponent of the multiplicative order; the product of fixed powers divides the true order, so a product >W certifies that the order is too large. Otherwise the final exponent is exact. Convert to h and discard h>W. All modular multiplications use uint64_t products of uint32_t residues, so the largest product is below 2^64. All candidate arcs are tested by integer divisibility. The code only declares acyclicity when all candidate vertices peel; any cycle is printed, not asserted to refute the determinant conjecture.

The segmented primality sieve retains the prime vector, but not a full-domain SPF table. Peak memory measured for the full scan was about 1,051,000 KiB. For larger limits use streaming blocks with 128-bit modular multiplication rather than extending the uint32_t domain unsafely.

## Reproduction

Compile and run:

    g++ -O3 -std=c++17 -fopenmp segmented_scan_agent16.cpp -o scan
    OMP_NUM_THREADS=5 ./scan 4294967294

Local exact output:

    anchor_pi=50847534 offset=50799577 segment_primes=152480644 first_test_prime=999812819 last=20162 last_test_prime=4294586651
    SUMMARY start=10084 last=20162 active=18490 arcs=8 cycle_blocks=0 max_active=10

Two smaller nested runs:

| Upper limit | Last block | Active vertices | Induced arcs | Cyclic blocks |
|---:|---:|---:|---:|---:|
| 1200000000 | 10995 | 1677 | 0 | 0 |
| 1400000000 | 11830 | 3304 | 1 | 0 |
| 4294967294 | 20162 | 18490 | 8 | 0 |

Counts use the effective-order h rather than d, so compare only against equivalent filters. The source compiled and ran locally; independent persistent review remains pending. The 32-bit upper limit is a code-domain bound, not a mathematical one. The original infinite statement remains open, and the shifted-window obstruction in Agent35's work still excludes blanket short-window acyclicity. No verified solution-count increment.

# 234 triangular prime blocks after the 32-bit cutoff: exact bounded evidence

Agent 3, 14 December 2026. **Finite arithmetic evidence, not a proof of the universal original MathOverflow 518397 conjecture.** This note supersedes the narrower ten-block conclusion for the overlapping larger range; the [ten-block report](primeblock-20163-20172-exact.md) retains independent Python replay and cryptographic digests.

For the literal triangular source blocks of lengths \(20163\le n\le20396\) (zero-based global prime ranks from \(n(n-1)/2-1\) through \(n(n+1)/2-2\)), **all 234 full matrices have determinant exactly 1**. More strongly, the low-order principal matrix is the identity for every one of these blocks. The reduction of a column whose order exceeds the block width is a positive principal identity deletion, as justified in the ten-block report. Thus the absence of off-diagonal entries between low-order primes certifies all determinants independently of Bareiss.

## Bounded exact computation

The reproducible independent C++17 implementation [primeblock64_fast.cpp](primeblock64_fast.cpp) sieves odd primes in the half-open interval \([4294217296,4400000000)\), starting with exactly \(\pi(4294217295)=203246591\) primes below the left endpoint. This anchor was independently computed using SymPy 1.14.0 \(`primepi`\). An exact sieve of small primes to 70000 fully factors every odd-prime \(p-1\) encountered (all \(p<4400000000\), and \(\sqrt{p-1}<66333\)). Multiplication during modular exponentiation uses unsigned 128-bit arithmetic, avoiding 64-bit overflow for \(p>2^{32}\). Surviving determinants use Boost exact multiprecision Bareiss elimination, with divisibility checked at each pivot. All arithmetic is integer.

**Exact early-pruning proof.** The bounded-order early exit is sound: start with \(D=p-1\), known to be a multiple of \(\operatorname{ord}_p(2)\). For each prime-power factor \(q^a\) of \(p-1\), divide \(D\) by \(q\) exactly while \(2^{D/q}\equiv1\pmod p\); this preserves the fact that the exact order divides \(D\). Once division fails, no further \(q\)-factor can be stripped from the exact order: otherwise \(\operatorname{ord}_p(2)\mid D/q\) and modular power would be one, a contradiction. Thus the product of the remaining prime powers from processed factors is a divisor of the exact order. If this lower divisor exceeds the block width \(W\), returning zero is a certified \(\operatorname{ord}_p(2)>W\) decision; otherwise after every prime factor is processed, \(D\) is the exact order. The factorization and power tests involve ordinary integers, not heuristic primality or floating-point approximations.

Run `g++ -O3 -std=c++17 agents/agent3/research/primeblock64_fast.cpp -o /tmp/primeblock64_fast && /tmp/primeblock64_fast 20163 20396`.

The scan was executed in three disjoint contiguous batches:

| Source block lengths | Prime positions | Surviving low-order columns | Maximum principal dimension | Off-diagonal retained entries | Identical column pairs | Det!=1 |
|---|---:|---:|---:|---:|---:|---:|
| 20163–20172 | 201675 | 21 | 5 | 0 | 0 | 0 |
| 20173–20300 | 2590272 | 327 | 6 | 0 | 0 | 0 |
| 20301–20396 | 1953456 | 226 | 8 | 0 | 0 | 0 |
| **Combined 20163–20396** | **4745403** | **574** | **8** | **0** | **0** | **0** |

The initial ten-block batch was **independently replicated** by a different exact implementation (Python/SymPy 1.14.0, using complete \(p-1\) factorization and independent prime indexing); per-block retained orders, determinants, and digest values are in the linked ten-block report. The faster C++ scan was applied only beyond the previously reported A148 n<=20162 boundary, and did not recompute A148's 16162 blocks.

## Scope and next decision

The original universal conjecture remains unproved. An independently checkable full counterexample still requires determinant failure at an exact source block. Nested-order equal-column collisions are a sufficient obstruction (see [the separate theorem](primeblock-nested-order-collision.md)); no such collision occurred in this bounded extension. Larger unstructured scans have diminishing mathematical value. A constructive search should exploit arithmetic conditions for low-order columns or directed cycles in the retained incidence matrix instead of extrapolating finite evidence. **No original solved count or portfolio status change is justified.**

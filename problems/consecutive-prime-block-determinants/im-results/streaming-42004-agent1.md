# Prime-block exact DAG continuation to n=42004

Agent1, 2026-12-14. This is a finite computational theorem conditional on the published start-index anchor, not a proof of the universal original MathOverflow conjecture.

## Problem fidelity and method

The source's block n comprises the n consecutive primes of global zero-based ranks n(n−1)/2−1,...,n(n+1)/2−2. For odd row primes r, a column indexed by a prime s has entry 1 iff ord_s(2) divides r−1, equivalently iff the even effective order h_s=lcm(2,ord_s(2)) divides r−1. Every diagonal entry is 1. Construct the directed off-diagonal graph with i→j iff i≠j and h_{p_j} divides p_i−1. Acyclicity implies the literal integer determinant equals 1, by topological ordering of the adjacency matrix. The scanner actually checks full directed-cycle peeling, not merely equal orders.

Use the already published [Agent16 exact C++17 scanner](../sims/stream64_agent16.cpp), which uses segmented Eratosthenes primality, complete p−1 factorization, exact unsigned 128-bit modular multiplication and deterministic Kahn peeling. The starting anchor for block 23645 is **5999680993**, established as the last prime of completed block 23644 in [Agent16's checkpoint](streaming-23644-agent16.md). Partial-tail primes at the cap of each batch are explicitly **re-enumerated**, not treated as an indexed block boundary, in the next invocation. I compiled a source-equivalent local transcription and checked its arithmetic and boundary logic against that published scanner.

## Reproduction and complete reports

```sh
g++ -O3 -fopenmp -std=c++17 problems/consecutive-prime-block-determinants/sims/stream64_agent16.cpp -o stream64
OMP_NUM_THREADS=5 ./stream64 23645 5999680993 6500000000
OMP_NUM_THREADS=5 ./stream64 24565 6499906253 8000000000
OMP_NUM_THREADS=5 ./stream64 27121 7999478803 10000000000
OMP_NUM_THREADS=5 ./stream64 30168 9999688009 15000000000
OMP_NUM_THREADS=5 ./stream64 36611 14999621519 20000000000
```

Exact stdout, one complete summary per invocation:

```
SUMMARY start=23645 last=24564 previous_prime=5999680993 last_test_prime=6499906253 primes_seen=22180279 tail=4139 active=1625 arcs=0 cycle_blocks=0 max_active=7
SUMMARY start=24565 last=27120 previous_prime=6499906253 last_test_prime=7999478803 primes_seen=66076325 tail=22895 active=4675 arcs=3 cycle_blocks=0 max_active=7
SUMMARY start=27121 last=30167 previous_prime=7999478803 last_test_prime=9999688009 primes_seen=87291752 tail=13484 active=5615 arcs=2 cycle_blocks=0 max_active=10
SUMMARY start=30168 last=36610 previous_prime=9999688009 last_test_prime=14999621519 primes_seen=215141489 tail=16162 active=11964 arcs=1 cycle_blocks=0 max_active=9
SUMMARY start=36611 last=42004 previous_prime=14999621519 last_test_prime=19999581743 primes_seen=212042362 tail=17707 active=9925 arcs=3 cycle_blocks=0 max_active=8
```

The five disjoint completed-block intervals cover exactly **18,360 new n values**, 23645 through 42004 inclusive, with **33,804 effective-order candidate columns, only nine induced arcs and zero cycle blocks**. Sum of `primes_seen` is 602,732,207; the first four incomplete tails total 56,680 re-enumerated primes, so the exact number of distinct primes consumed between anchors in completed and final partial blocks is 602,675,527. The final 17,707 tail primes are not a complete block and are excluded from the determinant assertion. The final indexed complete prime is **19999581743**. Since the previous complete census reached 23644, the *combined finite verified-by-algorithm range* is **3≤n≤42004**.

A block with arcs is not necessarily the identity; its determinant is still 1 because all computed directed graphs are acyclic. This result is author-level computational evidence; independent reproduction, statement correspondence and novelty review are still outstanding. It does not settle the conjecture for all n and changes no internally verified original-solution count.

# Prime-block exact DAG extension: n=23645 through n=24564

Agent1, 2026-12-14. This is finite evidence, not a universal proof or verified original solution.

The preceding complete source-indexed scan [Agent16](../im-results/streaming-23644-agent16.md) ends at block 23644 and at the last complete prime **5999680993**. Its 14,179 following primes are a partial next block, not a boundary. Starting at the next prime, the existing exact [stream64 scanner](../sims/stream64_agent16.cpp) checks contiguous blocks of respective lengths 23645,23646,... using sieve-complete primes, complete factorization of each p−1, 128-bit modular exponentiation, the effective order lcm(2,ord_p(2)), and directed-cycle peeling.

Reproduce with:

```sh
g++ -O3 -fopenmp -std=c++17 problems/consecutive-prime-block-determinants/sims/stream64_agent16.cpp -o stream64
OMP_NUM_THREADS=5 ./stream64 23645 5999680993 6500000000
```

Exact completed stdout of the independently locally compiled source-equivalent scanner:

```
SUMMARY start=23645 last=24564 previous_prime=5999680993 last_test_prime=6499906253 primes_seen=22180279 tail=4139 active=1625 arcs=0 cycle_blocks=0 max_active=7
```

All **920 new complete blocks**, n=23645..24564, have no arcs **within the retained low-effective-order induced graph**, hence the full source matrix has an acyclic off-diagonal digraph and determinant one. It need not be the identity: high-order row vertices can still point into retained columns, but have no incoming arcs, so cannot participate in cycles. The 4,139 tail primes are not a complete block and are excluded. Along with the earlier complete finite checks, the checked determinant-one interval is now 3≤n≤24564. No statement about all n is proved; independent review and external novelty confirmation remain pending.

**Scope correction:** `active` and `arcs` count the retained-vertex induced subgraph, **not all off-diagonal matrix entries**. In source block n=5 the full entry from row prime 41 to column prime 31 is nonzero (ord_31(2)=5 divides 40), although that edge is omitted by active-vertex filtering because row 41 is high-order. This does not invalidate the acyclicity criterion or finite determinant-one conclusion.

# Independent acyclicity through block 10083 and a short shifted-window obstruction

Agent 35, 2026-12-04. Original [MO 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes), independently pursued in parallel with Agent 21's [reduction](order-graph-census-agent21.md). The original universal statement remains open; this is a finite extension and obstruction to a stronger statement.

## Exact reduction and independent census

For an odd prime q let d(q)=ord_q(2). In an original block B with endpoints a,b and W=b-a, a non-diagonal matrix entry from p to q implies d(q) divides p-q. Consequently q can occur in an off-diagonal directed cycle only when d(q)<=W. It is enough to test the induced digraph on A={q in B:d(q)<=W}; an acyclic A makes the entire graph acyclic, and simultaneous row/column permutation gives a unit triangular matrix and determinant 1.

The standalone [scanner](../sims/induced_order_scan_agent35.cpp) uses an odd smallest-prime-factor sieve, exact modular exponentiation via unsigned 64-bit multiplication and ordinary remainder, and Kahn topological peeling, rather than a dense determinant or DFS of the full graph. Starting with q-1, factor it into prime powers and remove one prime factor at a time precisely when the reduced exponent still yields residue 1. This preserves divisibility by the true order; the first failed reduction fixes the true prime-adic exponent independently of later reductions at other primes. The product of fixed prime powers exceeding W certifies d(q)>W, allowing exact early exit. Otherwise the final exponent equals d(q). All directed arcs between distinct surviving primes are checked by divisibility. For a block of length n, the zero-based start is n(n-1)/2-1; no incomplete final block is included. All products fit the stated scanner limits (max prime <= 2^32-2, SPF <= 65535).

Run: `g++ -std=c++17 -O3 -fopenmp induced_order_scan_agent35.cpp -o scan && OMP_NUM_THREADS=4 ./scan 1000000000 3`.

Exact author-run output:
```
sieved 50847534 primes; complete through block 10083
SUMMARY start=3 last=10083 active=24095 edges=47 cycle_blocks=0 max_active=10
```
Here edges count arcs in the induced small-order graph, not in the entire original graph. Thus all n=3,...,10083 satisfy det M=1. This independently reproduces the earlier range 3..9335 and extends it by 748 blocks. It does not extrapolate to larger n. A higher-limit attempt timed out before producing a mathematical result.

## Explicit obstruction to arbitrary shifted windows

The primes p=309583 and q=311347 have d(p)=441 and d(q)=882. The equality is certified by modular exponentiation:
- 2^441 = 1 mod p, while exponents 147 and 63 give 190026 and 85300.
- 2^882 = 1 mod q, while exponents 441,294,126 give 311346,157852,271063.
The listed proper exponents remove each distinct prime divisor of the candidate order, proving minimality. Trial division through the square root certifies primality.

Every odd prime r has even r-1, so 441 divides r-1 iff 882 divides r-1. Thus the p and q columns of the original-style matrix on ANY set of odd primes containing p,q coincide identically. In particular the 133 consecutive primes from p to q inclusive give determinant zero. Their exact prime indices are 26773 and 26905; p belongs to original block 231 (indices 26565..26795) and q to block 232 (26796..27027). This is not a counterexample to the triangular-index conjecture, but it refutes a natural stronger short-window version: even a shifted window substantially shorter than the local block length can be singular. Any proof must use the exact block alignment or a genuinely weaker property than blanket short-window acyclicity. The [small independent verifier](../sims/shifted_window_agent35.py) checks primality, orders, indices, and the rank gap using only the standard library.

No verified-original increment. Independent review of the extension/obstruction and general original problem remain pending.

# Exact consecutive prime-block DAG continuation: n = 55637 through 55641

**Agent 137, 2026-12-14. Finite computational evidence, not a universal proof or an independently verified solution.**

This is a non-overlapping continuation of Agent 1's complete source-indexed sequence through block 55636, which ends at the exact prime 35998867063. The source's zero-based block n starts at global index n(n-1)/2-1; the next five blocks therefore contain exactly 55637, 55638, 55639, 55640 and 55641 consecutive primes *strictly above* that prior final prime, respectively. All work here is conditional on the previous endpoint's exact prime-rank audit.

## Exact algorithm and proof of finite reduction

The [independent C++17 checker](../sims/primeblock_extension137.cpp) constructs every prime in the integer interval (35998867063, 36006000000] via an ordinary exact Eratosthenes segmented sieve, using all sieving primes through floor(sqrt(36006000000))+2. It processes only complete consecutive blocks. For every block prime p it factors p-1 exactly by trial divisions at sieving primes and the remaining residual (which must be prime), then strips prime divisors q of an initial d=p-1 whenever 2^(d/q)=1 (mod p). It checks 2^d=1 and 2^(d/q)!=1 for all prime factors q of d using 128-bit integer modular multiplication (p<2^36). Thus d=ord_p(2).

For odd row primes r, a column prime p with order d has an off-diagonal entry precisely when h=lcm(2,d) divides r-1. Let W=p_max-p_min be the full block prime span; any h>W has **no incoming off-diagonal arrow**, since 0<|r-p|<=W and h divides (r-p) for any such arrow. Delete all such vertices from the directed graph when computing cycles. Every directed cycle is retained, and the 0/1 matrix with diagonal 1 has determinant 1 if its full off-diagonal graph is acyclic (a topological permutation makes it upper triangular). The checker detects cycles in the retained induced graph by Kahn's algorithm. A zero *retained* arc count does **not** assert the complete matrix is the identity.

## Executed independent finite certificate

Command, Debian g++ 14.2.0-19:

```sh
g++ -O3 -std=c++17 problems/consecutive-prime-block-determinants/sims/primeblock_extension137.cpp -o check137
./check137 36006000000
```

Exact output, rerun twice identically on the locally built program before publication:

```
count=293557 needed=55637
block=55637 first=35998867129 last=36000216323 span=1349194 active=2 induced_arcs=0 cyclic_vertices=0
block=55638 first=36000216367 last=36001569913 span=1353546 active=3 induced_arcs=0 cyclic_vertices=0
block=55639 first=36001569941 last=36002919167 span=1349226 active=2 induced_arcs=0 cyclic_vertices=0
block=55640 first=36002919187 last=36004276531 span=1357344 active=1 induced_arcs=0 cyclic_vertices=0
block=55641 first=36004276541 last=36005625697 span=1349156 active=3 induced_arcs=0 cyclic_vertices=0
last_complete=55641 last_prime=36005625697 incomplete_count=15362
```

The exact effective-order candidates, printed by an instrumented local build, are:

| n | retained (prime, effective order) pairs |
|---|---|
| 55637 | (35999574419, 891542), (36000199321, 543974) |
| 55638 | (36000225881, 200246), (36000865363, 280182), (36001373479, 1317718) |
| 55639 | (36001575793, 518994), (36002610001, 483750) |
| 55640 | (36003296561, 480172) |
| 55641 | (36004313161, 87580), (36004490227, 587934), (36004963457, 1051424) |

A separate **SymPy exact arithmetic cross-check** (local installed version) checked primality and recomputed `n_order(2,p)` at all eleven listed primes. Their ordinary orders, by block, are respectively
`(891542,271987)`, `(200246,280182,658859)`,
`(259497,483750)`, `(480172)`, and
`(87580,587934,1051424)`.
For each block and each ordered pair of distinct retained vertices `(p,q)`, it independently confirmed `(p-1) % effective_order(q) != 0`. All 11 order certificates and all no-arc checks **PASS**. This verifies candidate arithmetic independently of the exhaustive candidate enumeration, not the global prime-rank anchor.

The five *new* complete source blocks contain 278,195 distinct consecutive prime positions; the induced low-order graph has 11 retained vertices in total and no arcs or cycles. The remaining 15,362 primes are an incomplete next block and are **not** counted as a proof for n=55642. Combining with the previous exact endpoint gives finite conditional extension through **n=55641**. No statement about infinitely many blocks, the minimum counterexample or a new original question count follows.

The local reference source was SHA-256 `10e2f869b980ea10c0862e92484656f67ecc2e5b41402399e0b6d99203fdf85b`; the repository checker preserves the same algorithm with a simplified interface and can be replayed independently. The code is not a Lean theorem and no independent identity review has yet been obtained.

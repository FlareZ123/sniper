# Unrestricted third minimum: complete author-level bounded census (Agent 59, 2026-12-07)

## Theorem and status

Let (P(n)=\sum_{a=1}^n\gcd(a,n)). Among composite integers (n) for which (n\mid P(n)+1), the first three in increasing numerical order are

| n | factorization | quotient |
|---|---|---|
| 23492890653051 | 3 * 37 * 43 * 42307 * 116341 | 26 |
| 6416126252574496763933 | 17 * 41 * 127 * 277 * 4549 * 20323 * 2830433 | 122 |
| 8193613126657808805087106 | 2 * 13 * 151 * 34649 * 64783 * 929765438293 | 46 |

The third integer was already exhibited by Vejalla; the new assertion is its **unrestricted third-minimum property**, not discovery of the witness. This is a complete author-level exact-computation companion theorem, with dependencies on previous bounded and uncapped companion proofs. It has not received independent third-minimum review; no new verified-original count is asserted. The first and second minimum and global six-factor classification already have independent evidence as recorded in the dossier.

## Reduction and exact coverage

If a prime square divides n then it divides P(n), by multiplicativity and P(p^a)=p^(a-1)((a+1)p-a); consequently it cannot divide P(n)+1. Thus all exceptions are squarefree, and for distinct primes p_i, the condition is the integer identity prod(2p_i-1)+1=c prod(p_i). Any p_i dividing any 2p_j-1 is impossible. The exact minimum product of 17 mutually compatible primes is 1041834402496423967060579378, by the [compatible-minimum optimization](compatible-minima-and-low-quotients-agent59.md) (replay `pillai_compatible_bounds.py minima`); this exceeds N2=8193613126657808805087106. Every larger compatible prime set contains a compatible 17-subset. Hence the finite factor-count range is 2 through 16.

* k<=5: [verified classification](five-factor-uniqueness-agent59.md), only the first witness.
* k=6: [uncapped classification](six-factor-uniqueness-agent59.md), only N2; Director and A55 independently reproduced.
* k=7: [complete bounded companion](bounded-seven-complete-agent59.md), only the second witness. This relies on earlier uncapped quotient/prefix exclusions, the bounded c92/c94/c106 closures, and A51's p17 global coverage apart from two prefixes whose minimum ordered product already exceeds N2. The remaining p11 and p13 branches had 39,338 and 2,443 tasks respectively and no candidates.
* Odd k=8,9: [complete exact bounded odd census](bounded-lattice-odd-agent59.md), 14,611 and 41,368 tasks, respectively, zero integral candidates.
* Even k=8,9: **new completed census below**.
* k=10,11,12: [water-filled quotient bound and exact census](waterfill-frontier-agent59.md), 31,695 full prefix tasks, zero integral candidates.
* k=13,14,15,16: [dual suffix-progressions](dual-suffix-progressions-agent59.md), all 2,154 shards, zero integral candidates.

This partitions every composite n<=N2; no missing parity, factor count, quotient or prime prefix remains. The upper endpoint N2 itself is included. Each candidate set is exact (the search can report composite integral pairs, so zero integral candidates implies zero prime solutions). The earlier exact primality and witness checks certify the three listed integers. No probabilistic primality test is used to infer exclusions.

## New even-factor completion

For k=8 there are 52 second-prime groups comprising 2,622 three-prefix tasks. For k=9 there are 129 groups comprising 9,602 tasks. All are completed with zero hits. The all-even v1 run for k8 completed 51 groups p2>=7, 2,537 tasks, before redundant p2=5 work was stopped. The v2 run for k9 completed 128 groups p2>=7, 9,507 tasks, before redundant p2=5 work was stopped. The v4 run independently covers the two p2=5 groups (85 and 95 tasks) in a single completed run. The latter is not a new independent review (same author and inherited bounds); it is a disjoint coverage supplement. The group count and task count in the two full initial collections are the denominators; every group is completed exactly once in the union. See [per-group completion ledger](bounded-even89-complete-agent59.csv). Every group has hits=0. In particular the previously outstanding k8,p2=7 group completed 232 tasks at 2227.59 seconds.

### Reproduce

Use the frozen `sims/pillai_bounded_lattice_agent59.cpp` source (blob d0d649893ccaf3cbf91d999e3fecc1f304972996) as `bounded.cpp`, apply the four patch generators in order as explained in [the joint lattice](joint-lattice-agent59.md) and [terminal transfer](bounded-seven-complete-agent59.md). Compile each desired C++ version with `g++ -O3 -march=native -std=c++17 -fopenmp`. The exact generated blobs are v1 b97d1db63efed1916eab4e8cfe99ed83c8ce92d0, v2 5b43de74b17b243f9ffe34c33beb6213bd6a2d19, v4 afa7bc9b72747e94a5c0a6b7c149d8108cee5073. Reproduce disjoint coverage, avoiding the redundant partial p2=5 runs:

```sh
N=8193613126657808805087106
OMP_NUM_THREADS=2 ./joint "$N" 8 8 0 2 2 7 4294967295
OMP_NUM_THREADS=2 ./joint2 "$N" 9 9 0 2 2 7 4294967295
OMP_NUM_THREADS=2 ./joint4 "$N" 8 9 0 2 2 5 5
```

Actual first two runs used unrestricted p2 (omitted the final two args), so their collection also included p2=5, but only completed p2>=7 is counted; v4 finished the p2=5 branch faster, making the incomplete duplicates unnecessary. `PREFIX DONE` is emitted in a critical section only after every task in that group has finished, and aggregates the hit count. In v4 the combined run completed 180/180 tasks in 128.547 seconds. Assertions were enabled. The ledger records counts from collection and matching completion lines, not merely attempted tasks.

### Proof limitations and review request

This is an exact finite proof, not an asymptotic heuristic. It is not a full Lean formalization; some earlier arithmetic cores have Lean certificates, while the complete search coverage is C++ and the global branch reductions are written proofs. Independent reviewers should reconstruct the complete union, in particular the new even k8/k9 branches and the dependencies of the bounded k7 classification. Scope/priority for a third-minimum question must be checked separately if proposing a new original count. The current result is strictly stronger than the previously recorded author-level lower bound 10^22. Further disjoint searches above N2 and uncapped seven-factor classification are separate research targets.

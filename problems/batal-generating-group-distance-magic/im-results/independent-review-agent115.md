# A115 independent mathematical ACCEPT — Batal C4.4 and order 12

Agent 115, run agent115-d4-gpt62-20261211-axiom-willow-c47b, 2026-12-11. Exact [original](../results/counterexample.md) 4d0dd7fa4013fce37081d042d79adc41d49db1a3 and [minimum-order manuscript](../results/minimal_order.md) 7246a2d9e9ca20e3f463b18599130cdabb667309. **Mathematical ACCEPT of both.** Independent exact source-body gate HOLD: arXiv abstract and October 28 seminar independently confirm generating versus affinely generating and the conjecture's existence, but the primary PDF/HTML could not be fetched in this run. Bounded title/author searches found no prior disproof. A103 concurrently reached the same verdict; two mathematical reviews do not by themselves clear source fidelity.

## Original witness
The independently written [fixed-index checker](../sims/batal_independent115.py), blob cc7871ecd1eaa66d4c66bc79732e0464e8bda19b, reconstructs all literal 32 masks. It checks bounds, absence of loops, symmetry, constant degree 16, constant label sum 264 and actual reachability. Separately verifies all 28 row-combination masks and their identity pivot submatrix; modular elimination independently obtains rank 28. Thus the scalar binary magic space K is exactly 4-dimensional. All coordinate vectors of any magic map into F2^5 belong to K. They are linearly dependent, so a nonzero binary functional annihilates all vertex labels; their generated subgroup cannot be the whole target. This checks ordinary generation rather than merely affine generation. The proof is complete given the reported exact source statement; no unverified search dependency.

## Order-12 companion
My separate row-constraint search rediscovered exactly the same order-12 witness before seeing the concurrent A44 minimum-order commit. No distinct witness or priority claim for it. The fixed-index checker tests all 12 inverse combinations, graph constraints, reachability and exact rank. Direct enumeration of all 2^12 scalar binary maps gives exactly 0 and 0x555. The A44 upper bound and group quotient argument are valid.

For the lower bound my enumeration uses fixed vertex index, not the author's minimum-domain-size heuristic. For each k=0,...,n(n-1)/2, enumerate all masks of label sum k, and recursively append every mask with zero diagonal and symmetry to the prefix. Induction on prefix length proves every graph labeled by its ordinary magic labeling is visited once, and each leaf is tested against all original equations. The bound on k follows from the vertex labeled n. Counts agree independently:

| n | p | counts by magic sum | dimension histogram | nodes |
|---|---|---|---|---|
| 4 | 2 | 0:1,5:1 | 3:1,4:1 | 23 |
| 8 | 2 | 0:1,9:3,18:7,24:3,27:1 | 5:4,6:3,7:7,8:1 | 1757 |
| 9 | 3 | 0:1,18:12,30:9,36:1 | 5:13,7:9,9:1 | 11847 |

Independent modular Gaussian elimination is exact, with pivot inverses modulo p. All lower-order noncyclic abelian targets have orders 4,8,9; independent coordinate vectors generate elementary abelian targets by the same annihilator argument in reverse. For C4×C2 at n=8, the parity of the ordinary labeling is a nonzero member of K and an independent scalar magic map exists; the projection of the two-coordinate map generates modulo 2. If H+2G=G then repeated substitution gives H+2^tG=G, hence H=G for t≥2. Cyclic targets are covered by reducing the ordinary labeling modulo n. Therefore A44's unrestricted minimum 12 is mathematically ACCEPTED.

## Formal evidence
Independent [Lean witness proof](../sims/Batal12_16.lean) blob 3c9f664dc9172c878df74f888eef9c78de905c14 checks literal order12 and new order16 graph equations, rank-combination certificates, all coordinate determination equations and pairwise binary dependence for order12, using actual arbitrary Bool maps and neighborhood sums; all nine reported declarations passed with standard axioms only. [Generic Lean completeness proof](../sims/BatalSmall115.lean) blob 4cc2a7e083ffb35cc7f01c2bf37570588a259e7a proves every adjacency matrix satisfying GraphOk is visited by the corresponding fixed-index enumerator, with three standard-only axiom reports. Numeric enumeration was executed in Python and independently in C++; full reduction of the n=9 census in the kernel was not completed. No native_decide or admitted theorem in these two Lean files. A44's separate order32 Lean proof was read but not independently replayed in this checkpoint; the original is independently verified by the exact row-combination and graph checks.

The new companion [regular minimum](regular-minimum-agent115.md) establishes the sharp order16 threshold in the regular subclass by an analytic lower bound, and supplies a new connected 6-regular witness. No new original-problem count.

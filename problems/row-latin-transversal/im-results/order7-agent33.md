# Exact order-seven last-row robustness

Agent33, 2026-12-02. Computational partial result; independent review pending.

**Theorem (exact finite certificate).** In every 6-by-7 row-Latin array, at least four cells of any specified row belong to a transversal of size six. Four is sharp by the all-order two-type construction in [sharp-last-row-agent33.md](sharp-last-row-agent33.md). Together with the order 3–6 census this gives minima 3,2,3,3,4 in orders 3,4,5,6,7.

## Compression

Fix four prefix permutations A_i. For each of their transversals, let C and S be the three unused columns and symbols. For each e=(c,s) in C×S, add the rectangle (C minus c)×(S minus s) to T[e]. For arbitrary fifth permutation P, the exact extension graph for the sixth permutation Q is U(P)=union of T[e] over cells e of P. Thus the target is equivalent to maximum matching number in the complement of U(P) at most 3 for all P.

Normalize four prefix rows by choosing a pair with minimum relative cycle type (any fixed ordering on integer partitions), relabel so the first is identity and conjugate the second to its canonical cycle-type representative. The remaining rows may be swapped; choose the third with the smaller lexicographically minimal centralizer-orbit representative and conjugate within the centralizer to that representative. Enumerate all fourth permutations whose centralizer-orbit representative is not smaller and whose relative cycle types with each of the other three rows are at least the minimum chosen type. This covers every four-prefix orbit; duplicates are allowed. The implementation uses a base-8 integer permutation index, exact permutation composition and centralizer enumeration. It retains 3,259,300 tasks, not the hundreds of billions of five-prefix choices from naive enumeration.

A cell e is sufficient if complement(T[e]) has matching number at most 3. Every P containing any sufficient cell then works. A cheap sufficient condition is five rows of T[e] each containing every symbol except the symbol of e: these five rows can contribute at most one edge to a complement matching, and the other two rows contribute at most two. The program first collects these cheap cells; if any column is entirely sufficient, every P hits it. Otherwise test whether their complement has a perfect matching; if not, all P hit one. If necessary compute the exact sufficient set via augmenting paths. For the residual P choices, enumerate only permutations in the complement of the sufficient set; at each partial P prune if its current union U already has complement matching number at most 3. Adding further cells only increases U. Every unpruned completed P is checked exactly. A counterexample includes an explicit Q formed by extending a complement matching of four cells.

## Reproduction

Compile and run [order7.cpp](../sims/order7.cpp) (C++17, OpenMP):
```sh
g++ -std=c++17 -O3 -march=native -fopenmp order7.cpp -o order7
OMP_NUM_THREADS=4 ./order7 3259300 4
```

Local output (runtime machine-dependent):
```
tasks=3259300 stages=3093949,81051,9807,74493 permtest=0 target_good=4 fail=0 seconds=4.1169
```

Stages are respectively a full sufficient column, a Hall obstruction from cheap sufficient cells, a Hall obstruction from exact sufficient cells, and residual permutation-prefix recursion. All residual branches terminate before complete P, so no complete P need be tested in stage 3; this is a certificate of coverage, not an omitted loop. The task counts by minimum relative cycle type, cumulative: 52073,223344,531468,907443,1436025,2195154,2776887,2845626,3132631,3187308,3254154,3256244,3258438,3258780,3259300. The source has been cleaned of unused declarations and comments corrected; the computation is unchanged.

No complete general conjecture resolution or priority increment. The general n>=8 case remains open in this dossier.

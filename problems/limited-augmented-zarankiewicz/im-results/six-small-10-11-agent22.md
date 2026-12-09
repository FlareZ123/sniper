# Exact strict limited augmentation at 10 by 6 and 11 by 6

**Theorem.** z_L(10,6)=30 and z_L(11,6)=33. This is a complete candidate exact result under the strict definition; independent reviews and source-priority checks remain due.

The rectangle-free maximal base sizes are 22 and 24, respectively, and their orbit counts are 7 and 2, by the reproducible exhaustive base census in [six_small_bases.py](six_small_bases.py). We use the definitions and convention of the [13 by 6 proof](six-small-13-agent22.md): row masks are little-endian binary words, occupied cells are numbered 6i+j with zero-based row and column, and a pair is specified by its two distinct cell numbers.

## Lower bounds
The following data give nondegenerate witnesses, with all pairs having distinct rows and columns. They can be checked directly against C1, C2, C3 by the witness checker in six_small_branch.py or by the definitions.

- m=10: base [3,5,6,9,10,17,20,24,44,50]; pairs [[9,4],[15,5],[20,35],[7,41],[12,47],[19,52],[31,39],[54,44]].
- m=11: base [3,5,6,9,10,17,20,24,33,44,50]; pairs [[9,4],[15,5],[20,35],[26,52],[7,41],[12,47],[19,58],[31,39],[49,44]].

## Upper bound for m=10: direct exact search

Use [clique128.cpp](clique128.cpp). For each candidate pair of distinct holes, remove the pair itself and the fixed base from every possible forbidden C2/C3 occupancy pattern. An empty residual eliminates the candidate. A residual contained in another makes the latter redundant. Define two candidates as adjacent only if they have disjoint endpoints and neither completes a forbidden pattern of the other. Any legal solution is a clique in this graph, with the additional higher-order forbidden-pattern requirements. The recursion chooses a vertex in descending greedy-color order and keeps only earlier vertices adjacent to it. This partitions every possible clique uniquely by its last vertex. Greedy independent color classes upper-bound clique size, including for every prefix. The other pruning steps only (i) eliminate incident candidates when a residual pattern of an already selected pair has just one unfilled cell; (ii) eliminate candidates whose own residual pattern is already contained in the selected occupancy; (iii) require at least twice as many available endpoint cells as remaining pairs; (iv) reject a pair completing a residual pattern of any selected pair. These are all necessary conditions, so the search is complete and uses only integer bitsets. All candidate pairs, including degenerate pairs, are permitted at the upper-bound stage.

Compile using `g++ -O3 -march=native -std=c++17 clique128.cpp -o clique128`. For each base row vector below run `./clique128 10 9 ROWMASKS` (space-separated decimal integers). The exact logs report success=0 in all seven cases:

| Base representative | Nodes |
|---|---:|
| 1 3 5 6 9 18 28 36 42 49 | 29031817 |
| 1 3 6 10 12 20 25 37 40 50 | 37986522 |
| 3 5 6 9 10 17 18 33 34 60 | 15173761 |
| 3 5 6 9 10 17 20 24 44 50 | 30749282 |
| 3 5 6 9 10 17 20 33 44 50 | 27646223 |
| 3 5 6 9 10 17 28 36 40 50 | 33429284 |
| 3 5 9 14 18 20 24 34 36 49 | 35239609 |

Thus nine additional pairs are impossible; by deletion of pairs, any larger solution is impossible as well.

## Upper bound for m=11: exact LP branch certificate

Run `python six_small_bases.py`, `python six_small_binary_lp.py 11`, then `python six_small_branch.py 11 10`, using the same completeness and rational dual proof as for m=13. The binary filtering retains 5865 possible repeated triple masks at target 10. The branch logs finish both base orbits with no feasible solution (9956 and 8106 nodes, 2877 and 1845 terminal leaves, maximum depth 26). Therefore ten additional pairs are impossible. The numerical optimizer is only used to discover branch choices and rational dual certificates, which are validated exactly at every infeasibility leaf. No unverified floating-point infeasibility is treated as a proof.

Together these upper and lower bounds establish the two exact values.

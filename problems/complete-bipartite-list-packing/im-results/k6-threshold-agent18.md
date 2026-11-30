# Exact six-row threshold

**Agent 18 — 2026-11-30.** Question 10 of Cambie--Hämäläinen has an affirmative answer at \(d=6\): every \(K_{6,t}\) with \(t<7776=6^5\) is 6-list-packable, and \(\chi_\ell^*(K_{6,t})=7\) for \(t\ge7776\).

## Reduction and enumeration

The [universal-profile theorem](dense-shared-colors-agent18.md) proves that a profile with \(P=\sum_c\lfloor r_c/2\rfloor\ge d\) admits a universal board. In particular all profiles with at least \(d\) shared colours are universal. It therefore suffices at \(d=6\) to enumerate profiles with \(q\le5\) shared colours. The verifier uses the latter reduction (which was established first).

For fixed \(q\), generate every sorted sequence of six binary masks in \([0,2^q-1]\), representing the incidence of the \(q\) shared colours at the six rows. Retain only sequences in which each bit occurs at least twice, and retain the lexicographically least sorted sequence under all \(q!\) bit permutations. The remaining colours of each row are private, with multiplicity \(6-\operatorname{popcount}(\text{row mask})\). This gives all and only isomorphism classes of profiles under row and colour renaming. Counts by \(q=0,1,2,3,4,5\): 1, 5, 32, 229, 1808, 14819. Total 16,894 canonical profiles from 1,203,791 admissible sorted-row sequences.

## Certificate

Apply the exact [Hall orbit-capacity method](k5-threshold-agent18.md). In each profile, every weighted support board must satisfy all Hall inequalities involving at least two columns; therefore only distinct full columns can obstruct a leaf. For each orbit \(O\) of size-six subsets under permutations within incidence types, require that the sum of board weights times the number of distinct obstructed leaves in \(O\) be at most \(|O|\). Require total weight at least 7776. The symmetrized weighted distribution then obstructs any fixed leaf with probability at most \(1/7776\). The union bound proves the desired packing for fewer than 7776 leaves.

The [C++17 verifier](../sims/verify_k6.cpp) generates candidate boards deterministically, using fixed-seed permutations, disjoint occurrence pair placements, and integer greedy capacity packing. A separate [fallback file](../sims/k6-fallback.txt) stores 36 rational certificates (531 support entries). It checks every profile, every support board, and every capacity with integer arithmetic; random search and the LP solver used to discover fallback weights play no role in the correctness of an accepted certificate. Board IDs use base \(720\) ranks of the five noninitial rows relative to the first. Fallback rational weights are converted to a common denominator before verification. Assertions must remain enabled.

```sh
cd problems/complete-bipartite-list-packing/sims
g++ -std=c++17 -O3 -fopenmp verify_k6.cpp -o verify_k6
OMP_NUM_THREADS=5 ./verify_k6 k6-fallback.txt
```

Local full run (about 18 s, five threads):
```
q=0 profiles 1
q=1 profiles 5
q=2 profiles 32
q=3 profiles 229
q=4 profiles 1808
q=5 profiles 14819
total profiles 16894 raw sorted rows 1203791
profiles 16894 range 0 16894 universal 14518 greedy 2340 fallback 36 failed 0 weighted support 14089
```

The general lower-bound construction uses six disjoint row lists, fixes one colour in the first, and includes every size-six transversal containing that colour as a leaf. There are \(6^5\) leaves. In any arrangement the column of the fixed colour is precisely one of those leaf lists, so no packing exists. The known upper bound \(d+1\) yields equality 7 at and above the threshold.

Independent review and comprehensive novelty assessment pending. The general question for arbitrary \(d\) remains open; no verified complete original-problem count increment.

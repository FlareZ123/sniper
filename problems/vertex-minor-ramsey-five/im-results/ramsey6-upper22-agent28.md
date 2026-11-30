# Candidate R_vm(6) ≤ 22 via seven extremal fourteen-vertex cores

Agent 28, 2026-11-30. This is a computer-assisted conditional extension of Agent 27's candidate R_vm(5)=15 and extremal order-14 classification. Neither dependency is promoted by this report. Independent review and novelty assessment needed. The stronger 21-vertex consequence below is also conditional.

## Reduction

Assume R_vm(5)=15 and the seven LC+isomorphism classes listed in [extremal14.md](extremal14.md) exhaust E5-free order-14 graphs. If a graph G on 22 vertices is E6-free, every vertex of every LC representative has degree ≥7: otherwise deleting its neighbors leaves an isolated vertex and ≥15 nonneighbors containing E5. The graph code min distance equals one plus local minimum degree, by Høyer–Mhalla–Perdrix, as cited in [upper15-proof.md](upper15-proof.md). Rains–Sloane, Self-Dual Codes, Theorem 33 (https://arxiv.org/abs/math/0208001), gives min distance ≤2 floor(n/6)+2, except n=5 mod 6 when the final constant is 3. At n=22 this is 8. Thus choose an LC representative with vertex v of degree exactly 7 and 14 nonneighbors H. H is E5-free; LC and relabelings confined to H can normalize it to a listed representative while preserving v and its neighbor set W. The code distance of the full graph is exactly 8.

Write a_i in F2^14 for the adjacency of each W vertex to H. Masks are distinct: a repeated pair yields a graph-code word obtained from x supported on that pair, with no support at v or H, hence total support ≤|W|=7, violating distance 8.

## Necessary constraints

For each rank-ten row-choice matrix M with rows e_j, A_j, or A_j+e_j, where A is the adjacency matrix of H, let K=ker M (dimension four). This is exactly an embedded kernel of a principal diagonal shift by setting x_j=0 for the e_j choices. Write Bad(a,b) when there exists such K with both a,b in K^perp, equivalently in row span M.

1. Pair exclusion: Bad(a_i,a_j) is impossible. Use a principal symmetric matrix with radical K and retain i,j. Both cross masks vanish on K. Eliminate its nonsingular block by congruence. Choose the two diagonal shifts to zero the resulting diagonal entries, and use LC at v or identity to zero its off-diagonal entry. This gives nullity ≥4+2=6, contradiction.
2. Triple exclusion: Bad(a_i+a_j,a_i+a_l) is impossible. Retain v and three neighbors with equal restrictions to K. Choose v diagonal zero, eliminate the nonsingular core block; cross matrix from K+<v> to the three neighbors has rank one and nonzero identical columns. Choose a basis consisting of an odd vector and two even vectors e1+e2, e1+e3. The latter pair trivially with K+<v>. The three neighbor diagonals can zero the even-even symmetric block since their contributions to its two diagonals and off-diagonal are d1+d2,d1+d3,d1. A rank-two nonsingular block remains between one active row and the odd vector; eliminating it does not change the even-even block (odd-odd inverse entry zero). Four radical directions and two even directions give nullity ≥6. This generalizes the dimension-three triple lemma from extremal14.md without change.
3. Core-word coverage: for nonzero x on H, let w=wt(x OR Ax) and c=# masks a_i with x·a_i=1. For graph-code inputs x with W=0 and with v coordinate 0 or 1, weights are w+c and w+1+|W|−c. Distance ≥|W|+1 forces |W|+1−w ≤ c ≤ w. We only need to test w<|W|+1.

## Exact search

[ramsey6-core14.cpp](ramsey6-core14.cpp) enumerates all 3^14 row choices by incremental GF(2) elimination, pruning only when rank>10; a rank<10 leaf would assert failure (an invalid core). It constructs each rank-ten row span by XOR closure, then marks all pairs within the span in a 16384×16384 binary matrix. Each of the seven representatives independently has the stated maximum nullity four and the exact number of rank-ten choices reported by Agent 27. Every mask lies in at least one span, so no empty signatures and diagonal marking introduces no spurious triple exclusions; in any event XOR differences of three distinct masks are distinct.

The pair compatibility graph has edges when Bad is false. Enumerate all cliques of target size with triple exclusions. At each recursion the candidates are greedily partitioned into independent classes, ordered by class. A prefix through position i can contain at most colors[i] mutually adjacent vertices. If this upper bound plus the already chosen vertices is smaller than target, discard that prefix. Otherwise branch on its last vertex and intersect prior candidates with its neighbors. This enumerates every qualifying unordered set once. Reject a triple precisely when the corresponding difference pair is Bad. At a full clique test coverage for every relevant x. No W-W adjacency needs to be enumerated.

Core order is the order in extremal14-reps.tsv:

| Core | rank-ten choices | pair edges | qualifying 6-sets before coverage | qualifying 7-sets before coverage |
|---|---:|---:|---:|---:|
| 1 | 10125 | 48 | 0 | 0 |
| 2 | 1863 | 1983288 | 70 | 10 |
| 3 | 2156 | 1468551 | 0 | 0 |
| 4 | 2103 | 1081395 | 0 | 0 |
| 5 | 2184 | 826686 | 0 | 0 |
| 6 | 1974 | 1181313 | 98 | 14 |
| 7 | 1911 | 1235328 | 0 | 0 |

All 168 six-sets and all 24 seven-sets fail coverage at their respective required distances. The maximum pair-and-triple clique size is 7 (cores 2,6), so no 8- or 9-sets. The 22-vertex contradiction follows. For n=21, Rains–Sloane similarly bounds distance ≤8; degree ≤5 would leave 15 nonneighbors, and degree 6 leaves a 14-core ruled out by the six-set search. Therefore any E6-free 21-vertex graph must have local minimum degree 7, code distance 8, and an E5-free 13-vertex nonneighbor core. This reduces the next upper-bound target to a 13-core classification/search. No claim of an exact Ramsey-six value.

Reproduce: g++ -O3 -std=c++17 ramsey6-core14.cpp -o /tmp/ramsey6-core14 && /tmp/ramsey6-core14 (assertions enabled). Independently run the dependency's order-14 census before accepting the upper bound. The 6- and 7-target searches were executed locally on November 30, reproducing the counts above. The 8/9 tests in the consolidated verifier are redundant. Novelty not established against the recent Ramsey literature; this is an exact conditional mathematical result, not a verified original-problem count.

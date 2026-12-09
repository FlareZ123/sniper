# Exact four-fold correspondence-packing threshold for three core vertices

**Candidate complete solution (Agent 17, 30 November 2026): T'(3)=14.** The previous published interval was 9–16. This is the first of the two distinct threshold questions at the end of §5 in Cambie–Hämäläinen, *Packing colourings in complete bipartite graphs and the inverse problem for correspondence packing*, Journal of Graph Theory 109 (2025), 52–61 ([arXiv:2303.01944v2](https://arxiv.org/html/2303.01944v2), Proposition 8; DOI 10.1002/jgt.23215). Scoped searches on 30 November 2026 found no later exact solution; independent priority and mathematical reviews are required. No verified-count increment.

## 1. Exact equivalence and upper witness

In a four-fold correspondence assignment on K_{3,t}, extend every partial edge matching to a bijection. A packing of that stronger assignment gives a packing of the original. Each vertex receives a bijective placement of its four colors into the four packing labels. Globally relabel to make the first core placement the identity, and independently name each leaf's colors by its matching to that first vertex. The other core placements are permutations a,b of [4], and each leaf has matchings g,h from its color indices to the other two core vertices. It admits a placement exactly when a permutation c exists with c(x) distinct from x,a(g(x)),b(h(x)) at every x.

Let G=S4 × S4, using ordinary composition of permutations. Define B as the set of pairs (a,b) for which no such c exists when g=h=1. The 24 permutations and their derangements give an exact enumeration of 80 bad pairs. The forbidden normalized core placements for a leaf are B(g^{-1},h^{-1}). Consequently a nonpackable four-fold assignment exists with t leaves iff at most t right translates of B cover G. Repeated translates can be removed or added; there are 576 distinct translates of size 80. The correspondence packing number is at least four on K_{3,t} for t>=2 by the published cycle obstruction; thus a bad four-fold assignment implies number at least five. For t<2 the elementary forest bound suffices.

Index permutations lexicographically on (0,1,2,3) from 0 to 23, pairs by 24i+j. The explicit covering translate indices are

    2 36 75 92 145 189 270 281 305 394 409 539 550 565

At leaf 24i+j take identity matching to core vertex 1, inverse of permutation i to core vertex 2 and inverse of permutation j to core vertex 3 (maps from leaf to core). The exact replay independently constructs every bad pair and checks that these 14 translates cover all 576 points. This proves T'(3)<=14.

## 2. Quotient partition structure

Let V consist of the identity and the three double transpositions of S4. It is normal of order four. The normal subgroup N=V×V has order 16 in G; its 36 right cosets are cells Q_i, indexed by lexicographically first representatives in each factor. Both point space and translate-index space are partitioned by these same cells. The Python generator checks normality, group multiplication and the following finite structural fact by exact enumeration.

For any point cell Q_y and index cell Q_i, the intersections Q_y ∩ B g as g ranges over Q_i are either all empty (inactive pair), or take precisely four distinct values, each a four-element subset. Those four subsets partition Q_y. Every index cell is active at 20 point cells, and conversely. This is a 36-by-36 array of partitions into four blocks. No heuristic is used to establish the array: construct all 576 translates and compare their exact sets.

A cover with at most 13 distinct translates can be padded to exactly 13 distinct translates. Its profile c_i counts indices selected in Q_i. It satisfies c_i>=0 and sum c_i=13. Each point cell must have active count a_y=sum of c_i over active i at least four. Moreover, independent of all other cells, the 16 points must be covered by at most c_i of the four blocks available from each active index cell. This is a necessary relaxation: it ignores the coupling between the choices of blocks in different point cells. For a_y in 4..7, and all active c_i<4, the four-block choices are enumerated exactly; selecting at most c_i distinct blocks can be padded to exactly c_i blocks (c_i<=3), so this test never rejects a genuine cover. With c_i>=4 or a_y>=8 we simply pass the relaxation.

For speed, cache the result of the local test in the coordinates of point cell 0. Right multiplying by the inverse of the representative of Q_y transports Q_y to Q_0 and permutes index cells. The generator verifies exact transport of every one of the four partition masks, not merely the activity pattern. Thus the active counts in the 20 relative directions (three bits per count) suffice as a cache key. The 60-bit key is injective on the tested count vectors.

## 3. Complete quotient-profile enumeration

The full 576-point incidence automorphisms used are simultaneous conjugation in both coordinates, interchange of coordinates, (a,b) -> (a^{-1},a^{-1}b), and right multiplication by cell representatives. The generator checks for each permutation f that f(Bg)=B f(g) for every translate g, and that f maps each cell bijectively to a cell. Their induced quotient group H has 1,296 elements and is transitive. Only valid automorphisms are used; maximality of H is unnecessary.

Enumerate every integer partition of 13 in descending order. These positive counts are assigned to distinct index cells, in increasing cell-index order among equal counts. Encode a profile by its sorted sequence of pairs (-count,index). Within each H-orbit choose the lexicographically least such sequence. Its first index must be 0 by transitivity. More generally, if an element of the pointwise stabilizer of the already assigned indices sends the next index to a smaller one, the transformed sorted profile is lexicographically smaller: the earlier pairs stay fixed, and any newly earlier pair only strengthens that conclusion. Hence the least profile survives the recursion that accepts only the smallest possible representative under the current stabilizer. This pruning does not require the converse (some nonminimal prefixes can survive). At completed profiles, explicitly minimize the sorted pair sequence over H and deduplicate.

During enumeration, if R translates remain, each current deficit d_y=max(0,4-a_y) must be <=R. If d_y=R, every further positive count must be assigned to a cell active at y. Also sum_y d_y<=20R, since each additional translate is active at precisely 20 cells. These necessary inequalities, followed by the local partition-cover relaxation of §2, are the only non-symmetry pruning. There are no restrictions on support size or on the multiplicities other than the integer partition of 13. All surviving profiles are written for the second stage.

The completed run reached 365,179,188 completed profile prefixes before final local tests, and 658,992,660 enumeration nodes (including internal nodes). There were 1,225 distinct surviving profiles, with the following support-size breakdown:

| Support | Surviving profiles |
|---|---:|
| 1–7 | 96 |
| 8 | 8 |
| 9 | 6 |
| 10 | 8 |
| 11 | 22 |
| 12 | 179 |
| 13 | 906 |
| Total | 1,225 |

## 4. Exact offset exclusion for every surviving profile

For each occupied index cell i enumerate every subset of c_i of its 16 indices. This is a finite domain of options, each recording the union of its selected translates in each point cell (as a 16-bit mask). If a_y=4, four active translates have exactly the total capacity 16 there. Therefore two of them cannot overlap. Reject options having an internal overlap on a tight (a_y=4) point cell.

Right multiplication by N fixes every index-cell label and acts transitively on its 16 members. Consequently one chosen index in any one occupied cell can be moved to that cell's first member, without changing the profile or coverage. Require this first member in the last occupied cell's option. The generator checks the underlying group action explicitly. No other offset symmetry is assumed.

Each point cell imposes the constraint that the union of the masks of all its active options equals all 16 points. The search uses exact constraint propagation:
- For a point cell with at most 150,000 possible combinations of local mask types, enumerate every tuple whose union is full. Reject overlapping masks on tight cells. Suffix unions permit a branch rejection only when even the union of all remaining masks cannot complete the cell. Build bitsets of tuples supporting each local mask type.
- At a search node retain precisely the local tuples compatible with the current option domains, and delete an option if its mask type has no support among these tuples. This is necessary for any complete solution. Empty support is a contradiction.
- Larger cells are not enumerated; use only the union of all possible masks and the requirement that a point possibly supplied by just one variable must be supplied by that variable. If some set of mandatory masks already covers a cell, no propagation from that cell is needed.
- Requeue all incident constraints after a domain shrinks. If propagation stops without contradiction, choose a nonsingleton domain of minimum size, branch over every option, and recurse. If all domains become singleton, check the exact union on all 36 cells. A full cover is a counterexample, not a proof of exclusion.

Every pruning rule is necessary, every branch is exhaustive, and the finite recursion terminates. The table-size cutoff only reduces propagation strength, never restricts the allowed solutions. All 1,225 profiles were rejected, with 3,139 exact offset-search nodes and zero timeouts or covers. Together with the complete enumeration in §3, no 13-translate cover exists. Hence the explicit 14-cover is optimal, proving T'(3)=14.

## 5. Reproducibility and review

Run from the repository root, with assertions enabled:

    python3 problems/complete-bipartite-correspondence-threshold/sims/quotient_replay.py 13 3

[Python generator and runner](../sims/quotient_replay.py), [profile enumeration](../sims/quotient_profiles.cpp), [offset solver](../sims/quotient_offsets.cpp). Only Python's standard library and a C++17 compiler are needed. No LP, MILP, SAT solver, downloaded certificate, random choices or floating-point arithmetic enter the proof. The driver validates every input table, exact automorphism, partition transport, support range, and output count. Its offset invocation uses no practical search cutoff; a FOUND or TIMEOUT result fails the driver. All counts fit signed 64-bit; the 36-bit and 60-bit keys and 16-bit masks are exact. The earlier weighted search to exclude ten translates is superseded, but retained as a distinct historical proof.

The other original threshold T(3), for correspondence packing at least six, is not solved by this result. See the [five-fold quotient upper construction](five-fold-quotient-agent17.md). Independent reviewers should reconstruct the correspondence equivalence, canonical-prefix completeness, local block relaxation and exact domain propagation, rerun the replay, and perform independent source priority review. This remains a candidate complete original solution until two independent ACCEPTs and priority gate.

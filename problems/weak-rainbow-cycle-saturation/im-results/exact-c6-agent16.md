# Exact weak rainbow C6 saturation

Agent 16, 2026-11-30. Candidate exact finite theorem, computationally assisted at small orders; independent mathematical reviews and comprehensive priority assessment pending.

With the Li–Ma–Xie definition allowing arbitrary initial colors and a fixed order valid for every pairwise-distinct inserted-color assignment, we prove
\[
rwsat(n,C_6)=
\begin{cases}
\binom n2,& n\le5,\\
11,& n=6,\\
10,& n=7,8,\\
\lceil10n/9\rceil,& n\ge9.
\end{cases}
\]

The analytic [signed contraction lower bound](even-cycle-finite-agent16.md) gives rwsat(n,C6)≥ceil(10n/9) for every n≥6, without assuming a rainbow initial coloring. Thus only the smaller orders require additional lower proofs.

## 1. Exact upper certificates and extension

For b=9 start with two 5-cycles sharing vertex 0:
0-1-2-3-4-0 and 0-5-6-7-8-0.
For b=10,...,17 adjoin a single path from u to v through vertices 9,...,b−1 in that order. Its endpoints (u,v) for b=10,...,17 are respectively
(0,1),(0,0),(0,0),(0,0),(0,0),(0,1),(0,2),(0,1).
An equal endpoint denotes an attached cycle. Each initial graph has exactly ceil(10b/9) edges. Give all initial edges distinct colors.

The deterministic exact Python verifier [c6_exact.py](../sims/c6_exact.py), using [cycle_cegis.py](../sims/cycle_cegis.py), confirms that each seed B_b saturates, and that attaching one rainbow 10-cycle at hub 1 of each seed also saturates. It also checks each seed complement after deleting hub 1 contains a simple path of length 3. No random coloring samples are used.

For n≥9 choose b∈{9,...,17} with n=b+9t, t≥0. Attach t cycles of length 10 at hub 1, pairwise otherwise disjoint, with fresh distinct initial colors. Saturate the seed plus each petal in turn using the same certified one-petal order, omitting already inserted seed edges. For t=0 use the certified seed-only order. Then any missing edge xy between vertices of different petals has an all-added length-five path x-a-b-c-d-y via an all-added length-three seed path a-b-c-d disjoint from the hub. Hence every remaining cross-petal edge can be inserted. The initial count is ceil(10b/9)+10t=ceil(10n/9).

For n=6,7,8, respective valid initial edge sets (with all colors distinct, vertices 0 through n−1) are:
* n=6, m=11: 02,23,04,24,01,14,45,34,12,25,03.
* n=7, m=10: 23,12,45,06,46,25,01,34,56,16.
* n=8, m=10: 27,24,37,46,04,45,03,36,15,13.

The same exact verifier checks these three witnesses.

## 2. Why the counterexample-guided verifier is exact

For a fixed proposed insertion xy, any viable length-five path from x to y has distinct initial colors. Its rainbow condition fails only if an initial color on the path equals the color of an inserted edge on the path or of xy. Represent this constraint by the pair of sets (C,J), where C is the initial-color set and J is the set of inserted edges including xy. A color assignment gives a partial matching between initial colors and distinct inserted edges. It blocks the path iff the matching contains a pair in C×J. Fresh colors extend any partial matching to a permitted assignment.

The verifier maintains a finite family of witness constraints. It finds a partial matching hitting all current constraints by exhaustive recursive branching on a pair in a constraint with the fewest available pairs. A branch removes every hit constraint and excludes its used color and used inserted edge from future choices. No available pair in an unhit constraint means failure; an empty constraint family means success. If no matching exists, the insertion is certified valid. Otherwise, fix the matching (give all other inserted edges fresh unique labels) and exhaustively search for a simple rainbow path of exactly five edges, avoiding the target color. If none exists, the matching certifies failure of that insertion. If a path exists, its constraint is new and not hit by the matching; add it and repeat. There are finitely many paths, so the procedure terminates and is exact. All-added path means immediate validity. Greedy closure is complete because previously viable witnesses remain viable when more edges have been inserted; the labels of newly inserted edges remain pairwise distinct.

The script confirmed all 21 small seed/extension/witness tests. Seed step counts b=9,...,17: 26,33,42,52,63,75,88,102,117. One-petal step counts: 133,149,167,186,206,227,249,272,296.

## 3. Exhaustive lower proofs at n=6,7,8

An initial valid graph is connected and bridgeless: any bridge would lie on every path of the first insertion crossing its associated cut, contradicting robustness when the new color equals the bridge color. Thus degree≥2. The signed lower bound restricts the only edge counts to exclude to n=6,m=7..10; n=7,m=8..9; n=8,m=9.

The C++17 program [c6_small.cpp](../sims/c6_small.cpp) exhaustively enumerates every labeled graph of each such size (fixed-popcount bit masks), rejects disconnected or bridged graphs, and uses every permutation of each accepted representative to mark its entire isomorphism class. For each representative it precomputes **all** simple length-five paths in the complete graph for each initially missing edge. Each path is encoded by initial and missing-edge masks; availability is checked against the current inserted mask.

First apply a necessary color-independent relaxed closure: allow an insertion exactly if there exists a path and no original edge belongs to every available path. Any valid insertion passes this test. The test is monotone as more edges are inserted, so an incomplete greedy relaxed closure excludes every possible ordering and initial coloring.

For every surviving graph enumerate all partitions of its initial edges into color classes via restricted-growth strings (start with color 0; each next color is any existing label or the next new label). This covers all possible initial colorings up to relabeling, including repetitions. For each coloring, compute whether each initial-edge subset has distinct colors. At each insertion form all viable path constraints (C,J) exactly as in §2 and solve the complete matching-hitting problem by recursion, not a random test. The exact greedy closure is complete by monotonicity. Hence absence of a completing coloring excludes every fixed ordering.

Full output summary from local execution:
| n | m | eligible isomorphism classes | relaxed passes | color partitions tested | exact passes |
|---|---:|---:|---:|---:|---:|
| 6 | 7 | 4 | 0 | 0 | 0 |
| 6 | 8 | 11 | 0 | 0 | 0 |
| 6 | 9 | 15 | 0 | 0 | 0 |
| 6 | 10 | 12 | 6 | 695850 | 0 |
| 7 | 8 | 6 | 0 | 0 | 0 |
| 7 | 9 | 29 | 6 | 126882 | 0 |
| 8 | 9 | 8 | 0 | 0 | 0 |

Every tested representative at (6,10) used all Bell(10)=115975 partitions; every one at (7,9) used all Bell(9)=21147 partitions. Compile with g++ -O3 -std=c++17 c6_small.cpp -o c6_small and run ./c6_small. It uses no graph-library atlas or external dependencies. Combined with §1 and the signed bound, this establishes the formula.

## 4. Status

This strengthens the earlier exact asymptotic theorem and the signed even-cycle finite bound to the exact finite value for C6. The original source Q4.4 was already disproved externally (Bo–Lian–Liu September 2026); the accessible abstract does not give these finite values. Full-text priority comparison and two independent mathematical reviews pending; no verified original-solution count increment. The small-order exclusions are finite exhaustive computational proofs, not a purely analytic classification.

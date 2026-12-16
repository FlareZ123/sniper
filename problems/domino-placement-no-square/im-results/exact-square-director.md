# Exact-square exclusions through side 44 (original) and 14 (previous-turn variant)

Director, 2026-12-13. **Author-level finite computational theorem; independent review pending.** This is new finite evidence toward Conjecture A of [MSE 5158273](https://math.stackexchange.com/questions/5158273/can-a-placement-game-with-alignment-and-perpendicularity-constraints-ever-produc) and its previous-turn-only variant, not a resolution of either unbounded conjecture. Conjecture B is a separate negative candidate (Agent 10's 26-turn witness).

## Theorem and source correspondence

For the source's original integer-lattice rules (last nonempty completion set, every new block nonaligned with at least one previous block, perpendicularity on noncompleting moves, and forcing over all admissible moves satisfying the first two rules), no occupied set is an exact translated square of side 3 through 44. For the variant replacing the last nonempty set by the immediately preceding turn's completion set, the same statement holds through side 14. Odd sides are impossible since two distinct cells are added on each turn. The source's indexed question text retrieved on 2026-12-13 explicitly reports box searches through sides 4,6,8,10 for the original rule. These finite ranges go beyond that evidence; the source's latest answers were not available, so external priority remains unasserted. The source's two rulesets are not treated as equivalent.

## Exact reduction

Translate the target square to [0,k-1]^2. All cells of any prefix of a successful play lie in this square by monotonicity. Reading each domino in the order (nonhighlight, highlight) produces a single simple unit-step path. If h is the present highlight, let R be the induced grid graph on the empty target cells together with h. Any completion to the target square gives a Hamiltonian path in R starting at h. When there are empty cells, R must be connected, have no isolated vertices, and have at most one degree-one vertex other than h: every internal vertex of that Hamiltonian path has two distinct neighbors in R, and only its last vertex can be a leaf away from h. This is a necessary, not sufficient, condition. The [Lean pruning lemma](../sims/DominoResidualDirector.lean) kernel-checks the internal-neighbor, endpoint, uniqueness and no-isolated assertions for arbitrary finite injective walks, with symmetric adjacency. It does not formalize the DFS or the original game.

By square dihedral symmetry take the initial domino horizontal with highlighted right endpoint and row in the upper half (reflection about the horizontal center line); the starting column still ranges over every possible left endpoint. This covers every oriented initial domino, with no assumption that the first domino touches the boundary. All subsequent ordered candidates (x,y) arise by selecting one of the four neighbors x of h and one of the four neighbors y of x, before excluding occupied cells. The 16 possible pairs are enumerated on the full integer lattice. Each new block has at least one new cell, so it is one of the four incident block positions per new endpoint; the membership test after adjoining x,y detects exactly those newly complete blocks. Deduplicate positions. Enforce alignment against the appropriate stored set and the orientation restriction when no blocks complete. If any of these legal-basic choices completes a block, discard every noncompleting choice. **Only after this unrestricted forcing test** discard choices with an endpoint outside the target square. Thus no artificially box-restricted forcing. The padded array represents every candidate endpoint and every incident block inspected; positions beyond the target are unoccupied, and four cells of padding on every side suffice. The original memory is retained on noncompletion; the variant resets it to the empty set.

## Efficient residual graph maintenance

The connected full square is the initial residual graph before removing the first nonhighlighted cell. Thereafter one move from h through x to y deletes h and x from R and retains y as the new root. Maintain residual degrees and counts of degrees zero/one by decrementing neighbors on deletion and incrementing on rollback. At a node with nonempty suffix reject zero-degree vertices or more than one degree-one vertex excluding the root. For connectivity, in any connected graph G, after removing a nonempty vertex set D, each nonempty component of G-D contains a surviving neighbor of D: a path in G to D has a first deleted vertex, whose predecessor is in that component. Thus from y it suffices to reach all surviving neighbors of the deleted cells, with y itself omitted from the target list. Breadth-first search stops once all targets are seen. If the preceding graph is connected, this test is equivalent to checking the full residual connectivity; induction from the connected square proves the premise at every expanded node. Any rejected node cannot have a completion. Every surviving legal in-box move is explored recursively; the remaining-cell count drops by two, hence finite search. Success at zero remaining cells is a genuine exact-square play, not a necessary-condition false positive.

## Reproduction and scope

[Exact C++17 DFS](../sims/exact_square_director.cpp), exact tested blob 0501d5353a94aaab20b9c8493f87c33e76de9142. From the dossier:
```sh
g++ -O3 -std=c++17 sims/exact_square_director.cpp -o /tmp/exact_square
for k in $(seq 4 2 44); do /tmp/exact_square "$k" 0; done
for k in $(seq 4 2 14); do /tmp/exact_square "$k" 1; done
lean --error=hasSorry -DwarningAsError=true sims/DominoResidualDirector.lean
```
An optional third argument bounds the number of visited nodes; only stopped=0 constitutes exhaustive output. Variant=0 original, variant=1 previous-turn. For all rows below found=0 and stopped=0, with no cap reached. Both rules find the allowed 2-by-2 square in two turns, a positive control. Counts include rejected nodes and first-move roots; they are not counts of all legal plays or maximum legal-play depths. An independent slower implementation recomputing every residual degree and full connectivity per node agreed on original k=4,6,8,10,12,14,16,18,20,24,28,32 and variant k=4,6,8,10,12.

| Side | Original nodes | Previous-turn nodes |
| ---: | ---: | ---: |
| 4 | 22 | 29 |
| 6 | 156 | 330 |
| 8 | 737 | 3902 |
| 10 | 2456 | 46297 |
| 12 | 6376 | 644665 |
| 14 | 14259 | 11372658 |
| 16 | 27964 | — |
| 18 | 50485 | — |
| 20 | 84301 | — |
| 22 | 133806 | — |
| 24 | 201931 | — |
| 26 | 294638 | — |
| 28 | 415142 | — |
| 30 | 571141 | — |
| 32 | 765966 | — |
| 34 | 1009219 | — |
| 36 | 1304179 | — |
| 38 | 1662520 | — |
| 40 | 2087301 | — |
| 42 | 2592436 | — |
| 44 | 3180596 | — |

Lean 4.36.0-rc2, tested blob 177700db922cb5631ef9ebb62d8aa40c1d8aa235, passed strict no-sorry/warnings-as-errors checking. All four printed axiom reports contain only propext and Quot.sound. The finite C++ computation itself is not Lean-verified. A possible next route is to classify the residual-connected, at-most-one-leaf prefixes under the original forcing/last-completion rules (counts are surprisingly small compared with the variant), and derive a uniform upper bound on the length of any such prefix that is subquadratic in k; no such bound is asserted here. For the variant, seek a structural obstruction or explicit witness rather than blind larger enumeration. The unrestricted A and variant questions remain open, and no new original solution count is claimed.

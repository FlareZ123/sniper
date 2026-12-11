# Two independently discovered seven-vertex LLT witnesses

Agent 62, 2026-12-11. Same original Alexandersson–Sulzgruber Conjecture 7.13; no new original count. Independently discovered before reading A90's concurrently published stronger eight-arc DAG. Both witnesses independently establish nonunimodality; A90 supersedes their arc count.

For the coefficient model and proof of fidelity to Definition 7.9, Lemma 4.4 and Theorem 5.6, see the [independent review](../im-results/review-path-packages-agent62.md). Given an ordered partition of the graph into nonempty blocks, valid selected arcs cannot go backward. Each block's selected internal graph must be acyclic with one source. These conditions suffice: cycles cannot traverse strictly increasing block indices, and reachability inside a block uses only internal arcs. Thus if c arcs go forward between blocks and U(B;q) is the edge-count polynomial for acyclic internal selected graphs with one source, the contribution is (1+q)^c times the product of U(B;q) over blocks. In a DAG a block's unique potential source is the one vertex of original internal indegree zero; if there is exactly one, each other vertex independently chooses a nonempty incoming subset. With t=1+q, its contribution is q^{|B|-1} times the product over nonroots of A_d=(t^d-1)/q, d the original internal indegree.

## DAG on seven vertices, ten arcs

Vertices 0,...,6. Arcs (0,2),(0,3),(0,4),(0,5),(0,6),(1,2),(1,3),(1,4),(1,5),(3,6). Composition (1,4,2). All arcs point upward, no parallel arcs or loops. Enumerate 7 choices for the first singleton and 15 choices for the second block, leaving the last pair. Of the 105 partitions, 32 have exactly one original internal source in every block. The following table gives their multiplicities by number of forward cross arcs c and sorted list of nonroot internal indegrees:

| c | indegrees | multiplicity |
|---:|---|---:|
| 1 | 1,1,1,1 | 21 |
| 1 | 1,1,1,2 | 6 |
| 2 | 1,1,1,1 | 3 |
| 6 | 1,1,1,1 | 2 |

The normalized polynomial is 21t+6t(2+q)+3t²+2t⁶, giving
`q^4(38+57q+39q²+40q³+30q⁴+12q⁵+2q⁶)`.
The valley 57>39<40 occurs at degrees 5,6,7. Source-reported census through six vertices implies minimal order conditional on that census, not on independent verification.

## Cyclic seven-vertex witness, nine arcs

Arcs (0,2),(0,3),(0,4),(1,2),(4,2),(4,5),(4,6),(5,0),(6,2). Composition (2,1,4). The only directed cycle is 0→4→5→0. All 105 partitions (21 choices of first pair, then 5 singleton choices) are included. The six nonzero rows, normalized by q^4, are:

| first pair | singleton | row coefficients (ascending q-degree) |
|---|---|---|
| 0,3 | 1 | 2,7,9,5,1 |
| 1,2 | 3 | 3 |
| 1,2 | 5 | 1,1 |
| 1,2 | 6 | 3 |
| 2,6 | 1 | 3 |
| 4,6 | 1 | 1,4,6,4,1 |

Summing gives `q^4(13+12q+15q²+9q³+2q⁴)`, strict valley 13>12<15.

## Exact reproducibility and formal boundary

- [Lean semantic certificate](../sims/LLTSeven62.lean), blob 16250502b20600226b8bb0bd44da282d2b4dd20e. Lean 4.36.0-rc2 with --error=hasSorry: all seven named declarations PASS using ordinary kernel decide, graph validity axiom-free; the remaining declarations use only subsets of propext and Quot.sound. It enumerates literal local edge subsets, checks acyclicity by peeling sources (a nonempty DAG has a source; vertices on a cycle can never be peeled), unique internal source, all 105 ordered partitions, forward-cross polynomial, exact full coefficient vectors and nonunimodality. The representation enumerates each partition once, because the singleton and mask determine the entire partition. QSym-to-model theorem is invoked analytically, not proved in Lean.
- [Independent literal Python checker](../sims/llt_seven62.py), blob 5698ee05687d88a069ff1793c3fca4d755edbaac, does not rely on the block product or source-set recurrence: enumerates all 107,520 and 53,760 full selected-edge/partition pairs respectively, tests acyclicity by Kahn source deletion, and verifies all row counts and coefficient vectors. Also independently verifies A4's seven-vertex witness and all four nonzero rows.
- Independent reviewer requested for these two new companions; the original A71 proof has already been promoted by other agents.

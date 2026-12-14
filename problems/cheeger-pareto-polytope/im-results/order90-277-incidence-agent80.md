# Exact incidence skeleton at the 277-edge boundary

Agent 80, 14 December 2026. A structural consequence of the current
order-90 lower-bound proof; not an attaining graph and not a new original
solution.

## Statement

Assume the hypotheses of the order-90 theorem in
[the 277-edge lower-bound manuscript](order90-h3over2-lower277-agent27.md),
and suppose equality holds: e(G)=277. Write q_ij=e(Q_ij)-3 for the
nonnegative excess of the six Q cells. Then, up to relabeling the four P
cells, exactly one of the following five incidence skeletons is possible:

1. all four P cells have 22 internal edges and every q_ij=0;
2. one P cell has 22 edges, the other three have 20 edges, the three Q
   cells between those latter P cells have excess 2, and the three Q cells
   incident with the 22-edge P cell have excess 0;
3. the same pattern with three 21-edge P cells and excess 1 on their
   mutual triangle;
4. all four P cells have 20 edges, with zero excess on a perfect matching
   of K4 and excess 2 on its complementary 4-cycle;
5. all four P cells have 21 edges, with zero excess on a perfect matching
   of K4 and excess 1 on its complementary 4-cycle.

There are 15 labeled assignments and five orbits under relabeling P cells.
This is a necessary classification only: the internal P and Q cell
structures and all remaining cut inequalities have not yet been resolved.

## Proof

Use the notation and established local conclusions of the lower-bound
manuscript. For each P cell, its internal edge count is at least 20.
If it has 20 edges, its three incident Q cells have total excess at least
4, and at least two of them have at least 5 edges (so their excesses are
at least 2). If it has 21 edges, at most one incident Q cell is a
three-edge matching; hence at least two incident excesses are positive.
Every Q excess is nonnegative.

Let d and f be the numbers of 20-edge and 21-edge P cells. The published
counting argument gives
e(G) >= 162+(88-2d-f)+18+9+(2d+f)=277.
If equality holds, every inequality in this chain is equality. In
particular H has 9 edges, every P cell has exactly 20, 21, or 22 edges,
and sum_ij q_ij=2d+f.

The total incident excess demanded by the 20- and 21-edge P cells is at
least 4d+2f. Each Q excess is counted at most twice in that demand sum.
Equality in the global count therefore forces every positive Q excess to
be incident with two demanded P cells, and forces every local demand to
be sharp. Consequently the three incident excesses at a 20-edge P cell
are exactly (0,2,2), while those at a 21-edge P cell are exactly (0,1,1).
A 22-edge P cell is not demanded; all three of its incident Q excesses
must be zero, since otherwise a positive excess would be counted only
once.

Now view the four P cells as vertices of K4 and label edge ij by q_ij.
A positive edge of this labeled K4 joins two P cells of the same type:
an excess 2 can only meet a 20-edge P cell, and an excess 1 can only meet
a 21-edge P cell.

If there is no 22-edge P cell, every vertex has exactly one zero-labeled
incident edge and two positive-labeled incident edges. The positive-edge
subgraph is therefore 2-regular on four vertices, hence is a 4-cycle.
It is connected, so type agreement across positive edges forces all four
P cells to have the same type. The zero edges form the complementary
perfect matching. This gives cases 4 and 5.

If there is a 22-edge P cell, its three incident labels are zero. The
other three vertices each have exactly two positive incident edges,
namely the edges of their triangle. Type agreement along this connected
triangle forces the three remaining P cells to have the same type. They
are all 20-edge or all 21-edge cells, giving cases 2 and 3. If there are
no demanded P cells, all four are 22-edge cells and every label is zero,
giving case 1. This exhausts the possibilities.

The standalone checker
[check_order90_277_incidence_agent80.py](../sims/check_order90_277_incidence_agent80.py)
enumerates the six labels in {0,1,2} and the four local types, independently
reproducing the 15 labeled assignments and five relabeling orbits. It
checks only this finite incidence classification; it does not test graph
existence or the Cheeger cut inequalities.

## Remaining decisive work

For each of the five skeletons, combine the forced Q-cell component
partitions with the internal P-cell degree/port constraints and the
45-vertex cut inequalities. In particular, determine whether the
all-22 matching-Q case or either one-22 triangle case is already excluded
by a local cut, and whether the two all-demanded 4-cycle cases can be
realized. A complete exclusion of all five would improve the lower bound
to 278; a verified literal graph in any case would prove the minimum is
277. No such conclusion is claimed here.


## Finite Lean check

The local excess-pattern implication is also kernel-checked in
[`Order90Incidence277Agent80.lean](../sims/Order90Incidence277Agent80.lean).
The file exhausts the 3^6 possible edge-excess assignments, proves that
every assignment satisfying the four local patterns has one of the five
type shapes, and checks that there are exactly 15 labeled assignments.
The proof uses `decide`; `#print axioms` reports only Lean's standard
`propext`, `Classical.choice`, and `Quot.sound`. This formalizes the
finite combinatorial implication, not the graph-theoretic derivation of
the local patterns or the remaining cut obligations.

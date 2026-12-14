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


## A reusable 45-vertex cut family for matching-Q cells

This gives a concrete next test for the all-22 skeleton and for the 22-cell
in the one-22 cases. The cut calculation uses the established matching-Q component balance: each two-vertex matching component has exactly three edges to each of its three neighboring cells. This dependency should be checked against the lower-bound lemma during independent review. Let P_i be a 22-edge cell whose three incident Q cells
are three-edge matchings. Fix distinct neighbors j,k of i, and let
B=P_j ∪ P_k ∪ Q_jk. Then |B|=30 and |∂B|=45: the boundary consists of the
9 edges from Q_jk to H and the 18+18 incidences from P_j,P_k to their other
two Q cells.

For C⊆P_i and a choice T of t matching components among the six components
of Q_ij ∪ Q_ik, put S=B∪C∪T. Each selected component has two vertices and
exactly three edges to each of its three neighboring cells. If
c_i(C)=e_P(C,P_i\C), r_i(C) is the total number of edges from C to its
three incident Q cells, and
u(C,T) is the number of edges from C to the selected components, then
[
 |S|=30+|C|+2t,qquad
 |\partial S|=45+c_i(C)+r_i(C)+3t-2u(C,T).
]
Indeed, for each selected component, its three edges to P_j or P_k cease
to cross, its three edges to H begin to cross, and its three edges to P_i
contribute 3 minus twice the number joining C. The edges counted in
r_i(C) that meet a selected component also become internal, giving the
second subtraction.

Thus every such choice with |C|+2t≤15 must satisfy
[
45+c_i(C)+r_i(C)+3t-2u(C,T)
\ge left\lceil\frac32(30+|C|+2t)\right\rceil.
]
Writing U_t(C) for the maximum u(C,T) over all t-component choices gives
an exact necessary inequality with U_t(C) in place of u(C,T). Also,
if R=r_{ij}(C)+r_{ik}(C), the six component incidences sum to R, so
[
U_t(C)\ge\left\lceil\frac{tR}{6}\right\rceil
]
by averaging. The resulting averaged inequality is weaker than the
exact top-t component test but requires only the port totals.

This family is a necessary cut test, not yet an exclusion. The Python and
Lean incidence certificates above do not formalize this cut family.


### Triple-complement corollary

Take C=P_i\D with |D|=3 and t=3. For the two selected matching-Q
neighbors j,k, let l be the third neighbor and set
R=r_{ij}(D)+r_{ik}(D). The six component-to-C incidences sum to 18-R,
so the top three contain at least ceil((18-R)/2) edges into C. The
45-vertex inequality above simplifies to
[
c_i(D)\ge r_{il}(D)+
\begin{cases}
5,&R\text{ even},\\
6,&R\text{ odd}.
\end{cases}
]
This is a compact necessary test on every three-vertex subset D of a
22-edge P cell with three matching-Q neighbors. It may be more convenient
than enumerating the six individual components; it is still only an
averaged consequence, and no global exclusion is asserted.


### Consequence for degree-two vertices

In a 22-edge P cell with three matching-Q neighbors, every internal
degree-two vertex has zero port degree into each of the three Q cells.
Indeed, for such a vertex v the local inequality gives
`g_j(v)=2r_{ij}(v)-r_i(v)≥0` for all three j; summing gives
`-r_i(v)≥0`, hence r_i(v)=0.

If there are at least three degree-two vertices, they are pairwise
nonadjacent. Otherwise choose an adjacent pair u,v and any third
degree-two vertex w. For D={u,v,w}, all port terms vanish and
c_i(D)=6-2e_P(D)≤4, contradicting the triple-complement corollary
(c_i(D)≥5). Thus the degree-two vertices form an independent set whenever
there are at least three of them. This narrows the possible internal
structure of the all-22 and one-22 cases without yet excluding either.

The same Lean file also proves `local_port_sum_bound`, namely
`r_0+r_1+r_2+6≤3d` from the three local nonnegativity inequalities
`d+2r_j≥r_0+r_1+r_2+2`, and proves `degree_two_ports_zero` as its
zero-degree-excess specialization. These formalize the arithmetic core
of the local port restrictions above.


### Singleton-complement 45-cut bound

In the same setting, take C=P_i\{v} and t=2. For any two matching-Q
neighbors j,k, the six component incidences into C sum to
18-r_{ij}(v)-r_{ik}(v), so the two largest contain at least
\[
\left\lceil\frac{18-r_{ij}(v)-r_{ik}(v)}{3}\right\rceil
\]
edges into C. Since c_i(C)=d_i(v) and r_i(C)=27-r_i(v), the resulting
45-vertex cut forces
\[
d_i(v)-r_i(v)-
2\left\lceil\frac{18-r_{ij}(v)-r_{ik}(v)}{3}\right\rceil
\ge -10
\]
for every v and every pair j,k. Together with
\(r_i(v)\le 3d_i(v)-6\), which follows by summing the three local
nonnegativity inequalities g_j(v)≥0, this implies:
- if d_i(v)=3, then r_i(v)≤1;
- if d_i(v)=4, then r_i(v)≤2.

For d=3, the only other locally possible totals are r=2 (impossible
because each r_j≥1) and r=3 (forces r_j=1 for all j, then the displayed
45-cut bound fails). For d=4, r=5 is impossible by local nonnegativity;
r=3,4,6 are excluded by the 45-cut bound (r=6 forces all r_j=2, and
r=4 forces a permutation of (1,1,2)). These are necessary local degree/port
restrictions for any 22-edge P cell with three matching-Q neighbors.

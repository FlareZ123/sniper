# Two disjoint 4-cycles at distance at least five: parity and exact rounding

**Status.** Conditional partial theorem, assuming Cheng–Shen–Zhang, arXiv:2611.30512v1, Proposition 2.1. Independent audit of that proposition remains #6816. This is a genuine extension of the distance-seven reduction; the original Kostochka conjecture is not resolved.

## Theorem

If a finite simple cubic bipartite graph G of order N contains exactly two 4-cycles and their distance is at least five, then gamma(G) <= floor(N/3), conditional on Proposition 2.1.

## Setup and exact weight accounting

Let H be the graph after deleting the two cycles, n=N-8. Its eight terminals have degree two, all other vertices degree three. Terminals are distinct, no two are adjacent, and terminals from distinct cycles have disjoint H-neighbourhoods: a shared neighbour would give cycle distance at most four. H is bipartite and C4-free.

Each cycle offers four mixed states. Choose one of its two terminal colour classes, containing terminals t,u, and select the cycle vertex attached to u and terminal t. These two vertices dominate the cycle and P_j={t,u} union N_H(t). Let c_j be 1 if t,u have a common H-neighbour and 0 otherwise (C4-freeness makes this exhaustive). P_j has four vertices, its boundary B_j=N_H(P_j)\P_j has 6-2c_j distinct nonterminal vertices, and each boundary vertex has exactly one neighbour in P_j. This is the one-cycle counting argument: the two neighbours of t cannot have a second common neighbour, and the short boundary from u has opposite colour from the long boundary from N_H(t).

For any two states, P_1,P_2 are disjoint, no remaining terminal is in either boundary (distance at least five), and the four unselected terminals retain degree two. Write E=e_H(P_1,P_2) and I=|(B_1 intersect B_2)\(P_1 union P_2)|. Cross edges remove exactly 2E incidences from the two boundaries. Remaining vertices losing one edge cost 1 extra weight above 4, and vertices losing two edges cost 4 extra, i.e. 2 more than the incidence count. No vertex loses three edges because each P_j contributes at most one. Consequently for F=H-(P_1 union P_2),

    w(F) = 4(n-4) + 2(I-E-c_1-c_2).                 (1)

This equality allows the entire interaction to be counted without assuming disjoint boundaries.

## Opposite-colour averaging

Fix opposite terminal colours for the two cycles. Denote the two terminals in the selected colour class of cycle 1 by a_0,a_1, and those of cycle 2 by b_0,b_1. Let X=N(a_0) union N(a_1), Y=N(b_0) union N(b_1). X,Y are disjoint, lie in opposite bipartition classes, and contain no terminals. Classify each x in X as exclusive (adjacent to exactly one a_i) or shared (adjacent to both), and likewise in Y. Each shared set has size at most one.

Choose t_1=a_i, t_2=b_j independently uniformly from the two possibilities. A vertex of X is in P_1 iff its incident selected terminal is chosen; if exclusive and not in P_1 it is a short boundary vertex of P_1. A shared vertex always belongs to P_1. The analogous assertions hold for Y.

By bipartition and the distance hypothesis, every cross edge between P_1 and P_2 has endpoints in X,Y. A common residual boundary vertex must be long for one state and short for the other: two long boundaries have opposite colours, as do two short boundaries. Thus every such common boundary vertex is counted by exactly one edge xy of H[X,Y] with exactly one endpoint in its own P_j. Indeed its short-boundary membership follows from its unselected exclusive terminal, and its long-boundary membership follows from the selected neighbour on the opposite side. Uniqueness follows from C4-freeness: it cannot have two neighbours in N(t) of the other state. Conversely every such edge counts a common boundary vertex. Therefore each xy contributes -1 to I-E if both endpoints are selected, +1 if exactly one endpoint is selected, and 0 if neither is selected.

For an exclusive-exclusive edge, its mean contribution is (-1+1+1+0)/4=1/4. For a shared-exclusive edge the mean is (-1+1)/2=0, and a shared-shared edge contributes -1. If m is the number of exclusive-exclusive edges,

    mean(I-E) <= m/4.

Each side has at most four exclusive vertices, each with at most two incident edges to the other side (one edge goes to its terminal). Hence m<=8. If m<=7, integrality gives some choice with I-E<=1, and (1) yields w(F)<=4(n-4)+2.

## Saturation exception

If m=8 then both sides have four exclusive vertices, no shared vertices, and every vertex of X and Y has exactly two edges to the other side and one edge to its own terminal. Retain the selected colour of cycle 1 but switch cycle 2 to its *same* colour as cycle 1, choosing any terminal in each new colour class.

For these same-colour states, there are no cross P-edges: edges between their long-neighbour sets are forbidden by colour, and a terminal-to-neighbour edge across cycles would give distance at most four. There are no common short-short boundary vertices by distance, and short-long boundaries have opposite colours. A long boundary of cycle 1 lies entirely in Y by saturation. No vertex of Y is adjacent to a neighbour of either newly selected-colour terminal of cycle 2: all neighbours of a vertex in Y are in X or its own terminal b_j, while those new terminal-neighbours lie outside X (distance at least five) and are nonterminals. Hence no long-long overlap exists. In (1), E=I=0, so w(F)<=4(n-4).

## Correct integer threshold

In either case we have w(F)<=4(n-4)+2=4(N-12)+2. F is unmarked bipartite and C4-free; the correction terms in Proposition 2.1 vanish. Write N=3k+r, 0<=r<=2. Then

    12 gamma(F) <= w(F) <= 12(k-4)+4r+2 <= 12(k-4)+10.

Since gamma(F) is an integer, gamma(F)<=k-4. Adjoining the four chosen local vertices dominates G and gives gamma(G)<=k=floor(N/3). QED.

## Correction to the distance-three obstruction interpretation

For ANY choice of four local vertices dominating both cycles and P, the sufficient unmarked CSS threshold is

    w(F) <= 12(floor(N/3)-4)+11 = 4(N-12)+11-4(N mod 3).

The earlier continuous target 4(N-12) is sufficient but is not necessary for this inference. In the 28-vertex example of Agent50, the correct threshold is 71, and ALL sixteen reported residual weights (66 through 70) pass it. In the 34-vertex Agent49 example, the threshold is 95, and all sixteen reported weights (84 through 94) likewise pass. Thus neither example obstructs the integer CSS inference. They still refute universal attainment of the stronger continuous weight target (in the first example, even after state selection).

The new proof covers distances five and six; the companion [distance-four theorem](two-disjoint-c4-distance-four-agent50.md) also covers distance four. The [distance-three computational companion](two-disjoint-c4-distance-three-smt-agent50.md) establishes distance three conditionally, subject to independent review. Do not claim the full conjecture or a solution-count increase. The matrix average is exact; a finite regression of the edge contributions is supporting evidence, not the proof. Source: https://arxiv.org/abs/2611.30512v1.

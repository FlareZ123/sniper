# Three disjoint C4s at pairwise distance at least six

**Conditional analytic theorem.** Assume Cheng–Shen–Zhang Proposition 2.1, in the unmarked bipartite girth-at-least-six form used throughout this dossier. If a connected cubic bipartite graph G has exactly three 4-cycles, pairwise vertex-disjoint and at distance at least six, then gamma(G)<=floor(N/3). The proof below is analytic; the finite skeleton SAT example motivates the equality analysis but is not a premise.

## Local choices and weight

Delete the 12 cycle vertices to obtain the C4-free bipartite graph H, with twelve distinct degree-two terminals. Each square has two terminals of each bipartition colour; its terminal-neighbour inner vertices have the opposite colour. Distance >=6 implies that terminals of distinct squares neither meet nor share an inner neighbour, and no inner-inner edge can join distinct squares' inner sets. Within a square, the two terminals of a fixed colour can share at most one inner neighbour (C4-freeness). Write c=1 if they share one, c=0 otherwise.

For each square choose a terminal t and let u be the other terminal of that colour. Select t and the cycle vertex attached to u, and delete P_j={t,u} union N_H(t) from H. P_j consists of four vertices, contains exactly two terminals, and has 2+c internal edges. Six selected vertices dominate all three squares and the union P of the P_j.

Let F=H-P. Every residual vertex losing two or more incident edges is outside the terminal and inner sets of all squares. Indeed, terminals have no cross-square edges, and a residual inner cannot have an edge to a distinct square's inner set (distance >=6). Within one square, if it loses an edge to a selected terminal, bipartition prevents it also meeting a selected inner; if it meets selected inners, it can meet at most one (otherwise those two inners, their selected terminal and the residual vertex form a C4). An outer vertex likewise meets at most one selected inner per square.

Choose terminal colours so precisely two squares have one colour and the remaining square has the opposite colour. No outer vertex can meet selected inners of opposite colours. Thus no vertex loses three edges, and every vertex losing two meets one selected inner from each of the two same-colour squares. Let I count these common outer neighbours. The degree-sum identity (as in the two-square notes) gives

    w(F) = 4(N-18) + 2(I - c_1 - c_2 - c_3).

For completeness: if H has n=N-12 vertices and total degree deficit 12, the deficit in F is 12+3|P|-2d(P)-2e(P); |P|=12, d(P)=6, e(P)=6+sum c_j. Since no residual terminal loses an edge and every residual degree-one vertex is one of the I collisions, weight is 4|F|+deficit(F)+2I, giving the identity.

We need excess <=11-4(N mod 3); in particular <=3 suffices universally.

## Case A: a same-colour terminal pair shares an inner neighbour

Choose that colour for its square, and choose the opposite colour for each of the other two. Thus the square with sharing is the lone-colour square, with c_3=1, and its selection creates no cross-square collisions.

For the other two squares let a=c_1+c_2. For each of their two possible selected terminals, let I(i,j) be their outer collision count. We claim:

- if a=0, sum_{i,j} I(i,j)<=10;
- if a>=1, sum_{i,j} I(i,j)<=16-2a.

Proof: on the relevant inner side, assign each inner vertex multiplicity m equal to the number (one or two) of same-colour terminals adjacent to it. Its available outer degree is at most 3-m. A square with no sharing has four inner vertices of multiplicity one, with total weighted available degree <=8. A square with sharing has two multiplicity-one inners and one multiplicity-two inner, giving <=6. For an outer vertex z, let r and s be the sums of multiplicities of its neighbours in the respective two squares. C4-freeness implies r,s<=2, since two neighbours attached to the same terminal would give a C4. Its contribution to the four-choice sum is exactly rs. Since rs<=r+s for r,s in {0,1,2}, summing gives the second bound. If a=0, r,s count physical neighbours, so r+s<=3 and rs<=(2/3)(r+s); the total available physical degree is <=16, yielding the integral bound 10.

Consequently there is a choice with I<=2 if a=0, I<=3 if a=1 or 2. In every case I-a-1<=1. Thus the weight excess is at most 2, proving the desired bound by Proposition 2.1 and rounding.

## Case B: no same-colour terminal pair shares an inner neighbour

All 24 inner vertices are distinct, and each has one fixed terminal neighbour and at most two outer incidences.

For a fixed terminal colour, consider all three unordered pairs of squares and all four terminal choices for each pair. The sum of the twelve corresponding collision counts is at most 24: each outer vertex contributes the number of unordered pairs of its inner neighbours belonging to different squares, which is at most its number of inner incidences (0,1,2,3). Equality for a vertex with positive incidence requires precisely three inner neighbours, one from each square. The total available incidence is at most 3*4*2=24.

If any count is <=1 (for either colour), choose that pair and those terminals, and choose the opposite colour for the third square. Weight excess <=2. Otherwise all twelve counts for both colours are >=2. Both sums must then be exactly 24; every count equals 2. Equality forces all available inner incidences to be used in outer triples, each of degree three and touching one inner from each square. There are exactly eight such outer vertices on each side, sixteen in total. The 12 cycle vertices, 12 terminals, 24 inners and 16 outer vertices already have degree three in their union, so, by connectivity, G equals that union and N=64.

Choose any two same-colour squares and the third opposite: I=2, all c_j=0, and weight excess=4. Since N=64 has residue 1 modulo 3, the actual sufficient excess threshold is 11-4=7. Proposition 2.1 therefore again gives gamma(F)<=floor(N/3)-6. Adding the six chosen vertices finishes the proof.

## Scope and reproducibility

This proves the distance-six-or-greater case of exactly three disjoint squares, conditional only on the same external proposition used for the previous two-square theorem. No solver result is needed. The all-distinct saturated skeleton was independently found by the exploratory three-square QF_LIA search (CI run 50350013404, job 155324547230 at head 62d015a96908f969e6d8f45c3fc4771de1b48be6); its SAT status is consistent with the universal excess-3 obstruction and the order-64 resolution. Distance five and closer triple arrangements remain separate questions. Independent mathematical review and the external CSS audit remain outstanding.

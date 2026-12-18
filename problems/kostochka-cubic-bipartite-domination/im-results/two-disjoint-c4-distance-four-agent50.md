# Two disjoint 4-cycles at distance four: shared-neighbour reduction

**Status:** Conditional partial theorem, assuming Cheng–Shen–Zhang Proposition 2.1 (arXiv:2611.30512v1); the proposition audit is #6816. Together with the [distance-five parity theorem](two-disjoint-c4-distance-five-agent50.md), this covers all distances at least four analytically. The [distance-three computational companion](two-disjoint-c4-distance-three-smt-agent50.md) now extends the conditional result to distance three. The original Kostochka conjecture remains open.

Let G be finite simple cubic bipartite, with exactly two 4-cycles at distance four. Delete the two cycles to obtain H of order n=N-8. Its eight terminals are distinct, of degree two; all other vertices have degree three. No two terminals are adjacent (a cross edge gives distance three, an internal edge gives another C4). H is C4-free.

A shortest path between the cycles gives terminals t_1,t_2, one on each cycle, in the same colour class, with a common H-neighbour. Let u_1,u_2 be the other terminal of that same colour on their respective cycles. Put T={t_1,u_1,t_2,u_2}. For any choice a_1 in {t_1,u_1}, a_2 in {t_2,u_2}, let b_j be the other terminal in that pair. The mixed state selects a_j and the cycle vertex attached to b_j; both cycles and P=T union X are dominated, where X=N_H(a_1) union N_H(a_2).

Define o=4-|X| (0 or 1), c=e_H(T,X)-4 (nonnegative), L=the number of residual vertices adjacent to two X-vertices, and S=the number of residual vertices adjacent to both b_1,b_2. Since H is C4-free, every residual vertex on the T side has at most one neighbour from each N_H(a_j), and every residual vertex on the X side can meet only the two unselected b_j in T. Hence no residual vertex loses three edges. Remaining terminals lie on the X side and lose none: they cannot meet T by terminal independence or X by parity. Thus every residual vertex losing two edges is a cubic nonterminal, so the number of degree-one vertices in F=H-P is L+S and none has degree zero. Also S<=1 by C4-freeness. Applying the exact degree-sum identity from the distance-seven note with |P|=8-o, terminal count 4 and e(H[P])=4+c yields

    w(F)-4(n-4) = o - 2c + 2L + 2S.             (1)

We show the right side is at most 3.

**First choice.** Take a_j=t_j. Their common neighbour x is unique, so o=1. Write N(t_1)={x,x_1}, N(t_2)={x,x_2}. A residual vertex adjacent to x and x_i creates a C4 with t_i, so every long collision must be a common neighbour of x_1 and x_2. There is at most one such vertex, so L<=1. If c>=1 or S=0, (1) is at most 3.

**Remaining case.** Suppose c=0 and S=1. Then no neighbour of either t_j is incident with either u_j, since the four selected-terminal incidences already exhaust e_H(T,X)=4. The terminals u_1,u_2 have a common neighbour y outside X. Switch to a_1=t_1 and a_2=u_2. Their neighbourhoods are disjoint, so o'=0. The unselected terminals are u_1,t_2, whose neighbourhoods are disjoint by c=0 for the first choice, so S'=0. The vertices x and y are both in the new X and are each incident with one selected and one unselected terminal, so c'>=2. Each of the two new selected terminal-neighbour sets has at most three edges to nonterminals on the T side: its shared neighbour x or y has at most one such edge, its other neighbour has at most two. Every long collision consumes one of these edges from each set, so L'<=3. Hence (1) is at most -4+6=2.

In all cases w(F)<=4(n-4)+3=4(N-12)+3. Writing N=3k+r, 0<=r<=2, this is at most 12(k-4)+11. Since F is unmarked, bipartite and C4-free, Proposition 2.1 gives 12 gamma(F)<=w(F), and integrality yields gamma(F)<=k-4. Add the four mixed-state vertices to dominate G, proving gamma(G)<=floor(N/3). QED.

The result is a subcase, conditional on the cited proposition. For distance three there can be cross-terminal edges, so this analytic proof does not apply; the computational companion handles them. Distances below three are covered by the [touching-cycle computational companion](two-disjoint-c4-touching-smt-agent50.md); graphs with more C4s remain outside these two-cycle theorems.

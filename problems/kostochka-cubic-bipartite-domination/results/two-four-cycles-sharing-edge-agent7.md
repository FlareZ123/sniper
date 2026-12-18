# Cubic bipartite graphs with exactly two 4-cycles sharing an edge

**Status:** Complete author proof of this additional subcase. The full Kostochka conjecture remains open for components with three or more 4-cycles; the later conditional two-disjoint-cycle results cover every distance.

## Theorem

Let (G) be a finite simple cubic bipartite graph with exactly two 4-cycles, and suppose they share an edge. Then
[
\gamma(G)\le\left\lfloor\frac{|V(G)|}{3}\right\rfloor.
]

The proof again uses Proposition 2.1 of Cheng, Shen, and Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (2026).

## Proof

Two distinct 4-cycles in a cubic bipartite graph cannot share two edges without forcing a third 4-cycle: sharing a path of length two gives the alternate 4-cycle through the two unused incident edges, while sharing opposite edges forces the same remaining edges by bipartiteness. Thus the two cycles share precisely one edge. Let the two cycles be
[
Q_1=v_0v_1v_2v_3v_0,
\qquad
Q_2=v_0v_1t_1t_0v_0,
]
so they share precisely the edge (v_0v_1). For (i=0,1,2,3), let (t_i) denote the unique neighbour of (v_i) outside (Q_1). Thus the edge (t_0t_1) is the closing edge of (Q_2).

The four terminals are distinct. Equality of terminals attached to adjacent cycle vertices would give a triangle, impossible in a bipartite graph; equality for opposite cycle vertices would give a further 4-cycle distinct from (Q_1,Q_2).

Put (H=G-V(Q_1)), and let (n=|V(H)|=|V(G)|-4). The graph (H) is bipartite and (C_4)-free: the only other 4-cycle is (Q_2), which meets (Q_1) in the edge (v_0v_1), so it is not contained in (H). The four terminals have degree two in (H), and all other vertices have degree three.

The only terminal-terminal edge in (H) is (t_0t_1). Terminals attached to cycle vertices in the same bipartition class cannot be adjacent. Any other terminal pair in opposite classes is attached to consecutive vertices of (Q_1); an edge between such a pair would create a third 4-cycle using the corresponding edge of (Q_1).

Choose
[
D_0=\{v_0,t_2\}.
]
Let (x,y) be the two neighbours of (t_2) in (H). Neither is a terminal: an edge from (t_2) to (t_0) is impossible by bipartiteness, and an edge to (t_1) or (t_3) would create a third 4-cycle. The pre-dominated exterior is
[
P=N_G[D_0]\cap V(H)=\{t_0,t_2,x,y\}.
\tag{1}
]
The vertices (t_2,x,y) are in the usual mixed-state configuration. The vertex (t_0) has degree two in (H), one neighbour being (t_1). It is adjacent to at most one of (x,y), since adjacency to both would create the 4-cycle (t_2-x-t_0-y-t_2) in (H).

Let (F=H-P). The boundary (B=N_H(P)\setminus P) always contains (t_1), because (t_0t_1\in E(H)).

- If (t_0) is adjacent to one of (x,y), then that neighbour has one external neighbour, the other of (x,y) has two, and (t_0) has no external neighbour besides (t_1). Hence (|B|=4).
- If (t_0) is adjacent to neither (x) nor (y), then (x,y) each have two external neighbours and (t_0) has one external neighbour besides (t_1). Hence (|B|=6).

In both cases the boundary vertices are distinct. The external neighbourhoods of (x,y) are disjoint, since a common external neighbour would create a 4-cycle (t_2-x-z-y-t_2) in (H). These external neighbours lie in the same bipartition class as (t_0,t_2), whereas the external neighbours of (t_0) lie in the class of (x,y), so the groups do not overlap.

The vertex (t_1) is the only terminal in (B). The external neighbours of (x,y) lie in the class of (t_0,t_2), whose only terminals are (t_0,t_2\in P). The possible additional external neighbour (z) of (t_0) lies in the class of (x,y); it is not (t_1) (the graph is simple and (t_1) is already a neighbour of (t_0)) and cannot be (t_3), since an edge (t_0t_3) would create a third 4-cycle using (v_0v_3). Thus every boundary vertex other than (t_1) is a nonterminal of degree three in (H), and loses exactly one edge in (F), becoming degree two.

The terminal (t_1) loses its edge to (t_0\in P) and has degree one in (F). The remaining terminal (t_3) is untouched: it is in the same bipartition class as (x,y), so cannot be adjacent to them, and terminal-terminal edges (t_0t_3,t_2t_3) are forbidden because they would create third 4-cycles. It therefore has degree two in (F). Every other vertex outside (P) retains degree three.

Consequently (F) has (n-4) vertices, exactly one degree-one vertex, exactly (b) degree-two vertices, and all remaining vertices degree three, where (b=|B|\in\{4,6\}). Its unmarked weight is
[
\begin{aligned}
w(F)
 &=8+5b+4((n-4)-1-b)\\
 &=4n+b-12\\
 &\le4n-6.
\end{aligned}
\tag{2}
]

The graph (F) is bipartite and (C_4)-free, hence has girth at least six and no (C_7)-component. It is unmarked, so the correction terms (s(F)) and (b_8(F)) in Proposition 2.1 vanish as well. That proposition gives
[
12\gamma(F)\le w(F)\le4n-6.
]
For every integer (n\ge4),
[
\left\lfloor\frac{4n-6}{12}\right\rfloor
=\left\lfloor\frac{n-2}{3}\right\rfloor,
]
so
[
\gamma(F)\le\left\lfloor\frac{n-2}{3}\right\rfloor.
\tag{3}
]

As in the one-cycle proof, (D_0) dominates all four vertices of (Q_1) and every vertex of (P), while a minimum dominating set (D_H) of (F) dominates the rest. Hence
[
\begin{aligned}
\gamma(G)
 &\le 2+\gamma(F)\\
 &\le 2+\left\lfloor\frac{n-2}{3}\right\rfloor\\
 &=\left\lfloor\frac{n+4}{3}\right\rfloor
 =\left\lfloor\frac{|V(G)|}{3}\right\rfloor.
\end{aligned}
]
This proves the theorem. \(\square\)

## Scope

Together with the exactly-one-4-cycle theorem, this settles every cubic bipartite graph whose connected components each have at most one 4-cycle, or exactly two 4-cycles sharing an edge. The separate disjoint-cycle results now cover exactly two disjoint 4-cycles (see the dossier); components with three or more remain open. No full-conjecture solution count is changed.

# Cubic bipartite graphs with exactly one 4-cycle

**Status:** Complete proof of the exactly-one-`C_4` subcase of Kostochka's cubic bipartite domination conjecture. The general conjecture, allowing three or more 4-cycles, remains open here; the later conditional two-cycle results cover exactly two.

## Theorem

Let (G) be a finite simple cubic bipartite graph of order (N) containing exactly one 4-cycle. Then
[
  \gamma(G)\le \left\lfloor\frac{N}{3}\right\rfloor.
]

The proof is a direct application of Proposition 2.1 of Cheng, Shen, and Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (2026).

## The marked-subcubic inequality used

A marked subcubic graph is a subcubic graph in which only vertices of degree at most two may be marked. A marked dominating set must dominate every unmarked vertex. Proposition 2.1 of Cheng–Shen–Zhang states
[
12\dot\gamma(F)\le w(F)+c_7(F)-2s(F)+b_8(F),
\tag{1}
]
for every marked subcubic graph of girth at least six. Here marked vertices have weight 4; unmarked vertices of degrees (0,1,2,3) have weights (12,8,5,4), respectively; (c_7) counts unmarked (C_7)-components; (s) counts components of minimum degree at least two containing a mark; and (b_8) counts the exceptional (C_8)-components with exactly three marks. We use (1) only for an unmarked bipartite graph (F). In that case (s(F)=b_8(F)=c_7(F)=0), so
[
12\gamma(F)\le w(F).
\tag{2}
]

## Proof

Let the unique 4-cycle be
[
Q=v_0v_1v_2v_3v_0,
]
with indices modulo four. Since (G) is cubic, each (v_i) has exactly one neighbour outside (Q); call it (t_i).

The four terminals (t_0,t_1,t_2,t_3) are distinct. If two adjacent cycle vertices had the same external neighbour, there would be a triangle, impossible in a bipartite graph. If opposite cycle vertices had the same external neighbour, that neighbour together with a two-edge arc of (Q) would give a second 4-cycle.

Put (H=G-V(Q)), and let (n=|V(H)|=N-4). The graph (H) is bipartite and (C_4)-free. Its four terminals have degree two in (H), and all other vertices have degree three.

There is no edge between two terminals in (H). Terminals attached to cycle vertices in the same bipartition class lie in the same class and cannot be adjacent. If (t_i,t_{i+1}) were adjacent, then
[
v_i v_{i+1} t_{i+1} t_i v_i
]
would be a 4-cycle distinct from (Q). Every pair of terminals in opposite bipartition classes is of this consecutive form.

Fix any (i), and choose the mixed local state
[
D_0=\{v_i,t_{i+2}\}.
]
Let (t=t_{i+2}), (u=t_i), and let (x,y) be the two neighbours of (t) in (H). Since (t) and (u) are terminals in the same bipartition class and terminal-terminal edges are forbidden, (x,y) are distinct nonterminals. The pre-dominated exterior set is exactly
[
P(D_0)=N_G[D_0]\cap V(H)=\{t,u,x,y\}.
\tag{3}
]
In particular, (D_0) dominates every vertex of (P(D_0)).

The vertex (u) is adjacent to at most one of (x,y): adjacency to both would create the 4-cycle (t-x-u-y-t) in (H). Also, the sets (N_H(x)\setminus P(D_0)) and (N_H(y)\setminus P(D_0)) are disjoint, since a common vertex (z) would give the 4-cycle (t-x-z-y-t) in (H).

Let
[
F=H-P(D_0)
]
be the induced exterior remaining after deleting (3). We now determine all degrees in (F).

- The vertex (t) has no neighbour outside (P(D_0)).
- If (u) is adjacent to neither (x) nor (y), then its two neighbours lie outside (P(D_0)), and (x,y) each have two neighbours outside (P(D_0)). This gives six boundary vertices.
- If (u) is adjacent to one of (x,y), then (u) has one neighbour outside (P(D_0)), that one of (x,y) has one neighbour outside (P(D_0)), and the other has two. This gives four boundary vertices.

In both cases these boundary vertices are all distinct. The external neighbours of (x) and (y) are disjoint by the (C_4)-free property. They lie in the same bipartition class as (t,u), whereas the external neighbours of (u) lie in the other class, so the two boundary groups cannot overlap.

Every boundary vertex has degree three in (H). Indeed, the boundary vertices adjacent to (x) or (y) lie in the same bipartition class as (t,u), whose only terminals are (t,u), already in (P(D_0)). The boundary vertices adjacent to (u) lie in the class of (x,y); the only terminals in that class are (t_{i+1},t_{i+3}), and neither can be adjacent to (u) because terminal-terminal edges are forbidden. Thus every boundary vertex loses exactly one edge and has degree two in (F).

The two terminals (t_{i+1},t_{i+3}) are not adjacent to (P(D_0)): they lie in the same bipartition class as (x,y), so cannot be adjacent to (x,y), and terminal-terminal edges are forbidden. They therefore retain degree two in (F). Every other vertex outside (P(D_0)) retains degree three.

It follows that (F) is bipartite, (C_4)-free, and has only degree-two and degree-three vertices. If (bin\{4,6\}) is the number of boundary vertices, then (F) has (n-4) vertices, exactly (b+2) of degree two, and all others of degree three. Its weight in (1) is therefore
[
\begin{aligned}
w(F)
 &=5(b+2)+4((n-4)-(b+2))\\
 &=4n+b-14\\
 &\le 4n-8=4(n-2).
\end{aligned}
\tag{4}
]

The graph (F) is bipartite, so it has no (C_7)-component. It is unmarked, so (s(F)=b_8(F)=0) as well. Applying (2) and (4) gives
[
12\gamma(F)\le w(F)\le4(n-2),
]
hence
[
\gamma(F)\le\left\lfloor\frac{n-2}{3}\right\rfloor.
\tag{5}
]

Let (D_H) be a minimum dominating set of (F). The set (D_0\cup D_H) dominates (G): (v_i) dominates its two cycle neighbours and (t_i), while (t_{i+2}) dominates the opposite cycle vertex (v_{i+2}); (3) is dominated by (D_0); and (F) is dominated by (D_H). Thus, using (5),
[
\begin{aligned}
\gamma(G)
 &\le |D_0|+|D_H|\\
 &\le 2+\left\lfloor\frac{n-2}{3}\right\rfloor\\
 &=\left\lfloor\frac{n+4}{3}\right\rfloor
 =\left\lfloor\frac{N}{3}\right\rfloor.
\end{aligned}
]
This proves the theorem. In fact, each of the four mixed local states works; none of the six cycle-pair states is needed. \(\square\)

## Scope and novelty status

This proves the one-4-cycle case of Kostochka's conjecture. Cheng–Shen–Zhang already settle the (C_4)-free cubic-bipartite case as a corollary of their girth-six theorem. The present argument uses their marked-graph Proposition 2.1 to cover the exactly-one-(C_4) case. The separate conditional two-cycle results now cover exactly two; the full conjecture with three or more is not solved and the global complete-solution count is unchanged.

A targeted literature search found the cited (C_4)-free result and the earlier no-(C_4), no-(C_8) result, but no exact-one-(C_4) theorem. This is a preliminary novelty assessment, not an exhaustive literature review.

## Componentwise corollary

If every connected component of a finite cubic bipartite graph has at most one 4-cycle, then the same bound holds for the whole graph. Apply the theorem above to each component with one 4-cycle, and apply Cheng–Shen–Zhang's girth-six theorem to each component with no 4-cycle. If the component orders are (N_1,\ldots,N_r), then
[
\gamma(G)=\sum_j\gamma(G_j)\le\sum_j\left\lfloor\frac{N_j}{3}\right\rfloor
\le\left\lfloor\frac{\sum_jN_j}{3}\right\rfloor
=\left\lfloor\frac{|V(G)|}{3}\right\rfloor.
]
Thus the result also covers disconnected cubic bipartite graphs in which no component contains more than one 4-cycle.

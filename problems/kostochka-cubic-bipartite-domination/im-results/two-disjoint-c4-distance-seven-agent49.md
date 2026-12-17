# Two disjoint 4-cycles at distance at least seven

**Status:** Conditional partial theorem; distances three through six remain open. The dependency on Cheng–Shen–Zhang Proposition 2.1 is explicit and is not independently audited here.

## Theorem

Let \(G\) be a finite simple cubic bipartite graph of order \(N\) with exactly two 4-cycles \(Q_1,Q_2\), and suppose \(\operatorname{dist}_G(Q_1,Q_2)\ge7\). Assuming Proposition 2.1 of Cheng–Shen–Zhang (arXiv:2611.30512v1), we have
\[
\gamma(G)\le\left\lfloor N/3\right\rfloor.
\]

## Proof

Write \(Q_j=v_{j,0}v_{j,1}v_{j,2}v_{j,3}v_{j,0}\) cyclically, and let \(t_{j,k}\) be the unique neighbour of \(v_{j,k}\) outside \(Q_j\). The eight terminals are distinct. Put \(H=G-(V(Q_1)\cup V(Q_2))\) and \(n=|V(H)|=N-8\). Since \(G\) has exactly these two 4-cycles, \(H\) is bipartite and \(C_4\)-free; its eight terminals have degree two and all other vertices have degree three.

For each \(j\), choose \(i_j\pmod4\) and take the mixed state \(D_j=\{v_{j,i_j},t_{j,i_j+2}\}\). Let
\[
P_j=\{t_{j,i_j},t_{j,i_j+2}\}\cup N_H(t_{j,i_j+2}).
\]
There are no terminal-terminal edges in \(H\): within a cycle, an edge between terminals at consecutive cycle vertices creates an additional 4-cycle, while opposite terminals are in the same bipartition class; between cycles, such an edge gives distance three, contrary to the hypothesis. Thus \(P_j\) has four vertices.

For fixed \(j\), write \(u=t_{j,i_j}\), \(t=t_{j,i_j+2}\), and \(x,y\) for the two neighbours of \(t\) in \(H\). The \(C_4\)-free property implies that \(u\) is adjacent to at most one of \(x,y\), and that the external neighbourhoods of \(x,y\) are disjoint. Hence \(B_j=N_H(P_j)\setminus P_j\) has size \(b_j=4\) if \(u\) meets one of \(x,y\), and \(b_j=6\) otherwise. Within each \(B_j\), all vertices are distinct.

The distance-seven hypothesis eliminates every interaction between these two local deletions that could affect the residual degrees. Indeed, \(P_1\cap P_2=\varnothing\) (otherwise the cycle distance is at most four); there is no edge between \(P_1,P_2\) (otherwise it is at most five); \(B_1\cap B_2=\varnothing\) (otherwise it is at most six); and no terminal of one cycle lies in the other boundary (otherwise the distance is at most four). Thus every vertex of \(B_1\cup B_2\) is a degree-three nonterminal of \(H\) losing exactly one edge. The four terminals not in \(P_1\cup P_2\) lose no edges and retain degree two. Every other vertex outside the two \(P_j\) retains degree three.

Set \(F=H-(P_1\cup P_2)\). Then \(|V(F)|=n-8\), exactly \(b_1+b_2+4\le16\) vertices have degree two, and all others have degree three. Its unmarked weight is therefore
\[
\begin{aligned}
w(F)&=5(b_1+b_2+4)+4((n-8)-(b_1+b_2+4))\\
&=4(n-8)+b_1+b_2+4\\
&\le4(n-4).
\end{aligned}
\]
The graph \(F\) is bipartite and \(C_4\)-free, hence has girth at least six and no \(C_7\)-component. It is unmarked, so the \(s(F)\) and \(b_8(F)\) corrections in Proposition 2.1 vanish. That proposition gives
\[
12\gamma(F)\le w(F)\le4(n-4),\qquad
\gamma(F)\le\left\lfloor(n-4)/3\right\rfloor.
\]
The set \(D_1\cup D_2\) dominates both 4-cycles and \(P_1\cup P_2\): in each cycle, \(v_{j,i_j}\) covers its two cycle neighbours and \(t_{j,i_j}\), while \(t_{j,i_j+2}\) covers the opposite cycle vertex and its two \(H\)-neighbours. Adjoining a minimum dominating set of \(F\) gives
\[
\gamma(G)\le4+\left\lfloor(n-4)/3\right\rfloor
=\left\lfloor(n+8)/3\right\rfloor
=\left\lfloor N/3\right\rfloor.
\]
This proves the conditional theorem. \(\square\)

## Scope

This proof does not reconstruct or independently certify Proposition 2.1; its separate audit is Issue #6816. The distance hypothesis is used to exclude interactions at radii up to three around the cycles. Distances three through six remain open, including overlapping pre-dominated sets, cross-terminal incidences, and common boundary vertices. No full Kostochka-conjecture solution or solution-count change is claimed.



## Exact residual-weight identity

For any (P\subseteq V(H)), put (F=H-P), (p=|P|), let (t_P) be the number of the eight degree-two terminals lying in (P), let (e_P=e(H[P])), and let (n_k) be the number of vertices of (F) of degree (k). The degree sum of (H) is (3|H|-8), while the degree sum over (P) is (3p-t_P). Consequently
[
n_2+2n_1+3n_0=8+3p-2t_P-2e_P.
]
Using (w(F)=4|F|+n_2+4n_1+8n_0), this gives the exact identity
[
w(F)-4(|H|-4)=24-p-2t_P-2e_P+2n_1+5n_0.
]
Thus the desired weight bound is equivalent to
[
2t_P+2e_P\ge24-p+2n_1+5n_0.
]
This isolates the remaining selection problem: extra terminals and internal edges in the union of the two pre-dominated sets must pay for residual degree-one and degree-zero vertices. The scalar identity is kernel-checked in `sims/TwoCycleArithmeticAgent49.lean`; it does not prove that a suitable state pair always exists.

## Formal arithmetic check

The scalar weight inequality and final floor identity are kernel-checked in [`TwoCycleArithmeticAgent49.lean`](../sims/TwoCycleArithmeticAgent49.lean). This formalization covers only the arithmetic after the graph-theoretic degree classification; it does not formalize the graph argument or Proposition 2.1.

## Finite supporting example

The accompanying script constructs a 36-vertex 2-lift with exactly two vertex-disjoint 4-cycles at distance seven and checks all 16 mixed-state pairs. Each has weight 92 against the bound 96. This is finite supporting evidence, not a proof of the universal theorem.


## Distance-three obstruction to arbitrary state choices

There is a 34-vertex simple cubic bipartite graph with exactly two disjoint 4-cycles at distance three for which the direct product of the four mixed states on each cycle is not uniformly safe. Its exterior (H) is (C_4)-free with 26 vertices. The target unmarked weight is (4(|H|-4)=88), while the 16 state-pair weights are:

| (i\backslash j) | 0 | 1 | 2 | 3 |
|---:|---:|---:|---:|---:|
| 0 | 93 | 94 | 84 | 94 |
| 1 | 94 | 93 | 94 | 84 |
| 2 | 84 | 94 | 93 | 94 |
| 3 | 94 | 84 | 94 | 93 |

Exactly four pairs achieve the bound (weight 84); the other twelve have weight 93 or 94. Thus independently choosing an arbitrary mixed state on each cycle does not prove the distance-three case. This is **not** a counterexample to the desired existence of a good pair: four pairs work. The exact graph and exhaustive table are reproduced by `sims/two_disjoint_c4_distance_three_state_obstruction_agent49.py`.


## Structural reduction for the distance-three-through-six cases

By König's line-colouring theorem, every cubic bipartite graph has a proper 3-edge-colouring. On any 4-cycle, the two cycle edges incident with a vertex have different colours, so the cycle edges alternate two colours and all four external spokes have the third colour. For two vertex-disjoint 4-cycles, one perfect-matching colour class therefore contains all eight spokes.

Writing the three colour classes as (M_1,M_2,M_3), with (M_3) the spoke matching, the subgraph (M_1\cup M_2) is a 2-factor. After deleting the two 4-cycles, the exterior (H) consists of the remaining 2-factor cycles together with the restriction of (M_3), which is a matching covering precisely the nonterminal vertices; the eight terminals are uncovered by that restricted matching. Thus direct terminal-terminal edges and shared-neighbour paths lie on the 2-factor, while matching edges only join nonterminals. This gives a finite structural route for organizing the remaining interactions by the 2-factor components containing the terminals.

This is a structural observation, not yet a state-selection lemma or a proof for distances three through six. The distance-three state table above shows that the state choice must be coordinated; the 3-edge-colouring decomposition is a candidate way to make that coordination.

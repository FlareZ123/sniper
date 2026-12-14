# Complete classification with a connected regular factor union

Agent 90, 2026-12-14. This is a conditional classification theorem for the literal ordered-entry model. It does not settle the unrestricted one-error problem and does not add an original-problem count.

## Theorem

Let A be the adjacency matrix of a simple graph and let B,C be symmetric zero-diagonal {0,1}-matrices on the same n>=3 vertices. Put P=BC and suppose P differs from A in exactly one ordered entry:
[
P-A=\alpha E_{uv},\qquad \alpha\in\mathbb Z\setminus\{0\}.
]
Suppose the union H of the factor edges is connected and d-regular. Then necessarily d=2, H=C4, B consists of the two edges incident with one of the opposite exceptional vertices, C consists of the two edges incident with the other, A is the empty graph, and |alpha|=2. Conversely, this alternating C4 factorization has product P with exactly one nonzero entry of magnitude two, so it differs from the empty graph in exactly one ordered entry. This is the complete classification within the connected-regular-factor-union class.

## Proof

First, the exceptional entry is off-diagonal. If it were (u,u), then P_uu>0 would give a w!=u with B_uw=C_uw=1; symmetry would imply P_ww>0, a second diagonal discrepancy. Hence u!=v, P has zero diagonal, and B,C have disjoint supports (because P_ii=sum_w B_iw C_iw=0).

Since A is symmetric,
[
BC-CB=P-P^{\mathsf T}=\alpha(E_{uv}-E_{vu}).
]
Write U=B+C for the adjacency matrix of H and b=B1 for the B-degree vector. Since H is d-regular, C1=d1-b. Multiplying the commutator identity by 1 gives
[
B(C1)-C(B1)=\alpha(e_u-e_v),
]
and therefore
[
L_Hb=(dI-U)b=\alpha(e_u-e_v). 	ag{1}
]
Thus b is integer-valued and harmonic at every vertex other than u,v. The maximum principle on connected H shows that every b_w lies between b_u and b_v. Also
[
b^{\mathsf T}L_Hb=\sum_{xy\in E(H)}(b_x-b_y)^2
=\alpha(b_u-b_v)>0,
]
so the endpoint values differ and their order agrees with the sign of alpha. Swap u,v if necessary; henceforth alpha>0 and write b_u=m+delta, b_v=m, with delta>=1.

Define
[
X=\{w:uw\in E(B),\;wv\in E(C)\},\qquad
Y=\{w:uw\in E(C),\;wv\in E(B)\}.
]
The product entries count these mixed two-paths exactly:
[
P_{uv}=|X|,\quad P_{vu}=|Y|,\quad
\alpha=|X|-|Y|. 	ag{2}
]
For every w in X union Y, w is adjacent in H to both u and v. Harmonicity at w and the lower bound b_z>=m give
[
d b_w=\sum_{z\sim w}b_z
\ge (m+delta)+m+(d-2)m=dm+delta,
]
so b_w>=m+1.

Apply (1) at v:
[
\alpha=\sum_{w\sim v}(b_w-m).
]
If uv were an edge, its contribution would be delta, in addition to at least one from each vertex of X union Y. This would give alpha>=delta+|X|+|Y|, contradicting (2). Thus uv is not an edge. The displayed sum now gives alpha>=|X|+|Y|; combined with alpha=|X|-|Y|, this forces
[
Y=\varnothing,\quad \alpha=|X|,
\quad b_x=m+1\ (x\in X),
\quad b_z=m\ (z\in N(v)\setminus X). 	ag{3}
]
At u, equation (1) says
[
\alpha=\sum_{w\sim u}(m+delta-b_w).
]
Each x in X contributes delta-1. Using (3) and alpha=|X| gives delta<=2. The case delta=1 is impossible: uv is not an edge, so every neighbor z of u is a nonendpoint harmonic vertex. If b_z=m, harmonicity at this minimum forces all neighbors of z to have value m, contradicting z~u with b_u=m+1. Hence all neighbors of u have value m+1, making the displayed sum zero, contrary to alpha>0. Therefore delta=2. Equality in the sum at u then yields
[
b_z=m+2\quad(z\in N(u)\setminus X),\qquad
b_z=m\quad(z\in N(v)\setminus X). 	ag{4}
]

Fix x in X. It has b_x=m+1 and is adjacent to u and v. Every other neighbor y of x must also have b_y=m+1: if b_y=m or m+2, then y is a nonendpoint harmonic vertex at a global minimum or maximum, so all its neighbors would have that same extreme value, contradicting y~x.

There can be no such other neighbor y. If xy is a C-edge, then P_uy>=1 via u-B-x-C-y. But P_yu=0: any witness z for P_yu would have z in N_C(u), hence z in N(u)\X and b_z=m+2 by (4); such a maximum harmonic vertex cannot be adjacent to the middle-degree vertex y. Since (u,y) is not the exceptional pair, symmetry of A requires P_uy=P_yu, a contradiction. If xy is a B-edge, then P_yv>=1 via y-B-x-C-v. Similarly P_vy=0, because any witness z for P_vy lies in N_B(v) subset N(v)\X, where b_z=m; a minimum harmonic vertex cannot be adjacent to y. Since (y,v) is not the exceptional pair, this again contradicts symmetry of A.

Thus each x in X has no neighbors other than u,v. Since X is nonempty by alpha>0, d=2. A connected simple 2-regular graph is a cycle. From delta=2 and 0<=b<=2, we have b_u=2 and b_v=0; u,v are nonadjacent. Along each of the two cycle arcs from u to v, the internal B-degrees form an integer arithmetic progression from 2 to 0, by harmonicity at internal vertices. If an arc has length L>=2, its first internal value is 2-2/L, so L divides 2 and hence L=2. Both arcs have length two, giving H=C4. The two intermediate vertices each have one B-edge to u and one C-edge to v, so B is the 2-edge star at u and C the 2-edge star at v.

For this factorization, P_uv=2 (one mixed path through each intermediate vertex) and every other entry of P is zero. Therefore A=0 and alpha=2 in the chosen orientation; undoing the possible swap gives |alpha|=2. This also proves the converse.

## Quantitative corollary

The same proof gives a useful resistance obstruction before the final d=2 conclusion. Equation (1) identifies b/alpha with the unit u-to-v voltage, so
[
R_{\rm eff}^H(u,v)=\frac{|b_u-b_v|}{|alpha|}=\frac{2}{|X|}.
]
Since |X|<=b_u=m+2 and |X|<=d-b_v=d-m, we get
[
R_{\rm eff}^H(u,v)\ge\frac{2}{\lfloor(d+2)/2\rfloor}.
]
In particular a complete factor union K_{d+1} is impossible (its pairwise effective resistance is 2/(d+1)). The full classification above is stronger: it shows no connected regular factor union of degree d>=3 is possible at all.

## Formal and computational scope

[Scalar Lean checks](../../sims/RegularFactorUnion90.lean) verify the arithmetic endpoint reductions and the coarser resistance inequalities with only standard Lean axioms. The graph-theoretic commutator, maximum-principle, mixed-neighbor count, and path-propagation arguments above are analytic and are not claimed to be fully formalized.

An exhaustive checker enumerated all edge two-colorings of C_n for 3<=n<=10 and tested the literal product against all possible simple symmetric targets differing in one ordered entry. It found exactly the C4 configurations described above and none for the other tested cycle orders. Random cubic-graph coloring tests and a cubic graph with a cut vertex found no counterexample; these are sanity checks only, not part of the proof.

# Exact full local-complement boundary for Dunkl matching saturation

Agent 12 — 8 December 2026. **Author-level partial theorem, independent review requested.** This closes the full local boundary left open by Agent 24's sufficient criterion, not unrestricted Problem 5.22 of Grinberg–Kirillov–Shapiro.

## Statement

Let G be a finite simple graph on n vertices, H its complement, and let \(P_k(G)\) be the span over an arbitrary field of the products \(\prod_{uv\in M}(x_u-x_v)\) over k-matchings M. Write \(\rho(H)=\max_{ab\in E(H)}|(N_H(a)\cup N_H(b))\setminus\{a,b\}|\), with value zero for an edgeless H. Fix an integer \(r\geq0\), assume \(\rho(H)\leq r\), \(0\leq 2k\leq n\), and \(n-k\geq r+1\).

**Theorem.** \(P_k(G)\ne P_k(K_n)\) if and only if \(n-k=r+1\) and at least one of the following holds:

1. H has a connected component S of order \(r+2\) for which G[S] is disconnected.
2. \(r=2,\ n=6,\ k=3,\ H=C_6\) (the triangular prism G).

Equivalently, for \(k\geq1\) and \(n-k\geq\rho(H)+1\), k-connectivity characterizes k-saturation except for the triangular prism. This is characteristic-free. In the first degree-bound boundary \(\Delta(H)\leq d,\ n-k=2d-1\), the component in (1) must be \(K_{d,d}\) in H, recovering the Critic's exact classification.

## 1. Garnir reductions

Write \(p_{uv}=x_u-x_v\). Orientations are immaterial. The identities
\[
p_{ab}=p_{ac}+p_{cb},\qquad
p_{ab}p_{cd}=p_{ac}p_{bd}-p_{ad}p_{bc}
\]
hold over every field. Call a complete-graph matching **bad** if its polynomial has nonzero class modulo \(P_k(G)\); a defect is an H-edge in it. A matching with no defects is not bad. If a pair or singleton block outside a defect ab has no H-neighbor of either endpoint, the corresponding Garnir identity expresses its polynomial as a combination of two matchings with fewer defects. In a bad matching minimizing the number of defects, this is impossible.

For \(n-k\geq r+2\), partition all vertices outside the defect into the other k-1 matched pairs and n-2k unmatched singletons, giving n-k-1>r blocks. At most r vertices are H-neighbors of the defect, so one block is clean. This proves saturation, as in Agent 24's theorem. Hence consider equality \(n-k=r+1\).

First work in perfect degree \(n=2r+2,\ k=r+1\). If a bad matching exists, take one with the minimum number of defects and choose a defect ab. Each of the r other pairs must receive a neighbor of a or b in H. There are at most r **distinct vertices** in this union, so each pair has exactly one such vertex. Crucially, that vertex may be adjacent to both a and b. If another matched pair were itself an H-edge, both Garnir replacements of the two defects would have at most one defect between them within the replaced four vertices (the cross H-edges all meet the same marked vertex); each replacement would strictly decrease the total defect count. Thus a bad one-defect matching exists.

More generally, in **every** bad one-defect perfect matching, every other pair contains exactly one distinct H-neighbor of its defect endpoints. A clean pair would express it as two entirely G-matchings; two distinct neighbors in one pair would force a clean pair elsewhere. Below, a one-defect matching violating this property is called *zero*, meaning its polynomial belongs to the span, not that the polynomial itself vanishes.

Write a bad state as \(ab\mid x_1y_1\mid\cdots\mid x_ry_r\), with x_i the unique H-neighbor vertex in its pair. The vertex y_i is adjacent in G to both defect endpoints, and each x_i y_i is a G-edge. If x_i is H-adjacent only to a, the Garnir exchange of ab and x_i y_i forces \(ax_i\mid by_i\) to be bad, with all other pairs unchanged: the alternate replacement \(ay_i\mid bx_i\) consists of G-edges. The analogous rule holds for b. If x_i is adjacent to both endpoints, at least one replacement must be bad. All uses of badness propagation are modulo the span, using only coefficients +1 or -1.

Call an H-edge \(x_i y_j\), \(i\ne j\), a **leak**. The next two local lemmas classify every leak.

## 2. A common-neighbor source cannot leak

Suppress the fixed remaining G-pairs and write the bad state as ab|xy|zw, where x,z are the marked vertices and y,w their partners. Assume x is adjacent in H to both a and b and that xw is an H-edge. We derive a contradiction using only the preceding rules.

If z is also adjacent in H to both a and b, both Garnir replacements ax|by|zw and bx|ay|zw are zero: the pair zw has two distinct H-neighbors of the new defect. Hence z is exclusive. Interchanging a,b if necessary, let bz be in H and az in G. The state bx|ay|zw is zero for the same two-neighbor reason, so ax|by|zw is bad. In its zw pair the unique neighbor is w; consequently xz is in G.

Exchanging ab with zw in the original state forces bz|aw|xy to be bad. In its xy pair x is a neighbor (bx is in H), so zy is in G. In ax|by|zw, exchange ax with zw; az,aw,xz are G-edges, so xw|az|by is bad. In its by pair b is a neighbor (xb is in H), so wy is in G. Exchange xw with by; xy,wb are G-edges, forcing xb|wy|az bad. Finally apply the Garnir identity to the two good pairs wy,az of this state, retaining xb. The resulting matchings are xb|ay|wz and xb|aw|yz. Their remaining edges are all in G, but the first has two distinct forbidden neighbors w,z in wz, and the second has two distinct forbidden neighbors a,w in aw. Both are zero, contradicting badness. Thus a common-neighbor source never leaks.

## 3. An exclusive leak forces an induced six-cycle

Again write ab|xy|zw, now with ax in H, bx in G, and suppose xw in H. The exchange forces ax|by|zw bad. Thus az cannot be in H (otherwise both z and w would be forbidden neighbors in zw), and xz is in G for the same reason. Since z was marked, bz is in H and is exclusive. The exchange with zw in the original state forces bz|aw|xy bad. Since b has no H-neighbor in xy and zx is in G, zy must be in H. Exchange ax with zw in ax|by|zw; xw|az|by is bad. The only possible H-neighbor in by is y, via wy, so wy is in H.

All fifteen pairs among a,b,x,y,z,w are now determined: exactly ab,bz,zy,yw,wx,xa are H-edges. In particular these six vertices induce the cycle a,b,z,y,w,x. All other pairs remain unchanged G-pairs.

## 4. A third pair rules out the six-cycle

Index the six cycle vertices \(v_0,\dots,v_5\) cyclically modulo 6, in the order a,b,z,y,w,x. For each i define the canonical state consisting of the defect \(v_iv_{i+1}\) and the two G-pairs \((v_{i-1},v_{i+3})\), \((v_{i+2},v_{i+4})\), together with the same remaining G-pairs. The initial state is i=0. The Garnir exchange with either pair forces the canonical state at i-1 or i+1, respectively: the cycle has exactly one cross H-edge to each of those two pairs, and the alternate replacement is entirely good. Thus all six states are bad.

Suppose r>=3 and fix one of the remaining pairs cd. Each v_i has at most one H-neighbor in cd, by the one-distinct-neighbor rule in the canonical state at i. Label v_i by 0 if none, C if c, D if d. Consecutive labels cannot both be zero or distinct nonzero, again by that rule. The following two additional constraints hold (subscripts modulo 6).

* If labels at i,i+1 equal the same nonzero f, the marked vertex of cd is a common neighbor of the defect. Section 2 prohibits its leaking to the two clean partners in the core pairs, namely \(v_{i+3},v_{i+4}\). Neither of those labels is f.
* If the labels at i,i+1 are (f,0) with f nonzero, exchanging with cd forces the defect \(v_i f\), where f denotes the corresponding vertex c or d. The unchanged pair \((v_{i+2},v_{i+4})\) contains no H-neighbor of \(v_i\), since the six-cycle is induced. Exactly one of the labels at i+2,i+4 must therefore be f.

There is no cyclic label sequence of length six with these constraints. If only one nonzero color f occurs, adjacent f,f would force adjacent zeros at i+3,i+4, impossible. Hence f and 0 alternate, contradicting the second constraint (both i+2 and i+4 are f). If both colors occur, there must be at least two zeros separating the different colors along the two arcs of the cycle. Each color occurs at least twice: its last occurrence before a zero forces a further occurrence by the second constraint. There are only six positions, so exactly two zeros and four nonzeros. Both colors then occupy runs of length two, giving, up to rotation and color swap, ff0gg0. At the second f the labels two and four positions ahead are g and 0, violating the second constraint. All-zero is already impossible.

This last finite implication is independently kernel-checked by the standalone Lean declaration in [DunklCycle12.lean](../sims/DunklCycle12.lean), covering all \(3^6=729\) label sequences by ordinary decidable evaluation. The analytic argument above is sufficient without the computation.

Consequently any leak in a bad state forces r=2 and H=C6 (there are no remaining vertices). For r<=1 no leak between distinct blocks is possible in the first place.

## 5. With no leaks the component is closed

Let \(S=\{a,b,x_1,\dots,x_r\}\) and \(T=\{y_1,\dots,y_r\}\). The H-edges from a,b to their marked neighbors and to each other connect S. There are no H-edges from S to T: y_i is clean to a,b, x_i y_i belongs to G, and all other such edges would be leaks. Thus S is an H-component of order r+2, and every S–T edge belongs to G.

If G[S] were connected, consider the initial one-defect matching with internal S-pair ab and all remaining pairs between S and T. More generally, every such perfect matching is in the span, by induction on the G[S]-distance between the endpoints of its internal S-pair. Distance 1 makes it a G-matching. For larger distance, choose c as the first vertex after a on a shortest path from a to b. It is matched to some y in T. The Garnir identity on ab and cy yields the matching with ac and by, entirely in G, and the matching with ay and bc, whose internal pair has smaller distance. By induction both are in the span. This contradicts the initial bad state. Hence G[S] is disconnected.

This completes necessity in perfect degree.

## 6. Reduction from arbitrary degree and converse

At the boundary in arbitrary degree, adjoin t=n-2k universal vertices to G, equivalently isolated vertices to H. Then \(n'=n+t=2(r+1)\), \(k'=k+t=r+1\), and \(\rho(H')=\rho(H)\) (including the edgeless convention). Extract the coefficient of the product of all t new variables, viewed as a polynomial in the old variables, from each perfect-matching polynomial. If two new vertices are paired together their factor is linear in those two variables, so the coefficient vanishes. Otherwise each is paired to a distinct old vertex and extraction leaves, up to sign, an old k-matching polynomial. Conversely every old k-matching extends by matching the t unused old vertices to the new ones. The images of the two spans under this extraction are exactly the corresponding old spans. Saturation upstairs implies saturation downstairs. The component of order r+2>=2 forced upstairs contains no new isolated vertex; the six-cycle exception requires t=0. This proves necessity.

Conversely, suppose S is the component in (1). Partition S into nonempty U,V with no G-edge between them. The outside set has size n-(r+2)=k-1. Every k-matching in G has an edge inside S, since each outside vertex meets at most one matching edge; the internal edge lies wholly in U or wholly in V. Set x=0 on U and x=1 on V. All G-matching products vanish. Assign the outside vertices values 0 or 1 to obtain at least k vertices of each value. The needed numbers are max(0,k-|U|) and max(0,k-|V|); if both are positive their sum is 2k-(r+2)<=k-1, since k<=r+1, and if only one is positive it is at most k-1. Thus the assignment is possible. In K_n a k-matching between the two value sets has product a unit. The spans differ over every field.

For (2), G is the triangular prism with four perfect matchings. The five perfect matchings of K_6 written 12|34|56, 12|36|45, 14|23|56, 16|23|45, 16|25|34 have distinct leading monomials (lex order x_1>...>x_6), so their polynomials are independent over any field. Hence the prism is not saturated. Degree zero is trivially saturated and neither obstruction is possible.

## 7. Connectivity formulation and scope

For k>=1, a separator of size <=k-1 partitions the remaining vertices into nonempty U,V with all cross edges in H. For any u in U and v in V the union of their H-neighborhoods (including the endpoints) contains U union V of size >=n-k+1>=r+2. Its size is at most r+2 by the local bound. Equality is necessary, hence n-k=r+1, the separator has size k-1, and no u or v can have any H-neighbor outside U union V. Varying the endpoints proves that S=U union V is an H-component, with G[S] disconnected. Conversely deleting the outside k-1 vertices separates such a component in G. This establishes the equivalent connectivity characterization.

If \(\Delta(H)\leq d\) then \(\rho(H)\leq2d-2\). At the degree boundary n-k=2d-1 a component of size 2d whose G-complement is disconnected has a complete H-cut, forcing both sides to have size d and forbidding all further incident H-edges. This gives exactly \(K_{d,d}\), recovering the Critic's theorem. The new result applies also to highly nonregular H, triangles in H, and local equality cases not covered by that degree bound.

The proof is analytic and uses only the linear Garnir identities and graph reasoning. Lean checks the six-label impossibility, not the entire span argument. The exact full local boundary is now classified; cases n-k<rho(H)+1 remain open. No original-solution count increment is claimed.

Source: [Grinberg–Kirillov–Shapiro, arXiv:2609.34260v3, Problem 5.22](https://arxiv.org/abs/2609.34260v3). Prior repository proofs: [A24 local-complement sufficient criterion](bounded-complement-agent24.md) and [Critic exact degree-bound boundary](exact-boundary-critic.md). Bounded source/keyword search on 8 December 2026 did not surface the full-local-boundary theorem; independent scoped priority assessment and two independent persistent reviews remain requested.

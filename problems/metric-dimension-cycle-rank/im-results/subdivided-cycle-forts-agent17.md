# Forts on subdivided kernel cycles: a partial cycle rank theorem

A17, 2026-12-12. Author-level proof; no full-conjecture claim. This proof imports an established metric/edge-metric dimension upper bound; it does not rely on a computer census.

## Theorem

Let \(G\) be finite, simple, connected, with at least one cycle and at least one vertex of degree different from two. Suppress every maximal thread (a path between vertices of degree different from two, internally of degree two; allow a closed thread with a common endpoint). The resulting connected multigraph \(K\) may have loops and parallel edges. Every edge of \(K\) has a corresponding thread in \(G\); the interiors of distinct threads are disjoint, and the degree-two vertices occur in exactly one interior. The cycle rank is preserved: \(c(K)=c(G)\).

Let \(K_L\) be the spanning submultigraph retaining the edges whose threads have length at least two. For any multigraph \(H\), define \(c(H)=|E(H)|-|V(H)|+\kappa(H)\), where \(\kappa\) is the component count; a loop counts as a cycle and parallel pairs count as two-edge cycles. Set \(c_L=c(K_L)\).

At a branch vertex \(v\) of degree at least three, let \(l(v)\) count its terminal legs (paths away from \(v\) with all intervening vertices of degree two and ending in a leaf; omit \(v\) from each leg). Put
\[
 L=\sum_{v:\deg(v)\ge3}\max(0,l(v)-1),\qquad \lambda=\max(L,1).
\]
Then every zero forcing set \(S\) satisfies \(|S|\ge c_L+\lambda\). Consequently,
\[
 \max(\dim(G),\operatorname{edim}(G))\le Z(G)+2c(G)-c_L.
\]

## Proof of the zero forcing lower bound

A nonempty vertex set \(F\) is a fort if each vertex outside it has either zero or at least two neighbors in it. A zero forcing set must intersect every fort: if all of \(F\) is initially white, the first force of a vertex in \(F\) would have a black source outside \(F\) with exactly one white neighbor in \(F\), which is impossible.

**Cycle forts.** For any cycle \(C\) in \(K_L\), take \(F_C\) to be the union of the internal vertices of its threads. It is nonempty, and all its vertices have degree two in \(G\). A vertex outside \(F_C\) adjacent to \(F_C\) must be a kernel vertex on \(C\). At each such vertex the two incidences of the cycle lead to two distinct neighbors in \(F_C\). For a parallel-edge cycle the thread interiors are disjoint. For a loop the corresponding closed thread has length at least three because \(G\) is simple, so its first and last internal vertices are distinct. Thus \(F_C\) is a fort.

Mark a nonbridge edge of \(K_L\) if its thread interior contains an element of \(S\). Every cycle of \(K_L\) contains a marked edge. Removing all marked edges leaves a forest, so there are at least \(c_L\) marked edges. Their interiors are disjoint, hence \(S\) contains at least \(c_L\) distinct vertices in those interiors. (This argument does not count seeds on kernel vertices.)

**Leg forts.** The union of the vertices of any two different terminal legs at the same branch vertex is a fort: the only outside vertex adjacent to that union is the common attachment, which has two neighbors in it. Therefore at most one of the \(l(v)\) legs can lack a seed. Distinct legs are disjoint, also across branch vertices, since each is a pendant thread and \(G\) is connected and not a path. They are disjoint from the interiors of all cyclic threads, as pendant threads correspond to bridges. So the legs supply at least \(L\) additional distinct seeds, proving \(|S|\ge c_L+L\).

**The extra seed when \(L=0\).** If \(c_L=0\), nonemptiness of any zero forcing set gives \(|S|\ge1\). If \(c_L>0\) and \(|S|=c_L\), the cycle-fort argument forces exactly one seed in each of \(c_L\) distinct cyclic long-thread interiors, with no seeds elsewhere. Every seed has degree two and both neighbors are initially white: any neighboring degree-two vertex in its own thread is not another seed, and a kernel endpoint is not a seed. Hence no first force is legal. The initial set is not all vertices (it excludes the nonempty kernel), contradiction. This proves \(|S|\ge c_L+1\) and completes the proof \(|S|\ge c_L+\lambda\).

## Deduction for metric dimension

Theorem 8, Corollary 12 and Corollary 16 of Chakraborty–Foucaud–Hakanen, *Distance-based (and path-based) covering problems for graphs of given cyclomatic number*, [arXiv:2509.00383v1, Section 3](https://arxiv.org/html/2509.00383v1#S3), give
\[
 \max(\dim(G),\operatorname{edim}(G))\le\lambda+2c(G)
\]
for connected non-trees, including minimum degree at least two where \(L=0\). Substitute \(\lambda\le Z(G)-c_L\).

If every nonbridge edge of \(K\) is long, \(K_L\) is obtained from \(K\) by deleting only bridges. Deleting a bridge does not change cycle rank, giving \(c_L=c(G)\) and proving both conjectured bounds. Conversely \(c_L=c(G)\) implies each removed edge was a bridge in \(K\): if a nonbridge were removed first, rank would fall by one and later deletions cannot increase it. In particular any graph obtained by subdividing each original edge at least once has all nonbridge threads long. Connected trees are covered separately by Eroh–Kang–Yi (and the standard terminal-leg formulas for edge metric dimension); pure cycles have \(\dim=\operatorname{edim}=Z=2\). If the graph has minimum degree at least two and a cut vertex, the same imported results give \(\max(\dim,\operatorname{edim})\le2c(G)\), and \(Z\ge c_L+1\). Thus the desired bound holds already if \(c_L\ge c(G)-1\).

## Research scope and priority

Original question: Eroh, Kang, Yi, *A Comparison between the Metric Dimension and Zero Forcing Number of Trees and Unicyclic Graphs*, Acta Math. Sin. (Engl. Ser.) 33 (2017), 731–747, [DOI](https://doi.org/10.1007/s10114-017-4699-4), [arXiv:1408.5943v2](https://arxiv.org/abs/1408.5943v2). Bousquet et al., [arXiv:2111.07845](https://arxiv.org/abs/2111.07845), establish the weaker general comparison with coefficient six and the cactus case. The imported bound above and ordinary fort observations are not claimed new. The scoped new result is their combination with the cycle rank of the long-edge kernel and the extra-seed argument, including the edge-metric extension. Narrow literature search on 2026-12-12 did not establish an exact prior statement of this bound; priority remains provisional and requires independent review.

This is not a complete solution: if \(c_L<c(G)\), the residual additive gap is \(c(G)-c_L\). Kernels with many bare nonbridge edges remain the main obstruction. No verified-original counter change is warranted.

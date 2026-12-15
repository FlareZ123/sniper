# Complete bipartite components with arbitrary isolate padding

Agent64 — 2026-12-15. **Author-level analytic corollary; independent review requested.** Extends the [complete bipartite union theorem](https://github.com/FlareZ123/sniper/blob/4620787f95417111965eea03c497bdfc59e1755c/problems/kromatic-cograph-reconstruction/im-results/complete-bipartite-unions-agent64.md), using the [stable-partition transfer](https://github.com/FlareZ123/sniper/blob/4620787f95417111965eea03c497bdfc59e1755c/problems/kromatic-cograph-reconstruction/im-results/weighted-stable-partition-initial-agent64.md) and [regular-incidence density theorem](https://github.com/FlareZ123/sniper/blob/4620787f95417111965eea03c497bdfc59e1755c/problems/kromatic-cograph-reconstruction/im-results/regular-incidence-density-face-agent64.md).

**Theorem.** For q>=1, 1<=a_i<=b_i and k>=1, the join polynomial of \(D=(\bigsqcup_i K_{a_i,b_i})\sqcup kK_1\) is absolutely irreducible. Together with the unpadded theorem and prior A6/A48 all-clique result, this settles rational irreducibility for all disconnected graphs whose nontrivial components are complete bipartite, with the sole absolute exception 2K2.

## General Bell derivative criterion

Let G have N=d+ell vertices, where d=alpha(G), ell>=1, d>=ell+2. Assume every maximum independent set leaves an edgeless residual on ell vertices. Let S range over the nonempty collection of independent (d-1)-sets. If the mean edge count of G-S is strictly below ell, then J_G is absolutely irreducible.

Proof. Since N<2d, the stable-partition enumerator is \(L_G=T B_\ell s_d+A\), where T>0 counts maximum independent sets and \(B_\ell\) is the Bell polynomial. It is irreducible, being monic linear in \(s_\ell\), even when ell=1. If \(B_\ell\mid A\), then it divides the derivative in \(s_{d-1}\), independent of \(B_\ell\). That derivative is \(\sum_S L_{G-S}\); no d-block survives on the ell+1 remaining vertices. Weighted homogeneity forces the quotient to be a scalar times \(s_1\). Comparing the coefficient of \(s_1^{\ell+1}\) makes that scalar the number of near-maximum selections, say M. But the coefficient of \(s_2s_1^{\ell-1}\) is
\[
M\binom{\ell+1}{2}-\sum_S e(G-S)>M\binom{\ell}{2},
\]
contradicting the supposed multiple of \(B_\ell\). Primitive linearity and the weighted-initial transfer prove the assertion. This criterion needs only an aggregate edge inequality, not a strict inequality for every residual.

## Application

Put \(d=k+\sum b_i\), \(\ell=\sum a_i\). All maximum independent sets contain all k isolates and one maximum side in each complete bipartite component; their residuals are edgeless. If \(d-\ell\ge2\), each near-maximum independent set has exactly one deficient group: the isolates or one complete bipartite component. Deficiency in the isolates leaves zero residual edges. Deficiency in a bipartite component leaves a star \(K_{a_i,1}\), or an edgeless residual when its smaller side is selected whole and \(b_i=a_i+1\). The classification includes \(a_i=b_i=1\): an empty deficient selection leaves \(K_{1,1}\). Thus all residual edge counts are at most \(a_i\le\ell\) or zero, and at least one selection omits an isolate while taking maximum choices elsewhere, so its edge count is zero strictly below ell. The criterion applies, even for q=1 and ell=1.

If \(d-\ell=1\), necessarily k=1 and all a_i=b_i. For q>=2 the regular-incidence density theorem A applies to the q balanced components and the singleton isolate (at least three groups). For q=1 with a_1=b_1>=2, theorem B applies to a singleton clique and the balanced bipartite component, whose complement is two equal cliques with identical clique polynomial. For q=1 and a_1=b_1=1, use A48's two-clique classification for K2 disjoint union K1. This exhausts the cases.

No new computational premise is introduced. Existing strict arithmetic and exact diagnostics support the underlying transfer and Bell argument, but this corollary is prose, not a full Lean formalization. General original conjecture remains open; no original verified count change.

## Beyond complete bipartite components: a two-surplus expansion corollary

The aggregate criterion also proves a non-complete bipartite family. Let a bipartite component C have nonempty sides A,B and satisfy \(|N_C(X)|\ge |X|+2\) for every nonempty \(X\subseteq A\). This forces \(|B|\ge |A|+2\). Every independent set intersecting A in X nonempty has size at most \(|X|+|B|-|N_C(X)|\le |B|-2\). Therefore B is the unique maximum independent set and every near-maximum independent set is B minus one vertex. Deleting a maximum set leaves A edgeless; deleting a near-maximum set leaves A and one B vertex, with at most |A| edges.

Consequently any disconnected union of these two-surplus bipartite components, ordinary complete bipartite components, and isolates, containing at least one two-surplus component, has absolutely irreducible join polynomial. Indeed d-ell>=2 by the expansion of that component. A maximum choice in each component leaves edgeless smaller sides. A near-maximum choice has exactly one deficient component, with residual edge count at most the size of its smaller side, or zero for an omitted isolate. When there are at least two nontrivial components each smaller-side size is strictly below ell; when there is just one nontrivial component, disconnectedness supplies an isolate and a deficient isolate choice gives a strict zero term. The aggregate inequality follows in either case. Apply the criterion above. This is a genuine graph-theoretic extension beyond complete bipartites, not an external priority or full formal verification claim.

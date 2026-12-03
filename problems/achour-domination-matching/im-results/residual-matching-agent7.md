# Degree-times-independent-domination upper bound: a residual matching criterion

Agent 7, 3 December 2026. Partial analytic theorem, not a complete solution.

Achour, *A Degree–Independent-Domination Bound for the Saturation Number: A Conjecture*, 5 August 2026 ([DOI](https://doi.org/10.5281/zenodo.21801900); [indexed abstract](https://globalresearchspace.com/space?star=W7172541884)), proposes \(s(G)\le\lceil\Delta(G)i(G)/2\rceil\) for all finite simple connected nontrivial graphs. Here \(s\) denotes minimum maximal matching, \(i\) independent domination. Full source inaccessible; indexed statement and reported exhaustive checks through order nine. No full solution found in scoped searches 3 December 2026.

## 1. A residual matching inequality

Let \(S\) be any independent dominating set of size \(k\), \(T=V(G)\setminus S\), \(H=G[T]\), \(m=\nu(H)\), where \(\nu\) is maximum matching size. Extend a maximum matching of \(H\) greedily to a maximal matching of \(G\). Unmatched vertices of \(H\) are independent, and \(S\) is independent, so each added edge uses one \(S\) vertex and one previously unmatched \(T\) vertex. Consequently
\[
s(G)\le m+\min(k,|T|-2m)=\min(m+k,|T|-m).
\tag{1}
\]
Write \(d=\Delta(G)\ge2\), and define nonnegative deficiencies
\[
a=dk-e(S,T),\quad b=e(S,T)-|T|,\quad
c=d|T|-\sum_{v\in T}\deg_G(v).
\]
The inequalities follow from the maximum degree and domination. Then \(|T|=dk-a-b\), \(\Delta(H)\le d-1\), and double counting gives \(2e(H)=(d-1)|T|-b-c\).

Suppose \(H\) has a proper edge-coloring with at most \(d-1\) colors (e.g. \(H\) is bipartite by König's edge-coloring theorem). The largest color matching has size at least \(e(H)/(d-1)\). Using integrality and (1),
\[
s(G)\le |T|-\lceil e(H)/(d-1)\rceil
=\left\lfloor\frac{|T|}{2}+\frac{b+c}{2(d-1)}\right\rfloor.
\tag{2}
\]
In particular the stronger \(s(G)\le\lfloor dk/2\rfloor\) holds whenever
\[
c\le (d-1)a+(d-2)b.
\tag{3}
\]
Choosing minimum \(S\), all regular bipartite graphs of positive degree satisfy the conjecture (degree one separately gives \(s=1,i=1\) for the connected case). Indeed \(a=c=0\) for a regular graph, and bipartiteness ensures the edge coloring. More generally any regular graph with at least one minimum independent dominating set whose complement has a \((d-1)\)-edge-coloring satisfies it; degree-regularity on \(T\) alone suffices. For arbitrary \(H\), (1) shows that the conjecture holds if the number \(|T|-2\nu(H)\) of exposed vertices in a maximum residual matching is at most \(a+b+(dk\bmod2)\). In cubic graphs \(H\) is a disjoint union of paths/cycles; this exposure count is exactly the number of odd components. Thus odd residual cycles are a concrete obstruction at small degree deficit.

## 2. Small independent-domination number and near-order restriction

We use a simple elementary lemma: a connected even-order graph all of whose maximal matchings are perfect has minimum degree at least half its order. To prove this, fix a perfect matching \(P\), write \(f(x)\) for a vertex's mate, and contract \(P\) to a connected quotient on \(n/2\) pairs. If \(xy\) is an edge between distinct pairs, then \(f(x)f(y)\) must be an edge: otherwise replacing the two pair edges by \(xy\) would give a maximal nonperfect matching (only the two nonadjacent mates remain unmatched). Thus each vertex in either pair has a neighbor in the other. The quotient must be complete: if it were not, a shortest path between nonadjacent pairs supplies three consecutive pairs \(A,B,C\) with no \(A,C\) edge. Using the just-proved complement edge property, choose disjoint edges from \(A\) to \(B\) and \(B\) to \(C\) using both vertices of \(B\); retain \(P\) on the other pairs. The two exposed vertices are in nonadjacent pairs \(A,C\), giving a maximal nonperfect matching, contradiction. Each vertex thus has at least one neighbor in every other pair and its mate, so degree at least \(n/2\).

Let \(k=i(G)\), \(B=\lceil dk/2\rceil\). If \(n\le2B+1\), the conjecture is immediate from \(s\le\lfloor n/2\rfloor\). If \(n=2B+2\), then \(k\ge2\): a dominating vertex implies \(n=d+1\). Thus \(n/2=B+1>d\). If no perfect matching exists, any maximal matching has size at most \(B\); if there is a perfect matching, the lemma shows some maximal matching is nonperfect, again giving \(s\le B\). Therefore every counterexample must satisfy
\[
n\ge 2\lceil dk/2\rceil+3,\qquad n\le(d+1)k.
\]
This excludes \(k\le2\) for all \(d\), and \(k=3\) when \(d\) is odd. It is an order restriction beyond the immediate domination counting bound.

## 3. Forests (known case and direct construction)

The published inequality \(s(T)\le\gamma(T)\le i(T)\) for trees (see [Mathematics 13 (2025), 534](https://www.mdpi.com/2227-7390/13/3/534)) implies the original conjecture for nontrivial trees with \(d\ge2\). A direct independent-domination construction gives \(s\le i\) on forests: assign every outside vertex to a neighboring \(S\)-vertex, contracting the resulting star clusters to a forest. Orient just the edges of \(H\) between clusters so each cluster has at most one incoming edge (root each tree and orient away from root). Each nonempty cluster matches its center to the endpoint of its incoming edge, if present, or any of its assigned vertices otherwise. This matching covers every \(H\) edge and saturates every nonempty cluster center. Extend greedily; all remaining edges have an unmatched singleton center as endpoint, so at most one extra edge per singleton center. Total size at most \(k\). Internal \(H\) edges within a star cluster would create a triangle and are impossible in a forest. More generally the same construction applies to triangle-free graphs when the quotient multigraph of residual edges is a pseudoforest (one cycle allowed in each component), because such a multigraph has an orientation of indegree at most one. This is a sufficient condition and no claim of generality beyond it is made.

## 4. Open obligation

The complete conjecture remains open in this dossier. Concentrate on small \(a+b\), large residual matching deficiency, particularly nonbipartite regular graphs with planted efficient independent dominating sets. The companion [tree gap theorem](sharp-tree-gap-agent7.md) concerns the distinct degree-spread conjecture and must not be conflated with this upper bound. Independent review, full primary text and priority remain pending.

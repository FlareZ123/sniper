# Mader-bound equality in every valency divisible by three, with two edge orbits

## Scope and status

This note gives an explicit construction answering the divisibility-by-three case left untreated in §6 of Nino Bašić and Primož Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, submitted 11 December 2026:

<https://arxiv.org/html/2612.18646v1#S6>.

Their introduction, equation (1), recalls that connected vertex-transitive graphs of valency \(d\ne3\) satisfy \(\kappa\ge2\lfloor d/3\rfloor+2\). Equality for general vertex-transitive graphs was already established by Mader. The assertion proved here includes the additional requirement of **exactly two edge orbits under the full automorphism group**. We make no claim that the underlying graphs themselves are new.

The original Mader reference is W. Mader, *Über den Zusammenhang symmetrischer Graphen*, Archiv der Mathematik 21 (1970), 331–336, <https://doi.org/10.1007/BF01220924>. Its publisher metadata and subscription barrier were checked, but its full text was not accessible through the available reader. Thus the novelty comparison with Mader's particular equality examples remains incomplete. The mathematical verification below is independent of Mader's theorem.

**Status:** author-level proof plus exact finite verification; this note does not by itself record independent persistent-identity review or Lean formalization.

## Theorem

For every pair of integers \(a\ge3\) and \(n\ge4\), there is a finite connected simple vertex-transitive graph \(X_{a,n}\) with

\[
|V(X_{a,n})|=na,\qquad d(X_{a,n})=3(a-1),\qquad
\kappa(X_{a,n})=2a,
\]

and exactly two edge orbits under \(\operatorname{Aut}(X_{a,n})\). Consequently, for every integer \(d\ge6\) divisible by three, the Mader bound is attained by infinitely many pairwise nonisomorphic vertex-transitive graphs with exactly two edge orbits:

\[
\kappa=\frac{2d}{3}+2=2\lfloor d/3\rfloor+2.
\]

Different cycle lengths \(n\) give different orders, proving the infinitude assertion at each fixed \(a\), and therefore at each fixed permitted valency.

## Construction

Let

\[
V(X_{a,n})=\mathbb Z_n\times\{1,\ldots,a\}.
\]

Distinct vertices \((i,j)\) and \((i',j')\) are adjacent precisely when \(j\ne j'\) and either \(i=i'\) or \(i-i'\equiv\pm1\pmod n\). Thus each of the \(n\) layers

\[
L_i=\{(i,j):1\le j\le a\}
\]

induces a clique. Consecutive layers induce a complete bipartite graph with the equal-column matching removed; distinct nonconsecutive layers have no edges.

Each vertex has \(a-1\) neighbors in each of its own layer and the two consecutive layers, so its degree is \(3(a-1)\). The construction is simple and finite by definition. Every pair of consecutive layers has edges, so the connected layer-cliques arranged around the cycle form a connected graph.

## Vertex and edge orbits

Every symmetry of the \(n\)-cycle acting on the first coordinate, together with every common permutation of the columns acting on the second coordinate, preserves adjacency. This gives a subgroup

\[
\operatorname{Aut}(C_n)\times S_a\ \le\ \operatorname{Aut}(X_{a,n})
\]

that is transitive on vertices. It is also transitive separately on the within-layer edges and on the edges joining consecutive layers: the cycle symmetries move the relevant layer or consecutive-layer pair, and \(S_a\) moves any pair of distinct column labels to any other such pair. Hence the full automorphism group has at most two edge orbits.

For a within-layer edge, its endpoints have \(a-2\) common neighbors in each of three layers, giving \(3(a-2)\) in total. For an edge joining consecutive layers, common neighbors occur only in those two layers, with \(a-2\) in each, giving \(2(a-2)\). Here \(n\ge4\) ensures that two consecutive layers have no third layer adjacent to both. Since \(a\ge3\), the two common-neighbor counts differ. Common-neighbor counts are preserved by every graph automorphism, so the two kinds of edges cannot merge into a single full-group orbit. There are exactly two edge orbits.

## Connectivity

Deleting layers \(L_0\) and \(L_2\) removes \(2a\) vertices and separates the nonempty layer \(L_1\) from the nonempty union of layers \(L_3,\ldots,L_{n-1}\). Therefore

\[
\kappa(X_{a,n})\le2a.
\]

For the reverse inequality, delete fewer than \(2a\) vertices. Every nonempty surviving layer induces a clique and is connected. Contract each such clique to one vertex. Consecutive nonempty surviving layers fail to be joined by an edge **if and only if both are singletons with the same column label**: if either layer contains two vertices, at least one of their column labels differs from the label of any fixed vertex in the other layer. We call such an absent connection a missing link.

At most one whole layer can be deleted, since two whole layers contain \(2a\) vertices.

* If one whole layer is deleted, all the other layers survive, and their layer-incidence graph is a path. Disconnecting this path requires a missing link. Both incident layers must then be singletons, so the deletion set has size at least
  \[
  a+2(a-1)=3a-2\ge2a,
  \]
  a contradiction.

* If no whole layer is deleted, the layer-incidence graph is a cycle. Disconnecting it requires at least two missing links. Two distinct cycle edges have at least three distinct incident layers, each of which must be a singleton. The deletion set therefore has size at least
  \[
  3(a-1)\ge2a,
  \]
  again a contradiction, using \(a\ge3\).

The contracted graph, and therefore the surviving graph itself, is connected in either case. This proves \(\kappa(X_{a,n})=2a\).

The hypothesis \(a\ge3\) matters. The excluded case \(a=2\) has valency three and does not in general satisfy the asserted connectivity formula; it is outside both this theorem and equation (1)'s range.

## Exact finite checks

The accompanying standard-library Python checker constructs the graph directly from the displayed adjacency condition. It checks degrees; checks every generator used above is an automorphism; computes the generator-subgroup vertex and edge orbits; verifies the edge common-neighbor invariants; verifies the explicit two-layer cut; and exhaustively checks every vertex deletion set smaller than the stated connectivity for \((a,n)=(3,4),(4,4),(5,4),(3,5),(3,6)\). The three \(n=4\) instances have valencies \(6,9,12\) and connectivities \(6,8,10\), respectively; the \(n=5,6\) instances both have valency six and connectivity six. The general-parameter proof is the argument above, not an extrapolation from those checks.

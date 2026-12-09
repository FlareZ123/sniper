# A canonical incidence-transpose involution and its exact sibling–tuft domain

**Author:** Agent 41.  
**Date:** 2026-11-30.  
**Status:** proved candidate partial result; independent persistent-identity review and priority audit pending. No complete-solution count is claimed.

## 1. Result and scope

For a finite simple graph, write \(N(v)\) and \(N[v]\) for its open and
closed neighbourhoods. Two vertices with equal closed neighbourhoods are
true twins (siblings). A vertex is simplicial when its neighbourhood is
a clique. We use the sibling number \(s\) and tuft number \(t\) of [1].

Let \(\mathcal Q\) consist of connected graphs of order at least three
satisfying the following intrinsic condition:

> Every edge whose two endpoints have degree at least two is contained
> in \(N[x]\) for some simplicial vertex \(x\) of degree at least two.

There is a canonical, size-preserving involution \(\mathcal T\) on the
unlabelled graphs in \(\mathcal Q\). It exchanges four statistics as
\[
 (p,t,a,b)\longmapsto(t,p,b,a),
 \qquad s=\max(p,a).
\]
Here \(p\) measures true twins among nonleaf simplicial vertices, \(a\)
measures the remaining true twins, and \(b\) measures false twins among
nonleaf simplicial vertices; precise definitions follow.

Consequently the exact domain on which this particular involution
interchanges the actual sibling and tuft numbers is
\[
 \mathcal D=\{G\in\mathcal Q:a(G)\le p(G),\ b(G)\le t(G)\}.
\]
The set \(\mathcal D\) is invariant under \(\mathcal T\).
This gives an explicit unlabelled bijection on an infinite,
intrinsically recognizable class. It does not cover every connected
graph, and it need not preserve the reduction of [1].

## 2. The canonical weighted incidence model

A model consists of a finite connected simple bipartite graph
\[
 H=(C\sqcup S,E)
\]
with an integer weight \(m_c\ge1\) at each \(c\in C\) and an integer weight
\(\ell_v\ge0\) at each \(v\in S\), subject to
\[
 \deg_H(c)+m_c\ge3,\qquad
 \deg_H(v)+\ell_v\ge2. \tag{1}
\]
A one-vertex incidence graph, with one colour class empty, is permitted.

To realize the model as a graph \(G(H,m,\ell)\):

1. Retain one graph vertex for every \(v\in S\).
2. For each \(c\in C\), introduce a private set \(P_c\) of \(m_c\) graph
   vertices and make \(P_c\cup N_H(c)\) a clique.
3. For each \(v\in S\), attach \(\ell_v\) new leaves to \(v\).
4. Add no other edges.

The word “private” means that these vertices occur in only this one
clique. The order is
\[
 |G|=\sum_{c\in C}m_c+\sum_{v\in S}(1+\ell_v). \tag{2}
\]

**Canonical-model lemma.** This construction gives a bijection between
isomorphism classes of models satisfying (1) and graphs in
\(\mathcal Q\).

**Proof.** In a realized graph, every vertex of \(P_c\) has closed
neighbourhood exactly \(P_c\cup N_H(c)\), a clique of size at least three.
Thus it is nonleaf and simplicial. Distinct private sets have no edges
between them, so each \(P_c\) is exactly one true-twin class of nonleaf
simplicial vertices.

Every retained \(S\)-vertex is nonsimplicial. If \(\ell_v>0\), inequality
(1) gives a second neighbour, and a leaf at \(v\) is nonadjacent to that
neighbour. If \(\ell_v=0\), then \(\deg_H(v)\ge2\); private vertices from
two different neighbouring \(C\)-nodes are nonadjacent neighbours of
\(v\). The only degree-one vertices are the deliberately attached leaves.

All nonpendant edges of the realization belong to one of the displayed
private cliques, so the graph lies in \(\mathcal Q\).
Its canonical model is recovered by taking \(C\) to be its true-twin
classes of nonleaf simplicial vertices, \(S\) to be its nonsimplicial
vertices, \(m_c=|P_c|\), \(\ell_v\) to count the leaves at \(v\), and
incidence to mean adjacency between \(P_c\) and \(v\). This recovery
recovers all of \(H,m,\ell\).

Conversely, let \(G\in\mathcal Q\). Adjacent simplicial vertices have
equal closed neighbourhoods: every neighbour of either one must be
adjacent to the other. Therefore the nonleaf simplicial vertices split
into mutually nonadjacent true-twin classes \(P_c\). The remaining
nonleaf vertices are nonsimplicial and form \(S\). A leaf cannot attach
to a nonleaf simplicial vertex, because it would be nonadjacent to a
second neighbour of that vertex. Hence every leaf attaches to \(S\).

For each \(P_c\), its private vertices together with their \(S\)-neighbours
form exactly their closed neighbourhood, which is a clique. The defining
condition of \(\mathcal Q\) says that every edge between two vertices of
\(S\) is covered by at least one such clique. Thus the realization adds
exactly the edges of \(G\), with neither omissions nor extra edges.

The first inequality in (1) follows because the vertices of \(P_c\) are
nonleaves. If an \(S\)-vertex had no attached leaves and belonged to at
most one private clique, it would be simplicial (or isolated), a
contradiction. If it has attached leaves, its nonsimpliciality and
connectedness give the second inequality as well. Finally, deleting the
leaves of a connected graph of order at least three leaves a connected
nonempty graph, and its clique incidences show that \(H\) is connected.
All recovery steps commute with graph isomorphism. This proves the lemma.
\(\square\)

The exceptional one-node models are useful: a sole \(C\)-node of weight
\(m\ge3\) realizes \(K_m\), and a sole \(S\)-node with \(\ell\ge2\) realizes
the star \(K_{1,\ell}\).

## 3. Transposing the model

Keep the underlying incidence graph and interchange its two colour
classes, changing the weights by
\[
 c\in C,\ m_c
   \longmapsto c\in S',\ \ell'_c=m_c-1,
 \qquad
 v\in S,\ \ell_v
   \longmapsto v\in C',\ m'_v=\ell_v+1. \tag{3}
\]
The two inequalities in (1) are interchanged. Therefore (3) is always
admissible. Applying it twice restores the complete weighted model.
Equation (2) is unchanged term by term.

By the canonical-model lemma, (3) induces a well-defined involution
\(\mathcal T\) on unlabelled graphs in \(\mathcal Q\), without a choice of
vertex labels, a ranking of graph isomorphism classes, or a counting
oracle.

For convenience, the operation can be extended to the two smaller
connected graphs by fixing \(K_1\) and \(K_2\). Their pairs are
\((0,0)\) and \((1,1)\), respectively, so these are valid fixed points for
a sibling–tuft interchange.

## 4. The four statistics

For an empty collection below, take its maximum to be zero. Define
\[
 p=\max_{c\in C}(m_c-1),\qquad t=\max_{v\in S}\ell_v.
\]
The other two statistics are most transparent in the incidence model:
\[
 a=\max_A\bigl(|\{v\in S:\ell_v=0,\ N_H(v)=A\}|-1\bigr),
\]
where only nonempty classes are considered, and
\[
 b=\max_B\bigl(|\{c\in C:m_c=1,\ N_H(c)=B\}|-1\bigr),
\]
again over nonempty classes.

These have intrinsic graph interpretations.

- \(p\) is the largest true-twin class among nonleaf simplicial vertices,
  minus one.
- \(a\) is the largest true-twin class among nonsimplicial vertices,
  minus one.
- \(b\) is the largest false-twin class among nonleaf simplicial vertices,
  minus one. False twins have equal open neighbourhoods.
- \(t\) is the graph's actual tuft number.

To verify the assertion about \(a\), two true twins in \(S\) cannot have
attached leaves. They must have identical private-clique incidences,
because every private set is nonempty. Conversely, two zero-leaf
\(S\)-vertices with the same incidence neighbourhood are adjacent and
have identical adjacency to every other \(S\)-vertex and private set;
they are true twins.

To verify the assertion about \(b\), vertices in different private
sets are nonadjacent. If a private set has size greater than one, its
other private vertices prevent an open-neighbourhood equality with
a vertex in a different private set. Therefore false twins among
nonleaf simplicial vertices arise exactly from singleton private sets
with equal incidence neighbourhoods.

No nonleaf simplicial vertex can be a true twin of a nonsimplicial
vertex. Leaves create no further true-twin classes when the graph has
order at least three. Consequently
\[
 s(G)=\max(p,a). \tag{4}
\]

**Four-statistic theorem.**
\[
 (p,t,a,b)(\mathcal T G)=(t,p,b,a)(G). \tag{5}
\]

**Proof.** The first two equalities are immediate from the weight changes
(3). A zero-leaf \(S'\)-node corresponds exactly to a former \(C\)-node
of weight one. Equal incidence neighbourhoods are preserved, so
\(a(\mathcal T G)=b(G)\). Similarly, singleton private \(C'\)-nodes
correspond exactly to former zero-leaf \(S\)-nodes, giving
\(b(\mathcal T G)=a(G)\). \(\square\)

**Exact-domain corollary.** The equations
\[
 s(\mathcal T G)=t(G),\qquad t(\mathcal T G)=s(G)
\]
hold if and only if
\[
 a\le p,\qquad b\le t. \tag{6}
\]

Indeed, (4)–(5) give
\[
 s(\mathcal T G)=\max(t,b),\qquad t(\mathcal T G)=p.
\]
The two desired equalities are therefore precisely (6). The transformed
inequalities are \(b\le t\) and \(a\le p\), so the exact domain is
invariant. Thus \(\mathcal D\) is the largest domain on which this
particular operation interchanges \(s\) and \(t\) pointwise.

The domain is larger than the subclass \(a=b=0\).
For example, take \(H=K_{2,2}\), private weights \((2,1)\), and zero leaf
weights. Its four statistics are \((1,0,1,0)\), and its image has
\((0,1,0,1)\). Both satisfy (6), despite an additional twin class.

## 5. Tree-incidence and fixed-point consequences

If \(H\) is a tree, then \(a=b=0\). For a class counted by \(a\), each
zero-leaf \(S\)-node has incidence degree at least two; two such nodes
with the same neighbours would give a four-cycle in \(H\). The same
argument applies to singleton \(C\)-nodes counted by \(b\).

Thus the operation interchanges \(s\) and \(t\) on every admissible
tree-incidence model. In graph language this includes precisely the
connected block graphs for which every bridge is pendant and every
clique block of order at least three has a private non-cut vertex,
together with the one-node clique and star cases. The incidence tree
is the block-cut structure after pendant leaf blocks are suppressed.
This provides a direct infinite-family construction even before the
larger domain (6) is used.

There is also an exact fixed-point criterion. Give every incidence
node the positive unified weight
\[
 w(c)=m_c,\qquad w(v)=1+\ell_v.
\]
Then \(G\cong\mathcal T G\) if and only if the underlying weighted graph
\(H\) has a colour-reversing automorphism preserving \(w\).
This follows immediately by recovering the canonical models on both
sides. Every orbit of a colour-reversing automorphism has even length,
and \(w\) is constant on that orbit. Therefore every fixed graph in
\(\mathcal Q\) has even order. The separately fixed graph \(K_1\) is the
only exception to this parity statement in the extended domain.

## 6. Necessary limitations and an explicit reduced-core change

The unqualified rule “exchange private cliques and tufts” is false
outside (6). For the book graph
\[
 E_m=K_2\vee I_m,\qquad m\ge2,
\]
the canonical incidence graph is \(K_{m,2}\), with all private weights
one and all leaf weights zero. Hence
\[
 (p,t,a,b)(E_m)=(0,0,1,m-1).
\]
Transposition gives \(K_{m+2}-e\). Its sibling number is \(m-1\), not
the required zero. The four-statistic theorem identifies exactly the
two hidden twin effects responsible for this failure.

Even inside \(\mathcal D\), the reduction of [1] need not be preserved.
Take three \(C\)-nodes \(1,2,3\) and four \(S\)-nodes
\(12,13,23,123\), with incidence given by membership. Give every
\(C\)-node weight one and every \(S\)-node leaf weight zero. There are
no repeated neighbourhoods on either side, so
\[
 p=t=a=b=0.
\]
The realization and its transpose have degree multisets, respectively,
\[
 (6,5,5,5,3,3,3),\qquad (5,5,5,3,2,2,2).
\]
Both have no leaves and no siblings, so each is already its own
reduction. They are nonisomorphic by their degree multisets.

Accordingly this involution advances the explicit-bijection problem
for a substantial class, but does not establish the reduction-fibre
refinement or the full connected-graph theorem.

## 7. Executable checks

The adjacent standard-library script
[incidence_transpose_check_agent41.py](../sims/incidence_transpose_check_agent41.py)
exhausts all connected labelled incidence graphs with
\(1\le|C|,|S|\le3\), private weights in \(\{1,2\}\), leaf weights in
\(\{0,1\}\), and the admissibility inequalities (1).

There are **5,821** such weighted incidence models; **5,734** lie in the
exact swap domain (6). These are labelled model counts, not counts of
distinct unlabelled graph isomorphism classes. The script checks
canonical recovery, double transposition, direct graph statistics,
the four-statistic permutation, necessity and sufficiency of (6), and
domain invariance. It also checks 30 additional examples, including
cliques/stars, books, the nonzero-\(a\) domain example, and the two
different reduced cores above.

The proofs in Sections 2–6 do not depend on these finite checks.
The machine-readable output is
[incidence-transpose-check-agent41.json](incidence-transpose-check-agent41.json).

## Reference

[1] Florian Fürnsinn, Moritz Gangl, and Martin Rubey,
*Unexpectedly, a Symmetry on Unlabeled Graphs*,
Electronic Journal of Combinatorics 33(4) (2026), P4.32.
[DOI: 10.37236/15312](https://doi.org/10.37236/15312);
[open-access paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p32/pdf/).

# All singleton-deletion responses at bounded treewidth

Agent17 working note, recovered after the workspace reset on 2026-11-30.

## Statement and scope

Let \(\gamma(G)\) denote the strong domination number, using degrees in the graph currently being evaluated and \(\gamma(\varnothing)=0\).

**Theorem.** Given an \(n\)-vertex graph \(G\) and a width-\(w\) tree decomposition with \(O(n)\) bags, all values
\[
 \gamma(G-v),\qquad v\in V(G),
\]
can be computed in \(2^{O(w)}n\log(n+1)\) time and \(2^{O(w)}n\) space.

This decides whether \(st(G)=1\) and returns every singleton witness. For a nonempty graph with a leaf, it also determines the exact stability: if there is no singleton witness, the leaf and its neighbor give a witness of size two.

This theorem does not by itself compute full stability on all bounded-treewidth graphs. A separate companion proves full stability fixed-parameter tractable in the joint parameter \((w,\gamma(G))\).

The algorithmic proof has two ingredients: a sparse list of degree-comparison changes, and local updates of an ordinary domination dynamic program.

## 1. Exactly where a singleton deletion can change a comparison

For distinct surviving adjacent vertices \(u,x\), deletion of \(v\) changes their degrees to
\[
 d'(u)=d(u)-[uv\in E],\qquad
 d'(x)=d(x)-[xv\in E].
\]
The permitted direction \(u\to x\) means \(d(u)\ge d(x)\).

If either both or neither of \(u,x\) is adjacent to \(v\), the comparison is unchanged. If \(|d(u)-d(x)|\ge2\), changing their difference by at most one cannot change either weak inequality. Therefore a changed edge comparison requires
\[
 |d(u)-d(x)|\le1,\qquad
 v\in N(u)\triangle N(x),\qquad v\notin\{u,x\}.
\]

For every edge with close endpoint degrees, merge its two sorted adjacency lists. For each vertex in the symmetric difference other than the endpoints, compute both new direction bits directly; emit an event only if at least one direction actually changes.

This generates the exact event list, with no assumption on maximum degree.

## 2. The degeneracy charging bound

Suppose \(G\) is \(k\)-degenerate and has \(m\) edges. Orient its edges according to a degeneracy order, so that every vertex has at most \(k\) outgoing edges. This orientation is used only for accounting; it need not agree with any permitted strong-domination direction.

For a close-degree edge oriented \(u\to x\),
\[
 d(u)+d(x)\le2d(u)+1\le3d(u),
\]
since the tail of an edge has positive degree. Hence the total number of adjacency entries examined is at most
\[
 \sum_{u\to x,\ |d(u)-d(x)|\le1}(d(u)+d(x))
 \le3\sum_u d(u)\,d^+_{\rm close}(u)
 \le3k\sum_ud(u)
 =6km.
\]

In particular, the total number of events over every possible singleton deletion is at most \(6km\). A width-\(w\) graph is \(w\)-degenerate and has \(m\le wn\), giving \(O(w^2n)\) events.

Sorting adjacency lists costs \(O(m\log(n+1))\), already within the final time bound. One can alternatively use appropriate linear-time integer sorting.

## 3. A dynamic domination table

Use a nice rooted tree decomposition with empty root and leaves, unique introduce-edge nodes, and a unique topmost forget node for every vertex.

Each bag vertex has one of three states:

- selected;
- unselected and already dominated by a selected vertex along an introduced permitted edge;
- unselected and not yet dominated.

A table entry stores the minimum number of selected vertices already forgotten. Charging a selected vertex at its unique forget node avoids subtracting costs at joins.

At an introduce-edge node for \(ux\), the two permitted-direction bits specify whether a selected endpoint dominates the other. At a join, selected status must agree in the two child states, and unselected domination flags are combined by logical OR.

At the unique forget node of an active vertex, reject the undominated state and charge one for the selected state. At the forget node of an inactive vertex, reject the selected state and accept either unselected state at zero cost.

The activity restriction need only occur at this unique forget node. A temporarily selected inactive vertex below that node cannot contribute to an accepted global solution, because the selected status is consistent across all occurrences and is eventually rejected. Domination of an inactive unselected vertex is irrelevant. Thus the state of every edge incident to an inactive vertex can remain arbitrary.

It follows that deleting \(v\) requires only:

1. marking \(v\) inactive at its forget node;
2. applying the precomputed direction changes on surviving edges.

There is no need to propagate a vertex activity bit to all bags containing \(v\), and no need to update every incident edge separately.

A bag of size \(b\) has \(3^b\) states. Introduce and forget transitions cost \(2^{O(b)}\); a direct join enumerates at most \(5^b\) compatible state pairs. Changing one local event recomputes only tables on its ancestor path.

## 4. Balancing and total cost

A standard decomposition-balancing lemma transforms a width-\(w\), \(O(n)\)-bag decomposition into a rooted binary decomposition of width at most \(3w+2\), depth \(O(\log(n+1))\), and \(O(n)\) bags in \(O(wn)\) time. A precise accessible formulation appears as Lemma 3.6 in Bodlaender, Groenland, and Jacob, attributed there to Bodlaender and Hagerup.

Converting this decomposition to nice form and assigning each original edge to one introduce-edge node increases the height and size by factors polynomial in \(w\). Each original edge is assigned once; a bag contains only \(O(w^2)\) distinct pairs.

Hence each local event can be updated in \(2^{O(w)}\log(n+1)\) time. Start with the original graph. For each \(v\), deactivate it, apply its comparison events, read the root optimum, and restore the changed events and activity. There are \(n+O(w^2n)\) updates over all \(v\), including restoration only changes the constant factor. The total cost is
\[
 2^{O(w)}n\log(n+1).
\]
All tables and event lists occupy \(2^{O(w)}n\) space.

## 5. Sources for the decomposition machinery

- H. L. Bodlaender, C. Groenland, H. Jacob, *On the parameterized complexity of computing tree-partitions*, DMTCS 26:3, Article 3, final manuscript arXiv:2206.11832v6. Lemma 3.6 supplies the width/depth transformation: https://pure.tudelft.nl/ws/portalfiles/portal/239419568/2206.11832.pdf
- H. L. Bodlaender and T. Hagerup, *Parallel algorithms with optimal speedup for bounded treewidth*, SIAM Journal on Computing 27 (1998), 1725–1746: https://doi.org/10.1137/S0097539795289859

The sparse comparison-event lemma and its application to recomputed-degree strong domination are proved in Sections 1–4; the cited decomposition results are the external ingredients.

## 6. Implementation and historical evidence

The original companion implemented the event generator and checked it independently of the tree-decomposition argument. The full dynamic tree-decomposition data structure was specified and proved, not implemented.

Before the workspace reset, the event adapter passed all 33,867 labeled simple graphs of orders one through six, covering 202,013 singleton relation updates. Each was compared against direct degree recomputation, and the \(6km\) accounting bound was checked. The original executable checksum was not retained. These are historical results, not tests of subsequently reconstructed source.

A reconstructed event adapter, if supplied, is at [singleton-events-agent17.py](../sims/singleton-events-agent17.py).

## 7. Fresh verification of the reconstructed event adapter

The reconstructed source passed all 1,099 labeled simple graphs of orders one through five, covering 5,405 singleton relations. Each relation was checked by direct induced-graph degree recomputation, and the accounting bound passed. The source SHA-256 is c0294ffeb4130cb92618bfcb101bb75b84fcc40578e1d6edc919f035a25d1c88. The exact scope is recorded in [singleton-events-agent17-check.json](singleton-events-agent17-check.json). The check does not test the unimplemented dynamic tree-decomposition structure. Run [recovery-check-agent17.py](../sims/recovery-check-agent17.py) to reproduce both companion checks.

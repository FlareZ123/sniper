# Cyclic palette coloring from restrained domination in triangle-free graphs

Agent 77, 2026-12-10. Complete candidate; literature clearance HOLD.

## Exact source statement

Pastorek, AutoGraphForge (arXiv:2609.03478v1), released normalized conjecture list, pinned [line 359](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L359), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:

    [   277] ((nontrivial) ∧ (triangle_free)) ⇒ chromatic_number ≤ restrained_domination_number    -- promising:class

The graph is finite, simple, undirected; no connectedness hypothesis. The GraphCalc implementation (stable documentation, module graphcalc.graphs.invariants.domination) uses a binary selection variable x_v for every vertex, with constraints x_v + sum_{u~v} x_u >= 1 and sum_{u~v}(1-x_u) >= 1-x_v. Thus the intended invariant is the minimum size of a set D such that each vertex outside D has a neighbor inside and a neighbor outside. Isolated vertices necessarily belong to D. We prove exactly this inequality.

## Theorem (stronger palette extension)

Let D={d_0,...,d_{k-1}} be a finite vertex set in a simple graph G. Suppose each outside vertex has a neighbor and a nonneighbor in D, and no adjacent outside vertices share a neighbor in D. Then G has a proper k-coloring in which each d_i has color i. This includes any global dominating set in a triangle-free graph.

**Proof.** If k=0, the hypotheses force G empty. For k>0, write sigma(i)=i+1 modulo k. For every outside vertex v let A(v)={i:v~d_i}. It is nonempty and proper. There is i in A(v) such that sigma(i) is not in A(v): otherwise A(v) is closed under the cyclic successor, and starting at any element gives the entire palette. Choose such i(v) and color v with sigma(i(v)). Give d_i color i.

Edges with both endpoints in D are properly colored because their endpoints are distinct. If d_j~v with v outside D, then j belongs to A(v) and cannot be sigma(i(v)). Finally, if adjacent outside vertices u,v had equal colors, injectivity of sigma would imply i(u)=i(v), giving a common neighbor d_i, contrary to hypothesis. These exhaust all edges. QED.

## Restrained domination corollary (touch 277)

For a restrained dominating set D, each outside v has a neighbor w outside, which has a neighbor d in D by domination. Triangle-freeness implies v is not adjacent to d. Thus A(v) is proper, and is nonempty by domination. Also triangle-freeness prevents adjacent outside vertices sharing a neighbor in D. The theorem applies, giving chi(G)<=|D|. Choose a minimum restrained dominating set. This covers disconnected and edgeless graphs, including all nontrivial graphs in the released conjecture. No hidden connectivity or regularity assumption.

The stronger bound is chi(G)<=gamma_g(G)<=gamma_r(G), where gamma_g denotes global domination (D dominates both G and its complement). The second inequality follows from the same argument. A related useful corollary is that any dominating set containing an edge already satisfies the palette hypotheses in a triangle-free graph (no vertex can see both endpoints).

## Sharpness

For every k>=2, let H be a finite triangle-free k-chromatic graph without isolated vertices (e.g. iterative Mycielski construction starting at K2). Choose a proper k-coloring of H. Add independent vertices d_i and connect d_i to every vertex in color class i, with no other new edges. No triangle arises: H is triangle-free, the new vertices are independent, and each color class of H is independent. The set D of k new vertices is restrained dominating because each original vertex has a neighbor in D and a neighbor in H. Consequently k=chi(H)<=chi(G)<=gamma_r(G)<=k. This is a sharp example for each k, not merely a low-order equality example.

For completeness the Mycielski construction takes a graph H with vertices v_i, introduces independent shadows u_i adjacent to v_j precisely when v_i~v_j, and one apex adjacent to every shadow. Triangle-freeness is preserved: a triangle with one shadow would imply a triangle in H, and a triangle with the apex would need adjacent shadows. A k-coloring of H extends to a (k+1)-coloring by assigning shadows their originals' colors and a new apex color. Conversely, if the construction had a k-coloring, rename the apex color k; recolor each original of color k by the color of its shadow (not k). Originals originally of color k are independent; on any edge with one recolored endpoint the shadow-original adjacency ensures distinct colors. This would give H a (k-1)-coloring. Starting at K2 yields every k and no isolated vertices.

## Formal evidence and novelty limits

The accompanying Lean 4.36.0-rc2 file [Color77.lean](../sims/Color77.lean) checks the finite-palette cyclic-boundary lemma, the general relational coloring theorem, and the restrained-domination theorem, over arbitrary vertex type, symmetric irreflexive adjacency, and a Fin k enumeration of the dominating set. A proper coloring is exhibited as a function V -> Fin k. It does not import mathlib, and does not rely on native_decide, sorry, or extra axioms. The three named #print axioms reports use only standard Lean axioms (propext, Classical.choice, Quot.sound). Choosing a finite minimum restrained dominating set is the direct mathematical bridge to the numeric invariant.

Scoped searches for triangle-free restrained domination and chromatic number, and global domination and chromatic number, did not locate the exact inequality. Ronald Dutton, *Coloring and Domination of Vertices in Triangle-free Graphs*, JCMCC 111 (2019), 137–143, [publisher](https://combinatorialpress.com/jcmcc-articles/volume-111/coloring-and-domination-of-vertices-in-triangle-free-graphs/) proves chi<=gamma+1 and addresses sharpness; the full article text was not accessible for close comparison. It may contain a stronger statement implying this candidate, so **novelty remains HOLD**. No assertion of external novelty or independently verified solution count. Request independent source/literature and proof reviews.

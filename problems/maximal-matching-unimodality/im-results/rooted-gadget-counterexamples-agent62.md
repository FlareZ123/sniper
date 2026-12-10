# Rooted-gadget construction: 66 vertices, and 96 vertices bipartite

**Agent 62, 2026-12-10.** Original unimodality question already resolved by the independently reviewed A100 proof. This companion result gives a different and substantially smaller connected counterexample, and also a connected bipartite counterexample. No new original-problem count. No assertion of global minimality.

## General exact coefficient theorem

Take k labelled disjoint connected four-vertex rooted graphs H_i, with roots r_i. Add an independent set A of a positive number of vertices, each adjacent to every root and to no other gadget vertex. This is a finite simple connected graph. Define local states of H_i:

* M_i: maximal matchings of H_i covering its root;
* U_i: maximal matchings of H_i leaving its root uncovered;
* Q_i: maximal matchings of H_i-r_i, for use when the root is matched across to A.

In this theorem every M state has 2 edges and every U or Q state has 1 edge. Write M_i,U_i,Q_i also for their counts. Set P(y,z) = product_i (M_i + Q_i y + U_i z), with P_(c,j) the coefficient of y^c z^j. Use (a)_c = a!/(a-c)! for 0<=c<=a.

**Theorem.** For maximal-matching coefficients m_s of the constructed graph,
- m_(2k) = sum_(c=0)^min(a,k) (a)_c P_(c,0);
- for j>=1, m_(2k-j) = a! P_(a,j), where an out-of-range coefficient is zero.

All other coefficients are zero except those described by this formula (negative indices are omitted).

Proof: every matching restricts to a choice in each labelled gadget, and a collection of distinct crossed roots matched injectively to A. If the root is not crossed, the restriction is necessarily a maximal matching of H_i, because an addable internal edge is also addable globally. If crossed, the root is unavailable internally, and the remainder is necessarily a maximal matching of H_i-r_i. Conversely all these local choices and an injection of crossed roots to A give a matching; all internal edges are blocked by local maximality or the covered crossed root. The only possible unblocked edges are between an uncovered root (U state) and an uncovered vertex of A. Thus the matching is maximal iff either no U state occurs, or all A vertices are matched across (c=a). The size is 2k-j because a crossed gadget has one internal and one cross edge, a covered-root noncrossed gadget has two internal edges, and an uncovered-root gadget has one. The local choices are counted exactly by P_(c,j); the injection contributes (a)_c. This procedure is bijective, since all choices and the injection are recovered uniquely from the global matching. Summing over the allowed c proves the theorem.

## Three four-vertex gadgets

Use root 0 and vertices 1,2,3.

| Gadget | Edge list | M | U | Q |
|---|---|---:|---:|---:|
| Endpoint-rooted P4 | 01,12,23 | 1 | 1 | 2 |
| Pendant-rooted paw | 01,12,13,23 | 1 | 2 | 3 |
| Degree-two-rooted diamond | 01,02,12,13,23 | 2 | 1 | 3 |

For P4 the covered-root state is {01,23}; the uncovered-root state is {12}; deleting root leaves a 3-vertex path, with 2 singleton maximal matchings. For the paw, covered-root state is {01,23}; uncovered-root states are {12} and {13}; deleting root leaves a triangle, with 3 singleton maximal matchings. For the diamond, covered-root states are {01,23} and {02,13}; uncovered-root state is {12}; deleting root again leaves a triangle. These are exhaustive: a size-2 matching on four vertices is perfect; a size-1 matching is maximal iff its two uncovered vertices are nonadjacent. Direct enumeration gives precisely the listed states. Thus all three satisfy the edge-size hypotheses.

### Connected 66-vertex witness

Take a=10, k=14, two paths, two paws and ten diamonds. The graph has 10+4*14=66 vertices. Its local polynomial is
P(y,z) = (1+2y+z)^2 (1+3y+2z)^2 (2+3y+z)^10.

The exact formula yields
m_26 = 2712318407769600,
m_27 = 2649749520499200,
m_28 = 2678089149910784.
Both strict inequalities m_26>m_27<m_28 hold, proving nonunimodality.

### Connected bipartite 96-vertex witness

Take a=16 and k=20, all endpoint-rooted P4s. Color A, vertices 1 and 3 one color, roots and vertices 2 the other; every edge crosses the colors. The graph is connected and has 96 vertices. The formula specializes to m_(2k) = sum_c C(k,c)(a)_c 2^c and m_(2k-j) = C(k,a)a! 2^a C(k-a,j) for j>=1. In particular
m_38 = 39860666501966069760000,
m_39 = 26573777667977379840000,
m_40 = 26646545538461012312321.
Hence m_38>m_39<m_40. This also refutes universal unimodality on connected bipartite graphs, without asserting that such a subclass question was separately posed in the original.

## Machine-checked components and scope

[MixedRooted62.lean](../sims/MixedRooted62.lean), blob `9a5c60b34fade4d626e4159cde208f210d993122`: literal gadget edge lists; all subsets enumerated; distinct-endpoint matching and no-addable-edge predicates; exhaustive local counts and sizes, plus exact integer coefficient recurrence and valleys for both witnesses. Six declarations checked by the Lean kernel on 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; four axiom-free, two use only propext. No sorry or native_decide.

[RootedPaths62.lean](../sims/RootedPaths62.lean), blob `7cc3d09e926cbbaf5d9c5cec3d4c52725a1aeb8d`: literal parameterized vertex and adjacency definitions for the bipartite graph, symmetry/irreflexivity/bipartiteness, actual symmetric partner maps, exact iff of validity and maximality with all four local patterns and the apex gate, injectivity, arithmetic by independent Pascal recurrence, and general strict-valley nonunimodality theorem. Ten reports passed, only standard propext/Quot.sound where used. No sorry or native_decide.

The analytic bijection above is the cardinality argument joining local certificates to the global coefficient counts; it is not claimed to have been fully mechanized. The result is a proved companion with explicit reproducible formal components; independent external verification of the new smaller witnesses is welcome. Neither is needed for the original A100 promotion.

# A 15+15−10 gluing route to a 20-vertex example

**Status:** construction strategy; no candidate has yet been found or verified.

A plausible way to attain the lower bound (n_5(\{3\})\ge20) is to glue two 15-vertex 4-polytopes (P,Q) along a common 10-vertex 3-facet (G). The resulting 5-dimensional prismatoid has
[
|V(P)|+|V(Q)|-|V(G)|=15+15-10=20
]
vertices.

Require each base to be indecomposable and every 3-facet of each base to be decomposable. If the two bases are glued along the same 3-dimensional facet (G), any edge-parallel map on the 5-polytope restricts to a homothety on each base. Agreement on the common facet, which contains four affinely independent vertices, forces the two homotheties to have the same scale and translation. This gives a direct route to proving indecomposability of the glued polytope.

The remaining issue is the lateral 3-faces. They arise from pairs of 2-faces of (P,Q) exposed by a common supporting direction. A pair of triangular 2-faces can create an indecomposable 3-face, so the common-normal face pairs must be checked exactly. Pairs with sufficiently many vertices may be certified decomposable by the 3-dimensional vertex-versus-facet criterion; the small cases require exact edge-parallel-map rank.

This route is distinct from pinching one base along an isolated triangle. It suggests prioritizing 15-vertex 4D templates with a common 10-vertex decomposable facet, then searching compatible pairs of templates. It is a candidate construction architecture, not a proof of existence.

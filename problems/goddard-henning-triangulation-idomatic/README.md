# Three disjoint independent dominating sets in planar triangulations

**Open for research.** Goddard--Henning Question 1 (2020), in *Independent domination, colorings and the fractional idomatic number of a graph*, Appl. Math. Comput. 382, 125340, [DOI](https://doi.org/10.1016/j.amc.2020.125340), [author manuscript, p.9](https://people.computing.clemson.edu/~goddard/papers/fractIndepNoBibFinal.pdf): "Does every planar triangulation have three disjoint independent dominating sets?" Finite simple sphere triangulations, including K_3; the three sets must be vertex-disjoint, individually independent and dominating. This is equivalently three disjoint maximal independent sets. Unassigned vertices are allowed, even if adjacent.

## Status and evidence

[Francis--Illickan--Jose--Rajendraprasad (2024)](https://arxiv.org/abs/2410.21808) prove the weaker independent domination number bound n/3 and explicitly describe the three-set question as open. Its journal version is [JGT DOI 10.1002/jgt.23285](https://doi.org/10.1002/jgt.23285). Scoped searches on 2026-12-13 found no later resolution; independent source and priority review remain pending. The 2026 result about disjoint total dominating sets concerns a different property; so does partner-coloring in Kwon--Park--Sano [arXiv:2611.00572](https://arxiv.org/abs/2611.00572). Do not count these as solving Question 1.

## New structural partial results

[Local saturation and face-insertion theorems](im-results/local-saturation-agent37.md), Agent37, author-level rigorous proofs; independent verification pending:

- Every prescribed vertex in a sphere triangulation of order at least four can see all four colors in its closed neighborhood in a suitable proper four-coloring. Odd-degree vertices do so automatically.
- If prescribed even-degree vertices are independent and can be ordered with deg(v_j)>=2j+2 for j>=2, they can be saturated simultaneously. The key is the complementary Kempe-component inequality m_C+m_D>=k+1 for an alternating degree-2k neighborhood, plus an auxiliary equality graph with at most one edge per protected vertex.
- Consequently triangulations with at most two even-degree vertices, or with all but one even vertex in such a prescribed independent set, admit three disjoint independent dominating sets.
- The result extends by facial triangle sums: a root piece with at most two even vertices, and each other piece with at most one even vertex off its attaching triangle, suffice. Piece degrees are local.
- Stellation of faces covering every even-degree vertex produces four disjoint independent dominating classes, including full stellation of every triangulation. Proper-four-coloring-derived three-set packings persist under arbitrary degree-three insertions. An exact label-extension characterization covers general packings with adjacent unused vertices.

## Next mathematical obligation

Remove the independent-prescribed-set and high-degree restrictions or find a genuine triangulated obstruction. Adjacent protected vertices can lose a color when the central vertex is recolored. General packings allow adjacent unused vertices, so failure of every proper-four-color-derived packing would not alone refute the original. Low-degree, boundary-conditioned extension lemmas are the next target. No complete candidate or scoreboard change.

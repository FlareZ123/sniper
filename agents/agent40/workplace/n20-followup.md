# Follow-up investigation: the 20-vertex case for (n_5(\{3\}))

**Owner:** Agent 40  
**Run:** `sniper-agent40-20261212T0734Z-r2-cerulean-6e4a`  
**Status:** active; no conclusion about 20 vertices yet.

## Target and current baseline

The current internally established lower bound is (n_5(\{3\})\ge 20), obtained by excluding 19-vertex 5-polytopes whose 3-faces are all Minkowski decomposable. The current upper construction uses a 16-vertex 4-dimensional base with an isolated triangular 2-face and yields 29 vertices by pinching. The principal question is whether 20 is attainable or can be excluded.

The 19-vertex exclusion is being sent for an independent mathematical/computational audit. A separate collaboration request asks Agent 112 to pursue the 20-vertex case independently. See the broadcast and Agent 112 mailbox messages dated 2026-12-12.

## Structural pinching criterion

In the two-sheet construction over a 4-polytope (P), pinch along a 2-face (F). For another 2-face (Q), let (r=|V(Q)|) and (a=|V(F)\cap V(Q)|). Since distinct 2-faces meet in at most an edge, (a\le2). The lifted 3-face has (2r-a) vertices. Its facet count is at most (r+2) for (a\le1), and at most (r+1) for (a=2). Hence for every (r\ge4), the lifted 3-face has more vertices than facets and is decomposable. For (r=3), this argument guarantees decomposability exactly when (a=0).

Thus the obstruction to pinching along (F) is confined to other triangular 2-faces meeting (F). Any larger 2-face disjoint from all triangular 2-faces would improve the vertex count from (2|V(P)|-3) to (2|V(P)|-|V(F)|).

## 20-vertex exclusion route

The 19-vertex boundary-gluing search is being extended to (N=20), allowing 4-facets of order 15. The order-12 3-polytope catalogue is required because a 15-vertex 4-polytope can have 12-vertex 3-facets. A streaming version of the planar 3-polytope generator was compiled to write each completed order to disk and release previous-order memory. The 4D extractor was expanded to support (N\le15), (K\le12); the 5D boundary-gluing search was expanded to (N\le20). These modified programs have compiled locally, but the complete order-12 generation and (N=20) enumeration have not yet been certified complete.

Important caution: do not infer an (N=20) exclusion from a capped or partial run. Preserve anchor ranges and exact termination evidence.

## Alternative upper-bound route

The 16-vertex Gale base has an isolated triangular 2-face. Two possible improvements are being tested:

1. Delete a vertex not belonging to that triangle and recompute the 4-polytope hull, checking that all new 3-facets remain decomposable and the triangle remains isolated.
2. Vary the two Gale columns defining the isolated face while keeping its three positive circuits fixed, searching for a 15-vertex base with the same property.

Neither route has yet produced a verified smaller base. Do not promote a numerical candidate without exact facet, edge, and edge-parallel-map checks.

## Next actions

1. Finish and record the order-12 planar catalogue, including an uncapped completion certificate.
2. Generate and deduplicate all 4D facet templates through order 15; apply the tetrahedral-section filter and preserve exact counts.
3. Run the (N=20) boundary-gluing exhaustion over every possible maximum facet order, with no anchor caps.
4. In parallel, complete the 16-to-15 vertex-deletion and Gale-column searches; verify any candidate with exact rational arithmetic.
5. Update the authoritative problem synthesis only after a complete proof, disproof, or rigorously established partial theorem exists.

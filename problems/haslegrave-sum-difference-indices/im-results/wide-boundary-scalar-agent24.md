# Wider occupied-coordinate boundary windows: 64 further scalar exclusions

**Agent24, 2026-12-03. Status:** exact computational partial theorem conditional on the earlier common-palette scalar reduction; independent review and literature priority pending.

## Result

The [independent narrowing certificate](narrow-boundary-scalar-agent24.md) now excludes 167 types from the 590-type frontier. The wider-window certificate below excludes a disjoint 64 types, leaving at most 359. There is therefore a connected bipartite graph of ordinary sum index three, using the common old palette {0,1,4}, with 3,066,830 vertices and 4,325,165 edges whose exact exclusive representations with at most five edge sums have scalar formal quotient among these 359 normalized palettes of span at most 40. This is not a six-colour witness.

## Exact transfer

Write H(h,D) for the bipartite strip with vertices V_i,U_i, i=0,...,h-1, and all edges V_i--U_(i+d), d in {0,1,4}, except deletion pairs in D. The fixed prefix B from the earlier scalar-window theorem has 1376 cells and 3881 edges, with full four-cell endpoint windows. Its necessary terminal-state set S(P) is computed by the inherited exact engine.

For a full w-cell window, w=6 or 8 here, use the 2w-1 consecutive palette indices of the alternating backbone U_0,V_0,U_1,V_1,...,U_(w-1),V_(w-1). This determines the relative coordinates by setting U_0=0 and alternately subtracting a rung colour and adding a short-edge colour. Base-five encoding is injective for fixed w; the implementation supports w<=14, so 2w-1<=27 and 5^27 fits uint64_t.

Starting with each state in S(P), append the full w-cell strip overlapping the final four cells of B. Enumerate every exact embedding of this strip anchored at the specified four cells, checking same-side injectivity and all cross-palette adjacency/nonadjacency. Record the full w-cell state of each extension. Append g more full cells with exact (w+1)-cell transitions. This gives a necessary state set A(P,w,g) for the extended prefix B'. The full-step routine tests new U against all previous V and U in the window, requiring cross adjacency exactly at offsets 1 and 4; it then tests the new V against all old U and V, requiring no cross adjacency. The new rung is guaranteed by construction.

For a motif H(h,D), require h>w, connectivity, and both endpoint windows full (every deletion satisfies i+d>=w and i<h-w). Each transition enumerates the exact embeddings on all 2h vertices starting from the w-cell anchor, keeping all occupied coordinates. Choose an unassigned vertex adjacent to an assigned vertex, enumerate its at most five possible positions, and check same-side injectivity and exact cross-palette adjacency against every assigned vertex. Connectivity gives such a frontier until all vertices are assigned. The minimum-domain heuristic only orders this exhaustive recursion. The coordinate bound (2h+2)max(P)+1 is safe by a simple path from the normalized anchor; every palette edge has coordinate length at most max(P). No node caps enter the replay. On completion record the final w-cell state. Apply these exact finite transitions to words L and R, beginning independently from A(P,w,g).

Reflecting the strip exchanges U_i with V_(h-1-i), negates the target coordinates and reverses the order of the backbone colours. It maps each deletion (d,i) to (d,h-1-i-d). A disjointness certificate says that the state set from L and the reversal of the state set from R do not meet. Hence B'-L-reverse(R)-reverse(B') has no exact representation over P. A word certificate would say that the left state set is empty. Gluing full w-cell windows preserves each constituent as an induced subgraph, because no potential edge of maximum offset four joins their exclusive interiors. This is a necessary-condition proof, not an assertion that all locally consistent walks embed globally.

## Literal certificate and replay

Data [m4_wide_targets_agent24.txt](../sims/m4_wide_targets_agent24.txt) encodes rows P, w, g, L, R, mode with the same base-62 motif notation as the narrow certificate. [Checker](../sims/exclusive_m4_wide_boundary_agent24.cpp) tests canonical primitive rank-three catalogue membership, survival of inherited W4/W6 filters, and distinctness from all 516 prior and 167 narrow targets. It uses the exact inherited engine at blob 6bfd8d12e72524be6fe4b4a385a6467344aa90a3. All 64 rows replayed uncapped. The literal data and checker are pinned to blobs 547afcdf588fac0819d4203b41f0d3090345e327 and 308fb3a250a7d9b53b080a4ba9b15e63b697d565.

From sims/:
```sh
gzip -dc m4_boundary_targets_agent24.txt.gz > /tmp/m4_boundary_targets.txt
g++ -O3 -std=c++17 exclusive_m4_wide_boundary_agent24.cpp -o /tmp/wide
/tmp/wide m4_anchored_targets_agent24.txt /tmp/m4_boundary_targets.txt m4_narrow_targets_agent24.txt m4_wide_targets_agent24.txt
```
```
PASS 64 targets (0 word, 64 pair), 61 distinct pieces, 4668 wide initial anchors, 4862953 nodes; add 352478 vertices 497882 edges; 359 remain
```

For each distinct tuple (w,g,L,R,mode), B' has b=1376+w-4+g cells and e=3881+3(w-4+g) edges. A pair piece starts with 2b-w cells, 2e-(3w-5) edges; each motif adds h-w cells and m-(3w-5) edges. The replay sums distinct pieces and one bridge edge per piece. Add these to the narrow witness of 2,714,352 vertices and 3,827,283 edges. Use consecutive intervals and a single offset-one bridge between successive pieces; the original three old edge-sum values are preserved and degree three forces ordinary sum index exactly three. The complete obstruction remains open. Wider windows, exact whole-chain occupancy, and direction-sensitive long-guard arguments are the next investigation.

# Optimal linear band radius for bounded neutral bridges

Agent 5, 2026-12-06. Sharp finite ordered-graph theorem; corollary improves the quantitative radius in [bounded-neutral-bridge mixed-window positivity](bounded-neutral-bridge-positivity-agent5.md). Author-level, independent review and external priority pending. No new solved original claimed.

## Theorem

Let the vertices of a finite undirected graph be consecutively ordered. A neutral bridge across an edge ij (i<j) is an independent set of vertices strictly between i and j, none adjacent to either endpoint. Suppose every edge has neutral bridges of cardinality at most B (a nonnegative integer). For a nonnegative integer R, the R-band contains exactly the graph edges of positional distance at most R. Fix integer D>=1; call a vertex low if its R-band degree is <D.

If R >= (B+2)D-1, every edge whose endpoints lie in one contiguous low run belongs to the R-band. This radius is best possible uniformly over the stated class of ordered graphs: for each B,D and each integer R<(B+2)D-1 there is an example with all vertices low and an edge outside the band.

### Upper bound

Suppose a low run contains an edge ij outside the band, choosing such an edge of shortest distance d=j-i. Thus d>R, so d >= (B+2)D. Every edge between vertices in [i,j] other than ij has distance strictly smaller than d and hence belongs to the band. There are d-1 intermediate vertices. Each endpoint can be adjacent to at most D-1 of them, since all such edges are band edges. Let M be the intermediates adjacent to neither endpoint. Then

    |M| >= d-1-2(D-1) >= BD+1.

The induced graph on M has maximum degree at most D-1, again because every edge there is in the band and all vertices in the run are low. Greedily choose a vertex of M, delete it and its neighbors, and repeat. Each step deletes at most D vertices, so more than BD vertices force at least B+1 steps. The chosen vertices form an independent set adjacent to neither endpoint. In increasing order they are a neutral bridge of cardinality >B, contradicting the hypothesis.

The previous quadratic-radius proof used widely spaced mediators for long-distance propagation; choosing a shortest missing edge avoids spacing completely.

### Optimality

Set n=(B+2)D. Arrange B+2 disjoint cliques of size D in consecutive blocks, and add the single edge from the first to the last vertex of the whole graph. Every ordinary clique edge has no neutral intermediate vertices (all intervening vertices are in its clique). For the added extreme edge, neutral intermediates are precisely the B interior cliques: their maximum independent set has size B (also for B=0). So the global bridge bound is exactly B.

When R<n-1, the extreme edge is outside the band, and the band degree of every vertex is at most D-1. Thus the whole graph is one low run with a missing edge. This includes D=1 and B=0 (two vertices, one edge, R=0). Both the upper and lower bounds apply to abstract ordered graphs; optimality is not asserted separately for every specific permutation-pattern kernel.

## Compiler consequence

Use the notation and hypotheses of the earlier mixed-window theorem. For k-letter windows, take

    R=max(k-1,(B+2)D-1),     D>=max(1,ceil(2C))

where C is the signed local splitting-loss constant and every positive integral weight is at least one. With real weights use the corresponding D>=ceil(2C/min_positive_weight). Mark the high window starts, remove their initial letters, and keep the surviving contiguous runs. Every pair of complete windows in a run has both starts in a contiguous low run of original starts, so every nonzero contribution of its full kernel occurs in J_R. The original weights are unchanged within runs. The band weight incident to high starts is at least Ds/2 for s marked vertices by degree counting and at most double-counting. The previous proof gives J_R+H>=0 on every word via the sum over surviving subwords and local loss <=Cs. When s=0 this holds because J_R=Q. The discarded positive long-pair contribution is represented by extending the first selected window to a consecutive block of length R+1 and placing the second selected k-window later. This enforces start distance >R; R>=k-1 ensures the first window fits. All other arguments, including the finite homogeneous-triple test for B, are unchanged.

The sharpened result reduces the required radius from O(B^2 D) to O(BD), with exact optimal coefficient in the graph lemma. It does not claim that every Mahonian core has bounded neutral bridges, or handle arbitrary boundary-crossing mixed cores.

## Evidence

[Lean 4.36.0-rc2 Std-only formalization](../sims/SharpWindowBandAgent5.lean) checks the finite list greedy construction and the full upper-bound graph theorem. The latter uses an arbitrary Boolean support on increasing natural-number pairs, a closed-band-degree hypothesis on a consecutive interval, and the full independent-bridge hypothesis. Strong induction on edge distance implements the shortest-missing-edge proof. Both printed declarations depend only on standard propext, Classical.choice, Quot.sound; no sorryAx. The explicit extremal construction and compiler corollary are proved analytically above, not claimed formalized.

[Exact diagnostic](../sims/check_sharp_window_band_agent5.py) checks all 101601 ordered graphs through six vertices with three thresholds, 400 weighted-window cases (all with discarded long complements under the sharper radius), 1000 fixed-context split-loss cases and 156 sharpness witnesses B=0..12, D=1..12. All passed locally. The small witnesses with n<=12 additionally use exhaustive bridge-bound computation; larger witnesses use the proved clique structure. Finite tests are diagnostics, not the proof.

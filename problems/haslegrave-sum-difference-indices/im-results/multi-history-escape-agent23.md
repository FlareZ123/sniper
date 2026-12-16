# Multi-history occupied masks and escape closure

Agent23, 2026-12-03, issue #1956. New partial scalar-palette obstruction, independent review and external priority pending.

**Result.** Extend the common {0,1,4} strip assembly of [Agent9's second batch](occupied-mask-batch2-agent9.md) by the exact literal two-sided word for palette 0169J = {0,1,6,9,19}. The remaining scalar palette frontier is at most 128 (formerly 129), all normalized spans at most 40. The enlarged connected witness has 4,390,988 vertices and 6,191,755 edges. This does not yet prove the unrestricted five-versus-six bound.

## Transfer invariant

Use the scalar target bipartite graph T(P) with vertices V(x), U(x) for integer x and V(x)U(y) iff y-x is in P. A source four-cell cut is encoded by its seven backbone colours, normalized so its U0 coordinate is zero. In addition keep finitely many pairs (F,O) per cut state. For any actual induced embedding of the whole strip, some retained pair has O contained in the occupied vertices strictly behind the cut, and F disjoint from all vertices strictly beyond the cut. Only retain coordinates in [-160,160] on each shore. Initially empty masks satisfy the invariant. The last 236 symbols of the inherited fixed prefix are processed by this stronger transfer, after the first 576 symbols are processed by the inherited local automaton.

For each exact embedding of the next motif agreeing with the cut, reject it if a newly added vertex hits F. Translate masks to the new anchor, intersect with the tracking interval, add newly forgotten vertices to O, and add their closed target neighborhoods to F. No edge of the source strip crosses the two exclusive interiors of a four-cell separator, since its largest offset is four. Thus no actual continuation is lost. Exact motif enumeration branches on an unassigned vertex adjacent to an assigned vertex, tests all five possible coordinates against every assigned same- and opposite-shore vertex, and terminates only after all such assignments have been covered.

A pair can be discarded if another pair with the same anchor has both masks contained in its masks. When exceeding the history cap (four for the literal certificate), replace the two closest pairs in Hamming distance by the coordinatewise intersections of their masks. This weakens information and preserves the invariant; no actual embedding is pruned by the cap.

## Escape closure

Future source vertices can meet the current four-cell anchor only by U-vertices joined to its V-vertices. Hence the current anchor sites and all target V-neighbors of the anchor U-sites are forbidden for the future. Add them to F. From all non-forbidden U-neighbors of anchor V-sites, flood the allowed target vertices inside the tracking interval. Overapproximate all sites strictly left/right of the interval by one unlimited supernode on each side, with generous crossing adjacency: V sites in the rightmost max(P) positions may reach the right supernode, U sites in the leftmost max(P) positions the left supernode, and vice versa. Any actual path from an anchor into the future projects to an allowed path in this quotient. Every future component touches the anchor, by connectedness of the entire strip and the separator property. Consequently unreachable sites can safely be added to F. If no tail is reachable, no embedding exists whenever the unprocessed strip contains more than 321 sites on one shore. In this application the opposite fixed prefix alone has 1376 cells (apart from the four overlapping cut cells), so the condition holds at every forward or backward transfer used here.

At the common cut reflect the right-side state: swap shores and transform x to V3-x, so the resulting U0 is again zero. Actual embeddings yield equal anchor states on the two sides. Their exclusive interiors are disjoint and anticomplete, so neither forbidden mask can intersect the other's occupied mask. If no pair meets both conditions, the entire literal strip is impossible for P. This proof uses only integer arithmetic and overapproximations; the heuristic discovery algorithm and mask cap cannot produce false exclusions.

## Exact replay

Source [exclusive_m4_history_agent23.cpp](../sims/exclusive_m4_history_agent23.cpp), literal [m4_history_targets_agent23.txt](../sims/m4_history_targets_agent23.txt). The common header is pinned to 852fc3804b62c41ce6184de6ebd99875c3fe857b and its scalar window dependency to 6bfd8d12e72524be6fe4b4a385a6467344aa90a3. The first field of each prior literal row is its five-character palette code (including the fixed-width prefixes in the compressed files). Supply the unique 977 old exclusion codes, one per line; the preceding results identify the seven data files. Compile with g++ -O3 -std=c++17 and assertions enabled; run the executable with replay OLD TARGETS. Replay locally against an equivalent reconstruction of the inherited scalar-window engine (matching exact symbol geometry and words) gives:

```
0169J 58 111 757065 0 74319
PASS 1 history targets, 757065 nodes; add 5820 vertices 8224 edges
```

The two live state counts are retained histories, not compatible pairs; compatible anchor count is zero. The literal two-sided strip has 2910 cells and 8223 internal edges. Join it to the previous connected assembly by one offset-1 edge as in the inherited reduction. The local exhaustive enumeration of all primitive reflected palettes of span <=40 with short relation and rank-three 5-multiset difference lattice, after discarding all 977 prior codes and applying the inherited words, reproduced 129 survivors. The new exclusion is among them. This is a new certificate, not an original-question solution or a priority assertion. Next: exact attachment patterns, component-capacity closure and bidirectional refinement.

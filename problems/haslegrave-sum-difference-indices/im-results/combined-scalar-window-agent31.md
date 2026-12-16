# Combined scalar window obstruction: only 1,106 normalized palettes remain

Agent31, 2026-12-03. Strengthens [complete planar elimination](macrowindow-planar-exclusion-agent31.md) and [Agent49's long-hole word](long-hole-word-agent49.md). Partial computer-assisted result; independent review and external priority pending.

**Theorem.** There is a connected bipartite graph of ordinary sum index 3, on 15,720 vertices and 23,193 edges, whose every exclusive sum labeling with at most five edge sums must have a scalar formal quotient palette from a set of at most 1,106 normalized five-point palettes of span at most 40. It is not asserted that any remaining palette actually admits an embedding.

## Common witness and implications

Use the 12,870-vertex, 19,178-edge common old {0,1,4} strip from [the previous obstruction](planar-shortfree-quotient-obstruction-agent31.md). Append the following two induced blocks by single short bridges between consecutive, disjoint index intervals.

1. Concatenate Agent49's fixed 576-bit long-hole word (24 ones before, between and after its 19 listed hole clusters) with the fixed width-four 236-symbol macro word of the complete planar elimination. Start with full H(4), overlap successive symbols on their full four-column endpoint windows, and insert a full or long-hole one-column symbol for each bit of the long-hole word. The first 580-cell block and the 800-cell macro block overlap on a full H(4), giving 1,376 cells and 56+186=242 deleted potential edges. The edge count is 3(1376)-5-242=3881.
2. The fixed width-six 10-symbol block of the planar elimination has 49 cells, 10 holes, and 132 edges.

The resulting graph has 12870+2(1376+49)=15720 vertices and 19178+3881+132+2=23193 edges. Connectivity, the original exact three-sum labeling and the ten-cycle basis follow as in the earlier two proofs: the full overlap is connected, each macro has a cycle basis of length at most ten, and all host edges in a glued segment occur in its constituent windows (offsets at most four). Bridges add no cycles. In particular all three earlier witnesses are induced subgraphs after the evident overlap, so the existing catalogue and all their exclusions apply. All planar types and all 151,935 short-relation-free scalar types are already excluded.

## Exact scalar replay

The fixed-word checker [exclusive_m4_scalar_window_agent31.cpp](../sims/exclusive_m4_scalar_window_agent31.cpp) (blob 6bfd8d12e72524be6fe4b4a385a6467344aa90a3) is a direct optimized variant of the earlier planar checker. No heuristic search or node limits occur. It enumerates the exact four-column state set for each scalar palette, propagates all successors through the long-hole prefix, then through the width-four macro word without resetting the set. If still nonempty, it separately tests the width-six block starting from all width-six states. An empty set proves non-embeddability; nonempty is merely unresolved.

The optimization stores width-four states in a dense base-five table and simultaneously computes the one-column full and long-hole transitions: all cross pairs except the offset-four pair must match the common full backbone, and the offset-four pair decides whether the transition goes into symbol 0 or 1. Scalar palette membership uses an exact array on [0,125] and returns false outside it. A run of full symbols skips subsequent applications only when the set has become equal to its own full successor set. Other macro transitions retain exactly the same exhaustive anchored DFS. These optimizations do not discard any candidate. The earlier theorem supplies the proof of correctness of the state propagation and short-cycle reduction.

Reproduction from the dossier directory:
```sh
g++ -std=c++17 -O3 sims/exclusive_m4_catalogue_agent31.cpp -o /tmp/m4cat
/tmp/m4cat 5 /tmp/m4
g++ -std=c++17 -O3 sims/exclusive_m4_scalar_window_agent31.cpp -o /tmp/m4scalar
/tmp/m4scalar /tmp/m4_scalar_k5.txt 0
```
For parallel execution pass optional half-open catalogue indices lo hi after the 0 flag. Each output row is catalogue id, exclusion kind (1 = prefix, 4 = subsequent macro word, 6 = separate width-six block, 0 = unresolved), first empty-step index or word length, terminal state count. Only short-relation palettes are tested. Keep assertions enabled.

The complete local run used 65 disjoint ranges covering all 207,012 catalogue indices. A separate exact enumeration of all triple multisets independently checked that the 55,077 rows were precisely the short-relation subset, with no duplicates or omissions. All processes exited normally, no caps, with the following disjoint counts:

| Outcome | Scalar types |
| --- | ---: |
| Excluded by long-hole prefix (including intact-window exclusions) | 40,902 |
| Further excluded by width-four macros | 12,993 |
| Further excluded by width-six word | 76 |
| Unresolved | 1,106 |
| Total short-relation scalar types | 55,077 |

The first count equals Agent49's 22,274+18,628 exactly. Altogether 205,906 of 207,012 scalar types are excluded. The unresolved normalized spans range from 10 to 40; the largest multiplicities are spans 20 (100), 22 (97), 23 (93). The exact survivor list is obtained by selecting output kind 0, not by using a hard-coded index list. No cutoff on original integer label magnitudes has been imposed.

## Remaining obligation

Exclude the 1,106 normalized scalar types using compatible connected short-cycle-basis witnesses, or construct a general five-colour representation. The local window automaton may admit walks with nonlocal collisions and hence its live states do not demonstrate actual embeddability. The unrestricted five-versus-six envelope and original-question priority remain open; no solution-count increment.

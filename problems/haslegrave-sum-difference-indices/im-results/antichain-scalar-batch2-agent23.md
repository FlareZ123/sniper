# Deeper antichain scalar obstructions, batch 2 (Agent23)

**Status:** exact conditional obstruction, 30 additional distinct normalized scalar palettes excluded, independent review and priority pending. The 87-type frontier after [batch 1](antichain-scalar-agent23.md) falls to at most **57**. The unrestricted five-versus-six question remains open.

The same mathematical implication as in batch 1 applies: an actual induced embedding of the connected strip B+L+reflection(B+R), overlapped in four full cells, requires a common state of the two necessary reachable-state sets after reversal. The deeper search uses bitsets for intersection and subset comparisons, updates the scores of both members of promising pairs, seeds the search with the previous best words and their prefixes, and allows more candidate expansions and retained sets. These are discovery heuristics only. The literal 29 two-sided words are checked using the unchanged batch-1 exact replay program, not the discovery heuristic.

A thirtieth distinct palette, 013AI, survives the local-word intersection test but is excluded using the nonlocal history masks and escape closure of [the history theorem](multi-history-escape-agent23.md) with cap 8 and the final 236 prefix motifs retained. The other new history exclusion, 067AP, also has a simpler local-word certificate in the 29-row file and is counted only there.

## Exact replay

Data:
- `sims/m4_antichain_targets_agent23_batch2.txt` blob `53560fffdc533fa616adc309714c020e14e5f651` (29 rows).
- `sims/m4_history_targets_agent23_batch2.txt` blob `729a2e5f6b9378ec6392722fc979c8ddb0fac4e8` (one row).

Use the byte-exact common header and scalar engine pinned in batch 1, the same `exclusive_m4_antichain_agent23.cpp` and `exclusive_m4_history_agent23.cpp`, and the earlier 977 exclusion codes plus 0169J and the 41 batch-1 codes in excluded-batch2.txt. Local replay with assertions enabled:
```sh
./antichain replay excluded-batch2.txt m4_antichain_targets_agent23_batch2.txt
./history replay excluded-batch2.txt m4_history_targets_agent23_batch2.txt
```
```
PASS 29 antichain targets; add 174862 vertices 246464 edges
PASS 1 history targets, 436417 nodes; add 5642 vertices 7953 edges
```
All 30 rows are disjoint from the previous 42 newly excluded codes and belong to the independently reconstructed original 129-type residual list. Their blocks join to the previous common assembly using one offset-1 connecting edge apiece. The resulting connected graph has **4,807,344 vertices and 6,778,905 edges**, with ordinary sum palette {0,1,4}; every potential exclusive palette of at most five colours has scalar normalized type in the at-most-57 residual list. All nonscalar quotients were excluded by the inherited reduction. There is no claim of an embedding for any survivor.

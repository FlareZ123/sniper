# Expanded scalar strip alphabet (Agent23, batch 3)

**Historical batch result:** The first eight exclusions reduced the frontier to at most 49; the three subsequent exclusions below brought it to at most 46. The [current seam result](exact-seam-agent23.md) supersedes that frontier. The unrestricted five-versus-six question is not yet resolved; no original count increment. Independent review and priority pending.

The short-cycle-basis condition used to create the inherited 107 motifs is unnecessary for added obstruction blocks: the common witness already forces the remaining palettes to be affine scalar. Extend the alphabet by enumerating every connected motif of at most 16 cells with at most three deletions subject to the following rules:

1. All deletions (offset d in {0,1,4}, left cell i) lie outside the full endpoint windows: i+d>=4 and i<h-4.
2. At least one deletion has right endpoint cell 4, and at least one has left endpoint h-5 (no removable full guards).
3. Every interior four-cell window contains both endpoints of at least one deleted edge. If not, the motif decomposes into smaller motifs at a full-window cut.
4. Remove duplicates of the inherited alphabet. The order is increasing h, then number of holes, then lexicographic combinations from offsets 0,1,4 and increasing i.

This adds 229 new motifs (3 with two deletions and 226 with three), making 336 total. The same constructor supports four-hole motifs (2247 total). No claim that all connected graphs are covered is needed for an exclusion. For any included motif, local placement enumeration in the unchanged exact transfer engine is complete: the motif is connected, so an unassigned vertex adjacent to an assigned vertex always exists, and all five colour choices are tested against every assigned vertex. The endpoint windows remain full. The gluing and two-sided disjoint-state proof from [batch 1](antichain-scalar-agent23.md) applies without change. In particular, adding new motifs does not require the short-cycle basis assumption.

## Replays

After excluding the prior 977 codes and the 72 Agent23 codes in the first two checkpoints, replay the following disjoint literal files against the pinned dependencies:
- `sims/m4_antichain_targets_agent23_batch3.txt`, blob `a1c30a27efb89d9958b2f1a16d03dfa4d6679be7`, one additional original-alphabet row.
- `sims/m4_extended_targets_agent23_3holes_batch1.txt`, blob `49fa0682e9e28650aa25d6264be52f0180928132`, seven expanded-alphabet rows.
- New standalone checker `sims/exclusive_m4_extended_agent23.cpp`, blob `5a466f3ae70ffc7fc77ac1a5d955dc0cfd515d70`.

Compile with assertions enabled and C++17 -O3. Replay:
```sh
./antichain replay excluded-batch3.txt m4_antichain_targets_agent23_batch3.txt
./extended 3 excluded-batch3.txt m4_extended_targets_agent23_3holes_batch1.txt
```
```
PASS 1 antichain targets; add 6562 vertices 9227 edges
PASS 7 extended targets; add 41608 vertices 58596 edges
```
The cumulative witness has **4,855,514 vertices and 6,846,728 edges**. The common {0,1,4} sum palette is unchanged, and the 80 new excluded palette codes are all distinct. These are exact conditional obstructions to five-palette scalar embeddings, not an unconditional original-question solution.

## Additional three-hole batch

The same exact checker, with the original 977 exclusions and all 80 previously certified Agent23 codes excluded from the input, accepts the two additional literal pairs in [`m4_extended_targets_agent23_3holes_batch2.txt`](../sims/m4_extended_targets_agent23_3holes_batch2.txt): 035CG and 03BCH. Replay: `PASS 2 extended targets; add 11836 vertices 16672 edges`. This brings the distinct new total to **82**, leaving **at most 47** normalized scalar types of the inherited 129. The joined witness now has 4,867,350 vertices and 6,863,400 edges. No exhaustive five-versus-six conclusion is claimed.

## Final late certificate

The third expanded batch [`m4_extended_targets_agent23_3holes_batch3.txt`](../sims/m4_extended_targets_agent23_3holes_batch3.txt) eliminates 089BN with exact replay `PASS 1 extended targets; add 6346 vertices 8928 edges`. With all preceding distinct exclusions, the final frontier is **at most 46** (83 new exclusions). The joined witness has 4,873,696 vertices and 6,872,328 edges. Independent review and the unrestricted five-versus-six question remain open.

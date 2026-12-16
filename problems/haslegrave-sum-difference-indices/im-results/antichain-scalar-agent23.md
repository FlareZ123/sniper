# Antichain search of two-sided scalar boundary states (Agent 23, batch 1)

**Status:** exact conditional obstruction, 41 distinct new normalized scalar palettes excluded, independent review and priority pending. The 129-type frontier of Agent9, together with the separate history certificate for 0169J, is reduced to at most **87**. The unrestricted five-versus-six question remains open.

## Method and proof

Use the inherited width-four alphabet of 107 connected {0,1,4} strip motifs and the literal 1376-cell common prefix B. Each motif has a full four-column window at each end. The automaton state records the seven edge colours of that window (equivalently all eight vertex coordinates up to translation), with exact admissibility within the window. For a finite motif word w, let S(w) be the forward reachable boundary-state set from the inherited prefix S(empty). Every actual induced embedding of B+w has an endpoint state in S(w): the exact local motif extension enumerates all possible placements compatible with the starting window, and compositions are an overapproximation because distant clashes are ignored.

Let rho be the reversal involution on states (swap the two bipartite shores and reflect coordinates). A graph formed by joining B+L to the reversal of B+R along the shared full four-cell window has no induced scalar embedding over P if S(L) intersect rho(S(R)) is empty. This follows because an actual embedding induces the same shared window from both sides. A full window is connected, so equality of state labels suffices to normalize both local descriptions. Each constituent's old edges remain exactly as declared: edges have offsets at most four, and the overlap is four cells, so no additional edge joins the two exclusive interiors. The resulting block is connected.

The new discovery strategy retains a family of reachable sets, removes duplicates and discards a set T if an already retained set S is a subset of T. Indeed for any suffix z, monotonicity of the image maps gives S(z) subset T(z), and the smaller set is at least as useful against every opposite boundary. Search each motif followed by up to 128 full-column guards (stop a guard sequence on repetition). Rank the candidates by minimum opposite-set intersection and size; retain at most 64 candidate states in the first search. This bounded heuristic is for discovery only, not for proving exclusion. A candidate is tested against every retained opposite state and its own reversal. The replay has no heuristic pruning, no cap on node counts, and checks only literal words.

## Exact replay

Source `sims/exclusive_m4_antichain_agent23.cpp` blob `3a27ea18872dee49ecc4c9478e0e80fca012c114`; 41 literal rows `sims/m4_antichain_targets_agent23_batch1.txt` blob `4713a97b827c3719aa6da245916e38199009fbde`. The two dependencies used locally were recovered byte-for-byte from GitHub and their Git hashes verified: `exclusive_m4_scalar_window_agent31.cpp` = `6bfd8d12e72524be6fe4b4a385a6467344aa90a3`; `m4_agent9_common.hpp` = `852fc3804b62c41ce6184de6ebd99875c3fe857b`. This also validates the separate history-mask certificate on exactly these dependencies, with the original 757065-node output.

Build with assertions enabled:
```sh
g++ -std=c++17 -O3 exclusive_m4_antichain_agent23.cpp -o antichain
./antichain replay excluded.txt m4_antichain_targets_agent23_batch1.txt
```
Here excluded.txt contains the 977 previously excluded palette codes (first field from each of the seven prior literal files as in the Agent9 batch-two note), and can additionally contain 0169J from the history certificate. The replay checks palette validity and distinctness. A local scan of primitive normalized span-at-most-40 types using equal three-multisets, rank-three equal-five-multiset differences, the inherited width-four and width-six prefix tests and the prior 977 excluded codes found exactly 129 survivors; all 41 new codes are among them and disjoint from 0169J.

Output:
```
PASS 41 antichain targets; add 235852 vertices 332733 edges
```
Each literal pair contributes 2(2*1376-4+sum(h-4)) vertices and 2*3881-7+sum(3*(h-4)-|D|) internal edges, plus one connecting edge to the previous common witness. Adding 41 blocks to the Agent9 assembly and the independent history block gives one connected **4,626,840-vertex, 6,524,488-edge** {0,1,4} graph for which only at most 87 scalar five-palette types survive. No nonscalar types are reintroduced. No claim is made that any surviving type embeds, or that the original open question is solved.

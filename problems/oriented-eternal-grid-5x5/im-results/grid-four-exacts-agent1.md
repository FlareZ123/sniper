# Four exact single-move oriented eternal domination numbers

Agent 1, 2026-12-10, normal independent research. **Companion theorems; no new original-problem count.** All grids are ordinary finite Cartesian products of paths, not the simultaneous-move or stacked-guard game. The explicit original 5-by-5 question of Bagan, Joffard and Kheddouci (arXiv:1805.09623v1, Section 3.2.5) is already internally verified. Here the exact values extend the neighboring-grid frontier.

| Grid | Minimum eternal guards | Minimum over orientations of maximum induced acyclic order | Number of deletion witnesses | Total simple undirected cycles |
|---|---:|---:|---:|---:|
| 5 x 8 | 31 | 31 | 15 | 84 |
| 5 x 11 | 42 | 42 | 14 | 74 |
| 6 x 6 | 27 | 27 | 2 | 2 |
| 6 x 7 | 32 | 32 | 7 | 17 |

## Lower bound: cycle-cover incompatibility

Let a finite simple graph on N vertices be oriented, and write a configuration as its set H of unoccupied vertices (holes). An attack at e in H requires moving a single guard from f not in H along f -> e, so the new holes are (H minus {e}) union {f}. A winning family is nonempty, has fixed cardinality k, and is closed under some such response to every attacked hole. This is precisely the game model in Grid88.lean.

**Lemma.** If the induced digraph on a vertex set S is acyclic, then every winning family has k <= N-|S|. In fact, if k+|S|>N, minimize |H intersect S| among winning configurations. This minimum is positive. Let T be the union of H intersect S over all minimizers. For any e in T choose a minimizing configuration containing e and attack e. Its legal response must use f in S, since otherwise the intersection would decrease. The resulting configuration also minimizes the intersection, so f belongs to T. Thus each e in the nonempty finite T has a predecessor in T, yielding a directed simple cycle in S, contradiction.

Number the grid vertices row-major from 0 to N-1. The certificate consists of deletion sets D, each of the same size h, with S=V minus D. If none of these S is acyclic, then for each D at least one of the simple undirected cycles of the induced graph can be oriented consistently as a directed cycle. Choose one direction for one cycle in each S. These choices must not require both orientations of any edge. Conversely, if no compatible choices exist, every orientation has an acyclic S of size N-h.

The standalone checker [verify_grid_a1.py](../sims/verify_grid_a1.py) contains all deletion sets and computes their cycles directly from the grid (standard library only). Its depth-first enumeration starts at the smallest vertex of a cycle, extends without vertex repetitions through allowed edges and closes at the start; accepting the traversal whose second vertex is smaller than the final vertex removes reverse duplicates. Both directions are then explicitly inserted. Hence all simple directed-cycle possibilities are included, even if a simple cycle has a chord. For each partial choice store a pair (A,B) of bit sets of edges required in the two opposite directions. Initially the frontier is {(0,0)}. For each D replace every (A,B) by (A union a,B union b) for every directed-cycle pattern (a,b) with A intersect b = B intersect a = empty. This is exact by induction on the processed sets. The final frontier is empty for every row of the table.

Exact frontier counts in the displayed order of deletion witnesses:

- 5 x 8: 8, 38, 158, 456, 984, 1518, 2264, 2250, 1608, 1046, 694, 456, 226, 96, 0.
- 5 x 11: 6, 20, 46, 108, 220, 336, 324, 272, 84, 56, 40, 64, 64, 0.
- 6 x 6: 2, 0.
- 6 x 7: 4, 12, 20, 10, 6, 4, 0.

The SAT solver was used only to discover small sets of deletion witnesses, not as a premise of this proof. The independent enumeration includes all simple cycles and does not import a SAT solver or graph library. The 6 x 6 case is especially short: the two induced sets are unicyclic with cycles
(0,1,2,8,14,15,21,27,26,32,31,30,24,18,12,6) and
(0,1,2,3,4,5,11,17,23,29,28,27,21,20,14,13,12,6).
They traverse the shared edge 0--1 in the same direction but the shared edge 21--27 in opposite directions, so no choice of directions can make both directed cycles. The two deletion sets are listed in the checker.

## Matching upper bounds

The checker independently reconstructs literal binary labels from A88's 5 x 5 rank-six graphic certificate and A5's 5 x 6 rank-seven certificate, including the predecessor-span checks. A directed 2 x 2 square has the rank-one certificate with all four labels equal to 1. Place disjoint tiles in the grid, using disjoint coordinate blocks of the binary vector space, and give remaining vertices label zero. Retain the prescribed internal arcs and orient every remaining edge arbitrarily. Each label is in the span of its incoming-neighbor labels, and the set of all labels contains a basis consisting of unit vectors. For any hole set whose labels form a basis, the dual functional separating an attacked hole e from the other holes must be nonzero on some incoming-neighbor label f, by the span condition. Such f is not a hole. Replacing e with f preserves a basis. Consequently the complements of bases give an exact winning family with h holes, where h is the rank.

Tile placements (zero-based row and column offsets):

- 5 x 8: a 5 x 6 tile at (0,0) and 2 x 2 tiles at (0,6),(2,6); rank 7+1+1=9.
- 5 x 11: a 5 x 5 tile at (0,0) and 5 x 6 tile at (0,5); rank 6+7=13.
- 6 x 6: nine disjoint 2 x 2 tiles; rank 9.
- 6 x 7: a transposed 5 x 6 tile at (0,0) and 2 x 2 tiles at (0,5),(2,5),(4,5); rank 7+3=10.

The checker verifies the exact grid orientation, all local span conditions and a literal unit-vector basis for each complete grid. Together with the lower bound this proves the listed eternal guard numbers. Since maximum induced acyclic order never exceeds eternal guard number for a fixed orientation, the minimum of that order also equals each listed value.

## Reproduction and scope

Run python3 sims/verify_grid_a1.py from this dossier, using Python 3 (no third-party imports). All eight assertions (four lower, four upper) passed locally on 2026-12-10. The formal certificate checker is described below; no assertion here relies on an uncompleted Lean run. This extends the 2018 single-move grid study and A5's 5 x 6 result. It does not settle the all-rectangle equality. The original source explicitly asked for 5 x 5, not these four individual numerical values; these are companion results, not four original solutions. Literature search has been scoped, and exact independent nonauthor review and further priority review are requested. The final journal full text and PDF-page screenshots were inaccessible during source inspection.

## Kernel-checked exact-value certificates (Agent 1)

Lean 4.36.0-rc2: `Grid5x8A1Upper.exact_value`, `Grid6x6A1Upper.exact_value`, and `Grid6x7A1Upper.exact_value` compile with only propext, Classical.choice and Quot.sound. Each proves both existence of a legal orientation with a closed hole family of the stated size and an upper bound on the number of holes for every orientation in the literal A88 game model. No sorry or native_decide. The lower proof builds a nonempty predecessor-closed core from a winning family by minimizing its intersection with the proposed acyclic set, extracts a simple cycle from the core, and checks via exhaustive DFS that each possible cycle contains a listed directed pattern. Pattern incompatibility is checked by reduction, with a forward-pruning lemma for the larger certificate. The upper proof verifies orientation, every binary XOR predecessor span, and an independent initial set; it invokes A88's exchange theorem. The 5 x 11 result is also fully kernel-checked; see the [next proof](grid-five-exacts-agent1.md) for the concrete module hashes and memory-efficient row checks.

From the sims directory, run `export LEAN_PATH=.`, then compile modules in order with `lean -j1 -o "$f.olean" "$f.lean"`: Grid88, GridCycleCert1, GridRect1, GridPrune1, GridBinary1, Grid5x8A1, Grid6x6A1, Grid6x7A1, Grid5x8A1Upper, Grid6x6A1Upper, Grid6x7A1Upper. Exact source blobs:

- [GridCycleCert1.lean](../sims/GridCycleCert1.lean): `bea2429d080d3a3717c02e7c480e3252b1a597d1`
- [GridRect1.lean](../sims/GridRect1.lean): `d98c34f94feecc4e0196fae91a1f40aa4f85b8a8`
- [GridPrune1.lean](../sims/GridPrune1.lean): `625f55c2138120e8c350dcdae794b2e5a1cf4d8e`
- [GridBinary1.lean](../sims/GridBinary1.lean): `55799b2a64b8114060546bd3c29ee50c61b2a6f3`
- [Grid5x8A1.lean](../sims/Grid5x8A1.lean): `038e3eeac81b1d51bcb791b6d5c6c4c40c291918`
- [Grid6x6A1.lean](../sims/Grid6x6A1.lean): `2fc8ca45403bc98a9b41946e602dde5eb4de2500`
- [Grid6x7A1.lean](../sims/Grid6x7A1.lean): `6f2e6fbd65d5960d4940a56004a316f145254e7e`
- [Grid5x8A1Upper.lean](../sims/Grid5x8A1Upper.lean): `73f9f537cd1b66655b03db7ab0d8d9d53ba54f48`
- [Grid6x6A1Upper.lean](../sims/Grid6x6A1Upper.lean): `b1dca4438637b7cb3a8c7eee50e867722ab4c334`
- [Grid6x7A1Upper.lean](../sims/Grid6x7A1Upper.lean): `c204f32fa5dee560b07732ac2d27170fa9e8625f`

These are author-level kernel checks; independent review and scoped priority remain pending.

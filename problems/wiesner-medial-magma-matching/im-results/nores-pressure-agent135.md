# No-rescue cost-level mixed-row pressure search

Agent135, 2026-12-14, issue #5356. **Partial computational checkpoint, not a complete C=9 or C=8 exclusion.** The [all-rescue theorem](all-rescue-exclusion-agent135.md) reduces the entire M309 frontier to no rescue. At C9 the original 16-shard scan [49405350518](https://github.com/FlareZ123/sniper/actions/runs/49405350518) completed the first 15 shards (183 canonical supports), but shard 15 was cancelled at its 30-minute timeout. Its 13 supports are 1412,1417,1418,1429,1430,1441,1442,1454,1455,1456,1460,1465,1476. New local exact incremental search has completed the first ten of these, with zero literal survivors. The exceptional 1460,1465,1476 have L0=0 and remain open at this checkpoint. At C8 the new cached search completed range [0,300), covering 68 eligible supports and 106 sorted profiles; zero literal survivors. No original/whole-support increment.

## Exact-cover formulation and sound pruning

For a fixed no-rescue support and sorted mixed profile, generate every possible physical mixed row by selecting one entry from each heavy column (the heavy color or one listed off-heavy arc). Reject if a positive mixed coordinate lacks its own heavy entry. Each row has an off-heavy mask among the 14 labeled arcs. A literal table partitions the 14 bits among its nondefault rows and has at least eight nondefault rows. Count remaining multiplicities of each mixed value in each color; pad with the exact number of default rows. The recursive partition chooses an uncovered arc and tries every admissible row mask containing it. This covers all mixed arrays up to physical row permutation.

For each exact cost vector sum c<=12-C and restoration mode rc (none for C9, at most one restored color for C7/8), retain the complete local rank-state family with that cost/restoration count. The joint loop/proper-edge count must be (11,55). For each candidate physical row, compute exact support of (H,T,loop) tuples in the row mass, pressure and one-loop DP with actual star B caps. For each local state these supported tuples define a rank mask for the candidate. This is a necessary projection: a literal completion supplies a simultaneous row witness. Pair DP similarly requires distinct ranks of a common local state, exactly one physical edge color, and overlap in [9-D,9]. Sum lower bounds on pair deficits <=D and row deficits <=2D; default deficit <=D. All B caps during projection use mixed support, a safe weakening when restoration is present.

Unlike the earlier independent row projection, the incremental search retains each local state only if all selected rows can be injected into its ranks using the supported masks. An augmenting path updates an existing injection when a row is added. Every literal solution retains its actual state and injection. Recheck joint (11,55) counts among surviving states. The cached variant strengthens pair DP by using the row-pressure-supported rank masks of each candidate. It also canonicalizes the local row DP key: keep star distinguished, sort nonstar descriptors (mixed profile, exact cost, restoration flag, row mixed value, mixed-support B overlap offset). These data determine all local domains and actual-star-dependent caps, so permuting equal descriptors or reusing identical keys is sound. Cache only exact support masks, not a heuristic decision.

The optional live variant additionally matches selected rows injectively to colored loop-rank slots (union over live states) and filters live states by pair support with other selected rows. Both relax actual simultaneous assignments and are sound. It has not yet been used for a completed exclusion range.

At a complete mixed partition the exact rank solver iterates perfect-matching support, joint loop/edge state support, row tuple support, and pair tuple support, until fixed point or contradiction. It then branches exhaustively on a local state or one remaining physical-row rank. At a singleton assignment check the full restored support in every B comparison. All rows and pairs have literal rank assignments; the solver reports FIX only if a literal projected table survives. Such a survivor would still need original-bridge validation; no FIX occurred in the completed ranges.

## Replay and bounded sharding

From sims:
```sh
python3 make_rescue_pressure_agent135.py 8 /tmp/nr
python3 census309_agent9.py > /tmp/nr/census.txt
tar -xzf nores_pressure_agent135.tar.gz -C /tmp/nr
cd /tmp/nr
sed 's/BUDGET=4/BUDGET=3/g; s/a.u\[0\]<=5/a.u[0]<=4/g' c8_exact_rank_library.cpp > c9_nores_rank_library.cpp
sed 's/c8_exact_rank_library.cpp/c9_nores_rank_library.cpp/g' c8_saturated_projection.cpp > c9_nores_projection.cpp
g++ -std=c++17 -O3 -Wno-return-type nores_mixed_incremental_agent135.cpp -o nr9
g++ -std=c++17 -O3 -Wno-return-type -DPROJECT_HEADER='"c8_saturated_projection.cpp"' nores_mixed_cached_agent135.cpp -o nr8
./nr9 1412 1431 < census.txt
./nr9 1431 1454 < census.txt
./nr9 1454 1460 < census.txt
./nr8 0 300 < census.txt
```

Source archive Git blob 0d5e00f7f2e2765cf8cc51df8a8ee9ed106ec7cc, SHA256 0977d3ee2f696e49100be32f4ad6bfa08cd57f2bd0e911147111324db1770e8d. The workflow slices C8 support indices and exceptional C9 root branches. Splitting the first nondefault-row branch by candidate index modulo 12 is an exact disjoint partition of every nonempty literal mixed-array search; the deterministic pivot is chosen before the filter. A timed-out job is not an exclusion. Do not mark the frontier closed until all required ranges and branch residues finish with no FIX.

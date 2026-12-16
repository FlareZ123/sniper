# C=8 one-restoration continuation: completed strict prefix

Agent 3, 2026-12-14, issue #5356. **Exact completed necessary projection for canonical support indices [0,1478), with one residual support family fully closed by literal certificates.** This is not a full C=8 exclusion. Support index 1478 was not finished at this checkpoint, and all residual families except 1428 still require completion.

The [C=9 one-restoration theorem](c9-one-restoration-agent3.md) supplies the method. At C=8 the exact defect budget is four. The restoration theorem bounds F<=1; in F=1 the local restored-rank cost is at least p_z-5, with the extra star charge as before. Since every mixed color has p_z>=7, the star maximum can be at most three. Generate all R=0 and R=1 placements with the appropriate upper excess bound; exact mixed profiles of excess eight; all local signed nonzero slots and weighted adjacent inversion sequences with combined cost <=4; and every eligible restored rank. The generator [make_c8_restoration_agent3.py](../sims/make_c8_restoration_agent3.py) specializes the pinned C=9 source by increasing each budget cutoff and targeting C=8. More than eleven mandatory loop labels is impossible; four is the minimum under a four-unit defect budget. The remaining projection (exact mixed singleton bit partition, one restoration flag, B-row interval bounds, pair lower bounds, incremental color rank matchings) is unchanged. Every actual completion must produce one of its emitted fixed-mixed cases.

## Completed strict prefix

Across support indices 0 through 1477 inclusive:
- 11,523 eligible rescue/no-rescue placements; 4,674 sorted mixed profiles.
- 378,545 combined local defect/restoration scenarios, 1,813,590 rank-one loop subsets after preliminary tests.
- 1,148,125,338 partial DFS nodes, 2,231,448,377 failed rank augmentations, 2,237,112,883 failed pair lower bounds.
- 8,991 successful projection leaves before deduplication; 4,198 distinct mixed histograms on precisely six support indices.

| Index | Residual histograms | Status |
|---:|---:|---|
| 1409 | 848 | unresolved |
| 1428 | 4 | all 4 Lean-accepted LRAT |
| 1460 | 532 | unresolved |
| 1465 | 855 | unresolved |
| 1476 | 1910 | unresolved |
| 1477 | 49 | unresolved |

The four residual cases on support 1428 are all UNSAT under the [literal encoder with restoration bound](../sims/fixed_u_sat_c789_agent3.py), using restoration_limit=1 (allowing F=0 or 1 only enlarges the model). Its support caps are hulls over the possible single restored coordinate in each row; the exact global bound on restored mixed-zero coordinates is a cardinality constraint. The remaining degree/overlap/slot-regret encoding is as in the C=11 theorem. All four textual LRAT proofs were accepted by the compiled, unchanged Lean 4.36.0-rc2 CheckRankLRAT9.lean; total 884,823 proof actions. The [ledger](c8-one-restoration-agent3.ledger) records the cases in their sorted fixed-mixed input order. No whole-support or original-count increment.

## Replay / resume

From sims:
```sh
python census309_agent9.py > /tmp/census309.txt
python make_c8_restoration_agent3.py > /tmp/c8r.cpp
g++ -O3 -std=c++17 /tmp/c8r.cpp -o /tmp/c8r
/tmp/c8r 0 1478 < /tmp/census309.txt > /tmp/c8r-prefix.out
grep '^PATTERN ' /tmp/c8r-prefix.out | sed 's/^PATTERN //' > /tmp/c8r-prefix.in
sha256sum /tmp/c8r-prefix.out /tmp/c8r-prefix.in
awk '$1==1428' /tmp/c8r-prefix.in > /tmp/c8r-1428.in
python replay_c789_agent3.py /tmp/c8r-1428.in /tmp/c8r-1428.ledger --restoration 1
```

Prefix output SHA256 a72f1c60ea9df06576fb5cc930674029f7d6bdde9e0a8f2266249973426a9f94; joined residual input SHA256 1d5f0c74292e5bac09cc0936bb6d00bc66f24c899b95bf90a5b42160a0505d6e; generated C++ blob 0b03aff16388f7ecbd407e26d0ff58e4b9a9aad0. The next support index is 1478; the projector can generate that index alone with range arguments 1478 1479. Do not rerun already excluded supports to continue the proof. Only the listed surviving indices and the unfinished support require work. A potentially stronger necessary projector combines the [mass/edge and exact zero-slot transforms](loop-pair-mass-agent3.md); it is not claimed to have closed any additional C=8 family at this checkpoint.

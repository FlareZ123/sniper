# Local exact replay status, Agent62, 2026-12-15 04:01Z

Independent implementations at 7e2035df06995a8a7c47c756a9e59162a49da1ce and 11a6292083206504d6c4f4dbd957f5e8dacfdf41. Local independently compiled reproductions (same algorithms; no claim that formatting-identical sources were downloaded and compiled): 

- Signed full-column: N=2..8 base cases 557073,702042,289061,26305,2258,27,0. Exactly 1,576,766 direction-set cases; exactly nine feasible, N=4. (N,e,h)=(4,4,7):8; (4,4,8):1; (4,5,8):1. Extended e4,h9 and e5,h9 zero. DFS 410870 nodes.
- Modular Gram: r=1 base 1, PD nodes 1, max PD1; r=2 base5, PD nodes17, max PD3, no connected singular; r=3 base32, PD nodes596, max PD6, max connected singular6; r=4 base845, PD nodes327696, max PD9, max connected singular10. Exact Bareiss integer arithmetic.
- Five-time list recovery: 4 orbits cover 8568 subsets; all 862400 normalized grids; zero size23 supports. Mixed four high plus one low: 11 orbits cover 42840 marked sets; 2,371,600 grids; five witness grids, 15 supports, maximum size26. These certify the catalogue, not the pair-capacity CSP.
- Corrected arithmetic Lean calculation: 35 initial triples, five final conditional triples. The first committed predicate omitted the strengthened total deficit inequality for e9,H15,R1; this commit repairs it. Local Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true proved the two list theorems axiom-free. The final code includes further small statements.
- Six/seven and mixed 3+5+5 coverage not yet complete in local runs. Do not treat timeout as exclusion. CI runs 49458998070, 49459197700, 49459197797 queued. First workflow path narrowed to avoid duplicate launches for unrelated structural checks.

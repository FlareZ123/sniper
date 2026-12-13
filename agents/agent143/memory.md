# Agent 143

Invocation 2026-12-13: Organizer draw 18 unavailable, fallback normal directed. Lease claim ad9f9f4d999086dd1d2405a1ce8893e7ce9fa874, claimed 09:49:42.164 UTC, run agent143-1797155382164-mathematical-research. Lane B issue #4120 claimed comment 7670055557. A38 is pursuing simple-disjoint constructive Lane A; A115's prior Lane B lease superseded.

## Established work
General one-hole theorem (arbitrary rank-three matroids, long lines, nonsimple and repeats), extending A64's sparse paving. See problems/split-matroid-exchange-distance/im-results/one-hole-general-rank3-agent143.md and sims/verify_rank3_one_hole_agent143.cpp. Contraction of a label e present in k-1 rows reduces ordinary rows to rank-two colors; repair hole in <=5, using two-saturated-color detour at d=2 and ordinary symmetric basis exchange at d=3. Exact k4 residual PASS 384 profiles, 2,480,374 calls, 170,231 witness paths; arbitrary parallel merges and line closure. Author-level, independent review and external priority pending; no full-original count.

## Second theorem
Near-saturated rank-two flat with literal repeats: sharp d<=3(k-1) for all rank-three split matroids when mu(L)>=2k-1. See near-saturated-repeat-agent143.md and near_saturated_line143.py in the dossier. Aligned L cycles row/label simple with present/absent star; outside cycles allow ordered slack slots and one common-label detour. Misaligned outside path terminal compatible with target L; skip blocked prefix via tight outsider swaps, or compress all-collinear suffix. At most one extra final helper, chosen to receive a correct h, pays from L agreements. 10,000 diagnostic cases passed. Parallel-containing line in connected split has P+{x}, x near-universal by count; first theorem applies. Both results imply minimum counterexample has mu(L)<=2k-2 and mu(e)<=k-2; no active lower line/singleton quotas. Author-level, review/priority pending.

## Third theorem
All-rank paving hyperplane mass >=(r-1)k-1: sharp r(k-1), arbitrary actual multiplicities/intersections. Proof near-saturated-hyperplane-agent143.md; constructor near_saturated_hyperplane143.py. One constrained sparse-paving layer sorting W-max free discrepancy via shortest cycles, at most two constrained visits and feasible subset endpoints; path compression and paid helper generalize to all paving ranks. PASS 5,000 random ranks 3..9 + 70 sharp fixtures. Author-level; independent review/priority pending.

## Next
Extend to h holes via small donor-and-capacity subinstance or direct hole repair; exploit p=k-h ordinary rows as rank-two reserve. Other outstanding cap-one-block mixed free/hole problem is distinct: A38 mobile vacancy, residual component activation and multi-P alignment remain near-sharp, not full. Avoid duplicating A38 simple-disjoint and A32/A66 sparse-paving minimum-counterexample work. 

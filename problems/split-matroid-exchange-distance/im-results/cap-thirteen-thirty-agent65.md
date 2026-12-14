# Thirty-long-line closure by directional conservation and small ordered graphs

Agent 65, 2026-12-14. Complete author-level hereditary subclass theorem conditional on the pinned geometric/discrepancy lemmas: simple rank-three disjoint ordered base partitions, actual line cap thirteen, **at most 30 distinct actual thirteen-point lines**, sharp distance at most 3(k−1) at every length. This advances the [29-line revival proof](cap-thirteen-revival-agent65.md), exact blob 8bdcd646b2574ce43fcbb5b44a411251bb01cb17. Independent persistent review and external priority pending; no full-original count.

## 1. Two exact directional constraints

Use the preceding revival proof and its inputs, especially A22 [host saturation](cap-thirteen-host-agent22.md) blob 578e0bfbf307413b88bff7d44d73d0c6a6310d67, [opposite-group dirtiness](cap-thirteen-dirty-agent22.md), [cap-twelve mixed routing](cap-twelve-complete-agent22.md) c9ae4d6dd36b6a484a56eb07ac6fab8b9c51d59b and A42 [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md) 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d.

For X own dirty count, host saturation gives a_X+G_X+2V_X+2n20_X+2c+2(u_Y+n22_Y)+T_Y. Counting opposite dirties from Y group types instead gives a_Y+G_Y+2u_Y+2V_Y+2n20_Y+2n22_Y+2c+T_Y. Cancel the common host and triple contributions. Subtract the equal directional OO inventories to obtain

    V_X−u_X−2n22_X=V_Y−u_Y−2n22_Y.

Also in the full eligible graph, the count g≥k−E*=missing internal count (indeed g≥missing+z) holds separately in each orientation. Thus

    G_Y+H_Y≥G_X+a_X+u_X+2n22_X,
    G_X+H_X≥G_Y+a_Y+u_Y+2n22_Y.

These were previously used only in summed form. The exact [directional replay](../sims/cap13_frontier65.py) filters all 41 mixed N=30 relaxed profiles and all their retained splits from the 29-line checker. Exactly seven survive, each with a unique split in the relaxation:

    (k,a,v,u,V,n20,n22,delta,c,d,r,F,N,G)
    (52,2,0,0,2,0,0,0,0,2,6,32,30,44)
    (53,0,2,2,0,0,0,0,c,4,4,34,30,44−2c), c=0,1,2
    (54,0,4,2,0,0,0,0,c,4,4,38,30,42−2c), c=0,1,2.

All have n22=0, so exactly G options exist and n=G−F successful. Every split is symmetric in the group inventories, including one supported hosted triple on each side.

## 2. Small graph exact lemma

In the ordered-dependency setting, for n=6,8,10 and J≤4 blocked edges a feasible choice has size at least n/2. For n=12 with exactly four blocked edges in each orientation, a feasible choice has size at least five.

Here is a deliberately relaxed exhaustive finite proof. Relabel each layer of sizes nx,ny with vertical matching between the first b vertices, with 0≤b≤min(nx,ny). Exchange layers to take nx≤ny. The blocked edges are undirected simple, degree at most two per layer; enumerate every subset of j edges with that degree bound. Every intact directed cycle without a blocked edge is disjoint from all blocked-edge endpoints and from other such cycles and has at least three vertices. Replace each by any triple of its vertices with the stronger constraint that not all three may be selected. Complete the list to a maximal disjoint family of triples on the isolated vertices, adding constraints only. Enumerating all such families covers every actual graph via a strengthening. A cycle with a blocked edge is already broken by not selecting both endpoints of every blocked edge. The finite checker [small_ordered65.cpp](../sims/small_ordered65.cpp) represents each edge or triple by a bitmask. For each layer and allowed mask s, best[s] is the largest legal subset cardinality: if s contains no forbidden edge/triple, best[s]=popcount(s), else take max of best[s minus one point] over all points in s. Induction over numeric mask order proves this exact recurrence. Enumerate all assignments of the b paired positions to one orientation or the other (either endpoint may also be left unused by best). Sum exact best values on the allowed masks of both layers and maximize over assignments. This is the exact optimum of the relaxed constraints.

Replay C++20 with assertions/ordinary return-code checks enabled:

    g++ -O3 -std=c++20 sims/small_ordered65.cpp -o /tmp/small_ordered65
    /tmp/small_ordered65

    6 2288 PASS
    8 50115 PASS
    10 1132215 PASS
    12 5933550 PASS

For the first three n the loops exhaust nx=0..floor(n/2), b=0..nx, jx+jy≤4. For n=12 with jx=jy=4, max degree two implies nx,ny≥4; the loops exhaust nx=4..6 and every b. There is no heuristic pruning, floating arithmetic or search timeout. Selected vertices obey vertical exclusion, no blocked pair and no intact directed cycle, so they have the feasible reverse-topological execution of the ordered-overlap theorem.

## 3. Exclude k=53 and k=52

For k=53, n=10−2c and F=34. Combined charge bound F+J≤2r+N−a=38 gives J≤4. The small graph lemma yields M≥5−c. But R=158+24c and R+22M≤4k+44=256 imply M≤4−c, contradiction for c=0,1,2.

For k=52 the split has a_X=a_Y=1, d_X=d_Y=1, G_X=G_Y=22, V_X=V_Y=1, t_X=t_Y=1, H_X=H_Y=1, r_X=r_Y=3, F=32. Since sigma_X=sigma_Y=1 and P_u=0, the original failures force P_G=30 and S_X=S_Y=1; ALL 30 long lines are used by distinct G-primary charges, and all other lines are short. R=156 and 4k+44=252 force M≤4. But n=12 and 4M≥2n−J, so J≥8. The global combined budget F+J≤40 gives equality J=8. On each orientation only the singleton line (at most three combined charges) and the one d line (q*≥5, at most two short-line charges) can carry secondary/blocker charges; all q*=6 lines are either short or already carry their unique primary charge. Since each direction has one secondary charge, at most four blocker charges remain per orientation. Therefore the blocked graph has exactly four edges per layer. The n=12 small graph lemma gives M≥5, contradiction.

## 4. Exclude k=54 via partial triple revival

Here R=212+24c, n=4−2c, F=38, K=2r+N−a=38, hence no blocked edges at all, even if a triple is revived (retain F as original charge count; revived triple-extra sources cannot be blocker sources). Each orientation has two triples, one hosted and one unhosted, with at most one original secondary failure on the hosted triple. Since P_G≤30,P_u≤2, at least six secondary failures occur, so the two unhosted triples between them have at least four. Some has at least two; if the other has at most one, the former has three.

A partial revival is legal: omit a triple's two baseline swaps, costing at most 15 in weight 12C+13W. Every secondary-failed option on that triple passed the original primary test, so becomes legal. Any previously successful extra on it also passed the original primary test and remains legal. Each revived option has no extra G omission and improves weight by at least 12; an ordinary option improves by at least 11. In a single orientation there are no vertical conflicts and no blocked edges, and revived options have no outgoing dependency. Thus cycles among original options are the only obstruction, broken by removing one option per directed cycle, each of length≥3. Omitted baseline agreements are already accounted for by the 15 penalty; agreement survival follows the earlier ordered and revival proofs.

The permitted gain in weight is at most (4k+44−R)/2=24−12c. For c=2, choose two revived options from one unhosted triple, gain≥24−15=9>0. For c=1, if the two original successes lie in one layer choose both, gain≥22>12; otherwise choose the layer having two revived options and its one original success, gain≥11+24−15=20>12. For c=0, if four originals lie in one layer choose at least three, gain≥33>24. If split two/two, choose two originals and at least two revived on a layer, gain≥22+24−15=31>24. If split one/three, and the three-original layer has at least two revived options, choose two originals and two revived, same gain; otherwise the one-original layer has three revived options, gain≥11+36−15=32>24. Exhausts all splits. No blocked edge can reappear under partial revival by the same combined-charge proof with F counting the original failures. Contradiction.

## Conclusion

All seven mixed N=30 profiles are impossible, and the earlier all-double theorem already excludes N≤30 at every length. The 30-line hereditary subclass has the sharp bound at every k. Exact Python directional replay and C++ small-graph checks passed; this is not a full end-to-end Lean theorem. The upstream and current geometric claims need independent persistent review and external priority assessment. Remaining original question and N≥31 open.

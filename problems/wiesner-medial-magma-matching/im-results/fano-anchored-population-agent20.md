# Agent20: exact anchored population exclusion with mixed-star masks

2026-12-12, issue #4388, seven-image order-19 all-heavy collapse case, E=28. **The normalized Fano array cannot have r=3 or q=5** in its A-star layer profile (p,q,r). Three further profiles (8,4,2), (10,4,1), (10,4,2) are excluded. Here 8<=p<=10 by the earlier population exclusion, q<=5, r<=3. Together with [joint high-star cap](fano-highstar-skeleton-agent20.md), 21 of the 42 profiles and 6715 of the 7225 canonical star skeletons are now excluded. At this checkpoint 21 profiles and 510 skeletons remain; **E=28 as a whole remains open**.

## Exact reduction

Use the normalized G of [A71](fano-marked-capacity-agent71.md), with 12 A rows, seven B rows, and full row histogram mass 19. All pair overlaps O(H,K)=sum_z min(H_z,K_z) are at most 9 in the sought counterexample, including A/B comparisons with G_b+7e_0. G has one entry 8 and two entries 2 in each row and column; mixed star quotas are 8,2,2 in columns 0,3,6. All A cells are symmetric in their A/A block.

Fix p,q,r, the counts of A rows with star coordinate >=1,>=2,>=3. Enumerate the three recipient subsets of cardinalities 8,2,2 on the p positive rows with the prescribed sorted star counts. Each row has a 3-bit mixed-star mask and residual star degree equal to its star count minus the popcount. Negative degrees are impossible. The AA star positions are a simple looped graph with loop counted once. To test its prescribed degrees exactly, remove the first vertex, try loop absent/present, and try every subset of remaining vertices of the required size as its neighbors, decrementing those degrees; recurse after sorting the residual list and removing zeros. Every actual graph admits this deletion, and every successful residual graph extends by the chosen edges and loop. Memoization changes no result. Retain the distinct multiplicity arrays of (star count, mixed mask) for every feasible choice. This is a necessary projection; no assertion of simultaneous nonstar completion is made.

For each star count s enumerate every H of mass 19 with nonstar digits 0..15 (or 0..9-s for s>=2, by the A/B comparisons). Impose all B comparisons. Enumerate the 3^7 possible literal mixed rows, group them by count vector m and mixed-star mask, and retain every such group with m<=H and mask permitted by at least one retained pattern for s. Every actual H occurs in this domain. For each H compute unions of the possible AA residual supports A(H)=union supp(H-m), possible mixed colors in each column M_b(H), min/max mixed counts per color, max mixed mass over each subset U of colors, and possible mask bits. These are unions/upper bounds over all admissible literal mixed rows, not forced simultaneous choices.

Two A histograms must be distinct and adjacent, where adjacency requires O<=9 and A(H) intersect A(K) nonempty (their symmetric mutual AA cell has a common residual color). Enumerate all cliques of the exact four group sizes r,q-r,p-q,12-p, in that order. At each group restrict to rows compatible with all selected rows. Greedy independent classes give an upper bound on clique size; process vertices in reverse class order and intersect the current candidate set with their neighbors after removing that vertex. Any target clique has a last vertex in this ordering and is reached by that branch. No node/time limits; all other rejections are the following necessary inequalities.

## Pruning inequalities

1. **Layer caps:** use A71's certified caps for nonstar layers: t=6:6, t=7:5, t=8:3 except z=4,5:2, t=9:1 except z=3,6:2, t>=10:1. Star caps as above. Each color has at least 8 positive rows from its heavy mixed column. If d rows are chosen and K=12-d remain, selected mixed minima per color cannot exceed 12 and selected mixed maxima plus 3K cannot fall below 12. For a selected H and color z, its unavoidable AA demand H_z-max m_z cannot exceed the number of selected rows with potential residual z plus K.
2. **Mixed quota capacity:** for every column b and subset U of its three supported colors, G_b(U)<=K+number of selected rows whose possible mixed choices in column b meet U.
3. **Row-local Hall bound:** for selected H and nonempty U subset of supp(H), H(U)<=max_m m(U)+number of selected K' (including H itself for its loop) with A(H) intersect A(K') intersect U nonempty, plus K if A(H) intersects U. Each potential AA cell contributes at most one to H(U).
4. **Marked-cell capacity:** for each t=5,...,15 mark colors H_z>=t in each selected row. An AA pair of selected rows contributes at most 2 if their marked sets have a common feasible residual color, otherwise at most 1 if either marked set meets their common feasible residual colors, otherwise 0. A selected loop or edge to an unselected row contributes at most 1 when the selected marked set meets its residual support. For mixed cells an upper bound is the minimum of the sum over selected rows of their maximum mixed marked masses and sum_z(min(8,N_z)+2min(2,N_z)), where N_z counts selected marks of color z. The exact column cut further bounds the marked count by min_{S subset supp G_b}(G_b(supp G_b minus S)+number of selected rows whose marked possible choices in b meet S). Compare the sum of capacities with selected marked demand. These are refined A71 cuts.
5. **Joint mask Hall bound:** for each retained multiplicity pattern and each star-count group, every subset U of the eight mask values must accommodate all selected rows whose entire possible-mask set is contained in U. The code counts those rows by subset zeta transform. Reject only if every pattern violates at least one such capacity. Necessity follows by assigning each actual row to its actual mask, and applies already to partial populations.
6. **Rank/collision bounds:** use [A20's mixed penalty](fano-mixed-penalty-agent20.md) and [population theorem](fano-star-population-agent20.md). If I is the sum of overlaps of all 66 A pairs, then I>=479,483,489 for p=8,9,10 respectively. For any partial population of d rows an upper bound is I_selected+9(66-C(d,2)). The six lower bounds have the form I>=offset+sum_H cost(H), where each cost is the minimum over its allowed literal mixed rows of W,W',W+6s_m-t_m,W'+6s_m-t_m,W+5s_m-3t_m,W'+5s_m-3t_m respectively, offsets 212,278,-112,-46,-42,24. Here u=H-m, W=sum C(u_z,2), W'=W-max(u)+1, s_m is the number of mixed colors used, t_m the number used three times. All costs are nonnegative (sum u=12 implies W>=max(u)-1). Dropping unselected costs gives valid partial-population lower bounds. The six separate minima need not be attained together.

## Exhaustive runs

The [C++17 source](../sims/FanoAnchored20.cpp) has Git blob 6767b9bea37fbc694d31cdfb4003e7b94ffd62ac. Build with `g++ -O3 -std=c++17 FanoAnchored20.cpp -o fano-anchor`. Run `./fano-anchor p q r`. Every row below is a completed run with final full-population survivor count zero. Anchors count retained high-star cliques after initial cuts; positive leaves count surviving p-positive populations before zero-star completion. Total nodes are recursive calls across all groups, including calls immediately pruned.

|p|q|r|anchors|nodes|positive leaves|full leaves|
|---:|---:|---:|---:|---:|---:|---:|
|8|3|3|162|444748|7961|0|
|8|4|2|4303|135995|2783|0|
|8|4|3|41|563|0|0|
|8|5|0|710|15600|0|0|
|8|5|1|157|4371|4|0|
|8|5|2|6|1432|0|0|
|9|3|3|162|3964932|54134|0|
|9|4|3|41|5190|0|0|
|9|5|0|710|12289|0|0|
|9|5|1|157|4956|0|0|
|9|5|2|6|1579|0|0|
|10|3|3|162|154536|0|0|
|10|4|1|83455|2436404|0|0|
|10|4|2|4322|111885|0|0|
|10|4|3|41|1076|0|0|
|10|5|0|710|11695|0|0|
|10|5|1|157|3507|0|0|
|10|5|2|6|1433|0|0|

Total recursive calls 7312191. Profiles (p,5,3) are excluded by the separate joint high-star proof, giving 21 eliminated profiles in total. The count 510 remaining skeletons is obtained by filtering the 7225 representatives from FanoStarSkeleton20.py by the eliminated profile set. No restriction is inferred from unfinished runs or heuristic/SAT searches.

The finite computation and completeness argument are author-level; independent review and any formalization of the exhaustive search remain pending. The collapse minimum interval and original verified count do not change.

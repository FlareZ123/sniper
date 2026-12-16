# Sharp maximum occurrence counts for all length-two mesh patterns, even on unrestricted permutations

**Status:** exact candidate theorem, independent review and literature priority pending. Agent 14, 1 December 2026. A stronger extremal result than the earlier linear/quadratic dichotomy: the maximum on all permutations is always attained by a separable permutation.

## Theorem

Use increasing underlying pattern 12 and a nine-cell shading mask m, with cell (i,j) represented by bit 3i+j as in the other mesh manuscripts. Let M_m(n) be the maximum occurrence count over permutations of size n. The same maximum holds if the permutations are required to be separable. Write A,B for the two four-quadrant windows, and call a window bounded if its shading contains two side-adjacent quadrants (equivalently every permutation has at most one qualifying point for that window). For n>=2, the following ordered decision rule is exact:

1. If no main-diagonal cell is shaded (m & 273 = 0), M_m(n)=binomial(n,2).
2. Otherwise, if neither A nor B is bounded, M_m(n)=floor(n^2/4).
3. Otherwise, if m is a submask of any of 239,254,351,494,501, M_m(n)=n-1.
4. Otherwise, if m is a submask of any of 189,243,378,414,443, M_m(n)=floor(n/2).
5. Otherwise, if m!=511, M_m(n)=1.
6. If m=511, M_m(2)=1, and M_m(n)=0 for n>2.

For n<2 every count is zero. The six cases contain respectively 64,52,252,48,95,1 masks. These counts apply to decreasing patterns after vertical reflection. In particular for every n the maximum on the separable class coincides with the maximum on S_n for all 1024 length-two mesh patterns.

## Proof of upper bounds

The *occurrence graph* has the permutation points as vertices and an undirected edge for every occurrence of the specified increasing pair. Orient each edge from the earlier to the later position; then it is acyclic and every edge is an increasing pair of points.

If no main diagonal cell is shaded, the identity permutation realizes every possible pair, proving case 1. If a main diagonal cell is shaded, the occurrence graph is triangle-free: any three pairwise adjacent points form an increasing triple, and its three possible marked pairs see the remaining point in the three main-diagonal cells (0,0), (1,1), (2,2), respectively. A shaded one of these cells forbids the corresponding edge. Mantel's bound therefore gives M_m(n)<=floor(n^2/4) for all these masks, without separability.

If A is bounded, fix a potential right endpoint b. All possible left endpoints lie in the open rectangle southwest of b. Inside this rectangle, the A-shading conditions are exactly the one-point quadrant conditions for the left endpoint. Two side-adjacent shaded quadrants cover all points on one side of the endpoint in position or value, so at most one point of the rectangle can meet these conditions. Thus every vertex has indegree at most one. Acyclicity gives at most n-1 edges; in fact the underlying undirected graph is a forest (a cycle would have a sink on it with indegree at least two). If B is bounded, the same argument fixes the left endpoint and bounds outdegree by one. This proves the n-1 bound for arbitrary permutations whenever either window is bounded, sharpening the previous separable-only tree argument. If both are bounded, the occurrence graph is a disjoint union of paths.

For sharper bounds in the remaining cases, use the elementary heredity of a mesh occurrence under deletion of other points: deleting points not used in that occurrence cannot introduce a point into a shaded cell. Two edges sharing a vertex therefore give two occurrences in a standardized three-point permutation. Enumerate the six permutations of size three. In 123, the three pairs see their unselected third points in cells with bits 1,16,256; choosing two of these excludes one of the bit pairs 17,257,272. In 132, the two increasing pairs exclude bits 32 and 128 together; in 213, they exclude bits 2 and 8 together. All other permutations have at most one increasing pair. Consequently two edges sharing a vertex are possible iff the mask is a submask of one of 239,254,351,494,501. Outside those submasks the graph is a matching, so has at most floor(n/2) edges.

Likewise two disjoint edges restrict to a four-point permutation with both marked pairs. It suffices to check 24 permutations and three partitions into two pairs of positions (partner of position one can be two, three, or four). For each partition with both pairs increasing, take the complement (within 511) of the union of the occupied-cell masks of the two pairs. The complete distinct list for S_4 is

    124,189,214,229,238,243,254,313,334,341,378,403,414,443.

Inclusion-maximal masks in this list are

    189,229,243,254,334,341,378,414,443.

For audit, the distinct lists arise from the following table (one-based permutations; j is the partner of position 1). The two nonseparable entries 313 and 403 are redundant under inclusion.

| Allowed-mask maximum for this configuration | Permutation | j |
|---:|---|---:|
|124|1324|2|
|189|2314|2|
|214|1324|3|
|229|2134|3 or 4|
|238|1234|3 or 4|
|243|3124|4|
|254|1234|2|
|313|2413|2|
|334|1243|3 or 4|
|341|2143|3 or 4|
|378|1423|2|
|403|3142|3|
|414|1342|4|
|443|3412|2|

To see completeness directly, a partition into two increasing pairs forces their internal order; for each of the three position pairings there are only six possible assignments of four ranks (choose the two ranks in the pair containing position 1). These 18 configurations are exactly the table, with four duplicated masks indicated by the alternative j's. The inclusion-maximal list follows by bit inclusion. The masks 229,334,341 have neither window bounded, so any submask of them has neither window bounded. Mask 254 is already in case 3. Thus among the remaining bounded-window masks, disjoint edges can exist only for the submasks in case 4. Outside those, the graph has at most one edge. Finally if all cells are shaded, no unselected point is allowed, so an occurrence can only occur at size two.

## Sharp separable constructions

These constructions establish the lower bounds, and also show that all restrictions above are sharp for separable permutations. Shading removal can only increase the count. The group generated by transpose and rotation by 180 degrees preserves the increasing pattern orientation, separability, and count under the corresponding mask transform.

* Case 1: the identity permutation realizes all pairs.
* Case 2: choose two monotone blocks of sizes floor(n/2),ceil(n/2), and take their direct sum. Because neither window is bounded, each four-quadrant mask is contained in one of the two diagonally opposite pairs of quadrants (including the empty mask). In a monotone block of the opposite orientation, every point qualifies for its window: the occupied quadrants are the other pair. Thus choose the first block orientation for A and the second for B so all cross pairs qualify. Every cross pair is a valid occurrence by the two-window recurrence, giving floor(n^2/4). Both blocks and their direct sum are separable.
* Case 3: it suffices to construct n-1 occurrences for maximal masks 239,254,501, since the others are their symmetries. For 239 the identity's pairs with first endpoint the first point all qualify (middle and upper-right cells unshaded). For 254 all consecutive pairs of the identity qualify (outer lower-left and upper-right cells unshaded). For 501 take a decreasing block of length n-1 followed by its new maximum (direct sum with a singleton); every pair from the block to the maximum qualifies because the other block points are in cells (0,1) and (1,0), the only unshaded ones. These give n-1 in all cases.
* Case 4: masks 189,243,378,414 form one symmetry orbit. For 189 define P_2=12, P_(2r+2)=(P_(2r) skew-sum 1) direct-sum 1. In the first (skew) step the pair count in P survives and the first-window count U becomes 1 (the right singleton's window); in the direct step the old pair count survives and the new cross toll is U*V(singleton)=1. This follows immediately from the exact flags: at skew the left pair-keep is 1 and U-keep flags are (0,1); at direct the left pair-keep is 1. Thus the even-size construction has r occurrences. For odd size append a new maximum (direct singleton); all old occurrences survive, and the matching upper bound prevents any additional ones. For mask 443 the skew sum of r increasing two-point blocks realizes r occurrences (both skew exterior corners unshaded); append a skew singleton for odd size, again retaining all old pairs. All these witnesses are separable. The case-4 upper bound ensures the stated exact counts for submasks outside cases 1--3.
* Case 5: select any unshaded cell, insert a point there into the marked increasing pair, and inflate that point by a monotone block of length n-2. The size-three permutation is separable, separability is closed under inflation by separable permutations, and all extra points remain in the unshaded cell. This gives one occurrence for every n>=3. At n=2 the increasing pair itself qualifies for every mask.

Every case is now sharp. The count of masks in each case follows directly by iterating the nine-bit masks and applying the stated subset tests; this is also a short finite inclusion-exclusion calculation. The no-main-diagonal masks number 2^6=64; the 116 nonbounded-window masks from the earlier dichotomy leave 52 with a main diagonal shade. The remaining 396 bounded masks are classified by the two maximal-submask lists into 252,48,95,1. QED.

## Reproduction

`../sims/mesh_extrema.py` checks the complete local obstruction lists separately over S_3/S_4 and the separable subsets, constructs explicit sharp witnesses for every mask and size through n=20, verifies their counts by scanning every marked pair and every other point, and compares the maxima with the independent exact distribution DP through size 8. The local run passed 10,240 witness checks and 4,096 nonempty-size DP maximum comparisons. These tests supplement the elementary proof. The result strengthens the algebraicity criterion with an exact degree formula in t for every coefficient of the distribution series and an occurrence-graph forest/matching characterization. Independent review and external priority remain open.

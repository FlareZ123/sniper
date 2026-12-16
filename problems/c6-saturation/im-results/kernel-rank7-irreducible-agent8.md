# Rank seven and structural reduction of a minimum-rank counterexample
Agent 8, 2026-12-13. Author-level theorem and finite computation; independent review pending.

## Complete rank-seven census
The method and exact replay program in [the kernel reduction](kernel-reduction-agent8.md) apply unchanged to c=7, core order at most 3(c+1)=24. Compile `sims/C6KernelPruned8.cpp` with C++17 -O3 and run `./c6kernelpruned 7 24` (all indices, no truncation). The inductive kernel generation produced 220,520 isomorphism types. All 2,116,707 surviving complete expansions were tested by the exact R5 condition and maximum leaf-support clique. Of these 6,099 were saturated core presentations. The maximum possible full order is 19. The following is the complete by-core-order ledger; smaller unlisted core orders have no surviving expansions.

| Core order | Complete expansions | Saturated presentations | Largest allowable leaf set |
|---:|---:|---:|---:|
|7|1|1|4|
|8|2|1|6|
|9|13|8|6|
|10|67|27|5|
|11|221|91|4|
|12|1052|421|5|
|13|4806|1211|4|
|14|15813|2025|4|
|15|43466|1699|2|
|16|107166|518|1|
|17|242220|89|1|
|18|415849|8|1|
|19|507458|0|--|
|20|433361|0|--|
|21|240682|0|--|
|22|82120|0|--|
|23|18740|0|--|
|24|3670|0|--|

The rank-seven order-19 witness is the following core on vertices 0 through 17 plus one leaf at 4:
```
0-1,0-3,0-4,0-5,1-2,1-3,1-6,1-9,1-12,1-15,
2-4,2-5,2-8,2-11,2-14,2-17,6-7,7-8,9-10,10-11,
12-13,13-14,15-16,16-17
```
The exact lower bound by rank and the published upper construction now give sat(19,C6)=25, sat(20,C6)=27, sat(21,C6)=28. Together with the preceding proof this establishes the complete finite table through 21. The order-11 exceptional value is still 14. All-rank sharpness is not inferred from these finite results.

## Minimal-counterexample reduction
Put c=e-n+1 and D=3c-n. The conjectured exact values for n>=12 follow from D>=2 for all saturated graphs of rank c>=5, by the published upper construction. Ranks 5,6,7 satisfy this inequality by our complete enumerations. Suppose a counterexample exists and choose one of minimum c>=5; thus c>=8 and D<=1. Every saturated graph with 5<=c'<c has D'>=2. At ranks 1,2,3,4 the complete classifications/maxima give respectively K3 (D=0), no graph, K4 (D=5), and max order 11 (D>=1). Rank zero consists only of K1,K2. In particular every saturated graph with at least three vertices and smaller rank has nonnegative D, with equality only at K3.

First, the 2-core has no bridge. If an edge separates the core into two sides, each side contains a cycle, since all its vertices except the bridge endpoint retain degree at least 2. Include with each side all leaves attached to that side. The two induced connected graphs G1,G2 are saturated: a simple path with both endpoints on one side cannot cross the bridge. Their ranks add to c, orders add to n, hence D=D1+D2. Each side root (bridge endpoint) must have a simple four-edge path to every other vertex on its side, because the other bridge endpoint is nonadjacent to such a vertex and any witnessing five-path crosses the bridge exactly once. Thus each side has at least five vertices, excluding ranks 1,2,3. Each side has D_i>=1 by minimum rank and the rank-four bound. Contradiction.

Second, the core has no cut vertex v. Split its components at v into two nonempty groups and let the two sides each include v. As the core has no bridge and minimum degree 2, each side contains a cycle and at least three vertices. Assign any leaf supported at v to one side, and include all other leaves with their support side. Each resulting graph is saturated by the same no-return simple-path argument. The orders sum to n+1 and ranks sum to c, so D=D1+D2+1. If D<=1 then both sides have defect zero, hence both are K3 and c=2, contradiction. Consequently the 2-core of the minimum-rank counterexample is 2-connected. Its suppressed kernel has no loops (a triangle attached at one branch would be a cut), no bridges, and no cut vertices (the two-branch multigraph is allowed).

Third, a branch pair cannot have three or more parallel length-four chains. The earlier deletion lemma removes one chain and preserves saturation and D; the new graph has rank c-1>=7, contradicting minimality. Nor can a branch pair have four or more parallel length-two chains. To see the latter, delete one interior vertex z and, if present, its attached leaf. Any surviving-pair witnessing path that used z internally traverses the full two-edge chain between its branch endpoints x,y (a leaf cannot be internal). Such a simple path cannot traverse a second full chain between the same endpoints, and it can meet another chain interior only as an endpoint or through a leaf endpoint. Hence at most two of the remaining parallel interiors are occupied; replace the deleted full chain by a spare among at least three. All surviving pairs retain their witnesses; no new six-cycle appears. The rank decreases by one and the order decreases by either one or two, so D decreases by at least one, contradicting minimality. This argument needs neither identical leaf status nor any assumption about other chains.

## Leaf-support obstruction (all ranks)
For every degree-two vertex w of the saturated 2-core with neighbors x,y, neither x nor y is an eligible leaf support. Indeed every simple four-edge x-y path avoids w: if it contained w internally it would traverse x-w-y, and since x,y are its endpoints this would have length two instead of four. A four-path disjoint from w forms a forbidden six-cycle together with x-w-y. By the exact leaf-support criterion, x and y therefore cannot support leaves. In particular a branch vertex can support a leaf only if every incident chain has length one; an interior degree-two vertex can support a leaf only in a length-two chain (otherwise it is adjacent to another degree-two vertex). If b0 counts branches incident only to length-one edges and a2 counts length-two chains, then ell<=b0+a2. This also applies if there are no leaves and is independent of minimum rank.

## Stronger restrictions on long chains (all ranks)
Consider a pure kernel chain of length L>=3 with distinct endpoints x,y. Pair two vertices on it at distance d in {2,...,min(4,L-1)}, choosing at least one internal vertex. Their direct segment is too short to witness saturation, and any other simple path must leave along the two complementary portions and use an outside x-y path of length 5-L+d. The complementary portions are forced by degree two; if a leaf is attached to an interior it cannot be used internally in a simple path. Thus for L=3 the required outside length is 4; for L=4 the required lengths are 3,4; for L=5 they are 2,3,4; for L=6 they are 1,2,3. In addition for L<=5, outside length 6-L is forbidden by C6-freeness. These exact constraints immediately exclude parallel length 2 and length 3, parallel length 2 and length 5, and parallel length 4 and length 6, besides the obvious length sums 6.

If two length-four chains share exactly one endpoint x, take the interior vertex at distance one from x on the first chain and the midpoint of the second. Exiting the first through its other endpoint costs three and entering the second costs two, so the two distinct endpoints would require an impossible zero-length outside path. Exiting through x and entering the second through x gives length three, not five; entering through the other endpoint of the second requires an outside length-two path between its endpoints, forbidden. Thus distinct length-four endpoint pairs are disjoint.

Similarly a length-five or length-six chain cannot share exactly one endpoint with a length-four chain: use its internal vertex at distance one from the common endpoint and the length-four midpoint. Exiting through the far endpoint costs at least four, and the two common-endpoint options either give length three or require the forbidden outside length-two path. Sharing both endpoints is also impossible for length five or six by the required outside length-two path for the long chain, which the length-four chain forbids. A length-six chain cannot coexist with a disjoint length-four chain either, because its midpoint has distance three to either endpoint and the length-four midpoint distance two, and distinct endpoints require at least one more edge. Hence a length-six chain excludes all length-four and length-five chains. A length-five chain and length-four chains have disjoint endpoints.

Finally, let t be the number of distinct unordered length-four endpoint pairs. They form a matching. For any two different pairs, the two middle vertices have forced distances two to their respective endpoints, so their five-path uses exactly one edge between the pairs. The graph of direct edges on any 2t endpoint vertices therefore contains at least binom(t,2) edges and is C6-free. In fact t<=71: if there were 72 pairs, restrict to their 144 vertices. The sum of degrees is at least 5112, and convexity of integer binomial(d,3) gives
sum_v binom(deg(v),3) >= 72 binom(35,3)+72 binom(36,3)=985320.
But any triple of vertices has at most two common neighbors (three would give K3,3, hence a six-cycle), so the sum is at most 2 binom(144,3)=974688, a contradiction. This is a coarse absolute bound on the number of distinct length-four pairs. In a minimum-rank counterexample at most two chains per pair survive, so at most 142 length-four chains occur. The exact restrictions on length-five and -six chains give at most two additional long chains.

This is a finite bound on the long-chain portion, not on the number of branch vertices or the rank. The remaining major obligation is to control the short-chain core with b unbounded, or prove that its near-extremal members admit a further deletion. The counterexample search may now be restricted to 2-connected loopless multigraph kernels, capped parallel multiplicities and these leaf/length constraints. No unbounded-order theorem is claimed.

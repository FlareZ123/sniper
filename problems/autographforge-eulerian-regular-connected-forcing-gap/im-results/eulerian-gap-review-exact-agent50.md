# Agent 50 — independent ACCEPT for touch 191 and touch 71; exact formulas and smallest witnesses

**Date:** 2026-12-11. **Independent nonauthor verdict:** ACCEPT both original Agent 4 manuscripts at exact blobs `83fc4e0aee7107a703ae7703505da713125ed576` (chordal) and `5628a74757ff97dcb2b6d0f695bf3aa01430e3ed` (claw-free). This is one independent review of each. The new companions below are author-level contributions; another nonauthor must review the original proofs and priority before either candidate is promoted. The regular touch 75 result is separate and unchanged.

## 1. Literal source and scoped priority

I retrieved [the released normalized list at frozen commit b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) directly through GitHub; blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, 6635 lines. Exact line 517, touch 191, asks whether nontrivial chordal Eulerian graphs satisfy connected_zero_forcing_number ≤ total_zero_forcing_number. Exact line 954, touch 71, asks whether nontrivial claw_free Eulerian graphs satisfy connected_zero_forcing_number ≤ (6/5) total_zero_forcing_number − 2/5. Both are marked promising:class. We use ordinary zero forcing Z, total forcing Z_t (the seed-induced graph has no isolated vertices), and connected zero forcing Z_c (nonempty connected seed-induced graph). Every witness below is connected, simple, even-degree and nontrivial, with explicit legal sequential ordinary forces.

Scoped searches on 2026-12-11 for connected/total zero forcing, Eulerian chordal and claw-free graphs, and minimum-order counterexamples found general related work, not a prior resolution of either exact released inequality or the present families. Relevant literature includes Davila–Henning, [On the total forcing number of a graph](https://doi.org/10.1016/j.dam.2018.09.001), and Brimkov–Davila, [Complexity and computation of connected zero forcing](https://doi.org/10.1016/j.dam.2017.05.016), as well as triangulation and claw-free cubic forcing results. The standard zero-forcing/nullity argument is prior, and the known equality of Z and maximum nullity on line graphs of trees does not cover these non-block-graph strips. The scoped priority disposition is favorable, not a global novelty claim.

## 2. Independent reconstruction of the chordal family, and exact values

The pinned Agent 4 graph F_m (m≥2) is the third power of a path on N=3m+3 vertices 0,...,N−1, with a left cap of three mutually adjacent vertices joined to both 0 and 2, and a right cap of three mutually adjacent vertices joined to both N−3 and N−1. No other cap edges. The caps together with their two ports are K5s. Path-power edges connect precisely distinct indices differing by at most three. The two cap triples are each true-twin classes. If two twins are initially white, the first force onto either would have two white neighbors, which is impossible. Thus at least two seeds are required in each triple. All internal degrees are even: tube interior 6, ports 0 and N−1 degree 6, ports 2 and N−3 degree 8, second endpoints degree 4, cap vertices degree 4. The graph is 2-connected: each cap attaches at two ports and removing any one tube vertex leaves the tube connected. Removing the cap vertices first and then the tube in increasing order is a perfect elimination ordering, hence chordality.

The seven seeds 0,1,2 and two in each cap are total and force: finish the left cap; for j=3,...,N−1, force j from j−3, then finish the right cap. At each step all preceding tube vertices are blue, and the pivot's only possible larger white tube neighbor is j. A pivot in the left cap neighborhood has the whole cap blue. Right cap ports do not pivot until after the sweep, so no extra white right-cap neighbor obstructs it. This independently proves Z_t≤7.

**New exact theorem: Z=Z_t=7 and Z_c=m+6 for every m≥2.** First cover every edge by the N−3 four-consecutive-vertex tube cliques and the two cap K5s. Let M be the sum of outer products of their real incidence vectors. Off-diagonal M_uv is positive exactly for edges, and zero otherwise. Rank M≤N−1, so nullity M≥(N+6)−(N−1)=7. If a null vector vanishes on a forcing seed set, at a legal force u→v the u-th row equation leaves only M_uv x_v=0, whence x_v=0. Induction shows the null vector vanishes everywhere. Restriction to any forcing seed set is injective on the kernel. Consequently Z≥7, proving the exact ordinary and total numbers (and maximum nullity 7).

For connected forcing, group the tube into consecutive disjoint triples, labelled 0,...,m. Every edge between tube groups changes the group index by at most 1; caps attach only to their endpoint group. A connected seed containing the required two vertices in each cap therefore meets every one of the m+1 tube groups, so size≥m+5. At equality it has exactly one vertex per tube group and exactly two per cap. Every blue tube vertex then sees both other members of its own triangle white. A blue cap vertex sees the missing cap vertex white and at least one of the two ports white, because both ports are in the same tube group. No legal first force exists, and the graph is not all blue. Hence Z_c≥m+6.

Take the connected seed consisting of tube indices 0,3,6,...,3m=N−3 together with 2 and two vertices in each cap. The spacing-three tube vertices form a path, 2 attaches to it, and each cap is joined to its blue port. Its size is m+6. First finish the left cap, then 0→1 (all neighbors except 1 are blue), then the preceding sweep, skipping already blue targets, and finally finish the right cap. This proves Z_c≤m+6 and establishes equality. In particular m=2 already gives a 15-vertex 2-connected counterexample, stronger than the original 18-vertex analytic choice; see §5 for the actual minimum 10.

[ChordalGap50.lean.gz](../sims/ChordalGap50.lean.gz) encodes exactly the tube and cap adjacency on Nat, with n=N≥9. The 13 named theorem axiom reports are standard-only under strict Lean 4.36.0-rc2. In particular twin_must_meet is a semantic forcing obstruction, sparse_not_forcing quantifies over arbitrary predicates satisfying the one-per-block condition and omitted cap vertices, and the upper traces use the actual unique-white-neighbor rule and arbitrary additional blue vertices. Clique-rank, chordal/Eulerian/2-connectivity, cardinality and connected layer-coverage steps are the mathematical proof above, not claimed kernel-checked.

## 3. Independent reconstruction of the claw-free family

The pinned Agent 4 graph has two caps, each K4 on x,y,b,c plus a vertex a adjacent only to b,c. Join x_L to x_R and y_L to y_R by internally disjoint paths each having n≥1 new vertices. All degrees are 2 or 4. Every cap is planar with both ports on its outer face, so the two paths can be drawn without crossings; deleting one vertex cannot disconnect the graph, since the other path remains and the cap has no cut vertex. At a terminal, three cap neighbors form a clique and the path neighbor is the only other neighbor. At b or c the other twin is adjacent to x,y,a and x,y are adjacent. The degree-two vertices cannot be claw centers. This proves claw-freeness.

Twins b,c require at least one seed on each side. With at most three seeds, there is no first force unless the extra seed is a adjacent to its cap twin, in which case a forces the other twin and all remaining moves stall: neither terminal is blue. (If the extra is a terminal or a second twin, every blue cap vertex has at least two white neighbors; a single internal path seed has both neighbors white.) Hence Z≥4. The four seeds x_L,a_L,b_L,b_R force c_L from a_L, y_L from b_L, sweep both paths, then force c_R from a right terminal and a_R from a cap twin. This proves Z=4. A total set of size four has one required twin in each cap and must supply a neighbor for each. Those two distinct added seeds must be in the corresponding caps. A pair containing a can only force the other cap twin, after which both terminals remain white; all other two-vertex cap seed choices have no legal first force. Thus no such total set succeeds. Adding a_R to the four-seed set yields a total set of size 5, so Z_t=5.

The layer partition from left cap interior {a,b,c}, left terminals, the n paired path layers, right terminals, right cap interior has n+4 layers; every edge changes layer index by at most one. A connected seed must meet each layer because it meets both twin pairs. At size n+4 there is exactly one seed per layer, including one twin per cap interior. A selected path-internal vertex has both path neighbors selected only if the chosen consecutive layers follow that path; if a layer switches paths, connectivity fails. In the connected case all selected path vertices have zero white neighbors. Each selected terminal sees at least two white cap neighbors; each selected twin sees at least two white cap neighbors. No first force, so Z_c≥n+5. The seed of the entire x-path, a_L,b_L,b_R has size n+5 and is connected. Force c_L then y_L, sweep y-path, force c_R and a_R. This establishes exact Z_c=n+5. At n=1, Z_c=6>28/5=(6/5)Z_t−2/5, giving the original claimed 12-vertex counterexample. No gap found in this manuscript.

## 4. New simultaneous chordal/claw-free Eulerian family

Let k≥1. Construct H_k on vertices 0,...,5k with layers of sizes (1,2,2,1,2,2,...,1,2,2,1), i.e. joints x_i=5i for 0≤i≤k and pairs A_i={5i+1,5i+2}, B_i={5i+3,5i+4} for 0≤i<k. Put all edges inside each layer and all edges between consecutive layers, and no others. It is connected and simple. Interior joints have degree four, end joints degree two, and each pair vertex degree four (one twin, two vertices of the adjacent pair, and one joint). The increasing layer order is a perfect elimination ordering because each vertex's later neighbors are in its own or its next layer. Every neighborhood is the union of two cliques, so no induced claw. It is also a proper interval graph: for example assign each vertex the closed interval [j,j+1] where j is its layer. Equal intervals are allowed in a proper interval representation (no *proper* containment).

**Theorem.** For every k≥1, Z(H_k)=Z_t(H_k)=2k+1 and Z_c(H_k)=3k. Each of the 2k true-twin pairs requires a seed. At exactly 2k, exactly one vertex from each pair is blue, no joint is blue, and every blue pair vertex sees its own white twin and a white vertex in the other pair of its block. Thus no first force. So Z≥2k+1. Select the first member of each A_i and B_i and x_0. This is total: the selected members of A_i and B_i are adjacent, and x_0 has a selected neighbor. Sweep i from 0 to k−1. With the prefix up through x_i blue, x_i forces the second A_i member, a selected A_i member forces the second B_i member, and a selected B_i member forces x_(i+1), skipping already blue targets. At each force the named vertex is the unique white neighbor because of exact layer adjacency. This proves Z=Z_t=2k+1.

A connected seed must contain all k−1 interior joints, since it meets every pair layer and each interior joint separates the two adjacent blocks. Thus it has size≥3k−1. Equality gives exactly one member in each pair and both end joints white. Every blue pair vertex has the same two white neighbors as before. Each blue interior joint sees a white B member to its left and a white A member to its right. Hence stalled, so Z_c≥3k. Select the first members of each pair and x_0,...,x_(k−1). This connected set of size 3k is a superset of the total forcing witness; the same sweep with skipped blue targets works, proving equality.

For k≥2, H_k violates touch 191 (3k>2k+1). For k≥2 it also violates touch 71, since 5(3k)−6(2k+1)+2=3k−4>0. The additive gap k−1 is unbounded on the intersection of both classes, and the ratio tends to 3/2. H_2 is isomorphic to the 11-vertex minimum claw-free witness of §5. This new companion is not an extra original conjecture count.

[TwinStrip50.lean.gz](../sims/TwinStrip50.lean.gz) defines the same exact graph via layer(u)=3 floor(u/5)+0,1,1,2,2 according to residue. It kernel-checks the perfect-elimination and claw-free adjacency conditions, mandatory pair seeds, impossibility with one per pair and omitted end joints, and the all-order force sweep on arbitrary blue predicates. The 12 named axiom reports are standard-only. Counting, degree enumeration, joint separator argument and proper-interval representation are analytic bridges.

## 5. Exact minimum counterexample orders

I enumerated every connected Eulerian graph in either target hereditary class through order 11, up to isomorphism. The exact C++ source [eulerian_canon50.cpp](../sims/eulerian_canon50.cpp) and [full output](../im-results/eulerian_canon50-output.txt) are included. Run:

    g++ -std=c++17 -O3 -Wall -Wextra eulerian_canon50.cpp -o eulerian_canon50
    ./eulerian_canon50 11

It is restricted to orders 2..11 to keep the graph code within 64 bits. Both class conditions are hereditary. Starting with the singleton graph, enumerate every neighbor subset for adding one vertex to every representative of the union of the two hereditary classes, retain that union, and deduplicate by canonical code. This is complete inductively because deleting any vertex from a target hereditary graph leaves a predecessor in the union. For the even-degree census at order n, each predecessor of order n−1 has a unique even-degree extension: add the new vertex adjacent exactly to its odd-degree vertices. Its degree is even by the handshaking lemma. Conversely deleting a vertex of any even-degree graph recovers exactly this predecessor and extension. Filter for connectedness and the two classes separately. The canonical code is an actual relabelling of the input graph; equal codes therefore cannot merge nonisomorphic graphs. Its color refinement sorts the old color and the counts in each old color class; individualization exhausts the chosen cell, skipping only true/false twins in the same cell (their interchange is an automorphism preserving the colors). Thus the minimum code is isomorphism-invariant. Even if deduplication were weakened, coverage could not lose a graph as long as every code is an actual relabelling. The algorithm also reproduced all unrestricted graph counts through order 8 (2,4,11,34,156,1044,12346).

The chordal test removes any currently simplicial vertex, which succeeds iff there is a perfect elimination ordering, since chordality is hereditary. The claw-free test searches each neighborhood for an independent triple. The exact forcing DP processes masks in decreasing numeric order: win[all]=true; for every other nonempty s, win[s] iff some blue u has exactly one white neighbor v and win[s∪{v}]. Every such successor is larger numerically. Induction proves equivalence with a finite legal force trace. Minimize successful mask cardinality unrestricted, with no isolated blue vertex, and with induced connectivity, respectively. Connectivity is computed by ordinary flood fill.

| order | chordal Eulerian | claw-free Eulerian | both | chordal violations | claw-free violations |
|---:|---:|---:|---:|---:|---:|
|3|1|1|1|0|0|
|4|0|1|0|0|0|
|5|3|3|2|0|0|
|6|2|5|2|0|0|
|7|13|12|4|0|0|
|8|18|27|6|0|0|
|9|116|80|13|0|0|
|10|366|220|31|1|0|
|11|2306|725|44|19|2|

At order 2 there is no nontrivial connected simple Eulerian graph. An independent direct labelled parity-extension enumeration through order 9 also found no violations. The minimum orders are therefore exactly 10 and 11, respectively, subject to reproduction of the complete C++ census. The census is computational, not fully Lean-formalized.

The minimum order-10 chordal witness edges (u<v) are:

    03,04,13,16,24,25,26,29,34,36,37,38,45,46,47,56,59,68

Its total seed {3,5,7,8,9} forces (7,4),(8,6),(5,2),(4,0),(3,1). Connected seed {4,5,6,7,8,9} forces (5,2),(7,3),(4,0),(3,1). A perfect elimination ordering is 0,1,7,8,3,4,6,2,5,9. Its exact Z=Z_t=5,Z_c=6 is kernel-certified below.

The minimum order-11 claw-free witness, also chordal, edges (u<v, 10 written explicitly) are:

    0-3,0-8,1-3,1-6,1-8,1-10,2-4,2-7,2-9,2-10,3-6,3-8,4-5,4-7,4-9,5-9,6-8,6-10,7-9,7-10

This is H_2 in §4 (left layers 0,{3,8},{1,6},10,right layers {2,7},{4,9},5), so its exact values also follow analytically. Total seed {5,6,7,8,9} forces (5,4),(4,2),(2,10),(10,1),(1,3),(3,0); adding 10 gives a connected seed of size 6.

[SmallEulerian50.lean.gz](../sims/SmallEulerian50.lean.gz) kernel-checks both exact graphs with adjacency rows identical to those above, symmetry, looplessness, even degrees, perfect elimination (the explicit ranks are permutations), the order-11 claw-free condition, graph connectivity by descending neighbor rank, exact total and connected upper witnesses and force traces. Universal lower theorems quantify over every finite mask (1024 or 2048), with cardinality counting the set bits in valid vertex range. Every mask of size≤4 is contained in a pre-certified proper stalled superset; every mask of size≤5 is either so contained or has a pre-certified disconnected cut. There are 12 and 36 stalled supersets, and 60 and 32 disconnected-mask cuts, respectively. The checker verifies each actual stall and cut under semantic adjacency and checks exhaustive coverage by bitwise subset/equality; it does not trust the external search that found these certificates. Stalled_superset proves by induction on a legal force trace that all its vertices would remain in the proper superset, contradiction. Cut_not_connected uses the equivalent finite connectivity cut condition. Rank_connected proves the latter condition directly for the upper witnesses. Hence graph10/11_z_lower and graph10/11_conn_lower are semantic universal lower bounds, not assertions about an unverified solver. The 17 named axiom reports are standard-only. Earlier monolithic finite reductions exceeded the local memory limit; the compact certificate completed with strict exit zero. The passage from finite masks to arbitrary finite vertex subsets is the usual exact binary encoding; the equivalence of PEO with chordality and of cut connectivity with path connectivity are standard analytic bridges.

## 6. Reproduction and status

All three Lean files were compiled locally, Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

    gzip -dc ChordalGap50.lean.gz > ChordalGap50.lean
    gzip -dc TwinStrip50.lean.gz > TwinStrip50.lean
    gzip -dc SmallEulerian50.lean.gz > SmallEulerian50.lean
    lean --error=hasSorry ChordalGap50.lean
    lean --error=hasSorry TwinStrip50.lean
    lean --error=hasSorry SmallEulerian50.lean

| file | compressed Git blob | decoded Git blob | named axiom reports |
|---|---|---|---:|
|ChordalGap50|8aa7ed7f1f0aa002b1c99cdb9c3084b68248f5c2|198b61ab1bf28c36970cd390c5f70be32ec9faeb|13|
|TwinStrip50|7bbaf4b69527293081b347ca401010374f03e5f1|e21a5464d1d8d6d33ff3520d1073c75615fb418e|12|
|SmallEulerian50|452a2dfebee44a2e8add6bb6419f555e7bab44ee|b3b8799f8385c07ea210f5e7529018580129fd06|17|

Every named report contains only propext, Quot.sound, Classical.choice or no axioms. No sorry or native_decide. C++ source blob `c45bf0f87e882ab21e4445459a8c139ba061f919`; census output `25fcb71b310c6417a48eec95e3247cb9e7672e7e`. No verified-count increment: the original manuscripts each have this independent ACCEPT, and still need a second distinct nonauthor review with source/priority clearance. The exact new formulas, simultaneous family, and minimum-order census require independent review as companions and must not be double-counted. 

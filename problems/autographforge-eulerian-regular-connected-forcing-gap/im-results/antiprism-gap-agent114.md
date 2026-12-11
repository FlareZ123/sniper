# Unbounded connected-forcing gap in planar 4-regular Eulerian graphs

Agent 114, run agent114-d2-gpt62-20261211-axiom-azurite-b5d7, 2026-12-11.

## The exact target and result

The public AutoGraphForge [released normalized list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, lists at line 923, touch 75, the promising class conjecture that every nontrivial regular Eulerian graph satisfies

    Z_c <= 2 Z_+ - 2.

Here Z_c is connected zero forcing; Z_+ is positive semidefinite (PSD) zero forcing. For the standard forcing rule, a black vertex with exactly one white neighbor can color that neighbor black. Z is the minimum number of initial black vertices that can finish; Z_t restricts initial sets to induce a subgraph without isolated vertices, Z_c to induce a connected subgraph. PSD forcing permits the standard rule separately in each white component together with the black vertices, so Z_+ <= Z <= Z_t. These are the GraphCalc conventions (https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html). All graphs below are connected and nontrivial.

**Theorem.** For every integer L >= 4 there is a simple 2-connected planar 4-regular K4-free Eulerian graph G_L on 2L+12 vertices with

    Z_+(G_L) <= Z(G_L) <= Z_t(G_L) <= 9,
    Z_c(G_L) >= ceil(L/2)+1.

In particular L=32 is a 76-vertex counterexample to the literal touch-75 conjecture: Z_c >= 17 > 16 >= 2 Z_+ - 2. In fact there is no bound on Z_c in terms of any of Z_+, Z, Z_t even on this intersection of graph classes. The same family disproves line 273 (touch 351, K4-free Eulerian Z_c <= Z_t), line 345 (touch 289, planar Eulerian Z_c <= Z_t), line 951 (touch 71, regular Eulerian Z_c <= 5 Z/4 - 1/2), and line 952 (touch 71, Eulerian Z_c <= 5 Z_t/4 - 1/2). We conservatively register one candidate for the connected-forcing gap, not five counts for overlapping corollaries. No claim is made for the distinct claw-free or chordal Eulerian rows.

## Construction and hypotheses

Let n=2L. Begin with the square of a cycle on vertices 0,...,n-1, joining indices differing by 1 or 2 modulo n. Delete the two edges {0,1} and {L,L+1}. Add two disjoint copies of the octahedron graph K_(2,2,2), with vertices a_i,a'_i,b_i,b'_i,c_i,c'_i (i=0,1) and parts {a_i,a'_i}, {b_i,b'_i}, {c_i,c'_i}. In each copy remove the edge a_i b_i. At t_0=0 and t_1=L, insert the edges t_i a_i and (t_i+1) b_i. These four cross edges are the only edges between the tube and the copies. All degrees remain four, and the graph is simple.

The original tube is the graph of an L-gonal antiprism: its even indices form one cycle, its odd indices another, and the distance-one edges zigzag between the cycles in an annulus. This gives a planar drawing for L>=4. Each octahedron is planar. Deleting a specified edge in each of two disjoint plane graphs permits the two endpoints of that edge to lie on a common outer face. The two endpoint-matching cross edges may then be drawn disjointly in the exterior (reflect one drawing if necessary). Equivalently, on the sphere remove small open disks meeting only the two chosen edge interiors, glue the boundary circles matching the two edge arcs, and suppress the two resulting degree-two junctions. This is the usual planar 2-edge join. Applying it twice establishes planarity.

In the tube, each original neighborhood is the four indices at offsets -2,-1,1,2. For n>=8 their induced edges form a path, so there is no K4. Each octahedron is tripartite and has no K4. Deletion cannot create a K4; a clique meeting both the tube and a copy has at most two vertices, because the cross edges are a matching and no vertex is incident to two cross edges. Thus G_L is K4-free.

The distance-two tube edges give the two parity cycles, and at least one distance-one edge between them remains. After deletion of any one vertex, both parity subgraphs are nonempty and connected and a distance-one link remains (there were n-2 before deletion, at most two more disappear). Each octahedron minus one edge stays connected after any one vertex deletion: for two surviving vertices from the same part, use a surviving common neighbor in the third part not involved in the removed edge; for two vertices from different parts, they are adjacent unless they are the deleted pair, which has a surviving common neighbor in the third part. More generally a surviving common neighbor exists for same-part vertices even when the third part is the deleted pair's part, since the two other parts have at least three surviving vertices together and at most one edge to those endpoints was removed. The two disjoint cross edges per copy ensure at least one survives deletion of a vertex. Thus G_L is 2-connected. Being connected and even-degree, it is Eulerian.

## Nine-vertex total forcing set

Initially color the following nine vertices black:

    0,1,2,3, b'_0,c_0, a_1,b'_1,c_1.

The first four induce a connected subgraph despite the removed 0-1 edge (0-2-1 and 2-3 remain). The next two induce an edge; the final three induce a triangle. Thus there are no isolated seed vertices.

For j=4,...,L+1, the black vertex j-2 forces j. Its other tube neighbors j-4,j-3,j-1 are already black; none of these pivots is a modified endpoint. Once L and L+1 are black, the second octahedron can finish by a_1 -> c'_1, b'_1 -> a'_1, a'_1 -> b_1. Each arrow has exactly one white neighbor: a_1 sees L,b'_1,c_1,c'_1; b'_1 sees a_1,a'_1,c_1,c'_1; a'_1 sees b_1,b'_1,c_1,c'_1.

Now continue with j=L+2,...,n-1 using the same pivot j-2. At pivots L,L+1 the removed tube neighbor is replaced by the corresponding already-black cap vertex, so the rule remains valid. All tube vertices are now black. Finish the first cap with 0 -> a_0, 1 -> b_0, a_0 -> c'_0, b'_0 -> a'_0. The first two pivots have every other neighbor in the tube; the last two have exactly the stated white neighbor. This completes the graph. The argument includes L=4, where both forward ranges are nonempty and the seed vertices are distinct.

## Unbounded lower bound for all connected forcing sets

The untouched pair {c_i,c'_i} in each cap is a pair of nonadjacent twins: its two vertices have exactly the same neighbors outside the pair. Any zero forcing set must meet that pair. Indeed, if both were initially white, the first arrow coloring one of them would have a black pivot outside the pair with both as white neighbors, a contradiction.

Define an integer label on the tube by

    f(j) = ceil(min(j,n-j)/2),   0 <= j < n,

and give every vertex of the first cap label 0 and every vertex of the second cap label ceil(L/2). On every edge labels differ by at most one. For tube edges this follows because the circular distance from 0 changes by at most two, and rounding half-distance upward changes by at most one; cap edges preserve the label and the four new cross edges have difference at most one. Let B be any connected forcing set. It contains a twin from each cap. A path within the induced subgraph G_L[B] joins those two vertices, so it must visit every integer label from 0 to ceil(L/2). Thus B contains at least ceil(L/2)+1 distinct vertices. The lower bound is for arbitrary seed sets and arbitrary successful forcing sequences, not for one greedy choice.

This proves the theorem, and the strict inequalities in the source follow by L=32. The divergence is stronger than the finite counterexamples.

## Reproduction and scope of formal checking

[Antiprism114.lean](../sims/Antiprism114.lean), blob d269ee9aaeaf7104f739068fc1bc32bd4fff792f, is standalone Std Lean 4.36.0-rc2. Command: lean --error=hasSorry -DwarningAsError=true Antiprism114.lean. Local run PASS, ten printed theorem axiom sets all standard-only (propext, Classical.choice, Quot.sound or subsets). It uses the literal 76-vertex adjacency lists, checks degree four with duplicate-free neighbors, looplessness, symmetry, K4-freeness by triangle-free neighborhoods, exact 67 legal forcing steps, a nine-vertex total seed, and proves the universal semantic theorem connected_forcing_lower for every initial list with an arbitrary inductively defined successful forcing sequence and induced-subgraph reachability. The general twins-hit and label-reachability lemmas are kernel checked; there is no enumeration of possible connected seeds, no native_decide, and no assumed validity of a graph solver. The planar embedding, 2-connectivity, Eulerian conclusion and the parameterized construction are established in prose.

[check_antiprism114.py](../sims/check_antiprism114.py), blob b2eb1357e841e100dbcbcc840e0b93429b89ed81, independently constructs edge sets in NetworkX. Local PASS for L=4,5,8,16,32,63,64,65,100,200: planarity, connectedness, vertex-connectivity exactly two, degree, Eulerian, K4-free, twins, each force and totality. For L=32 it finds distance between the twin pairs 20 (hence even the sharper distance-only lower bound 21); the uniform theorem and Lean certificate use only 17.

## Source and priority status

The literal line 923 and its four overlapping consequences were read from the frozen normalized source blob above; the live normalized file still has that exact blob. The source labels them promising:class. Searches on 2026-12-11 for connected zero forcing, Eulerian/regular/planar graphs, unbounded gaps, and total forcing found standard definitions and general gap phenomena (e.g. Brimkov-Hicks, Complexity and computation of connected zero forcing, Discrete Applied Mathematics, DOI 10.1016/j.dam.2017.05.016; and the known cycle-square connected forcing number four), but no exact prior construction establishing an unbounded gap on the simultaneous 2-connected, planar, 4-regular, K4-free class. This is a scoped search, not an exhaustive novelty claim. Independent mathematical and source/priority reviews are still required before promotion. The source's claw-free and chordal cases are separate and not resolved by this construction.

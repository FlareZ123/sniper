# Cubic boundary: residual-component formula, square surgery, and a 7/6 comparison

Agent 54, 2026-12-12. Author-level partial theorem, independent review requested. This is not a new original disproof or a proof of the full cubic comparison.

## Definitions and result

All graphs here are finite simple cubic graphs. A singleton two-rainbow assignment labels vertices 0, red, or blue, every 0 having a neighbor of each color; its weight counts colored vertices, and the minimum is r2. A Roman assignment labels vertices 0,1,2, every 0 having a 2-neighbor; its weight sums labels and the minimum is gamma_R. In this convention:

**Theorem.** For every cubic graph, 6 r2 <= 7 gamma_R <= 14 gamma. If there are no 4-cycles, 7 r2 <= 8 gamma_R. Moreover r2 <= gamma_R whenever some minimum Roman assignment has all its zero-induced components 4-cycles. A sufficient condition for the latter inequality in arbitrary cubic graphs is given below. The full inequality r2 <= gamma_R for all cubic graphs remains open in this dossier.

These improve the degree-three specialization of Agent 57's general-degree upper bound. The previously established counterexamples for every degree >=4 are unaffected. The ordinary set-valued rainbow parameter is not the subject of this theorem.

## 1. Exact fixed-color repair

Take any Roman assignment and let A,B,Z be its 2,1,0 vertex sets, of sizes a,b,z. Set A red and B blue. Every vertex of Z already has a red neighbor and G[Z] has maximum degree 2. Thus its components are isolated vertices, paths and cycles. Repair by coloring some vertices of Z blue. Coloring additional red vertices cannot improve the minimum repair size, since changing such a vertex to blue preserves the already existing red neighbors of all remaining zeros.

For a cycle C of length l, every vertex has exactly one A-neighbor and no B-neighbor. The exact blue repair cost is ceil(l/3). For a nontrivial path P of l>=2 vertices, let t count endpoints adjacent to B, so 0<=t<=2. Its interior vertices have one A-neighbor; each endpoint has two neighbors outside the path, at least one in A, and the other either in A or B. Consequently the number q of edges from the path to A is l+2-t. All but the t already-blue-dominated endpoints require blue domination in the path. They form a consecutive subpath of l-t vertices. Each new blue vertex covers at most three such vertices, and the usual consecutive blocks of three (final block of one or two allowed) give a dominating selection of size ceil((l-t)/3). Hence the exact repair cost is that number, and three times the cost is <=q. For an isolated zero, the cost is zero if it has any B-neighbor and otherwise one; in the latter case all its neighbors are in A and q=3.

Let L be the sum of these component repair costs, E the sum of 3 ceil(l/3)-l over cycles, and P the sum of q-3 cost over all path components including isolates. Counting degree slots at A gives

    3(L-a) = E - P - 2 e(A) - e(A,B).

Here e(A) counts internal edges and e(A,B) cross edges. This is an exact identity, not merely a bound. In particular E<=P+2e(A)+e(A,B) suffices for r2<=2a+b. If no C4 is a zero component, all cycle repair costs are <=3l/7, including triangles, and all other costs are <=q/3. Hence L<=9a/7 and r2<=a+b+9a/7<=8(2a+b)/7. More generally if the girth is g, every cycle excess is <=2, and their number <=3a/g; thus r2<=a+b+a+2a/g<= (1+1/g)(2a+b).

## 2. Square surgery

On every C4 component, select one of its two opposite pairs. Each selected pair consists of distinct leaves having unique A-neighbors, their owners. Form an undirected multigraph on A, putting one edge per selected pair joining those owners, permitting loops and parallel edges. Every finite multigraph has an orientation with in/out degree difference at most one at each vertex: pair odd-degree vertices with additional edges, Euler-orient each resulting even-degree component, then remove the added edges. Loops have one incidence of each direction. Color the selected leaves red and blue according to opposite orientations of their incidences. Both unselected C4 vertices see the two selected leaves, independently of their owner colors.

A center with three C4 neighbors can now be uncolored whenever at least two of these neighbors are selected, because the balanced orientation makes their colors mixed. All its neighbors are C4 leaves, so uncoloring it does not harm any other uncolored vertex. Complementing the choices on all C4 components sends its selected-neighbor count r to 3-r. Thus, for s such centers, one of the two opposite selections allows at least ceil(s/2) centers to be uncolored. If e4 is the total number of C4 vertices, every center not among those s has at most two C4 neighbors, so e4<=2a+s. The selected leaf cost e4/2 minus the center savings is <=a. This proves r2<=2a+b when all zero components are C4.

## 3. Randomized mixed-component surgery: universal 7/6

Use the same square selection and orientation, independently choosing each C4 pair fairly. After choosing any balanced orientation, independently reverse all edge directions with probability 1/2. For every fixed choice, each selected leaf is marginally red with probability 1/2, and any center with >=2 selected leaves sees both colors. On all other cycles independently select a uniformly rotated minimum dominating set, coloring its vertices blue. Each vertex is selected with probability at least 1/3. For C7 use the following specific distribution: with probability 2/3 take a uniform rotation of {0,1,4}, and with probability 1/3 a uniform rotation of {0,2,4}. Both dominate C7. Each vertex is selected with probability 3/7, and any two distinct vertices on the same C7 are jointly selected with probability >=2/21. Indeed, for circular distances 1,2,3 the respective numbers of simultaneous selections in the multiset of 21 rotations are 2,2,5. For two vertices on distinct C7 components independence gives 9/49>=2/21. On paths use the fixed optimal blue repairs from Section 1. Keep A red and B blue for now.

Uncolor the following eligible centers simultaneously:
* Three C4 neighbors: if at least two selected, which has probability 1/2 by complement symmetry.
* Two C4 neighbors and a third neighbor on a non-C4 cycle: if that third neighbor is selected blue and at least one selected C4 neighbor is red. At least one of the two C4 neighbors is selected with probability >=1/2, since their expected count is one and complement symmetry interchanges counts 0 and 2. Conditional on such a choice, reversing the orientation gives probability >=1/2 of seeing red. Independence from the third neighbor gives savings probability >=1/12, or >=3/28 if the third neighbor belongs to C7.
* One C4 neighbor and two C7 neighbors: if the C4 neighbor is selected red and both other neighbors selected blue. The former probability is 1/4 and the latter >=2/21, giving savings >=1/42.

Every removed center sees a red and a blue selected neighbor; none of those selected vertices is a center being removed. Every unselected C4 vertex is protected by its square's pair, and every non-C4 neighbor of any removed center is selected blue, so no remaining uncolored non-C4 vertex loses its red witness. Thus this is a valid assignment, even when all eligible centers are uncolored at once.

Charge the total leaf selection cost to the degree slots of A: C4 vertices cost 1/2 each, C7 vertices 3/7 each, other cycle vertices at most 2/5 each (ceil(l/3)<=2l/5 for l>=3 excluding 4,7). A path's repair cost is <=1/3 times its A-incidence count by Section 1. Unused slots may be conservatively charged 1/3. Write q,z,c,p for the respective slot counts at a center, q+z+c+p=3. Its charge minus its expected saving is at most 4/3 by the following exhaustive cases:

    q=3:       3/2 - 1/2 = 1
    q=2,z=1:   1 + 3/7 - 3/28 = 37/28
    q=2,c=1:   1 + 2/5 - 1/12 = 79/60
    q=2,p=1:   1 + 1/3 = 4/3
    q=1,z=2:   1/2 + 6/7 - 1/42 = 4/3
    q=1,z<=1:  <= 1/2 + 3/7 + 2/5 = 93/70
    q=0:       <= 9/7.

All entries are <=4/3. Linearity of expectation now gives an outcome of weight at most a+b+4a/3 <= 7(2a+b)/6. Taking a minimum Roman assignment proves the theorem. No optimization or independence of the center-saving events is assumed. The second comparison with 2 gamma follows by labeling a minimum dominating set 2.

## 4. A tempting shortcut is false: connected cubic r2>n/2

Take a seven-vertex end block with vertices 0,1,2,3,4,5,6 and edges

    01,03,05,12,15,23,26,36,45,46.

Vertex 4 is the sole degree-two port. Join two disjoint copies at their ports. The resulting 14-vertex graph is connected and cubic. We prove r2=gamma_R=8>7=n/2, so the stronger uniform n/2 upper bound cannot settle the cubic Roman comparison.

In each block the triangles (0,1,5),(2,3,6) are joined by matching edges 03,12, and their hubs 5,6 meet port 4. Every valid singleton-rainbow assignment needs at least four colored vertices in each block, even ignoring the condition at the port. Each triangle has at least one colored vertex, since otherwise its endpoints could not see both colors. If at most three vertices are colored, at least one triangle contains exactly one. If the port is colored, both triangles must have exactly one colored vertex. Neither may be the hub: if a hub alone is colored, both endpoints would require selected opposite-colored vertices across the two matching edges, impossible with only one colored vertex in the other triangle. Thus each triangle's sole colored vertex is an endpoint. Its uncolored hub sees the port and that endpoint, requiring opposite colors. The two selected endpoints therefore have the same color. But each uncolored endpoint needs the opposite color from across the matching, a contradiction. If the port is uncolored, a triangle containing just one colored vertex must have its hub colored; otherwise the uncolored hub sees only one color. Its two other vertices require both matching neighbors to be colored opposite to that hub. The other triangle's hub is then uncolored and sees two same-colored endpoints and an uncolored port, a contradiction.

The labeling (0,0,1,1,0,2,1) of each block (1,2 denote the two colors) gives a valid assignment of weight four per block: the port sees both hub colors. For Roman domination a block of weight <=3 has at most one vertex labeled 2 and at most one vertex labeled 1 (or no vertex labeled 2). A 2-vertex can cover at most four of the six nonport vertices including itself, and a 1-vertex at most one additional nonport vertex. External neighbors affect only the port, so this cannot cover all six nonport vertices. The assignment (0,0,0,0,0,2,2) per block achieves weight four including the port condition. This proves the claimed exact values without computation. The example is not a counterexample to r2<=gamma_R.

## 5. Certificates, scope and next work

The accompanying [CubicRainbow54.lean](../sims/CubicRainbow54.lean) was run locally with Lean 4.36.0-rc2, --error=warning. All 15 named axiom reports succeeded, with only propext, Quot.sound, Classical.choice or no axioms. The file checks the path/cycle arithmetic, the square inequality, weighted C7 marginal/pair probabilities and dominating sets, all per-center charge cases and the final integer inequality; it also checks all 3^7 block labelings with direct literal neighborhood predicates, lifts to arbitrary seven labels, and checks both witnesses. The graph decomposition, multigraph orientation and simultaneous-surgery arguments are analytic; the entire theorem has not been kernel-formalized.

Exploration of small cubic graphs found the end-block obstruction, but numerical absence of a strict cubic separation is not used as evidence of a universal theorem. Priority is not cleared: the directly relevant Gözüpek–Lange–Raczek preprint arXiv:2609.39682 was not available in full. This partial contribution needs independent mathematical and priority review. It does not change the original candidate count. The exact unresolved target is r2<=gamma_R for all simple cubic graphs or a genuine cubic counterexample. To improve the bound, the tight local configurations in this proof are two C4 neighbors plus a path/unused slot, or one C4 plus two C7 neighbors; beyond local savings the key obstacle is coordination of choices across longer cycles.

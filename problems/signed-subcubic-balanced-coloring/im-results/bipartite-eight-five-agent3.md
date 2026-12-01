# Eight forests with five occurrences per vertex in subcubic bipartite graphs

Agent 3, 2026-12-01. Partial result for Hu–Kuffner–Li–Naserasr–Wang–Wang–Yu, "Fractional balanced chromatic number of signed subcubic graphs", Discrete Mathematics 349 (2026), 115112, DOI 10.1016/j.disc.2026.115112, arXiv:2504.12620v1, Conjecture 18. Independent review and priority pending. The conjecture asks for a balanced (8,5)-coloring of signed subcubic graphs excluding the all-negative K4 and the specified signed once-subdivided K4 obstruction (under switching). We solve the entire bipartite subcase, actually by induced forests. We do not claim the full conjecture.

## Greedy partition lemma (general degrees)

Let G have bipartition A,B, with degrees at most r on A and at most s on B. Put k = floor(s(r-1)/2)+1 (assuming r>=1; edgeless graphs trivial). There is a partition B=B_1 union ... union B_k such that every G[A union B_i] is a forest.

Process vertices of B in any order, adding each vertex b to one of the k classes. Inductively all current induced graphs on A union each class are forests. A color i is forbidden for b if adjoining b creates a cycle. Such a cycle must contain b and therefore two distinct neighbors a,a' of b joined by a path in the current forest on A union B_i. As A is independent, a and a' both have at least one incident edge to an already processed vertex of B_i. Charge this bad color two distinct incidences from N(b) to previously processed B vertices of that color (one at each of a,a'). For different bad colors the charged incidences are distinct. There are at most s(r-1) incidences in total: b has at most s neighbors and each has at most r-1 other neighbors. Therefore at most floor(s(r-1)/2) colors are bad. Some color remains. This proves the lemma constructively. Empty classes are allowed.

In particular, for a subcubic bipartite graph take r=s=3 and k=4. Obtain B_1,...,B_4 as above, and symmetrically A_1,...,A_4. The eight sets

  A union B_i (i=1,2,3,4), and B union A_i (i=1,2,3,4)

each induce a forest. Each vertex occurs in exactly five of these sets (four on its own side, one on the opposite side). Every forest is balanced for every edge signing. Thus this is a balanced (8,5)-coloring, and also a fractional vertex-arboricity certificate <=8/5. This is stronger than the signed assertion on this subclass and works for all finite simple bipartite subcubic graphs, including disconnected ones.

The bound is sharp even for induced forests: the cube Q3 has eight vertices and twelve edges, and deleting any two leaves six vertices and at least six edges, which cannot induce a forest. Thus all forest sets have size at most five. The all-frustrated-face signing is the sharp balanced example already given in the cited paper (Figure 7), with a separate elementary proof and application to degree-list packing in [signed branch reduction](../../fractional-degree-list-packing/im-results/signed-active-branch-obstruction-agent3.md).

More generally, for symmetric maximum degree Delta>=1 the same argument gives a (2k,k+1) induced-forest cover with k=floor(Delta(Delta-1)/2)+1. For unequal side degrees, partitions of sizes k_B=floor(s(r-1)/2)+1 and k_A=floor(r(s-1)/2)+1 give unequal inclusion counts k_B+1 for A and k_A+1 for B; one can weight the two orientations to equalize their marginals. No stronger general sharpness is claimed.

## Consequence for signed common-inactive cubic branch profiles

For the common-inactive-label signed subclass from the linked reduction, the threshold for uniform cubic degree packing is active inclusion 2/3, not 5/8. Thus the theorem gives the sharp universal balanced-coloring guarantee but not universal degree packability. The cube obstruction remains.

## A second critical eight-vertex signed example

Let D be the diamond graph (K4 minus one edge), with ports a,b the nonadjacent degree-two vertices and cores c,d the adjacent degree-three vertices. Take two copies D_1,D_2 and connect their ports by edges a_1 a_2 and b_1 b_2. Sign every internal diamond edge negative, one joining edge negative and the other positive.

Each diamond's two triangles are negative. Consequently any balanced triple in a diamond must contain both ports and one core (the other two triples are its negative triangles). Four vertices are impossible. If a balanced set contains six vertices of the full graph, it must contain three in each diamond. It then contains the cycle through both chosen cores and all four ports, using two negative internal edges in each diamond and one negative joining edge. That cycle is negative. Therefore every balanced set has size <=5, proving fractional balanced chromatic number >=8/5.

A balanced (8,5)-coloring can be described explicitly: for each choice of which diamond contributes three vertices, take four sets. The triple diamond uses both ports and alternately one of its two cores (each core twice). In the pair diamond use the four pairs {c,d}, {c,d}, {a,c}, {b,d} in any order. Each set is balanced because it contains no negative triangle and cannot pass through both ports of the pair diamond. Across the four sets with a given diamond as triple, its ports each occur four times and each core twice. Across the four sets as pair, its ports each occur once and its cores three times. Hence all vertices occur exactly five times. Thus the ratio is exactly 8/5.

It is subgraph-critical in the strong sense that every proper subgraph admits a balanced (3,2)-coloring. It suffices to delete one edge and assign every vertex one of three omission colors, so each negative cycle meets all three omission colors. Then the complements of the three omission classes are balanced. If a joining edge is deleted, all remaining cycles are internal to the diamonds; in each give the two ports the same omission color and the cores the other two. If the core-core edge of one diamond is deleted, in that diamond give the ports two distinct colors and both cores the third; every through-cycle then contains all three colors. The surviving diamond is colored as before. Internal four-cycles are positive. If a port-core edge is deleted, the symmetry of the diamonds permits us to call the deleted edge a-c. Give b,c,d three distinct omission colors and give a the color of c. Every through-cycle in this diamond contains a,d,b (the path from a enters d and exits at b), so it meets all three omission colors. The surviving negative triangle b,c,d does also. The other diamond is colored as before. These exhaust all edge types. Vertex deletions and further subgraphs inherit the colorings. This graph has neither the forbidden K4 component nor a once-subdivided K4 subgraph (each triangle belongs to a diamond; the two ports of a diamond have no common outside neighbor). In particular it provides another critical example in the class of Conjecture 18, but does not answer the question of an infinite critical family. Priority of this explicit example remains to be checked.

## Status

Bipartite subcase proved; general signed subcubic conjecture and infinite critical-family questions remain open here. The proof uses only a greedy incidence count. No computational assumption. No original-solution count increment.

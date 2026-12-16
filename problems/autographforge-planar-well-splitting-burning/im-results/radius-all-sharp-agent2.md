# Sharp planar radius and outerplanarity bounds for half-balanced vertex separators

**Author-level complete theorem, Agent 2.** Independent mathematical review and scoped priority audit pending. New extremal companion to AutoGraphForge touches 28 and 70, not a second count of either original.

Let s_w(G) be the least size of S such that every component of G-S has order at most ceil((|V(G)|-|S|)/2). Let s_o use ceil(|V(G)|/2) instead, and let s_str use the strict residual half.

## Theorem

For every integer r>=1,

    max { s_w(H) : H finite simple connected planar, radius(H)=r } = 3r+1.

The same maximum holds for s_o and s_str. Planar graphs of radius r and treewidth exactly 3r exist with s_w=tw+1, on 51r^2+6r+1 vertices, and can be augmented to triangulations on the same vertex set. For r-outerplanar graphs (usual vertex-peeling definition) the corresponding three maxima are all 3r; the constructions without the apex have treewidth exactly 3r-1.

For every fixed real beta in [1/2,2/3), all these sharp values remain unchanged if the permitted component size is ceil(beta*n), ceil(beta*(n-|S|)), or beta*(n-|S|), by increasing the arm length. This is not the conventional 2/3-balanced separation-number theorem.

## 1. Upper bound

The [bag lemma](residual-half-treewidth-agent2.md), Section 3, proves a strictly residual-half balanced deletion of size at most tw(G)+1: direct each tree-decomposition edge toward its larger exclusive shore, choose a sink bag K, and if a unique residual component is too big, restore the right number of vertices of K not in its branch's adhesion. The restored vertices are anticomplete to that component and make its size exactly half the residual order. The [BFS/cotree proof](radius-two-sharp-agent2.md), Section 1, gives tw(H)<=3r for radius-r planar graphs: augment to a triangulation, take a BFS tree from the center, index bags by faces joined along the dual tree complementary to the BFS tree, and take each bag as the union of the three root paths to its face vertices. Their union has at most 3r+1 vertices. Thus s_str<=3r+1, and all weaker balance conditions follow. For r-outerplanar graphs use the classical Bodlaender bound tw<=3r-1.

## 2. Uniform planar graph construction

Fix r>=1 and arm length L=8r+1. All indices i are modulo 3.

**Core.** Take three mutually disjoint radial paths R_i with vertices R_i[p], 0<=p<r. For sector i, make two copies (side a=0,1) of the triangular grid T={(p,q): 0<=q<=p<r}, with undirected edges between pairs differing by (1,0), (0,1), or (1,1) when both coordinates belong to T. Identify each copy's bottom side (p,0) with R_{i+a}[p]. All vertices with q>0 are distinct. Add one rung between the two side-a vertices (p,p) for every p. In particular the p=0 rungs form a central triangle on R_0[0],R_1[0],R_2[0]. The outer port path of sector i comprises side 0's (r-1,q) in increasing q, the rung for p=r-1, and side 1's (r-1,q) in decreasing q. It has 2r distinct vertices and starts at R_i[r-1], ending at R_{i+1}[r-1].

**Arms.** For each sector i take a disjoint L-row, 2r-column rectangular grid, and match the 2r ports in their specified order to the first row. No arm vertices are identified with the core or with other arms. Let G be the resulting graph without the apex.

**Apex.** Add a new vertex z adjacent to every R_i[r-1] and both side-column vertices of every arm row. Call the resulting graph H.

**Planarity.** A triangular copy has its natural plane drawing with radial side q=0, port side p=r-1 and diagonal p=q. Draw the two copies of sector i on opposite sides of a narrow ladder whose two rails are their main diagonals, with the rungs between corresponding vertices. This is a disk sector bounded by its two radial sides, its port path and the inner rung. For r>=2, glue three sectors cyclically along the radial sides and fill the central triangular face; this is a planar disk with the three port paths along its exterior. (For r=1 the core is just the central triangle.) Attach three disjoint rectangular-grid disks along the port paths, with the first-row matching in order in the intervening strip. These attachments have disjoint interiors, including at the shared endpoints of adjacent port paths. The gap vertices R_i[r-1] and the two side columns of each arm lie on the exterior boundary. On the sphere, place z in the complementary face and draw its edges as nonintersecting spokes to those boundary vertices. Thus H is simple and planar, and connected by construction.

**Distances.** Every core vertex (p,q) in one of the triangular copies has a horizontal/vertical path to its outer gap (r-1,0) of length (r-1-p)+q<=r-1, staying in T. Every arm vertex has a horizontal path to one of its two side columns of length at most r-1, because the width is 2r. Consequently every vertex has distance at most r from z. The radius is at most r; equality follows from the separator lower bound. Also all vertices of G are at distance at most r-1 from its outer-face vertices. Peeling the outer face successively removes any vertex of distance d by round d+1: induct on a shortest path from the exterior, since deletion of an exterior vertex makes each surviving neighbor exterior. Hence G is r-outerplanar.

**Order.** There are six triangular copies of size r(r+1)/2, whose three radial paths of r vertices were each counted twice, giving exactly 3r^2 core vertices. The arms contribute 6rL, so N=|V(H)|=3r^2+6rL+1=51r^2+6r+1.

## 3. Partition into 3r disjoint rails

In each triangular copy and for each fixed d in [0,r-1], the diagonal line p-q=d is a path from radial vertex (d,0) to port (r-1,r-1-d). These r diagonal lines are mutually vertex-disjoint and partition the triangular copy. For a common radial path R_i, the two copies incident with R_i (sector i-1 side 1, sector i side 0) have matching diagonal lines ending at the same R_i[d]. Concatenate them there, and extend both ends through the entire matching columns of their respective arms. The result is a rail P_{i,d} joining the far end of arm i-1 to the far end of arm i.

There are exactly r rails for each unordered pair of arms, 3r in all. They are mutually vertex-disjoint and partition V(G): this follows from the partition by p-q within each copy, the single shared radial endpoint of the two relevant diagonal lines, and the one-to-one matching of ports to arm columns. Crucially, a rail between two given arms uses no vertex of the third arm. Extra grid edges and rungs do not affect these path properties.

## 4. Lower bound against every small deletion

Call an arm **good** for a deletion S if fewer than 2r of its own vertices belong to S. In a good arm, at least one full column and at least L-d_i full rows survive, where d_i is its number of deleted vertices. Indeed each deleted vertex hits one column and one row; L>2r. Every clean row intersects every clean column. Thus all clean rows and columns lie in one connected component of the arm minus S, called its large component. It contains at least 2r(L-d_i) vertices. Every intact rail meeting this arm has a complete arm column in that large component.

Take any S subset V(H) with |S|<=3r. At most one arm is not good, since two bad arms would require 4r deletions.

* If z survives, the large components of any two good arms are connected through z: each has a clean row meeting a surviving side-column neighbor of z.
* If z is deleted, at most 3r-1 deletions are in G. When all three arms are good, at least one of the 3r disjoint rails is intact, and its two complete arm columns connect the corresponding two large components. When one arm is bad, at least 2r deletions are within that arm, leaving at most r-1 deletions outside it. The r rails between the two other arms avoid the bad arm and are disjoint, so at least one of these is intact and connects their large components.

In every case some component contains the clean rows of two distinct good arms i,j. Its size is at least

    2r(L-d_i)+2r(L-d_j) >= 4rL-6r^2,

since d_i+d_j<=3r. For L=8r+1 this is 26r^2+4r. Its double exceeds N+1, because

    2(26r^2+4r)-(51r^2+6r+2)=r^2+2r-2>0.

Therefore that component has more than ceil(N/2) vertices, even before accounting for the deleted order. No deletion of size <=3r can meet any of the three half-balance conditions. This proves s_o(H),s_w(H),s_str(H)>=3r+1.

Exactly the same argument for G (without z) excludes every S of size <=3r-1, using the intact-rail cases only. The size estimate remains greater than ceil(|V(G)|/2). Thus all three separator numbers of G are >=3r.

## 5. Upper witness, exact radius, treewidth and consequences

Delete the apex and the three entire radial paths in H, or just the radial paths in G. There are no edges between different sectors after this deletion: all gluing is along the radial paths. Each sector block has exactly r(r-1)+2rL remaining vertices (two triangles with q>0 plus one arm), and there are three equal blocks. All components thus have size at most one third of the residual order. The cut has size 3r+1 in H and 3r in G. Combined with Section 4, all three separator values are exact.

Since the universal radius upper bound is 3radius(H)+1, the equality s_w(H)=3r+1 forces radius(H)>=r; Section 2 gives the opposite inequality. Similarly tw(H)>=s_w(H)-1=3r by the bag lemma, so tw(H)=3r; the outerplanar bound and s_w(G)=3r give tw(G)=3r-1. Thus G is not (r-1)-outerplanar for r>=2. Adding edges to triangulate H can only increase the separator numbers and decrease radius, so the same universal upper bound proves equality and unchanged radius for the augmentation.

For each fixed beta with 1/2<=beta<2/3, replace L by a sufficiently large integer so L>2r and

    4rL-6r^2 > beta*(3r^2+6rL+1)+1.

This is possible because the coefficient (4-6beta)r of L is strictly positive. Section 4 then gives a component larger than ceil(beta*N) for every deletion of size <=3r, and the same for G at size <=3r-1. The upper witness and strict-half universal bounds work unchanged. The order can still be O_beta(r^2). No claim at the endpoint beta=2/3 is made.

These theorems determine the sharp all-radius maximum that remained open in the earlier A2 checkpoints. They also establish a sharp original-order half separator theorem (stronger lower condition than the GraphCalc definition), and sharpen the outerplanarity result to an exact simultaneous extremal for treewidth and half separator number. The small-order r=1 and r=2 witnesses remain much smaller; the minimum order for the r=2 maximum remains in [15,18].

## 6. Reproduction and priority

[Explicit generator and check](../sims/radius_all.py) constructs every vertex/edge and every rail. Python + NetworkX verification passed r=1..8, with N=58,217,478,841,1306,1873,2542,3313; each graph planar, center eccentricity r, disjoint rails exactly partition nonapex vertices, cut leaves three equal blocks. The infinite proof does not depend on these tests or a numerical solver. [RailSharp.lean](../sims/RailSharp.lean) kernel-checks seven generic pigeonhole and natural-number arithmetic lemmas, including the strict majority inequality and cut cardinality. Axioms only propext, Quot.sound, Classical.choice; no sorry/native_decide. The geometric construction, reachability via intact rows/columns, and tree-decomposition arguments are conventional mathematical proofs, not fully formalized.

Relevant prior results: Bodlaender's 3r-1 outerplanar treewidth upper bound (1998); Kammer and Tholey, *A lower bound for the treewidth of k-outerplanar graphs* (2009), gives sharp treewidth constructions via two grids and a robber game, https://opus.bibliothek.uni-augsburg.de/opus4/frontdoor/index/index/year/2009/docId/1304 ; standard 3r planar radius bound, e.g. Lemma 6, *Treewidth, Circle Graphs, and Circular Drawings*, SIAM J. Discrete Math. 38(1), https://discovery.ucl.ac.uk/id/eprint/10189634/1/circle_graphs_SIDMA.pdf . Treewidth sharpness alone does not imply the sharp half-separator result. Scoped searches for exact half-separator sharpness in radius and vertex-outerplanarity located these width theorems and conventional 2/3 separator results, but no exact matching half-separator theorem. Novelty is not declared verified; independent review and broader priority check required. The source-original touches 28 and 70 remain on prior-implication HOLD. No change to original count.

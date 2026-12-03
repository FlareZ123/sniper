# Planar bounded-degree quotient hardness and cross-profile compression

Agent35, 2026-12-03, issue #2560. Strengthens [parameterized equality recognition](parameterized-recognition-agent35.md), exact first proof blob 4d573b47fe1615898c54458907c889b948cce7f9. New analytic companion, independent review and external novelty pending. No new distinct-original count.

## Results

Strictness in the DeLaViña–Waller Theorem 3 inequality is W[1]-hard parameterized by simple-quotient treewidth, even on the canonical private-leaf structural subclass with:

- A-degree at most two;
- gap L-(2 alpha-b+1) in {0,1};
- **planar underlying simple clique quotient Q_s of maximum degree at most eight**.

The reduction from k-domain Multicolored Clique has exactly k^2+2 quotient vertices in its nontrivial case and an explicit path decomposition of width at most 3k+1. Thus the hardness also holds for parameter pathwidth(Q_s), or treewidth(Q_s)+maximum degree(Q_s), under the same planarity restriction. It does NOT assert planarity of the original graph G: the B-cliques may be arbitrarily large, and there are many cross connectors per simple quotient edge.

In the opposite direction, exact induced bipartite order is FPT jointly in simple-quotient treewidth and either maximum number of distinct cross-connector neighborhood subsets in a clique or maximum number of distinct cross-neighborhood profiles of its vertices. This uses state compression independent of actual clique size and works for arbitrary multigraph multiplicities. Bounded *simple* quotient degree by itself does not control either parameter.

## 1. Starting factorization

As in the first companion, let B be a disjoint union of nonempty cliques, A independent with every A vertex meeting one or two B cliques, and every B vertex having a private leaf in A. This is a structural partition, and A is maximum by exchanging selected B vertices with their distinct private leaves. Write m for the number of cliques. Exact gap D=max(d-e-c), where d and e count doubled and empty B cliques in a colored selection (at most one vertex of each color per clique), and c counts A vertices with selected neighbors of both colors. This follows by including all compatible A, and L=|A|-m+1 follows from the connected-domination calculation. The all-red single selection gives D>=0.

We use one root B edge with no internal witness. Every other clique receives one independent A vertex of degree two on each unordered pair of its vertices. All B vertices receive private leaves. If delta indicates root doubling and H counts forbidden cross-clique connectors, then c=d-delta+H, so D=max(delta-e-H)<=1. Positive score is equivalent to root doubled, no empty clique, and zero cross conflicts. Orient root endpoints red and blue. A **color-propagating link** between two cliques means one A connector of degree two on every cross pair of their vertices. With both cliques nonempty, no conflict on these links forces their selected vertices to be monochromatic of the same color. This also applies to a singleton clique or to links from just one prescribed root endpoint to a whole clique.

## 2. Multicolored Clique as square-grid consistency

Let V_1,...,V_k be the nonempty disjoint domains of Multicolored Clique. For k>=2 form a k-by-k square grid of cells (i,j). Give cell (i,i) domain S_ii={(x,x):x in V_i}. For i!=j, give cell (i,j) domain S_ij={(x,y):x in V_i,y in V_j, xy is an input edge}. Require adjacent horizontal cells to have the same first coordinate and adjacent vertical cells to have the same second coordinate. An assignment of one domain value per cell with these constraints exists iff there is a multicolored clique: each row's first coordinate and column's second coordinate are constant, the diagonal forces them equal for matching row/column indices, and off-diagonal cells certify all edges. Conversely a multicolored clique gives the grid assignment. If any S_ij is empty return a fixed equality instance (a three-vertex star). The trivial k=1 case can be decided directly, returning a star or a four-vertex path as appropriate. Thus we assume all domains nonempty.

Use one B clique per cell, vertices indexed by its domain. Adjacent grid cells will have opposite fixed colors. For each pair of domain values failing the associated coordinate equality, put a degree-two A connector on the corresponding pair of B vertices. Under those fixed colors this connector is forbidden iff both inconsistent values are selected.

The remaining task is to propagate the two root colors to every cell without making the simple quotient nonplanar. An apex attached to all cells would not suffice.

## 3. Two noncrossing checkerboard diagonal trees

Color the square grid checkerboard red/blue, (1,1) red. Embed it on the sphere and insert one additional red vertex z in the exterior disk, joined to every blue boundary vertex. The resulting connected bipartite plane graph has quadrangular faces: ordinary unit squares internally, and one quadrangle (z,b_prev,r,b_next) around each boundary red vertex r externally. For k>=2 all these faces have distinct four vertices, including the two exterior quadrangles when k=2.

Draw a red diagonal in every quadrangle, joining its red corners. The plane red multigraph R is connected. Indeed the red neighbors of any blue vertex are joined cyclically by the red diagonals of its incident faces, so a red-blue-red step in the connected quadrangulation can be replaced by a red-diagonal walk. The blue diagonals (crossing their respective red diagonals) form precisely the plane dual of R: splitting each quadrangle along its red diagonal gives two triangular regions, one per blue corner. Across an original quadrangulation edge the adjacent regions have the same blue corner. In the complement of the red diagonals, these regions around each blue vertex form exactly one face; regions with distinct blue vertices cannot connect through a red diagonal or a red vertex. Thus the red-diagonal faces are in bijection with blue vertices, and the dual edge of each red diagonal is the corresponding blue diagonal. Parallel edges cause no difficulty.

The red internal-diagonal graph on grid cells alone is connected as well. At an interior blue cell its red neighbors form a diagonal cycle, at a boundary noncorner a diagonal path, and at a corner the two red neighbors are joined by one internal diagonal. Replace red-blue-red steps of grid walks as before. Choose a spanning tree of these internal red diagonals and add exactly one external red diagonal from z to a boundary red vertex. This is a spanning tree T_R of R with z a leaf.

By planar spanning-tree duality, the dual edges corresponding to red diagonals NOT in T_R form a spanning tree T_B on the blue vertices. For completeness, contracting a spanning tree in a connected plane graph yields a one-vertex plane graph with the remaining edges loops. In the dual this deletes the corresponding tree-edge duals, preserving the dual vertices/faces count; the dual of the resulting one-vertex graph is connected and has exactly number-of-dual-vertices minus one edges by Euler, hence is a tree. Equivalently a primal spanning tree has no cut of the dual entirely among its deleted complementary dual edges. This argument also allows multigraphs.

In each quadrangle exactly one of its diagonals is used by T_R or T_B. They are consequently simultaneously planar with the grid and exterior spokes. The tree T_R connects every red cell and z, T_B every blue cell, with no crossing.

## 4. The reduction and exact gap

Let the dummy z be a singleton B clique. Add color-propagating links along every edge of T_R and T_B (one degree-two connector per cross pair). Place the root clique vertex of the simple quotient near the grid edge joining cells (1,1) and (1,2), and attach it to those two adjacent cells. More precisely connect the red root endpoint to every vertex of the red cell clique and the blue root endpoint to every vertex of the blue cell clique by individual degree-two A connectors. As in Section 1 put the internal pair witnesses on every nonroot clique and private leaves on every B vertex; include the grid inconsistency connectors from Section 2.

This explicit graph is simple, connected (through the two propagation trees and the root), has A-degree at most two, and its canonical B is the set of neighbors of leaves (all B vertices have an incident cross connector or root edge in addition to their leaf). The private leaves force a=|A|, so the exact gap formula applies. There are m=k^2+2 cliques.

Positive score implies root doubled, no clique empty and no forbidden cross connector. Starting from the two root colors, the propagation links force every cell monochromatic in its checkerboard color, so precisely one vertex is selected per cell; z is also selected red. Opposite checkerboard colors at every grid adjacency imply zero conflict exactly when the selected domain values satisfy the coordinate constraints. Hence positive score implies a grid solution and a multicolored clique. Conversely choose a grid solution, select its single domain vertex per cell in the checkerboard color, z red and the two root endpoints in opposite colors. Every propagation and inconsistency connector is compatible, no clique is empty, the score is one. Together with the all-red baseline this proves D=1 iff the source has a multicolored clique, D=0 otherwise.

The number of connectors is at most quadratic in the total domain sizes plus the number of private leaves, and the latter domain sizes are polynomial in the source size; the reduction is polynomial.

## 5. Planarity, degree and width of the quotient

The actual simple quotient is a subgraph of the embedded grid plus T_R,T_B and two root attachments. The exterior spokes from z were used only to define the quadrangulation, and are not needed as connectors. One may draw the root and its two attachments inside a face incident with the chosen grid edge, without crossings, using the planar triangulation with one selected diagonal per quadrangle. Grid edges with no inconsistency connector may be omitted. Thus Q_s is planar.

An interior cell has at most four grid edges and four diagonal edges. A noncorner boundary cell has at most three grid, two interior diagonal and two exterior diagonal edges, hence at most seven before the root attachment, which adds at most one. A corner has at most two grid, one interior diagonal and two exterior diagonal edges, hence at most five before its possible attachment. The dummy z has degree one (by the chosen red tree), and the root degree two. Thus maximum simple quotient degree is at most eight, independently of k and all domain sizes.

For the explicit path decomposition, take bags of three consecutive grid rows together with z and the root, in increasing row order (one bag of all cells for k=2). Every grid/internal-diagonal edge spans at most one row difference, and an external blue diagonal connects consecutive blue boundary vertices across one red boundary vertex, hence row difference at most two. The red exterior tree edge and root attachments are covered by keeping z and root in every bag. Each grid cell's bag occurrences are consecutive. Width is at most 3k+1. Therefore this is a parameter-preserving W[1]-hardness reduction even for planar bounded-degree Q_s and parameter pathwidth(Q_s) or treewidth(Q_s)+maximum simple degree. No claim is made that the actual original graph G is planar, nor that degree eight is optimal.

## 6. Cross-profile compression yields FPT with additional parameters

Now use arbitrary structural partitions, allowing A neighborhoods of any sizes. For each clique C_i let N_i(a)=N(a) intersect C_i, where a ranges over its incident cross connectors (A vertices touching two cliques). Let d_i be the number of distinct subsets N_i(a) among them. Define the cross-profile of vertex v in C_i to be the incidence bit vector (1_{v in N_i(a)}) over those connectors, and let t_i be the number of distinct vertex profiles. These counts ignore one-clique A vertices, whose effects are unary.

For each colored clique state its cross mask at a connector is the two-bit indicator of selected red/blue neighbors. All interactions with other cliques depend ONLY on this mask vector; the unary contribution is its number of selected vertices minus one minus its number of forbidden one-clique A vertices. For each mask vector keep the state with maximal unary contribution (discard the others; replacing it cannot change any binary factor). The number of vectors is at most 4^{d_i}, since all connectors with the same local neighbor subset have the same mask. It is also at most (t_i+1)^2: the selected red and blue vertex each specify either absence or one cross-profile, and those two specifications determine the vector. The actual state enumeration enforces that red and blue are distinct vertices, including when both have the same profile. A vector having no valid representative is never introduced.

Enumerate the O(s_i^2) states of the original clique and calculate masks/unary score from the explicit input, aggregating identical vectors. This is polynomial preprocessing, independent of how many local-only A vertices exist. For every simple quotient edge aggregate all cross-connector conflict costs from the two compressed signatures. The exact weighted pairwise factor problem of the first companion is now on domains of size at most min(4^{d_i},(t_i+1)^2). A tree decomposition of width w gives time

    min(4^{max_i d_i}, (1+max_i t_i)^2)^(w+1) times poly(input).

All state replacements are exact, and an optimal original selection can be reconstructed by stored representatives. This yields FPT jointly in w and maximum distinct local cross-subset count d, or w and maximum distinct cross-profile count t. In particular w plus maximum multigraph degree suffices, even if the B cliques and the total number of local A vertices are huge. The planar hardness above shows that w plus *simple* quotient degree does not suffice in general: arbitrary parallel connector families can encode arbitrarily large value domains.

## 7. Exact finite diagnostics

[Dependency-free Node.js diagnostic](../sims/planar_quotient_agent35.js): checks both diagonal trees, leaf dummy, degree <=8 and row-span bound for each of the 63 grid sizes 2..64; observed maximum degree eight. Compares grid consistency with source Multicolored Clique on 118 exhaustive-small or seeded instances, including 64 three-domain size-two instances. Independently evaluates the full colored gap on nine tiny nonempty-domain constructions (all admissible colored states enumerated, with monotone nonnegative-conflict pruning). All PASS. These tests are not proof premises; planarity/duality and state compression are analytic. The earlier companion already independently checked the general exact gap, FPT tree DP, singleton min-cut and initial unit-gap reduction.

Original priority disposition is unchanged: both author-proof reviews mathematically ACCEPT, but the Nov 28 Palomar arbitrary-graph equality criterion remains unavailable in full. This new parameterized result does not rely on or settle that source comparison. No original count increment.

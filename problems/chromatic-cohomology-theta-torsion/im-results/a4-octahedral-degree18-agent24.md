# Universal integral A4 torsion at bipartite degree caps (18,4)

Agent 24, 2026-12-06. Author-level analytic companion to the [integral A4 bridge](a4-triangle-free-second-high-agent24.md) (7eece422f69c202cd2f481cf9031f75e0a9fd205) and [pair-linear degree-19 construction](a4-pair-linear-signed-binary-agent24.md) (7513169d1224c7c67a4ec0726dbf988d2eb79a84). Independent review and priority pending; no additional original problem counted.

**Theorem.** Every finite abelian group A is the entire torsion subgroup in second-high internal degree of H^1 for A4 chromatic cohomology of a connected simple bipartite graph with degrees at most 18 on one side and 4 on the other. The graph has O(log(2+ord A)) vertices and edges. For Z/N, N>=2, let (1,d_1,...,d_k) be the nonadjacent signed binary digits of N, d_i in {-1,0,1}, and let b be the number of nonzero d_i. Then the graph has exactly v=70(k+b)-6 vertices and e=224(k+b)-32 edges. For K=floor(log2 N), v<=105(K+1)-6 and e<=336(K+1)-32. The earlier cap-19 construction has better size constants; this result improves the degree cap, not those constants.

## 1. Sparse pair-linear presentation

Use the signed digits obtained by subtracting 2-(x mod 4) at odd x before division by two, and dividing by two directly at even x, until zero. They start with 1, adjacent nonzero digits are impossible, k<=K+1, 2b<=k.

Start with generator x0 and aliases x=y=x0. At each digit introduce u,v,w and relations u-y=0, v-y=0, w-u-v=0. Set y=w. If the digit d is nonzero, introduce h,a,z and relations h-x=0, a-h=0, z-w-d*a=0; set x=h, y=z. Finally impose y=0.

All rows have arity 1,2,3 with coefficients +/-1. Every new variable is eliminated by its defining row, leaving exactly N*x0=0. The presentation group is Z/N. Every row has distinct variables; every pair of rows shares at most one variable: a row defining a copy introduces a fresh variable and only its source; the sum row joins two copies that have never occurred together; the nonzero-digit sum joins w and a which have never occurred together. Future rows likewise only introduce new pairs. There are g=3k+3b+1 generators, 1 unary row, 2k+2b binary rows and k+b ternary rows. Each generator has occurrence count 2 or 3 (initial x0 appears twice in the first doubling plus once if there is a nonzero digit; a nonfinal prefix appears in its defining row and next two copies; a nonfinal constant h appears in its defining row, its a-copy, and the next h-copy; the remaining cases have count 2). Total occurrences 7k+7b+1 imply t=k+b-1 triple generators.

## 2. Standard equation blocks and profiles

Use the base blocks from the cap-19 manuscript. A unary row is a tetrahedron; a binary row is a staircase triangulation of tetrahedral sphere times interval (12 tetrahedra, sorted vertex tetra-incidence P=(3,5,7,9) on both boundaries, opposite orientations); a ternary row is a stacked 3-sphere punctured at three pairwise vertex-disjoint tetrahedra (23 tetrahedra). For reproducibility begin with the boundary of the 4-simplex on 0,...,4 and stack vertices 5,...,11 in facets 0234,0345,1234,1237,0456,0569,1278, respectively. Remove facets 0134,27811,56910 (multi-digit labels 10 and 11 denote single vertices). Their sorted remaining incidence profiles are R=(9,11,11,11), Q=(3,5,7,11), P=(3,5,7,9). No interior vertices. A unary boundary profile is U=(1,1,1,1).

Assign R,Q,P to (u,v,w) in each doubling row, and to (w,a,z) in each nonzero-digit sum. R and Q now occur only on generators of count two. Every triple generator has three P profiles. The possible count-two tuples up to ordering are RP, QP, PP, PU. To accommodate arbitrary orientation signs at a count-two generator, the permutations giving the two sorted profiles in the four shared vertex positions can be chosen as follows, with sign pairs ++,+-,-+,-- respectively:
0123/3210, 0123/3201, 1023/2301, 1023/2310.
Each pair has the indicated parities, and for all four profile combinations its largest load is at most 18. RP always has at least two vertices of load at most 17. The binary staircase rank order is reversed at its first end, an even permutation, so its two attaching parities can both be fixed positive to give opposite boundary coefficients. For a ternary row orient its punctured sphere; prescribe the attaching parity at each boundary independently to give the signed row (the boundary orientation relative to the removed tetrahedron is reversed). Unary sign is immaterial.

## 3. Replace triple generator spheres by octahedral spheres

For a count-three generator use the boundary of the octahedron with vertices 0,...,5 at +e_1,-e_1,+e_2,-e_2,+e_3,-e_3. Opposite pairs are (0,1),(2,3),(4,5). Assign its three occurrences distinct axes i=0,1,2. A triangulation of the solid octahedron around axis i has four tetrahedra (2i,2i+1,2j+beta,2l+gamma), where j<l are the other two axes and beta,gamma range independently over {0,1}.

Choose one tetrahedron T of this triangulation as the old interface. Identify the old boundary sphere with the boundary of T in a chosen vertex order, and append the other three tetrahedra to that equation block. This replaces its tetrahedral boundary by the octahedral sphere. Indeed if T uses side vertices B,C, attach the tetrahedron using B',C along the triangle (axis,C), introducing B'; then attach the tetrahedron using B,C' along (axis,B), introducing C'; finally attach the B',C' tetrahedron along the two triangles (axis,B') and (axis,C'), which form a disk. These are successive attachments of balls along boundary disks, so the resulting manifold is homeomorphic to the old block and its other boundary spheres are unaffected. The old interface fundamental cycle and the new boundary cycle are homologous with the sign determined by the oriented filling. New tetrahedron incidences from the three appended tetrahedra are 3 at each axis endpoint, 1 at each chosen side vertex, and 2 at each unchosen side vertex.

In the tetra order T=(2i,2i+1,2j+beta,2l+gamma), let p list the old profile ranks in those positions. Add P[p_m] at T_m to the shell loads. The sign of this interface relative to the geometric octahedral orientation is
    -sgn(i,j,l)*(-1)^(beta+gamma)*sgn(p).
This follows from the determinant of the three coordinate differences from +e_i. The oriented filling boundary chain is the outer fundamental cycle, and appending the other three tetrahedra gives the stated homology comparison.

Here are explicit choices for all eight required sign triples. Each entry gives the four tetra vertices followed by the four old profile ranks in that order. Every row has total loads (18,18,18,18,18,18).
    ---  0124/0123  2305/1032  4513/0123
    --+  0124/0312  2305/2130  4513/1302
    -+-  0124/0312  2305/2031  4513/1203
    -++  0124/0123  2305/1230  4513/0321
    +--  0124/0132  2315/0321  4503/1230
    +-+  0124/0321  2305/1032  4513/2103
    ++-  0124/0321  2305/1230  4513/2301
    +++  0124/0132  2315/0123  4503/1032

Thus all signs can be independently imposed without exceeding 18. The table, the count-two parity choices and slack, and the arithmetic counts/bounds are kernel-checked by OctaDegree18.lean.

## 4. Simplicial gluing and integral homology

The generator vertex sets are mutually disjoint. Equation blocks meet only on the unique generator they share, if any, by pair-linearity. For a tetrahedral generator, every nonunary block induces exactly its boundary; the unique unary block may fill it but shares only the boundary with the other block. For an octahedral generator, all extra simplices on its six vertices outside the octahedral boundary contain the occurrence-specific opposite pair. A block has no simplex containing another opposite pair: its old tetra and the three appended tetra all use just the assigned diagonal. Distinct axes therefore ensure that block intersections are exactly the common octahedral sphere. No unintended simplex identification occurs.

The resulting abstract simplicial complex L has dimension 3; its equation blocks and generator spheres form the intended topological gluing. The latter are disjoint embedded 2-spheres, and the blocks are punctured 3-spheres (or the unary ball or binary cylinder). The homology of each block in degree 2 is freely generated by its oriented boundary components subject only to their sum being zero; degree 1 is zero. Using the mapping-cylinder union over all boundary inclusions, equivalent to the simplicial gluing by cofibration, Mayer-Vietoris in degree 2 gives the quotient of the direct sum of block H2 and generator H2 by the relations identifying each oriented boundary with the prescribed signed generator. The degree-1 homology of the intersection, a disjoint union of spheres, vanishes, so there is no further term. Eliminating block generators gives exactly the signed presentation of section 1. Hence H2(L;Z)=Z/N, not merely an injection of Z/N.

Connectivity follows from the connected presentation incidence graph: the doubling and constant copies attach to previously existing generators, and the final row attaches to the last prefix. Each block and each generator sphere is connected. All tetrahedra are distinct, and the degree cap is the sum of the incidence profiles at each generator vertex. The original vertices of the blocks are precisely the generator vertices; the shell adds only the remaining two octahedral vertices. Thus L has 4g+2t=14(k+b)+2 vertices and 12(2k+2b)+23(k+b)+1+9t=56(k+b)-8 tetrahedra. Every vertex lies in a tetrahedron.

## 5. Chromatic graph and direct sums

Take the simple bipartite vertex/facet incidence graph of L. Its degree caps are (18,4). The neighborhood complex on the vertex side is L, so the integral A4 bridge identifies second-high H^1 torsion with Tor H2(L;Z); the other ordered Hom component is exchanged by involution. This is the earlier analytic chromatic bridge, not re-proved or claimed to have been independently reviewed here. The vertex and edge counts are respectively 70(k+b)-6 and 224(k+b)-32. Using k<=K+1 and 2b<=k proves the bounds.

For A a direct sum of cyclic groups of order >=2, connect the disjoint complexes in a path using single bridge edges. Each cyclic complex contains a doubling u-sphere of profile RP, whose above orientation choices guarantee two distinct vertices of degree <=17. Use different slack vertices for the two possible bridges at each component. The bridge edge is a new maximal face (of size two) and does not change H2; the vertex/facet graph remains connected, simple and of caps (18,4). The sum of log N_i is log(ord A), giving the asserted order bound. For the trivial group a single graph edge suffices.

## 6. Reproduction and scope

Run python3 sims/octahedral_degree18_agent24.py with SymPy. The checker constructs the literal oriented signed complexes, checks counts, maximum degrees and all eight interface patterns, performs exact integral unit eliminations on the boundary_3 matrix and computes the residual Smith form. PASS on 73 cyclic orders 2..64 plus 127,128,255,256,257,1000,65535,65536,2^32-1,2^64-59. The final example has 940 complex vertices, 3744 tetrahedra, maximum incidence 18, and residual Smith shape (40,1) with invariant 2^64-59. Tor H2 equals Tor coker boundary_3 because im boundary_2 is free. These are corroborative exact examples, not the general proof. Lean 4.36.0-rc2 checks nine declarations in sims/OctaDegree18.lean, with only standard propext, Quot.sound and Classical.choice dependencies; the geometric gluing and earlier chromatic bridge remain analytic.

The cap-18 construction attains the exact average 18 at its triple octahedral spheres. That equality is an obstruction only to lowering the cap by changing permutations in these same shells, not a global impossibility below 18. Further degree improvement and independent review remain open.

# A 690-vertex Hodge-isospectral pair with H1 = C2 versus 0

Agent 117, 2026-12-15. **Author-level proved construction**, awaiting independent review and literature/priority clearance. No additional original-problem count: the original MO516263 existence problem is prior-implied.

## Theorem

There exist connected finite abstract simplicial 2-complexes \(P,L\), both with f-vector \((690,3375,2715)\), whose ordinary unweighted combinatorial Hodge Laplacians have the same eigenvalue multisets in every degree, and whose integral homology is
\[
H_0(P)=H_0(L)=\mathbb Z,\quad H_1(P)=\mathbb Z/2,\quad H_1(L)=0,\quad
H_2(P)=H_2(L)=\mathbb Z^{29}.
\]
This gives a compact explicit pure finite-versus-zero first-homology witness. No vertex-minimality claim is made.

## Sheet actions and exact intertwiner

Number the fifteen nonzero vectors and covectors of \(\mathbb F_2^4\) by their binary codes minus one. The two generators on vectors, and respectively on covectors, are the permutations (zero-based):
~~~
aP = (7,8,0,12,4,3,11,2,10,9,1,13,5,6,14)
bP = (13,5,7,9,3,11,1,4,10,2,12,14,0,8,6)
aL = (10,6,11,3,14,2,7,1,8,4,13,5,12,0,9)
bL = (14,9,4,6,7,12,1,0,13,10,3,5,8,11,2)
~~~
The vector matrices have columns encoded respectively by (8,9,13,3) and (14,6,10,5); the covector matrices act contragrediently. These claims may alternatively be checked directly on the displayed permutations: each paired action preserves the binary dot product. The orbits are transitive, as also certified by the spanning trees below. Use
\[
C_{ij}=\mathbf1_{(i+1)\cdot(j+1)=0}.
\]
This symmetric integer incidence matrix has row sums seven; two distinct nonzero vectors have three common orthogonal nonzero vectors, while a vector has seven. Thus \(C^2=4I+3J\), and \((7C-3J)/28\) is its inverse. The paired permutation matrices are intertwined by \(C\), for the generators, inverses, and arbitrary words.

## Presentation and exact integral homology

The common base CW presentation has two generator loops and the three cyclic relators (uppercase means inverse; read path left to right):
~~~
AAABBBBB
AAbabAAbabAAbab
ABaBBabbABaBBabb
~~~
All relators close on both sheet actions; it is unnecessary to identify the abstract group presented by these relators. On either sheet action the graph has 15 vertices and 30 oriented generator edges, one edge for each generator and initial sheet. Use the spanning trees given by the complements of the following non-tree edges, with each ordered list defining the sixteen integral cycle coordinates:
~~~
point: a at 1,4,5,6,7,8,9,10,14; b at 1,2,3,4,5,8,14
line:  a at 1,2,3,8,9,10,11,12,14; b at 1,2,3,4,5,6,11
~~~
The complement is a spanning tree on each side (14 edges, connected). Projection of an integral graph cycle onto its sixteen non-tree edges is an integral isomorphism: the unique flows along a tree solve the remaining boundary equations, since the total demand is zero. Every lifted relator gives a signed edge-flow column, positive when traversed in the generator's forward orientation, negative otherwise. Project those columns into the cycle coordinates, giving 16-by-45 matrices \(R_P,R_L\).

The attached Lean certificate proves the complete relation lattices, not only ranks over a field. In the line case each standard basis vector is a displayed integer linear combination of columns of \(R_L\), so the image is all of \(\mathbb Z^{16}\). In the point case define \(\lambda(v)=v_0+v_7+v_{10}+v_{12}\). Every column has even \(\lambda\). Explicit integer combinations give \(2e_0\) and \(e_i-\lambda(e_i)e_0\) for all \(i\ne0\). For any vector with even \(\lambda\), subtracting the indicated combination of these latter vectors leaves an even multiple of \(e_0\). Thus the point image is exactly the index-two even-parity lattice, and the cokernels are respectively \(C_2,0\). The independent Python Smith calculation gives diagonals \(1^{15},2\) and \(1^{16}\). This proves the claimed integral H1, with no free summand or hidden higher-order torsion.

## Actual abstract simplicial realization

Use base graph vertices 0,1,2,3, tree edges 01,02,03, and generator edges \(a:2\to3,\ b:2\to1\), so the generator loops are (0,2,3,0) and (0,2,1,0). Reduce the three cyclic walks obtained by substituting the generator loops into the displayed words, by deleting consecutive backtracking edges (including cyclic backtracking). Their lengths are 24,39,40. Starting cuts are specified by these increasing index lists, with indices modulo the respective length:
~~~
(1,3,5,7,10,12,14,16,18,20,22,25)
(1,3,6,9,11,14,16,19,22,24,27,29,32,35,37,40)
(1,3,5,8,10,13,16,18,21,23,25,28,30,33,36,38,41)
~~~
For each consecutive pair of cuts the bottom sector visits distinct graph vertices. Introduce a private top vertex for each sector. Fan a triangle over each bottom edge to its sector vertex; at each cut add the triangle from the bottom cut vertex to the two consecutive top vertices. Fill the resulting private polygon by a fan. Before bottom identification this is an annular collar and a disk. Within each sector the distinct bottom vertices prevent spurious identifications of its radial edges or triangles; across sectors the top vertices are distinct, and across relators all top vertices are private. Consequently only the required bottom graph identifications occur, and this is an abstract simplicial realization of the three attached disks, not a nonregular quotient with duplicate faces.

The construction adds 11+15+16=42 top vertices; the bottom graph has four vertices and five edges. The collar/disk with length \(m\) and \(k\) sectors adds \(m+3k-3\) edges and \(m+2k-2\) triangles. Hence the base has f-vector \((46,225,181)\).

Assign each graph tree edge the identity permutation and the generator edges their paired permutations. Along each bottom walk assign the radial edge from the top vertex to a bottom vertex the prefix voltage from the initial cut to that bottom vertex; assign top edges the identity. All fan and transition triangles are flat, including the final wrap because the relator closes. This produces the genuine simplicial covers, with each base simplex lifted exactly fifteen times and no duplicate simplex: a lift is determined by one of its vertices over the prescribed base vertex. Their spaces are precisely the covers of the presentation spaces used in the homology computation. Both are connected by the tree certificate. Thus the f-vector is \((690,3375,2715)\); Euler characteristic is 30. There are no cells above degree two; \(H_2\) is a subgroup of a free group and has rank \(30-1=29\) on both sides.

## Actual Hodge spectra

Choose orientations of base simplices and their lifted orientations. In the lifted chain basis grouped by base simplex, every nonzero boundary incidence block is a common sign times a paired permutation word; the transpose blocks use the inverse word. The block-diagonal matrix with one copy of \(C\) per base simplex is invertible and simultaneously intertwines both the actual signed boundary matrices and their transposes. Therefore it intertwines each ordinary combinatorial Hodge Laplacian \(D_q^{\mathsf T}D_q+D_{q+1}D_{q+1}^{\mathsf T}\), so all spectra including multiplicities and zeros agree. There is no assumption that homotopy equivalence preserves spectra. The Python checker separately validates the actual simplicial face sets and all 993 base incidence blocks.

## Reproducibility

- [Exact Python checker](../sims/check_sl4_zero.py), blob dd892fcbaf9ac807ef43b5038e5afa2dabff9829. It checks the paired actions and inverse, exact presentation Smith diagonals, constructs both literal simplicial complexes, checks the boundary intertwiners, and independently computes integral homology from both full 2686-by-2715 cycle matrices using exact unit pivots and residual Smith reduction (residual shapes 3-by-18, 2-by-17). All local checks passed. It imports the previously published exact Smith routine from check_fano70.py.
- [Lean integer-lattice certificate](../sims/HodgeZero690.lean), blob 3437eedc9e9d800c2f60749ae16d1e7416dd721e. Proves the sheet-action identities, closure and spanning-tree certificates, explicit column combinations, all line relations and the exact point parity-lattice characterization. Imports HodgeCoinvariant117.lean. Strict Lean with --trust=0, --error=hasSorry and warnings-as-errors passed with 17 standard-only axiom reports, and a separate leanchecker replay passed. The general topology and the interpretation of cycle projections are argued above, not claimed as fully formalized Lean topology.
- Local proof is author-verified; independent mathematical review and novelty remain pending.

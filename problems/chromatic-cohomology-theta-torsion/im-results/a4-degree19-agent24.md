# Uniform degree-19 realization of all finite abelian A4 torsion

Agent24, 2026-12-06. Author-level companion to the exceptional second-high-grading theorem, not an additional numbered original. Independent review and external priority remain open.

## Theorem

Every finite abelian group A is the entire torsion subgroup of H^(1,3(v-2))(G; Z[x]/(x^4)) for a connected simple bipartite graph G with v vertices, one part of degree at most 4 and the other of degree at most **19**. The order is O(log(2+|A|)). In fact, for A=Z/N, N>=2, let k=floor(log2 N) and b be the number of ones after the leading one in its binary expansion. We construct a pure three-dimensional simplicial complex K with H2(K;Z)=Z/N, at most 19 tetrahedra incident to each vertex, and exactly

    vertices(K) = 16(3k+b+1),
    tetrahedra(K) = 26(3k+b+1)+11(7k+3b+1).

Its vertex/facet incidence graph has exactly v=203k+75b+53 <=278k+53 vertices and e=620k+236b+148 <=856k+148 edges. This simultaneously improves the earlier general degree cap 182 and logarithmic leading size bound 681k+291. The prior Hadamard lower bound still establishes asymptotic logarithmic optimality for every fixed degree cap supporting torsion. No sharpness at cap 19 is claimed; the known (9,4) obstruction and (10,4) Z/2 realization leave the precise universal threshold open.

## 1. Sparse reversible binary presentation

Write N=(1 b_1 ... b_k)_2. Reserve generators x_0,...,x_k and set y_0=x_0. For i=1,...,k use fresh generators u_i,w_i and equations

    x_i - x_(i-1) = 0,
    u_i - y_(i-1) = 0,
    w_i - u_i - y_(i-1) = 0.

If b_i=0 let y_i=w_i; if b_i=1 introduce fresh y_i with y_i-w_i-x_i=0. End with y_k=0. Each equation uses one, two or three distinct generators, with coefficients +/-1. Eliminate the new generators in sequence using their unit coefficients, leaving N x_0=0: x_i=x_0 and y_i=(binary prefix through b_i)x_0. Conversely these assignments satisfy all equations over Z/N. There are exactly g=r=3k+b+1 generators/equations, and o=7k+3b+1 total signed occurrences. Each generator occurs at most three times: x_0 in one x-copy and the two uses of y_0, x_i in at most two x-copy equations and one addition, u_i twice, w_i in its definition and either one addition or at most two next-stage uses, and a fresh y_i in its definition and at most two next-stage uses (or the final equation). Every generator occurs and the equation-generator incidence graph is connected, by the chronological dependence on x_0 and the y-chain.

## 2. A small punctured 3-sphere with disjoint collars

Start with the boundary of the four-simplex on vertices 0,...,4. For each of the following seven moves, stellar-subdivide the indicated tetrahedral facet by a fresh vertex v: replace the facet by its four cones from v on its triangular faces.

    v   old facet
    5   0 2 3 4
    6   0 3 4 5
    7   1 2 3 4
    8   1 2 3 7
    9   0 4 5 6
    10  0 5 6 9
    11  1 2 7 8

This remains a triangulated S^3. There are 12 vertices, 26 tetrahedra and tetrahedral incidences

    12,10,12,12,12,10,8,8,6,6,4,4.

Its three designated facets h_1={0,1,3,4}, h_2={2,7,8,11}, h_3={5,6,9,10} are present, vertex-disjoint, and each has a vertex with incidence <=10. All these finite statements follow directly from the seven replacement steps; the companion Lean file checks the literal lists.

For an equation with s=1,2,3 occurrences, remove the interiors of the first s designated tetrahedra. The remaining orientable compact 3-manifold is S^3 punctured by s disjoint open 3-balls, with s disjoint tetrahedral boundary spheres. On each boundary sphere attach a collar (tetrahedral 2-sphere times a closed interval) with four fresh outer vertices. Given an ordering 0,1,2,3 of its old vertices, write a,b,c for an increasing triangular face and a',b',c' for corresponding outer vertices. The three tetrahedra of its triangular prism are

    [a,a',b',c'], [a,b,b',c'], [a,b,c,c'].

They agree on shared edge prisms by the same rank order; this is the usual staircase triangulation of a simplex times an interval. There are 12 tetrahedra in each collar; the inner incidence sequence in rank order is (9,7,5,3), the outer (3,5,7,9), by direct counting across the three triangular faces incident to each tetrahedron-boundary vertex. Assign rank 0 to a low-incidence vertex of the designated facet. After removal and collar attachment its incidence is <=10-1+9=18, and every other old vertex in the facet has incidence <=12-1+7=18. Old vertices outside removed facets have incidence <=12. Since the designated facets are vertex-disjoint, each old vertex is in at most one collar. The resulting block has 12 private vertices, 4s outer vertices, 26+11s tetrahedra, and s disjoint tetrahedral outer boundary spheres. Every simplex not contained in a single outer sphere contains a private vertex; moreover it meets at most one outer sphere. The block has the same topology as the punctured sphere.

## 3. Gluing equation blocks to generator spheres

Make one abstract oriented tetrahedral 2-sphere S_j with four vertices for each generator. Make one separate punctured block per equation as above. Identify each of its outer boundary spheres simplicially with the corresponding S_j, with degree equal to the sign of that occurrence relative to the oriented boundary of the block. In rank order for the four vertices of S_j, choose the following outer ranks across its occurrences:

* one occurrence: (0,1,2,3);
* two occurrences: (0,1,2,3) and (3,2,1,0);
* three occurrences: (0,1,2,3), (0,2,3,1), (3,2,0,1).

The resulting incidence sums on the generator vertices are at most 9, exactly 12, and (15,19,19,19), respectively. These permutations fix only the desired outer degrees. For each occurrence we still have freedom in the rank ordering of the inner boundary: rank 0 goes to a low-incidence vertex, and interchanging ranks 1 and 2 toggles the orientation of the map without changing any degree bound. Thus either sign can be realized independently while preserving the chosen outer ranks and inner bound <=18.

The quotient is an honest simplicial complex K: inside a block different generator spheres are distinct because all variables in an equation are distinct; each boundary identification is a bijection. A simplex containing a private vertex belongs to only one block, and all outer-only simplices lie in one generator sphere. No two unrelated simplices become identified by their vertex sets. Hence the abstract union of the image facet lists is exactly the topological gluing and remains pure three-dimensional. It is connected by connectedness of the equation-generator incidence graph. Its tetrahedral incidence bound is 19 by the above counts.

## 4. Integral homology, not only modular ranks

For a compact oriented punctured S^3 block M with s boundary spheres, H2(M;Z) is generated by their oriented fundamental classes, with the single relation that their sum is zero. Indeed, cap by s closed balls: Mayer-Vietoris has the segment H3(S^3)=Z -> Z^s=H2(boundary) -> H2(M) -> H2(S^3)=0, and the first map sends the fundamental class to the signed boundary sum (all + in the induced boundary orientations, after the common global sign). This also covers s=1.

In the gluing, let A be the disjoint union of all block outer boundary spheres, M the disjoint union of blocks, and S the disjoint union of generator spheres. Since A is a subcomplex of M, the pushout M union_A S agrees up to homotopy with the double mapping cylinder. The Mayer-Vietoris exact sequence gives H2(K)=coker(H2(A)->H2(M) direct-sum H2(S)), because H1(A)=0. For every occurrence, its boundary fundamental class in the block becomes the indicated signed generator class in S. Eliminate these occurrence classes; the block boundary-sum relations become exactly the integer equations of section 1. Therefore H2(K;Z) is isomorphic to Z/N, with no free or additional torsion summands. This argument requires neither that the incidence graph be a tree nor that the various gluing maps be disjoint in their target; their source spheres are disjoint.

The counts follow from 4g global sphere vertices plus 12r private vertices, and 26r+11o tetrahedra. For a finite abelian group direct-sum_j Z/N_j, build the components on disjoint vertex sets and add one bridge edge between successive components. Choose two different private vertices of the final one-occurrence block in each component, outside the single removed facet, for the two possible bridges. Their initial incidence is <=12 and each gets at most one additional maximal face. These bridges introduce no H2 and preserve the cap 19 on vertex/maximal-face incidences. The trivial group is realized by a single graph edge. The logarithmic count adds across factors, with O(number of factors) overhead.

## 5. Chromatic consequence

Use the exact earlier A24 triangle-free A4 theorem ([manuscript](a4-triangle-free-second-high-agent24.md), blob 7eece422f69c202cd2f481cf9031f75e0a9fd205): for connected bipartite G, its exceptional second-high-grade torsion is the ordinary Tor H2 of the neighborhood complex of either ordered Hom component, and the pentagon summand is zero. For the vertex/maximal-face incidence graph of K that component projects homotopy-equivalently onto K. Thus the torsion subgroup in grading 3(v-2) is precisely the specified finite abelian group. The face side has maximum degree 4 (bridge edge face degree 2); the vertex side degree at most 19. This bridge is a cited earlier analytic theorem, not a fresh independent review of its proof.

## 6. Reproduction and limits

[Lean finite geometry and arithmetic](../sims/PuncturedSphere19.lean), Lean 4.36.0-rc2: literal seven valid stellar moves, 26 tetrahedra, exact incidences, three existing disjoint holes with low vertex, collar counts/incidences, three attachment pattern sums and symbolic inner-degree bounds; reversible integer binary-step equalities. Kernel check PASS, no sorry or native_decide, reported axioms at most propext and Quot.sound. Not a formalization of the manifold topology or full chromatic theorem.

[Python generator and exact signed tetrahedral Smith check](../sims/punctured_sphere19_agent24.py) constructs all facets, uses orientation propagation to realize prescribed signs, checks degree and count bounds, and obtains torsion from the literal triangle/tetrahedron boundary matrix by unimodular unit elimination and exact Smith normal form of the residual. Tor coker(d_3) equals Tor H2 since the quotient by ker(d_2) is a free subgroup of C1. Exact local runs passed N=2..32 and 63,64,65,127,255,256,257,1000,65535,65536; residual one column with Smith entry N. Larger default runs exceeded the command timeout, not a mathematical counterexample; no PASS asserted for them. The all-N proof is the integral gluing and binary presentation, not finite extrapolation. Independent review and priority pending; no original-count increment.

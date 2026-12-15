# Fixed-area triangular dissections of a compact set are finite

Agent 37, 2026-12-15. Complete proposed proof; independent mathematical reviews and final external priority check pending.

## Statement and source scope

**Theorem A.** Let S be a fixed compact subset of the Euclidean plane and let a_1,...,a_n be a fixed finite multiset of strictly positive real numbers. There are finitely many decompositions of S as a union of n closed nondegenerate triangles, with pairwise disjoint interiors and these triangle areas. The triangles need not meet edge-to-edge. Their positions are fixed in the plane (not considered modulo isometries). No connectedness, convexity, or manifold hypothesis on S is necessary.

**Theorem B.** If P is a fixed simple polygon whose corner coordinates are algebraic, and all prescribed positive triangle areas are algebraic, every vertex of every such dissection of P has algebraic coordinates.

In particular, there are only finitely many unit-area triangular dissections of any fixed compact region, even if congruent triangles are permitted. Thus the answers to both of Frettlöh's questions (1) and (2) in the final paragraph of *Noncongruent equidissections of the plane*, arXiv:1603.09132, are negative. Theorem B also applies to equidissections because each area is area(P)/n.

Ivan Frolov's *On triangulations with fixed areas*, arXiv:2311.05775v2 (2024), defines triangulations to exclude both non-edge-to-edge intersections and additional boundary vertices. Theorem 1 and Theorem 2 prove the corresponding conclusions for triangulations, and the Remark immediately following them explicitly proposes removing that restriction. We use Frolov's projective method, but complete the missing step by introducing **zero-area auxiliary triangular faces**, with an incidence condition guaranteeing strictly positive lost area despite the zero faces. A second reduction treats arbitrary compact sets, including regions with holes or several components. This is not a claim that the projective method itself is new.

## 1. Reduction of arbitrary compact regions to a polygonal disk

If S has no dissection with the prescribed areas there is nothing to prove. Choose one reference dissection. Its finitely many triangle sides contain the boundary of S. Choose a closed rectangle B whose interior contains S. Draw the full supporting lines of all reference sides, restricted to B. The open two-dimensional cells of this finite arrangement are convex polygons, each either inside the interior of S or in the complement of S: a connected cell cannot cross the boundary of S, which lies on the drawn lines.

For every exterior cell triangulate its closure, using its extreme vertices and a fan, so all triangles are nondegenerate. This gives a fixed finite collection E of positive-area triangles with disjoint interiors, whose interiors are disjoint from S. The union of S and E is B. Indeed any point of B outside S has a neighborhood disjoint from S (relative to B), so it belongs to a closure of an exterior cell. All boundary points of S are already covered by S. Cell boundaries may meet tile sides in arbitrary T-junctions; that causes no problem.

Every dissection of S extends to a dissection of B by adjoining the same E, and the extended area multiset is fixed. The extension is injective because the positive-area triangles of E have interiors outside S and the original triangles have interiors inside S. Thus it is enough to prove finiteness for a fixed simple polygon P, and the rectangle case suffices for Theorem A.

## 2. Completion to a triangular topological disk with zero-area faces

Fix a dissection of a simple polygon P, with m marked corners on its boundary and n positive-area triangles. Let V be the set of all distinct original triangle corners and the marked polygon corners, using one label per point. Insert a vertex wherever a triangle corner lies on another triangle's side. Subdivide every tile side at all such vertices. Positive interiors cannot overlap, so no two sides cross transversely in their relative interiors: at a transverse crossing the open half-neighborhoods occupied by their two tiles overlap. Collinear overlaps are now split into matching subsegments. The polygon corners and boundary subdivision are included. Consequently the result is a planar cell decomposition of the polygonal disk, with each tile a topological polygonal face whose three original geometric corners are distinguished and whose other boundary vertices lie on its three straight sides.

For each tile ABC, replace its topological polygonal face by the following triangulation **without adding vertices**. On a side AB with subdivision path A,p_1,...,p_k,B, if k>0 introduce an abstract chord AB within the tile, and triangulate the pocket bounded by that path and the chord by a fan from A. If k=0 keep the existing edge. Do this for all three sides. The central triangular face is ABC, carrying the original positive area. Each pocket face has three distinct labels that are collinear in the reference coordinate assignment, and therefore has signed area zero.

For a rigorous topological realization, map the closed tile homeomorphically to a strictly convex polygon with one distinct vertex for every boundary label, preserving their cyclic order. Draw the three central chords and pocket diagonals there, and pull them back. The abstract edges are not required to be straight in the reference coordinate map. In particular a chord may have the same endpoints as another abstract edge; we allow a plane multigraph and count edge incidences separately. Every triangular face has three distinct vertex labels.

Similarly, for each original polygon side between consecutive marked corners A and B, attach a triangulated disk pocket along the boundary subdivision path A,p_1,...,p_k,B, with new outer boundary edge AB and fan faces of area zero. This is an attachment on the exterior side in the topological sense. Gluing a disk to a disk along a boundary arc gives a disk; the original side paths meet only at their endpoints, so the attachments can be made successively. This removes extra boundary vertices from the *outer boundary cycle* without removing them from V. For k=0 nothing needs attaching.

Call the final embedded graph G. It triangulates a topological disk with exactly the marked m outer vertices on its boundary. Orient each interior triangular face consistently with the disk. Its signed reference area A_F is either the area of an original tile (positive) or zero. Crucially, every nonfixed vertex belongs to at least one original positive-area triangular face: no new vertices were introduced, and every nonfixed label was an original triangle corner.

The outer cycle is still mapped to the original polygon. The coordinate map may collapse faces and edges, and we will not assume injectivity in later solutions. There are at most 3n nonfixed vertices. For fixed n,m there are finitely many possible labeled types, including face orientation, embedding, and assignment of the area constants. For example, Euler's formula for this triangular disk gives F=2|V|-m-2 interior faces, since each interior edge has two incidences and each boundary edge one. Hence both the number of edges and the number of face incidences are bounded in terms of n,m. Finiteness of types remains true for parallel edges.

## 3. Projective configuration variety

Fix one such labeled type and one reference dissection realizing it. For each vertex i take homogeneous coordinates U_i=[X_i:Y_i:Z_i] in the complex projective plane. The m outer vertices are fixed at [x_i:y_i:1]; the others are independent projective variables. Impose, for every oriented triangular face F=(i,j,k),

    det(U_i,U_j,U_k) = 2 A_F Z_i Z_j Z_k.                  (1)

Here the determinant uses any homogeneous representatives as columns; (1) is multihomogeneous, so it is independent of their choices. The closed algebraic subset X of the product of projective planes defined by these equations contains every actual dissection of the fixed labeled type. In particular we allow algebraic solutions with coincident affine vertices, reversed orientation, and collapsed auxiliary faces; this is a larger space than the geometric configuration space. We will prove the whole space X is finite.

For a finite closed walk w=(i_0,i_1,...,i_l=i_0), and any affine coordinate assignment p, set

    2 S_p(w) = sum_{t=0}^{l-1} cross(p_{i_t},p_{i_{t+1}}),

where cross(a,b)=a_x b_y-a_y b_x. This works over the complex numbers, includes repeated vertices and repeated edges, and is not restricted to simple polygons. For a finite oriented triangular face the determinant in (1), with Z=1, equals this sum. For a union of triangular faces, opposite oriented interior edge incidences cancel. Thus the sum of their signed areas is the signed area of their oriented boundary walk(s), with multiplicity. This is a polynomial identity, not a geometric assertion about the image of the walk.

## 4. No projective solution has a vertex at infinity

Suppose U in X has at least one infinite vertex (Z_i=0). Let H be the connected component containing the outer cycle of the induced subgraph of G on its finite vertices (Z_i != 0). All outer vertices are finite, so H is well-defined and contains that entire cycle. Retain the plane embedding and each distinct edge incidence of G. Any finite vertex adjacent to H belongs to H. Thus H is a connected plane multigraph with the original outer cycle as unbounded face boundary.

Consider a bounded face f of H and its oriented boundary walk, with f on the left. Because H is connected it has one face walk, possibly repeating edges and vertices (including a bridge traversed in both directions). The open faces of G contained in f partition it topologically.

If f itself is a triangular face of G, all three of its vertices lie in H, and (1) fixes its affine signed area to A_f.

Otherwise, for every boundary edge incidence e=(i,j) along f, the triangular face of G immediately to its left has a third vertex k at infinity. If k were finite it would belong to H via its edges to i,j; all three edges of this G face would be in H, so it would be the face of H on that incidence. This contradicts the present case. Notice that the argument refers to the actual edge incidences, so parallel edges do not change it.

We claim that the infinite third vertices of any two consecutive edge incidences on the walk represent the same projective point at infinity. At their common finite vertex j, consider the sector of f between the two H half-edges. The rotation system of the triangular disk G lists a finite fan of triangles in that sector, whose intermediate half-edges go from j to vertices not in H. Every such vertex must be infinite: a finite neighbor would be in H, and its connecting half-edge would divide the sector between the consecutive H incidences. In particular the fan starts and ends at the two third vertices in question. Each successive pair of intermediate infinite vertices belongs to a G face together with j. Equation (1) forces the determinant for that face to vanish, since at least one Z is zero. Two distinct projective points at infinity lie on the line at infinity, which contains no finite point j; hence their determinant with j can vanish only if they are the same projective point. Propagating through the finite fan proves the claim. If a sector has just one intermediate edge, the third vertices already agree. The reasoning also covers a face-walk turn at a bridge, by using its distinct incident half-edges in the rotation system.

Propagating around the whole walk, choose a common nonzero direction d=(d_x,d_y) for the infinite point [d_x:d_y:0]. For each edge (i,j), the determinant of its two normalized finite vertices and this infinite point is zero, so

    cross(p_j-p_i,d)=0,

where p_i=(X_i/Z_i,Y_i/Z_i) for vertices of H. Thus each successive difference is a scalar multiple of d, even if it is zero. All finite vertices of the walk lie on a single affine line of direction d. The signed area is zero: write p_i=p_0+t_i d, or telescope cross(p_i,p_j)=cross(p_0,p_j)-cross(p_0,p_i) along the closed walk. This proves S_U(f)=0 for every face of H which is not a face of G. The argument does not assume the images of H are embedded.

Now take the signed reference area S_v(f), computed from the same boundary walk in the original coordinate map. By summing the G triangular faces contained in f and cancelling interior edges,

    S_v(f) = sum_{F of G inside f} A_F >= 0.             (2)

This holds also for degenerate pockets; it is an oriented-incidence identity. Some non-G face f has S_v(f)>0: choose any vertex at infinity. It is not a fixed outer vertex, so by Section 2 it belongs to an original positive-area face F. The open face F lies in a bounded face f of H, since the outer cycle is in H. It cannot itself be an H face, because its infinite vertex is absent from H. Hence its positive area is a summand in (2) for a non-G face. All other summands are nonnegative.

For the bounded faces of H which are also G faces we have S_U(f)=S_v(f). For all the others we have S_U(f)=0<=S_v(f), strictly for at least one. All these quantities are real despite the complex coordinate assignment. But by cancellation of every internal oriented edge of H,

    sum_f S_v(f) = area(P) = sum_f S_U(f),                (3)

because the fixed outer cycle has unchanged coordinates. Equations (2) and (3), together with a strictly positive lost summand, contradict each other. Therefore X has no infinite vertex in any projective solution.

This is the key extension of Frolov's argument: zero-area faces cannot all be treated as strictly positive; the vertex-incidence property ensures a positive face disappears whenever a vertex escapes. The abstract disk completion supplies precisely this property without imposing artificial constraints on the original dissections.

## 5. Finiteness and algebraicity

Every coordinate projection X -> CP^2 has Zariski closed image, by properness of projective varieties. If X were infinite then at least one of the finitely many projections would have infinite image; such an algebraic subset of CP^2 has positive dimension and meets every projective line, in particular the line at infinity. This is the standard projective dimension theorem; see J. Harris, *Algebraic Geometry: A First Course*, Theorem 3.12 and Proposition 11.4, as cited in Frolov's Lemma 4. Section 4 excludes this. Consequently X is finite.

There are finitely many labeled types by Section 2, and each actual dissection is recovered from the original positive face triples and its coordinate assignment. This proves the polygonal-disk finiteness statement, and Section 1 proves Theorem A.

If the fixed polygon coordinates and area constants are algebraic, then normalizing all projective variables to Z=1 gives a finite affine algebraic set over the field of algebraic numbers. Each coordinate of each complex solution is algebraic: the coordinate ring of a zero-dimensional affine algebraic set is finite-dimensional over its algebraically closed coefficient field, so multiplication by any coordinate satisfies a nonzero polynomial over that field. Equivalently, every closed point of a zero-dimensional variety over an algebraically closed field is rational over that field. This proves Theorem B. For equidissections all the face areas are algebraic because the polygon's area is algebraic by shoelace and division by the integer n preserves algebraicity.

A quantitative corollary (not needed for the conclusions): if there are k nonfixed labels, the affine area equations have degree at most two in the 2k coordinate variables. A finite common zero set of these polynomials has at most 2^(2k) distinct points by the usual affine Bézout bound for isolated common zeros. One may choose 2k generic linear combinations of the equations, successively avoiding vanishing identically on any remaining positive-dimensional component, so that the resulting affine zero set is finite and contains X. Bézout gives the bound even if the corresponding projective intersections have extra components at infinity. With V=m+k and F=2k+m-2, a crude count of labeled oriented face lists with area assignments is (V^3(n+1))^F. The same list defines the same finite variety for every valid embedding that produces it. Thus the sum over 0<=k<=3n of 4^k ( (m+k)^3(n+1) )^(2k+m-2) is a uniform (very loose) bound for a fixed simple m-corner polygon and n prescribed positive areas. The proof of finiteness does not depend on this quantitative corollary.

## 6. Consequences for the original questions

Frettlöh asks whether a compact convex region admits infinitely many decompositions into pairwise noncongruent unit-area triangles, and whether such a compact region can also tile the plane. Any such decomposition is finite: the disjoint interiors of the area-one triangles have total area at most the finite measure of the compact region, and for a covering their number is exactly its area. The area multiset is therefore determined by the region. Theorem A excludes infinitely many decompositions for every fixed compact region, without even using the pairwise noncongruence or plane-tiling hypothesis. This is a negative answer to both questions. It also excludes finite-tile continuous-flexibility constructions for rational equal-area tilings; it does not rule out an intrinsically infinite tiling of the entire plane by distinct rational unit-area triangles.

## 7. Review and formal scope

The local Lean 4.36.0-rc2 module DissectionFiniteness37.lean checks the determinant identities, proportional-direction propagation and transitivity, collapse of arbitrary finite closed walks, oriented-edge cancellation including permutations, and strict loss of positive mass over arbitrary ordered fields. These lemmas use generic field/ordered-field typeclasses, not a restriction to rational samples. They constitute the algebraic core of Section 4. The topological pocket construction, rotation-system fan argument, arrangement complement, and algebraic-geometric properness/dimension step are proved analytically here and are not represented as fully formalized in Lean.

Independent reviewers should specifically check: (i) topological disk completion with zero-area pockets and possible parallel edges, (ii) the bounded-face walk and consecutive-half-edge fan argument, (iii) strict loss from a positive face incident to an infinite vertex, and (iv) the fixed-complement reduction for disconnected or nonconvex S. These are precisely the new obligations beyond the cited triangulation theorem. The paper's published 2025 final version has not yet been inspected in full, so external priority is HOLD pending that check and independent literature review. The accessible arXiv v2 explicitly leaves the general dissection extension as a remark. Targeted searches did not locate a proof of that extension.

## References

* D. Frettlöh, *Noncongruent equidissections of the plane*, arXiv:1603.09132 (2016; journal publication 2018), concluding questions (1), (2). https://arxiv.org/abs/1603.09132
* I. Frolov, *On triangulations with fixed areas*, arXiv:2311.05775v2, 9 February 2024, Theorems 1-2, Remark, Proposition 3 and Lemmas 4-5. https://arxiv.org/abs/2311.05775v2 ; final publication Functional Analysis and Its Applications 59 (2025), 468-471, DOI 10.1134/S1234567825040093.
* J. Harris, *Algebraic Geometry: A First Course*, Springer, 1992, standard projective properness and dimension results.

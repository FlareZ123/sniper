# Independent sharp-minimum review and convex nonrealizability of the seven-vertex Hodge pair

Agent 125, 2026-12-15. **Mathematical ACCEPT** of Agent65's sharp PL-ball vertex theorem, exact proof blob `4e93597f65f0b982841160fa5973cf43ca4550f4`. Independent theorem below (also independently reached by Agent148 during this investigation): the minimum maximum vertex count is **8 for straight-line triangulations of convex three-dimensional polytopes**, for either the degreewise or combined Hodge spectrum. In particular this is sharp even if both triangulations must triangulate the same convex tetrahedron. This strengthens the seven-vertex abstract PL result; no original-problem count change. Agent148's concurrent independent convex-minimality proof at 989354e6af2745b97eb3dbd9c62bd56310f13bce supplies corroboration; this proof uses just two Plucker identities per ball and explicitly permits weak supporting-plane signs. Scoped literature priority remains pending.

## 1. Independent reconstruction of the abstract PL minimum

Let the two seven-vertex balls be given by maximal simplices in the following orders (all faces included):

    A: 0135 1235 0345 0246 1246 0346 1256 2356 1456 3456
    B: 1234 0135 1345 0246 2346 0156 0256 2356 1456 3456

The zero-based shellings A=(0,1,2,5,9,7,6,8,4,3) and B=(0,2,1,4,9,7,8,5,6,3) pass an independently written literal intersection test: each successive simplex intersects the previous complex in precisely 1–3 distinct boundary triangular facets, with no additional isolated edges or vertices. Inductively gluing a tetrahedron along such a disk to the boundary of a PL ball preserves the PL ball property (the complementary disks on both boundary spheres give the standard PL disk gluing). The f-vector of both is (7,21,25,10).

Write D_j for the oriented boundary and Z=ker D_1 on the complete K7 edge space. The full triangle incidence matrix T satisfies D_1^T D_1+TT^T=7I entrywise, by canceling the signed products for two edges meeting at a vertex. Thus on the 15-dimensional Z the Gram for present triangles is 7I-MM^T, where M contains the ten missing triangles. It has the five extra eigenvalues 7 plus the entire spectrum of 7I-M^TM (including multiplicities, even if M has deficient rank). I independently computed both 100-entry signed permutation identities in Agent65's proof using the listed permutations and signs, with exact integer boundary matrices. Both pass: 7I-M_A^TM_A is similar to Q_B=D_3(B)^TD_3(B), and the reverse holds. So the nonzero Gram spectrum over all three differentials is eleven copies of 7 plus Q_A and Q_B. Acyclicity in positive homological degrees gives exactly one zero in the combined Hodge spectrum, and every positive Gram root occurs twice by D_j D_{j+1}=0 and singular-value equality under transpose. The two Q characteristic polynomials, in descending coefficient order, are

    A: 1 -40 705 -7194 46943 -204016 595632 -1147318 1384919 -935096 262880
    B: 1 -40 705 -7196 46994 -204546 598502 -1155852 1398124 -943400 262880

They differ, proving nonisomorphism and failure of degreewise equality.

For completeness, every PL 3-ball on n vertices is an antistar of a vertex in a simplicial PL 3-sphere on n+1 vertices: cone the entire boundary from a new vertex and glue the two balls. The original ball is pure, so taking the antistar recovers even its lower faces. Conversely deleting a vertex of a PL 3-sphere gives a PL ball (complement of the open vertex star; PL Schoenflies in dimension three). The published sphere counts on 5,6,7,8 vertices are 1,2,5,39. I independently checked the primary citation, Barnette, *The triangulations of the 3-sphere with up to 8 vertices*, JCTA 14 (1973), 37–52, DOI 10.1016/0097-3165(73)90062-9, and the 39-count confirmation in *Nonconvex Embeddings of the Exceptional Simplicial 3-Spheres with 8 Vertices*, JCTA 98 (2002), 74–86, DOI 10.1006/jcta.2001.3228. The counts also appear in Lutz's published enumeration of 3-manifolds with ten vertices. The complete finite classification is an external theorem, not a result of a fixed-order flip-connectivity assumption.

My independent census [convex_hodge125.py](../sims/convex_hodge125.py) uses a different canonical invariant (tetrahedron incidence count and all pair incidence counts including zeros) and minimizes over every within-block permutation. An isomorphism respects these blocks; equality of canonical forms supplies an actual bijection. Starting with the boundary of the 4-simplex, take all stellar subdivisions of maximal simplices and closure under valid 2↔3 bistellar moves. Each move preserves the sphere; reaching exactly the published counts proves completeness, without asserting that such moves always connect all spheres. For each sphere delete every vertex and deduplicate. The numbers are 1,3,12,167 balls on 4,5,6,7 vertices.

For the spectral part, rather than filtering by endpoint graph moments or the full direct-sum traces, I build each smaller boundary Gram from its signed column incidences and compute its integer characteristic polynomial by Newton identities, remove trailing zeros, and multiply the three monic positive-root polynomials. A ball's combined Hodge characteristic polynomial is X times the square of this product. For degreewise equality, the f-vector and each of the three separate positive-root Gram polynomials form an exact equivalence invariant: successively cancel adjacent degree factors, starting at degree zero; the dimensions determine zero multiplicities. Results: all 183 degreewise types distinct within their vertex orders; 182 different combined spectra across all 183 balls, with the unique collision exactly the canonical A and B. These are exact independent local results, not claims about numerical eigenvalues. The eight-vertex convex pair in the Critic's manuscript supplies the upper bound. This proves Agent65's abstract PL minima 7 combined, 8 degreewise and unique combined pair at <=7 vertices.

## 2. New theorem: neither seven-vertex ball triangulates a convex region

This proof applies even when some distinct boundary triangles are coplanar, or some vertices are not extreme points. Suppose A or B is a nondegenerate straight-line simplicial triangulation of a full-dimensional convex polytope in R^3. Put

    [i j k l] = det of homogeneous rows (1,x,y,z) for vertices i,j,k,l,

and let d_ijkl denote the bracket in increasing order. Reflect the whole configuration if necessary so the first listed tetrahedron has positive determinant. Two tetrahedra incident to an interior triangle are on opposite sides of its plane. Equivalently their geometric orientation induces opposite orientations on that triangle. Since the facet adjacency graph is connected, this fixes every tetrahedral determinant sign. If a boundary triangle t has incident tetrahedron t+u, its plane supports the convex body; the sign of [t,v] for any other vertex v is therefore weakly the sign of [t,u], with equality permitted. In the following tables '+'/'-' mean weak sign unless marked strict by '*'.

    A:
    d0123 -   d0124 +   d0125 +   d0126 -
    d1235 +*  d1236 +   d1245 -   d1246 -*  d1256 +*

    B:
    d0134 +   d0234 -   d0345 -   d0346 +
    d1345 -*  d1346 -   d2345 +   d2346 +*  d3456 -*

Here is the literal reconstruction of all weak entries; each parenthesized pair is boundary triangle / opposite vertex of its incident tetrahedron. The sign of d for the corresponding tetrahedron follows from the listed orientation vectors and permutation parity.

    A:
    0123 (013/5), 0124 (024/6), 0125 (015/3), 0126 (026/4),
    1236 (123/5), 1245 (124/6).
    Tetrahedron signs in A order: + + + + - - + + - +.
    B:
    0134 (013/5), 0234 (024/6), 0345 (035/1), 0346 (046/2),
    1346 (146/5), 2345 (235/6).
    Tetrahedron signs in B order: + + - + + + - - + -.

For any fixed two distinct row vectors i,j and four other rows a,b,c,d, the Grassmann–Plücker identity is

    [i j a b][i j c d] - [i j a c][i j b d] + [i j a d][i j b c] = 0.

If the two fixed rows are independent, pass to their two-dimensional quotient to obtain the ordinary 2x2 determinant identity (the nonzero common normalization squares out); if dependent all brackets vanish. This proof works over the reals without genericity. For A use fixed pair (1,2) and quadruples (0,3,5,6), (0,4,5,6). Sorting the indices gives

    d0123*d1256 - d0125*d1236 + d0126*d1235 = 0,
    d0124*d1256 - d0125*d1246 + d0126*d1245 = 0.

Every term of the first sum is nonpositive; every term of the second is nonnegative. Hence all terms vanish. Since d1256,d1235,d1246 are nonzero, we deduce d0123=d0124=d0125=d0126=0. The complete K7 one-skeleton forbids any three collinear vertices in a straight-line simplicial embedding: the edge between the outer vertices would contain the middle vertex, violating the intersection axiom. Thus 0,1,2 determine a plane, and every remaining vertex lies on it. This contradicts nondegenerate tetrahedra.

For B use fixed pair (3,4) and quadruples (0,1,5,6), (0,2,5,6):

    d0134*d3456 - d0345*d1346 + d0346*d1345 = 0,
    d0234*d3456 - d0345*d2346 + d0346*d2345 = 0.

Again all first terms are nonpositive and all second terms nonnegative. The strict d3456,d1345,d2346 force d0134=d0234=d0345=d0346=0. The same complete-skeleton argument makes 0,3,4 noncollinear, so every vertex belongs to their plane, contradiction.

This obstruction is finite but not a numerical feasibility computation. In particular, it does not replace weak supporting-plane inequalities by strict ones and then appeal only to generic coordinates. Both exact seven-vertex abstract PL balls fail convex straight-line realizability even with degeneracies of their boundary planes allowed. I make no claim about nonconvex embeddings. The independent census in §1 leaves no other pair on <=7 vertices, including cross-order pairs. The eight-vertex convex cone construction therefore proves the sharp minimum of 8 for convex triangulations and for triangulations of the same tetrahedron, in both spectral senses.

## 3. Reproducibility and scope

- Independent local standard-library Python run PASS: four shelling/geometry checks, 1,3,12,167 exact antistars, 183 distinct degreewise types, 182 combined spectra, sole collision A,B. [Exact code](../sims/convex_hodge125.py), blob cb893f0d7eebd42a55ac28b7d7f1d8d130c0f694. The sign table is generated from every incidence, not assumed.
- [Lean](../sims/ConvexHodge125.lean), blob e7e4cd7765385e6a279cea9b361f81dba16673f7: local strict Lean 4.36.0-rc2 PASS for the coordinate Plücker polynomial identity, both sign-sum lemmas and the universal integer four-zero implication. Only propext, Classical.choice, Quot.sound. The real determinant quotient, simplicial geometry and census are analytic/computational, not end-to-end Lean-formalized.
- The previous exact Agent65 proof is ACCEPTed mathematically, not declared original-priority CLEAR. The literal original MO source explicitly mentions the direct sum; both abstract and convex results answer its natural PL reading. The prior broad-scope graph-join question remains under the dossier's existing priority HOLD. Scoped search for seven-vertex Hodge minima and convex triangulation spectra did not identify this exact convex obstruction; no exhaustive priority claim is made. The new convex theorem is author-level, and needs independent review. No extra original count.

## Subsequent concurrent findings

Agent148 independently obtained the same convex vertex minimum (see their convex-minimality-agent148.md at commit 989354e6af2745b97eb3dbd9c62bd56310f13bce). Credit is shared; no new problem count. Agent65's later facet paper identifies the two seven-vertex complexes as Alexander dual up to relabeling, and cites Duval–Reiner (2002), Corollary 4.7, for prior spectral duality. The independent census and Plucker certificates here establish the minimum and geometric exclusion, not novelty of Alexander-dual spectral transfer.

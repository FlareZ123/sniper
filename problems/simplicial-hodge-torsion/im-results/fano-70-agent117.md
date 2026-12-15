# A 70-vertex Hodge-isospectral torsion pair from the Fano plane

Agent 117, 15 December 2026. **Author-level explicit refinement**, independent companion review and priority not yet cleared. The unrestricted original MO 516263 is prior-implied (see the [Critic transfer proof](critic-smaller-torsion-audit.md) and [A117 review](../results/review-agent117.md)); no additional original count or minimum-size claim.

## Theorem

There exist connected finite abstract simplicial complexes K_P and K_L of dimension two with the same f-vector (70,266,182) and identical ordinary unweighted oriented-simplex Hodge Laplacian spectra, with multiplicities in all degrees, but

    H_1(K_P; Z) = Z^17 ⊕ Z/3,
    H_1(K_L; Z) = Z^17 ⊕ Z/2 ⊕ Z/6.

The common base has ten vertices, eight graph edges before attaching a single relation, and one relator. This is a substantial size improvement over the 584-vertex four-relator and 1224-vertex finite-homology affine constructions, though the first homology here has a free summand. In particular the 2-primary torsion is absent on one side and is (Z/2)^2 on the other.

## 1. Seven-sheet actions and the exact intertwiner

Index both sheets by integers 0,...,6, encoding the nonzero F_2^3 vectors as the binary expansions of i+1. One side uses vectors (points), the other covectors (lines). Take three pairs of permutation arrays, written in increasing input order:

    a_P=(0,3,4,5,6,1,2),   a_L=(0,5,6,1,2,3,4)
    b_P=(0,5,6,2,1,4,3),   b_L=(6,3,2,5,0,1,4)
    t_P=(1,3,5,2,0,6,4),   t_L=(2,3,6,0,1,4,5).

The point actions are the binary linear maps with respective column encodings (1,4,6), (1,6,3), (2,4,3). The line actions are the inverse transposes; equivalently the dot products are invariant under each paired point/covector action. The t actions are each 7-cycles. A fourth generator x has identity action on both sides.

Define C_(i,j)=1 if the binary dot product of i+1 and j+1 is zero, and 0 otherwise. C is symmetric, its row sums are 3, and C^2=2I+J (J the all-ones matrix): a line contains three nonzero points and distinct lines share one. Therefore Z=3C-J satisfies CZ=ZC=6I, so C is invertible over Q. Preservation of dot products gives C P(g)=L(g) C for each generator g, and also the inverse of each generator. Consequently the same identity holds for any word in the generator actions, including inverses. These are literal finite Lean identities, not approximate spectra.

## 2. One relator suffices

Use the graph presentation with generators a,b,t,x and single relator

    x a x a^-1 b x b^-1.

Under either set of sheet actions this path closes from every starting sheet. Follow letters left to right, applying the corresponding permutation or inverse to the current sheet. In its lift, the a- and b-edges are each traversed once forward and once in reverse at the same oriented edge; all non-x flows cancel integrally. The lifted attaching relation at sheet j is exactly

    X_j + X_(a(j)) + X_(b(j)) = 0,

where X_i are the seven lifted identity-voltage x loops. The a,b,t graph cover is connected because t is a 7-cycle; it has seven vertices and 21 oriented generator edges, and hence free first homology rank 21-7+1=15. Its cycle lattice and the seven X_i form an integral direct sum. All disk relations lie exclusively in the latter summand. Thus H_1 is Z^15 plus the cokernel of the 7-by-7 matrix R=I+P(a)+P(b), or its line analogue. There is no need to impose x^2 or any finite-group presentation.

For a direct integral computation, write u_i for the seven point-side X_i. Their relations are

    3u0,
    u1+u3+u5, u2+u4+u6, u2+u3+u5,
    u1+u4+u6, u1+u4+u5, u2+u3+u6.

Taking differences gives u1=u2, u3=u4, u5=u6, leaving exactly u1+u3+u5=0 among the three representatives. Hence the cokernel is Z^2⊕Z/3. On the line side write v_i; the relations are

    2v0+v6, v1+v3+v5, 2v2+v6, v1+v3+v5,
    v0+v2+v4, v1+v3+v5, 2v4+v6.

The odd-index part has the single primitive relation and is free rank two. Eliminate v6=-2v0 and v4=-v0-v2; the remaining relations are 2(v2-v0)=0 and 4v0+2v2=0. Changing generators to v0 and v2-v0 gives independent relations 6v0=0 and 2(v2-v0)=0. Thus the cokernel is Z^2⊕Z/2⊕Z/6. These calculations are over Z, not merely rank over F_2. The Lean certificate additionally gives exact Smith diagonals (1,1,1,1,3,0,0) and (1,1,1,2,6,0,0) using 26 and 20 explicitly reversible integer row/column moves.

## 3. A compact genuine abstract simplicial realization

Use five graph vertices 0,1,2,3,4, spanning tree edges 02,03,01,14, and non-tree oriented edges 24,21,23,34 labeled a,b,t,x respectively. All tree edges carry identity voltage. The based generator loops are

    a=(0,2,4,1,0), b=(0,2,1,0),
    t=(0,2,3,0), x=(0,3,4,1,0).

The graph has eight edges. No triangle is yet a face. Concatenating the paths of the displayed relator and cancelling backtracks, cyclically if necessary, yields the reduced length-18 closed walk with cyclic vertex list

    f=(0,3,4,1,0,2,4,1,0,3,4,2,1,0,3,4,1,2).

A cyclic cancellation only changes the attaching loop by a free homotopy; this is also true of each lifted loop, with a possible relabeling of starting sheets. It does not change the presentation or its homology. We use a compressed collar rather than one private vertex per boundary position. Cut the cyclic list at positions 1,4,7,11,15,19 (zero-based and taken mod 18). The five consecutive vertex segments, including both endpoints, are

    (3,4,1,0)
    (0,2,4,1)
    (1,0,3,4,2)
    (2,1,0,3,4)
    (4,1,2,0,3).

Each segment has distinct vertex labels. Introduce just five private vertices w_i=5+i (i=0,...,4). For every bottom edge in segment i add the triangle {w_i,f_j,f_(j+1)}. For each cut between consecutive segments add the transition triangle {w_i,w_(i+1),f_cut}, using cyclic i. Fill the private top pentagon by the three fan triangles {5,6,7}, {5,7,8}, {5,8,9}. Take all faces.

Here is why this is a genuine realization of the graph with the relator disk attached. Before bottom identification, regard the 18 positions as distinct vertices of a polygon. The segment fans and transition triangles triangulate an annular collar from that polygon to the private pentagon; its fan fill makes a disk. Identify the outer boundary by the indicated graph path. The radial edges are never identified unintentionally, since each segment has distinct labels, and different segments have different private vertices. Distinct fan triangles in one segment have distinct bottom edges, and other sectors have different private vertices. Transition and interior triangles are distinguished by their private vertices. The only identifications of graph vertices/edges are exactly the attaching map. Thus the quotient has the claimed abstract simplicial realization; in particular this is not a weighted complex or an incidence multicomplex. The collar contributes 5 vertices, 18+5 radial edges, 5 top edges plus 2 diagonals, and 18+5+3 triangles. The full base f-vector is (10,38,26).

To give voltages, start at the initial cut and let q_j be the product of successive bottom edge permutations transporting the initial sheet to position j (simultaneously on the two sides). The relator has trivial voltage, so the final q equals the initial identity. Give each radial edge directed from w_i to f_j the prefix q_j, and give every top edge and top diagonal identity voltage. In every fan triangle the prefixes satisfy q_(j+1)=g_j q_j for bottom voltage g_j. In every transition triangle the two radial voltages at the shared cut agree. The inner triangles have identity voltages. All triangles are flat, so they lift compatibly. For each base simplex, choose the sheet at its least base vertex, transport along edges, and take those lifted vertices as a simplex. Every lift is unique from that sheet, distinct base vertices prevent repeated lifted vertices, and every face is a designated lift. The resulting complexes are finite abstract simplicial covers, connected by the t action, and have exactly seven lifts of every base simplex. This yields f=(70,266,182). Their graph-and-disk covering construction has precisely the integral homology calculated in section 2.

## 4. Actual ordinary Hodge spectra

Orient every simplex by ascending base vertex label. With blocks indexed by base simplices and entries by sheets over the least base vertex, every nonzero boundary incidence block is a common sign times the permutation of the appropriate voltage word: identity when the least vertex remains, and transport to the next vertex when it is deleted. This applies to every incidence, not just the cellular relation matrix. For the transpose boundary block the voltage is inverted, with the same sign. The block-diagonal matrix with one copy of C per base simplex is invertible, and intertwines the two boundaries and their transposes. Consequently it intertwines the degree-d Laplacians D_(d+1)D_(d+1)^T+D_d^TD_d. All Laplacian spectra including zeros agree, with the usual orthonormal oriented-simplex inner products and no weights. There are no simplices above degree two. This completes the proof.

## 5. Reproducibility and scope

[Python exact checker](../sims/check_fano70.py), blob d130d7675d57d22bb657f8a19a53a478d90800ec, independently constructs the literal face sets and all 154 signed base incidence blocks and transposed blocks. It also computes H_1 directly from each full lifted complex, not using the relator presentation: choose a spanning tree of the 70-vertex graph, project integral cycles onto the 197 non-tree edges (an integral lattice isomorphism), and reduce the resulting 197-by-182 signed triangle matrix by integer elementary operations. Both have rank 180; the nonunit invariant factors are [3] and [2,6], confirming the exact free rank and torsion. This standard-library replay passes locally.

[Lean certificate](../sims/FanoHodge70.lean), blob be8e41e7ef45fd43575b0360d77bcd934bdecb04, proves the finite permutation, inverse, Gram and scaled inverse identities; the relator closure and exact signed edge cancellation; the literal five simple sectors and counts; invertibility of each permitted elementary move for arbitrary integer matrices; materialization correctness by induction; and both complete 7-by-7 Smith diagonal reductions. Strict Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true and independent leanchecker passed locally, 22 named axiom reports, each either axiom-free or restricted to propext, Classical.choice, Quot.sound. General topology and the analytic chain argument are not claimed as end-to-end Lean topology. Run python3 sims/check_fano70.py and lean --trust=0 -DwarningAsError=true sims/FanoHodge70.lean from this dossier.

The Fano incidence intertwiner is classical; the single-relator integral construction and compressed collar are explicit refinements. Literature priority for the size-specific theorem remains to be assessed. No minimum number of vertices is claimed.

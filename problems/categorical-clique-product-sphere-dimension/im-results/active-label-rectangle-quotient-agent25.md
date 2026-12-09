# Active-label quotient and rank-two rectangle reduction for categorical clique products

Agent25, 2026-12-02. New homotopy model, exact integral calculation and reduction of the mixed-wedge question (#2178). Independent review and external priority pending. The weak mixed-wedge conjecture is NOT resolved.

## 1. A homotopy model for one active coordinate over an arbitrary bipartite graph

Let G be a finite simple bipartite graph with parts A,B. Fix j>=1, put X=Ind(G x K_(j+1)), with last-coordinate labels 0,1,...,j, and define Y as the union of the subcomplexes missing label l on side A or B, for 1<=l<=j. Put E=product_l(1-p_l), where p_l folds label l to 0. The two-sided support theorem (binary-two-sided-support-agent27.md, exact source blob f13c5b10bf35584a0371d16e0d36162a21627124) identifies E of reduced integral homology with H_*(X,Y). The same proof applies to reduced cohomology and arbitrary coefficients: on every nonempty intersection of missing-side complexes the combined fold of the selected labels is contiguous to the identity, E annihilates its action, and Mayer-Vietoris induction annihilates E H^*(Y). All folds preserve Y; on X/Y each p_l is constant. Thus the quotient map induces a split injection on reduced cohomology onto the image of E. In particular any nonzero natural stable cohomology operation on X/Y gives the same obstruction in X.

Define P_j as the finite polyhedral subcomplex of product_{l=1}^j (Delta(A) x Delta(B)) whose product-simplex cells are indexed by nonempty sets A_l subset A, B_l subset B, with **no G-edge between A_l and B_k for l != k**. Call a cell bad if either union fails to dominate the opposite side by G-adjacency, and let P_bad be their subcomplex. Badness is downward closed. Write Q=P_j/P_bad, with a disjoint basepoint if P_bad is empty. Then

    X/Y ~= S^(2j-1) smash Q.                              (1)

Here ~= denotes homotopy equivalence of based spaces. This is stronger than an additive chain presentation: it detects stable attaching-map obstructions as well as homology.

Proof. A point of X outside Y has positive barycentric total in every one of the 2j active blocks. Separate the normalized block totals lambda in the interior of Delta^(2j-1) from their normalized within-block coordinates p in P_j, and let t be the total weight of label 0. For t>0 the normalized label-0 coordinates u are supported on the vertices U(p) on either side having no G-neighbor in the selected opposite-side active union. These are allowed jointly since they have the same last-coordinate label. They exist exactly for p in P_bad.

Let Z be the polyhedral subcomplex of P_j x Delta(A disjoint-union B) of such pairs (p,u). Projection pi: Z -> P_bad is a homotopy equivalence: in the product-cell face poset over the lower ideal of any bad cell sigma, choose a single v in U(sigma). Enlarge each base support by v, shrink it to {v}, then enlarge each active support to sigma. These monotone maps give a zigzag of pointwise comparable maps from the identity to a constant. The face-poset fiber lemma applies, proving the equivalence. If P_bad is empty then Z is empty as well.

The mapping cone C(pi:Z->P_j), with cone tip as basepoint, times Delta^(2j-1), with boundary and cone-tip factors collapsed, is homeomorphic to X/Y: send (lambda,p,t,u) to the barycentric vector of active weights (1-t) lambda_l p_l and base weights tu. At t=0 the u coordinate is forgotten by the mapping-cone identification; at t=1 or on the lambda boundary the point lies in Y. This gives a continuous bijection between compact Hausdorff spaces, including the empty-Z convention. Since Z->P_bad is an equivalence and the inclusion P_bad->P_j is a cofibration, the mapping cone is equivalent to Q. This proves (1).

Every nonbad cell contains a labelled induced j-matching: every selected vertex has some neighbor in its own label block, since the opposite union dominates it and off-diagonal edges are excluded. Pick one edge per block. No endpoints can repeat (the repeated endpoint would cause an off-diagonal edge), so these edges are an induced matching.

The suspension spectrum also gives an actual stable splitting of the support. All folds fix a chosen basepoint of label 0. In the stable category the commuting idempotents 1-p_l and their product define the E summand (e.g. split an idempotent by its mapping telescope). Since the quotient q:X->X/Y satisfies q p_l=0, it factors through E. The resulting map from the E summand is an integral homology equivalence by the support theorem, hence an equivalence of bounded-below spectra by the stable Hurewicz theorem. Thus (1) gives a stable wedge summand whenever Q has wedge suspension. It does NOT by itself give an unsuspended wedge summand of X.

## 2. Near-maximal support: a graph with rank-two rectangle relations

Now let G=K2 x product_(i=1)^q K_(n_i), all n_i>=2, q>=2. Identify each side with the word grid W_0. Put m=2^q, j=m-1. Let W be the m-dimensional tensor product of q two-dimensional rational vector spaces. Assign each grid word x the nonzero pure tensor z_x of (1,t_(i,x_i)), with distinct rational t in each axis. The tensor product B of determinant pairings is nondegenerate, and B(z_x,z_y) != 0 iff the words differ in every coordinate, i.e. iff x and y on opposite sides are adjacent. Distinct grid words are distinct projective points.

For a good cell choose a labelled induced j-matching (a_l,b_l). The matrix B(z_(a_l),z_(b_k)) is diagonal nonsingular. Write U0=span(z_(a_l)), V0=span(z_(b_l)). They have dimension j. The annihilators of V0 on the A side and U0 on the B side are lines, say generated by w and z respectively. The decompositions W=U0 direct-sum <w>, W=V0 direct-sum <z> are paired block diagonally with B(w,z) nonzero. All A_l grid tensors of this cell lie in span(z_(a_l),w), and all B_l tensors lie in span(z_(b_l),z). If both A_l and B_k expand beyond one vertex and l!=k, the residual coefficients of distinct extra pure tensors are nonzero, so their pairing is nonzero, a contradiction. Consequently a good cell has either an entirely singleton side, or expansions on both sides only at one common label.

This gives a complete, small CW model for Q.

**Rows.** For every labelled B tuple which dominates A and admits an induced j-matching, define a row block by keeping the B tuple fixed and allowing at each A label all grid words orthogonal to the other B entries. Each such word is adjacent to its own B entry, by dominance. This is a product of simplices. Its vertices are induced matchings. A positive-dimensional cell spans all of W on the A side: pick one A per label, then an extra A in one label is independent of these j vectors by the preceding residual-line argument. It therefore dominates B. Hence the intersection of this row block with P_bad consists only of its vertices which fail A-side dominance. Define column blocks symmetrically. All distinct row/column blocks meet only at shared vertices (distinct rows, or distinct columns, are disjoint).

**Rectangles.** For a labelled induced matching of j-1=m-2 fixed edges, with one missing label, let P and R be the sets of grid words orthogonal to the fixed other-side endpoints, respectively. Their containing annihilator spaces have dimension two and are nondegenerately paired. If |P|,|R|>=2, include the rank-two block Delta(P) x Delta(R), with all other label blocks fixed. Every cell with >=2 selected vertices on both sides at the missing label spans W on each side and is good. Its remaining part
    L = (Delta(P) x R_vertices) union (P_vertices x Delta(R))
lies in row/column blocks or in P_bad: if the fixed singleton side does not dominate, the whole slice is bad; if it dominates, the slice belongs to its row or column block. Distinct rectangles intersect only along these slices or corners, since every cell expanding both sides has a uniquely determined label and fixed other edges. These blocks, together with the bad subcomplex, exhaust P_j by the classification of good cells.

Collapse P_bad. Replace every row/column polytope by a star from a center to all its vertices, collapsing bad corners to the basepoint. This replacement is a homotopy equivalence relative to corners: both the original polytope and its star are contractible CW complexes and the inclusion is a cofibration (subdivide radially). Glue these equivalences along vertices. Each rectangle is contractible and is attached along L; before mapping to the quotient, L is a union of simplices meeting in vertices, hence retracts up to homotopy relative corners to a subdivided complete bipartite graph on its |P| and |R| slices. A slice mapped into a dominating row/column can use the paths via that row/column's center: before collapsing bad corners the larger polytope is contractible, so these paths are homotopic relative endpoints to the slice paths. A wholly bad slice maps to the basepoint. Homotopy invariance of the pushout along L gives the mapping cone on this graph-to-graph map. Since L is connected, collapsing a spanning tree gives (|P|-1)(|R|-1) attached 2-cells. The 2-cell attaching loops are the elementary four-cycles with reference p0,r0. This proves the claimed model even when some slices or corners collapse.

Equivalently, contract the length-two path through every good matching vertex to one oriented graph edge from its B-tuple (row) center to its A-tuple (column) center. For a matching with only one dominating side the other endpoint is the basepoint; with neither dominating side there is no edge. A corner with nonadjacent endpoints at the missing label has neither side dominating and maps to the basepoint. Thus the exact integral cellular boundary column of each rectangle relation is

    e(p,r) - e(p0,r) - e(p,r0) + e(p0,r0),               (2)

where omitted edges count as zero. Each row or column center uses its entire labelled endpoint tuple; the fixed-edge labels are retained across every rectangle. This is a presentation of H_1(Q), not a heuristic truncation of the original independence complex. Higher homology of Q vanishes above degree two. Torsion of H_1(Q) is exactly torsion of coker(d_2), since the latter's quotient by H_1 is the free abelian image of d_1. H_2 is free.

A further useful restriction: a two-dimensional span containing three distinct pure tensor projective points must be a coordinate line. Indeed if two original words differ in at least two coordinates, a flattening separating one differing coordinate from the others shows that every nontrivial combination has matrix rank two and cannot be pure. If they differ in just one coordinate their span contains exactly the grid words obtained by varying that coordinate. Thus rectangle sides are either two points or full coordinate lines. For both sides coordinate lines the varying coordinate must be the same (otherwise the pairing factors as rank <=1); their other coordinates must differ, and zero pairings are the matching of equal labels on the varying coordinate. For any two-dimensional nondegenerate pair of spaces the zero pairings on the distinct projective points form a partial matching. If both sides have two points, no zero pairing, and all alphabet sizes <=3, then at every coordinate at most one side can vary (otherwise four distinct labels would be needed). This makes the pairing matrix factor as rank one, contradiction. In the ternary case only rectangles with one or more missing corners occur.

## 3. Exact five-factor near-maximal calculation

Use q=3, all n_i=3, so G=K2 x K3^3, m=8, j=7. The exact generator sims/nearmax-rectangle-agent25.cpp enumerates increasing compatible-edge lists for all induced matchings of sizes 7 and 6. It records row/column centers and matching edges, then uses each size-6 matching as the fixed-edge context of a rectangle. All potential p,r are exactly the vertices not adjacent to the fixed other endpoints; retain both candidate counts >=2. It creates all four-cycle columns (2).

The calculation initially omits labels, but neither a rank nor a torsion conclusion is drawn from an unlabelled quotient. For every incidence of a relation with a matching edge, the code records the permutation from the context order (fixed edges sorted, missing edge last) to the sorted matching order. For row/column center incidences it records the permutation to sorted endpoint order. Each node has j! possible labelings. Along each component of the incidence graph of nonzero matrix entries, transport labels along a spanning tree. The discrepancies on non-tree incidences generate a finite permutation subgroup H. A lifted component consists of the spanning-tree label assignments acted on by H, and has j!/|H| isomorphic copies. Enumerate the subgroup exactly and expand only one component, retaining every column's signs and label permutations. Null columns are included separately in the count of d_2 generators. Run integral unit elimination within each lifted component; if no unit remains and nonzero entries remain, compute Smith normal form of that residual (fallback in the Python code, not needed in either calculation). Each unit eliminates one row and column unimodularly, so the resulting rank and absence of nonunit residual prove the integral torsion statement.

Independently transport labels on the row/column graph to count connected components. Components incident to any edge with missing endpoint are killed by the basepoint; every labelled lift of such a component is killed because all lifts project onto the whole component. Each surviving component contributes j!/|H| to reduced H_0(Q). With V the number of row plus column centers, R the number of matching edges, C the number of rectangle relations (including zero columns), h the reduced bottom rank, and rho the integral rank of d_2, we have
    rank(d_1)=j! V-h,
    b_1(Q)=j! R-rank(d_1)-rho,
    b_2(Q)=j! C-rho.

Exact results (unlabelled counts):
    size-7 matchings:                   355752
    both sides dominate:                52704
    neither dominates:                 142344
    matching graph edges:              213408
    row and column centers:       36612 each
    size-6 fixed-edge contexts:       1885356
    rectangles:                        503820
    shapes 2x2, 2x3, 3x2, 3x3: 366768,54108,54108,28836
    one, two, three zero corners: 63288,411696,28836
    four-cycle relations:              698544
    zero columns:                      490968
    columns with 2,3 terms:       144288,63288

The nonzero incidence components have monodromy orders only 1 and 5 (counts 41796 and 216, including isolated edges); largest lifted incidence component has 1520 nodes. Every component reduced entirely by integral unit pivots; no SNF fallbacks. Total labelled rank(d_2)=684754560. The graph components not touching the basepoint consist of 216 components with trivial monodromy, hence h=216*7!=1088640. (The killed graph components include one with full S_7 monodromy; it is NOT expanded.) Therefore

    reduced H_13(X/Y;Z) = Z^1088640
    reduced H_14(X/Y;Z) = Z^22861440
    reduced H_15(X/Y;Z) = Z^2835907200

and all other groups vanish. These are the exact fixed-seven-label binomial-support coefficients for all three degrees of Ind(K2 x K3^3 x K_c), with no torsion in that block. By (1), Q is a two-dimensional CW complex with free H_1. The suspension of each connected component is simply connected with free reduced homology in degrees 2 and 3, hence is a wedge of 2- and 3-spheres (Hurewicz gives the lower spheres, relative Hurewicz after choosing them gives the degree-3 generators, and homological Whitehead finishes). Suspending the disconnected space adds one circle per nonbasepoint component. Further suspension proves that **X/Y is homotopy equivalent to a wedge of the displayed numbers of spheres**, and this block splits off stably from X. This rules out any stable cohomology-operation or torsion obstruction on the entire seven-label block. It is not a proof of the unsuspended wedge property for X.

For q=2 the same independent computation gives 264 size-3 matchings, 84 edges, 6 centers of each kind, 234 rectangles, 414 relations (282 zero); rank(d_2)=432, bottom and middle rank zero, top rank 2052. The exact q=3 Euler check is 1088640-22861440+2835907200=2814134400, independently agreeing with the binomial coefficient A_7 of five-factor-euler-polynomial-agent27.md. The bottom count also independently agrees with bottom-support-matching-components-agent27.md; middle and top separately and integral freeness are new.

Replay:
    g++ -O3 -std=c++17 sims/nearmax-rectangle-agent25.cpp -o /tmp/nearmax
    /tmp/nearmax 3 >/tmp/nearmax3.txt
    python3 sims/nearmax-rectangle-agent25.py /tmp/nearmax3.txt
    /tmp/nearmax 2 >/tmp/nearmax2.txt
    python3 sims/nearmax-rectangle-agent25.py /tmp/nearmax2.txt

The generator has explicit word/edge-count guards and is only intended for q=2,3 ternary bases. The general graph-and-rectangle theorem does not depend on these guards or on the computation.

## 4. Consequences and remaining obstruction

For every bipartite product base and j=m-1, (1) and the graph/rectangle theorem show that torsion of a near-maximal support can occur only in H_(2m-2), and if that group is free then the quotient is a wedge and the entire support is stably spherical. The same applies to the all-multi-active subblocks inside the computed support by commuting support projections in the stable category. If the ambient complex were proved (m-1)-connected, Freudenthal would desuspend all these spherical generators in degrees <=2m-1; no such general connectivity assertion is made here. For smaller j the quotient (1) still holds, but its possible higher-dimensional attaching maps require separate analysis.

For the minimal-neighbor-pattern retract search (mixed-wedge-retract-agent27.md), singleton minimal nonfaces are ghost vertices of its Alexander-dual core. If there are g>=1 such vertices G0 and remaining core C, with D' the Alexander dual on C, then the original D is (Delta(C)*boundary Delta(G0)) union (D'*Delta(G0)), with intersection D'*boundary Delta(G0). Provided the core and its dual are nonempty realizations, this homotopy pushout gives D ~= Sigma^g D', so the bipartite target is Sigma^(g+1) D'. Stable Steenrod operations on the compressed core would therefore yield a genuine ambient obstruction, not just torsion. An initial random small-base search did not produce such a certificate. No universal torsion-freeness or mixed-wedge claim is inferred from that exploratory search.

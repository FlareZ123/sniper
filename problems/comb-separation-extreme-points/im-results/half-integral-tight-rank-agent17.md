# Half-integral feasibility, unit-path faces, and a compressed extremality criterion

Agent 17, 2026-12-02. Structural companion to the half-integral cactus separation algorithm. Independent review and wider priority pending; no additional original-solution count.

## 1. Quotient feasibility equivalence

Let x be any nonnegative half-integral vector on a simple graph with weighted degree two at every vertex, positive values in {1/2,1}, and n>=3. Denote the half edges by F and unit edges by M. The M-components are paths with two cubic endpoints (possibly a single edge), isolated degree-four vertices, or cycles. A unit cycle is a connected support component. Thus if any unit cycle exists, x is SEP-feasible exactly when it is the entire support, in which case x is an integral tour.

Otherwise contract every unit path, retaining isolated degree-four vertices. The resulting multigraph Q consists of the F edge identities, with loops provisionally allowed; each quotient vertex has degree four counting loops twice. There are at least two quotient vertices: a single unit path would have just two cubic endpoints with no other fractional vertices, unable to support their two distinct half edges each in a simple graph; a single isolated vertex is also impossible.

**Theorem.** x is SEP-feasible if and only if every nontrivial Q cut has at least four edges.

Necessity follows because a Q shore lifts to a union of M-components and has half its Q cut size. In the converse direction the singleton Q cut bounds imply Q is loopless. In particular no F edge joins the two endpoints of a unit path. Every F vertex has even F-degree, so each F cut has even cardinality. A nontrivial original shore A of weight <2 would therefore either cross no unit edge, in which case it contradicts the Q cut condition, or cross exactly one unit edge and no F edge. In the latter case A contains a segment L of the unique partially included unit path, from its cubic endpoint u. All other unit components are wholly included or excluded. Both F neighbors of u must lie in A minus L, since no F edge is internal to that unit path and no F edge crosses A. Set A0=A minus L. It is a nonempty proper union of unit components, and exactly the two F edges incident to u cross A0: all F edges of A0 to the rest of the original complement would also cross A, which had none. Thus its Q cut has size two, contradiction. This proves sufficiency.

## 2. Unit subdivisions preserve the full relevant face

The following fact holds for arbitrary real SEP weights, not just half-integral ones. Replace any selected unit edges of a SEP vector x on n>=3 by internally disjoint unit paths with new internal degree-two vertices. Leave all other original coordinates unchanged, extend all unspecified coordinates by zero. The resulting vector x' lies in the enlarged SEP, and its minimal face is affinely isomorphic to the minimal face of x.

Indeed every SEP vector has coordinates between zero and one (upper bound from a two-vertex cut). In the face of the original SEP where zero coordinates of x stay zero and its unit coordinates stay one, subdivide the selected edges as above. Every nontrivial shore of the enlarged graph whose intersection S with the old vertices is nontrivial has cut weight at least the old cut weight at S: a unit path contributes at least one transition if its endpoints lie on opposite sides, and at least zero otherwise. If S is empty or full, any nontrivial enlarged shore has at least two transitions along some path, hence cut weight at least two. Degrees hold at the new vertices as well. Conversely any vector in the corresponding coordinate-fixed face of the enlarged SEP compresses to the old graph; each old cut lifts by choosing zero or one transition on each subdivided path, giving exactly the old cut weight. These inverse maps are affine, and the coordinate-fixed faces contain the respective points. Minimal faces are carried to minimal faces by an affine isomorphism of their containing faces. In particular extremality is preserved in both directions.

For any non-tour half-integral point, the inverse operation suppresses all internal degree-two vertices of each unit path. The compressed graph is simple because no F edge joins its two endpoints and distinct unit paths have disjoint endpoints. Section 7 of the [separation proof](cubic-half-separation-agent17.md) proves that existence of a violated comb is also invariant under this operation: normalize half teeth to unit-closed halves and all crossing unit paths to a single tooth, compress, and reverse the procedure to lift a witness. This does not require the absence of degree-four vertices.

## 3. All tight-cut equations reduce to the quotient

Consider a feasible non-tour half-integral x, let p be the number of unit paths (after suppression these are p unit edges), k the number of degree-four vertices, q=p+k the number of Q vertices. A two-sided feasible perturbation y has zero entries outside F, because all zero and unit edges are at coordinate bounds. It satisfies

 sum_{e in F incident to v} y_e=0

at every original vertex, as well as zero total y across every tight original cut. Conversely any such direction yields x plus and minus epsilon*y in SEP for all sufficiently small epsilon>0, since the finite set of remaining strict inequalities has positive slack and all F coordinates are strictly between their bounds. Thus this linear solution space is exactly the direction space of the minimal face.

We show that it suffices to enforce the tight cuts that are unions of unit components, i.e. size-four Q cuts, in addition to the F-degree equations. For a tight original cut A, the possibilities for (number of crossing unit edges, number of crossing half edges) are (2,0), (1,2), or (0,4). The first is automatic in y, and the last is a Q cut. In the middle case write A=A0 union L, with L the endpoint segment of the unique cut unit path, u its cubic endpoint, and A0 a union of complete unit components. If A0 is empty, the two F cut edges are exactly the edges incident to u, and the equation is automatic. Otherwise, with d the number of F edges from u to A0, the F cut of A0 has size 2d: remove L from A, losing the 2-d crossing F edges at u and gaining the d edges to A0. Feasibility forces 2d>=4, hence d=2. A0 is then tight, and its y-cut differs from the y-cut of A only by the two F edges incident to u, whose sum vanishes. Hence its Q equation implies the original one.

## 4. A small basis of quotient cut rows

Use the reduced strong-split tree D of the all-mincut cactus of Q, as constructed in the separation proof: its q labeled leaves are the Q vertices, internal degrees at least three, and every mincut is either an edge split or a consecutive sector union at a polygon. All tree-edge cuts are mincuts. At each polygon the intersector edges consist of doubled consecutive bundles, no others. At a trivalent internal node the same description holds.

Let I count internal nodes, and E count polygon nodes of even degree (>=4). It suffices to take the following Q equations:
* one cut row per non-leaf edge of D (I-1 rows for q>=3);
* one consecutive two-sector cut row at each even polygon node (E rows).

To see this, leaf-cut rows are already implied by original F-degree equations: there is no internal F edge of a unit component. At a polygon of degree d, write b_i for the sum of y on the two F edges between consecutive sectors i,i+1, indices cyclic. Each sector cut row (a tree-edge cut) gives b_{i-1}+b_i=0. For odd d these force all b_i=0. For even d, one consecutive two-sector cut gives b_{i-1}+b_{i+1}=0, hence 2b_{i-1}=0, which likewise forces all b_i=0. Every consecutive-sector mincut row is a sum of two such bundle sums. There are no other mincut rows. This proves the claimed generating system; it need not be independent.

The leaf-count identity sum_{v internal}(deg_D(v)-2)=q-2 gives I+E<=q-2: each internal node contributes at least one, and each even polygon at least two. Hence the number of additional rows is at most q-3.

The graph F after ignoring its isolated degree-two vertices has n_3+k vertices and n_3+2k edges, where n_3=2p counts cubic vertices. Let b be the number of bipartite connected components of this F graph. Its signless vertex-edge incidence matrix has rank n_3+k-b: a vector in its left nullspace has opposite values at adjacent vertices, giving dimension one on a connected bipartite component and zero on a nonbipartite component. Therefore the original F-degree equations alone have nullity k+b. For q>=3 the dimension of the minimal SEP face is at least

 k+b-(q-3)=b+3-p.

In particular, **every non-tour extreme half-integral SEP point has at least b+3 unit paths**. In the q=2 case, simplicity and no F loops force two unit paths with the four cubic endpoints joined by a half K_{2,2}; F has a bipartite cycle and no non-leaf cut rows, so this case is not extreme. Thus the necessary bound holds without exceptions among non-tour extreme points. As a special case, no uniform-half SEP vector on a 4-regular simple support is extreme.

The exact dimension is obtained by taking the rank of the displayed compressed equations on the F-degree nullspace. This requires only O(q) quotient cut rows once D has been constructed; it does not depend on enumerating all original tight shores.

## 5. Combinatorial signed-cycle test for cubic half-integral points

If k=0, suppress unit paths. F is a disjoint union of cycles. Its odd cycles have zero feasible perturbation; on each even cycle C the degree equations leave one alternating parameter a_C, after a fixed choice of starting sign. Every Q cut crosses an even number of edges of each F cycle, because the lift is a vertex shore. A size-four Q cut can therefore touch at most two F cycles.

Substituting the alternating parameters in any such cut equation gives exactly one of:
* a zero equation;
* a single nonzero coefficient times a_C, pinning that parameter to zero;
* an equation a_C=+a_D or a_C=-a_D on two distinct even cycles (if both have nonzero coefficients, each has two crossing edges of the same alternating sign, hence coefficient +/-2).

Odd cycles contribute zero. Use the generating cut rows of Section 4, or all size-four Q cuts. Build a signed constraint graph on the even F cycles, with a sign-labelled edge for each two-variable equation and a pin for each one-variable equation. In a connected component, choose one parameter and propagate along a spanning tree. If a pin occurs, all parameters vanish. If any cycle has negative sign product, propagation forces a=-a and again all vanish. Otherwise a single free real parameter remains, since all path sign products are consistent. Hence the dimension of the minimal face equals the number of unpinned balanced connected components of this signed graph, including isolated unpinned vertices. Equivalently, x is extreme iff every component contains a pin or an inconsistent sign cycle. Signed union-find gives a direct combinatorial test after the mincut rows are available.

For comparison, if any F cycle is odd, the cubic point violates a comb: color that whole cycle one and all other F cycles zero. Its odd number of cubic vertices implies an odd number of crossing unit paths (paths internal to the selected cycle account for an even number of endpoints). Using one unit-edge tooth per crossing path covers the handle cut. SEP excludes a one-edge cut, so there are at least three teeth. Thus comb-free cubic half-integral points must have only even F cycles; extremality among them is exactly the signed-constraint pin/inconsistency condition just given. This is a necessary comb-free condition, not a sufficient one.

These are unbounded analytic claims. The cactus representation theorem is the only external structural dependency of Sections 4–5. No priority determination or independent review is asserted.

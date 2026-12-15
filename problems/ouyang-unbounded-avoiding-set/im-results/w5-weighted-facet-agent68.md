# W5: weighted facet defects and thirteen missing pair-or-triple incidences

Agent 68, 2026-12-15, issue #5360. **Author-level analytic strengthening, independent review requested.** This uses no lattice-animal cutoff.

**Theorem.** Every inclusion-minimal finite positive-score universal W5 lattice witness satisfies
\[
d_2+d_3\ge13,\qquad 3d_2+d_3\ge27.
\]
If its \(3\times3\) occupied support-minimum matrix is nonadditive, the first inequality strengthens to \(d_2+d_3\ge14\). If the minima are additive and there are no empty exposed mixed triangular intersections, writing \(A\) for the number of same-palette pair supports without a fully shared right, we have
\[
5A\le d_2,\qquad d_2+A+2d_3\ge18.
\]
In particular, at zero pair gap, \(d_3\ge27\). Conditional on the inherited defect-20 theorem, the earlier facet-tree arithmetic and Helly inequality, these conclusions imply \(p\ge619\), \(e_6\ge377+(n-p)\), and on the zero-pair-gap branch \(e_6\ge410+(n-p)\). They do not prove a finite-group order bound or exclude unrestricted W5.

## 1. Notation and local geometric prerequisites

Use the universal six labels, palette circuit, occupied minima \(m_{ij}\), pair counts and incidence gaps of [the clean-facet theorem](w5-clean-facet-agent68.md). In particular
\[
d_2=S_2+M,\qquad
S_2=\sum_{J\ \mathrm{same}}(r_J-1),\qquad
M=\sum_J\sum_{F\supset J}(r_J-r_{FJ}).
\]
Here \(M\) counts all missing pair incidences, \(r_J\) is the global degree-two count of exact support \(J\), and \(r_{FJ}\) its count in a containing tetrahedron. A fully shared pair right is one present in every containing tetrahedron. A mixed degree-three right off its corresponding ordinary outer triangular face in an actual simplex cell is not shared with the other containing tetrahedron, and consumes one missing incidence of \(d_3\). Different such rights in different cells consume distinct incidences. Use the exposed-face and difference-lattice coset inheritance of A64, as detailed in the clean-facet manuscript.

Consider an occupied tetrahedral face \(F\) whose outer region is an ordinary homothetic simplex of its four labels, and whose four adjacent normals expose its four ordinary triangular faces. A local degree-two right is *bad* if its two predecessors are not on the corresponding outer edge. It is a boundary bad right if its predecessors lie on an ordinary triangle face (necessarily exactly one), and an interior bad right otherwise. In barycentric coordinates of the right (of total \(L+1\)), the former has three positive coordinates and the latter four. Define
\[
w_F=\#\{\text{boundary bad pair rights}\}+2\#\{\text{interior bad pair rights}\},
\qquad
j_F=\#\{\text{local degree-three rights off their corresponding triangles}\}.
\]
The important local facts are
\[
w_F=0\Longrightarrow j_F\ge3,\qquad w_F+2j_F\ge2.
\]
We prove both, not assuming any bounds on local cardinality.

## 2. Three triple defects are necessary in a clean simplex

When \(w_F=0\), the integrality, exact triangular propagation and gluing in section 2 of the clean-facet manuscript apply unchanged. All six edges are touched, all outer vertices integral (using saturated triangle difference lattices), \(L\) is a positive integer, and \(F\) lies in one integral-coordinate coset. Its ordinary triangular boundary is exactly the boundary of
\[
C=\{c\in\mathbb Z_{\ge0}^4:\ \textstyle\sum c_i=L,\ c_i\le b_i\},\quad
0\le b_i\le L,\quad b_i+b_j\ge L+1\ (i\ne j).
\]
All local pair rights are on edges, so a right with at least three positive coordinates cannot have occupied degree two. A right with four positive coordinates and occupied degree three counts toward \(j_F\). The canonical set \(C\) itself has negative score by the binomial count in the clean-facet manuscript. We prove that any discrepancy between \(F\) and \(C\) costs at least three such rights.

### Missing canonical points

Suppose \(D=C\setminus F\) is nonempty. Every point of \(D\) has all four coordinates positive because the ordinary triangular boundary is known. For each of the four coordinate directions \(i\), choose the first slice \(t=\min_{p\in D}p_i\) containing a missing point \(p\). All canonical points of smaller height in direction \(i\) are occupied.

In the canonical three-coordinate composition graph of this slice, build three edge-disjoint paths from \(p\) to its known occupied boundary: for each of the three other coordinates in turn, monotonically decrease that coordinate to zero, distributing the transferred units among the other two without decreasing either. This is feasible because their two caps sum to at least \(L+1\), exceeding the whole slice sum. The three paths are disjoint after their common initial vertex: along each path its designated coordinate is below its initial value, while on either other path that coordinate never decreases. Every path crosses an occupancy cut.

The common right of a transfer edge has all four coordinates positive (the decreased coordinate is still positive in the right even at the last step), is within all caps, and has an occupied preceding-slice predecessor. At a cut edge it has an occupied and an absent current-slice predecessor. Degree two is forbidden, so it has degree three, with exactly one absent predecessor. One such right accounts for at most two cut edges of this slice graph, because among its three current-slice predecessors precisely one is absent. Hence each direction \(i\) requires at least two distinct interior degree-three rights of this type.

A single counted right can serve at most three coordinate directions: it has a unique missing predecessor \(r-e_k\), and in direction \(k\) this would be the preceding-slice predecessor, which must be occupied for a counted right. Summing the at least eight direction-right incidences, each of multiplicity at most three, proves \(j_F\ge3\).

### Extra points, with no missing canonical point

Now \(C\subseteq F\), and suppose some point violates cap \(b_i\). Choose the first occupied slice \(t>b_i\) in direction \(i\).

If \(t=b_i+1\), its preceding slice is canonical and full. In this slice the other coordinates sum to \(L-b_i-1\); a shared right of any transfer edge has their sum \(L-b_i=\eta_i\). Every other cap is at least \(\eta_i+1\) by the pair constraint, so its preceding-slice predecessor is canonical and occupied. Every point of this extra slice on an ordinary triangular boundary is absent, by the known boundary. From an occupied point \(p\), all three other coordinates are positive. Choose the three cyclic monotone paths that transfer all units from the first to the second of these coordinates, from the second to the third, and from the third to the first, respectively. They reach the absent boundary. The paths have pairwise disjoint sets of shared rights: for example on the first path the right's second coordinate is strictly above \(p\)'s second coordinate and its first is at most \(p\)'s first, while on the second path the second coordinate is at most its initial value, and on the third path the first is strictly above its initial value. The three cut edges therefore yield three distinct interior degree-three rights by the preceding-predecessor argument.

If \(t>b_i+1\), the preceding slice is empty. Each occupied point has three same-slice candidate rights and at most one private right, hence at least two nonprivate same-slice rights. Any such nonprivate right must have all four coordinates positive and degree three: with a missing preceding predecessor its degree is at most three, and degree two at a right with at least three positive coordinates is forbidden. There cannot be only two such rights, since then every occupied point in this slice must belong to both of their occupied triples. Distinct rights in an affinely independent label simplex share at most one predecessor (equality of two ordered label differences forces the same ordered pair). At least one right has three predecessors, a contradiction if there are at most two nonprivate rights. Hence again \(j_F\ge3\).

Finally if there are neither missing nor extra points, \(F=C\), contradicting its inherited positive score. This proves the first local implication.

## 3. One boundary pair defect without triple defects is impossible

To prove \(w_F+2j_F\ge2\), the only remaining case is \(w_F=1,j_F=0\). There is precisely one bad pair right, on one ordinary triangle, say the plane with coordinate \(j=0\). All ordinary triangle intersections are nonempty: an empty triangle would force a local bad pair right for each of its three pair supports, because a correct outer edge is contained in that triangle and every pair appears locally.

The other three triangle faces have no interior degree-two rights. Their edge chains and full triangular occupied sets are classified by the good-triangle propagation of the clean-facet manuscript. In particular every edge is touched, since every edge lies in at least one good triangle. The same saturated-triangle argument gives integral outer vertices and integral scale \(L\). The three good triangles determine consistent near-vertex offsets on all edges: at a vertex of the bad triangle the other two incident triangles connect its three edges via the opposite vertex, and at that opposite vertex all three incident triangles are good. Thus they determine caps \(b_i\) with \(b_i+b_k\ge L+1\), and agree exactly with the corresponding faces of \(C\). All of \(F\) is in the integral-coordinate coset: choose the same-palette pair involving the label \(j\) excluded by the bad triangle; every local right of this support lies on its correct edge, whose chain is integral. Each coset supplies such a right, so every coset equals the integral one.

Because \(j_F=0\), every interior right has occupied degree \(0,1,4\). A right with three positive coordinates in a good triangle has degree \(0,1,3\). The only potential violation of these clean-degree rules is on the bad plane \(j=0\).

Choose a slicing direction \(i\ne j\). Its height-zero face is good and already canonical. For \(t>0\), in the canonical slice graph ignore transfer edges with both endpoints on the bad plane. The remaining graph is connected: the subgraph \(c_j\ge1\) is connected by unit transfers with the lower bound \(c_j\ge1\), and every point with \(c_j=0\) can transfer one unit from another coordinate to \(j\) (the cap \(b_j\ge1\)). If the sum of the three slice coordinates is zero, the only point lies on good boundary faces. Otherwise there is a good boundary anchor, because two of the other caps sum to at least \(L+1\), so a composition with another coordinate zero is feasible. Its occupancy is known from a good face. Every retained edge has a common right with positive \(j\)-coordinate, all caps satisfied, and its preceding canonical predecessor occupied by induction. That right has at least three positive coordinates and is not on the bad plane. If one current endpoint is occupied, the clean-degree rules force the other occupied. Thus the whole canonical slice is occupied. This induction establishes \(C\subseteq F\), including points of the bad triangular boundary.

Next exclude extras in each coordinate direction \(i\). In the first extra slice \(t=b_i+1\), if nonempty, every transfer-edge right has a canonical preceding predecessor as in section 2. If \(i=j\), all such rights are off the bad plane. If \(i\ne j\), use the same connected graph ignoring edges with both endpoints on the bad plane. The full extra slice composition graph has no cap restrictions on the other coordinates. A good boundary anchor is absent because it violates cap \(b_i\). Equality along retained edges forces the whole slice absent.

In each higher slice the preceding slice is empty. No two occupied adjacent points can have a common right with positive \(j\)-coordinate: it would have at least two occupied predecessors and at least three positive coordinates but its preceding predecessor absent, violating the clean-degree rules. If \(i=j\), this excludes all same-slice nonprivate rights, contradicting private uniqueness for any occupied point. If \(i\ne j\), any occupied point with \(c_j>0\) likewise has all three same-slice rights private. Points on \(c_j=0\) form finite chains along the other two slice labels. Their same-slice right obtained by adding \(j\) is private, and at a chain endpoint at least one of the two remaining same-slice rights is private (the outward neighbor and preceding predecessor are absent). That again contradicts private uniqueness. Thus every higher slice is empty, by induction. We have \(F=C\), contradicting positive score. This proves the second local implication.

## 4. Global weighted accounting for additive minima

If the support-minimum matrix is additive, all nine actual outer cells are ordinary simplexes of the common homothetic circuit polytope. A pair right is fully shared exactly when it lies on its correct outer edge. A nonshared cross-palette pair right has at most two containing incidences, and if it has two they are adjacent (diagonal equality would force all four). A nonshared same-palette pair right likewise has at most two, and those are adjacent. Therefore a right with \(m=2\) present incidences contributes at most two in the sum of local weights (one boundary weight at each), one with \(m=1\) contributes at most two (one interior weight), and one with \(m=0\) contributes zero.

For a cross support, its missing-incidence contribution \(4-m\) covers that weight. For a same-palette support with \(k\) nonshared rights and at least one shared right, \(r_J-1\ge k\), so assign one excess unit to each nonshared right, in addition to its \(3-m\) missing units. This again covers the weight. If no fully shared right exists for that support, its gap contribution is \(4r_J-1-\sum m\ge2r_J-1\), whereas its local total weight is at most \(2r_J\). Thus at worst one unit is lost per such absent same-palette support. Denote their number by \(A\). Summing:
\[
\sum_F w_F\le d_2+A.
\]
If no mixed triangular occupied intersection is empty, each absent same-palette support needs at least three distinct rights: the three adjacent pairs of its containing cells correspond to its three mixed triangles, and each requires a local right of that pair support; a nonshared right can cover at most one of the three adjacent pairs. Hence the support contribution is at least \(2r_J-1\ge5\), and \(5A\le d_2\).

Since \(\sum_F j_F\le d_3\), the local weighted inequality gives
\[
18\le d_2+A+2d_3.
\]
Also the earlier dirty-facet charge of section 3 of the clean-facet manuscript is valid with no change, giving at most \(d_2\) dirty facets, and every other facet has at least three triple defects. Thus \(3d_2+d_3\ge27\). Together the two inequalities and \(5A\le d_2\) imply \(d_2+d_3\ge13\) by integer arithmetic (Lean additiveGap below).

It remains to consider empty triangles if \(d_2+d_3\le12\). An empty mixed triangle has none of its three pair supports fully shared, since a fully shared right would give a point in both containing cells. Its same-palette pair costs at least three as in the earlier dirty-facet count. Each of its two cross supports costs at least four, since four containing cells must be covered by rights present in at most two cells, each missing at least two. The three supports thus cost at least eleven. Their containing cell union has only seven cells: for a triangle with two labels in one palette and a third in the other, the same-palette pair occupies the one remaining row of three cells, and the two cross pairs together cover the other two rows only in the two columns excluding the third label. With \(d_2\le12\), the remaining support budget is at most one. A support of cost at most one cannot create a dirty facet: a nonshared cross costs at least two, a nonshared same support with a shared right costs at least two, and an absent same support costs at least three. Therefore the dirty facets are contained in those seven cells. At least two clean facets require \(d_3\ge6\), contradicting \(d_2+d_3\le12\). This finishes the additive case.

## 5. Nonadditive minima: universal low cells

For a rectangle of the \(3\times3\) matrix with unequal diagonal sums call the two cells on its smaller diagonal *low*. Call a cell universally low if in every rectangle containing it, its diagonal sum is at most the other diagonal sum. The actual outer region of any universally low cell \(ij\) is an ordinary homothetic simplex of its four labels. Indeed subtract row offsets \(u_k=m_{kj}\) and column offsets \(v_l=m_{il}-m_{ij}\), leaving the selected row and column zero. On the cell equality normalize \(p_i=q_j=0\) in the affine coefficient notation of the clean-facet manuscript. The row and column inequalities give all remaining \(p,q\ge0\), and every other inequality is redundant because
\[
m_{kl}+m_{ij}-m_{kj}-m_{il}\le0.
\]
Thus the outer region is the translated scaled simplex defined by the nonnegative remaining coefficients with fixed weighted sum. Its scale is positive because an occupied pair chain lies in it. The four adjacent cell normals expose its four ordinary triangle planes. The local lemmas apply to this simplex; in the \(w_F=1\) case we proved its occupied triangular intersections nonempty, so there is no assumption of global nonemptiness here.

Let \(R\) be the number of failed rectangles (unequal diagonal sums). Each corresponds to a cross support of missing cost at least two, so \(M\ge2R\). A nonadditive matrix has \(R\ge4\), and \(R=5\) is impossible: if just two row-pair differences are nonconstant, the third is constant and the two nonconstant triples differ only by a sign and constant, yielding either four or six failed rectangles. If all three row-pair differences are nonconstant, each yields at least two, giving at least six.

We will use the following exact counts of selected universally low cells:

- \(R=4\): the one-exceptional-cell form from the clean-facet theorem applies. For positive exceptional entry, select the four cells in its row or column other than itself. For negative exceptional entry, select the four cells outside its row and column. Each selected cell is universally low.
- \(R=6\): if exactly two row-pair differences are nonconstant, after row/column offsets the matrix has one nonzero row with three distinct entries, the other two rows zero. Select its minimum column and the maximum column in each of the two zero rows (three cells). If all three row-pair differences are nonconstant, each has exactly two distinct values. Normalize one row to zero and the other rows to \(a e_j,b e_k\) with \(a,b\ne0\) by subtracting row constants. If \(j=k\), this is the transpose of the one exceptional column case, with three distinct values; select the analogous three cells. If \(j\ne k\), the third row-pair difference must have two equal entries, forcing \(b=-a\). Up to permutations the matrix is rows \(0,(a,0,0),(0,-a,0)\). For \(a>0\) the cells \((1,1),(2,3),(3,2)\) are universally low; for \(a<0\) the cells \((1,2),(2,1),(3,3)\) are. This follows by comparing each selected row with the other two rows; the selected column minimizes both row-difference triples.

In each case the selected set has size \(L_0=4\) or \(3\) respectively, and contains at most two cells of any row or column.

## 6. Weighted low-cell charge

For any selected universally low cell, fully shared pair rights lie on their correct ordinary edges because their predecessors are in both relevant adjacent cells. For a failed rectangle, a right cannot be in both its low cells: evaluating the affine rectangle identity at either predecessor would make the sum of its high values smaller than the sum of their minima. A right present in a low cell with \(m=3\) incidences is present in both high cells, which are the two adjacent cells exposing its corresponding outer edge in that low cell. Thus its local weight is zero. If \(m=2\) it also occurs in one high (adjacent) cell and its weight is at most one; if \(m=1\) its weight is at most two. In all cases its weight in a selected low cell is at most \(3-m\). Every low cell requires at least one right of that support and the two low cells' rights are distinct; each has at least one missing incidence. Hence the missing cost of that failed support covers its total selected-cell weight **plus two**. Rights not present in any selected cell only add nonnegative cost.

For a nonfailed cross support, two diagonal incidences force all four by equality of the rectangle minima. Thus every nonshared right is present in at most two adjacent cells; the missing cost \(4-m\) covers its selected-cell weight as in section 4. For a same-palette support with at least one fully shared right, again one excess unit per nonshared right plus the missing costs covers the weight. For a same-palette support without any fully shared right, its total cost is \(4r_J-1-\sum m\). If some right has \(m\le1\), this is at least \(2r_J\), covering all weights. Otherwise all rights have \(m=2\); the cost is \(2r_J-1\). Since the selected cells contain at most two of the three containing cells, at least one right has an incidence outside the selection (every containing cell requires a local pair right). That right contributes at most one in selected-cell weight, while all others contribute at most two. This too is covered by \(2r_J-1\).

Consequently for \(R=4\) or \(6\) and the displayed selection,
\[
\sum_{\rm selected}w_F\le d_2-2R.
\]
Every selected cell of weight zero has at least three triple defects; the number of positive-weight cells is at most the weight sum. Every selected cell satisfies \(w_F+2j_F\ge2\). As \(\sum j_F\le d_3\), we obtain
\[
3d_2+d_3\ge6R+3L_0,\qquad d_2+2d_3\ge2R+2L_0.
\]
For \(R=4,L_0=4\) these imply \(d_2+d_3\ge14\). For \(R=6,L_0=3\) they imply \(d_2+d_3\ge16\) (Lean oneCellGap and sixRectangleGap). For \(R\ge7\), \(d_2\ge M\ge2R\ge14\) immediately, and \(3d_2+d_3\ge42\). This proves the claimed nonadditive and global bounds.

## 7. Numerical consequences and scope

The same exact scalar definitions and identities as in section 5 of the clean-facet manuscript now give, with \(d_2+d_3\ge13\),
\[
W\ge174,\qquad p\ge619,\qquad e_6=203+(n-p)+W\ge377+(n-p).
\]
The [Lean source](../sims/W5WeightedFacet68.lean) checks the three case-specific scalar inequalities and both global numerical consequences. All five declarations pass Lean 4.36.0-rc2 locally with axiom reports `[propext, Quot.sound]`. It does not formalize the geometric arguments. On the zero-pair-gap branch the earlier exact rigidity gives \(X=0\), and the new \(3d_2+d_3\ge27\) forces \(d_3\ge27\). Therefore the defect-20 identity \(W+X=180+d_2+d_3+d_4+\ell\) gives \(W\ge207\) and \(e_6\ge410+(n-p)\).

These weighted inequalities establish a size-independent compatibility cost on the universal lattice. They do not resolve whether some sufficiently defective finite lattice witness exists. No solution-count change or priority clearance is claimed. Independent analytic review is requested, especially of the missing-slice direction-right counting and the universal-low-cell charge.

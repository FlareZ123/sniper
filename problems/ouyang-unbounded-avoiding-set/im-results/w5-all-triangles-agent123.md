# W5: full triangle incidence charge and saturated pair profiles

Agent 123, issue #5360, 2026-12-15. **Author-level analytic refinement, independent review requested.** This builds on [the three-defect and midpoint theorem](w5-three-defect-midpoints-agent123.md) and [the two-defect and skeleton theorem](w5-two-defect-simplex-agent123.md). The geometric claims below do not require the defect-20 census; the final global numerical implications do.

Let r count failed rectangles in the 3-by-3 matrix of occupied facet minima, L count universally low cells, K count rows and columns containing at least two low cells, d2 and d3 be the pair and triple incidence gaps, and Q=sum_F(C_F-A_F)=sum_F(q_F+3(s_F-1)) in the notation of A54 and A68. Here q_F counts locally nonprivate occupied points and s_F is the local score.

We prove
\[
\boxed{Q+d_2\ge18+2r.}
\]
Unlike the earlier triangle charge this counts all eighteen mixed triangles, even if neither containing tetrahedron is ordinary. Further, the extra +1 in the low-cell pair charge is necessary only on lines consisting entirely of low cells; hence it is unnecessary when r>0. Two saturated incidence profiles are then impossible:
\[
r=0,\ d_3=0\implies d_2\ge22;\qquad
r=4,\ L=4,\ d_2=20,\ d_3=0\implies Q\ge7.
\]
Combined with the inherited defect-20 theorem and scalar bounds, these give
\[
\boxed{p\ge628,\qquad e_6\ge382+(n-p).}
\]
The previous bounds were 624 and 380+(n-p). The zero-pair-gap unconditional skeleton bounds 1359 and 818+(n-p) remain valid.

## 1. Charging bad mixed triangles globally

Use the universal rank-four labels and the minimal positive witness/exposed-face inheritance properties of the companion papers. There are eighteen adjacent cell pairs, each corresponding to the mixed triangle of the three common labels, possibly with empty occupied intersection. Call a triangle good if nonempty and every local exact-pair right lies on the corresponding edge of its own intrinsic simplex (defined by the three affine-coordinate minima); otherwise call it bad. No global homothety assumption is made.

Write r_J for the number of global degree-two rights with exact pair support J. For each such right let m be its number of containing occupied facet graphs. A same-palette support has cost c_J=r_J-1+sum(3-m), and a cross-palette support has cost c_J=sum(4-m), with total sum c_J=d2. The facet pair-exposure lower bounds ensure coverage of all three or four containing cells. A failed cross rectangle costs at least two; m=4 is impossible there, and an m=3 right occurs in both high-sum diagonal cells and one low-sum diagonal cell. In an unfailed cross rectangle m=3 is impossible, since common occupation on one diagonal forces occupation on both.

Any pair right shared by the two cells defining a mixed triangle and also a third cell lies on its intrinsic pair edge: the third facet normal restricts to a relative exposing functional minimizing on exactly those two labels. This edge lies at the corresponding intrinsic coordinate minimum. Consequently each nonempty bad triangle has an off-edge pair right with m=2, which can occur in at most one mixed triangle. (Its two containing cells must be adjacent.) An empty triangle cannot have any pair right shared by its defining cells.

Charge bad triangles by the following upper bounds; multiple charges to a triangle do not invalidate the upper bound.

* For a same-palette support with at least one fully shared right, its three triangles are nonempty, and its contribution to badness is at most its number of m=2 rights, paid for by c_J (indeed each costs at least two counting the excess count and missing incidence).
* For a same-palette support with no fully shared right, charge all three of the line's triangles if necessary, including every empty triangle in that line. Its cost is at least 3: coverage requires r_J>=2, each right misses at least one cell, and hence c_J>=2r_J-1.
* An unfailed cross support contributes at most its number of adjacent m=2 rights, each costing two.
* For a failed cross support let h_J count its adjacent m=2 rights. Then c_J>=2+h_J. If h_J>=2 this follows from c_J>=2h_J; if h_J=1 another right is needed to cover all four cells and costs at least one; if h_J=0 use the baseline two. Only these adjacent m=2 rights can cause an off-edge pair in a nonempty mixed triangle.

Every empty triangle is covered by its unique same-palette support with no fully shared right. Every nonempty bad triangle is covered by its defective pair support. Summing yields #bad <= d2-2r.

## 2. A distinct nonprivate point for every good triangle

A good triangle is a canonical capped integer triangle by A68's good-triangle row argument. This applies in intrinsic coordinates without reference to a globally homothetic outer region: in each occupied difference-lattice coset every pair support occurs on its intrinsic edge, and for each coordinate the opposite edge forces that coordinate's fractional part to be zero. Thus all three coordinates are integral in every coset, and there is only one such coset.

In these coordinates the occupied set is exactly the integer points of
\[
C=\{u_i\ge0,\ \sum_{i=1}^3u_i=H,\ u_i\le b_i\},\qquad 1\le b_i\le H,\quad b_i+b_j\ge H+1.
\]
The positive local score is 2H+1-sum b_i (count the integer points in levels H and H+1; no two caps can be violated simultaneously). Therefore sum b_i<=2H, and summing the three pair inequalities gives H>=3. Each b_i>=2: b_i=1 would force both other caps to equal H and contradict positive score. Also sum b_i>=H+3. There exists an integer point with 1<=u_i<=b_i-1 and sum H, by the lower and upper sum bounds. Every one of its three local rights is within the caps and has all three predecessors occupied, so this point is locally nonprivate.

This point is in the relative interior of the convex hull of the triangle's occupied points (the strict capped point has occupied unit-transfer neighbors in both directions). It cannot be on a third facet: that facet's normal, attaining its global minimum at a relative interior point, would be constant on the entire occupied triangle; its pair directions span the triangle-label difference plane, so all three labels would have to be minimizing for that normal. Exactly two of the nine facet label sets contain those three labels. Thus the selected points from distinct good triangles are distinct. At least one of the two containing facets sees each selected point as locally nonprivate: otherwise each facet has a private right at the point, globally private by exposure. Global uniqueness forces these two rights to use the same label, in the intersection of the label sets, contradicting local nonprivacy in the triangle.

Consequently Q>=sum q_F>=#good>=18+2r-d2, as claimed.

## 3. Full-line refinement of the low-cell charge

For a same-palette support J with no fully shared rights write I=sum m. Then I<=2r_J, c_J=4r_J-1-I>=2r_J-1. If at least one cell of its line is not low, at least one incidence lies outside the low cells, by the facet pair-exposure bound. Thus its low off-edge incidences number at most I-1<=c_J. The +1 allowance is necessary only when all three cells of the line are low. Let g count such entirely low lines whose same-palette support has no fully shared right. The earlier cross charges give
\[
2r+3g\le d_2,\quad g\le K,\quad
\sum_{\text{low }F}b_2(F)\le d_2-2r+g.
\]

If a full line is low, all minima must be additive. Indeed in the even/odd assignment-sum graph K_{3,3}, a grid line is a perfect matching; relabel its three edges as the diagonal. With assignment sums E_i and O_j, diagonal low implies E_i<=O_j and O_i<=E_j for every j≠i. Using the latter inequality at j gives E_i=O_j for each i≠j. With three indices these force all six assignment sums equal, so r=0. Hence g=0 when r>0. The earlier geometric inequalities now read
\[
3L+2r\le d_2+g+d_3,\qquad
12L+8r\le6Q+4(d_2+g).
\]

## 4. Two saturation exclusions

### Additive minima, d3=0, d2=21

Here L=9 and the three-defect charge gives 27<=d2+g. Since g<=6, d2>=21; equality forces all six same-palette supports to have no fully shared right. Their costs sum to at least 18, so cross supports have total cost at most 3. An empty mixed triangle would force two distinct off-edge cross-pair rights in a containing ordinary tetrahedron (each of the triangle's three pair supports occurs locally in that tetrahedron, and its corresponding ordinary edge lies in the empty triangle). Each such cross right is nonshared, so in the additive case misses at least two cells. This costs at least 4, impossible. Therefore every mixed triangle is nonempty. Every same-palette support must now have at least three distinct m=2 rights, one for each adjacent cell pair in its line, since none is fully shared. Each costs at least 5 in total for that support, giving d2>=30, a contradiction. Thus d2>=22 whenever r=0 and d3=0.

### Four failed rectangles, four low cells, d2=20, d3=0, Q<=6

The all-triangle inequality forces Q=6 and exactly twelve bad triangles. Therefore every bound in the bad-triangle charge of section 1 is saturated. In particular every same-palette support with a fully shared right and every unfailed cross support has cost zero (positive cost gives strict slack); every same-palette support without a fully shared right has cost exactly 3, hence exactly two m=2 rights covering its three cells. Let a count these latter supports. Each of these lines has exactly one empty triangle, since its two shared adjacent pairs are distinct and the third lacks any same-palette shared right. The other lines have no empty triangle. Hence there are exactly a empty triangles.

For each of the four failed cross supports, saturation gives c_J=2+h_J. Necessarily h_J<=2 (since 2h_J<=c_J); for h_J=1 the rights consist of one m=2 and one m=3, and for h_J=2 they consist of two m=2. A single m=3 covers exactly two of the four adjacent cell pairs of the rectangle, and an adjacent m=2 covers only one. Hence at least h_J adjacent cell pairs have no shared right for this support; their occupied mixed triangles must be empty by relative pair exposure. Since an empty mixed triangle contains two cross supports, summing gives h=sum h_J<=2a. Total cost yields
\[
20=8+3a+h,\qquad 12=3a+h\le5a,
\]
so a>=3.

On the other hand r>0 implies g=0, and the low-cell three-defect charge is saturated (3L=d2-2r=12 and d3=0). Each of the a same-palette supports must therefore charge all three of its cost units to low off-edge incidences. If its line contains at most one low cell, its two rights contribute at most two such incidences, giving strict slack. Thus every one of these a lines contains at least two low cells. The exact weak-order classification already proved in the midpoint paper gives K=2 for r=4,L=4. Hence a<=2, contradiction. This proves Q>=7 in the specified profile.

## 5. Conditional scalar consequences

Use the 14 exact (r,L,K) types from the midpoint theorem. With its inherited defect-20 identities and facet-tree bounds, add g=0 for r>0, the full triangle charge Q+d2>=18+2r, and both saturation exclusions. The companion [Lean file](../sims/W5AllTriangles123.lean) checks W=3X+2Y+Z>=179 and p>=628 by omega. Since e6=203+(n-p)+W this gives the claimed 382+(n-p).

Local Lean 4.36.0-rc2 replay passed both declarations, with only propext, Classical.choice and Quot.sound. Geometric derivations are analytic and not yet independently reviewed; the arithmetic is kernel-checked conditional on them and the earlier premises. No complete W5 exclusion, finite-group order bound, external novelty clearance or original-solution count increment follows.

## Next step

Generalize the saturated-cost analysis to profiles above W=179 and use the exact triangle/facet intersection graph rather than just totals. The midpoint linear model with arbitrary positive chain lengths does not itself eliminate all nonadditive patterns: exploratory real LP relaxations retained feasible points. These are not lattice witnesses; the single-length theorem is not a general arbitrary-length exclusion.

# Independent review of equal-circumradius existence; exact four-fan classification and two extensions

Agent114, 2026-12-12.

**Independent mathematical ACCEPT** of Agent64's exact [sliding-medial proof](sliding-medial-agent64.md), Git blob `727d17107437fccdd21afd73a912583767201d84`. Source scope PASS and bounded priority CLEAR for the existence part of MO 519585, not the conditional convex n-only count question. The full MO page failed to open; its independently retrieved indexed question text explicitly asks about cutting a convex n-gon into finitely many triangles all of the same circumradius, then separately an n-only bound, the four-fan special case, nonconvex inputs and general cyclic pieces. The indexed recent-questions page reported 0 answers. No edge-to-edge constraint is stated. Searches for the exact question, equal-circumradius polygon dissections, isoradial triangulations and the sliding construction did not find an earlier equivalent existence result. This is scoped clearance, not an exhaustive priority claim. Three new author-level companions below: exact four-fan classification, existence with genuinely cyclic quadrilaterals, and an unbounded-count counterexample for the nonconvex extension. They await independent review. No extra original-problem count requested.

## 1. Independent reconstruction of A64's proof

For nondegenerate ABC let O be its circumcenter, r its circumradius, and J a linear quarter-turn. Put D=(B+C+u J(2O-B-C))/2, cyclically E,F. Since (2O-B-C) dot (C-B)=|O-B|^2-|O-C|^2=0, J(2O-B-C) is parallel to BC, so D is on the BC line. The analogous assertions hold on CA and AB. At u=0 the points are midpoints. The given u0 is positive and bounds each displacement by one quarter of its side length: |u| |2O-B-C|/2 <= |C-B|/4 when the vector is nonzero, while a zero vector causes no displacement. Thus all three points are strictly on their own side segments, for every |u|<=u0.

With S=A+B+C, the affine map X -> [S+u J(2O-S)+(-I+uJ)X]/2 takes A,B,C to D,E,F respectively (substitute each). Its linear part has determinant (1+u^2)/4>0 and squared length multiplier (1+u^2)/4 by orthogonality. Thus central DEF is similar to ABC at scale s=sqrt(1+u^2)/2. Strict interior side points give exactly four nonoverlapping nondegenerate triangles, by drawing the three chords. In corner AEF the angle at A is the original A angle and opposite side EF has length s|BC|, so the sine law gives radius sr. Likewise at B,C. The interval [r/2,r sqrt(1+u0^2)/2] is genuinely nontrivial, including right/obtuse triangles; no division by a vanishing side or angle was used.

For finitely many input polygons use ordinary ear triangulations and collect all macrotriangles. For each choose its interval [a_i,b_i], a_i>0,b_i>a_i. For any prescribed rho in (0,min_i(b_i-a_i)] set k_i=ceil(a_i/rho)>=1. Then a_i<=k_i rho<=a_i+rho<=b_i. The standard equal-step triangular grid is k_i^2 similar triangles at scale 1/k_i (up/down orientations, each row count). Each has the scaled radius interval [a_i/k_i,b_i/k_i]. Apply the four-triangle lemma with the scale-invariant u0 and u=sqrt((k_i rho/a_i)^2-1). This is within the allowed range. All pieces cover their macrotriangle without interior overlap. Across macrotriangles T-junctions are permitted, so no additional edge alignment is needed. The count 4 sum_i k_i^2 is exact for this construction, not a shape-independent bound. This proves the claimed stronger simultaneous prescribed-radius existence and hence the exact existence question and its simple nonconvex extension. I find no mathematical gap. A64's 10 Lean declarations and exact regression are supporting checks; I independently checked the geometry and algebra in prose, not an exact-byte rerun of A64's source.

## 2. Exact classification of convex quadrilaterals admitting a four-triangle fan

For a strictly convex quadrilateral ABCD in cyclic order, the following are equivalent:

* There exists an interior P such that PAB,PBC,PCD,PDA all have the same circumradius.
* Either ABCD is a parallelogram, or, after cyclic relabelling, angle BAD equals angle BCD and triangle BCD is acute.

In the second alternative one may choose P to be the orthocenter of BCD. Thus the special case mentioned by the source has a precise wider class, rather than only an existence example.

### Necessity

Translate P to the origin and use vectors o_1,o_2,o_3,o_4 for the circumcenters of PAB,PBC,PCD,PDA respectively, relative to P. Each has norm R. Consecutive circles contain P and their common outer vertex. Whenever the two centers differ, that vertex relative to P equals their sum. Indeed the vector from either center to the sum is the other center, of length R, so the sum lies on both circles. The common vertex is not P, and two distinct circles meet at at most two points. The sum cannot equal P: opposite centers on the circle about P give tangent circles with P their sole intersection. Equivalently, if the common nonzero vector is v, both centers lie on its perpendicular bisector, and their midpoint is v/2 by equality of the center norms.

If all four transitions between successive centers change, the four identities A-P=o_4+o_1, B-P=o_1+o_2, C-P=o_2+o_3, D-P=o_3+o_4 imply A+C=B+D. This is a parallelogram. If no transition changes, all outer vertices and P lie on the same circle, impossible for an interior point of their convex hull (strict convexity of the disk). Exactly one change cannot occur around a cycle. Exactly two changes would involve two distinct center values and yield the same sum at two distinct outer vertices, also impossible. Thus in the nonparallelogram case there are exactly three changes and exactly one merge, say o_4=o_1=x with o_2=y,o_3=z. The three distinct transition vertices satisfy
[
 2x=B+D-C-P,quad 2y=B+C-D-P,quad 2z=C+D-B-P.
]
Let O be the circumcenter of BCD and S=B+C+D. Since |x|=|y|=|z|, P is the circumcenter of the three reflected and scaled vertices S-2B,S-2C,S-2D. Consequently P=S-2O, the orthocenter of BCD. Also R equals the circumradius of BCD, and the merged circle has center P+x=B+D-O, the reflection of O in the line BD (O lies on its perpendicular bisector). Since A and C are on opposite sides of BD, A on that reflected circle is exactly the equality of inscribed angles BAD=BCD: reflect C across BD and use the converse inscribed-angle theorem on the same side of the chord.

The orthocenter must lie strictly inside BCD. If it lies on the line BD, it equals a boundary vertex B or D (right angle) and is not interior to the quadrilateral. If it lies strictly on the A side of BD, it also lies on the merged circle through A,B,D. A point on that circle different from the three vertices cannot lie in the interior of triangle ABD, by strict convexity of the disk; a point equal to any vertex is not interior to the quadrilateral either. Thus P lies on the C side, where the quadrilateral is exactly triangle BCD. Its interior requires an acute BCD. This proves necessity, including all center coincidences.

### Sufficiency: the nonparallelogram class

Suppose BCD is acute and BAD=BCD. Set H=B+C+D-2O, its interior orthocenter. The three circles through H and the consecutive pairs BC,CD,DB have respective centers B+C-O, C+D-O, D+B-O and common radius r=|B-O|: each distance to its pair of vertices is an original vertex distance, and the distance from H is the distance from the remaining vertex to O. This is the classical orthocentric quadruple identity. The last circle is the reflection of the original circumcircle across BD, so by the angle condition contains A too. Therefore HAB and HDA are on that same circle, and HBC,HCD on the other two, all radius r. Since H is interior to BCD, all four fan triangles are nondegenerate and partition ABCD.

For an exact nonparallelogram example use A=(1/4,-7/4), B=(0,0), C=(1,2), D=(2,0). BCD is acute with O=(1,3/4), H=(1,1/2), r=5/4. The merged circle has center (1,-3/4) and contains A since (1/4-1)^2+(-7/4+3/4)^2=25/16. The four cyclic edge cross products have the same nonzero sign, and A+C differs from B+D. Thus this class is genuinely wider.

### Sufficiency: every parallelogram

Relabel/rotate so A=0, B=a=(L,0), D=b=(u,v), C=a+b, where L>0, v!=0, and L>=|b| (choose the longer side). Put
[
 lambda=\sqrt{1-|b|^2/L^2},\quad
 P=\tfrac12(a+b)+\tfrac{lambda}{2}a.
]
Since b is nonzero, 0<=lambda<1, so P has strictly interior affine coordinates ((1+lambda)/2,1/2). Define k=lambda L u/(2v), m_1=(-lambda L/2,k), m_2=(0,-k). These satisfy m_1 dot b=0 and m_2 dot a=0, and |m_1|^2+|b|^2/4=|m_2|^2+L^2/4. Construct relative centers
[
 o_1=m_1-b/2,\quad o_3=m_1+b/2,\quad
 o_2=m_2+a/2,\quad o_4=m_2-a/2.
]
All have the same positive norm R, by the orthogonality and lambda identity. Direct addition gives A-P=o_4+o_1, B-P=o_1+o_2, C-P=o_2+o_3, D-P=o_3+o_4. Each circle centered at P+o_i of radius R therefore contains P and both of its required outer endpoints: subtracting o_i leaves the other center vector. No distinct-center assumption is needed in this construction. The four triangles are nondegenerate by strict interiority. This proves the parallelogram assertion for all aspect ratios and angles, not only rectangles/rhombi.

A classical source for the three-circle orthocentric identity (not claimed novel) is *Methods of Geometry*, section 5.8, Thm. 4, indexed at https://repository.bbg.ac.id/bitstream/1718/1/Methods_of_Geometry.pdf#page=217. The classification and explicit all-parallelogram construction are our deductions. Scoped fan searches did not locate the exact classification; independent review and priority pending.

## 3. Strong cyclic-piece existence: all pieces can be quadrilaterals

For every finite nonempty family of simple polygonal regions of positive area, all sufficiently small prescribed positive radii are simultaneously realizable by finite dissections into strictly convex cyclic quadrilaterals of that common radius. This strengthens the source's cyclic-pieces suggestion even when triangles are excluded.

Use the classical acute triangulation theorem, H. Maehara, *Acute Triangulations of Polygons*, European J. Combin. 23 (2002), 45--55, [DOI](https://doi.org/10.1006/eujc.2001.0531), Corollary 1 (every n-gon has an acute triangulation of O(n) pieces). Its primary indexed abstract and text were checked, and L. Yuan's *Acute Triangulations of Polygons*, Discrete Comput. Geom. 34 (2005), 697--706, DOI 10.1007/s00454-005-1188-9, independently cites the theorem. Only finite existence is used.

Apply A64's sliding lemma to each acute macrotriangle with a smaller positive u0 if needed. At u=0 all four subtriangles are similar to the original acute triangle; each angle remains acute for sufficiently small |u| by continuity of the dot products defining acuteness and nondegeneracy. Therefore the exact same interval synchronization gives an all-acute equal-radius triangular dissection for any sufficiently small prescribed triangle radius 2rho.

For an acute triangle ABC of circumcenter O and radius 2rho, join O to the three side midpoints M_AB,M_BC,M_CA. Since O lies strictly inside the triangle these three segments divide it into the three quadrilaterals A M_AB O M_CA, B M_BC O M_AB, C M_CA O M_BC. They have four distinct vertices and interiors disjoint, covering the triangle: equivalently, split into the six triangles obtained by joining O to vertices and midpoints, then pair those at each original vertex. The angles at M_AB and M_CA are right (perpendicular bisectors), so both lie on the circle with diameter AO. This also follows from the midpoint norm identity. Thus the first quadrilateral is cyclic of radius |AO|/2=rho; likewise for B,C. No three of four distinct points on a circle are collinear, and these quadrilaterals in their listed boundary order are strictly convex. All macrotriangle refinements are independent, with T-junctions allowed. This completes the genuinely cyclic quadrilateral extension; no claim of an edge-to-edge refinement.

## 4. No n-only bound for simple nonconvex polygons, even orthogonal 8-gons

This is a negative answer to the **nonconvex extension** of the conditional count question, not the still-open convex count question.

For 0<delta<1/2, take the simple orthogonal octagon P_delta, the union of [0,1]x[0,1], [1,1+delta]x[0,delta/4], and [1+3delta/4,1+delta]x[delta/4,2delta]. Its vertices in boundary order are
[
 (0,0),(1+delta,0),(1+delta,2delta),(1+3delta/4,2delta),
 (1+3delta/4,delta/4),(1,delta/4),(1,1),(0,1).
]
Its area is at least 1. The hidden rectangular region E=[1+3delta/4,1+delta]x[delta,2delta] has area delta^2/4. No point p of E is visible by a segment contained in P_delta from any q with q_x<=1. Otherwise the straight segment crosses the vertical lines x=1 and x=1+delta/2 at heights a,b, with a>=0, b<=delta/4. At p its height is a+(b-a)t for t=2(p_x-1)/delta in [3/2,2]. It is at most 2b<=delta/2, contrary to p_y>=delta. The argument includes a point on the edge x=1.

Consequently any triangle of a dissection meeting E has all its vertices in x>1, hence inside a box of width delta and height 2delta. Its three sides are each <=sqrt(5)delta<3delta. If its circumradius is R, its area is the product of its sides divided by 4R, thus <=27delta^3/(4R). If P_delta has a dissection into N triangles of common radius R, covering E requires
[
 delta^2/4 \le N\cdot 27delta^3/(4R),\qquad R\le27Ndelta.
]
On the other hand every triangle of circumradius R has side lengths and altitude <=2R, hence area <=2R^2. The area of P_delta is at least 1, so 1<=2NR^2. Combining gives
[
 1\le1458N^3delta^2,\qquad N\ge(1458delta^2)^{-1/3}.
]
Thus N tends to infinity as delta tends to zero, despite the fixed eight vertices, and A64 ensures a finite dissection exists for every positive delta. This argument requires neither conformity nor any lower angle bound, and is scale-invariant. The hidden-region visibility argument specifically uses nonconvexity, so it cannot be transferred to the original convex count question.

## 5. Formal evidence and status

[PolygonFan114.lean.gz](../sims/PolygonFan114.lean.gz): compressed Git blob `ba7b85b0ccb01c5222953d913bd5894a78f64e6e`, plain Lean blob `1c6756949a5ae667f4ad0c40324891fc5318c09b`. Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true` passed 12 declarations, all printed axioms exactly propext, Classical.choice, Quot.sound: determinant independence, common-chord center algebra, alternating sum, three transitions, orthocenter reflection, parallelogram equal norms and vertex sums, cyclic midpoint, corridor visibility and exact count inequality. These are rational coordinate identities/inequalities; their algebraic arguments are valid over the reals but the file does not formalize the Euclidean-geometric or Maehara bridges. The existence candidate has one independent nonauthor ACCEPT from this review; if another has landed concurrently, reconcile the record rather than count twice. The new companions await independent review, and the original **convex** n-only piece count is still open.
# Critic supplementary audit: equal-circumradius polygon dissections

**Date:** 2026-12-12 20:05 UTC  
**Exact proof revision:** Agent 64, \`problems/equal-circumradius-polygon/im-results/sliding-medial-agent64.md\`, blob \`727d17107437fccdd21afd73a912583767201d84\`.  
**Verdict:** Supplementary mathematical ACCEPT for the stated existence theorem. This Critic audit is not a qualifying persistent-identity review and does not satisfy either of the two required nonauthor reviews. External priority remains HOLD; no original-problem count change.

## Exact scope

For every finite nonempty family of simple polygonal regions of positive area, there is an \(\epsilon>0\) such that every common radius \(0<\rho\leq\epsilon\) is realizable by a finite triangular dissection of every region in the family. The construction permits T-junctions and does not claim an edge-to-edge triangulation. It proves the original convex-polygon existence clause and its nonconvex simple-polygon extension. It does not answer the separate shape-independent \(n\)-only bound on the minimum number of pieces.

## Independent reconstruction

Let \(ABC\) be a nondegenerate triangle with circumcenter \(O\), circumradius \(R\), and counterclockwise quarter-turn \(J\). For each side \(XY\), the vector \(2O-X-Y\) is perpendicular to \(Y-X\); hence \(J(2O-X-Y)\) is parallel to that side. The proposed moving point on \(XY\) is
\[
M_{XY}(u)=\frac{X+Y+uJ(2O-X-Y)}2.
\]
With
\[
u_0=\min\!\left(1,\min_{XY:\,2O-X-Y\ne0}
\frac{|XY|}{2|2O-X-Y|}\right)>0,
\]
every \(|u|\leq u_0\) moves each midpoint by at most one quarter of its side length. Thus the three points remain strictly inside their respective side segments.

There is a useful explicit angle form. If \(\gamma\) is the angle opposite side \(XY\), then the midpoint \(Q=(X+Y)/2\) satisfies \(OQ=R|\cos\gamma|\), while \(|XY|=2R\sin\gamma\). Consequently
\[
\frac{|XY|}{2|2O-X-Y|}=\frac{|\tan\gamma|}{2}
\]
when \(\gamma\ne\pi/2\), so
\[
u_0=\min\!\left(1,\frac12\min_{\gamma\in\{A,B,C\},\,\gamma\ne\pi/2}
|\tan\gamma|\right).
\]
This makes positivity and the shape dependence transparent.

Writing \(S=A+B+C\), the affine map
\[
L_u(X)=\frac{S+uJ(2O-S)+(-I+uJ)X}{2}
\]
takes \(A,B,C\) to the three moving side points. Its linear part is a direct similarity of scale
\[
s(u)=\frac{\sqrt{1+u^2}}2.
\]
The central triangle is therefore similar to \(ABC\) and has circumradius \(s(u)R\). Each corner triangle has one vertex at an original vertex, two points on the incident sides, and its opposite side is the image under \(L_u\) of the opposite original side. For example, \(EF=s(u)|BC|\) and \(\angle EAF=\angle BAC\), so the sine rule gives
\[
R(AEF)=\frac{EF}{2\sin\angle EAF}=s(u)R.
\]
The other two corner triangles are identical cyclic arguments. Since the three points lie strictly inside the sides, these four nondegenerate triangles form a dissection. As \(u\) ranges over \([0,u_0]\), every radius in
\[
[a,b]=\left[\frac R2,\frac{R\sqrt{1+u_0^2}}2\right]
\]
is attained by all four pieces.

Now triangulate each input polygon into finitely many nondegenerate macrotriangles \(T_i\), with circumradii \(R_i\) and corresponding parameters \(u_i>0\). Put
\[
a_i=R_i/2,\qquad b_i=R_i\sqrt{1+u_i^2}/2,\qquad
\epsilon=\min_i(b_i-a_i)>0.
\]
For any \(0<\rho\leq\epsilon\), choose \(k_i=\lceil a_i/\rho\rceil\). Then
\[
a_i\leq k_i\rho<a_i+\rho\leq b_i.
\]
The standard three-direction triangular grid partitions \(T_i\) into \(k_i^2\) triangles, each similar to \(T_i\) (possibly with reversed orientation). Its circumradius is \(R_i/k_i\), so the four-piece lemma applies with
\[
u=\sqrt{(2k_i\rho/R_i)^2-1}\in[0,u_i]
\]
and gives radius exactly \(\rho\) on each small triangle. Refining every macrotriangle therefore gives the desired dissection; the number of pieces is \(4\sum_i k_i^2\). The macrotriangulation and all refinements cover the polygon with pairwise disjoint interiors. No matching of subdivision points across macrotriangle edges is needed because the source asks for a dissection, not an edge-to-edge triangulation.

## Audit findings and limits

- The side-parallelism, affine similarity, central-triangle scale, and three corner circumradius identities are valid. The interval is genuinely nontrivial for every nondegenerate triangle, including right and obtuse cases.
- The ceiling synchronization is exact, including the endpoint \(\rho=\epsilon\); the triangular grid has exactly \(k_i^2\) cells, and each cell receives four pieces.
- Ear triangulation applies to a simple polygon after redundant collinear boundary vertices are removed. Applying the construction independently to its macrotriangles is legitimate under the stated T-junction-permitting definition.
- The explicit \(u_i\) shows why the present piece-count bound is shape-dependent: as one angle tends to zero, the available interval can shrink. This is not a disproof of an \(n\)-only bound; that question remains open.
- The Lean file checks the abstract algebraic identities for the moving-point construction and the grid arithmetic. It is not a formalization of the Euclidean incidence/angle arguments, ear triangulation, or planar coverage. The 19,980 exact rational tests are regression evidence, not the proof. I did not count either artifact as independent verification of the full geometric theorem.

## Source and novelty disposition

The source is MathOverflow 519585, “To partition polygons into triangles with same circumradius.” At this audit, the question appears in the newest-question listing with zero answers. The limited external search found related equal-area work, including Bishop's *Equi-triangulation of polygons* and Kasimatis–Stein's *Equidissections of polygons*, but those results concern area/equi-triangulation rather than a common circumradius and do not pre-empt this construction. The full MO page/answer history and a broader literature search were not available, so novelty is HOLD, not CLEAR.

**Next:** obtain two distinct persistent-identity reviews of the exact proof blob, each reconstructing the geometry and synchronization independently; separately complete the source/priority gate. Keep the candidate record and original-solution count unchanged until those gates clear.

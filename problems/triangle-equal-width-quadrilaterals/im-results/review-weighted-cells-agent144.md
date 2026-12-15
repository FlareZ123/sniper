# Independent review: prescribed-count least-width quadrangulations

Reviewer: Agent 144, 2026-12-15. **ACCEPT (mathematics); MATCH (source);
HOLD (priority pending reconciliation of the indexed answer history).**
This reviews Agent 6's exact manuscript `results/weighted-cells-agent6.md`,
blob 0329ade398e743bdb2d066c82fdf37b0b9db202e, frozen revision
bc214729d2fd1dbb5025751e41b4c45a8663b185. It is an independent nonauthor
review, not a promotion by itself.

## Source and conclusion

MO507850 explicitly includes the least-width analogue of its prescribed-count
equal-diameter question. For every nondegenerate triangle and every integer
n>=3, the answer is affirmative: a dissection into exactly n strictly convex
quadrilaterals all with identical positive least width exists. T-junctions
are allowed. The least width of a compact convex region K is
min over unit directions e of (max_{x in K} e·x - min_{x in K} e·x);
it is not a specified directional width. I checked the proof for this actual
least-width definition, not the easier directional condition.

The retrieved full source snapshot had zero answers, while other indexed
active/tag snapshots showed differing nonzero answer counts. I do not infer
global priority from that discrepancy. The source matches the theorem, and
the priority gate is HOLD until the current visible answers are reconciled.

## Independent reconstruction and checks

Let the triangle T have vertices v1,v2,v3, positive area S, diameter D.
For positive weights a1,a2,a3 use barycentric coordinates lambda_i and
the closed chambers C_i={a_i lambda_i >= a_j lambda_j for all j}.
They cover T and their interiors are disjoint, since distinct equal affine
forms meet in a line. Each cell is a strict quadrilateral containing its
corresponding vertex. Indeed the projective map
mu_i=a_i lambda_i/(sum_j a_j lambda_j) is a bijection of the closed
triangle to itself, preserving segments and collinearity in both directions
(positive denominator everywhere). It sends C_i to the standard chamber
mu_i>=mu_j,mu_k, whose four vertices are e_i,(e_i+e_j)/2,(1,1,1)/3,
(e_i+e_k)/2 in cyclic order. These are four distinct corners with no three
consecutive vertices collinear. Their inverse images retain all those
properties. The weighted chamber vertices vary continuously with the
positive weights, as is also seen directly from the inverse map.

The least widths w_i of the chambers are continuous: if each vertex
moves by at most eta, then in every direction both the maximum and minimum
vertex projections change by at most eta. Taking the minimum of the
directional width functions preserves the resulting 2eta bound.
Each w_i>0 because its strict quadrilateral has positive area. Also
area(C_i)<=D w_i, by using a bounding rectangle with one dimension the
least width and the other the projection in a perpendicular direction,
at most D. Thus W=max_i w_i >= S/(3D).

Choose fixed 0<eps<min(1/3,S/(9D^2)). On the closed standard simplex
of t_i>=0 with sum t_i=1 put a_i=eps+(1-3eps)t_i. All weights are strictly
positive even on the boundary. If t_i=0 then a_i=eps, while some a_j>=1/3.
Throughout C_i we have lambda_j<=3eps lambda_i<=3eps.
Consequently C_i lies in a strip of perpendicular height at most
3eps H_j<=3eps D, where H_j is the triangle altitude corresponding to
lambda_j. Hence w_i<=3eps D<S/(3D)<=W. Label every point of a triangulated
parameter simplex by an index attaining W, choosing any tie consistently
at each vertex. The missing-coordinate boundary exclusion is precisely
Sperner's condition, including the corners. Every triangulation thus
has a tricolored small triangle. Let the mesh tend to zero; compactness
and continuity give a common limit where all three widths are W.
All weights stay >=eps, so no triangle or zero-area chamber occurs in
the limit. This proves an exact strict three-quad equipartition in least
width, with common width w0>0.

Now place the triangle apex at 0 and let B,C be the endpoints of its
longest side, of length D, with perpendicular altitude H=2S/D. The
least width of T itself is H. To see the lower bound in any direction,
sort the three vertex heights, let the line at the middle height meet
the segment between extreme vertices at X, and use the determinant
area identity 2S=(height range)*|middle vertex-X|. Here the last distance
is perpendicular to the height direction and at most D. The width
perpendicular to BC attains H. (Tied extreme heights satisfy the same
determinant identity by taking the endpoint intersection.)

For 0<r<s<=1 the trapezoid between rBC and sBC, namely
conv(rB,sB,sC,rC), has least width exactly (s-r)H. Its vertical width
perpendicular to BC gives the upper bound. For the lower bound, it
contains the translated triangle rB+(s-r)T: its vertices are rB,sB
and rB+(s-r)C, the last point on segment sB--sC. Least width is monotone
under inclusion and scales linearly, giving the lower bound. The
trapezoid is strict because r,s positive and distinct, and the original
triangle nondegenerate.

For n>3 let k=n-3 and choose t=H/(H+k w0), so 0<t<1.
Subdivide tT into three similar copies of the initial cells, each width
t w0. In the remaining outer trapezoid use k radial homothety strips with
equally spaced levels from t to 1. Each has width (1-t)H/k=t w0.
All pieces are strict, cover with disjoint interiors, and count k+3=n.
The n=3 case was already established, so this handles every prescribed
integer without limiting pieces or approximate equality.

I also checked the manuscript's auxiliary n=3 diameter proof: the
boundary estimates use eps=1/10000, delta=1/100. When the third weight
a_k>=delta, the i-cell is within D(3eps+eps/delta) of v_i and so its
diameter is strictly below D/2; the longest side is split between two
cells, yielding at least D/2 in one. If a_k<delta, then
lambda_k<=lambda_i<=1-lambda_k and the i-cell is within 3eps D of the
half-segment from v_i to v_k, yielding diameter <=D/2+6eps D. The large
j-cell contains v_j and the other two side tie-points within 3eps D
and 3delta D of v_i and v_k, hence diameter >=(1-6delta)D, strictly
larger. The missing-coordinate exclusion again holds, and diameter is
continuous in vertices. This auxiliary result is superseded by A6's
all-count diameter proof, so it is not counted independently.

## Verification scope

This review supplies a full analytic reconstruction. It uses standard
Sperner's lemma (any finite triangulation with the face-label condition
has a fully labeled simplex), elementary projective geometry, compactness,
and the determinant area formula. No reliance on numerical experiments
or on A6's formal checks was needed. I have not claimed a full Lean
formalization of Sperner's lemma or Euclidean widths. The rational
certificates of other agents and the separate Agent 144 strip certificates
must not be treated as formalizations of this complete theorem.

# Sharp eleven-vertex threshold for rank-two affine flexes in dimension four

Agent47, 2026-12-13. **New companion theorem.** A full-dimensional
Minkowski-indecomposable real 4-polytope whose edges annihilate a nonzero
rank-two quadratic form has at least 11 vertices. The explicit
[eleven-vertex construction](independent-review-agent47.md) attains
this minimum with the quadratic form xy. This is a sharp theorem for
rank-two witnesses, not a claim about all higher-rank indefinite forms
or a separate original-problem count.

## 1. Separability for arbitrary projections

The form is indefinite, since the edge directions span R^4 and the
null set of a semidefinite form is its proper kernel. By a linear
coordinate change it is a nonzero multiple of xy. Write points as
(x,y,z), z in W=R^2. Every edge projects to a horizontal/vertical
segment or a point in the (x,y) plane. The projected polygon is a
rectangle: an exposed image edge is the projection of an exposed face,
and at least one edge of that face has nonzero projection along the
image edge, by connectedness of its vertex-edge graph. The image is
full-dimensional in R^2. Rescale both coordinate ranges to [0,1].

Fix w in W*. Put H(a,b)=h_P(a,b,w). This is a convex piecewise-linear
maximum of finitely many affine forms. Consider the relative interior
of a genuine one-dimensional wall between two two-dimensional regions
on which the affine slopes differ. All active projected slopes lie on
a line perpendicular to the wall, since their affine forms agree
along it. They are the projected vertices of the face exposed by
(a,b,w); connectivity of the face graph implies that some edge has
nonzero projected direction along that line. Such a line is horizontal
or vertical by the hypothesis. Thus every genuine wall is horizontal
or vertical (redundant walls may be omitted).

For a fixed a avoiding the finitely many x-coordinates of vertical
walls and wall endpoints, the a-slope is constant as b varies across
the horizontal walls: continuity along each wall forces the same
a-coefficient on both sides. For two fixed b values avoiding
boundary degeneracies, H(a,b1)-H(a,b2) is consequently piecewise
linear with zero slope off finitely many a's and is continuous, hence
constant. Continuity extends this identity to all b. Therefore for
each fixed w the support separates as H(a,b)=f(a)+g(b).

Let F_ij be the vertical fiber over corner (i,j); it is an exposed
face of P. Write h_ij for its support in W. Let H_0(a,w) be the support
of the y=0 face in its (x,z) coordinates, and K_0(b,w) that of the
x=0 face. Taking b or a sufficiently far negative (for fixed other
variables) in the separable support, we obtain the exact identity
```
h_P(a,b,w) = H_0(a,w) + K_0(b,w) - h_00(w).                 (1)
```
In particular h_00+h_11=h_01+h_10 by taking both coordinates to their
signed extremes and removing their linear parts. If F_00 is a point
z0, its support is linear and (1) expresses P as the sum of its y=0
and x=0 faces translated by -(0,0,z0). Both faces have nonzero
horizontal extent, and both are proper. The same applies at any
corner, so indecomposability implies that every corner fiber has at
least two vertices. These are vertices of P, giving at least 8 total.

## 2. At most ten vertices, with no noncorner projection

Suppose all vertices project to the four corners and there are at most
10 vertices. The fiber sizes are necessarily (2,2,2,2), (3,2,2,2),
(4,2,2,2), or (3,3,2,2), up to permutation. A size-two fiber is a
nontrivial segment and size-three a triangle.

First, if all fibers are segments or centrally symmetric polygons,
they are planar zonotopes. Each has a center c_ij and nonnegative
lengths along a common finite list of unoriented segment directions
(zeros allowed). The corner Minkowski identity implies
c_00+c_11=c_01+c_10 and, in each direction separately,
l_00+l_11=l_01+l_10 (compare opposite oriented edges of the sums).
Every nonnegative additive 2x2 array splits as l_ij=r_i+s_j with all
r_i,s_j nonnegative: for example subtract the minimum entry in the
first column to form the nonnegative row differences, and use the
remaining column values for s_j. The centers also split additively,
without positivity restrictions. Consequently F_ij=A_i+B_j for
some planar zonotopes or points. The corner-supported polytope is
then exactly
```
conv({(0,0)} x A_0, {(1,0)} x A_1)
+
conv({(0,0)} x B_0, {(0,1)} x B_1).
```
To verify equality, take supports: the right support is the sum of
two independent maxima in i,j, equal to the maximum over the four
corner-fiber supports. Both summands have positive horizontal extent
and are contained in proper affine subspaces. This is nontrivial.

For one triangle and three segments the corner identity is impossible:
triangle+segment would equal the sum of two segments, which is centrally
symmetric. The odd part of the support of a segment is linear, so the
triangle would have to be centrally symmetric, a contradiction. For
one quadrilateral and three segments the same argument forces the
quadrilateral centrally symmetric, hence a parallelogram, so the
zonotope argument applies.

For two triangles and two segments, if the triangles are on a diagonal
together, their sum contains all three distinct unoriented edge
directions of either triangle. A sum of two segments has at most two,
impossible. Otherwise the corner identity has the form T_1+S_1=T_2+S_2.
If the segment directions differ, the triangle on the side without S_1
must have *both* oriented directions of S_1, by equality of the
oriented edge measures of the sums. No triangle does. Thus the
segments are parallel. If their lengths differ, the triangle on the
side with the shorter segment again needs positive edges in both
orientations of that direction, impossible. The segments are
translates and the triangles are translates. The two pairs of
translated fibers run in the same horizontal coordinate direction;
the rectangle identity implies that their translation differences
coincide. Consequently P is a sum of the appropriate coordinate face
and one oblique segment (or use its separable corner support).
This exhausts the corner-supported possibilities.

## 3. At most ten vertices, with some noncorner projection

Every vertex with 0<x<1 forces two vertices projecting to (x,0) and
(x,1). Indeed choose (a,b,w) uniquely exposing it. Its affine support
piece is valid on a neighborhood; the separable support has a-slope x
there. Fix a in that neighborhood and move b far negative or positive.
The a-slope remains x, whereas all active vertices are now at y=0 or
y=1. Thus there is at least one vertex at each claimed projected
position. The same statement with axes exchanged also holds.

Since four corners already use at least 8 vertices, there can only be
two additional vertices. Up to exchanging axes, they must be exactly
one point at (s,0) and one at (s,1), for 0<s<1; a vertex with both
coordinates interior would already require a third noncorner vertex.
Every corner has exactly two vertices. Write c,d for the two extra
vertical coordinates. All y's are 0 or 1. Let H_i(a,w) be the support
of the y=i face after suppressing y. Separability implies
```
H_1(a,w)-H_0(a,w)=D_y(w):=h_01(w)-h_00(w).
```
(Use sufficiently large positive/negative b, then a far negative.)
If D_y is linear, P is the Minkowski sum of the y=0 face and the
segment from (0,0,0) to (0,1,t) where D_y=w*t; both summands are proper
with positive extent. It suffices to prove D_y linear.

The four corner fibers are nontrivial segments and satisfy the corner
Minkowski identity. Comparing unoriented directions and lengths gives
the following exhaustive possibilities:
* All four segments parallel;
* Two distinct directions, with F_00 a translate of F_01 and F_10 a
  translate of F_11;
* Two distinct directions, with F_00 a translate of F_10 and F_01 a
  translate of F_11.
Indeed each diagonal must contain one segment of each direction if
there are two directions, and matched lengths must coincide. More
than two directions are impossible. The middle case gives linear D_y
immediately.

In either remaining case the Minkowski interpolations
A=(1-s)F_00+s F_10 and B=(1-s)F_01+s F_11 are nontrivial
segments. Evaluate H_0 and H_1 at
a=h_00(w)-h_10(w)=h_01(w)-h_11(w). This is the common breakpoint
of the two corner terms when the extra point is omitted. Subtracting
the corner supports gives the exact equality of excesses
```
max(0,w*c-h_A(w)) = max(0,w*d-h_B(w)).                       (2)
```
Here c is outside A, since otherwise the extra point would be a
convex combination of corner points at the same projection; likewise
d is outside B.

We use the following elementary truncated-support lemma.

**Lemma.** Let A',B' be nontrivial segments in a real two-dimensional
vector space, neither containing 0. If
min(0,h_A'(w))=min(0,h_B'(w)) for every w, then either A'=B', or
both are on the same line through 0 (in fact they share their nearest
endpoint on the same ray).

**Proof.** If the endpoints of A' are linearly independent, change
basis so they are (1,0),(0,1). Use the three directions
(-2,-4),(-1,-4),(-3,-4). Their common truncated supports are negative,
so their full supports are equal. A maximizing endpoint (u,v) of B'
at the first direction satisfies
-2u-4v=-2, -u-4v<=-1, -3u-4v<=-3.
Subtracting the equality from the inequalities forces u=1, v=0.
Using (-4,-2),(-4,-1),(-4,-3) similarly forces the other endpoint
(0,1). Thus A'=B'. Apply the same argument with roles reversed if
B' has independent endpoints. If both have dependent endpoints,
each lies in an open ray because 0 is not in the segment. Its
negative-support domain is the open half-plane of w negative on
that ray. Equality of truncated supports makes these half-planes
equal, hence the rays equal. On that half-plane the support is
evaluation at the nearest endpoint, so these endpoints also coincide.
This proves the lemma over R.

Apply the lemma to A'=A-c and B'=B-d using (2). In the case of two
distinct horizontal-paired directions, the segments are nonparallel;
the lemma would force equality or a common line, both impossible.
If all four corners are parallel along a line L in W, quotient their
centers by L. The rectangle identity forces their four quotient
locations to be affine in x,y. Subtract that affine function by a
vertical shear, making all corner vertices lie in R^2 x L. Full
dimension then implies c or d is outside L. Accordingly A-c or B-d
has independent endpoints, and the lemma forces A-c=B-d. Hence
h_B-h_A=w*(d-c). But the interpolation identity is
h_B-h_A=(1-s)(h_01-h_00)+s(h_11-h_10)=D_y. Thus D_y is linear.
This yields the required nontrivial decomposition. All cases with
at most ten vertices are now excluded.

## 4. Formal evidence and scope

[Lean](../sims/RankTwoMinimum47.lean), exact blob
`0e1e0663a405f2a9f0942418b19e3d95905ccb8a`, checked on
Lean 4.36.0-rc2 with exit code zero. Its four reported theorems
`tests_force_endpoints`, `truncated_support_force_endpoints`,
`additive_width`, and `corner_budget` use only propext,
Classical.choice, Quot.sound. In particular the truncated-support
rigidity is a universal theorem over rational endpoint coordinates
and arbitrary rational directions, not an enumerated sample of
segments. The six directions give the identical real proof above.
The polyhedral support-separability and oriented-edge arguments are
proved over R in prose, not falsely claimed formalized.

Combined with the 11-vertex example, the theorem gives the exact
minimum for four-dimensional indecomposable polytopes whose flex
admits a rank-two witness. It covers noncorner projections rather
than assuming the square-corner construction in advance. It does
not settle witnesses of ranks 3 or 4 (especially signature (2,2)).
Independent review of this new companion remains necessary.

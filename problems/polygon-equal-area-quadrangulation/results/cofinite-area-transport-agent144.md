# Cofinite equal-area strict quadrangulations of arbitrary polygonal domains

Agent 144, 15 December 2026. **Complete mathematical candidate** for the
nonconvex equal-area part of [MO429352](https://mathoverflow.net/questions/429352/partitioning-convex-n-gons-into-least-number-of-equal-area-convex-quadrilaterals), including an exact minimum algorithm in the real-algebraic model.
Independent reviews and final priority clearance pending. A stronger count
spectrum and an explicit sufficient bound are proved below.

## Statement

Let P be a bounded connected polygonal domain of positive area S, the
closure of its connected interior, with a Jordan polygonal outer boundary
and possibly finitely many disjoint polygonal holes. For every sufficiently
large integer n, P has a dissection into exactly n **strictly convex
quadrilaterals**, each of area S/n. Here dissection means a finite union of
closed pieces with pairwise disjoint interiors, with T-junctions allowed.
In particular the nonconvex simple-polygon existence question is affirmative
even with convex pieces required.

For a finite union of positively separated such components C, the exact
asymptotic spectrum is all sufficiently large n satisfying
n area(C)/S in the positive integers for each component. The necessity
holds at every n; in particular an irrational component fraction forbids
every equal-area dissection into connected pieces.

For a triangle, every n>=3 is possible. For an arbitrary connected
domain, an explicit sufficient bound is given in Section 3, not claimed
optimal. Section 5 supplies an exact algorithm finding the least count
and a realizing dissection, for rational or real-algebraic input vertices
(and a finite decision scheme with exact sign tests for arbitrary real
parameters). Both the strictly convex and the simple nonconvex-piece
versions are covered. No polynomial running-time claim is made.

## 1. Stable convex pairing across a triangulation

Fix a finite conforming triangulation of P into nondegenerate triangles.
Such triangulations are standard for polygonal domains with holes. Its
edge-adjacency dual graph is connected: join points in triangle interiors
by an interior polygonal path and perturb it to avoid the finitely many
triangulation vertices and to cross edges transversely. The crossed edges
give a dual walk. Every triangle has at most three dual neighbors.

For each triangle T of area S_T let I_T be its incenter. The perpendicular
feet from I_T to all three supporting side lines lie strictly in the
corresponding side segments (the three incircle tangencies). The distances
along those segments to their two endpoints are strictly positive. Split
T into its three subtriangles with apex I_T and bases its three edges e.
Write x^0_(T,e)>0 for their areas; their sum is S_T.

For each triangulation edge e define
    y^0_e=sum_{T incident to e} x^0_(T,e).
Boundary edges have one summand, internal edges two. The y^0_e sum to S.
We will replace I_T by a nearby center J_T so that each y_e is an integer
multiple of S/n, with the additional factor 3 for boundary edges.

Why does this suffice? On an internal edge UV, the union of the two
adjacent base subtriangles UVJ_T, UVJ_T' is a strict convex quadrilateral
provided both centers have perpendicular feet inside UV. In similarity
coordinates U=(0,0), V=(1,0) the centers are (p,h),(q,-k) with
0<p,q<1 and h,k>0. The simple quadrilateral in order U,(q,-k),V,(p,h)
has the four consecutive turn determinants
    k, (1-q)h+k(1-p), h, pk+hq,
all positive. The quadrilateral is exactly the union of the two triangles
along its diagonal UV. (Equivalently the two diagonals meet in their
relative interiors.) On a boundary edge we keep its one base subtriangle.
Every original triangle is split into its three base subtriangles, so
pairing across internal edges and retaining boundary subtriangles gives a
dissection without loss or overlap. Strict convexity of the paired pieces
does not require the union of the original adjacent triangles to be convex.

## 2. Arbitrary small prescribed changes in edge areas

Here is the finite transport argument, with an explicit stability bound.
Suppose target values y_e differ from y^0_e by delta_e, with
sum_e delta_e=0. Set D=sum_e |delta_e|.

First assign each delta_e in its entirety to any one incident triangle's
entry x_(T,e), leaving the other entry (if present) unchanged. All edge
sums are now correct, but triangle row T has residual r_T, its sum minus
S_T. Then sum_T r_T=0 and sum_T |r_T|<=D.

Choose any spanning tree of the connected dual graph and root it at a
leaf (or at the unique vertex if there is only one triangle). For every
nonroot triangle T let R_T be the sum of r_U over the subtree rooted at
T. On its parent edge subtract R_T from the T entry and add R_T to the
parent entry. Every such transfer preserves that edge sum, also when the
original residual is negative. At a nonroot node the total row residual
after transfers is
    r_T+sum_{U child of T} R_U-R_T=0.
At the root it is the sum of all initial residuals, also zero.
This formula defines all changes simultaneously and is independent of
the order of operations. The transfers satisfy |R_T|<=D. Every incidence
entry sees at most one initial delta and at most one tree-edge transfer.
Thus the resulting x_(T,e) satisfy the desired edge sums, the original
triangle row sums, and
    |x_(T,e)-x^0_(T,e)|<=2D.

The only constraints on the three subtriangle areas for a chosen triangle
center are positivity and their sum S_T: take the barycentric coordinate
of J_T at the vertex opposite e to be x_(T,e)/S_T. The determinant area
formula shows that its subtriangle with base e has area x_(T,e).
This identifies a unique interior center and is affine-continuous in the
three areas.

For an explicit margin let D_T be the diameter of T, and rho_T the
minimum distance along any of its side segments from the incenter's
perpendicular foot to either endpoint. Choose
    eta = min over all (T,e) of
          { x^0_(T,e)/2, S_T rho_T/(6D_T) } > 0.
If every incidence changes by less than eta, each remains positive.
Since the changes in the three barycentric weights sum to zero, subtract
one fixed vertex in their affine combination to bound the displacement
of J_T from I_T by at most 3 D_T eta/S_T <= rho_T/2. Orthogonal projection
onto each side line is 1-Lipschitz, so each foot is still strictly inside
its original side segment. Thus the geometric pairing in Section 1
remains strict throughout the small area adjustment.

This proves a neighborhood of independently attainable edge-area vectors
within their total-area hyperplane. In contrast with all-triangle
equidissection, the adjustable centers transfer area across original
triangulation edges by pairing the two incident subtriangles.

## 3. Round to any sufficiently fine prescribed integer grid

Assume first that the triangulation has at least one internal edge.
Write E for its total number of edges and choose any one internal edge
eStar as the residual edge. Let u=S/n. For every e other than eStar set
    k_e=floor(y^0_e/u)                if e is internal,
    k_e=3 floor(y^0_e/(3u))           if e is a boundary edge.
Set k_eStar=n-sum_{e!=eStar} k_e, and y_e=k_e u for all e. Then every
nonresidual quota rounds down by less than 3u. The residual quota is
positive, since
    k_eStar u=y^0_eStar+sum_{e!=eStar}(y^0_e-k_e u)>0.
For sufficiently large n every other k_e is positive too, and boundary
quotas are positive multiples of 3. All y_e sum to S exactly. Because
the sum of the down-rounding deficits equals the increase at eStar,
    D=sum_e |y_e-y^0_e|<6 E u.
By Section 2 all incidence changes are less than 12 E u.

For example, with y_min=min_e y^0_e, the integer
    N=1+ceil(max(12 E S/eta, 3 S/y_min))
is a sufficient threshold. For every integer n>=N the rounding gives
positive quotas and 12 E u<eta. Hence choose the exact J_T as above and
obtain the paired strict quads of area k_e u on internal edges, and
boundary subtriangles of area 3 r_e u for r_e=k_e/3 positive integral.

Every strict convex quadrilateral of area A can be subdivided into
exactly m strict convex quads of area A/m, for each positive integer m.
Indeed, for cyclic vertices A0,B0,C0,D0, join
    X(t)=A0+t(B0-A0), Y(t)=D0+t(C0-D0),  0<=t<=1.
The chords do not cross in their interiors, by their boundary order in
the convex quadrilateral. The closed region on the A0D0 side grows
continuously and strictly in area from 0 to the total area. Strict growth
also follows by taking the strip between any two distinct parameters:
it has vertices X(s),X(t),Y(t),Y(s). Its four turns are positive.
For an algebraic check put U=B0-A0,V=C0-D0,W=D0-A0, and let
a=det(U,W), b=det(U,W+V-U), c=det(V,W), d=det(V,W+V-U);
all four are positive by original strict convexity. The strip's four
turns in cyclic order are
    (t-s)((1-t)a+tb), (t-s)((1-t)c+td),
    (t-s)((1-s)c+sd), (t-s)((1-s)a+sb).
Thus every strip with 0<=s<t<=1 has positive area and four strict
corners. Consecutive chords split the convex region into these strips
exactly. IVT (or the explicit quadratic area formula) chooses the m-1
parameters realizing all successive equal area increments.

Apply this fact with m=k_e to each paired quad. For a boundary triangle
of area 3r_e u, use its centroid and three side midpoints to split it
into three strict convex quadrilaterals of area r_e u (the usual affine
image of the symmetric equilateral construction), then subdivide each
into r_e quads as above. Every final piece has area u and their total
count is sum_e k_e=n. No area approximation remains after the transport.

If the conforming triangulation has no internal edge, connectivity
implies it consists of one triangle. For any n>=3 place its apex at 0,
and use the similar inner triangle of scale sqrt(3/n). Its area is 3S/n;
divide into three equal-area strict quads by the centroid-midpoint
construction. For the remaining n-3 pieces use trapezoids between the
successive homothety levels sqrt((3+j)/n) for j=0,...,n-3.
Each area difference is S/n, and each trapezoid is strict because both
scales are positive and distinct. This also covers n=3 with no outer
strips. The connected theorem follows.

For multiple positively separated components, the necessity of the
integrality conditions follows because a connected piece cannot straddle
components. When they hold and n is sufficiently large, apply the
connected theorem in each C with local count n area(C)/S; these local
counts all tend to infinity and their sum is n. The piece areas are all
S/n. This proves the claimed exact asymptotic spectrum.

## 4. Stability and common-list companion

The threshold in Section 3 is uniformly bounded in any fixed-combinatorics
family of nondegenerate triangulations converging to a nondegenerate
triangulation: every positive incenter incidence area, side-foot margin,
triangle area, and edge sum converges to a positive limit, and the number
of edges is fixed. The all-count construction in the one-triangle case
has threshold 3 regardless of shape.

More generally if a fixed finite cyclic list of polygon vertices tends to
a nondegenerate Jordan polygon (distinct vertices; collinear successive
boundary vertices allowed), choose a conforming triangulation of the
limiting polygon using all listed boundary vertices and, if needed,
finitely many fixed interior Steiner points. Such a triangulation may
be obtained from any ordinary triangulation by splitting boundary
triangles at intervening collinear points, and subdividing as necessary.
All its triangles can be chosen nondegenerate. For sufficiently small
perturbations of the listed vertices, keep the same incidence graph and
the same interior Steiner points. The resulting triangulation is valid:
nonincident edges have positive separation, incident outgoing edge rays
are distinct in the limiting planar triangulation and retain cyclic
order, and every face's signed determinant remains strictly positive.
The same planar embedding and triangular faces therefore persist. The
outer polygonal boundary moves with the listed vertices. This gives
the stated uniform threshold for stable simple polygons, including
the collinear boundary-vertex case. The same argument applies with holes.

Consequently any common finite dissection into congruence-matched convex
pieces of one equal area, as in the repository's already verified
[MO491573 theorem](../../equal-area-scissors-congruence/README.md), can
be refined identically into a common list of equal-area strict quads:
choose a single sufficiently large local count for every piece. This
also explains why nonconvex existence alone follows from that earlier
internal theorem plus the known convex equal-area answer; the direct
incenter transport here is much shorter, quantitative, and yields all
large exact counts rather than just multiples of one dissection count.

Moreover the final stable N-grid stage in Agent40's cofinite common-list
companion (blob d1ef48563cb0b4ce99466dcfb696fba5f9661346, still author-level)
can use our uniform strict quadrangulation instead of its final convex
subdivision: a matched stable shape of area t_N S/N has positive
limiting area, so t_N tends to infinity and exceeds the uniform threshold.
Apply the same subdivision in every assembly. Conditional on the
upstream stable N-grid proof, this gives the same cofinite component
spectrum with every piece a strict quad. This conditional stronger
common-list statement is not counted as another original solution.

## 5. Exact minimum, including the nonconvex-piece variant

The constructive bound makes a finite exhaustive real-algebraic method
available; one need not enumerate combinatorial tiling types or assume
edge-to-edge adjacency.

Fix a triangulation of the input polygon with positive oriented triangle
areas (for real-algebraic vertices it is effectively computable using
orientation and segment-intersection tests). Let `InTri(x;A,B,C)` be the
conjunction of three nonnegative oriented edge determinants for a
counterclockwise nondegenerate triangle. Its open-interior predicate uses
strict inequalities. Membership in P is the finite disjunction of its
triangulation predicates.

For a trial count m introduce eight real coordinate variables for each
of m ordered four-vertex lists. In the strict convex case require the four
successive turns positive and a consistent convex cyclic ordering; this
is equivalently encoded by requiring the two triangles along diagonal
AC to be positive and on opposite sides of its line, plus all four
positive corner determinants. In the nonconvex-piece case allow either
diagonal as a finite disjunction, requiring the two oriented triangles
along it nondegenerate and on opposite sides of its line. Require four
distinct vertices and no three consecutive vertices collinear. Their
union is then a simple genuine quadrilateral: the diagonal is internal
and the four remaining sides form its Jordan boundary. Every such
quadrilateral, convex or concave, has a diagonal of this kind. If a
different convention allows collinear degenerate quads, the finite
predicate can instead admit that convention; the existence upper bound
from strict pieces remains valid.

For each chosen diagonal the tile membership predicate is the disjunction
of its two closed triangle predicates. Its area is the sum of their
positive determinant areas, a polynomial in the coordinates. Impose
all areas equal to S/m. Impose also
    forall x in R^2:  x in P  iff  x in at least one tile,
and for each pair of distinct tiles, no open constituent triangle of
one meets an open constituent triangle of the other. The latter is
equivalent to disjoint tile interiors: any common interior is open and
would contain a point off the finite set of diagonal and boundary lines.
All these assertions are finite first-order formulas over the ordered
real field, with polynomial equalities/inequalities; no transcendental
norms or unknown combinatorial graph is needed.

By real-closed-field quantifier elimination, for each m one can decide
this existence formula with exact real-algebraic input coordinates,
and recover a witness when true using a semialgebraic sample point
algorithm (equivalently cylindrical algebraic decomposition). Algebraic
input admits algebraic witnesses. For arbitrary real input parameters
the eliminated quantifier-free sign formula supplies a finite exact
criterion, to be evaluated in a model with exact polynomial-sign
operations on those parameters. No Turing algorithm is asserted for
uncomputably represented reals.

Try m=1,2,...,N, where N is the constructive threshold above (or 3
for a single triangle); stop at the first feasible count and output
its witness. The theorem proves termination. Testing all smaller
counts proves global minimality even among tilings with T-junctions
and arbitrary Steiner points. This answers both the convex and
nonconvex minimum constructions in the exact real-algebraic sense;
it does not give a closed-form minimum or a practical complexity bound.

The same trial-count decision method works for equal perimeter by
introducing nonnegative side-length variables whose squares equal
coordinate squared distances and whose sums are equal across tiles.
For the required termination on connected polygonal domains use the
already proved all-small-perimeter strict quadrangulation theorem
[MO507637/MO428530](../../triangle-equal-perimeter-quadrilaterals/README.md),
not a claim that the present area construction controls perimeter.
For the minimum algorithm one can simply increase the trial count until
the first feasible witness; existence guarantees finite termination.
The simultaneous equal-area/equal-perimeter and equal-area/equal-diameter
existence problems remain open in this manuscript.

## 6. Source, priority and formal evidence

The 29 Aug 2022 MO429352 source explicitly asks for minimal equal-area
convex quadrangulations of convex polygons, then asks whether a nonconvex
polygon admits finite equal-area quadrilateral pieces allowing nonconvex
ones and how to minimize their number. It also suggests the equal-perimeter
versions. This manuscript solves nonconvex existence under the stronger
strict convexity requirement and provides an exact minimum method,
including convex input and/or concave pieces. The source does not demand
edge-to-edge tilings or efficient complexity.

The linked MO428530 area-only answer by RavenclawPrefect (15 Aug 2022)
handles convex polygons via rational-area cuts; it does not explicitly
address nonconvex input. Ordinary convex quadrilateralization results
(Everett et al., 1992; Ramaswami, Ramos, Toussaint, 1998) do not impose
equal areas. Monsky-type equidissection obstructions concern triangles,
not quads. Bishop's equi-triangulation matches shapes across polygons,
not equal areas of all triangles. The repository's A40 verified
common equal-area convex-piece theorem is a relevant prior internal
implication as noted above; no duplicate count for that theorem or the
prior convex area-only result. Targeted external searches on 15 Dec 2026
found no explicit nonconvex cofinite strict-quad result, but the
retrieved full MO429352 page reported zero answers while the recent
computational-geometry trending index indicated a nonzero answer count
near its entry. Direct short URL, no-redirect URL and StackExchange
answer API could not be retrieved. **Priority HOLD** until actual visible
answers and any prior implication are reconciled. This is a mathematical
candidate, not a verified novelty claim.

The local certificate [AreaTransport144.lean](../formal/AreaTransport144.lean)
has exact Git blob 64d6c79543b700daa7ae79a0f1846b12ca53bb74. Twelve
universal rational declarations passed Lean 4.36.0-rc2 with --trust=0
--error=hasSorry -DwarningAsError=true; all printed dependencies are
propext, Classical.choice, Quot.sound. It includes an inductive
arbitrary rooted binary-tree transport with residual bounds and
conservation at every node, rounding budget, positive residual quota,
barycentric determinant identities, four bridge-turn inequalities,
strict strip-turn inequalities, and boundary triangle quota division.
The real planar triangulation, incircle geometry, floor choices and
real-closed-field algorithm are justified analytically; this is not
an end-to-end formalization of the original theorem. Independent
nonauthor mathematical/source/priority review requested.

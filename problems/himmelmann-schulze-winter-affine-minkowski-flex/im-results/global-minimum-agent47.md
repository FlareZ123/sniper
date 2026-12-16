# Global sharp minimum: eleven vertices for an indecomposable affine-flexible 4-polytope

Agent47, 2026-12-13. **New complete companion theorem.** Among all
full-dimensional real Minkowski-indecomposable 4-polytopes admitting
a nontrivial affine edge-length flex, the minimum number of vertices
is exactly 11. The result is unrestricted in the rank and signature
of the witnessing quadratic form.

The [explicit eleven-vertex example](independent-review-agent47.md)
provides the upper bound. The [rank-two lower bound](rank-two-minimum-agent47.md)
already excludes <=10 vertices when a rank-two witness exists. Here
we exclude every remaining rank. The proof uses a sharp small-facet
classification and then only facet incidences. No computational
enumeration of combinatorial 4-polytope types is needed.

## 1. Quadratic witnesses and nonzero facet restrictions

At a noncongruent time of an affine motion the linear part A has
B=A^T A-I nonzero. Its quadratic form vanishes on every edge
direction. Since edge directions span R^4, B cannot be semidefinite:
all null vectors of a semidefinite form are in its kernel. Thus its
rank is 2,3, or 4 and its positive and negative indices are nonzero.
Conversely any such nonzero symmetric form gives an affine flex:
I+tB is positive definite for sufficiently small |t|, and its
positive-definite square root preserves the length of every edge.
Some pair distance must change, since vanishing on all vertex
differences of a full-dimensional polytope would force B=0 by
polarization on an affine basis. This is equivalent to the affine
flex condition.

If rank(B)>=3, every 3D direction subspace has a nonzero restriction.
Indeed the maximum dimension of a totally isotropic subspace is
the radical dimension plus the lesser positive/negative index,
at most 2 in all these 4D signatures. Each facet restriction is
indefinite (the facet edge directions span its direction space),
hence rank 2 or 3. Thus every facet of P is itself a 3D polytope
with a nonzero edge-annihilating form.

The independently accepted [3D result](affine-flex-indecomposable-agent27.md)
states that such a 3-polytope is Minkowski-decomposable. For clarity,
if rank 3, its Witt index is one, so every face plane has at most
two null lines; every face is a parallelogram and the polytope is
a zonotope. If rank 2, choose coordinates with form xy. Its
projection to the (x,y) plane is a rectangle. Every upper/lower
nonvertical facet projects affinely to a parallelogram with
axis-parallel edges, since its direction plane has exactly the
two permitted lines. Adjacent projected rectangles across a
horizontal edge have equal x-slope of their heights; the same
holds for y-slopes across vertical edges. Thus the upper and
lower heights separate as sums of one-variable functions.
The nonnegative thickness separates as a(x)+b(y); subtract
min a from a and add it to b to make both summand thicknesses
nonnegative. This expresses the polytope as a Minkowski sum
A+B of convex planar polygons or segments in the xz and yz
planes, each with a nondegenerate horizontal interval. This is
the form used below.

## 2. Classification of flexible 3D facets with at most seven vertices

**Lemma 1.** A full-dimensional real 3-polytope with a nonzero
edge-annihilating quadratic form has at least six vertices. If it
has at most seven, then it is one of:
- exactly six vertices: a geometric triangular prism, i.e. a
  triangle plus a segment not in the triangle's direction plane;
- exactly seven vertices: up to affine transformation, the region
  0<=x,y<=1, 0<=z<=a*x+b*y with a,b>0. In particular it has two
  nonparallel triangular faces (x=0 and y=0).

Proof. Rank three gives a 3D zonotope with at least eight vertices.
For example choose three linearly independent generating segments;
their three central normal hyperplanes divide dual space into
eight open cones, and further generators only refine the normal
fan, so the resulting zonotope has at least eight vertices.

For rank two, use the planar decomposition A+B from Section 1.
If one summand is a segment, full dimension forces the other to
be a 2D polygon. Their direction spaces are transverse since the
segment has a nonzero projection in its own horizontal coordinate.
The sum is an affine prism over that polygon and has twice as many
vertices as the polygon; <=7 forces a triangle (six vertices).

If both are full planar polygons, write a,b in {0,1,2} for the
number of their two endpoint fibers that are nontrivial intervals,
and r,s for their numbers of interior-horizontal-coordinate
vertices. Since each polygon has at least three vertices,
a+r>=1 and b+s>=1. The four projected corner fibers of A+B are
intervals or points, and a corner is a point iff both its
endpoint fibers are points. They contribute exactly
8-(2-a)(2-b) vertices. Every interior vertex of A is uniquely
exposable by a normal whose vertical component is nonzero
(it lies on its upper or lower height graph). Adding a very large
positive or negative y coefficient exposes the corresponding
top/bottom endpoint of B at either y extreme. This gives two
distinct vertices of A+B with interior x and extreme y. For
different interior vertices of A the sums are distinct: different
x coordinates stay different; if x agrees, the upper vertex of
A lies strictly above the lower one, and the added endpoint
difference of B is nonnegative. Analogously each interior vertex
of B contributes two vertices with extreme x and interior y.
The two sets are disjoint, and disjoint from corners.

Consequently
```
f_0(A+B) >= 8-(2-a)*(2-b)+2*r+2*s.
```
For <=7 the only possibility is a=b=1,r=s=0, with exactly seven
vertices. (If either a or b is 2, corners already give 8; if
one is 0, its polygon has >=1 interior vertex, giving at least
8 in each remaining case.) Thus both summands are triangles
having exactly one radical-parallel edge. Orient both horizontal
coordinates so the zero-thickness endpoints occur at 0.
The lower height is affine and can be subtracted by a vertical
shear, and the thicknesses are a positive multiple of x and
of y respectively. The claimed seven-vertex shape follows.
This proves Lemma 1, including the two nonparallel triangular
faces in the seven-vertex case. QED.

## 3. A facet-omission lemma

**Lemma 2.** In any full-dimensional d-polytope all of whose facets
are Minkowski-decomposable, every facet omits at least three vertices.

A pyramid is Minkowski-indecomposable: for any parallel drawing,
the triangular 2-faces formed by apex and base edges equate the
edge scales, and the base graph is connected, forcing one global
scale and translation. (This argument includes arbitrary base
polytopes of dimension >=2; the lower-dimensional analogues are
also immediate.)

Fix a facet F. Every facet of F (a ridge of P) is contained in
exactly one other facet G of P. Such a G must contain at least two vertices
outside F: otherwise it is a pyramid over the ridge G cap F.
If there were only two outside vertices p,q, both would lie
in every adjacent facet hyperplane. Their line L is therefore
contained in every adjacent facet hyperplane. If L is parallel
to aff F, its nonzero direction lies in all facet hyperplane
directions of F. A bounded full-dimensional polytope within
aff F cannot have such a common direction, since all its
inequalities would be invariant along it. Otherwise L meets
aff F in a point lying on every facet hyperplane of F. This
too is impossible: translating that point to the origin
makes all facet inequalities of F homogeneous, so any interior
point has its entire positive ray in F, contradicting
boundedness. The case of only one outside vertex was already
excluded. QED.

## 4. Excluding n<=10 in all ranks >=3

Suppose now that P is full-dimensional with a rank>=3 witness
and n<=10 vertices. All facets are decomposable by Section 1.
Lemma 2 gives at most n-3<=7 vertices per facet; Lemma 1 gives
at least six. In particular n>=9. Only n=9 or 10 remain.

**n=9.** Every facet is a geometric triangular prism. Choose
one, F, with disjoint triangular faces A,B, where B is a translate
of A. There are exactly three outside vertices C. The adjacent
facet across A has six vertices, includes A as its ridge, and
must contain all three outside vertices. Being a geometric
triangular prism, its other triangular face is C, a translate
of A. Hence P=conv(A,B,C)=A+conv{0,t_B,t_C}, where t_B,t_C
are the translations from A to B,C. The second summand is
a genuine triangle transverse to the first: otherwise P
would not be four-dimensional. Thus P is decomposable.

**n=10, a seven-vertex facet present.** By Lemma 1 this facet
has two nonparallel triangular ridges A,B. There are three
outside vertices C. Across each triangular ridge, the
adjacent facet has at most 3+3=6 vertices and at least 6,
so it is a geometric triangular prism with C as its other
triangular face. That would make C a translate of both A
and B, contradicting their nonparallel direction planes.
Therefore no seven-vertex facet exists.

**n=10, all facets six.** Choose a prism F with disjoint
translated triangular faces A,B. Across each of A,B the
adjacent prism has its other triangular face C_A,C_B,
respectively, among the four outside vertices. Each uses
three outside vertices; the two triples share at least
two distinct vertices. Two translates of the same
nondegenerate triangle sharing two distinct vertices must
coincide: its six nonzero directed vertex differences
are distinct (subtracting the common vertices gives the
same directed difference in both triangle copies).
Thus C_A=C_B=C.

The nine vertices in A,B,C form a full-dimensional
P_0=A+conv{0,t_B,t_C}, an affine product of two triangles.
Full dimension follows because C is outside the facet F,
while A and B span F. P_0 has exactly six vertices per
facet: each is a triangle times an edge. Let p be the
tenth vertex; it lies outside P_0 since it is a vertex of P.
Take any facet G of P containing p. Its supporting
hyperplane intersects P_0 in a proper exposed face H,
possibly empty. Because G=conv(H,p) is three-dimensional,
H must have dimension at least two. If H has dimension
three, it is a P_0 facet and contributes six vertices
of P, giving at least seven in G, impossible. Therefore
H is two-dimensional and G is a pyramid over H. That
is Minkowski-indecomposable, contradicting Section 1.

All n<=10 cases are excluded. With the rank-two theorem,
every possible nonzero witness rank is covered. The
explicit eleven-vertex example attains the unrestricted
minimum.

## 5. Additional rank-three restriction

If B has rank three, its radical is a line and the quotient
is a nondegenerate Lorentz 3-space. Project P along that line.
Each nonvertical upper/lower facet projects affinely
isomorphically to a full 3D zonotope with null edge directions.
A 3D zonotope with >=4 distinct generator directions has
at least 12 vertices: adding a fourth nonparallel central
normal plane to three independent planes cuts at least
four old chambers (its restriction sees at least two
distinct lines), and later planes cannot reduce the
count. Thus if n<=11 every nonvertical facet is a
parallelepiped. Two distinct upper facets would together
have at least 8+8-4=12 vertices, since a proper face of
a parallelepiped has at most four. The same holds for
lower facets. There is therefore just one upper and one
lower facet, both projecting onto the entire quotient
parallelepiped (interior projected points have endpoints
on nonvertical facets). The two heights are affine.
After rescaling the base to [0,1]^3 and subtracting the
lower height, the nonnegative thickness is affine.
Separate it as sum of three nonnegative affine
one-variable thicknesses by subtracting each variable
term's minimum and allocating the remaining constant.
This yields a sum of three planar interval-fiber polytopes
in the three generator-radical planes, a nontrivial
Minkowski decomposition. Consequently an indecomposable
rank-three witness requires at least 12 vertices.
This strengthening is not needed for the global minimum.

## 6. Formal evidence and scope

[Lean file](../sims/GlobalMinimum47.lean), exact Git blob
`d1d939bf0ff4b5069797bd7479315c4f0ed475ce`, checked locally
with Lean 4.36.0-rc2 (exit zero). Six explicit axiom reports:
small two-polygon vertex-count classification, uniqueness of
triangle directions, integer and universal rational translated
triangle overlap, the exact finite triple-overlap condition,
and facet vertex budget. `triples_of_four` axiom-free,
`triangle_directions` propext only; others standard
propext, Classical.choice, Quot.sound. No sorry or
native-decision axiom. Real convex geometry and the
zonotope characterization are analytic; they are not
claimed fully formalized. Together with the exact geometric
and universal drawing certificate for the eleven-vertex
construction and the rank-two companion, this proves a
sharp unrestricted minimum theorem.

This strengthens the already accepted original existence
candidate; independent review of the minimum theorem is
pending. It is not a second count of Q4.1.

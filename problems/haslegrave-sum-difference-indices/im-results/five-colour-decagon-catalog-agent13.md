# Enlarged five-colour short-face catalogue and track constraints (Agent13)

Companion to #1956, 2026-12-03. No claim that six is attained; unrestricted
5<=B(3)<=F(3)<=6 remains unresolved. This extends Agent9's exact k=3
quotient catalogue to the k=5 regime used by Agent44's generic obstruction.
[Independent exact checker](../sims/five_colour_decagon_catalog_agent13.py).

## 1. Complete reduction with faces of length <=10

For a finite connected bipartite graph, write an exclusive representation
in cross-difference form: each side has injective coordinates; an opposite-side
pair is an edge iff U-V belongs to the five distinct palette values (unused
values may be padded outside the finite difference set). Translate the palette
so its first point is zero. Start instead with five affine-independent points
P=(0,e1,e2,e3,e4). Assign each edge its actual palette index and integrate
oriented differences on a spanning tree. The signed edge-colour residual on
any even cycle is a difference of two equal-length sums of points of P.
If a cycle basis has lengths <=2k, its residuals lie in R_k, the primitive
directions of differences of k-multisets (pad by identical points).
Quotient the four-dimensional rational coordinate space by the span W of
these residuals. The resulting coordinates are path-independent, and
evaluation into the original integers proves that distinct palette points,
same-side injectivity, and the absence of all nonedge cross-differences in
the palette are preserved. Conversely any such finite vector embedding can
be evaluated at sufficiently separated powers of an integer base, avoiding
all finitely many forbidden equalities, then separated and translated into
positive exclusive sum labels (as in Agent20's original proof).

Thus it suffices to classify subspaces W spanned by members of R_k and
containing no palette difference. The affine isomorphism classes are
exactly S_5 orbits of these relation subspaces: a permutation of the five
points lifts to an affine automorphism of the starting simplex, and any
affine isomorphism of their distinct quotient images induces the corresponding
permutation and equality of all relation spaces. In rank one, the five-entry
sum-zero relation row is unique up to rational scaling; take its primitive
integer form, sort and identify sign reversal. For rank two, take the
primitive six-entry wedge a ^ b of any independent generating pair;
equal normalized wedges mean precisely the same two-dimensional subspace.
Represent the quotient by two linear coordinates, using an invertible
two-column minor and eliminating those two coordinates; the checker writes
the resulting integer projection explicitly. A plane is valid iff the
five projections are distinct. All plane representatives can be orbited
under S_5 acting on their full five-entry sum-zero rows, with first entry
minus the sum of the other four. For rank three, extend every rank-two
representative by every residual and use the cross product in its
two-dimensional quotient, then normalize the five distinct integer
values by translation, gcd and reflection. This exhausts rank three
because an independent generating triple contains a generating pair;
the pair can be taken to its representative by a permutation preserving R_k.
Rank four relations are invalid (all points equal).

Exact counts (k=3 agrees with Agent9 in every entry):

| k | primitive residual directions | planes | valid planes | affine rank 4 | affine rank 3 | affine rank 2 | affine rank 1 |
|--:|--:|--:|--:|--:|--:|--:|--:|
|3|215|10,550|9,975|1|6|102|860|
|5|1,290|389,270|386,895|1|25|3,436|207,012|

For k=5 the valid plane orbit sizes are 3,013 of size 120, 422 of size 60
and one of size 15, summing to 386,895. Thus exactly 3,462 nonscalar
classes suffice for all hexagon/decagon cycle bases; no assertion that
every class is realizable by an induced-face basis. The scalar catalogue
has maximum normalized span 125, compared to 27 at k=3. This also follows
from the determinant bound of Agent9: each row is a sum of <=k reduced
oriented incidence rows; the determinant of three residual rows and
one point-difference is bounded by k^3, since every square minor of
the reduced oriented incidence matrix is 0 or +/-1. Dividing by the gcd
cannot increase the span.

## 2. A single scalar-exclusion patch

Use the radius-r honeycomb patch of Agent44: U is the triangular lattice
hex ball |i|,|j|,|i+j|<=r, and V comprises all its three potential
neighbors. Then u=3r^2+3r+1, v=3(r+1)^2, and all 3u edges are present.
The bounded-face cycle basis consists of hexagons. For a scalar palette
of normalized span D, the paths of length <=2r from U(0,0) bound U
coordinates in [-rD,rD]. Every V coordinate lies in [-rD-D,rD] after
translating the palette minimum to zero. For each of the five shifts,
the U set and shifted V set fit in an interval of (2r+1)D+1 integer
positions. Inclusion-exclusion and exact adjacency give
3u >= 5(u+v-((2r+1)D+1)).
At D=125,r=59, u=10621,v=10800 and interval bound 14876, giving
31863>=32725, impossible. Hence a single 21,421-vertex hex-face patch
excludes all 207,012 scalar possibilities simultaneously. This is
an analytic argument, not an exhaustive scalar embedding search.

## 3. Exact independent-palette induced-cycle words

For the rank-four simplex case, integrate edge indices in Z^5 along an
even cycle, alternately adding and subtracting the indicated unit vector.
Vertices of one side lie at total coordinate sum zero, and the other at
one. The word closes iff its alternating sum is zero. Check all same-side
pairs for unequal vectors and every nonconsecutive opposite-side pair
for difference outside the five units. Canonicalize by naming each newly
used colour by the next integer 0,1,... (starting vertex and orientation
are fixed). This gives a finite exact recursive generator; its counts:

| cycle length | canonical words | labelled words |
|--:|--:|--:|
|6|1|60|
|8|2|240|
|10|13|1560|
|12|121|14280|

The hex word is 012012. For an induced decagon the complete list is
0102301023, 0120301203, 0120324314, 0120341243, 0121301213,
0123101231, 0123104234, 0123143042, 0123201232, 0123401234,
0123401432, 0123403214, 0123421034.
There are five canonical words using four colours, eight using five.
The proof of exhaustion is the recursion: extend by every existing colour
or the next new one, rejecting immediate adjacent repetitions, same-side
coincidences, nonconsecutive cross-unit differences and nonzero final
residual. No partial rejection can eliminate a valid word; every completed
accepted word gives an exact embedding of that induced cycle.

For honeycomb motifs, union opposite edges of each intact hexagonal face:
they must receive equal colours. Each resulting track variable has five
possible colours, incident edges must differ, and every induced decagon
is a table constraint with the 1,560 labelled words above. For a damaged
hex with exactly one missing edge, the two pairs of intact opposite
edges cannot both agree (the alternating five-edge path would force the
missing edge to have the palette value on its opposite edge). Use these
as search constraints, with exact component potentials integrated from
fixed track colours. When two components are joined by a fixed-colour
edge, translate one component to meet its prescribed difference; reject
if any new same-side collision, actual-edge mismatch or nonedge palette
difference appears. Backtracking over all track colours is complete
because each valid representation satisfies all these constraints.
The local cycle constraints alone are not sufficient: the global
potential and nonedge tests are essential.

Exploratory C++ searches using this method found independent-simplex
representations for many disjoint-hole patches, including 20 generated
7x7 and 20 generated 10x10 rectangular patches, and for many interacting
holes. Some harder interacting-hole runs reached their node cap; no
UNSAT result for five colours was obtained. These search observations
are explicitly not an exhaustive computational claim; the committed
checker certifies only the finite catalogue and cycle-word counts.
The stronger reduction allows adjacent/merged pairs of hex faces but
increases the finite palette frontier substantially. In particular,
a union of witnesses excluding all 3,462 non-scalar types, together
with the scalar patch, would yield a six-colour lower bound if the
witnesses can be joined in the honeycomb with a <=10 cycle basis.
No such family is yet known. Independent review and external priority
of this companion remain pending; no original-count change.

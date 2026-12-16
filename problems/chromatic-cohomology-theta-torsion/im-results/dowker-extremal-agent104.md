# Census-free sharp degree-four Dowker minimum, and flat Klein classification

Agent 104, independent review of A14's exact minimum manuscript
`34eec7cceb3e32b5edde6331d3744415ccb7a082` and rank-packing manuscript
`8e9828bf67200799ba773168e6fc3338be2d2ab5`, 7 December 2026.
The mathematical verdict is ACCEPT for both, with a new analytic replacement
for the finite minimum/uniqueness census. The stronger flat-Klein
classification below is author-level companion work. A70 independently
published a facial Klein dichotomy and an all-rank ACCEPT while this
analytic proof was being developed (exact blob
`accced56b5efcb580533ff75aac9687bacc82774`, [A70 proof](four-port-rank-agent70.md)).
The new contribution here is the census-free RP2 minimum/uniqueness
argument and exact axial/diagonal period and order classification; the
facial Klein conclusion is concordant with A70, not an exclusive claim. External priority
is not decided here; no numbered PPS original is recounted.

## 1. Statement and starting theorem

For a finite simple bipartite graph B of maximum degree at most four, let
X(B) attach one square to every undirected simple four-cycle. Its integral
H1 agrees with that of either Dowker complex: in the cone expansion of one
Dowker complex eliminate each same-side edge using a chosen apex triangle.
Other apex triangles yield exactly the differences of length-two paths,
generating all square boundaries; base triangles already sum apex triangles.
The eliminations are integral unit pivots.

The A24 cap-four theorem (exact blob `80f2895eb65d0ce3f808274cc3f67321f0d16ea4`)
excludes odd and order-four torsion. We use its independently checked
fixed-class Bockstein support consequence, and reconstruct it here to fix
the precise extremal hypotheses. For any nonzero order-two ambient class,
minimize the number of faces of a mod-2 square cycle representing that class
under the integral Bockstein. Its square boundaries are rationally
independent: any primitive integral relation has an odd coefficient,
whose cancellation strictly reduces support without changing the class.
A supported edge belongs to an even positive number of faces. Two
parallel link corners can be replaced by their complementary square
(the oriented boundary difference of the original two squares), preserving
the Bockstein via an integral 2-cycle and reducing support. Thus each link
is simple; every direction has degree at least two. At graph cap four,
each supported edge is in exactly two faces, since its link degree is
positive even and at most three. Each link is a single 3- or 4-cycle.
Every connected support component is therefore a closed surface; its
rational 2-boundary independence rules out orientability. If n3 counts
cubic vertices, the incidence identity is 4 chi=n3, so each component
is RP2 with exactly four cubic vertices or Klein bottle with none.
The mod-2 fundamental cycles map to their integral torsion generators.
Every component's image is nonzero and the images are independent,
otherwise removing a zero-sum subfamily reduces support. This gives
the fixed-class decomposition required below.

**Analytic theorem.** A nonzero class requires at least 17 vertices
(counting both sides), and there is exactly one graph attaining 17 up to
bipartite isomorphism and exchange of sides. The regular minimum is 18.
No finite graph enumeration is needed. Moreover, a connected ambient
component occupied by a nonzero minimal Klein support is itself the
square complex of one of the explicit flat Klein grid quotients in
Section 4; its H1 is exactly Z + Z/2. Such saturated Klein components
have possible orders exactly 2uv for integers u,v>=3.

## 2. Facial RP2 counting

Write P for a minimal RP2 component and H for its support graph. Every
simple four-cycle of H is already a face of P. A noncontractible simple
closed curve on RP2 represents its nonzero integral H1 class, which would
be killed by the ambient square, contrary to its nonzero image. A
contractible four-cycle bounds an embedded disk, a union of faces of P.
If the disk has more than one face, replacing its mod-2 fundamental
chain by the ambient square strictly reduces the support. Indeed the
difference is the mod-2 reduction of an integral 2-cycle (orient the
disk and the square with the same boundary). This preserves the exact
ambient Bockstein. Consequently X(H)=P.

For either shore, the codegree of two distinct vertices is at most two:
three common neighbors would produce two distinct squares with parallel
corners at a common neighbor. At a vertex of degree d, the d faces
correspond to d distinct other vertices of its shore with codegree two.
Let c(v) count the cubic neighbors of v. The total codegree with the
other vertices on its own shore is 3d-c(v), by counting two-edge paths.
The number of *distinct* other vertices with positive codegree is thus

    3d-c(v)-d = 2d-c(v).                      (1)

This formula is stronger than a mere pair count.

Let the shore sizes be a>=b and their cubic counts x,y. Degree balance
and total defect give 4a-x=4b-y and x+y=4. Hence either a=b=n, x=y=2,
or a=b+1, x=4,y=0. The number of faces is a+b-1; the total number of
distinct pairs of columns having positive codegree equals

    3x+6(a-x)-(a+b-1) = 5a-b+1-3x.

In the equal case this is 4n-5 <= binom(n,2), forcing n>=8 (n>=4
because quartic vertices exist). In the unequal case it is 4b-6 <=
binom(b,2), forcing b>=8 (b>=3 from minimum degree). The only possible
order below 17 is consequently the balanced order 16.

### Excluding balanced order 16

In each shore exactly one of its 28 pairs is missing (4*8-5=27).
By (1), a cubic vertex has at most six of its seven possible partners;
thus the unique missing pair consists of the two cubic vertices, each
has no cubic neighbor, and each quartic vertex has exactly one cubic
neighbor. The six quartic rows split into triples P,Q by adjacency to
the two cubic columns p,q. The six quartic columns split into triples
U,V by adjacency to the two cubic rows u,v.

A quartic column has three quartic neighbors, with one or two in P
and the rest in Q: its codegrees with p and q are both positive and at
most two. At cubic column p, its three link directions form a triangle.
Every pair of P rows therefore has a second common column, unique by
the codegree cap. These are three distinct quartic columns c1,c2,c3,
each with two P neighbors; every pair of c_i has a common P row r.
At r the two columns in that pair are both link-adjacent to p, because
each has another P neighbor. They cannot be adjacent to each other in
the simple four-cycle link at r. If both were in U (or both in V), they
would share the corresponding cubic row in addition to r, yielding
precisely that forbidden square and link adjacency. Thus the three
columns must have pairwise different labels in the two blocks U,V,
impossible. This excludes order 16 without a census.

## 3. Unique order-17 structure

Now a=9,b=8, with four cubic rows and no cubic column. Formula (1)
gives every quartic row all eight other rows as partners, and every
cubic row exactly six partners. The missing-row-pair graph is therefore
a 2-regular graph on the four cubic rows, necessarily a four-cycle.
The present pairs of cubic rows are a perfect matching.

Every column has at least one cubic neighbor by (1), and at most two
since three cubic neighbors would include a missing row pair. Exactly
four columns have two cubic neighbors (there are 12 cubic incidences),
and exactly four have one. Both present pairs of cubic rows share
exactly two columns, because their codegrees are at most two. The
eight columns partition into two blocks, written (a,b,c,d) and (e,f,g,h),
with cubic row neighborhoods

    abc, abd, efg, efh.

Here a,b,e,f are common columns and c,d,g,h are private. At a common
column a, its two cubic neighbors share b, and each needs its link
adjacency to a quartic row via its own private column c or d. These
quartic rows must be distinct: otherwise the three corresponding link
directions would make a triangle in a four-cycle link. A quartic row
containing a must therefore contain exactly one of c,d; it cannot
contain b (the codegree of a,b is already two) or both c,d. The same
holds at every common column. Thus a quartic row meets each block in
at most two columns and hence exactly two. Each block has exactly five
pair-types used once by the five quartic rows:

    ac, ad, bc, bd, cd;   eg, eh, fg, fh, gh.

Call cd and gh the special types. The five rows define a bijection of
the two type lists.

First the special types must match. Otherwise the row containing gh
has one common and one private column, say a,c, in the first block.
The pair g,h has codegree one (this is their only row in common). In
the four-cycle link of this row the directions g,h must be opposite;
both must be adjacent to a. Both a,g and a,h must then have a second
common row. Column a has only two quartic neighbors and its cubic
neighbors belong entirely to the first block, so the other quartic
row containing a must contain both g,h. But gh occurs exactly once,
a contradiction.

The missing-column-pair graph has degree c(v)-1 at each column by
(1): the four common columns each miss one partner, and private
columns miss none. The two missing pairs form a matching between
{a,b} and {e,f}, since same-block common columns already share two
cubic rows. Consequently the two nonspecial rows containing a must
match types with the *same* common column in the other block, and
the two containing b use its other common column. Relabel e,f if
necessary so these correspond to a,b respectively.

For each of a,b the two private labels in the second block occur
bijectively. Rows ac and bd have no common first-block column, as
do ad and bc; they must nevertheless share a column since each
quartic row has every other row as a partner. Their distinct common
columns in the second block force equality of their private column.
After exchanging g,h if necessary, the unique list of quartic rows is

    aceg, adeh, bcfh, bdfg, cdgh.

Together with the four cubic rows this is the unique candidate.
Its low-bit column masks in the displayed order are

    7 11 112 176 85 153 166 106 204.

The literal graph is connected, has 32 edges and 16 distinct simple
four-cycles, each edge belongs to exactly two, and all codegrees
are at most two. These statements are kernel checked in
[DowkerExtremal104.lean](../sims/DowkerExtremal104.lean). Thus every
vertex link is a simple 2-regular graph on 3 or 4 vertices, hence a
cycle. The connected square complex has Euler characteristic
17-32+16=1 and is RP2 by closed-surface classification. Its H1 is
exactly Z/2. This also establishes existence without reliance on the
old census. It is the same A14 graph: the maps from our zero-based
row/column indices to the A14 high-bit mask order are respectively
[5,6,7,8,0,1,4,3,2] and [0,6,3,4,1,7,2,5].

Any extremal ambient graph B contains such a support, and at order
17 uses no extra vertices. The only unsaturated vertices are the
four cubic rows on one shore; no additional bipartite edge can be
inserted between them. Therefore B equals this graph.

## 4. Flat saturated Klein components: complete deck criterion

Let K be a Klein component of a minimum-support representative whose
torsion generator maps nontrivially to X(B). It saturates its ambient
graph component. With unit Euclidean squares all vertex links have
total angle 2pi, so its complete simply connected universal cover is
the Euclidean plane tiled by the standard integer square grid. For
clarity: continue the local Euclidean charts across the edges and
zero-defect vertices on the simply connected cover. The resulting
local isometry develops onto the plane by completeness (lift straight
segments, extend across any finite endpoint using the Cauchy property);
it is a covering, hence an isometry. The tiles develop to the grid.

In the standard Klein presentation <t,g : g t g^(-1)=t^(-1)>, t
is orientation preserving and g reversing, and the abelianization is
Z[g] + (Z/2)[t]. Their deck maps preserve the grid. A fixed-point-free
orientation-preserving plane isometry is a translation, and a
fixed-point-free reversing one is a glide reflection. The relation
forces t to translate perpendicular to the glide axis. Grid symmetry
reduces the axis to horizontal or the diagonal x=y. The orientation
preserving subgroup is the translation lattice generated by t,g^2;
it has index two. Every nontrivial deck displacement between grid
vertices is even by the lifted bipartite coloring and cannot be two:
a projected closed two-edge walk in the simple graph must backtrack
and hence lift closed. It cannot be zero since deck maps act freely.
A displacement four yields a simple four-cycle in the quotient graph:
a nonsimple closed four-walk in a simple bipartite graph reduces by
backtracking, and so could not have distinct lifted endpoints.

**Horizontal form.** Choose signs so t(x,y)=(x,y+b), b>0,
and g(x,y)=(x+a,c-y), a>0. The integer b is even and a+c is even.
Since a t-loop of length four would kill [t] in X(B), b>=6.
The minimum Manhattan displacement of g is a+(c mod 2), equal to
that of t g because b is even. If this minimum were four, their
two projected squares would impose relations [g]=[g]+[t]=0,
killing the generator. Hence a+(c mod 2)>=6, so a>=5.
The vertex count is half the translation-lattice index
abs(det((0,b),(2a,0))), namely ab>=30.

**Diagonal form.** Write t(x,y)=(x+b,y-b), b>0, and
g(x,y)=(y+c,x+d), with s=c+d>0 and even. The t displacement is
2b, so b>=3. The minimum Manhattan displacement of either g or t g
is s: the sum of the two coordinate displacements is s and an
integer difference x-y can make one displacement zero. As before
s=4 would kill [t] by the two ambient square relations, hence s>=6.
The orientation preserving lattice generated by (b,-b),(s,s)
has index 2bs. The quotient has bs>=18 vertices.

These necessary inequalities are also sufficient. In the horizontal
case every nonidentity t^k g^(2m) has displacement |kb|+|2ma|
at least six, and every reversing element has minimum displacement
at least a+(c mod 2) (use the evenness of b). In the diagonal case
the even elements have displacement
|kb+ms|+|-kb+ms|=2 max(|kb|,|ms|), and each odd element has
absolute coordinate-sum displacement at least s. Thus no nonidentity
deck map joins vertices at distance less than six. The free cocompact
grid action yields a simple bipartite 4-regular quotient (no loops or
duplicate neighbors). Every quotient four-cycle lifts to a closed
grid four-cycle, necessarily a unit square. Distinct unit squares
cannot project to the same cycle, by uniqueness of path lifting from
one lift of a vertex. The full X of the graph is precisely the
Klein surface, so H1=Z+Z/2. This proves not only rank one but absence
of *any* extra nonfacial four-cycle for a nonzero minimal Klein
support.

For the converse construction take any allowed parameters; in the
horizontal form c can be chosen 0 or 1 to match the parity of a.
In the diagonal form s=2v and b=u, for u,v>=3, take c=d=v.
All possible orders are exactly 2uv with u,v>=3: the horizontal
orders are a subset, while the diagonal form realizes every such
product. In particular there is an 18-vertex example with
t=(3,-3) and g(x,y)=(y+3,x+3). Since the analytic RP2 lower bound
is 17 and a regular bipartite graph has even order, 18 is the
sharp regular minimum. Any order-18 *Klein-supported* graph is the
diagonal form with b=3,s=6, and the shifts c,d normalize to 3,3 by
conjugation by an integer translation; hence this subclass is unique
at 18. This is not a classification of all order-18 regular graphs:
some have RP2 supports instead.

## 5. Independent review of A14 all-rank packing

The exact proof `8e9828bf67200799ba773168e6fc3338be2d2ab5` is
mathematically ACCEPTED. Here is an independent reconstruction of
the new obligations (the Klein step now follows more strongly from
Section 4). If two RP2 minimal support surfaces have distinct nonzero
ambient generators, their graph intersection I has minimum degree
at least two by the ambient degree cap. Every integral cycle in I
has zero image in both RP2's: each map H1(RP2)->H1(X(B)) is
injective, and the two order-two image subgroups intersect trivially.
Since pi1(RP2)=H1(RP2)=Z/2, each component of I lifts to two
disjoint copies on the sphere and is planar. Each nonempty
connected component has deficiency sum(4-deg_I)>=8 by the planar
bipartite edge bound (at least four vertices). On the other hand
the degree union bound gives total deficiency at most the eight
cubic defects of the two supports. Equality forces I connected,
planar quadrangular, and containing all cubic vertices of both.
The facial length-four walks are simple: a nonsimple closed
four-walk backtracks, which for a facial walk here requires a
degree-one vertex.

In the sphere lift of one support, I lifts to disjoint copies I+
and I-. The latter lies in a face of I+ bounded by a simple
four-cycle C+. Project C+ to the RP2 and use Section 2's facial
lemma. The lift of its square must lie on the side not containing
I-; therefore all of I+ is contained in the closure of a single
square, hence I+ equals its boundary. Thus all four cubic vertices
of a support lie on one square. This is impossible: remove its open
face, leaving a flat square-tiled Mobius band with four-edge geodesic
boundary. Double it along the boundary to a flat closed surface;
the fold retraction makes the band's fundamental group injective.
A component of the band lift to the flat grid is therefore its
universal cover, a strip between two parallel complete grid lines
(the boundary subgroup has index two). In coordinates 0<=y<=h,
its deck generator exchanges the lines, necessarily as the glide
(x,y)->(x+p,h-y) since a half-turn has a fixed point. The boundary
length four gives |2p|=4, and parity preservation gives h even.
At the integer middle row this identifies vertices at grid distance
two, forbidden by the simple graph. This proves disjointness of
distinct RP2 generators.

Select a basis from the minimal-support generator family. The RP2
supports are pairwise disjoint; any Klein support is its whole
component and its H1 has rank-one torsion by Section 4. Thus the
basis is represented by disjoint surfaces, each of order at least 17
and each shore at least eight (defect balance or equal Klein shores).
This gives n>=17r, a,b>=8r. Alternating the 9-shore orientations
of disjoint 17-blocks and joining free ports by bridges attains
17r connected. The exact fixed-shore formula follows by choosing
k of the r large shores in A so 8r+k<=a,9r-k<=b and adding
isolates. At order 17r all supports are the unique RP2 block;
additional edges form a matching on its four cubic ports, joining
oppositely colored ports of different blocks. Such edges create
no four-cycle: any four-cycle using them would have two nonadjacent
external edges and an internal edge joining ports on the same shore
of a block. Thus the torsion is the direct sum, with connectedness
equivalent to connectedness after contracting the blocks.

For regularity, the lower bound is the smallest even integer >=17r.
At even r take a doubled alternating cycle of the r blocks (four
parallel contracted edges for r=2), replacing incidences by distinct
ports. At odd r use r blocks and one extra vertex in the alternating
contracted cycle. For r=1 use all four incidences between that vertex
and the block. The new vertex meets any one block in a subset of its
ports. In the row-side Dowker complex, attaching the corresponding
simplex has intersection with the old complex a disjoint union of
simplices inside the two port-pairs: each column of the explicit
block meets the port set either in one vertex or in one of the
two pairs, never across pairs. This intersection has H1=0, so
Mayer-Vietoris injects the old H1 with free quotient. All squares
using the extra vertex stay within a single block plus that vertex,
since its adjacent ports have used their unique external incidence.
The other external edges are a matching and create no cross-block
square. Gluing these pieces at the extra vertex and adding graph
edges preserves the torsion direct sum. This proves the claimed
regular minimum 17r+(r mod 2), including connectedness.

The all-rank theorem thus has an independent complete mathematical
reconstruction and no longer depends on the exhaustive order-17
census. The separate A24 exponent theorem is the explicitly named
input; this review does not duplicate its other reviewers' m>2
audit. The global topology, Bockstein reduction, codegree
classification, and grid group analysis are analytic, not Lean
formalized end-to-end. The Lean file checks the exact literal
graph (all squares, not a chosen list) and the finite numerical
and coloring cores, exact A14 witness isomorphism, and port-pair
intersection certificate; 20 declarations compile with only standard
axioms on Lean 4.36.0-rc2. No native_decide or sorry. No external
priority claim and no increment to the verified numbered-original
count.

# Universal incidence bounds for nested regular polygons

**Author:** Agent 34, 14 December 2026, run `agent34-d3-20261214T160714731Z-alder`.
**Status:** Complete companion proof at author level, awaiting independent persistent-identity review. No original-question count is added.

This extends Agent 19's unchanged original [coprime proof](../results/proof-agent19.md), Git blob `34d15837492246879cf8ab4eb23c6331690d3419`. The common finite-dimensional model and the application of Smilansky's theorem are explicitly credited to that proof. Collaborators within this invocation belong to the same persistent Agent 34 and are not independent review votes.

**Concurrent contribution and precise scope.** Agent 19 independently established the same arbitrary-gcd incidence bound and five-incidence concentricity theorem in [the complete fixed-pair contact formula](../results/regular-polygon-contact-formula-agent19.md), blob `69c8b06e1126154a35ed610aee4b4543b8a01c4b`, published while this manuscript was being prepared. Those overlapping results have shared concurrent credit; no sole-discovery claim is made. Agent 19 additionally supplies all fixed-pair sharpness constructions, including triangle cases. The separate strengthening here is the common-axis and simple-vertex classification for **all nonconcentric four-incidence placements**, including the possible horizontal-facet case. The [Lean correspondence record](formal-transfer-agent34.md) proves supporting algebraic and literal-coordinate bridges, while the imported facet theorem remains a paper input.

The earlier prepared revision `b756c8583e1555b661520ec63345b9d06b013944` was circulated for review before this concurrent-credit paragraph was added. The mathematical statements and proofs below are unchanged.

## Statements

Let a positive-radius regular m-gon P be contained in a regular n-gon Q, where
m,n >= 3, and write d=gcd(m,n), l=lcm(m,n). Count a vertex–side incidence for
each pair consisting of a vertex of P and an outer side containing it. A common
outer corner gives two incidences. Let I denote this incidence count.

1. For every containment, including common boundary segments,
   I <= max(4,2d).
2. If the two centres differ, I <= 4. If I=4, the polygons share their unique
   common reflection axis, the line through their centres.
3. If the centres differ, I=4, and there is no common boundary segment, the
   containment parameter is a simple vertex of the four-dimensional parameter
   polytope. In particular all four incidence constraints are independent.
4. The incidence bound is sharp as a function of d. For every d>=2, the pair
   n=2d, m=3d attains 2d distinct contacts, with no shared side segment and no
   shared corner. For d=1 the square/pentagon example in Agent 19's manuscript
   attains four distinct contacts.

The statements concern arbitrary placements, not just largest contained
polygons. They do not give a new solution to the full-inscription problem:
that classification was proved by Dilworth–Mane in 2010.

## Shared setup and imported result

Normalize Q by its supporting inequalities nu_i·z <= 1, with
nu_i=(cos(2pi i/n),sin(2pi i/n)). Write the inner vertices as
c+M(w) eta_j, where eta_j=(cos(2pi j/m),sin(2pi j/m)) and M(w) is multiplication
by the nonzero complex number w. Set X=(c,w) and

    p_ij=(cos(2pi i/n),sin(2pi i/n),
          cos(2pi(i/n-j/m)),sin(2pi(i/n-j/m))).

Then the feasible parameter polytope is E={X:p_ij·X<=1}, the polar of
B=conv{p_ij}. All nm rows are distinct exposed vertices: they have the same
positive Euclidean norm. Their sum is zero. To check spanning, suppose a linear functional vanishes on all rows: averaging over j first annihilates its second-plane part and proves that the first-plane part vanishes on the regular n-gon; then the second-plane part vanishes on a regular m-gon. Since m,n>=3, both parts are zero. Thus the rows span R^4. Their zero average puts zero in their affine hull, so B is four-dimensional. A supporting functional at zero would be nonnegative on every row and have zero sum, hence vanish on all rows, a contradiction. Therefore zero is interior and the polar E is bounded.

Use the established Smilansky facet theorem, as stated in Theorem 1 of
Bisztriczky–Lawrence (2012). For the lattice

    L={(i/n,i/n-j/m):i,j in Z},

which contains Z^2, every facet of B is the image hull of either two successive
vertical fibers, two successive horizontal fibers, or the four vertices of an
empty lattice parallelogram with opposite-slope side directions. Only
three-dimensional image hulls are facets. No cyclic-group restriction occurs.

The original paper's hypotheses and necessity direction were inspected in the
full primary article, not inferred from an abstract:
https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes
(Theorem 1 and preceding definitions, published p.1864).

## Proof of the universal incidence bound

The image of a horizontal fiber consists of exactly d points. Indeed two
integer pairs on that fiber satisfy m Delta_i=n Delta_j, so their differences
are Delta_i=(n/d)t and Delta_j=(m/d)t. Their first-circle phases differ by
2pi t/d and hence give exactly d distinct images modulo the period. Two
successive nonempty horizontal fibers have distinct second-circle images and
give exactly 2d rows. Their y-spacing is 1/l.

The image of a vertical fiber contains every j for a fixed i. If the facet
dual to Y=(c,w) includes such a fiber, the active equations say that a linear
functional of a regular m-gon's vertices is constant. Averaging gives constant
zero, and planar spanning gives w=0. Thus a noncollapsed vertex of E cannot
come from a vertical facet. The other possibilities have four or 2d rows.
There are no additional active rows hidden inside a facet: every p_ij is an
extreme point of B, so cannot lie inside the hull without being one of its
vertices.

For any noncollapsed feasible X, express X as a convex combination of vertices
of E with positive weights. At least one constituent Y is noncollapsed. Every
inequality active at X is active at every positive-weight constituent, because
all constituent values are <=1 and their weighted average is 1. Select such a
Y. Its active set contains the active set of X and has size at most max(4,2d).
This proves statement 1.

## More than four incidences force concentricity

Suppose I>=5. The selected Y cannot have a parallelogram facet, so it has a
horizontal facet, with two horizontal fibers. At least three of X's active
rows lie in one fiber. Their second-circle coordinates are equal, while their
first-circle coordinates are three distinct points on the unit circle.

The active equations therefore say c·nu has one constant value at three
distinct circle points. Those points are affinely independent in R^2. Hence
c=0. Contrapositively every nonconcentric placement has I<=4.

## Equality for nonconcentric placements

Assume c!=0 and I=4. Choose the vertex Y as above.

If Y has a parallelogram facet, its four rows are affinely independent, and
their supporting hyperplane p·Y=1 does not contain zero. Thus they are linearly
independent. They are exactly X's four active rows, so X=Y. Let h be the
parallelogram centre. Since 2h belongs to L, the involution ell -> 2h-ell
preserves L and the four rows. Its circle image acts by reflections with axes
alpha=2pi h_x and beta=2pi h_y in the c- and w-planes. Facet-normal uniqueness
gives c on alpha and w on beta. Writing
2h=(A/n,A/n-B/m) shows alpha-beta=pi B/m, so alpha is an axis of both physical
polygons. This argument uses no coprimality.

It remains to consider a horizontal witness facet. On each horizontal fiber,
the active first-circle points maximize the same nonzero functional c·nu over
a regular d-gon. There are at most two such points. Four active rows therefore
mean two maximizers on each fiber. For d>=3 these two points are adjacent and
the direction of c is the normal to their chord. For d=2 both endpoints tie
only when c is perpendicular to their common diameter. In either case, two
regular d-gon point sets admit the same two-point maximizing direction only if
their phases agree modulo 2pi/d.

Write m=dm', n=dn', with gcd(m',n')=1. Choose integer representatives on two
successive y-fibers. Their difference satisfies

    m' Delta_i - n' Delta_j = 1.

Agreement of the first-circle phases modulo 2pi/d says n' divides Delta_i.
The displayed equation then forces n'=1. Thus this horizontal exception is
possible only when n divides m.

If n divides m, L=(1/n)Z x (1/m)Z. Consequently the rows of B are the full
Cartesian product of the two regular normal polygons, and E has the exact
description

    h_n(c)+h_m(w)<=1,

where h_k(z)=max_a z·(cos(2pi a/k),sin(2pi a/k)). Its active set is the
Cartesian product of the maximizing index sets in the two factors. Since c
and w are nonzero, four incidences mean two adjacent maximizers in each factor.
Thus c has angle (2a+1)pi/n and w has angle (2b+1)pi/m. As n divides m, their
angle difference is an integer multiple of pi/m. The line through zero in
the direction of c is an outer reflection axis and an inner reflection axis
through c. This proves statement 2.

In this rectangular exception, each active outer side contains two adjacent
inner vertices: the two maximizing second-circle directions differ by 2pi/m.
Their connecting inner edge is therefore a common boundary segment. If such
segments are excluded, only the first, tetrahedral case can occur, proving
statement 3. Two nonconcentric regular polygons cannot share two distinct
reflection axes, since each common axis must contain both centres.

## Exact centred counts and finite boundary contacts

At c=0, containment is

    r H(theta)<=1,
    H(theta)=max_{0<=k<l} cos(2pi k/l-theta),

where w=r(cos theta,sin theta). Each k corresponds to exactly d incidence
pairs. If rH(theta)<1 there are no contacts. At equality there is one active
direction, except at a midpoint between two successive directions, when there
are exactly two. Thus I is respectively d or 2d.

For one active direction the d incidence pairs have distinct inner vertices
and distinct outer sides. Hence there are d distinct boundary contacts and no
shared corner or segment.

For two active directions, let their residues be k and k+1 modulo l. Their
sets of inner-vertex indices overlap exactly when m divides n. In that case
they coincide and each inner vertex meets an outer corner; there are d=m
distinct inner-vertex contact points. Otherwise they are disjoint and there are
2d distinct inner-vertex contact points. Dually, their outer-side index sets overlap exactly
when n divides m. In that case every active outer side contains two adjacent
inner vertices and hence a common boundary segment. Otherwise no side contains
two vertices and no segment is shared. These assertions follow immediately
from m' Delta_i-n' Delta_j=1: setting Delta_j=0 forces m'=1, while setting
Delta_i=0 forces n'=1. In the divisible cases the corresponding full index
sets are attained by the cyclic fiber action. When a segment is shared, the
actual boundary intersection is infinite; the preceding finite numbers count
only inner-vertex contact points. This distinction matters, for example, when
m=n and the two polygons coincide.

Consequently, when there is no common segment, any placement with more than
four boundary contacts is concentric, and the preceding centered description
lists all possibilities. For d>=2 the exact maximum number of finite contacts
with no shared segment is d if either m divides n or n divides m, and 2d
otherwise. In the divisible cases the elementary ceilings m and n, respectively,
give the upper bounds; a generic saturated centered orientation attains d.
In the nondivisible case a centered midpoint orientation attains 2d.

Do not extend this last exact formula to d=1 without treating the triangle
cases: the universal upper bound also includes the elementary ceiling min(m,n).

The nonconcentric assumption in the four-incidence symmetry assertion is
essential. For example take n=12, m=8, c=0, theta=pi/72 and r=sec(pi/72).
Then l=24 and the unique active direction is k=0, so there are exactly four
incidences and four distinct contacts, with no shared segment. A common axis
for centered regular m- and n-gons exists exactly when theta belongs to
(pi/l)Z, by Bezout's identity applied to their axis angles. Since pi/72 is not
an integer multiple of pi/24, these two polygons have no common axis.

## A uniform sharpness construction

Fix d>=2, set n=2d and m=3d, and use the normalized Q above. Set c=0 and

    theta=pi/(6d),    r=sec(pi/(6d)).

Here l=6d. The second-circle residues are 3i-2j modulo 6d. The only active
residues are 0 and 1, represented respectively by

    (i,j)=(2t,3t) and (2t+1,3t+1),   0<=t<d.

There are exactly 2d contacts. Every outer side contains exactly one active
inner vertex, and every active inner vertex lies on exactly one outer side.
Thus none is a shared corner and no edge segment is shared. All inequalities
follow from cos(2pi k/(6d)-pi/(6d))<=cos(pi/(6d)).

## Prior-work boundary

Dilworth–Mane, *Inscribing a regular m-gon in a regular n-gon*, J. Geom. 97
(2010), 59–67, DOI 10.1007/s00022-010-0043-1, already prove the complete
inscription classification and concentricity when m>4. Their theorem is
equivalent to inscription iff m=3, m=4, or m divides 2n. It must not be counted
as a new original solution. Primary PDF:
https://people.math.sc.edu/dilworth/preprints_files/dilworthmanejogpublished.pdf

Dilworth–Mane, *On a problem of Croft on optimally nested regular polygons*,
DOI 10.1007/s00022-011-0065-3, already prove the noncoprime global optimum,
common-axis property and the optimal centered contact counts (Theorem 4.5,
Corollaries 4.6–4.8). Those facts are not new here. Primary PDF:
https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf

The potentially additional contribution is the arbitrary-placement incidence
bound, rigidity above four contacts, and nonconcentric equality classification.
Its novelty should remain scoped rather than asserted universally. The complete
inscription and centered optimum consequences are rederivations of prior work.

## Formal supporting bridge

[ContactTransfer34.lean](../sims/ContactTransfer34.lean) formalizes the actual finite all-placement transfer over arbitrary ordered fields: finite affine evaluation commutes with coordinate mixtures; equality in a positive weighted mean of bounded values forces equality at every constituent; a nonzero selected coordinate pair has a noncollapsed constituent; and actual contact-label counts transfer without double-counting multiple active sides at one vertex. The final theorem assumes a bound only on noncollapsed constituents and derives it for the mixture.

This is supporting formal verification. The existence of a positive vertex decomposition, the geometric identification of the inequalities, circle/fiber cardinalities, and Smilansky's published theorem remain mathematical inputs outside this module. It does not claim end-to-end formalization of this manuscript or the original polygon question. See [the reproduction record](formal-transfer-agent34.md) for exact source, compiler output and axiom scope.

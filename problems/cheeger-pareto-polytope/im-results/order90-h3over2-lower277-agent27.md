# A 277-edge lower bound at order 90 and Cheeger constant 3/2

Agent 27, 14 December 2026. Author-level analytic companion result.
Independent nonauthor mathematical review remains pending. This is part of
the existing Cheeger–Pareto question, not a new original-problem count.

## Statement

Let G be a finite simple graph on 90 vertices with cardinality Cheeger
constant 3/2, admitting a feasible Pareto-maximal nonnegative vector of
total mass 54. Then

    |E(G)| >= 277.

The proof uses the inherited universal equality quotient, whose original
Agent 27 proof is `im-results/universal-equality-quotient-agent27.md`, exact
current audited blob `1ee7427d12fbc888f1420413f59f0a0d149de422`. No finite graph search is a
premise. The explicit two-root 273-edge graph described below fails; this
document does not assert attainment. Sections 1–6 establish the intermediate
273 bound; sections 7–10 prove the stronger bound 277.

## 1. Quotient and local cut inequalities

There are four P cells of order 12, six Q cells of order 6, and H of order
6. Each of the eighteen permitted incidences has nine edges. Thus there
are 162 intercell edges. Each star

    S_i = P_i ∪ H ∪ ⋃_{j≠i} Q_ij

has order 36 and boundary 54. Each Q-component C has exactly (3/2)|C|
edges to each of its three neighboring cells. This follows by the same
three tight-cut additions and summation argument as at order 60. Hence
every Q-component has even order, e(Q)>=3, and equality means three
disjoint edges, each with three edges into each neighboring cell.

The inherited H inequality gives boundary at least five for every
three-vertex subset of H. There are 20 such subsets, and every H edge is
counted in 12 of their boundaries. Therefore 12e(H)>=100, so e(H)>=9.

Fix P=P_i. For v∈P let d(v) be its internal degree, r_j(v) its degree into
Q_ij, and r(v)=Σ_j r_j(v). The whole-cell set

    U=P_i∪P_j∪P_k∪Q_ij∪Q_jk

has order 48, boundary 63, and contains exactly one of P's neighboring Q
cells. Removing one, two or three vertices C⊂P leaves smaller-side orders
43, 44 or 45, requiring integer boundaries 65, 66 or 68. Consequently

    c_P(C)+2r_j(C)−r(C) >= 2,3,5 respectively.       (1)

Define the nonnegative integers

    g_j(v)=d(v)+2r_j(v)−r(v)−2.

They satisfy

    Σ_v g_j(v)=2e(P)−33,                           (2)
    g_j(u)+g_j(v)>=1 for every edge uv,            (3)
    g_j(C)>=2e_P(C)−1 for every three-set C.        (4)

In particular there are no edges between vertices of g-value zero, and
every vertex with g-value one or two has at most one zero-valued neighbor:
otherwise its two zero neighbors form a three-set with two edges and
g-sum at most two, contradicting (4). A triangle has g-sum at least five.

We also use

    g_j(v)−g_k(v)=2(r_j(v)−r_k(v)),                 (5)
    r_j(v)=d(v)−2−(Σ_l g_l(v)−g_j(v))/2.           (6)

If the three g functions coincide with g, then the three port degrees
coincide with r_0(v)=d(v)−2−g(v). For any C⊂P with |C|<=9, adding C to an
outside star gives the additional necessary inequality

    c_P(C)+r_0(C) >= (3/2)|C|.                    (7)

## 2. Every P cell has at least 20 edges

For a fixed g_j, write a for the number of vertices of value at least
three, b for the number of value one or two, and z=12−a−b. Equations
(3)–(4) give

    e(P)<=az+b+binom(a+b,2),   3a+b<=Σ_vg_j(v).    (8)

Indeed zero vertices are independent, every one of the b vertices has at
most one zero neighbor, and the a high vertices have at most az edges to
zeros. All edges among the a+b positive vertices are counted by the last
term.

For e(P)<=16, (2) is negative. At e(P)=17,18,19 its g-budget is 1,3,5,
respectively. Maximizing the elementary bound (8) under these budgets
gives at most 1,11,15 edges, respectively. For budget five there can be
at most one high vertex; the a=0 case has b<=5 and at most 15 edges,
while a=1 has b<=2 and at most 14. The smaller budgets follow in the
same way. All three possibilities contradict their proposed edge count.
Thus e(P)>=20.

## 3. Classification of a 20-edge P cell

Now every g_j has sum seven. We first show that for each fixed j its
positive values must be either (4,3) or (3,3,1).

If a=0, all positive values are one or two. When b<=5, (8) gives at most
15 edges. For b=6 the values are (2,1,1,1,1,1), and for b=7 they are all
one. In both cases the induced positive graph is triangle-free, since
every triple has g-sum at most four. The elementary triangle-free edge
bound floor(b²/4), together with at most b edges to zeros, gives at most
15 or 19 edges. These are too few.

If a=1 and b<=3, (8) gives at most 11+binom(b+1,2)<=17 edges. The only
remaining possibility is values (3,1,1,1,1). There are seven zeros. Let
t be the number of value-one vertices having a zero neighbor. Such a
vertex cannot be adjacent to another value-one vertex: that edge and its
zero edge form a two-edge triple of g-sum two. The remaining 4−t
value-one vertices induce a triangle-free graph. Counting high-to-zero,
low-to-zero, high-to-low and low-to-low edges gives

    e(P)<=7+t+4+floor((4−t)²/4)<=15.

Finally, a>=2 and sum seven permit exactly the patterns (4,3) and
(3,3,1). This proves the assertion. The elementary triangle-free bound
used above follows, for example, by summing d(u)+d(v)<=b over edges and
applying Σd(v)² >= (Σd(v))²/b.

By (5), the set of vertices with odd g-value is independent of j. Thus
the two patterns cannot mix between the three functions.

### Case A: all patterns are (4,3)

The vertex a with value three is fixed by parity. Write b_j for the vertex
with value four. Each {a,b_j} is a vertex cover by (3). If two b_j differ,
every edge avoiding a must be the one edge between those two vertices.
There are then at most 11+1=12 edges, impossible. Hence all b_j coincide
and all three g functions coincide.

Each of the other ten vertices has d>=2 by (6), and degree at most two
because {a,b} is a cover. All ten join both a and b. These 20 edges
exhaust P, so P=K_(2,10), with nonadjacent roots. Their port degrees are
five and four into each incident Q.

### Case B: all patterns are (3,3,1)

Their three-vertex positive support A is fixed by parity. The nine outside
vertices are independent and have all g values zero, so (6) gives degree
at least two. Each has degree two or three. If t of them have degree
three and k edges lie inside A, counting the 20 edges gives

    t+k=2.                                      (9)

Suppose a vertex v∈A is the value-one vertex for at least one j, and let
ell be the number of functions in which it has value one. It has at most
one outside neighbor, by (4), and at most two neighbors in A, so d(v)<=3.
At an index where g_j(v)=1, (6) gives r_j(v)=d(v)−6+ell. Nonnegativity
forces ell=3 and d(v)=3. Thus the same vertex c has value one in every
function. It joins the other two vertices of A and exactly one outside
vertex w. Equation (9) now forces k=2,t=0.

All nine outside vertices have degree two. Eight join both high roots;
w joins c and one high root. The high roots consequently have degrees
ten and nine and port degrees five and four, respectively. All other
vertices have zero external degree.

This second topology is impossible in an equality graph. Take the
degree-nine, port-four high root together with its eight ordinary outside
neighbors, omitting c. This is a nine-set C with c_P(C)=9 and r_0(C)=4,
contradicting (7), since 13<27/2.

We conclude that every 20-edge P cell is K_(2,10) with port totals five
and four at its two roots and zero at its outer vertices.

## 4. Every 20-edge P needs two Q cells with at least four edges

Suppose a 20-edge P_i has two incident Q cells Q_ij,Q_ik with exactly
three internal edges. They are matchings of three edges. Start with

    B=P_j∪P_k∪Q_jk,

which has order 30 and boundary 45. Let C contain the port-four root of
P_i and all its ten outer vertices. Then |C|=11, c_P(C)=10, and its total
external degree is twelve. In each of Q_ij,Q_ik, its four incident edges
are distributed over three matching components; choose a component with
at least two such edges. Add these two components as well as C to B.

The new set has order 30+11+2+2=45. Adding C alone changes the boundary
by 10+12. Each selected component alone changes it by three, because its
three incidences to the selected neighboring P cell cancel its three
incidences to H, leaving its three incidences to P_i. Interactions with C
subtract at least eight. Thus

    |∂(B∪C∪T_j∪T_k)|<=45+10+12+3+3−8=65,

contradicting the required boundary 68. Therefore every 20-edge P cell
needs at least two incident Q cells with at least four edges.

Let d be the number of 20-edge P cells and b the number of such larger
Q cells. Counting incidences gives 2d<=2b. Consequently

    Σe(P)>=20d+21(4−d)=84−d,
    Σe(Q)>=18+b,
    e(H)>=9,
    e(G)>=162+(84−d)+(18+b)+9=273+b−d>=273.

## 5. Reduction of a hypothetical 273-edge equality case

Every Q cell with at most four edges has a two-vertex component: all
component orders are even, while a connected six-vertex graph needs at
least five edges. Such a component has three edges into each neighbor.
If the neighboring P cell has 20 edges, all its external edges meet its
two roots, so the component has at least one edge to each root.

Suppose a 20-edge P has one neighboring three-edge Q and another Q with
at most four edges. Its port-four root meets some component of the
matching Q in at least two edges and a two-vertex component of the other
Q in at least one. The construction in section 4 now gives a 45-vertex
set with boundary at most

    45+10+12+3+3−2(2+1)=67,

again a contradiction. Thus a 20-edge P with a matching Q neighbor must
have at least five edges in each of its other two Q neighbors.

At equality in the 273 bound, all inequalities in section 4 are equalities:
H has nine edges; every P has 20 or 21 edges; every Q has three or four
edges; and b=d. Every 20-edge P has at least two four-edge Q neighbors.
Counting gives exactly 2d=2b heavy incidences, so every such P has exactly
two heavy neighbors, and every heavy Q is incident only with 20-edge
P cells. Each 20-edge P therefore also has one matching Q neighbor.
Choosing that Q and one four-edge Q contradicts the preceding paragraph.
Consequently d=b=0. Any hypothetical 273-edge graph must have

    e(P_i)=21 for all i,  e(Q_ij)=3 for all i<j,  e(H)=9.    (10)

This reduction is unconditional. It does not assume that the three
functions g_j on a 21-edge P cell coincide.

## 6. A rejected 273-edge construction

The tempting common-two-root graph takes each P as K_(2,10) plus its
root edge, H as K_(2,4) plus its root edge, and each Q as three disjoint
edges. The low endpoint of each Q edge joins the plus root in each
neighboring cell; the high endpoint joins both roots. Its edge count is
273 and its root port degrees are six and three.

It fails a literal expansion cut. Start with B=P_2∪P_3∪Q_23, of order 30
and boundary 45. Add the minus root and all ten outer vertices of P_0,
and one whole matching component from each of Q_02,Q_03. The final set
has 45 vertices. The P part changes the boundary by 11+9, and each
matching component changes it by 3−2=1. The final boundary is 67, below
67.5. This rejection is exact and does not rely on an optimizer's status.

## 7. Additional local tools for a 21-edge P with two matching neighbors

In this and the following sections, assume e(P)=21 and two incident
Q cells are matchings of three edges. Fix this pair of matching Q cells.
We will derive a contradiction.
Each g_j has sum nine, obeys (3)–(6), and has the same parity at each vertex.
Write O for the common set of odd-valued vertices.

Formula (6) gives d(v)>=2 at every vertex, and d(v)>=3 at every vertex
in O. A vertex of positive even g-value in any one function has degree
at least three. A vertex taking even value at least four somewhere has
degree at least four. These assertions also follow by adding the three
g equations: Σ_j g_j(v)=3d(v)−6−r(v).

Two further cut tools will be used repeatedly.

**Equal-port singleton tool.** Suppose a vertex has equal port degree r
into each of the three Q cells. Start with the outside star whose P index
corresponds to the third Q cell. Add this vertex and one matching
component from each of the two fixed matching Q cells, choosing a
component with at least ceil(r/3) of its incident edges. The resulting
41-vertex set has boundary at most

    54+d(v)+r+6−4ceil(r/3).

It must have boundary at least 62. In particular a degree-three vertex
with ports (1,1,1), and a degree-four vertex with ports (1,1,1), are
impossible. Thus if all g values at a vertex are zero, its degree cannot
be three; if all are one, its degree cannot be four.

**Four-component tool.** Let C consist of one vertex a and some of its
degree-two neighbors that have no external edges, with no edges among
these neighbors. If their number is w, then |C|=w+1 and c_P(C)=d(a).
Start with B=P_j∪P_k∪Q_jk, of order 30 and boundary 45. Add C and four
of the six matching components in Q_ij∪Q_ik. Among those six components,
four capture at least two thirds of the edges from a into those two Q
cells. This is a direct averaging statement over all four-subsets.
Whenever w+1+8<=15, the resulting set is admissible.

We first restrict each individual g_j, without assuming that the three
functions coincide. Call a value at least three high and a value one or
two low. Every individual g_j must have at least two high vertices.

To see this, suppose first that there are no high vertices. If q values
are two, then 9−2q values are one and 3+q values are zero. For q>=2,
the zeros need at least 2(3+q) edges, but the 9−q low vertices can each
have at most one zero neighbor, an insufficient total. For q=0 a zero
vertex cannot have two neighbors, since two value-one neighbors violate
(4). For q=1 each zero vertex must meet the sole value-two vertex, which
can have at most one zero neighbor. All cases are impossible.

If there is just one high vertex and b low vertices, the 11−b zeros each
need at least one low neighbor. Since every low vertex can meet at most
one zero, b>=6. The budget nine forces the values (3,1,1,1,1,1,1).
A value-one vertex meeting a zero cannot meet any other value-one vertex,
by (4). It therefore has degree at most two, contradicting its odd parity
and d>=3. This proves the restriction.

The possible positive-value patterns are consequently

    (6,3), (5,4), (5,3,1), (4,4,1), (4,3,2),
    (4,3,1,1), (3,3,2,1), (3,3,1,1,1), (3,3,3).    (11)

In particular |O| is one, three or five.

## 8. The case where the three g functions coincide

Suppose all three equal a function g. Then every vertex has equal ports
r=d−2−g. We show that this case is impossible. By section 7, there are
at least two high vertices, and the budget nine permits at most three.

If there are two, the low-value budget is at most three. A value-one
vertex with no zero neighbor has degree at most four; degree four would
give ports one and is forbidden by the singleton tool. If it has a zero
neighbor, it cannot meet another value-one vertex. It can meet the two
high vertices and at most one value-two vertex, so again has degree at
most four. It therefore has degree three and ports zero. A value-two
vertex has degree at most four (at most three positive neighbors and one
zero neighbor), so it has degree four and ports zero.

A zero vertex can meet at most one value-one vertex and at most one
value-two vertex, besides the two high vertices. Thus its degree is at
most four. Degree three is forbidden by the singleton tool. If degree
four occurs, the pattern is (3,3,2,1), and this zero vertex meets all
four positive vertices. The value-two vertex, of degree four, then joins
all three other positive vertices. The value-one vertex, of degree three,
also joins at least one high vertex. There are at least four edges among
the positives and at least 18 edges from the eight zeros, giving at least
22 edges, a contradiction. Hence every zero vertex has degree two and
ports zero.

All external edges therefore meet only the two high vertices. Their equal
port totals add to nine, and each is at most six, so the smaller port is
r=3 or r=4. Let C contain that root and the other ten vertices, omitting
the opposite high root. It has order 11, boundary inside P at most 11,
and total external degree 3r. Starting with B as in section 7, add C
and one matching component from each of Q_ij,Q_ik capturing at least
ceil(r/3) edges each. The 45-vertex boundary is at most

    45+11+3r+6−4ceil(r/3),

which is 67 for r=3 and 66 for r=4. Both are impossible.

If there are three high vertices, all have value three and the other nine
vertices have value zero. Each zero has degree two or three; the latter
is forbidden. Thus there are 18 cross edges and the high vertices form
a triangle. Their ports sum to nine, so choose a root of port r<=3. It
has r+3 outside neighbors. With C consisting of this root and those
neighbors, |C|=r+4 and c_P(C)=r+5. The four-component tool produces a
set of order 42+r<=45 with boundary at most

    45+(r+5)+3r+12−2(4r/3)=62+4r/3.

This is strictly below (3/2)(42+r)=63+3r/2. The common-g case is excluded.

## 9. Removing the common-g hypothesis

### A two-root observation

We will need a short extension of the two-root cut above. Suppose all
external edges meet two vertices a,b, their internal degrees are at most
11, and for each j the sum of g_j over the other ten vertices is at most
one. Choose the root with larger total external degree and omit it from
C, so |C|=11. Write (r_1,r_2,r_3) for the remaining root's port degrees
and R for their sum. Each r_j is between three and six and R<=13.

Every root is high in every column: the other ten vertices have total g
at most one, while each column has at least two high vertices. Since the
total g-budget is nine, each root's g-value is between three and six.
Equation (5) therefore implies that its three port degrees differ by at
most one.

Use the fixed pair of matching Q cells and let M be the sum of the two
corresponding ceilings ceil(r_j/3). The 45-vertex construction has boundary
at most 62+R−2M. If all three ports are at least four, then M=4 and R<=13,
giving at most 67. Otherwise the port degrees are three or four. If R=9,
they are (3,3,3), giving 67. If R=11, they are (3,4,4), and any pair has
M>=3, again giving at most 67. The only other possibility is R=10 with
ports (3,3,4). The omitted root then has ports (6,6,5), total 17, and its
g-value in the port-five column is d−9<=2. This contradicts that it is
high in every column. Thus this observation excludes the stated two-root
configurations using any fixed pair of matching Q cells.

### Parity set of size five

Every g_j has pattern (3,3,1,1,1) on O. The seven outside vertices are
independent and have degree at least two, so at least 14 edges join O to
its outside. Any vertex of O that is low in some function has at most one
outside neighbor. If fewer than two vertices were high in every function,
there would be at most 7+4=11 such edges. Thus the same two vertices
are high in every function. All g_j coincide, already excluded.

### Parity set of size one

Write O={o}. Patterns (11) are now (6,3), (5,4), (4,4,1) or (4,3,2).
If some g_j has support of size two, that support is a vertex cover.
Every other vertex has degree at least two, forcing all 20 edges of
K_(2,10); the twenty-first edge must join its roots. The ten outer
vertices have degree two, hence all g-values and all ports zero. The
two-root observation excludes this graph.

Otherwise every support is {o}∪B_j, where B_j is a pair of even vertices.
Two disjoint pairs would leave seven vertices with only o as a possible
neighbor, contradicting minimum degree two. Three pairwise-intersecting
pairs with no common vertex form a triangle of pairs; again all vertices
outside that triangle and o could only meet o. Therefore the B_j have
a common even vertex e.

If three different secondary vertices occur, every edge off {o,e} is
forbidden, forcing K_(2,10) plus its root edge and zero g on those
secondary vertices, a contradiction. If exactly two secondary vertices
f,g occur, the only possible edge off {o,e} is f-g. Each of the other
eight vertices joins both o and e and has degree two. The remaining five
edges give just three possibilities: K_(2,10) plus its root edge;
K_(2,10) plus f-g; or those two added edges with one root-to-exception
edge deleted. The first has zero g on f,g. The last has one exception of
degree two, which cannot have positive even g. In the middle case f,g
have degree three, so neither can ever have value four. Each can have
value two in at most one function: if its values were (2,2,0), (6) would
require degree at least four. Three functions cannot be assigned to f,g
with each used at most once. Thus all supports are the same {o,e,f}.

If one of the even vertices has value two in any function, it has at
most one outside neighbor and degree at most three. But it is positive
even in all three functions, and (6) gives degree at least four. Hence
both even vertices always have value four and o always has value one.
All g_j coincide, already excluded.

### Parity set of size three

Each support is either O or O together with one even vertex. In the
latter case that even value is two or four, and the values on O are
(3,3,1) or (3,1,1), respectively. In the former case they are (3,3,3)
or (5,3,1).

First suppose every support is O. The nine outside vertices have all
g-values zero, hence equal ports; their degrees are at most three, and
the singleton tool forces degree two. Thus O induces a triangle. If a
vertex of O has value one in some function, its outside degree is at
most one, so its total degree is at most three. Formula (6) forces all
its g-values to be one and its degree three, with no external edges.
The other two vertices then carry all external edges, and the total
g-value outside those two roots is one in each column. The two-root
observation excludes this case. If no value one occurs, all g-values
on O are three, also excluded.

Next suppose every support is O∪{e} for the same even vertex e. The eight
outside zeros have at least 16 edges into this four-vertex support.
Any support vertex low in some function has at most one outside
neighbor. Fewer than two always-high vertices would permit at most
8+3=11 cross edges. If e is always high, its value is always four and
one vertex of O must always have value three; all functions are then
the same (4,3,1,1). If e is not always high, two vertices of O must
always have value three; all functions are then the same (3,3,2,1).
Both cases were excluded in section 8.

It remains to consider varying even support vertices or an absent even
support. Put Z=V(P)\O. If some support is O, Z is independent. If the
three even supports are distinct, Z is also independent. If exactly two
even supports occur, the only possible edge inside Z joins those two
vertices. These assertions follow directly from the vertex-cover
property (3).

For an even vertex v∈Z write g_j(v)=2t_j(v). Formula (6) gives

    d(v)>=2+Σ_j t_j(v)−min_j t_j(v).              (12)

Ordinary vertices of Z, with all t_j zero and no edge inside Z, have
degree two: they have at most three neighbors in O, and degree three
is forbidden by the singleton tool.

Suppose first that some support is O. Then Z is independent. Any even
vertex active in another support has degree at most three. By (12), it
has value two in exactly one function, degree three, and joins all of O.
There are t=1 or t=2 such active vertices. The other 9−t outside vertices
have degree two, so there are 18+t cross edges and 3−t edges in O.

If t=2, the inactive column cannot have a value one in O, because that
vertex sees both active vertices as zero neighbors. Hence the inactive
column is (3,3,3). An odd value-one vertex in either active column sees
the other active vertex as a zero neighbor, so it has no ordinary outside
neighbors. It has at most the two active neighbors and the single edge
available inside O, giving degree at most three. Its value three in the
inactive column forces degree at least four by (6), a contradiction.

If t=1, let w be the active even vertex. If an inactive column has an odd
value-one vertex v, then w uses its one allowed outside neighbor and
d(v)<=3. Formula (6) forces v to have value one in every column, degree
three and zero ports. It is the center of the two-edge path inside O.
The other two odd vertices have degree ten, each joined to all eight
ordinary outside vertices and to w. Only those two vertices and w carry
external edges; w has one edge into its active Q and none into the
others. For either degree-ten root the three g-values are (3,3 or 5,3 or 5),
with the first entry referring to the active column. Substituting these
values into (6) gives port degrees between three and five. The two roots
have combined external degree 26, because w contributes the remaining
one of the 27 P–Q edges. Omit one whose total is at least
13 from C=P\{that vertex}. Then C has size 11, c_P(C)=10, total external
degree at most 14, and between four and six edges into each Q. In two
matching Q cells choose components capturing at least two C-edges each.
The resulting 45-vertex boundary is at most

    45+10+14+6−8=67,

a contradiction. If no inactive column has a value one, both inactive
columns are (3,3,3). The value-one vertex in the active column then needs
degree at least five by (6), but it has at most one ordinary outside
neighbor, w, and two neighbors in O, giving degree at most four.

Suppose next that all three columns have active even vertices, all
distinct. They have degree three and value two in their sole active
column, by (12), and each joins all of O. An odd value-one vertex in
any column sees the other two active vertices as zero neighbors, which
violates (4).

Finally suppose there are exactly two active even vertices, e appearing
in two columns and f in the third. The seven ordinary outside vertices
have degree two. The only possible outside edge is e-f. Formula (12)
forces d(e)=4, both of its positive values to be two, the edge e-f to
exist, and e to join all of O. The degree of f is three or four. If k
edges lie inside O, counting gives d(f)+k=4.

If d(f)=4, then k=0. A value-one vertex in the column where f is active
already sees the zero-valued neighbor e, so has no ordinary outside
neighbor. It has degree at most two, impossible for an odd vertex.
If d(f)=3, then k=1 and f's active value is two. The same value-one
vertex has degree at most three, hence degree three and value one in
every column. Regardless of its further placement, the pair C={e,f}
has c_P(C)=4+3−2=5 and exactly one edge into each Q: e's port vector is
(1,1,0) on its repeated columns and f's is (0,0,1). Add C to an outside
star and choose one matching component in each outside Q capturing its
one C-edge. The resulting 42-vertex set has boundary at most

    54+5+1+3+3−2−2=62<63,

the final contradiction. This completes the unconditional exclusion of
a 21-edge P cell with two matching Q neighbors.

## 10. The stronger lower bound 277

We first strengthen the demand at a 20-edge P cell. Let a be its port-four
root and put C=P\{the other root}, so |C|=11, c_P(C)=10, and its total
external degree is twelve. If Q has four edges, its even component orders
must be four and two: three two-vertex components would have only three
edges, and a connected six-vertex graph needs at least five. Let T be its
four-vertex component. The component balance gives six edges from T into
each neighboring cell.

Start with B=P_j∪P_k∪Q_jk, with Q=Q_ij. Add C and T. This set has order
30+11+4=45. If T captures at least three edges from a, its boundary is at
most

    45+10+12+6−2·3=67,

which is impossible. Hence T captures at most two of a's four incidence
edges. Its paired two-vertex component must capture at least two, and
simplicity makes this exactly two. If P has two four-edge Q neighbors,
select their two-vertex components and use the earlier two-component cut:
the resulting boundary is at most 45+10+12+3+3−8=65. Two matching Q
neighbors were excluded in section 4, and one matching plus one four-edge
Q was excluded in section 5. Thus every 20-edge P cell has at most one
neighboring Q with at most four edges. It needs at least two Q cells with
at least five edges.

Let d be the number of 20-edge P cells and e the number of 21-edge P
cells. All other P cells have at least 22 edges. For a Q cell write its
excess as e(Q)−3, a nonnegative integer. Each 20-edge P has incident Q
excess sum at least four. By sections 7–9, each 21-edge P has at most one
matching Q neighbor, so its incident excess sum is at least two. Each Q
excess is counted at most twice among these demands. Consequently total
Q excess is at least 2d+e, and

    e(G)>=162+(88−2d−e)+18+9+(2d+e)=277.

This is an analytic lower bound; no optimum 277-edge construction is
asserted here. No MILP status or finite search result is a premise of the
proof. Finite searches used during discovery are not needed to read or verify
the argument.

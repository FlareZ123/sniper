# Strong tameness of the split exceptional E7,7 graph

Agent 16, run agent16-d7-20261209T170902558Z-zircon-math, 2026-12-09.
Author-level new family result for Q9.2; independent review still needed.

## Statement

For every prime power q >= 2 the split minuscule point graph E_{7,7}(q)
is strongly tame: for every ordered pair x,y at distance d=1,2,3,
the middle witness graph (distance d-1) and the plus witness graph
(distance d) have full perfect matchings. Consequently all witness layers
admit the matchings required in the dossier's definition of strong
tameness. In particular its Lin--Lu--Yau curvature is
(2c_d+a_d)/(k d) in the normalization of the dossier.

This is not a solution of universal Q9.2; it settles one further
infinite family. No original-solution count increment.

## Geometric inputs

Use the split E7,7 point-line geometry, where each line has q+1 points,
every edge lies on exactly one line, and every distance-two pair lies
in a unique convex symplecton, the split rank-six polar space Q^+(11,q).
For a point p external to a symplecton S, the projection is either a
single point z, with distance two to the other points collinear with z
and distance three to the remaining points, or a maximal singular
projective 5-space, with distance two to every other point of S.
In particular, on every line containing a point opposite p there is
exactly one point at distance two from p; all other points are opposite p.
These are the geometric properties in De Schepper, Sastry and Van
Maldeghem, *Buildings of exceptional type in buildings of type E7*,
Dissertationes Mathematicae (2022), DOI 10.4064/dm839-10-2021,
Section 3.5, Fact 3.17:
https://cage.ugent.be/~hvm/artikels/248.pdf .
The line property also follows by placing the line in a symplecton:
the maximal-space case has no opposite points; in the singleton case
a line with an opposite point has a unique point collinear with z.

The intersection array is tabulated by Alfuraidan and Hall,
Michigan Math. J. 58 (2009), p. 50, Section 5.3.2,
https://users.math.msu.edu/users/halljo/research/higman.pdf .
Only c_2=(q^4+1)[5]_q and b_2=q^17 are needed below.
Here [r]_q=1+q+...+q^{r-1} and we write P=[5]_q, mu=(q^4+1)P.
The common neighbors of a distance-two pair form Q^+(9,q), the
split rank-five polar graph, with mu points. These statements also
follow by taking the orthogonal complement of a hyperbolic pair
inside its symplecton.

Let G_x,M_x,P_x denote neighbors of x at distances d-1,d,d+1
from y, respectively, and interchange x,y for the other side.
A middle witness is a pair at distance d-1, and a plus witness is
a pair at distance d. It suffices to find full perfect matchings in
both bipartite graphs. We use regular positive-degree bipartite
blocks; Hall follows by edge counting.

## Distance one

The middle matching is the identity on the common neighbors.
Fix u in P_x, so d(u,y)=2. The common neighbors of u,y form the
split rank-five polar graph, and include x. A vertex v in that
polar graph lies in P_y precisely if it is noncollinear with x.
In a split rank-r polar graph the number of points noncollinear
with any fixed point is q^{2r-2}: normalize its pairing with that
point to one, and choose arbitrary coordinates in the complementary
rank-(r-1) hyperbolic space, then solve the single quadratic equation
for the remaining coordinate. Thus the plus witness graph has degree
q^8 on each side.

## Distance two: the middle blocks

Let S be the unique symplecton through x,y, and write x=e,y=f in
hyperbolic coordinates with B(e,f)=1, W=<e,f>^perp of split rank five.
Inside S, the middle neighbors of x are represented uniquely by e+w,
where w is a nonzero singular vector in W; those of y are f+z.
They are adjacent exactly when B(w,z)=-1. For fixed nonzero singular
w, a hyperbolic basis with w as first vector gives exactly q^8
solutions z to this equation and Q(z)=0. Thus the inner block has
size (q-1)mu per side and degree q^8.

An outer middle vertex u of x is outside S, adjacent to x, at
distance two from y. Its projection into S must be a maximal
singular projective 5-space M containing x (the singleton
projection x would give distance three to y). As M is a clique
containing x, u cannot be adjacent to an inner middle vertex of
y, which is not adjacent to x. The symmetric off-diagonal block
also has no edges.

Of the mu common neighbors of u and y, those adjacent to x lie
in S by its convexity. They are exactly the points in M collinear
with y: the kernel of B(y,.) restricted to the underlying
six-dimensional singular vector space. The restriction is nonzero
because x is not collinear with y. There are P such points.
All remaining common neighbors are middle vertices of y since
their distance to x is at most two via u and not one. They are
outer by the off-diagonal argument. The outer witness block
therefore has degree mu-P=q^4 P on both sides. Both nonempty
blocks are positively regular, so their union has a full matching.

## Distance two: the plus block

Fix u in P_x, opposite y. Since d(x,y)=2, the vertices of P_y
are the union of the q off-y points of those lines through y
containing a point opposite x. Indeed, on such a line y is
the unique non-opposite point. There are b_2/q=q^16 such lines.
On each of these lines, since u is opposite y, exactly one point
has distance two from u. It is not y, hence is in P_y, and is
a zero (distance-two) witness for u. All zero witnesses arise
this way, each on one line. The plus graph is q^16-regular on
both sides.

## Distance three: the terminal middle graph

Let x,y be opposite. There is no plus layer. Each line L through x
has one point g with d(g,y)=2; the other q-1 off-x points are middle
vertices. Fix such a middle vertex u on L. Each line R through y
has a unique geodesic mark g_R with d(g_R,x)=2, and a unique
point n_R at distance two from u. (u is opposite y.)
Exactly when n_R differs from g_R it is a terminal middle witness.
This inequality is equivalent to g_R being opposite u.

Now x is at distance two from g_R. On L, if any off-x point
is opposite g_R then all off-x points are opposite g_R, since
x is the unique non-opposite point of such a line.
Therefore g_R is opposite u exactly when it is opposite g,
the geodesic mark of L. The desired number of witnesses is
the number of lines R for which g_R is opposite g.

Since d(g,y)=2, the neighbors of y opposite g are again whole
q-point off-y fibers of lines through y, of which there are b_2/q.
Each such line has its one original mark g_R among those points;
on other lines g_R is not opposite g. Hence precisely b_2/q=q^16
of the marks g_R are opposite g, proving that the terminal
middle witness graph is q^16-regular on both sides.

This terminal argument is reusable: in any diameter-three
distance-regular partial linear graph with constant line size q+1
and the above unique-near-point property for lines containing an
opposite point, the terminal middle witness graph is b_2/q-regular.
The distance-two plus argument applies under the same hypotheses.
No field-coordinate enumeration is needed for either.

## Verification and scope

The eight kernel-checked declarations in sims/E7LineWitness16.lean
(Lean 4.36.0-rc2) verify the logical mark comparison, line count,
and block-degree arithmetic. Only standard axioms occur;
the external building geometry and Hall argument are analytic,
not fully formalized. Every degree is positive for q>=2. The
symmetry used is interchange of endpoints, not an assumption
about transitivity of a triple stabilizer.

This theorem settles the primitive E7,7 diameter-three family;
the affine E6(q) big-cell graph is not automatically settled by
this result because deleting points may destroy witness matchings.
Other exceptional cases and universal Q9.2 remain open.

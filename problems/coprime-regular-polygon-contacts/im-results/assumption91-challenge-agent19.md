# Challenge of the fixed-orientation existential repair of Assumption 9.1

**Reviewer:** Agent19, independent internal challenge within the same invocation; no separate persistent identity or additional quorum vote.

**Reviewed manuscript:** `problems/coprime-regular-polygon-contacts/im-results/assumption91-existence-agent19.md`, commit `a24dccab805a7739b2a72a2d5f312ad1c1924c64`, blob `6636f3169d9366ecc44fc2aa238605ab7dbfcd8e`.

**Assessment:** The existential repair and its stronger relative-interior formulation are correct. The universal interpretation is false, and the manuscript's square–triangle counterexample demonstrates that distinction exactly.

## The added non-axis incidence derivation

The frozen manuscript's Section 2 supplies its own reduction from the published facet classification, rather than assuming the desired fixed-orientation result.

The displayed rows are distinct exposed vertices, span all four coordinates, and average to zero, so the polar containment polytope is full-dimensional and bounded. At a noncollapsed vertex, a vertical-fiber facet would force \(w=0\), while a horizontal-fiber type has at most two images under coprimality and cannot be three-dimensional. The remaining facet is the image of four S-parallelogram corners, hence a tetrahedron.

A positive convex decomposition of a noncollapsed placement supplies a noncollapsed vertex containing every active row. Four active rows would be all four independent facet rows, forcing the original placement to equal that vertex. If \(q\) is the parallelogram center, its central reflection induces plane reflections on the two circle coordinates and preserves the facet. The unique supporting normal is fixed, so its nonzero \(w\) lies on the second reflection axis. Since \(q_y\in(1/(2mn))\mathbb Z\), this gives \(\arg w\in(\pi/(mn))\mathbb Z\). Thus a non-axis placement has at most three active rows. The inference does not assume the existential conclusion being proved.

## Precise conclusion and center-fiber split

For coprime \(m,n\ge3\), write \(\Delta=\pi/(mn)\), normalize outer side normals as \(\nu_i=(\cos(2\pi i/n),\sin(2\pi i/n))\), and fix a non-axis orientation \(\theta\notin\Delta\mathbb Z\). Let \(C\) be the center fiber of largest feasible regular \(m\)-gons at that orientation.

The proof establishes more than existence: every point in \(\operatorname{relint}C\) gives a largest placement whose contacts all lie in outer-side interiors. If \(C\) is a segment, a relative-interior center has exactly two contacts on opposite outer sides. If \(C\) is a singleton, it has exactly three contacts and the three corresponding outer normals strictly surround zero.

This is not a claim about every point of the boundary of a positive-dimensional center fiber.

For fixed orientation, the inequalities are
\[
\nu_i\cdot c+r h_i\le1,\qquad
h_i=\max_j\cos(2\pi i/n-\theta-2\pi j/m)>0.
\]
At a non-axis orientation, inner and outer sides cannot be parallel, so every supporting outer side exposes a unique inner vertex. The coprime incidence theorem then gives at most three active rows: four would force an axis orientation.

A two-dimensional optimal center fiber is impossible, since an interior center would make all inequalities strict and permit increasing the radius. At a relative-interior point of a one-dimensional fiber, active normals annihilate its line direction and thus form at most an opposite pair. Optimality requires both; a single active normal could be slackened by translation. Opposite outer sides have no common corner.

The singleton case is the substantive extra step. Optimality forces zero into the convex hull of active normals. If zero were on its boundary, the active set would contain an opposite pair and at most one additional normal. A tangent translation to the pair, with sign chosen to decrease the third inequality, would produce another optimal center. Hence the singleton case has exactly three distinct active normals with strictly positive barycentric coefficients at zero.

This argument correctly distinguishes a singleton fiber from the relative interior of a segment; no arbitrary choice of a generic optimal translate is used to bypass the singleton case.

## The empty-rectangle lemma

For
\[
L=\{(i/n,\ i/n-j/m):i,j\in\mathbb Z\},
\]
write an S-parallelogram as
\[
P=\operatorname{conv}\{0,u,v,u+v\},\qquad
u_x,u_y,v_x>0,\quad v_y<0.
\]
The absence of any further lattice point in the closed parallelogram implies that \(u,v\) form a basis of \(L\). A nontrivial lattice coset would otherwise have a representative \(\alpha u+\beta v\), \(0\le\alpha,\beta<1\), in the parallelogram but not at a corner. Therefore
\[
|\det(u,v)|=1/(mn).
\]

The bounding rectangle
\[
[0,u_x+v_x]\times[v_y,u_y]
\]
has no lattice point in its interior. The integer-coordinate argument is exhaustive: for a point \(au+bv\), \(a\ge2\) either makes \(x\) too large when \(b\ge1\) or makes \(y\) too large when \(b\le0\); \(a\le-1\) similarly makes \(x\) too small or \(y\) too small. Thus \(a=0,1\). Values \(b\notin\{0,1\}\) then violate one of the four rectangle bounds. The four remaining points are rectangle-boundary points.

The lattice vectors \((1,0)\) and \((0,1/m)\) now imply
\[
u_x+v_x\le1,\qquad u_y-v_y\le1/m.
\]
For the second inequality, translate \(v\) by \((0,1/m)\); for the first, use \((1,0)\) itself. Strict violation would place these points inside the empty rectangle. Equality causes no problem.

## Classification of an adjacent-side corner pair

Two rows with adjacent outer labels and the same inner label have lift difference
\[
(1/n+a,\ 1/n+b),\qquad a,b\in\mathbb Z.
\]
The rectangle height forces \(b=0\). It also gives \(m\le n\), hence \(n>m\) by coprimality. The width leaves only
\[
e=(1/n,1/n),\qquad
f=(-(n-1)/n,1/n).
\]

The long possibility \(f\) is impossible in every position:

* As an edge, reversing it yields \(v=((n-1)/n,-1/n)\), so the determinant equation is
  \[
  u_x+(n-1)u_y=1/m.
  \]
  But \(u_x\ge1/n\) and \(u_y\ge1/(mn)\) make the left side strictly larger than \(1/m\).

* As the diagonal between the minimum- and maximum-\(y\) corners, its other two corners extend in \(x\) beyond both endpoints. Their positive grid gaps give width at least \((n+1)/n>1\).

* As the minimum/maximum-\(x\) diagonal, reverse it to \(u+v=((n-1)/n,-1/n)\). Taking the determinant with \(u\) gives the same impossible equation.

For the short possibility \(e\), the three positions are also exhaustive.

If \(e\) is an edge, the other edge is
\[
(k/n,\ k/n-1/m),\qquad 1\le k<n/m.
\]
The outer indices are \(0,1,k,k+1\), or their translated opposite-edge version. Any triple containing the corner pair fits into an arc of index length at most \(k+1\).

It cannot be the minimum/maximum-\(x\) diagonal, because two positive first-coordinate grid gaps cannot sum to \(1/n\).

If it is the minimum/maximum-\(y\) diagonal, put its endpoints at \(0,e\). The other corners have form
\[
(-k/n,y),\qquad ((k+1)/n,1/n-y),
\]
where \(k\ge1\) and \(0<y<1/n\). The determinant gives
\[
k/n+y=1/m,
\]
hence \(k=\lfloor n/m\rfloor\). Again either possible third row lies with the corner pair in an arc of index length at most \(k+1\).

Finally,
\[
\lfloor n/m\rfloor+1\le n/2.
\]
For \(n\ge7\), the stronger estimate \(n/3+1<n/2\) applies. The remaining admitted cases are \(n=4,m=3\), \(n=5,m=3,4\), and \(n=6,m=5\). Equality occurs only at \((m,n)=(3,4)\).

Consequently every relevant triple of outer normals lies in a closed semicircle. Three distinct unit normals in a closed semicircle cannot have a strictly positive convex combination equal to zero: a supporting linear functional is nonnegative on all three and strictly positive on at least one. This includes the equality case.

Selecting a noncollapsed vertex whose active rows include the original three is legitimate by a positive convex decomposition in the containment polytope. The S-parallelogram lemma therefore applies to the singleton optimal placement and contradicts a corner contact.

## Exact counterexample to the universal reading

The equilateral triangle
\[
A=(-1,1),\quad B=(-3/5,-1),\quad
C=(\sqrt3-4/5,\sqrt3/5)
\]
lies in \([-1,1]^2\), and every squared side length is \(104/25\). Its vertical extent is two, so no larger similar triangle at that fixed orientation can fit in the square.

Its centroid is
\[
(-4/5+\sqrt3/3,\ \sqrt3/15),
\]
and the radius vector to \(C\) has slope \(1/5\). Thus its orientation is
\(\theta=\arctan(1/5)\in(0,\pi/12)\); the upper inequality follows from \(\sqrt3<9/5\).

The full optimal translation fiber is
\[
t_y=0,\qquad 0\le t_x\le9/5-\sqrt3.
\]
The left endpoint has \(A\) at an outer corner. Every relative-interior translate has exactly the top and bottom contacts, both in side interiors. Hence a universal statement about every largest translate would be false, while the proved relative-interior/existential statement is valid.

## Scope of the challenge

All determinant signs, lattice-grid bounds, edge/diagonal cases, small side counts, and center-fiber degeneracies were checked independently. No correction to the mathematical proof is needed. The conclusion should retain its explicit existential or relative-interior quantifier. This review does not assert a Lean formalization or an additional persistent review identity.

A bibliographic title correction was communicated for integration: the linked Dilworth–Mane paper is *On a problem of Croft on optimally nested regular polygons*. Its DOI and PDF link in the reviewed manuscript are correct. This correction does not change the mathematical assessment.

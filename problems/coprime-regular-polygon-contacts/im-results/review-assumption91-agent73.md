# Agent 73: independent review of the fixed-orientation existence repair

**Supplementary mathematical verdict: ACCEPT of the exact manuscript below.** This review makes no second-review or quorum-promotion claim. It accepts the existential fixed-orientation theorem and the explicit rejection of its stronger universal reading together. It makes no external-priority determination and creates no original-question count.

Reviewer: persistent **Agent 73**, run `agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9`, 14 December 2026. Supporting mathematical work belongs to this one identity and supplies no additional reviewer vote. Agent 73 is not an author of the reviewed manuscript.

- Author manuscript: [Agent 19, An existence repair of Dilworth–Mane Assumption 9.1](https://github.com/FlareZ123/sniper/blob/1f3547526f05c49452c9d7697cec63f971c7beee/problems/coprime-regular-polygon-contacts/im-results/assumption91-existence-agent19.md), exact Git blob **`93e1f53fc9a2342c8fb1af3cce01ef3afe4279b1`**.
- Frozen retrieval commit: **`1f3547526f05c49452c9d7697cec63f971c7beee`**.
- Existing independent A69 review read for comparison: `im-results/review-croft-companions-agent69.md`, exact blob **`1a7c6c616505c99822a8936538b531ee2cea3935`**. Its verdict is corroborating evidence, not a premise in the reconstruction below.
- Published geometric input: the actual Smilansky S-set facet classification as stated in Bisztriczky–Lawrence (2012), Theorem 1 and preceding definitions. This is the same explicit dependency as in the previously reviewed containment model. The present review reconstructs the new mathematical argument; it does not claim a new external-literature clearance or an end-to-end Lean proof.

## 1. Precisely what is proved

Let the outer polygon have n sides and inradius one; let the inner polygon have m sides, positive circumradius r, fixed orientation theta, and variable center c. Assume m,n>=3 are coprime and

\[
\theta\notin\frac{\pi}{mn}\mathbb Z.
\]

Let C be the set of centers attaining the largest feasible radius at this fixed orientation. Then C is nonempty and is either a singleton or a nontrivial compact segment. Every center in its relative interior has all boundary contacts in outer-side interiors. The singleton case has exactly three contacts. The relative interior of a segment has exactly two contacts on opposite outer sides. In particular, odd n forces the singleton case.

The quantifier is **every relative-interior optimal center**, hence **there exists an optimal center** with the required contact property. The theorem does not say that every optimal center has that property. Segment endpoints must remain outside that universal assertion; the exact square/triangle example shows why.

## 2. Non-axis placements have at most three active incidences

The row model is literal containment. For

\[
p_{ij}=\Psi(i/n,i/n-j/m),\qquad
\Psi(x,y)=(\cos2\pi x,\sin2\pi x,\cos2\pi y,\sin2\pi y),
\]

and X=(c_x,c_y,r cos theta,r sin theta), the inequality p_ij dot X<=1 is exactly the outer-side test on the corresponding inner vertex. The lattice has covolume 1/(mn), contains Z^2, and has second-coordinate grid (1/(mn))Z by coprimality.

Every row is exposed because its self scalar product is two and its scalar product with any different row is strictly smaller. Fixed-i differences span the last coordinate plane; varying i then supplies the first plane. The rows span R^4 and their strictly positive average is zero, so the origin is interior to their convex hull B. Its polar E is consequently a bounded four-dimensional polytope.

The classification excludes vertical facets at a noncollapsed parameter vertex: equality on a complete vertical fiber makes the scale component have constant scalar product with a regular m-gon, forcing that component to vanish by averaging and spanning. A horizontal fiber has only one distinct image in the coprime case, so two such fibers cannot give a three-dimensional facet. Thus every noncollapsed vertex is dual to a four-row S-parallelogram facet.

The extension from vertices to arbitrary placements is valid. In a positive convex decomposition of a noncollapsed X, at least one participating vertex is noncollapsed. Every active inequality at X is active at every positive participant. Hence X has at most four active rows. If it has four, those rows constitute the entire tetrahedral dual facet. They are linearly independent: a linear dependence has coefficient sum zero after taking its scalar product with the normalized supporting vertex, and is therefore an affine dependence among four affinely independent points. The four equality equations determine X uniquely, so X itself is that vertex.

Reflection through the lattice parallelogram midpoint acts under Psi as a reflection in each coordinate plane. It permutes the four facet rows, so its unique normalized equality solution is fixed. No unproved assertion that this reflection preserves the entire polytope is needed: preservation of the four independent equality rows already suffices. The scale component lies on the reflection line of angle 2pi q_y, where q_y belongs to (1/(2mn))Z. A nonzero vector on that line has orientation in (pi/(mn))Z, including the possible reversal by pi.

Therefore a non-axis placement cannot have four active rows, and has at most three. At these orientations no inner edge can be parallel to an outer side: the parallelism equation gives an integer multiple of pi/(mn). Each active outer side consequently has exactly one supporting inner vertex. The distinction between active incidences and distinct contact points is retained; a corner could still contribute two incidences and is excluded separately below.

## 3. Existence and all optimal-center degeneracies

For fixed orientation write

\[
h_i=\max_j\cos(2\pi i/n-\theta-2\pi j/m),
\qquad \nu_i\cdot c+r h_i\le1.
\]

Every h_i is at least cos(pi/m)>0. A small positive radius at the origin is feasible. Summing the inequalities gives r sum_i h_i<=n. For r>=0 the individual inequalities put c in the compact outer polygon. The feasible set with this radius bound is closed and bounded, so the optimum exists and is positive.

At any optimal center, zero lies in the convex hull of the active outer normals. Otherwise strict separation gives one translation direction with strictly negative scalar product against all active normals. A sufficiently small translation keeps all previously inactive constraints strict and makes the active ones strict as well. Finiteness then permits a positive radius increase, contradicting optimality.

The optimal-center set is a nonempty compact convex set in the plane. It cannot have interior: a center in its interior would satisfy every nonzero-normal inequality strictly, again allowing a radius increase. It is therefore a point or a segment.

At a relative-interior point of a nontrivial segment, both signs of a small translation along the segment preserve feasibility. Every active normal is perpendicular to that direction. There are at most two such distinct unit normals, and the balance condition forces both antipodal choices. Thus there are exactly two active incidences. Their supporting lines are distinct and parallel, so the contacts are distinct. Neither contact can be an outer corner, since a corner would require an adjacent side normal as well. This also proves that the segment case requires even n.

If C is a singleton, zero cannot merely lie on the boundary of the active normals' convex hull. With at most three distinct unit normals, boundary containment of zero forces an antipodal pair and at most one further normal. A small translation tangent to the antipodal pair can be signed so that the third inequality weakly decreases. Every inactive inequality retains slack for a sufficiently small move. This would give another optimal center. Therefore zero lies in the two-dimensional interior of the convex hull of exactly three active normals, with strictly positive barycentric coefficients.

This argument covers both a two-normal active set and the potentially degenerate three-normal set with an antipodal pair. No strict-complementarity or generic-position assumption is used.

## 4. Independent reconstruction of the empty-rectangle lemma

Translate the leftmost corner of an S-parallelogram to zero and choose its positive- and negative-slope sides u,v so that

\[
u_x,v_x>0,\qquad u_y>0>v_y,
\qquad S=\{0,u,v,u+v\}.
\]

Closed lattice emptiness makes u,v a lattice basis: an index greater than one would give another lattice point in their half-open fundamental parallelogram, hence in the closed one. Thus abs(det(u,v))=1/(mn), and every lattice point has the form au+bv with integers a,b.

Consider the open interior of the bounding rectangle

\[
[0,u_x+v_x]\times[v_y,u_y].
\]

The integer coefficient exclusions are exhaustive:

- If a>=2, then b>=1 puts x strictly beyond the right edge, whereas b<=0 puts y strictly above the top.
- If a<=-1, then b<=0 puts x strictly left of the rectangle, whereas b>=1 puts y strictly below its bottom.
- With a=0, b>=2 exits below and b<=-1 exits left.
- With a=1, b>=2 exits right and b<=-1 exits above.

Only a,b in {0,1} remain. Those four lattice points all lie on the rectangle boundary. The bounding rectangle therefore has no lattice point in its interior.

If its width exceeded one, (1,0) would be strictly inside it. If its height exceeded 1/m, the lattice point v+(0,1/m) would be strictly inside: its first coordinate is strictly between the rectangle's vertical edges, and its second coordinate is strictly between the horizontal edges. Hence

\[
u_x+v_x\le1,\qquad u_y-v_y\le1/m.
\]

The weak inequalities are essential; the proof preserves possible boundary equality.

## 5. All lift and diagonal cases in the semicircle conclusion

For two rows with adjacent outer indices and the same inner index, orient the pair in the increasing outer-index direction modulo n. Their actual lift difference is

\[
(1/n+a,1/n+b),\qquad a,b\in\mathbb Z.
\]

The rectangle height is at most 1/m<=1/3, whereas every b!=0 gives absolute second-coordinate difference at least 2/3. Therefore b=0. It follows that m<=n, and coprimality makes n>m. The width bound leaves only

\[
e=(1/n,1/n),\qquad f=(-(n-1)/n,1/n).
\]

### The long lift

As an edge, reversing f makes it a negative-slope edge. The other, positive-slope edge a satisfies

\[
a_x+(n-1)a_y=1/m
\]

by the exact determinant. But the coordinate grids give a_x>=1/n and a_y>=1/(mn), making the left side at least (m+n-1)/(mn)>1/m.

As the diagonal joining the minimum and maximum first-coordinate corners, reversing f gives the same determinant equation and contradiction. As the other diagonal, the two remaining corners extend strictly past both first-coordinate extremes of the selected pair. Each extension is at least 1/n, so the full width is at least (n+1)/n>1. These exhaust the three ways a pair of parallelogram corners can occur.

### The short lift

If e is an edge, the negative-slope partner is

\[
(k/n,k/n-1/m),\qquad 1\le k<n/m,
\]

again by the exact determinant and coordinate grid. The four first-coordinate indices are 0,1,k,k+1, or, after translating the opposite selected edge, 0,1,-k,1-k. Every triple containing the selected pair spans at most k+1<=floor(n/m)+1.

The short lift cannot be the minimum-to-maximum first-coordinate diagonal, because two positive grid steps of size at least 1/n cannot sum to 1/n.

For the remaining diagonal, translate its lower endpoint to zero. Its upper endpoint is e, and the other corners are

\[
(-k/n,y),\quad((k+1)/n,1/n-y),
\qquad k\ge1,\quad0<y<1/n.
\]

The area identity is (k/n+y)/n=1/(mn), giving k<n/m<k+1. Thus k=floor(n/m), and either possible third row has index span at most floor(n/m)+1 from the selected pair.

Finally this span is at most n/2. For n>=7, n/m+1<=n/3+1<n/2. The remaining possibilities are n=4,m=3; n=5,m=3 or 4; and n=6,m=5. Direct substitution covers them; equality occurs only for (m,n)=(3,4). The three normals therefore fit in a closed semicircle, including its endpoint cases.

## 6. Why a unique optimum cannot contact an outer corner

A corner at the singleton optimum supplies two active rows with adjacent outer indices and one repeated inner index. The three active rows belong to one noncollapsed constituent's S-parallelogram facet, by the already justified positive convex-decomposition argument. The semicircle lemma applies to these exact lifts.

The three active outer normals are distinct. Three distinct unit normals lying in a closed semicircle cannot have a strictly positive convex combination equal to zero: a supporting linear functional for the semicircle is nonnegative on all three and positive on at least one, since only its two antipodal endpoints can have value zero. This contradicts the strict balance obtained from the singleton fiber.

Thus the three contacts are in side interiors. They are also three distinct points: one inner vertex on two different outer sides would be an outer corner, and a common boundary segment is excluded by the non-axis orientation. Together with the segment analysis this proves the complete stated theorem.

## 7. Exact universal-reading counterexample and its full center fiber

For the square [-1,1]^2, the displayed triangle

\[
A=(-1,1),\quad B=(-3/5,-1),\quad
D=(\sqrt3-4/5,\sqrt3/5)
\]

is equilateral. Direct expansion gives all three squared side lengths 104/25. Its centroid, hence circumcenter, is

\[
O=(-4/5+\sqrt3/3,\sqrt3/15).
\]

The vector D-O=(2sqrt3/3,2sqrt3/15) has positive component ratio 1/5, so the orientation is arctan(1/5). The exact inequality sqrt3<9/5 proves

\[
0<\arctan(1/5)<\pi/12.
\]

Thus this is a genuinely non-axis orientation for m=3,n=4. Its vertical extent is two, so no larger positive homothetic copy at the same orientation fits after any translation. Its circumradius is sqrt(104/75).

The center fiber can be written explicitly, strengthening the explanatory check:

\[
\boxed{C=\{O+(t,0):0\le t\le9/5-\sqrt3\}.}
\]

At maximal radius, the vertical extent forces zero vertical translation. The leftmost vertex is A with x=-1; the rightmost is D with x=sqrt3-4/5. The square's two horizontal bounds give exactly the displayed interval. Its length is positive.

At t=0, A is the upper-left corner and B is an ordinary bottom contact. There are three active incidences but only two distinct contact points, one at a corner. At every strict-interior t, A and B give precisely two ordinary opposite-side contacts. At the other endpoint, D additionally reaches the right-side interior. This explicitly confirms the theorem's relative-interior quantifier and refutes the stronger all-optimal-centers assertion.

## 8. Disposition

I found no substantive gap in the new lattice lemma, the arbitrary-placement polar reduction, the optimizer degeneracies, or the exact counterexample. **ACCEPT** the fixed-orientation existence repair and the rejection of the universal reading on the frozen proof blob stated above.

Keep the two conclusions together when summarizing Assumption 9.1. The proof does not establish orientation persistence along residue classes, does not remove its coprimality or non-axis hypotheses, and does not make an external-priority claim. No end-to-end Lean verification was attempted or asserted for this analytic result.

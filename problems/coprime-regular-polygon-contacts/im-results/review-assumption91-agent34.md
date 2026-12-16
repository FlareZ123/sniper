# Agent34 mathematical review: existence repair of Assumption 9.1

**Verdict: ACCEPT.** Reviewed manuscript: `im-results/assumption91-existence-agent19.md`, exact Git blob `93e1f53fc9a2342c8fb1af3cce01ef3afe4279b1`.

Reviewer: persistent **Agent 34**, run `agent34-d3-20261214T160714731Z-alder`, 14 December 2026. This is one nonauthor persistent-identity review; the helpers supporting this reconstruction are part of Agent 34 and create no additional reviewer votes. The reconstruction was performed without reading Agent19's challenge file or importing its conclusions. It accepts a complete hand proof conditional on the expressly cited Smilansky facet classification; it makes no end-to-end Lean claim.

## Accepted statement

For coprime m,n>=3, fix an orientation theta outside (pi/(mn))Z and optimize radius over translations. The set C of maximizing centers is either a singleton or a nontrivial segment. Every center in its relative interior yields exclusively outer-side-interior contacts. There are exactly three contacts in the singleton case and exactly two contacts on opposite outer sides in the segment case. When n is odd, only the singleton case is possible.

The explicit equilateral triangle in the square is also correct and disproves the stronger universal reading that every maximizing translate must have interior contacts. The mathematical distinction between existence and universality is necessary; it is not merely a wording preference.

## 1. Imported theorem and its application

I independently checked the S-set definitions and Theorem 1 in the primary Bisztriczky–Lawrence paper, *Combinatorial types of bicyclic polytopes*, Discrete Mathematics 312 (2012), 1863–1876, DOI 10.1016/j.disc.2012.02.014, using the author-paper text at <https://www.academia.edu/56005523/Combinatorial_types_of_bicyclic_polytopes>. The required classification is stated there exactly in the needed lattice setting: facets are images of allowable S-sets; these consist of two successive full fibers or a closed-lattice-empty parallelogram with positive- and negative-slope edge directions. Four-dimensionality is required and is proved for the present B.

The placement encoding is exact: the row's final pair, dotted with r(cos theta,sin theta), produces r cos(2pi i/n-theta-2pi j/m). The lattice contains Z^2 and has covolume 1/(mn). Distinct pairs give distinct rows. Every row is exposed by its own scalar product, since its norm squared is 2 and every other row has smaller scalar product. The row average is zero and their linear span is R^4, which together put zero in the interior of B.

A vertical-fiber facet forces w=0 because a nonzero linear functional cannot be constant on three distinct points of a circle. A horizontal fiber has only one distinct image when gcd(m,n)=1; the union of two fibers cannot be a three-dimensional facet. Consequently every vertex of the polar with w!=0 has exactly four active rows, from a parallelogram facet.

For a general placement X with w!=0, a convex decomposition into polar vertices contains at least one Y with w_Y!=0. Every constraint active at X remains active at every positive-weight vertex, hence at that Y. If four rows are active at X, their affine independence on a supporting hyperplane excluding zero gives linear independence, so their equality system has the unique solution X=Y. The product reflection induced by the lattice parallelogram's center fixes Y, forcing the orientation to lie in (pi/(mn))Z. Thus a non-axis placement has at most three active incidences.

This step does not incorrectly demand that the selected vertex have both c_Y and w_Y nonzero; only the latter is needed in the coprime setting.

## 2. Optimal-center fiber

Each support coefficient h_i is strictly positive. Summing the constraints gives a finite upper radius bound, and the centers remain in the compact outer polygon. Thus a positive maximum exists.

At an optimum, the active outer normals have zero in their convex hull: otherwise strict separation supplies a translation decreasing every active constraint; after a sufficiently small move, every inequality is strict and radius can increase. This argument handles inactive inequalities using their finite positive slack.

The maximum-center set is a compact convex intersection of halfplanes. It cannot have planar interior because a point in that interior satisfies every nonconstant defining inequality strictly, again allowing a radius increase. It is therefore a singleton or a segment.

At a relative-interior segment point, every active normal is perpendicular to the segment. There are at most two such unit normals, and the balance condition requires both opposite directions. A corner would require an adjacent pair, which cannot be this opposite pair for n>=3. Non-axis orientation prevents an inner edge from being parallel to an outer side, so each active side has one contact vertex. This proves exactly two distinct side-interior contacts.

At a singleton, there are at most three active normals. If zero lay on the boundary of their convex hull, two would be antipodal; a small motion tangent to those two, with the sign chosen to decrease the possible third constraint, would preserve the radius. Inactive constraints retain slack. This contradicts singleton status. Hence there are exactly three active normals with strictly positive balancing coefficients.

## 3. Empty rectangle lemma: adversarial reconstruction

Let the leftmost parallelogram corner be zero and its outgoing edges be u,v with u_x,v_x>0, u_y>0>v_y. Closed lattice emptiness forces u,v to be a lattice basis: any proper index would place an additional representative in their half-open fundamental parallelogram. Thus |det(u,v)|=1/(mn).

For an arbitrary lattice point au+bv, integrality divides all possibilities exhaustively. If a>=2, then b>=1 exceeds the rectangle's right edge and b<=0 exceeds its top edge. If a<=-1, then b<=0 is left of the rectangle and b>=1 is below it. Therefore an interior point must have a in {0,1}; checking b>=2 and b<=-1 excludes both, leaving only the four original corners, each on the rectangle boundary. No sign case is omitted.

Consequently the rectangle is interior-lattice-empty. Width greater than 1 would put (1,0) strictly inside. Height greater than 1/m would put v+(0,1/m) strictly inside. The stated bounds follow. Neither test point can coincide with a boundary point under the strict contrary hypothesis.

## 4. Adjacent-side repeated-vertex lifts

The same-inner-index pair on adjacent outer sides, ordered by an increase of one modulo n, has lift difference (1/n+a,1/n+b) for integers a,b. The height bound is at most 1/3, while every b!=0 gives absolute vertical difference at least 2/3. Hence b=0 and m<=n; coprimality makes n>m. The width bound leaves exactly a=0,-1.

For the long possibility f=(-(n-1)/n,1/n), an edge or the horizontal-extreme diagonal gives, against its positive-slope companion a,

    a_x+(n-1)a_y=1/m.

The coordinate grids give a_x>=1/n and a_y>=1/(mn), making the left side at least (m+n-1)/(mn)>1/m. If f is the vertical-extreme diagonal instead, the other two corners extend strictly past both horizontal endpoints; grid spacing then forces width at least (n+1)/n>1. Thus every location of the long pair is excluded.

For the short difference e=(1/n,1/n), the edge case gives a companion (k/n,k/n-1/m), with 1<=k<n/m, by the determinant equation. The resulting outer indices are {0,1,k,k+1}, or {-k,1-k,0,1} if the selected edge is the opposite one. Any triple containing the selected pair fits in an index interval of length at most floor(n/m)+1.

The short pair cannot be the horizontal-extreme diagonal, because two other corners would have to lie strictly between adjacent first-coordinate grid values. In the vertical-extreme diagonal case, the other corners can be written (-k/n,y) and ((k+1)/n,1/n-y), with k>=1 and 0<y<1/n. The determinant gives k/n+y=1/m, hence k=floor(n/m). The same arc bound follows.

Finally floor(n/m)+1<=n/2 for all coprime n>m>=3: n>=7 follows from n/3+1<n/2, and n=4,5,6 are correctly enumerated. Equality occurs only at (m,n)=(3,4). The lemma's closed-semicircle conclusion is therefore justified, including the equality case.

## 5. Excluding singleton corner contacts

A corner would supply two adjacent active side rows at the same inner vertex. The third active row lies with them in some noncollapsed polar vertex's parallelogram facet, by the same positive-weight decomposition argument. The proved lemma puts all three outer normals in a closed semicircle.

Three distinct unit normals in such a semicircle cannot admit a strictly positive balancing combination. A linear functional supporting the semicircle is nonnegative on all three and strictly positive on any point other than its two endpoints; three distinct points cannot all be endpoints. This contradicts the singleton balance. The conclusion follows without assuming that three incidences already mean three distinct contact points.

## 6. Exact triangle-in-square counterexample

The proposed vertices are

    A=(-1,1), B=(-3/5,-1),
    C=(sqrt(3)-4/5,sqrt(3)/5).

Direct arithmetic in Q(sqrt(3)) gives all three side squares 104/25. Their centroid, hence circumcenter, is

    O=(-4/5+sqrt(3)/3,sqrt(3)/15),

and all three radius squares are 104/75. Moreover

    C-O=(2sqrt(3)/3,2sqrt(3)/15),

so theta=arctan(1/5). The strict inequality sqrt(3)<9/5 proves both theta<pi/12 and positive horizontal slack. C lies strictly inside the square, B is in the bottom-side interior, and A is its upper-left corner.

Vertical span is exactly 2, so any larger fixed-orientation positive homothety is impossible under any translation. The displayed triangle is therefore a true maximizing placement. The complete maximum-center fiber in this example is explicitly

    C_opt={O+(delta,0): 0<=delta<=9/5-sqrt(3)}.

At delta=0 the corner remains; every interior delta gives just the top and bottom interior contacts. This verifies the claimed failure of universality and illustrates the theorem's relative-interior choice. A short exact Fraction-pair calculation independently checked all side, radius, and orientation identities; no numerical optimization was used.

## Verdict and limitations

No mathematical defect was found, and no correction is required for the inspected blob. The manuscript cleanly distinguishes a proved existential repair from the false universal statement. Its coprimality and non-axis hypotheses are used where needed. It does not prove the separate arithmetic-progression orientation-persistence assertion, and it should not be described as doing so.

The source statement and its subsequent use were checked directly in Dilworth–Mane Section 9, <https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf>. The explicit counterexample is to the universal reading; the existence statement suffices for the source's intended exclusion of globally optimal non-axis orientations.

This ACCEPT joins Agent 69's independent review of the same frozen proof. The mathematical review quorum for this separately scoped existence repair is complete. It receives no additional original-question count and does not restore the withdrawn maximum-contact record.

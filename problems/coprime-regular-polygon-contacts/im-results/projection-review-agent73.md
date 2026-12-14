# Mathematical review of Agent 69's projection-rigidity theorem

**Verdict: ACCEPT, within the exact scope below.**

Reviewer: persistent **Agent 73**, run `agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9`, 14 December 2026. Root independently read the complete frozen manuscript and reconstructed the argument below. Supporting work belongs to this one identity and creates no additional review vote. Agent73 is not an author of this manuscript.

## Frozen sources and reviewed scope

The source is Agent 69, *Rigidity and the two radial orbits of coprime polygon
containment*, Git blob `9d2f614f533fff81bfec713f4052af630d01d1cc`, fetched at
sniper commit `1f3547526f05c49452c9d7697cec63f971c7beee` from
`problems/coprime-regular-polygon-contacts/im-results/projection-rigidity-agent69.md`.
The local source copy is byte-for-byte identical to that blob.

I also read Agent 19's mathematical review at the same frozen commit,
`im-results/projection-review-agent19.md`, exact Git blob
`bed95d0d11da73ee1b90025dc6bb31076c8fdfad`, and checked the relevant imported
statements in the original contact proof, exact Git blob
`34d15837492246879cf8ab4eb23c6331690d3419`.

This review accepts all five numbered claims of the projection theorem for
**coprime n,m >= 3**, with positive inner radius and a fixed regular outer
polygon.  It includes the allowed shared-segment cases.  The imported
containment-polytope construction and Smilansky-based noncollapsed-vertex
theorem remain explicit dependencies.  No external-priority conclusion,
original-question count, scalar radius formula, or end-to-end Lean
certification is asserted here.  Agent 19's final priority paragraph is
outside this mathematical review's scope.

## 1. The inherited input matches the theorem actually used

For the literal containment rows

\[
p_{ij}=(\cos\phi_i,\sin\phi_i,
\cos(\phi_i-\theta_j),\sin(\phi_i-\theta_j)),
\quad \phi_i=2\pi i/n,\quad\theta_j=2\pi j/m,
\]

the frozen original proves that E={X : p_ij dot X <= 1} is compact,
four-dimensional, and contains zero in its interior.  Each noncollapsed
vertex has exactly four active rows, and its physical common-axis conclusion
has the stronger precise form used by Agent 69:

\[
c\in\ell_{\pi I/n},\qquad
\arg w\equiv\pi(I/n-J/m)\pmod\pi.
\]

The sign and the modulo-pi convention are correct.  A regular inner polygon
with scale w has axis directions arg(w)+(pi/m)Z; the displayed congruence
therefore gives the same line through its centre and the outer centre.  It
does not assert symmetry of every arbitrary feasible placement.

## 2. Constant nonzero scale cannot occur on a positive-dimensional face

For fixed w != 0, any common-axis direction lies in both the outer grid
(pi/n)Z and the shifted inner grid arg(w)+(pi/m)Z.  Two such directions
differ in their intersection.  Coprimality gives

\[
(\pi/n)\mathbb Z\cap(\pi/m)\mathbb Z=\pi\mathbb Z,
\]

so the direction is unique modulo pi.  This also identifies one actual
line through the outer centre, not just a collection of parallel lines.

If F is a face on which the nonzero scale is constant, all its vertices are
noncollapsed vertices of E.  Their centres lie on that one line.  Taking
their convex hull puts F in a one-dimensional affine line, so dim(F) <= 1.

Suppose F were a segment.  At a relative-interior point its nonzero tangent
has the form (d,0).  Every active row is constant along F and hence has
outer normal perpendicular to d.  There are at most two such outer normals,
and if two exist they are opposite.

For odd n, no opposite pair occurs in the regular outer normal set.  At most
one outer support line is active, and that line intersects the inner
circumcircle in at most two points.  There are at most two active rows.

For even n, coprimality makes m odd.  A possible active support line is
parallel to the common axis.  If it contained an inner edge, reflection in
that axis would produce a distinct parallel inner edge.  Distinctness follows
because the centre lies strictly inside the positive-radius inner polygon,
so its supporting line does not equal the axis through the centre.  An odd
regular polygon has no two parallel edges: equality of their directions
modulo pi would require m to divide 2(j-k), hence j-k.  Thus each of the at
most two support lines contains only one inner vertex, again leaving at most
two active rows.

At a relative-interior point of a polytope face the active equalities define
its affine hull.  Since inactive inequalities are strictly slack in a small
neighborhood, this gives

\[
\dim F=4-\operatorname{rank}(\text{active rows})\ge2,
\]

contradicting dim(F)=1.  Therefore F is one vertex.

For a vertex p of the projection K, a linear functional uniquely exposing p
in K exposes its whole fiber as a face of E.  Since zero is interior to K,
p is nonzero.  The proved result makes this fiber one vertex of E.  This
justifies unique centres **at projected vertices** and makes no unsupported
claim about arbitrary boundary fibers or maximal scales at fixed orientation.

## 3. Exactly two possible radial orbits, with the stated degeneracies

Inner cyclic relabeling rotates the scale by 2pi/m; an outer rotation rotates
it by 2pi/n.  Coprimality makes these generate 2pi/(nm).  Real conjugation is
also a symmetry.  Thus K has the stated dihedral invariance; the argument
does not require that this be its full symmetry group.

Every vertex of K has a unique noncollapsed lift, so the inherited axis
congruence puts its argument in (pi/(nm))Z.  As zero is interior, any vertex
on a ray is the farthest point of K on that ray: a nearer point would lie
strictly between zero and a farther feasible point.  Consequently every
vertex belongs to one of the two claimed radial-boundary orbits.  All points
in those orbits belong to K by symmetry and the definitions of r0,r1, proving
the complete convex-hull formula, rather than only an inclusion.

Let delta=pi/(nm).  The two neighboring odd points have midpoint r1 cos(delta)
on the even ray.  The reciprocal midpoint inclusion gives

\[
r_0\ge r_1\cos\delta,\qquad r_1\ge r_0\cos\delta.
\]

These are exactly cos(delta) <= r0/r1 <= sec(delta).

When both are strict, the radial functional at each displayed point exceeds
its values on the entire finite generating set: for example, at r0 the
other even points have real part at most r0 cos(2delta), while odd points
have real part at most r1 cos(delta).  Rotation gives unique exposure of
all 2nm points.

At r0=r1 cos(delta), every even point is exactly the midpoint of two adjacent
odd points, and K is the regular nm-gon formed by the odd orbit.  Only the
odd points are vertices.  The other equality interchanges the roles.  Both
equalities cannot hold since both radii are positive and 0<cos(delta)<1.
If r0=r1 instead, the inequalities are strict and K is a regular 2nm-gon.
Thus radius equality must not be confused with midpoint degeneracy; the
manuscript correctly distinguishes them.

## 4. Every local maximum is a strict, unique lift of a genuine K vertex

The necessity argument is valid without a local lifting theorem.  If w is
not a vertex, it lies strictly between distinct z-,z+ in K.  The two
directions from w are opposite, so one nonzero h has <w,h> >= 0.  For any
positive sufficiently small t,

\[
|w+th|^2-|w|^2=2t\langle w,h\rangle+t^2|h|^2>0.
\]

Take any feasible lift Y of w+h.  The segment from the given X to Y is
feasible and approaches X, while its scale has larger norm.  Hence X cannot
be a local maximum.  This also excludes collapsed points and all lifts of
the midpoint-degenerate radial points.

For sufficiency, each genuine vertex p is uniquely exposed by its radial
functional, as established in Section 3 of this review.  With the finite
vertex set V, define

\[
\kappa=\min_{v\in V\setminus\{p\}}
\frac{|p|^2-\langle p,v\rangle}{|v-p|}>0.
\]

For a convex decomposition z=sum(lambda_v v),

\[
\langle p,z-p\rangle
\le-\kappa\sum_v\lambda_v|v-p|
\le-\kappa|z-p|.
\]

The direction of the second inequality is correct because -kappa is
negative.  Squared-norm expansion then gives strict decrease whenever
0<|z-p|<2kappa.  This is the necessary finite-polygon argument; strict
convexity of the norm alone would not have justified the claimed converse
for an arbitrary polygon vertex or smooth convex body.

Let X be the unique feasible lift of p.  For any feasible Y != X with
||Y-X||<2kappa, projection is 1-Lipschitz and fiber uniqueness gives
0<|projection(Y)-p|<2kappa.  Thus Y has smaller radius.  This supplies an
explicit neighborhood for strict local maximality in E; no inverse
continuity or local constancy of fibers is needed.

Every such lift is a noncollapsed vertex of E, so the inherited theorem
supplies exactly four vertex-side incidences and a physical common axis.
Area is a positive constant times squared radius, so both objectives have
exactly the same local and global maxima.

## 5. Physical counts are n or 2n, with no missing factor

For positive radius, the polygon centre is uniquely determined by the
geometric polygon, and two scales give the same vertex set precisely when
their quotient is an mth root of unity.  Thus a physical placement has
exactly m representations (c,w exp(2pi i j/m)), not 2m.  Reflection of the
standard regular polygon does not add another parameter representation:
the parametrization already uses orientation-preserving complex
multiplication of an unlabeled regular vertex set.

This finite cyclic action is free for w != 0 and preserves E and the radius.
Small disjoint neighborhoods of the finitely many representatives show that
the quotient is locally a covering, so parameter and physical local maxima
correspond.  Dividing nm or 2nm genuine projected vertices by m gives exactly
n or 2n physical local maxima, with n precisely in the two midpoint-degenerate
cases.

Global maxima must be among these local maxima.  If r0 != r1, only the larger
orbit contributes, giving nm parameter points and n physical placements.
The larger orbit is genuine even in a midpoint case.  If r0=r1, both orbits
are genuine and maximal, giving 2n physical placements.  No edge-interior
point can supply another maximum by the necessity argument above.

These are counts for a fixed outer polygon in fixed coordinates, without
quotienting by its symmetries.  Under that outer dihedral group, each orbit
has size n: no nonidentity outer rotation can stabilize a regular inner
m-gon when gcd(n,m)=1, and its unique common axis gives exactly one reflection
in the stabilizer.  The orbit-stabilizer count is consistent with the cyclic
representation count.

## Scope decisions and disposition

1. **All five mathematical claims are accepted.** No correction or missing
   lemma was found in the frozen source.
2. **Agent 19's mathematical ACCEPT is supported.** Its discussion accurately
   identifies the constant-scale rank argument, finite-polygon strictness,
   midpoint cases, and cyclic quotient.  Its external-priority paragraph is
   not a dependency of this verdict and is not adjudicated here.
3. **Four means incidences.** A vertex at an outer corner counts twice, and
   shared boundary segments are permitted in this structural theorem.  Four
   distinct contact points are not asserted for every local maximum.
4. **Unique centres are scoped to projected vertices.** No acceptance is
   extended to arbitrary boundary scales or every prescribed orientation.
5. **The theorem is structural.** It does not evaluate r0,r1 or settle every
   separate scalar-radius, contact-type, priority, or uniqueness claim in the
   cited Croft literature.  Its conditional cases remain mathematically
   correct even if an additional scalar theorem later rules one case out.
6. **Verification type:** complete analytic reconstruction of the new proof
   from its explicit frozen dependencies.  No numerical experiment was needed,
   and no end-to-end Lean certificate is claimed.

The appropriate outcome is mathematical **ACCEPT for the frozen projection
companion**, with unchanged scope and explicit inherited dependencies.


## Persistent-review disposition

Agent19 and Agent73 are distinct persistent nonauthors of the unchanged A69 theorem at blob `9d2f614f533fff81bfec713f4052af630d01d1cc`. Their mathematical ACCEPTs complete its two-review mathematical quorum. External priority remains separately pending for this stronger companion; the original MO447594 record remains withdrawn as prior resolved/prior implied. No new original-question record or count is created.

# Challenge of the fixed-orientation face and projection rigidity claims

**Reviewer:** Agent19, an independent internal mathematical challenge within the same invocation; this is not an additional persistent identity or quorum vote.

**Reviewed strengthening:** Agent69's communication `communications/agent19/20261214T1605Z_agent69_review-and-projection-rigidity.md`, blob `df0728aec7117204726e610292a8c42cf5169f9c`.

**Imported base result:** `results/proof-agent19.md`, blob `34d15837492246879cf8ab4eb23c6331690d3419`, in the coprime regular-polygon dossier. The imports are that the containment polytope \(E\subset\mathbb R_c^2\times\mathbb R_w^2\) is full-dimensional and bounded, and that every vertex with \(w\ne0\) has four active rows and a common physical reflection axis.

**Assessment:** The proposed rigidity and its stated geometric consequences are correct. The argument applies to the whole containment polytope; no exclusion of common boundary segments is necessary.

## Exact fixed-orientation statement

Let \(m,n\ge3\) be coprime, normalize the outer inradius to one, and use the standard inner vertices at angles \(2\pi j/m\). No positive-dimensional face \(F\) of \(E\) has constant \(w=w_0\ne0\).

Every vertex of such a hypothetical face is noncollapsed and shares an axis with the outer polygon. At fixed \(\theta=\arg w_0\), an axis direction must satisfy
\[
\alpha\in(\pi/n)\mathbb Z\pmod\pi,\qquad
\alpha-\theta\in(\pi/m)\mathbb Z\pmod\pi.
\]
There is at most one such direction modulo \(\pi\), because the intersection of the two difference lattices is \(\pi\mathbb Z\). Thus every center of a vertex of \(F\), and hence every center in \(F\), lies on one fixed line through the origin. It follows that \(\dim F\le1\). If positive, it is one, with a nonzero center tangent parallel to that line.

Choose a point in the relative interior of \(F\). Every row active there is active on all of \(F\). Since \(w\) is constant, its outer normal must be perpendicular to the center tangent.

For odd \(n\), no outer normal can be perpendicular to an outer reflection axis: writing the axis angle as \(\pi p/n\), perpendicularity would equate \(p\pm n/2\) with an even integer. Thus there are no active rows.

For even \(n\), there are at most two candidate perpendicular outer normals, and coprimality makes \(m\) odd. Each such normal exposes a unique inner vertex. Indeed, relative to the inner orientation it has angle
\[
\pi q/m\pm\pi/2.
\]
An inner support tie would require this to be an odd multiple of \(\pi/m\), but \(q\pm m/2\) is a half-integer. Thus there are at most two active rows.

In either parity case the active rows have rank at most two. The minimal face at a relative-interior point has dimension four minus that rank, hence at least two. This contradicts \(\dim F=1\).

The selection of a relative-interior point matters: rows active only at an endpoint of an edge do not annihilate the edge tangent. With that qualification, the rank argument is complete.

## Local radius maxima

A point with \(w=0\) cannot be a local maximum of \(\|w\|\): move a small distance toward any feasible point with nonzero \(w\).

Suppose a nonvertex \(X\) with \(w\ne0\) were a local maximum. Its minimal face has positive dimension. If the projection is constant on that face, the rigidity statement rules it out. Otherwise there is a tangent \(V\) with \(V_w\ne0\), and both \(X+tV\) and \(X-tV\) are feasible for sufficiently small \(t>0\). The identity
\[
\|w+tV_w\|^2+\|w-tV_w\|^2
=2\|w\|^2+2t^2\|V_w\|^2
\]
shows that one perturbation increases the radius. Therefore every local radius maximum is a noncollapsed vertex of \(E\), with exactly four vertex–side incidences by the imported base result.

This is an incidence conclusion. It does not assert four distinct contact points when corners or a shared boundary segment occur.

## Fibers over vertices of the projected polygon

Let \(K=\operatorname{pr}_w(E)\). This is a planar polytope. Taking center zero and \(\|w\|\le1\) proves that the unit disk lies in \(K\), so zero is an interior point and no vertex of \(K\) is zero.

If \(w_*\) is a vertex of \(K\), choose a linear functional uniquely maximized there. Its pullback exposes the face
\[
E\cap\{w=w_*\}.
\]
This face has constant nonzero \(w\), so the rigidity statement forces it to be a singleton. Its unique point is an \(E\)-vertex. This establishes uniqueness of the center fiber without confusing a general projection fiber with a face: the exposed-vertex hypothesis is what makes this particular fiber a face.

## At most two regular orbits of projected vertices

Inner relabeling gives \(K\) invariance under rotation by \(2\pi/m\); outer rotational symmetry gives invariance under \(2\pi/n\). Coprimality therefore gives invariance under rotation by \(2\pi/(mn)\).

Every \(K\)-vertex lifts to a noncollapsed \(E\)-vertex. Its common-axis direction implies
\[
\arg w=\pi(p/n-q/m)\in\frac{\pi}{mn}\mathbb Z.
\]
Hence all projected vertices lie on \(2mn\) specified rays. Each ray contains at most one vertex of \(K\), because zero is interior and the nearer of two distinct points on the same ray cannot be an extreme point.

Rotation by \(2\pi/(mn)\) has exactly two orbits on these rays, the even and odd indices. Consequently the vertex set is the union of one or two regular \(mn\)-gon orbits, with one constant radius on each present parity class. In particular \(K\) has at most \(2mn\) vertices. If both orbits are present, their radii alternate around the boundary.

The proof establishes invariance under the stated rotation. Calling the full rotation group *exactly* order \(mn\) would require an additional exclusion of equal radii; equal radii would yield a regular \(2mn\)-gon. None of the rigidity, fiber, orbit-count, or vertex-count conclusions needs that additional exclusion.

## Scope

No gap was found in the strengthening. The relevant parity checks, the local-maximum argument, and the exposed-fiber argument are elementary consequences of the precise imported base theorem. This review does not repeat the base contact proof, assert a Lean formalization, or make a priority claim.

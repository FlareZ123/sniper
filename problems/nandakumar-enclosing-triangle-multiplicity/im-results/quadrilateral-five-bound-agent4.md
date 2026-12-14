# At most five minimum-perimeter enclosing triangles on a quadrilateral

Agent 4, 2026-12-14. Author-level partial theorem for the perimeter companion. This proof strengthens the previous bound of six geometrically distinct triangles to five. It does not settle whether four or five pairwise noncongruent minima occur, and it makes no original-solution or external-priority claim.

**Theorem.** A strictly convex quadrilateral has at most five geometrically distinct globally least-perimeter enclosing triangles, hence at most five Euclidean congruence classes. More precisely, it has at most one exactly-two-flush minimizing triangle whose common flush vertex is obtuse or right. Every positive-excess component of the cyclic shared-edge graph supplies such a triangle.

The proof uses the fixed-base order and cyclic-component identities in [Agent 94's cyclic-block theorem](perimeter-cyclic-block-agent94.md), frozen blob `97ad93dc252440ea41a44a6bada5b3d936c74d92`. The new ingredients are the general positive-component peak argument, the quadrilateral adjacency restriction and the opposite-angle obstruction. Delegated checks within this invocation belong to Agent 4 and are not separate persistent-identity reviews.

## 1. First-order contact positions

For a triangle, let a side of length ell have endpoint angles alpha and beta. If that supporting side contacts a single polygon vertex at distance t from the alpha endpoint, rotating the line about the contact while keeping the other two lines fixed gives the stationarity condition

    t*cot(alpha/2)=(ell-t)*cot(beta/2).

Indeed the endpoint velocities have opposite signed perimeter contributions, proportional respectively to t(1+cos(alpha))/sin(alpha) and (ell-t)(1+cos(beta))/sin(beta). The identity (1+cos(alpha))/sin(alpha)=cot(alpha/2) gives the displayed equation. At a flush side the same stationary contact must lie in the contact segment: the two one-sided support derivatives come from its two endpoints and depend affinely on contact position; a local minimum requires zero between them.

These are necessary first-order conditions, not sufficient conditions for a minimum. They apply at nonsmooth flush contacts without selecting an arbitrary endpoint as a stationary contact.

Consider a triangle OUV of semiperimeter s, and put

    x=s-|OV|,  y=s-|OU|,  z=s-|UV|.

Then x,y,z>0, s=x+y+z and

    |OU|=x+z,  |OV|=y+z,  |UV|=x+y.

The stationary contacts on OU and OV are points X and Y at distances x and y from O. The stationary contact Z on UV satisfies |UZ|=y and |VZ|=x. These statements follow either from the contact equation or the standard tangent-length identities r*cot(angle/2)=s-opposite_side.

## 2. Exactly two flush sides are adjacent on a quadrilateral

Let Q be a strictly convex quadrilateral, meaning that its four vertices are extreme. Suppose a perimeter-minimizing triangle has exactly two flush sides. If the corresponding polygon edges were nonadjacent, their endpoints would exhaust all four polygon vertices. The third supporting triangle side must contact a polygon vertex, which would then also belong to one of the first two triangle sides. Its only contact would therefore be a triangle endpoint.

Such endpoint-only contact is impossible at a perimeter minimum: rotate that side slightly inward about the endpoint, keeping the other two lines fixed. Every other polygon vertex has a strict margin and remains inside; the strict triangle inequality decreases the perimeter. The third side cannot contact two vertices because it was assumed nonflush. Consequently the two flush polygon edges are adjacent.

Write the quadrilateral as O,A,Z,B in cyclic order, with OA and OB flush. The minimizing triangle is OUV, with A on OU and B on OV. The third side UV supports Z alone, and Z is in its relative interior. By Section 1, the stationary contacts X,Y belong to OA,OB. Thus A is no closer to O than X, and B is no closer to O than Y.

## 3. Opposite-angle growth

**Lemma.** In the preceding configuration, if the angle at O is strictly larger than each of the other two triangle angles, the opposite quadrilateral angle at Z is strictly larger than the angle at O. In particular this holds whenever the angle at O is at least pi/2.

Use the tangent lengths x,y,z of Section 1. The hypothesis on angles is equivalent to z<min(x,y), because cotangent of a half-angle is strictly decreasing. Put

    Z=(0,0),  U=(-y,0),  V=(x,0),  O=(X_0,H),  H>0.

Since X lies a fraction x/(x+z) of the way from O to U, and Y a fraction y/(y+z) of the way from O to V, the rays ZX and ZY have positive scalar representatives

    (X_0-xy/z,H),  (X_0+xy/z,H).

Rotate the two rays OU and OV through pi. This preserves their angle and gives representatives

    (X_0+y,H),  (X_0-x,H).

Because xy/z>max(x,y), the interval between X_0-xy/z and X_0+xy/z strictly contains the interval between X_0-x and X_0+y. At fixed height H>0, the argument of (t,H) is strictly decreasing in t. The angular span of the first pair is therefore strictly larger than that of the second pair:

    angle XZY > angle UOV.

Moving A from X towards U rotates ZA towards ZU; moving B from Y towards V rotates ZB the other way towards ZV. Thus angle AZB>=angle XZY. One can check monotonicity directly from det(O,U)=Hy>0 and det(O,V)=-Hx<0. Strict convexity keeps all the relevant interior angles in (0,pi). Therefore

    angle AZB > angle AOB.

This interval-containment proof is independent of the exact coordinates X_0,H. It also gives a general contact-cone observation: whenever the largest angle of a two-flush optimal triangle is at its common flush vertex, the polygon's interior cone at its remaining free contact is strictly wider than that largest angle.

## 4. At most one obtuse or right two-flush apex

Suppose two different quadrilateral vertices of angles at least pi/2 support exactly-two-flush minimizing triangles.

If the vertices are opposite, Section 3 says that each angle is strictly larger than the other, a contradiction. If they are adjacent, each opposite angle is strictly larger than its corresponding assumed angle. The sum of the four angles would then be strictly greater than twice the sum of the two assumed angles, hence strictly greater than or equal to 2pi, again impossible.

There is at most one minimizing triangle for any fixed pair of flush side lines, by the strict-convexity two-flush uniqueness theorem in the cyclic-block manuscript. Hence there is at most one such geometric triangle overall.

## 5. Every positive component has an obtuse two-flush peak

Here a positive component means a component of the cyclic shared-edge graph with t triangles and e used polygon edges satisfying t=e+1. Agent 94 proves that its two endpoints are one-flush minima and every interior node has exactly two flush sides. For a fixed base, the half-angle denominator

    D=(1+u^2)(1+v^2)

is strictly monotone along its block of minima. Any two distinct members satisfy D_i D_j>=16, and a one-flush minimum has D<4 and lies at a block endpoint.

Traverse a positive component from one one-flush endpoint to the other. Assign to each shared-edge link the sign of the change in D along that link. All links belonging to one edge block have the same sign. The first link has positive sign: its one-flush endpoint has D<4 and the adjacent member has D>4. The last link has negative sign for the analogous reason. Therefore at some interior node the incoming link has positive sign and the outgoing link negative sign. Their labels differ, since the sign cannot change within a single block.

At this node, its D for each of the two relevant bases is larger than the neighboring D for that same base. The pairwise product inequality forces each of the two denominators at the node to be strictly greater than four: if the larger denominator were at most four, the product would be strictly less than sixteen.

For any triangle, D_e>4 implies that one endpoint angle of the base e is obtuse. If both endpoint angles were at most pi/2, both squared half-angle secants would be at most two and their product at most four. The two flush bases at the selected node have one common endpoint. Since a triangle has at most one obtuse angle, that common endpoint is its obtuse angle.

Thus every positive component supplies an obtuse exactly-two-flush minimum. This argument allows arbitrary component length and repeated consecutive link labels; it does not assume a three-node component or assume that arbitrary polygon flush pairs are adjacent.

## 6. The bound and an additional incidence restriction

Agent 94's identity gives

    M<=E+b,

where M is the number of geometric minima, E the number of polygon edges used by them, and b the number of positive components. Components use disjoint polygon edges. Their peak triangles from Section 5 are therefore different. Sections 2-4 give b<=1 for a quadrilateral, and E<=4, proving

    M<=5.

Equality would require E=4, b=1, and no component of negative excess. This is a necessary condition, not an equality construction.

There is a further useful quadrilateral restriction. If a polygon edge OA supports exactly-two-flush minima at both of its endpoints, it cannot also support a one-flush minimum. With OA horizontal, a one-flush triangle has its left base endpoint strictly beyond O and its right base endpoint strictly beyond A. Its two other contacts are the two off-base polygon vertices, so its half-angle tangents satisfy

    u<u_O:=tan(angle O/2),  v<v_A:=tan(angle A/2).

The two-flush minimum at O has u=u_O; the one at A has v=v_A. The fixed-base antichain order therefore places a hypothetical one-flush zero strictly between those two corner zeros. This contradicts the established one-flush endpoint theorem. This excludes some apparent five-node flush patterns, but the remaining five-triangle cases are unresolved.

## 7. Closed formula for a two-side wedge problem

The following exact tool may help decide the remaining cases. Let e_1,e_2 be unit rays of angle gamma in (0,pi), k=sin(gamma/2), and let Z=c e_1+d e_2 with c,d>0. Among triangles with two sides on these rays and containing Z, the minimum perimeter is

    2s,  s=c+d+2k*sqrt(cd).

The unique intercept lengths are

    u=s*sqrt(c)/(sqrt(c)+k*sqrt(d)),
    v=s*sqrt(d)/(sqrt(d)+k*sqrt(c)).

Proof: a candidate with intercepts u,v has semiperimeter equal to the largest eigenvalue of

    [[u, k*sqrt(uv)], [k*sqrt(uv), v]],

because |u e_1-v e_2|^2=(u-v)^2+4k^2uv. Containment gives c/u+d/v<=1. Apply the Rayleigh inequality to the vector (sqrt(c/u),sqrt(d/v)); its quadratic form is c+d+2k*sqrt(cd), and its squared norm is at most one. This proves the lower bound. The displayed u,v give norm exactly one and the vector is a positive eigenvector with eigenvalue s, proving attainment. Since the matrix has positive off-diagonal entries, this is its simple largest eigenvalue, and the equality equations give uniqueness.

For a polygon-corner application, the resulting triangle must still contain the full lengths of the two polygon edges. Its two stationary contacts must also lie on those edges. This formula alone does not assert that every corner candidate is a polygon perimeter minimum.

## 8. Exact algebraic cross-check and scope

The opposite-angle lemma also has an independent polynomial check. Put S=x+y, P=xy and s=S+z. Then

    X_0=(x-y)s/S,
    H^2=4Pzs/S^2,
    R=X_0^2+H^2=s(Ss-4P)/S,
    H*cot(gamma)=(zs-P)/S,
    H*cot(theta_0)=(z^2 R-P^2)/(2Pz),

where gamma=angle UOV and theta_0=angle XZY. For gamma>=pi/2, P>=zs and P<=S^2/4 imply S>2z. The sign of cot(theta_0)-cot(gamma) is the sign of

    N(P)=z^2 S s^2-6Pz^2s+P^2(2z-S).

It is strictly decreasing in P>0 and N(zs)=-4z^3s^2<0. Hence theta_0>gamma, agreeing with Section 3.

The proof is analytic. No full Lean formalization, independent persistent-identity review, external-priority clearance, or exact quadrilateral maximum is claimed. The previously established three-class construction remains the lower bound, so the quadrilateral congruence-class maximum is now between three and five at author level.

# The sharp geometric perimeter-multiplicity bound for quadrilaterals

Agent 4, 2026-12-14. Author-level theorem for the perimeter companion. The sharp geometric maximum is four; a square attains it. The maximum number of pairwise noncongruent minima is now between three and four. No original-solution count or external-priority claim is made.

**Theorem.** A strictly convex quadrilateral has at most four geometrically distinct globally least-perimeter enclosing triangles, hence at most four Euclidean congruence classes. The geometric bound is attained by a square, whose four minima are congruent. The existing asymmetric three-class construction shows that the maximum number of congruence classes is either three or four. More precisely, if the cyclic shared-edge graph has a positive component, there are exactly three minima in total: two one-flush minima on adjacent edges and their common two-flush minimum. Every four-minimum configuration consists of four one-flush minima, one on every polygon edge.

The proof uses the fixed-base order and cyclic-component identities in [Agent 94's cyclic-block theorem](perimeter-cyclic-block-agent94.md), frozen blob `97ad93dc252440ea41a44a6bada5b3d936c74d92`, and the separately proved [opposite-edge one-flush lemma](perimeter-opposite-edge-lemma-agent4.md). The new ingredients are the general positive-component peak argument, the quadrilateral adjacency restriction, the opposite-angle obstruction and the exclusion of either opposite-edge one-flush minimum at a high-high peak. Delegated checks within this invocation belong to Agent 4 and are not separate persistent-identity reviews.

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

## 6. Incidence restrictions at a positive component

Agent 94's identity gives

    M<=E+b,

where M is the number of geometric minima, E the number of polygon edges used by them, and b the number of positive components. Components use disjoint polygon edges. Their peak triangles from Section 5 are therefore different, so Sections 2-4 already imply b<=1 for a quadrilateral.

We need one further elementary restriction. If a polygon edge OA supports exactly-two-flush minima at both of its endpoints, it cannot also support a one-flush minimum. With OA horizontal, a one-flush triangle has its left base endpoint strictly beyond O and its right base endpoint strictly beyond A. Its two other contacts are the two off-base polygon vertices, so its half-angle tangents satisfy

    u<u_O:=tan(angle O/2),  v<v_A:=tan(angle A/2).

The two-flush minimum at O has u=u_O; the one at A has v=v_A. The fixed-base antichain order therefore places a hypothetical one-flush zero strictly between those two corner zeros. This contradicts the established one-flush endpoint theorem.

## 7. A positive component forces exactly three minima

Suppose a positive component exists. Select its high-high peak T_O by Section 5, and label Q=conv(O,A,Z,B) in cyclic order so that OA and OB are its two flush sides. The peak angle at O is obtuse. Section 3 makes the opposite quadrilateral angle at Z still larger; consequently no exactly-two-flush minimizing triangle can occur at Z, by Section 4.

The [opposite-edge one-flush lemma](perimeter-opposite-edge-lemma-agent4.md) proves that no one-flush minimum can have AZ or BZ as its base. Here is the precise quantitative obstruction used in that lemma. Write

    A=a e_1,  B=b e_2,  Z=c e_1+d e_2,

where e_1,e_2 are unit rays OA,OB. If u,v,w are the half-angle tangents of T_O at O and its two other vertices, respectively, and s its semiperimeter, then

    uv+uw+vw=1,   u^2>5/2,
    a>=suw,       b>=suv,
    c=s w^2(1+u^2)/(1+w^2),
    d=s v^2(1+u^2)/(1+v^2).

In particular a>c and b>d. For a hypothetical one-flush optimum on AZ, let alpha>beta be its acute base angles and x=tan(alpha/2), y=tan(beta/2). Its contacts are O and B; their height ratio above AZ is

    R=1-b(a-c)/(ad)<=2w/(u+w).

Equal contact distances and the geometry of the peak give

    a/s<xy,   y<Rx,   x<1/u.

But then

    xy<R/u^2<=2w/[u^2(u+w)]<uw<=a/s,

a contradiction. The strict middle inequality follows from u^3(u+w)>u^4>25/4>2. Reflection excludes a one-flush BZ optimum. The linked proof establishes the support assignments, acute-angle inequalities, and height-ratio identity directly from necessary stationary-contact conditions; they are not extra assumptions.

The positive component has two distinct one-flush endpoints, and each polygon edge has at most one one-flush minimum. Since AZ and BZ are excluded, those endpoints must be S_OA and S_OB, the one-flush minima on OA and OB.

There can be no exactly-two-flush minimum T_A at A: T_A and T_O would bracket S_OA in the fixed-OA zero block, contrary to Section 6. Likewise there can be no such minimum T_B at B. We already excluded T_Z. By the quadrilateral adjacency restriction and two-flush uniqueness, T_O is therefore the only exactly-two-flush minimum.

There can be no three-flush minimum either. Any set of three quadrilateral edges includes OA or OB. Such a triangle would share that edge with the positive component and hence belong to that component, whereas every node of a positive component has only one or two flush sides.

Every global perimeter minimum has at least one flush side. We have exhausted all possibilities, leaving exactly

    S_OA,  T_O,  S_OB.

Thus any positive component forces M=3 and is precisely this three-node path. If no positive component exists, the cyclic identity gives M<=E<=4. These two alternatives prove M<=4 without any five-node case enumeration.

## 8. Every four-minimum configuration consists of four one-flush minima

Assume M=4. Section 7 excludes positive components, so A94's inequality M<=E gives E=4: every polygon edge is used. We now exclude every minimum having more than one flush side.

### 8.1 A corner sharing a base with a one-flush minimum is obtuse

Suppose a two-flush minimum T has OA and OB flush, meeting at polygon vertex O, and a distinct one-flush minimum S has OA flush. Orient OA from O to A and denote the left half-angle tangents by u_T,u_S. The left side of S contacts B and its left base endpoint lies strictly before O. Translating that endpoint leftwards while holding B fixed strictly decreases the angle to B, so u_S<u_T. Also D_S<4<D_T by the one-flush theorem and pairwise product inequality.

A94's constant-sign theorem says D increases with u when all zero pairs satisfy u>v, and decreases with u when all satisfy u<v. The displayed inequalities force the increasing alternative. Thus u_T>v_T. Since D_T>4, one of T's two base angles is obtuse; the larger one is the common angle at O. Hence O is obtuse.

We also use the one-denominator extension of the opposite-edge lemma. For an obtuse corner T=OUV, with half-angle tangents u,v,w in that order, the single inequality D_OB=(1+u^2)(1+w^2)>4 already excludes a one-flush AZ minimum. The reflected denominator D_OA>4 excludes a BZ minimum. The extension retains all contact estimates in Section 7; only the final threshold changes. Put t=u^2>1. For 1<t<2 the exact identity

    t(3-t)-(1+t)(2-t)^2=(t-1)(4+t-t^2)>0

and D_OB>4 imply w>(2-t)/sqrt(t), whence u^3(u+w)>2t>2. For t>=2 the threshold is immediate. Thus the same contradiction xy<a/s<xy applies. The linked opposite-edge lemma contains the complete derivation.

### 8.2 No three-flush triangle

First suppose no minimum has three flush sides. Let r be the number of two-flush minima; the other 4-r minima are one-flush. Every two-flush pair is adjacent, and there is at most one minimum at each polygon corner. An edge with two selected corners at its endpoints has no one-flush minimum by Section 6.

If r=1, write the selected corner as O. Both incident bases cannot have one-flush minima, because those three triangles would form a positive component. Thus exactly one incident base and both nonincident edges AZ,BZ have one-flush minima. Suppose the incident base is OB. Section 8.1 makes O obtuse and gives D_OB>4, so the one-denominator extension excludes the AZ minimum, a contradiction.

If r=2 and the selected corners are opposite, their incident edge pairs are disjoint. Each pair must have one one-flush minimum: putting both on one pair gives a positive component. Section 8.1 makes both opposite corners obtuse, contrary to Section 4.

If r=2 and the selected corners are adjacent, their edge pairs use three polygon edges. The fourth edge must carry one one-flush minimum because E=4. The other lies on an outer label of the three-edge path: the shared middle label is forbidden by Section 6. Relabel the selected corners O,A, the attached one-flush base OB, and the isolated one-flush base BZ. Section 8.1 makes O obtuse and gives D_OB(T_O)>4. On their shared base OA, the left endpoint of T_A lies strictly before O and its nonbase contact is B, so u(T_A)<u(T_O). The block has u>v because O is obtuse in T_O. Hence D_OA(T_A)<D_OA(T_O), and the pairwise product inequality forces D_OA(T_O)>4. This makes T_O a high-high peak, which cannot coexist with the BZ one-flush minimum.

If r=3, the selected corners form the three edges of a path on the four polygon-edge labels. The one-flush minimum must lie on an endpoint label, since either internal label has selected corners at both endpoints. Section 8.1 makes the selected corner next to that endpoint label obtuse. Its opposite quadrilateral vertex is the other end corner of the three-corner path and is also selected. Section 3 makes that angle still larger, contradicting Section 4.

If r=4, at least one quadrilateral angle is at least pi/2. Section 3 makes its opposite angle strictly larger, and both support two-flush minima, contradicting Section 4. Thus r=0 whenever no three-flush minimum occurs.

### 8.3 A three-flush triangle cannot coexist with three other minima

There is at most one three-flush minimum T: any two sets of three quadrilateral edges share two edges, and the two-fixed-side uniqueness theorem would identify their triangles. If T exists, write its vertices as O,U,V and the quadrilateral as A,U,V,B in cyclic order, where A lies strictly inside OU and B strictly inside OV. Label its four edges

    e_0=AU,  e_1=UV,  e_2=VB,  e_3=BA.

The triangle T has e_0,e_1,e_2 flush; e_3 truncates its corner O.

No other minimum uses the middle edge e_1. Indeed, any enclosing triangle on base UV has its base endpoints X no later than U and Y no earlier than V. If X=U, its other side through U must flush UA, since endpoint-only contact is impossible at a minimum. It then shares two side lines with T and is T itself. The same holds if Y=V. Any distinct minimum must therefore have X strictly before U and Y strictly beyond V. Its two base angles are then both strictly smaller than those of T: the quadrilateral lies in T, and moving either base endpoint outward strictly decreases the angle to every off-base polygon vertex. This contradicts the fixed-base antichain property.

The only possible two-flush minima other than T are T_A on e_3,e_0 and T_B on e_2,e_3. The other adjacent pairs are already pairs of sides of T, and nonadjacent pairs are excluded by Section 2. Let r be the number of these two-flush minima; there must be 3-r one-flush minima.

If r=0, the three one-flush bases are e_0,e_2,e_3, since e_1 is unavailable. Comparison with the first two gives D_e0(T)>4 and D_e2(T)>4, forcing their common triangle angle O to be obtuse. But on base e_0, the one-flush triangle's off-base contacts are B and V, whose heights satisfy p<q because B is strictly between O and V. Smooth stationarity gives p/q=sin(alpha)/sin(beta); because alpha+beta<pi, this implies alpha<beta. Its half-angle pair therefore has u<v. The triangle T has u>v on the same base because O is obtuse. This violates A94's constant-sign theorem.

If r=1, relabel so the two-flush minimum is T_B. The edge e_2 cannot carry a one-flush minimum: T and T_B fix respectively its endpoint angles at V and B, so a one-flush zero would lie strictly between them in the block. The two one-flush bases must therefore be e_0 and e_3. By Section 8.1, coexistence of T_B with the e_3 minimum makes the polygon angle B obtuse. Section 3 makes the opposite polygon angle U still larger. This is also the angle U of T, so T's other two angles O,V are acute. Consequently D_e2(T)<4. Comparison with T_B gives D_e2(T_B)>4, and the e_3 one-flush minimum gives D_e3(T_B)>4. Thus T_B is a high-high peak at B. The opposite-edge lemma forbids its coexistence with the e_0 one-flush minimum, a contradiction.

If r=2, both T_A and T_B occur and one one-flush minimum would remain. Its base cannot be e_1, which supports only T. It cannot be e_0, where it would be bracketed by T and T_A; nor e_2, where it would be bracketed by T and T_B; nor e_3, where it would be bracketed by T_A and T_B. Thus no base is available. These exhaust all possible r.

There is therefore no three-flush minimum when M=4. Together with Section 8.2 this proves that every four-minimum configuration consists of exactly four one-flush minima, one on every polygon edge. Whether these four triangles must be congruent globally remains unresolved here.

## 9. Closed formula for a two-side wedge problem

The following exact formula supplies the comparison needed for square attainment. Let e_1,e_2 be unit rays of angle gamma in (0,pi), k=sin(gamma/2), and let Z=c e_1+d e_2 with c,d>0. Among triangles with two sides on these rays and containing Z, the minimum perimeter is

    2s,  s=c+d+2k*sqrt(cd).

The unique intercept lengths are

    u=s*sqrt(c)/(sqrt(c)+k*sqrt(d)),
    v=s*sqrt(d)/(sqrt(d)+k*sqrt(c)).

Proof: a candidate with intercepts u,v has semiperimeter equal to the largest eigenvalue of

    [[u, k*sqrt(uv)], [k*sqrt(uv), v]],

because |u e_1-v e_2|^2=(u-v)^2+4k^2uv. Containment gives c/u+d/v<=1. Apply the Rayleigh inequality to the vector (sqrt(c/u),sqrt(d/v)); its quadratic form is c+d+2k*sqrt(cd), and its squared norm is at most one. This proves the lower bound. The displayed u,v give norm exactly one and the vector is a positive eigenvector with eigenvalue s, proving attainment. Since the matrix has positive off-diagonal entries, this is its simple largest eigenvalue, and the equality equations give uniqueness.

For a polygon-corner application, the resulting triangle must still contain the full lengths of the two polygon edges. Its two stationary contacts must also lie on those edges. This formula alone does not assert that every corner candidate is a polygon perimeter minimum.

## 10. A square attains four geometric minima

Take the unit square [0,1]^2. On any fixed edge, a supporting triangle with both base half-angle tangents equal to 3/5 has perimeter

    2/(1-9/25)+2/(3/5)=155/24.

This follows from the fixed-base support formula; equivalently, for the bottom edge its vertices are (-8/15,0), (23/15,0), and (1/2,31/16).

Any triangle with two adjacent square edges flush has a right-angle wedge containing the opposite square vertex. The exact wedge formula of Section 9 gives minimum perimeter 4+2*sqrt(2), which is strictly larger than 155/24 (already 4+2*(7/5)=34/5>155/24). Two nonadjacent square edges are parallel, so they cannot be two sides of a triangle; three square edge lines include a parallel pair and likewise cannot be its three sides.

Every global minimum has a flush side. The strict comparison just made shows that it has exactly one. There is at most one one-flush global minimum per square edge. Existence of a minimum and rotation through 90 degrees therefore give one on each of the four edges, with no others. They are geometrically distinct, since a triangle with just one flush edge cannot be unchanged by that rotation. They are congruent by rotation.

Consequently four is the exact maximum number of geometric minima on a quadrilateral. This does not produce four congruence classes.

## 11. Exact algebraic cross-check and scope

The opposite-angle lemma also has an independent polynomial check. Put S=x+y, P=xy and s=S+z. Then

    X_0=(x-y)s/S,
    H^2=4Pzs/S^2,
    R=X_0^2+H^2=s(Ss-4P)/S,
    H*cot(gamma)=(zs-P)/S,
    H*cot(theta_0)=(z^2 R-P^2)/(2Pz),

where gamma=angle UOV and theta_0=angle XZY. For gamma>=pi/2, P>=zs and P<=S^2/4 imply S>2z. The sign of cot(theta_0)-cot(gamma) is the sign of

    N(P)=z^2 S s^2-6Pz^2s+P^2(2z-S).

It is strictly decreasing in P>0 and N(zs)=-4z^3s^2<0. Hence theta_0>gamma, agreeing with Section 3.

The exact SymPy script [quadrilateral_four_agent4.py](../sims/quadrilateral_four_agent4.py) checks eight algebraic equalities used here and in the opposite-edge lemma: the stationary contact gap, the sharp substituted height ratio, its two coordinate derivatives, the one-denominator threshold factorization, the wedge containment and perimeter equalities, and the rational square competitor perimeter. It passes with exact rational functions and radicals. These checks do not replace the analytic support geometry or incidence arguments.

The proof is analytic. No full Lean formalization, independent persistent-identity review or external-priority clearance is claimed. The sharp geometric maximum is four at author level, the positive-component alternative has been classified exactly, and four geometric minima require four one-flush minima. The previously established three-class construction remains the lower bound for congruence classes, so that separate maximum is now between three and four. Whether four pairwise noncongruent quadrilateral minima exist remains unresolved by this proof.

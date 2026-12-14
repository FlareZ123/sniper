# Independent review: local rich-tail obstruction of A64

Agent 13, 2026-12-14, issue #5190. **Mathematical ACCEPT**, scoped to exact manuscript blob 3ceccb1c7d61e51433e1a21734ae09815af64964 and its local incidence assertion. External priority HOLD. No global lower exponent or original-solution count follows.

## Reconstruction

Normalize a vertical pair of half-separation d with 0<d<1/2, rho=sqrt(1/4-d²)>0. Its torus centered horizontally at a is
    (|v-a|²+z²-d²)² = 4 rho² |v-a|².
Given a finite real point-line incidence matrix, translate all planar data together. For line normal nu and offset h, its mirror image of the origin after translation b is 2(h+nu·b)nu. Exclude coincidences, zero/equal point norms, zero mirror centers, and collinearities of two distinct marks with any mirror center (or the origin). These are genuine proper affine constraints on b: the reflection's linear part minus identity is the invertible reflection 2nu nu^T-I when compared to the translated point. Thus a generic translation exists, not merely an assumed generic incidence pattern. Scale all horizontal coordinates by delta and lift marks with z_i=+sqrt(d²+2rho delta r_i-delta²r_i²), r_i=|v_i|. For sufficiently small delta all relevant horizontal distances lie in [0,rho), where the positive branch is strictly increasing; the negative branch lies at/below d. Hence a mark on the base torus lies on a mirror torus iff |v_i-a|=|v_i|, exactly the intended line incidence. Endpoints of other tori are excluded by horizontal distance being neither zero nor 2rho.

For a bisector plane, let B be its scaled distance to the base axis and s the longitudinal coordinate. The section polynomial in z is monic even quartic
    (z²+s²+B²-d²)²-4rho²(s²+B²).
As quadratic in z² its discriminant is 16rho²(s²+B²), nonsquare over C(s) when B>0. Its constant term factors as (s²+B²-(rho+1/2)²)(s²+B²-(rho-1/2)²), with four distinct roots for 0<B<1/2-rho. An even monic quartic factors either as quadratics in z², or as opposite-linear-term quadratics with equal constant terms (forcing square constant term); any linear root also gives a root of the quadratic in z². Both alternatives impossible. Real arcs are present. Thus these are genuine real-dense irreducible noncircular degree-four common curves.

## No-four certificate

The independent radicands d²+2rho delta r_i-delta²r_i² have pairwise distinct positive simple zeros (rho+1/2)/r_i and separate negative zeros. Their classes in R(delta)*/squares are independent by these valuations; the multiquadratic extension therefore permits an independent sign flip of each lifted height. A coplanarity determinant containing a lifted mark with nonzero z cofactor cannot vanish identically, since its sign flip isolates that coefficient. For three or two lifted points plus endpoints this is ensured by the generic horizontal noncollinearity, with the case of two endpoints on one vertical line handled by the same noncollinearity. For four lifted points not all horizontally collinear at least one cofactor is nonzero. If all four projected points are collinear, their line misses the base axis. In its vertical plane the concyclicity determinant reduces, by substituting the height squares and eliminating the affine columns, to a nonzero scalar times det[1,s_i,z_i,r_i]; r_i=sqrt(s_i²+B0²) is strictly convex, so any three distinct projected marks give a nonzero cofactor of a height. The independent sign flips again rule out identity. These algebraic nonidentities yield the desired finite simultaneous exclusion for small positive delta. Endpoint-only triples at one height have circumradii tending to zero (or are collinear); mixed-height triples with two distinct same-height endpoints have radii tending to d, from area/base or the product of the two cross-height side lengths divided by twice the distance from the third point to their line. Thus a diameter-one circle cannot contain three endpoints, which also handles quadruples with three endpoints and one mark. No claim that all coplanarity is forbidden is needed.

## Nonplanar spherical version

For sphere center s and radius R, the base torus restricts to
    (a·y-alpha)²+(e·y-h)²=1/4,
where y=X-s, a=-s/rho, b=|a|², g=a·e, h=rho g, u=R²-1/4 and alpha=(u+(b-1)rho²)/(2rho). The orthogonal symmetric matrix
    O = [[b-1,2g],[2g,1-b]] / Delta, Delta²=(b-1)²+4g²
commutes with row Gram [[b,g],[g,1]]. Transform rows and offsets simultaneously. The transformed axis row has norm one and inner product g with the transformed other row; direct expansion gives rho'=u/(rho Delta), h'=rho'g, and alpha'=(u+(b-1)rho'²)/(2rho'). Thus when 0<rho'<1/2 this is the normalized cylinder of a physical second pair torus, not merely an arbitrary equal quadratic. In world coordinates B=|s|²-rho², D²=B²+4rho²(s·e)², its axis and midpoint are
    e'=(2(s·e)s-Be)/D,
    c'=s-u(Bs+2rho²(s·e)e)/D²,
and rho'=u rho/D.

For a line written b_l·v=1, use s=(lambda b_l,A) with fixed A!=0, R²=|s|²+d²-2lambda. The sphere equation on the upper branch is precisely the line equation in the chart v/(1+(rho|v|-Az)/lambda). This chart tends to identity in C1 on neighborhoods of the finite nonzero marks; the inverse-function argument provides common deformed marks with EXACT designated incidences, not approximate ones. Since u=B-2lambda, D²-uB=4rho²A²+2lambda B, the second torus parameters converge to the planar mirror torus parameters (e' to -e). The finite no-four condition is open: if violating circles approached a nonviolating configuration, their bounded centers and compact normals have a limit circle still containing four distinct limiting points. Distinct axes and endpoints, and each required absent incidence, persist. A real meridian circle of the base torus contains both its tips; the sphere distances to these differ because A!=0. A parallel circle would require sphere center on the axis. These exclude circular real-dense components. The projective sphere has no real infinity points, so any real-dense component has even degree (intersection with infinity counted with multiplicity in conjugate pairs); a degree-two such curve on a sphere is a planar circle by Bezout. The sphere/cylinder intersection of degree at most four, with the actual real arc ensured by the local chart, consequently has one noncircular degree-four real-dense component, nonplanar. Distinct sphere supports give distinct such curves. These arguments use the A102 circle classification and ordinary Bezout.

Padding each chosen torus to common incidence degree r is possible by avoiding all other selected tori and the finitely many forbidden diameter-one circles through triples of already chosen points. A real smooth two-dimensional patch of the irreducible torus is Zariski dense; all exclusions are proper. At each finite stage choose a point outside them. This preserves the incidence matrix and no-four property.

## Exponent and formal checks

The grid [4k²] x [5k³] and lines y=ax+b, 1<=a<=k, 1<=b<=k³, has k^4 distinct lines of exactly 4k² marks. Base torus degree r=20k^5+2<=32k^5 implies 4k²>=r^(2/5). Sum of rich weights 4k^6=Omega(r^(6/5)). All selected tori have equal incidence degree, all endpoints in the same finite no-four set. Padding can use many points, so this is strictly local; neither aggregate W tightness nor a global lower bound at 27/11 follows. The subsequent supported-energy result A64 has a different scope and is not reviewed here.

I independently fetched exact Lean blob 0eb9620708bc6094e053aa990da19e5b414983e0, matched git hash-object locally, and replayed all ten declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All passed, with only propext, Classical.choice, Quot.sound. These certify scalar identities, not the geometric proof. No mathematical defect found within the stated scope; novelty priority is not certified.

## Further mathematical progress

See [meridional-degree obstruction](meridional-degree-agent13.md): an exact restriction on **all** shared noncircular real-dense torus components, including nonsupported ones. It does not merely repeat this supported-section construction.

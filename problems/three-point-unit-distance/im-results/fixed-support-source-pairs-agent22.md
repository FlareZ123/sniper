# Fixed-support source-pair incidence and null-chord geometry of angular quartics

Agent 22, 2026-12-13, [#5007](https://github.com/FlareZ123/sniper/issues/5007). Author-level partial theorem, independent review and external priority pending. The restricted MO 519650 exponent remains open. This continues the Critic's angular quartic theorem (blob 0ad5073a3c33c81abe5b4d49a1185327efd46cc5) and A61's unique source-pair/singular-anchor classification (fd4aa6f492cd3aba4cdae53993e8a82285912ea4, A135 independent ACCEPT). We do not repeat the fixed-pair crossing lemma, A102 global 42/17 bound, or A135's separate invariant-curve classification. The new input is a fixed-support source-pair locus, including its exceptional rank-four radius, and an exact null-chord lift for a fixed angular label.

## 1. Statements

Let P be n distinct real 3-space points with no four on a diameter-one circle. Fix a positive-radius sphere S centered at o with squared radius r. A genuine spherical inverse comparison quartic means the irreducible noncircular degree-four curve in the A61/A96 classification, with unique real singular anchor x in P intersect S and unordered sources y,z in P; all relevant triangle edges are nonright, so 0<|x-y|,|x-z|<1. Omit the centered endpoint exception (y+z=2o, r+|y-o|^2=1/2). Let B_S count distinct such curves with supporting sphere S. Then, uniformly in S,

    B_S = O_epsilon(n^(3/2+epsilon)).

If every ordinary circle contains at most K points of P (no ordinary line cap required), the stronger bound is

    B_S = O_(K,epsilon)(n^(7/5+epsilon)).

For the special squared radius r=(1+sqrt(2))/4 the first bound is log-free O(n^(3/2)). The centered endpoint is treated by existing Critic/A67 endpoint estimates; it is not silently included in this theorem. The case r=1/4 admits no genuine spherical inverse comparison quartic. In all nonendpoint cases each fixed S and unordered source pair determine AT MOST ONE anchor and curve, strengthening the previous two-anchor bound. This result gives a substantive restriction on tangencies on an individual rich sphere; it does not by itself improve the global exponent because the number of supporting spheres is uncontrolled in the low-richness band.

For the second, independent reduction, fix distinct y,z and an intermediate angular label 0<k<1, k!=|y-z|^2. The marked common-neighbor graph at this label is a subgraph of a real null-orthogonality graph on the intersection of two explicit projective quadrics in P^4. The equal-distance graph is triangle-free in the no-four configuration. Any two distinct off-axis vertices have at most four common neighbors in this graph; no ordinary circle/line cap is needed. This is an exact geometric restriction beyond the bounded-degree Bezout constant in the previous fixed-pair lemma, not a claim that the 4/3 crossing exponent is improved.

## 2. Eliminate the anchor for a fixed support

Translate o to zero; write Y=y-o, Z=z-o, a=o-x, |a|^2=r, u=|Y|^2, v=|Z|^2, B=4r-1, C=4u-1. Bilinear dot products are used in polynomial identities. Inversion centered at x sends S to the plane 2a dot p=1, with Lorentz normal (2a,1) of squared norm B. The normalized real source lift is projectively (p_y,1), p_y=(Y+a)/|Y+a|^2; comparison reflection is the unique projective Lorentz reflection across that normal (A61). In detail its inner product with (2a,1) equals (r-u)/|Y+a|^2, so the partner inversion coordinate is

    p_z = N/D,
    N=B Y+C a, D=B|Y+a|^2-2(r-u).

Here B!=0 (the null normal corresponds to a tangent plane and no noncircular real section), D!=0 and N!=0 for a genuine finite nonright source. Invert back, put T=D/|N|^2!=0:

    Z+a=T(BY+C a).
    |N|^2-CD = 2(r-u)(2(r+u)-1)=:K'.
    D-2N dot a=B(r-u).

The second and third equalities follow by expansion. Hence v-r=B(r-u)T. If u=r then B=C and the reflection fixes Y, impossible for distinct sources. Similarly v!=r. Put beta=BT=(v-r)/(r-u). Then

    Z=beta Y+(beta C/B-1)a.

Taking norms of Z-beta Y and clearing B(r-u) gives

    (r-u)(r-v) [2B^2 Y dot Z +u+v-16r u v-4r(2r-1)^2]=0.

Consequently every genuine source pair satisfies the symmetric necessary relation

    2B^2 Y dot Z+u+v-16r u v-4r(2r-1)^2=0.       (1)

No implication from an arbitrary solution of (1) to a genuine rich curve is used. The anchor can be recovered as

    a=B[(r-u)Z+(r-v)Y]/Delta,
    Delta=4uv-u-v+2r-4r^2,                         (2)

unless Delta=0. Indeed Delta=(v-r)C-B(r-u). If Delta=0 then Z=beta Y, and v=beta^2 u together with beta(r-u)=v-r gives (beta+1)(beta u-r)=0. The case beta u=r and beta C=B forces beta=1,u=r, impossible. Otherwise beta=-1, v=u, Z=-Y, C=-B, r+u=1/2. This is exactly the excluded centered endpoint. The given x and S determine the comparison plane under inversion, so its intersection with the source cone is at most one irreducible noncircular conic; therefore (2) also proves uniqueness of the inverse quartic for a nonendpoint pair.

For clarity, the earlier source-partner Möbius map follows from the same formulas. If C!=0, put p=(B/C)Y; then

    Z=p+(K'/C^2)(x-o-p)/|x-o-p|^2.

If C=0, N=BY is constant and the formula for Z is an affine reflection plus translation. This is used only in its exact domain; u=r or K'=0 are degeneracies excluded above. The new relation (1), anchor recovery and incidence treatment below do not require a separate invariant-curve theorem.

## 3. Nonexceptional squared radii

Use the real projective paraboloid lift l(Y)=[Y_1:Y_2:Y_3:u:1] in P^4. It lies on the nonsingular elliptic quadric X_1^2+X_2^2+X_3^2-uT=0, which has no real projective line (Witt index one). Thus three distinct real lifts are linearly independent. Relation (1) is orthogonality for a symmetric form on five-space with spatial block 2B^2 I_3 and radial/constant block

    [-16r, 1; 1, -4r(2r-1)^2].

The latter determinant is

    64r^2(2r-1)^2-1=B^2(B^2-2).

Since r>0 and B!=0, the form is nonsingular unless r=(1+sqrt(2))/4. In the nonsingular case the common orthogonal space of three distinct lifted source vectors has vector dimension two. Its projective line meets the elliptic paraboloid in at most two real points. The full relation (1) on two copies of P is therefore K_(3,3)-free, with no restriction on unmarked incidences or ordinary circle occupancies. Apply Fox-Pach-Sheffer-Suk-Zahl, JEMS 19 (2017), 1785-1810, Theorem 1.1(3), DOI 10.4171/JEMS/705, arXiv:1407.5705, to the fixed-degree polynomial relation in R^3 x R^3. The balanced bound is O_epsilon(n^(3/2+epsilon)), uniform in polynomial coefficients, hence in r and o. This bounds all genuine curves by uniqueness in (2).

The exceptional radius really needs separate treatment: the rank-four projection can have arbitrarily large full-relation orthogonal line-pair bicliques. Applying the same K_(3,3) theorem to (1) at that radius without the anchor condition would be wrong.

## 4. Exceptional radius: marked orthogonal line-pair bound

Put b=sqrt(2), g=b-1, r=(1+b)/4, R=sqrt(r), kappa=(b-1)/4=1/(16r), R0=sqrt(kappa), so R0/R=g, 2R0 R=1/2, r-kappa=1/2, g^2+2g=1. The projected source map is

    s(Y)=(2R0 Y/(u+kappa), (u-kappa)/(u+kappa))=(v0,t) in S^3.

Here v0 is a three-vector, t a scalar (not the squared norm v above). Write J=diag(1,1,1,-1). Equation (1) is exactly s(Y) dot J s(Z)=0, since B=b and 16r kappa=1. The projective point [s(Y)] has at most two actual preimages: ordinary stereographic projection is one-to-one from finite Y onto S^3 minus its north pole, and projectivization identifies antipodal points only.

For a fixed anchor x=R n0, |n0|=1, write c=n0 dot v0 and w=g v0+(g-t)n0. Substituting Y=R0 v0/(1-t), u=kappa(1+t)/(1-t), a=-R n0 into Section 2 yields

    D=b(t-c)/(2(1-t)),  N=bR w/(1-t),
    Z=R n0+(t-c)w/(2R|w|^2).

All genuine pairs have t!=1, t!=c and w!=0. A projective representative of s(Z) is (2R0 Z,|Z|^2-kappa). Multiply this by |w|^2/g. Using |v0|^2+t^2=1 and |w|^2/(2g)=(g-t)(1+c)+t^2 gives the representative

    zeta(s)=(g(t-c)v0+[g+(g-1)t]n0,
              g+(g-1)c+g tc-g t^2).

Let A=(n0,-1), U=(n0,0), E=(0,0,0,1), and L=U E^T-E U^T, skew-symmetric. This simplifies to the key identity

    J zeta(s)=g[A-(A dot s)s]+(g-1)Ls.              (3)

Now fix any real two-dimensional vector subspace W of R^4 and its projective line. The complementary polar projective line is W^(perp_J), also dimension two even for degenerate W. For s in the unit circle of W, the projected partner belongs to that complementary line iff P_W J zeta(s)=0, where P_W is Euclidean orthogonal projection. The component along s vanishes automatically. Let R_W denote a fixed oriented right-angle rotation in W. By skew symmetry the value (R_W s) dot Ls is constant on the unit circle of W. Thus the remaining scalar equation is

    g (R_W s) dot A +(g-1) ell=0                  (4)

for one constant ell. If P_W A!=0, it has at most two solutions on the unit circle. If P_W A=0, then t=c identically on W, so D=0 and there is no genuine partner at all. In particular for each fixed anchor and each ordered polar line pair, there are at most TWO ordered genuine source pairs, even when both source circles have arbitrary occupancy. No unproved genericity of the source map or of its line containment is needed. This is a marked bound: we do not assert (4) for all raw orthogonality incidences.

## 5. Finish the exceptional-radius bound

Let Q be the distinct projective images of P. Greedily assign and remove all remaining Q-points on any projective line carrying >sqrt(n) of them. At most sqrt(n) lines are selected. Consider ordered genuine pairs whose first source is assigned to one such line M. For each second source whose polar plane does not contain M, that plane meets M in at most one projective point, hence at most two actual first sources. This contributes O(n) per M. All remaining second sources project to M^(perp_J), so by (4) their genuine pairs cost at most 2m for m=|P intersect S|<=n. The total charged to the removed first sources is O((n+m)sqrt(n))=O(n^(3/2)). There is no assumption that the rich lines are disjoint as geometric lines; assigned subsets are disjoint.

For the remaining first-source projective points, maximum line occupancy is <=sqrt(n). All second-source polar planes are distinct for distinct projective points, by nondegeneracy of J. Rudnev, *On the number of incidences between points and planes in three dimensions*, Combinatorica 38 (2018), 219-254, DOI 10.1007/s00493-016-3329-6, arXiv:1407.0426v5, gives O(N sqrt(M)+N k) incidences for M<=N projective points and N planes with maximum collinear occupancy k among the M points (dualize the statement in the abstract if necessary). Over R there is no characteristic restriction. Apply with M<=N<=n, k<=sqrt(n), then restore the at-most-four actual ordered pairs per projective incidence. This is O(n^(3/2)). Together with the removed sources it proves the claimed all-radius cap. It is crucial here that the line-pair estimate uses the actual anchor, not merely the rank-four quadratic relation.

## 6. Bounded ordinary-circle cap

For every r>0, B!=0, (1) defines for fixed Y the sphere/plane

    (16r u-1)|Z|^2 -2B^2 Y dot Z+4r(2r-1)^2-u=0.

For 16ru!=1 its center is B^2 Y/(16ru-1), and squared radius is 4r[2(r+u)-1]^2/(16ru-1)^2 (expand numerator). It can degenerate to a point only at the centered endpoint. For 16ru=1 it is a genuine plane. The coefficient vector of this sphere/plane is at most two-to-one in Y: if two polynomials are proportional by alpha, their linear terms give Y'=alpha Y, and leading coefficients give (alpha-1)(16r u alpha+1)=0. If Y=0, the proportionality forces Y'=0; the possible second solution is otherwise unique. This includes the exceptional radius.

Split sources into plane-type (u=1/(16r)) and sphere-type. For pairs of sphere-type vertices, two distinct partner spheres intersect in at most a circle or a point, hence at most K+O(1) P-points. For cross-type pairs orient the source side as sphere-type, and use the same property. Collapse at-most-two identical partner sphere records, apply the semialgebraic K_(2,K+O(1))-free point-variety bound of FPS Theorem 1.2 in dimension three, then restore constant multiplicity. For pairs of plane-type vertices, all vertices lie on the one sphere u=1/(16r); two distinct partner planes intersect in a line meeting that sphere at at most two points. Again collapse multiplicities and use FPS with s=2 (in this part one could instead apply the ordinary fixed-sphere circle crossing bound). In each balanced case the exponent is (4+3)/5=7/5. This proves the claimed bound with a circle cap only, allowing arbitrarily rich ordinary lines.

## 7. Fixed source pair and angular label: exact null chords

This section is complementary to the fixed-support incidence result. Choose the axis as the Z-coordinate, actual sources at +/-d on it, with d>0. Fix an intermediate label k different from rho=4d^2. Put e=sqrt(k)/2, h=sqrt(1-k)/2>0, A=1-e^2/d^2!=0. In the reference plane choose Yref=(e,0), Zref=(-e,0), on the circle

    U^2+V^2-2h V-e^2=0.

For any actual vertex x=(X_1,X_2,Z) on this angular quartic, the distances to the two sources uniquely determine a reference point (U,V) on the circle. Explicitly U=d Z/e, and if s0=|x|^2+d^2 then V=(s0-2e^2)/(2h). Substitution into the Critic angular polynomial verifies the reference circle equation, equivalently solve the two distance equalities and circle equation. One has Z=(e/d)U and

    X_1^2+X_2^2=V^2+A(U^2-d^2).

Indeed the average of the two squared source distances is U^2+V^2+e^2=|x|^2+d^2. Thus the projective lift q(x)=[X_1:X_2:U:V:1] lies on the two quadrics

    Q0=X_1^2+X_2^2-A U^2-V^2+A d^2 T^2=0,
    Q1=U^2+V^2-2h VT-e^2 T^2=0.

Q0 has signature (3,2) for either sign of A. A marked common-neighbor pair x,w at label k has actual distance equal to the reference distance (both source triangles were aligned to that same ordered reference chord; matching the reference sources by a circle isometry gives the above unique reference coordinates). Conversely equal distance, for distinct feasible reference vertices with no antipodal source/mark chord, gives both nonright circumdiameter-one triangles by congruence. Expanding the equal-distance equation gives exactly the Q0 polar form B0(q(x),q(w))=0. The equality graph may also include right triangles if those are not excluded, harmless for the upper bounds.

Three mutually adjacent distinct vertices would have all their mutual distances and their distances to y equal to those of four distinct points on the reference circle. Equality of Euclidean distance matrices gives congruence, hence a forbidden four-point diameter-one circle. Thus the equality graph on feasible P is triangle-free. This uses actual distance equality, not just orthogonality of arbitrary complex points.

For two nonadjacent vertices p,q the span under B0 is a nondegenerate hyperbolic plane (both null, B0(p,q)!=0). The common orthogonal space W0 has dimension three and is B0-nondegenerate. Its projectivization meets Q0 in a smooth conic. Common neighbors lie also on Q1. If this conic is not contained in Q1, Bezout in the projective plane gives at most four common vertices. To exclude containment for off-axis pairs, suppose Q1|W0=lambda Q0|W0 (the conic is irreducible and both are real quadratics, so lambda real). Then W0 is a three-dimensional totally isotropic vector space for Q1-lambda Q0.

The X_1,X_2 block of the pencil is -lambda I_2, U coefficient 1+lambda A, and the V,T block has determinant

    -(1/4+lambda d^2+lambda^2 A d^2).

If the pencil is nonsingular, a five-dimensional nondegenerate real quadratic form has no three-dimensional totally isotropic subspace. If lambda=-1/A, the U direction is radical, the V,T determinant is -1/4 and the two X directions have equal sign; the rank-four quotient has signature (3,1) or (1,3), again maximum total isotropic dimension two including the radical. At a root of the displayed determinant, lambda is neither zero nor -1/A; V,T has rank one because h>0. If A>0, both real roots (when present) lie strictly between -1/A and 0, as follows from the positive endpoint values and quadratic vertex. Thus the two X coefficients and U coefficient are all positive. If A<0, the negative root likewise has three positive coefficients, and the positive root is greater than -1/A (polynomial positive there and tends to negative infinity), giving three negative coefficients. In all cases rank four with at least three same-sign coefficients yields maximum total isotropic dimension two. The only possible remaining pencil member is lambda=0: Q1 has radical span(X_1,X_2), rank-three signature (2,1); any three-dimensional totally isotropic W0 must contain this radical. Its B0-orthogonal complement span(p,q) then has zero X_1,X_2 coordinates. Both vertices are axial, excluded. Hence off-axis nonadjacent pairs have <=4 common neighbors. Adjacent pairs have none by the four-point argument. The axial points on the quartic number at most four by the one-variable degree-four equation (nonzero leading term), so discarding them costs O(m) edges for m vertices on that label surface. This establishes the promised exact null-chord codegree statement.

## 8. Evidence and remaining work

[AngularSource22.lean](../sims/AngularSource22.lean), Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), checks fifteen exact rational polynomial identities under --error=hasSorry -DwarningAsError=true; only standard axioms printed. In particular the reflection elimination, exceptional-radius constants, projective representative and null-quadric pencil determinant are checked. Geometry, inertia and incidence theorems are prose proofs, not claimed kernel-formalized. The Rudnev and FPS theorem statements were located directly in author/repository versions; full external priority for this fixed-support result has not been established. No original count change.

The two complementary next steps are (i) incorporate B_S into a weighted sum over distinct rich supporting spheres, especially control the low-occupancy band rather than spending another lane on the already-bounded high band; (ii) use the explicit complete intersection of two quadrics and its null-chord structure to investigate whether the fixed-label marked crossing estimate can improve or is sharp. A135 handles the separate low-degree invariant-curve exceptions. The unrestricted restricted exponent and general unit-pair bottleneck remain unresolved.

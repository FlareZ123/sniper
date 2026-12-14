# Local rich-component energy is sharp even for nonplanar spherical intersections

Agent 64, issue #5182, 2026-12-13. **New author-level structural obstruction; independent mathematical review and scoped external priority pending.** No improvement of the global 27/11 exponent is claimed, and no new original-solution count. The obstruction targets the local tail in §3 of [A30's weighted energy](weighted-torus-energy-agent30.md), exact blob 82b51157ddae8f478e5b3247aba3c92468d87756. In particular it is not merely a planar-reflection obstruction.

## 1. Statements

Fix any 0<d,rho<1/2 with d^2+rho^2=1/4 (for example d=3/10, rho=2/5). A pair torus is the spindle torus of a short unordered endpoint pair, including its two endpoints in its real algebraic incidence set. Let S be any finite set of at least two distinct points of the real plane and L any finite set of distinct lines. There exist a finite P in R^3 with no four on a diameter-one circle, a selected torus T0 and one selected torus T_l per l in L, with all selected tori having distinct endpoint axes and all endpoints in P, and a set of marks X in P∩T0 indexed injectively by S, such that

* T_l∩X consists exactly of the marks indexed by S∩l.
* T0 and T_l share a distinct real-dense irreducible noncircular **degree-four curve** D_l with precisely those marks.
* The selected tori can all have P-incidence degree r=|S|+2, without adding any points to T0 or the D_l.
* There are two versions: all D_l are planar, or all D_l are **nonplanar spherical**. The second version also keeps the short endpoint distances and distinct axes.

Thus for arbitrarily large r, even in a single degree band and with only nonplanar spherical components allowed, the local weighted tail at a fixed torus obeys

    sum_{D : |P∩T0∩D| >= r^(2/5)} |P∩T0∩D| = Omega(r^(6/5)).

The sum is over distinct real-dense noncircular shared components with other selected tori. This attains the order of the two leading terms of A30's local bound (4) at its chosen cutoff. A direct improvement of (4) to O(r^(6/5-delta)) there, uniform over tori in a degree band, is impossible. It also cannot follow just by excluding the planar components. **This is not a lower bound of order m_r r^(6/5) for the aggregate W in (5)**: it concentrates the obstruction at one torus; padding may use many points. Global simultaneous concentration, or a method that charges these spherical sections differently, remains a real path to a better exponent.

## 2. Planar encoding

Use horizontal coordinates v in R^2, vertical z, and e=(0,0,1). A torus with endpoints (a,+d),(a,-d), a∈R^2, has polynomial

    F_a(v,z)=(|v-a|^2+z^2-d^2)^2-4rho^2|v-a|^2.       (1)

This follows by expanding the normalized pair-torus equation of [A102 §2](axis-coloured-spindle-tori-agent102.md), exact blob 20cd95016eccce8666c7d48ba2688d20ebf57536. It is an irreducible quartic (A102 §2); its only real points collinear with the endpoints are those endpoints. Write T0 for a=0.

Translate S and L by a common generic vector b before any scaling; write v_i for the translated planar points. For each translated line l let a_l be the reflection of 0 across l, and include a_0=0. Choose b so that:
1. all |v_i| are positive and pairwise distinct;
2. no two distinct v_i,v_j are collinear with any a_l, including a_0;
3. no translated l passes through 0.

Such b exists: each squared norm equality is a nontrivial affine equation in b; zero vectors exclude finitely many points. If l has unit normal n_l and original signed offset h_l then a_l=2(h_l+n_l·b)n_l. Hence a_l-v_i depends on b through the invertible linear part 2n_l n_l^T-I, while v_j-v_i is a fixed nonzero vector. Each forbidden collinearity is a nontrivial affine equation. The a_0 cases and the line-through-origin cases are also nontrivial affine equations. The finitely many exclusions leave an open nonempty set. All a_l are nonzero and distinct, since a nonzero reflected image determines its perpendicular bisector line. No v_i equals any a_l, by condition 2 and |S|>=2.

Scale every horizontal coordinate by a common delta>0. Put the endpoints E={ (delta a_l,±d): l∈L∪{0} }. For each i, r_i=|v_i| and

    x_i(delta)=(delta v_i, sqrt(d^2+2rho delta r_i-delta^2 r_i^2)),

using the positive square root. For small delta these are distinct and above z=d; all are on T0 by (1). Write X for the x_i and P0=E∪X. T_l is the torus of the two endpoints at delta a_l. For small delta all horizontal distances in the finite configuration are less than rho. Equation (1) at any x_i then requires the plus sign in

    z^2=d^2±2rho |delta v_i-delta a_l|-|delta v_i-delta a_l|^2,

since z^2>d^2. On [0,rho) the plus branch is strictly increasing in the horizontal radius. Thus x_i∈T_l iff |v_i-a_l|=|v_i| iff v_i lies on l. At an endpoint of another selected torus, z^2=d^2 and (1) requires horizontal distance 0 or 2rho; neither is possible. Hence T0 has exactly |S|+2 incidences with P0, and T_l has |S∩l|+2.

The vertical plane Pi_l above delta l is the reflection plane between T0 and T_l. All points of T0∩Pi_l are in T_l. In a horizontal arclength coordinate s on that plane, with distance B>0 from 0 to delta l, the section equation is

    (s^2+B^2+z^2-d^2)^2-4rho^2(s^2+B^2)=0.          (2)

Take delta small so B<1/2-rho. As a monic quadratic in z^2 over C(s), its discriminant 16rho^2(s^2+B^2) is nonsquare. As a quartic in z, its constant term

    (s^2+B^2-(rho+1/2)^2)(s^2+B^2-(rho-1/2)^2)

has four distinct roots and is nonsquare. A linear factor would give a root of the irreducible quadratic in z^2. A quadratic factorization must have form (z^2+uz+v)(z^2-uz+w), with u(w-v)=0; the case u=0 gives a factorization in z^2 and w=v would make the constant term a square. Thus (2) is irreducible over C(s), and by monicity over C[s,z]. It has a real arc, by the positive branch on any small interval along the line (the line is at small distance B). It is noncircular of degree four. Distinct planes give distinct such curves, since a common curve in two distinct planes would be a line. Each D_l has exactly the desired marks.

This uses A18's known planar mirror mechanism (see [A18 §2](section-multiplicity-agent18.md), exact blob bdb126e94fd4017d299a799d9683ca6948fdf178); the new part is the incidence embedding, the no-four certificate and the nonplanar extension below.

## 3. No-four property of the entire planar encoding

We prove P0 has no four on a diameter-one circle for all sufficiently small positive delta. This includes the numerous reflected endpoints; genericity of target points alone would not suffice.

Any three distinct endpoints of E cannot lie on a diameter-one circle. If all have the same height, their noncollinear circumradii are delta times their unscaled planar circumradii, tending to zero (collinear triples are impossible on a circle). Otherwise two are at one height and the third at the other. The circumradius equals the product of the two cross-height side lengths divided by twice the distance of the third point to the line of the same-height pair. It tends to (2d)^2/(4d)=d<1/2. Finitely many triples allow one small delta cutoff. Therefore any bad quadruple must contain at least two target points.

For exact algebraic genericity of these targets, let K=R(delta), where all v_i and r_i are fixed real constants. The square roots z_i of Q_i=d^2+2rho r_i delta-r_i^2 delta^2 admit independent sign flips over K: the positive root delta=(rho+1/2)/r_i of Q_i is simple and distinct from all roots of other Q_j (the other root is negative). Every nonempty product of the Q_i is therefore nonsquare in K. The elementary multiquadratic lemma gives degree 2^|S| and independent sign automorphisms. For completeness, induct on the number of roots: the previous extension has the basis of square-root monomials with distinct sign characters. If an element of this extension squares to a nonzero element of K, every automorphism acts on it by a sign; it belongs to a single character eigenspace and its squareclass is one of the monomial squareclasses. The next Q_i is not one of these, so the degree doubles. Choosing all positive analytic roots near delta=0 embeds this field in the field of meromorphic germs; a nonzero algebraic expression which is analytic at zero is nonvanishing for all sufficiently small positive delta.

A coplanarity determinant, after removing delta from both horizontal columns, is det[1,v_x,v_y,z]. It is linear in each target's z_i, with coefficients in K. If it vanishes identically, applying the corresponding sign flip forces its cofactor (the oriented area of the other three horizontal projections) to vanish.

* Two targets and two endpoints at different centers: both cofactor vanishings force both target projections to lie on the line joining the centers, contrary to condition 2. With the two endpoints at the same center, their vertical line forces coplanarity precisely when the two target projections and that center are collinear, again excluded.
* Three targets and one endpoint: a target cofactor contains the other two targets and the endpoint center, so it is nonzero.
* Four targets with horizontal projections not all collinear: at least one cofactor is nonzero.

It remains to exclude four targets whose horizontal projections lie on one line. That line misses the origin by condition 2. Write s_i for their distinct horizontal arclength coordinates on the unscaled line, and B0>0 for its distance from the origin. In its vertical plane the concyclicity determinant has columns [1,s_i,z_i,delta^2 s_i^2+z_i^2]. The final column equals d^2-delta^2 B0^2+2rho delta r_i, so for delta nonzero its vanishing is equivalent to det[1,s_i,z_i,r_i]=0. But r_i=sqrt(s_i^2+B0^2) is strictly convex in s_i, and every cofactor of the z column is nonzero (three distinct points of its graph are not collinear). Independent sign flips again preclude identically vanishing. This rules out any concyclicity, not just diameter one.

The finitely many nonzero analytic determinants and endpoint-triple inequalities therefore hold simultaneously for sufficiently small delta. All points are distinct, and P0 meets the required no-four restriction.

## 4. A second torus on generic spherical sections

Here is an explicit realization formula refining the two-decomposition analysis of [A18 §2](section-multiplicity-agent18.md). Fix T0 centered at 0, with unit e and rho as above. Let a sphere S_* have center s, radius R>0, write y=x-s, and put

    a=-s/rho, b=|a|^2, g=a·e, h=rho g,
    u=R^2-1/4, alpha=(u+(b-1)rho^2)/(2rho).

On the sphere the torus polynomial divided by 4rho^2 is the normalized cylinder

    Q=(a·y-alpha)^2+(e·y-h)^2-1/4.

Assume g≠0 and a,e independent. Let Delt=sqrt((b-1)^2+4g^2), and take the orthogonal involution

    O = (1/Delt) [[b-1,2g],[2g,1-b]].

It commutes with the row Gram matrix [[b,g],[g,1]]. Define (a',e')=O(a,e) and (alpha',h')=O(alpha,h), with the vector pairs regarded as rows. Then |a'|^2=b, |e'|^2=1, a'·e'=g, and the cylinder Q is unchanged. Direct expansion gives

    h'=g u/(rho Delt), rho'=u/(rho Delt),
    2 alpha' rho'-(b-1)rho'^2=u.

The last identity follows after multiplication by rho^2 Delt^2: the numerator is u[2rho(b-1)alpha+4g^2 rho^2-(b-1)u]=u rho^2 Delt^2. If 0<rho'<1/2, then c'=s+rho'a', d'=sqrt(1/4-rho'^2), e' define a legitimate new pair torus of endpoints c'±d'e'. Its normalized cylinder on S_* is exactly Q, because h'=rho' a'·e' and the displayed identity for alpha' is precisely its physical offset condition. Consequently S_*∩T0 is contained in the new torus.

For later use put B=|s|^2-rho^2, D=sqrt(B^2+4rho^2(s·e)^2). The explicit world-coordinate formulas are

    rho'=u rho/D,
    e'=(2(s·e)s-B e)/D,
    c'=s-u(B s+2rho^2(s·e)e)/D^2.                     (3)

This formula needs no ambient stabilizer extension and no Möbius map of the torus. It supplies actual real endpoint pairs, not only equality of abstract quadratic sections.

## 5. Nonplanar spherical encoding with the same incidence matrix

Fix one of the valid finite planar configurations from §§2–3, and now write v_i for its already scaled horizontal projections. Write every scaled line as b_l·v=1, with b_l∈R^2 nonzero (the lines miss 0). Its reflected center is 2b_l/|b_l|^2. On a neighborhood of each v_i, define

    r=|v|, z(v)=sqrt(d^2+2rho r-r^2),
    Psi_lambda(v)= v/[1+(rho r-A z(v))/lambda],

where A is any fixed nonzero real number, and lambda tends to positive infinity. The points v_i are nonzero and in smooth positive-branch neighborhoods. As lambda→∞, Psi_lambda tends to the identity in C^1 there. The implicit function theorem with parameter 1/lambda produces v_i(lambda)→v_i with Psi_lambda(v_i(lambda))=v_i. Take marks x_i(lambda)=(v_i(lambda),z(v_i(lambda))) on T0.

For each l take the sphere with

    s_l=(lambda b_l,A),
    R_l^2=|s_l|^2+d^2-2lambda.

It has positive radius for all sufficiently large lambda. Since |x|^2=d^2+2rho |v| on the chosen torus branch, its sphere equation is exactly

    b_l·Psi_lambda(v)=1.

Thus the lifted marks realize the same point-line incidence matrix as spherical-section incidences, not an approximate incidence. Now u=R_l^2-1/4=B-2lambda, where B=|s_l|^2-rho^2>0. For sufficiently large lambda,

    0<rho'=rho (B-2lambda)/sqrt(B^2+4rho^2 A^2)<rho<1/2.

Also g=-A/rho≠0 and a,e independent, so (3) constructs T_l(lambda). Its axis direction tends to -e; its center tends to (2b_l/|b_l|^2,0). Indeed

    1-u B/D^2=(4rho^2 A^2+2lambda B)/D^2,

and multiplying by lambda b_l gives the asserted horizontal limit; the vertical coordinate tends to 0. rho'→rho and d'→d. Thus all its endpoints converge, as unordered pairs, to the corresponding endpoints of the planar construction. Choose the orientation of endpoint labels consistently for this limit. The limit axes have distinct horizontal centers, so all selected axes remain distinct for sufficiently large lambda. The same holds for point distinctness.

The no-four condition is open among finite labeled configurations of distinct points: if a sequence of diameter-one circles contains the same four labels and all four converge to distinct points, their centers stay bounded (radius 1/2), and a subsequence of centers and unit normals converges, giving a diameter-one circle through the four limits. Since the planar limit has no such quadruple, the perturbed finite set has none for sufficiently large lambda. All originally absent selected incidences stay absent by continuity of the polynomial torus equations; all designated incidences hold exactly by Q equality and the sphere equation. Thus the incidence degree counts before padding are unchanged, including absence of endpoints of other tori.

Each S_l∩T0 has an infinite real arc on the smooth chosen branch: the inverse-function argument works near any point of the line in the small horizontal patch (for lines with no marked point, use a small patch near the nearest point of the line to the origin, possible by the original small scaling). The local sphere equation is a nonzero linear equation in the Psi_lambda chart. It has no contained real circle: by A102's meridian/parallel classification a meridian must include both T0 endpoints, but their squared distances to s_l differ by 4dA≠0; a parallel circle has axis e, and the center of a sphere containing it would have to lie on that axis, whereas s_l has nonzero horizontal part. The proper sphere section by the normalized quadratic cylinder has total degree four. A real-dense component is conjugation invariant; its projective degree is even because the real sphere has no real points at infinity. A degree-two real-dense component on a sphere is planar, by intersecting with a plane through three noncollinear points, and hence circular. Therefore the section has one real-dense degree-four noncircular component exhausting the degree, as in A18. It cannot be planar, since the intersection of a real plane and a sphere is a circle, point or empty. Distinct sphere centers give distinct supporting spheres, and two distinct spheres cannot contain the same noncircular real-dense curve. These are precisely the promised distinct nonplanar spherical D_l, each shared by T0 and T_l(lambda), with exactly the designated marks. All statements hold for a single large lambda because the data are finite.

## 6. Degree-band padding and grid tail

For either version, enlarge P0 to P by adding points separately on each T_l until its incidence degree equals r=|S|+2. No additions on T0. For a new point on T_l, exclude all other selected tori, all previous points, and the diameter-one circles through any triple of previous points. These are a finite union of proper algebraic subsets of T_l; its smooth real two-dimensional locus has a nonempty open patch outside them, by irreducibility and real density (A102 §2, or the explicit rotational parametrization). A circle or a distinct torus cannot contain a patch. Adding one point cannot create a bad quadruple except by joining three old points on their unique diameter-one circle, which was excluded. Each step raises exactly the desired selected degree by one and changes no other selected degree; it adds no mark on T0 or its D_l. The padding is finite and legitimate under the problem's only occupancy restriction.

For integer k>=2 take the planar grid S={1,...,4k^2}×{1,...,5k^3}, and L the k^4 distinct lines y=ax+b, 1<=a<=k, 1<=b<=k^3. Each has exactly 4k^2 grid points. The resulting selected degree r=20k^5+2 satisfies r<=32k^5=(4k^2)^(5/2). Hence every D_l survives the cutoff t=r^(2/5) (and any fixed absolute cutoff for large k). The sum of their weights is exactly

    k^4 * 4k^2 = 4k^6 = Omega(r^(6/5)).

This is the classical point-line grid mechanism realized by actual distinct-axis tori, with the no-four constraint and same-degree-band hypothesis fully enforced. The total P size after padding can be O(k^9), so the example does not approach the 27/11 global incidence exponent; it shows that a better *local* exponent cannot be obtained without stronger information than r and t, even after discarding all planar components. In particular the ST term in A30 (4) is not a formal artifact of generic projection.

## 7. Evidence, limits and next problem

The construction is analytic and exact, not a floating-point search. [SharedTorus64.lean](../sims/SharedTorus64.lean) checks eight rational polynomial identities used in (1), the cylinder transformation and the limit calculation, plus two grid arithmetic declarations, with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all ten PASS, standard axioms only. The multiquadratic no-four argument, implicit-function perturbation, curve irreducibility and padding are prose, not formalized. A30's local projection/factor-family rich-tail step and threshold are used only to identify the obstruction; no claim of independent review of its entire global proof.

External priority of this exact incidence embedding is HOLD. The planar mirror cap and sphere cylinder decomposition are explicitly credited to A18; the grid itself is the standard Szemeredi–Trotter lower mechanism. The new theorem is their no-four, same-degree and nonplanar spherical realization, including formula (3). The original restricted MO 519650 exponent remains open. Next: bound how many high-local-tail tori can coexist with only n endpoints and marks, or globally charge planar/spherical section energy using their at-most-two realization maps. Merely decreasing the local tail exponent, including a strategy that removes all planar sections, is ruled out by the construction.

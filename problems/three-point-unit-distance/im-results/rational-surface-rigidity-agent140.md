# All-degree rational rigidity for unit pairs in three dimensions

Agent 140, 2026-12-13, Issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). **Author-level theorem, independent review and external priority pending.** This closes the arbitrary rational-map companion conjecture left by A61, not the original general unit-pair extremum or its acute-triple companion. No original-solution count change.

## 1. Statement and reductions

Let f:R³→R³ be a real rational map, with common nonzero denominator D and numerators of degree at most d (including D). Work on D≠0. If f is not a Euclidean isometry, then its self-exceptional locus

    E = {p : D(p)≠0 and Q_p(X) divides N(p,X)},
    Q_p(X) = |X-p|²-1,
    N(p,X) = sum_i (P_i(X) D(p)-P_i(p) D(X))² - D(X)² D(p)²

has real dimension at most one. Consequently, for every n-element set P in its presentation domain,

    #{unordered {p,q} : |p-q|=|f(p)-f(q)|=1} = O_d(n^(4/3)).

The bound needs no forbidden-circle, field-degree, injectivity, pole-type or generic-rank hypothesis. The exponent is sharp already for a fixed degree-two polynomial map (Section 7). The exceptional-dimension conclusion is sharp by A61's rational twist fixing the axis.

Here |.|² is the real Euclidean squared norm and its bilinear polynomial extension over C, never a Hermitian norm. D and P_i can be reduced by their common gcd. On the original domain a sphere not wholly in the original denominator has a Zariski-dense real regular subset, so its original and reduced exceptional conditions agree; at most deg(D)/2 other sphere centers are vacuous. It suffices to prove the theorem for a reduced presentation and add finitely many original vacuous centers if necessary.

We use three established local companions: [A61 rational rigidity](rational-rigidity-agent61.md), Theorems A and C and Section 4; [A71 reciprocal spherical curves](reciprocal-spherical-curves-agent71.md); and [A140 exceptional-line rigidity](exceptional-line-rigidity-agent140.md). The needed geometric reductions are recalled here. The remaining proof of the curved-surface obstruction is new. All external geometric inputs are standard: the Gauss, Weingarten and Codazzi equations for surfaces, the connection of a conformally scaled metric, and the general-member form of Bertini irreducibility (see Section 7).

If f has generic differential rank <=2, A61 Theorem C already proves dim_R E<=1. Henceforth f is dominant over C and has generic real rank three. In a reduced presentation, if V_R(D) has dimension two, some irreducible real factor h of D has a smooth real point and is absolutely irreducible. Since the numerators have no common factor with D, at least one P_i is nonzero at some smooth real point of h=0, so h does not divide H=sum P_i². The A61 high-norm-pole argument then gives only finitely many exceptional real centers. For clarity, its key proof is that after factoring h out of the cleared sphere condition at the lesser valuation ord_h H<ord_h D, every intersection V(h,Q_p) is contained in the fixed complex curve set V(h,H/h^ord_h H). A nonempty proper intersection contributes a curve component, and each complex affine curve lies on at most two unit spheres with distinct real centers: three noncollinear centers give a real-directed affine line and a nonzero quadratic norm on it, while three collinear centers give inconsistent linear equations. Empty intersections force h restricted to S_p to be a nonzero constant: the affine complex sphere ring has only constant units by total-degree filtration, since its associated graded ring is the domain defined by the rank-three homogeneous norm. Any two real-centered complex unit spheres intersect, so all these constants agree and their Q_p divide one fixed polynomial. Thus only finitely many such p occur, uniformly in degree. In the case still to be considered,

    dim_R V(D) <= 1.                                     (1)

Suppose dim_R E >=2. Dividing N(p,X) by the monic Q_p in X_3 gives finitely many coefficient polynomials of degree <=4d in p. E is their common real zero set minus V(D). If E has real dimension three, all these polynomials vanish identically, so E contains a regular affine line and isometry follows from A140 (indeed a nonisometry has at most one such line and finitely many further centers). Otherwise there is an irreducible complex affine surface M defined over R with a smooth real surface patch W consisting of regular exceptional centers. This follows by real algebraic stratification of the common zero set; an irreducible complex hypersurface with a smooth real two-dimensional patch is conjugation invariant, and the patch is Zariski dense in it. All the cleared exceptional coefficients therefore vanish on M. We may shrink W throughout. Its image under f is locally an immersed real surface: if the maximal tangent rank on W is zero, f is constant on a smaller patch and the unit spheres around it sweep out an open set mapped into a fixed sphere, contradicting generic rank three. If the maximal tangent rank is one, the first-order identity below confines each sphere image to a great circle, also contradicting full rank at a generic point on the sphere. Indeed a nonzero numerator of det Df cannot vanish on infinitely many distinct irreducible Q_p, and the same holds for D. Thus on a nonempty open patch the tangent rank is two, and each S_p has a regular point of full rank. Local immersion allows a smooth unit normal n' to the image surface. The source normal is n.

## 2. First- and second-order tangent constraints

Fix p in W. Let A=Df(p)|_{T_pW}:T_pW → T_{f(p)}f(W), an invertible linear map between the tangent planes, and let G=A^T A be its positive definite metric form. Put g(u)=f(p+u)-f(p) for |u|=1, on its regular domain, so |g|²=1. Write u=u_h+z n, z=u·n, and g=g_h+psi n'. The exceptional identity differentiated along any h tangent to W, holding u fixed, gives

    g·(Df(p+u)-Df(p))h=0.

If h·u=0, the sphere-direction derivative also gives g·Df(p+u)h=0. Subtraction gives g·Ah=0 for h tangent and perpendicular u. In the rank-one case this indeed confines the sphere image to a great circle, since for generic u the line T_pW intersect u^perp is not the kernel of A. In rank two it gives a rational scalar lambda on the sphere, defined away from u_h=0, with

    A^T g = lambda u_h,
    g_h = lambda A G^(-1) u_h,
    lambda² (u_h^T G^(-1) u_h)+psi²=1.              (2)

For the second derivative, take a unit tangent h, a perpendicular unit tangent e, and the source geodesic p(tau) with p(0)=p, p'(0)=h. Write p''(0)=k n, where k=II(h,h) and II is the source second fundamental form. Set b=(f∘p)''(0), B=b·n', and w=A^(-1)b_h, where b_h is its target tangential projection; let L=G(h,h)>0 and C=e·w. At fixed p, B(h,h) is the pullback second fundamental form of the image, and w(h,h) is the difference of the two induced tangent connections. For a meridian point u=t e+z n (t²+z²=1), select a differentiable curve u(tau) on S², u(0)=u, satisfying

    u(tau)·(p(tau)-p)=|p(tau)-p|²/2.

Existence near tau=0 follows by dividing this equation by tau, extending smoothly, and applying the implicit function theorem since h is a nonzero tangent to S² at u. Thus p+u(tau) lies on both unit spheres, so

    g(u(tau))·(f(p(tau))-f(p))=|f(p(tau))-f(p)|²/2.

Divide both equations by tau and differentiate at zero. The first gives h·u'(0)=(1-k z)/2. The second gives 2 Ah·Dg(u)u'(0)+b·g(u)=L. By differentiating (2) along u'(0), using h·u_h=0 at u, the first term equals 2 lambda h·u'(0). Also b·g=lambda C t+B psi. Therefore

    lambda(1-k z+C t)+B psi=L,
    lambda² a² t²+psi²=1,
    a²=e^T G^(-1)e=G(h,h)/det G.                    (3)

The last equality is the elementary two-dimensional cofactor identity (e is a quarter-turn of h). Equations (3) are rational identities on each admissible meridian. A meridian entirely in D=0 may be excluded; there are at most finitely many such meridians because D|S_p is nonzero and the meridians are distinct irreducible complex conics. For every other meridian the rational functions are determined on its dense real regular arc. The same derivation works for either sign of t.

## 3. Rational square lemma and the exhaustive surface dichotomy

**Lemma.** Let k,C,K be real constants. If (1-k z+C t)²+K t² is a square in the real rational function field of t²+z²=1, then either K=0, or C=0 and K=k²-1.

Proof. Complexify and set v=z+i t, so v^(-1)=z-i t. The expression is a Laurent polynomial with exponents between -2 and 2. A rational square root has no finite nonzero poles and pole order at most one at zero and infinity, so it is a Laurent polynomial of exponents -1,0,1. Its being real in the real circle field means it is a real linear combination of 1,z,t. Denote it R and put A0=1-k z+C t. If K≠0, the identity (R-A0)(R+A0)=K t² has two nonzero linear trigonometric factors. The product has pole order two at both zero and infinity and zeros of order two at v=+1 and -1 only. Each factor has pole order one at both ends, hence after multiplication by v is a quadratic polynomial with nonzero constant and leading coefficients. Its two roots are among +1,-1. Either both factors have simple roots at both points and are multiples of t, impossible since A0 has constant coefficient one; or one factor is a multiple of 1+z and the other of 1-z. Comparing their half-difference A0 gives C=0 and the product coefficient K=k²-1. For example, in one ordering R+A0=(1-k)(1+z), R-A0=-(1+k)(1-z), and the other ordering gives the same product. This proves the lemma.

In (3), take chi=lambda a t. Multiplying its linear equation by a t gives a line condition on the unit circle (chi,psi), namely (1-k z+C t) chi+B a t psi=L a t. The identity

    (B a t chi-(1-k z+C t)psi)²
       =(1-k z+C t)²+(B²-L²)a² t²

is obtained by adding the square of the line equation and using chi²+psi²=1. The left side is a rational square; the lemma applies with K=(B²-L²)a².

Let s(h)=|h|², k(h)=II(h,h), B(h) the image pullback second fundamental form, and G(h)=G(h,h) as quadratic forms. At each p either B=+G or B=-G (case I), or B²-G² is a nonzero polynomial in h (case II). In case II it is nonzero for all but finitely many unit h. The lemma gives C(h)=0 and (B²-G²) G/(det G)=k²-1 for these directions. Homogenization and polynomial identity extend this to all tangent vectors:

    C(h)=0,    (B²-G²)G=(det G) s(k²-s²).          (4)

Here C(h)=e·w for unit h, equivalently (J h)·w(h,h) where J is a fixed quarter-turn, a homogeneous cubic. These statements require no analytic square-root choices. Since case II is open, if it occurs anywhere we can work on a smaller patch of case II. Otherwise case I holds throughout, and its sign is locally constant. We rule out both cases for a nonisometry.

## 4. Case II is necessarily conformal, then locally isometric

Assume case II. If at some p the positive quadratic G is not proportional to s, choose a patch where this holds. Both G and s are distinct irreducible polynomials in the two real tangent variables. From (4), G divides one of k-s,k+s, and s divides one of B-G,B+G. Thus

    k=epsilon s+alpha G,  B=delta G+beta s,
    epsilon,delta∈{+1,-1}, alpha beta≠0.

The constants alpha,beta are nonzero since k=±s or B=±G would contradict case II. Substituting and canceling Gs yields

    beta²=2 epsilon (det G) alpha,
    2 delta beta=(det G) alpha².

In particular epsilon alpha>0. The sign epsilon is locally constant, since both eigenvalues of k relative to s have sign epsilon and absolute value >1. For the source shape operator S=-Dn, the offset map p↦p+epsilon n has invertible tangent derivative I-epsilon S=-epsilon alpha G (in orthonormal source frames). Its image therefore contains a smooth two-dimensional patch. By (1), we can choose a p in this patch with the offset point regular for f.

We record a useful normal-pole fact. At any regular pole p+sigma n, sigma=±1, (2) gives g(sigma n)=psi_sigma n' with psi_sigma=±1 (by continuity of the first-order identities). Its tangent derivative of A^T g along u_h directions is a scalar lambda_sigma times the identity: every line direction is an eigendirection by (2), and the derivative is linear. Therefore for every unit h, along the meridian t→0,z→sigma, lambda tends to the same finite lambda_sigma. Equation (3) at that pole gives the quadratic-form identity

    lambda_sigma(s-sigma k)=G-psi_sigma B.            (5)

Apply (5) with sigma=epsilon. The left side is a scalar multiple of G. The right side equals (1-psi_sigma delta)G-psi_sigma beta s, whose s coefficient is nonzero. This contradicts independence. Consequently G=ell² s throughout the case II patch, with ell>0.

The cubic constraint C(h)=0 in (4) makes ell constant. Indeed for a source unit-speed geodesic, the tangential acceleration pulled back by A is w=∇^G_h h-∇^s_h h. Under G=ell² s the connection difference is 2 h(log ell) h-|h|² grad_s log ell. Hence C(h)=-e(log ell) for every unit h and perpendicular e, so the gradient vanishes. The Gauss equations for the two surfaces and the constant metric scaling give

    det B = ell² det k,
    B²-ell² k²=ell²(ell²-1)s²,                  (6)

where the second relation follows directly from (4). Put H=B/ell; then det H=det k and (H-k)(H+k)=(ell²-1)s². If ell≠1, unique factorization and irreducibility of s show H-k and H+k are scalar multiples of s, so both H and k are scalar multiples of s. Their determinant equality forces equality of the squared scalar coefficients, contradicting ell²-1≠0. Thus ell=1 and B=±k. If k vanishes on an open patch the source is planar and A140 excludes it; otherwise shrink and reverse n' if necessary to arrange B=k.

The immersion f|W now has exactly the source first and second fundamental forms. It is the restriction of one rigid motion on a smaller connected patch. One can see this without any global surface theorem: the orthogonal map O_p taking a tangent frame to its Df image and n to n' has zero derivative by the matching Gauss-Weingarten formulas, so it is constant, and f(p)-O_p p is constant. Rigidly align the target so f(p)=p on W. Then A is the identity on tangent planes and n'=n.

## 5. Case II: the only nonidentity meridian branch forces a sphere or plane

If f is not the identity rational map after this alignment, it agrees with the identity on at most finitely many entire regular unit spheres: a nonzero cleared component P_i-X_iD has finite degree and can have only finitely many distinct Q_p factors. Remove these centers and the finitely many sphere denominators. For each remaining p, use the rational function kappa(u_h)=k(J u_h,J u_h)/|u_h|² (the normal curvature of the direction perpendicular to u_h). By (3), with G=s and B=k,

    lambda(1-kappa z)+kappa psi=1,
    lambda²(1-z²)+psi²=1.

There are exactly the following two rational solution branches on the sphere (possibly coinciding at particular points):

    (lambda,psi)=(1,z),
    (lambda,psi)=((1-kappa²)/(1-2 kappa z+kappa²),
                 (2 kappa-(1+kappa²)z)/(1-2 kappa z+kappa²)).    (7)

For kappa not identically zero, eliminate psi and factor the quadratic as (lambda-1)((1-2 kappa z+kappa²)lambda-(1-kappa²))=0; the sphere function field is a domain. The two formulas for psi follow from the line equation. When kappa is identically zero the original equations give lambda=1, psi=±z, exactly the same two branches. The denominators in (7) are not identically zero because kappa depends only on the horizontal direction while z varies along a meridian. The first branch is the identity on the whole sphere and was excluded. The second is therefore the rational map on every remaining sphere.

At a regular normal pole p+sigma n, sigma=±1, take t→0,z→sigma in the second branch for any unit h with k(h)≠sigma. The normal-pole fact gives

    lambda_sigma=(1+sigma k(h))/(1-sigma k(h)).         (8)

The right side is injective in k(h) away from sigma. Since lambda_sigma is independent of direction, k is constant on the unit tangent circle, i.e. the source shape operator is scalar at p. The same conclusion holds if every unit h has k(h)=sigma.

There exists a nonempty open patch with such a regular normal pole. At a point at least one of I-S and I+S is invertible unless the principal curvatures are exactly +1 and -1. Those two distinct constant principal curvatures cannot persist on an open patch: in a principal orthonormal frame Codazzi forces both connection coefficients to vanish, whence intrinsic curvature is zero, whereas Gauss gives -1. Choose a smaller patch with one invertible offset derivative. Its offset image has dimension two and by (1) is not contained in D=0; shrink again to regular offsets. Equation (8) thus makes the source umbilic throughout this patch. Codazzi makes its common principal curvature constant. The patch lies in a plane if it is zero, or in a sphere of positive radius R if nonzero (p+n/k is constant).

The planar case gives a whole exceptional plane, since the polynomial exceptional coefficients vanish on its real open patch and hence on the entire plane; A140 excludes a nonisometry. In the sphere case translate its center to zero. The rational identity f(p)=p on the patch extends to the whole sphere M_R (on its regular domain), as does exceptionality. For q in the nonempty real annulus |R-1|<|q|<R+1, q≠0, its unit sphere meets M_R in a nondegenerate circle with plane p·q=(R²+|q|²-1)/2. For generic q, the circle has a dense regular arc; the exceptional identities make f(q) another unit-sphere center containing this circle. There are exactly two such centers, q and its reflection in the circle plane,

    q or ((R²-1)/|q|²) q.

Their equality can happen only for a tangent degenerate intersection, excluded on the annulus. Rationality forces one of these branches globally: for a coordinate q_i nonzero on an open subset, the product of the two corresponding component differences vanishes rationally; one factor vanishes identically, and on the open subset where the two coordinates differ that branch determines the entire vector. The second branch cannot agree with f(p)=p on |p|²=R² since R²-1≠R². The first is identity. This contradiction excludes case II for a nonisometry.

## 6. Case I: image sphere and a divisor-dimension obstruction

On a case I patch B=delta G, delta=±1. The image shape operator is delta times the identity. Its center f(p)+delta n' is constant by Weingarten, so translate the target to make it zero. Thus g=f|M is a dominant rational map from the irreducible source surface M to the complex unit sphere |g|²=1, and f is dominant in three dimensions. We prove that M must itself be a plane or a sphere, and that in the spherical case g is a projective linear map on the projective sphere. This argument also handles the possible nonconformal source metric and singular normal offsets in case I.

Work over C. On M consider the two rational projective maps

    a(p)=[|p|²:p_1:p_2:p_3:1] in P^4,
    b(p)=[g_1(p):g_2(p):g_3(p):1] in P^3.

Take the normalization Y of the projective graph closure of (a,b). It is an irreducible normal projective surface with morphisms a,b, and contains an open subset isomorphic to a dense smooth affine open U of M where g is regular, since a embeds the affine source. Both morphisms have two-dimensional images; their pulled-back hyperplane systems have no base points. Denote their line bundles by L_a,L_b and their coordinate-section spaces by W_a,W_b (dimensions <=5 and 4 respectively, the latter exactly 4 by dominance).

For generic complex q in the presentation domain of f, use the two hyperplanes

    H_q: a_0-2 q·a_vec+(|q|²-1)a_4=0,
    K_q: -2 f(q)·b_vec+|f(q)|² b_4=0.              (9)

The second hyperplane is a general member of the dual P³ as q varies: f is dominant, and the rational map t↦[-2t:|t|²] to hyperplane coefficients is dominant (for plane a·y=b with |a|² b≠0, take t=2b a/|a|²). Bertini irreducibility for a basepoint-free linear system with image dimension at least two implies the general pulled-back K_q divisor is irreducible; generic smoothness on U gives multiplicity one. The H_q hyperplanes, although a three-parameter subfamily in the dual P⁴, span the full coefficient space because 1,q_i,|q|²-1 are independent polynomial functions of q. Thus for generic q their pulled-back divisor is nonzero and avoids containing every one of the finitely many boundary divisors Y minus U: for each such boundary component its image is nonempty, and the condition of containing it is proper since the family spans. The same holds for K_q by its dominance. The H_q divisor is nonempty because a(Y) is a positive-dimensional projective variety and must meet a hyperplane not containing it. Its restriction to U is generically reduced (indeed smooth): the critical pairs (p,q) have |p-q|²=1 and q-p perpendicular to the two-dimensional complex tangent plane to M at p. The perpendicular line admits at most two vectors of squared norm one (none if isotropic). Thus this critical-pair locus has dimension at most two, and generic q avoids its projection. All divisor components meet U, so the whole divisor has multiplicity one along each component.

On U, the exceptional coefficient identities on M imply H_q(a(p))=0 => K_q(b(p))=0, since |g(p)|²=1 and |g(p)-f(q)|²=1. This implication is algebraic on the complex surface: it is not restricted to the real patch. Therefore the nonempty reduced divisor of a^*H_q is contained in the irreducible reduced divisor of b^*K_q, and they coincide as effective divisors on Y. On a normal variety equality of Weil divisors of Cartier divisors is equality as Cartier divisors. Fix one generic q to identify L_a with L_b. For every other generic q the two sections, having equal divisors, differ by a nonzero scalar, because a rational function on a normal projective irreducible variety with no zeros/poles in codimension one is an everywhere invertible regular function and hence constant. It follows that W_a⊆W_b: generic H_q span W_a, so dim W_a<=4. Hence there is a nontrivial linear relation on M of the form

    alpha |p|²+beta·p+gamma=0.

Take real or imaginary parts to obtain a nonzero real relation. Since M is an irreducible surface with smooth real two-dimensional patch, this relation makes M a plane (alpha=0) or a real sphere of positive radius (alpha≠0). A plane is impossible for a nonisometry by A140 as before.

Translate the source sphere center to zero and write its radius R>0. Then W_a has dimension exactly four, generated by p_1,p_2,p_3,1, and W_a=W_b under the line-bundle identification. Consequently b is induced on the projective sphere by an invertible projective linear transformation T of P³, i.e.

    g(p)=(A_0 p+b_0)/(c·p+e_0),
    T=[[A_0,b_0],[c^T,e_0]].

T may be taken real: conjugation gives the same transformation on the Zariski-dense real sphere; the difference projectivity fixes every point of the irreducible projective quadric, which spans P³, so it is scalar (its fixed points lie in a finite union of projectivized eigenspaces). Scale T to be real. With J_R=diag(1,1,1,-R²), the quadric identity gives T^T J_1 T=mu J_R, mu≠0. For two source sphere points p,p' with nonzero denominators l(p)=c·p+e_0, l(p'), polarization yields

    |g(p)-g(p')|² = mu |p-p'|²/(l(p)l(p')).        (10)

Every generic real p on M is exceptional. Its complex intersection M∩S_p is the plane section p·p'=R²-1/2, a nonempty affine complex conic spanning that plane. This includes R=1/2, where it is two distinct isotropic lines; it follows by orthonormal real coordinates in the plane giving x²+y²=1-1/(4R²). Generic p avoids any component wholly in D=0 or l=0: these fixed denominator intersections with M have finitely many curve components, each lying on at most two unit spheres with real centers (the three-center argument in Section 1). Thus (10) applies on a dense subset of every component. Since both distances are one, l(p')=mu/l(p) is constant on the entire conic. Its affine span is the plane with normal p, so c is parallel to p. Varying generic real p on the sphere forces c=0. Then e_0≠0 and (10) gives mu=e_0². The matrix identity gives A_0^T A_0=mu I, A_0^T b_0=0, b_0^T b_0-e_0²=-mu R². Thus b_0=0, R=1, and g is an orthogonal map on M.

Align the target by that orthogonal map. Then f(p)=p for regular p on M, and the sphere-center argument in Section 5 with R=1 gives f(q)=q or 0 on an open annulus. Rationality and f|M=identity force f(q)=q globally. This excludes case I and finishes the contradiction to dim_R E>=2.

## 7. Incidence consequence, sharpness, dependencies and checks

The exceptional coefficient polynomials have bounded complexity in d, so a real dimension-at-most-one exceptional locus has O_d(n) incident unit edges by A61 Section 4. For completeness, bounded-complexity real analytic semialgebraic cell decomposition gives O_d(1) analytic arcs and points. Each real unit sphere meets them in O_d(1) points except when it contains an entire arc; each arc lies in at most two distinct real-centered unit spheres, by the three-center obstruction. Count those exceptional spheres trivially. For all other vertices, the cleared preserved-distance condition is a proper degree-at-most-2d polynomial section on the source unit sphere. The marks are reciprocal, so A71's crossing-lemma theorem gives O_d(n^(4/3)). This is the same incidence assembly as A61; the new result is the unconditional rational exceptional-locus theorem.

Sharpness in the unrestricted preserved-unit setting: the fixed nonisometric quadratic map f(x,y,z)=(x,y,z+xy) fixes the union of the planes x=0 and y=0 pointwise. Start with the planar grid (u,v), 1<=u<=m, 1<=v<=2m², and lines v=a u+b with 1<=a<=m, 1<=b<=m². There are 2m³ points, m³ lines and m⁴ incidences. Use w=u/(10m), Y=1/4+v/(100m²), z=a/(20m), B=1/4+b/(100m²). The line condition is Y=2zw+B. Embed point labels as (0,sqrt(Y-w²),w) and line labels as (sqrt(1-z²-B),0,z). All radicands are positive and all labels are distinct. Their squared cross distance is 1+Y-B-2zw, exactly one for every incidence. Thus f preserves at least m⁴ unit pairs on 3m³ points, proving the exponent 4/3 is optimal for the unrestricted theorem. This example does not claim the no-four-circle restriction or a new extremal lower bound for MO 519650.

Standard algebraic-geometry input: Bertini irreducibility for a mobile linear system whose rational map has image dimension >=2, for example Appendix Theorem 10.1.14 of the linked text (https://max.lieblich.us/wp-content/uploads/2021/09/reconstructionweb.pdf), or the morphism version cited in Theorem 2.3 of *Monodromy of projections of hypersurfaces* (https://doi.org/10.1007/s10231-021-01132-3). We use the theorem over C on a normal projective graph and verify separately reduction and all boundary components, rather than assuming an arbitrary restricted family of source hyperplanes satisfies Bertini. The standard differential-geometry formulas used are the Gauss-Codazzi-Weingarten equations and the Levi-Civita connection under conformal scaling.

[Lean rational scalar checks](../sims/RationalSurface140.lean): eleven declarations, checked locally under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These verify the meridian discriminant, square factor, nonconformal expansion, alternate-branch identities and factor, pole-ratio injectivity, conformal determinant cancellation and other sphere-center algebra over Rat. The real rational circle factorization, divisor argument and differential geometry remain prose, not full formal verification. The earlier line lemma is independently scalar-checked in ExceptionalLine140.lean.

Scoped novelty and independent review remain HOLD. This extends A71 finite-polynomial rigidity and A61's pole, low-rank, layer and radial results to every fixed-degree real rational self-map of R³. It does not assert a general two-different-map theorem, a result in arbitrary target dimension, or an unconditional bound on the same-field unit-distance problem. The latter still entails the balanced planar point-circle incidence gap by A13's lift. The original restricted U,A,F,G exponents and solution count do not change.

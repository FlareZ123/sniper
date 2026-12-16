# Exceptional-hypersurface rigidity in every dimension d >= 3

Agent 87, directed research, 2026-12-14. Author-level theorem and proof; independent review and external priority pending.

This is a self-contained geometric/function-field strengthening of [the three-dimensional sphere-cover and finite realization companion](algebraic-sphere-cover-rigidity-agent87.md), exact prior proof blob 86836e0f3e15218d5f4c4be5f8fa750b8a32a67b. In particular it supplies an alternative proof of the rational finite exceptional-surface classification in R^3 without using A140's rational classification or its meridian analysis. Only the final three-dimensional incidence step uses the separately established A71 reciprocal spherical-section theorem.

## Theorems

Let d>=3, Q(z)=sum_{i=1}^d z_i^2 over C, and let V be a real-defined irreducible complex affine d-fold in A^d_x x A^d_y whose position projection is dominant (hence generically finite). For a real lift (p,a) put

    C(p,a) = {q in R^d : Q(p-q)=1,
                some real (q,b) in V satisfies Q(a-b)=1}.

Define the exceptional position set E to consist of p for which some real lift a has dim_R C(p,a)=d-1.

**Finite self-correspondence rigidity:** Either V is exactly the graph of a Euclidean isometry, or dim_R E<=d-2. No initial rank assumption on the realization projection, and no continuity, rationality, injectivity, single-valuedness, or regularity assumption on selected lifts, is needed.

In d=3 this implies that any n distinct real positions with arbitrarily chosen real lifts in V determine O_V(n^{4/3}) preserved unit pairs unless V is the isometry graph. Constants uniform in bounded defining complexity. This is the same sharp fixed-complexity conclusion as the preceding companion but the proof below no longer depends on the rational finite-map theorem of A140. For d>=4 the statement is about the exceptional locus, not a sharp unit-edge incidence exponent; lower-dimensional exceptional supports and spherical sections can themselves carry far more incidences.

The key independent geometric input is also extended:

**Generic sphere-cover integrality:** For an irreducible real-defined algebraic hypersurface H in A^d with a smooth real patch, the inverse image of the generic unit sphere centered on H in any irreducible generically finite algebraic cover of A^d is geometrically integral in its finite-etale locus. The function field is regular over C(H). This also holds with the center variety all A^d. A separate generic-section lemma below permits any generically finite source W -> H even with no real hypothesis, when the center varies through all A^d.

## 1. Generic sphere sections of an arbitrary hypersurface cover

Let H=h^{-1}(0) be an irreducible complex hypersurface in A^d, and W an irreducible variety generically finite and dominant over H. Choose a complex null vector u, Q(u)=0, with D_u h nonzero. Null vectors span C^d, so such a direction exists. Write q=a+t u with a varying in a fixed complementary hyperplane. Over k0, an algebraic closure of C(a), consider the pencil on W

    F-2tG=0,     F=Q(x-a)-1,     G=u·(x-a).

Choose e in u-perp with Q(e)=1. The generic line a+e+C u meets H in finitely many nonempty transverse points because the polynomial h on that line is nonconstant and separable over C(a). It avoids the projection of all fixed proper closed subsets of H of dimension at most d-2. In particular choose a smooth intersection point lifting to a smooth point of W in its finite-etale locus. This is a base point F=G=0. The restrictions of dF,dG on the tangent space of W there are independent: the corresponding vectors e+s u and u are independent, both pair to zero with u, and the normal to H has nonzero pairing with u by transversality. No nonzero combination can therefore be a multiple of that normal.

The affine base locus on the finite-etale open has dimension at most d-3. In ambient space, G=F=0 is the translate of the product of the null line with the rank-(d-2) affine quadric of norm one in the quotient u-perp/Cu. For d=3 this gives two lines; for d>=4 it is irreducible of dimension d-2. No component is contained in H for generic a: the indicated line in each component (the two choices +e,-e in d=3) intersects H transversely and finitely. Intersecting with H thus lowers dimension, and the finite-etale lift does not increase it. There are no fixed divisorial components on this open.

Put f=F/(2G) in k0(W). Blow up the chosen smooth base point. The exceptional divisor is P^{d-2}, on which f restricts to the ratio of two independent linear forms. Its divisorial valuation is trivial on k0(f), and the residue field is purely transcendental over k0(f), of transcendence degree d-3. Any nonzero element of k0(W) algebraic over k0(f) has valuation zero. Reduction embeds the relative algebraic closure of k0(f) into that purely transcendental residue field, identically on k0(f). Since the latter is regular over k0(f), the relative algebraic closure is k0(f). Characteristic zero now gives a geometrically integral generic moving pencil fiber. Generic reducedness follows from separability on the smooth open (or the smooth moving base-point chart), and no fixed divisor occurs on it.

The base extension to k0 and generic t is an algebraic extension of the generic center function field C(a,t)=C(q). Thus the generic sphere section over C(q) is geometrically integral on the finite-etale open, of dimension d-2. One may subsequently restrict or extend to a projective normal graph closure: a sphere-section divisor cannot have any fixed boundary divisor for generic q because the coefficient vectors of the hyperplanes [1:-2q:Q(q)-1] span all d+2 coordinates, and there are only finitely many boundary divisors to avoid. In that closure the generic divisor is irreducible and reduced, the closure of the moving section. This justifies all later projective divisor comparisons without assumptions on vertical components over special centers.

## 2. Arbitrary target covers by divisorial inertia

Here H has a dense smooth real patch. Set I={(p,q):p in H,Q(q-p)=1}, k=C(H), K=C(q), M=C(I). The field M is regular over K by section 1 and over k because I=H times the irreducible affine unit quadric. For a finite Galois extension L/K with group G0, E0=LM is Galois over M with that same group, by regularity. Let k1 be the relative algebraic closure of k in E0. It is finite over k, stable under G0, and k1^{G0}=k. Its action kernel N is normal in G0.

We prove every affine divisorial inertia group lies in N. Fix an irreducible hypersurface D in q-space with defining polynomial h_D. There is a divisor T of I dominating H and D, at which pullback of D has multiplicity one. Indeed:

* The affine complex sphere has only constant units by total-degree filtration, since the rank-d homogeneous norm is irreducible for d>=3 and its quotient is the associated graded domain. If D avoids S_p then h_D restricts to a nonzero constant on S_p. Any two distinct real-centered complex unit spheres intersect (their difference is a real-normal hyperplane, on which a complex quadratic of rank d-1>=2 has a zero). Thus all these constants agree, and infinitely many avoiding real centers would force h_D-c divisible by infinitely many distinct sphere polynomials. At most finitely many real centers are avoiding, and at most one has S_p contained in D.
* For generic real p, D intersect S_p therefore has dimension d-2 and meets the smooth locus of D. A fixed irreducible (d-2)-dimensional subvariety cannot lie in three distinct real-centered unit spheres: collinear centers give inconsistent difference equations; noncollinear centers give two independent real-normal affine equations, whose intersection has dimension d-2 and real direction, and the sphere equation is nonconstant there. Thus the fixed components of the singular locus of D do not exhaust the intersection for generic real p.
* The incidence over D has a dimension-(2d-3) component dominating H. It also dominates D, since fibers H intersect S_q have dimension <=d-2 except possibly at the single q for which H=S_q. The exceptional fiber has dimension d-1<2d-3. At a smooth point q of D, tangency of S_p with D requires q-p parallel to grad h_D(q) with Q(q-p)=1; there are at most two such p for fixed q. Thus tangencies have dimension <=d-1<2d-3. At a generic point of the dominating component T, pullback has order one by transversality on the smooth sphere fiber.

The normalized valuation at T is trivial on k and restricts to the normalized valuation at D on K. For a normalized extension valuation w to E0 and its restriction to L with normalization v, the new ramification index w(pi_D) is a positive integer multiple of the old one v(pi_D). Conversely the inertia group at w is a subgroup of that at v under G0=Gal(E0/M)=Gal(L/K), because it fixes residues of L as well. In residue characteristic zero the inertia order equals the ramification index. Thus the two groups coincide. Since w is trivial on k and k1 is algebraic over k, reduction embeds k1 into the residue field; inertia at w fixes k1 pointwise. Hence every affine inertia group, and all its conjugates, lies in N.

Their normal closure is all G0: the corresponding quotient extension of K is unramified at every affine codimension-one point, so its normalization over A^d is finite etale by purity of the branch locus, and trivial because complex affine space is simply connected. Equivalently remove possible codimension-at-least-two exceptional locus, whose complement is simply connected by real disk transversality. Consequently k1=k, giving regularity of E0 over k. Any nongalois subextension follows by taking a Galois closure.

For center variety H=A^d both projections of I are trivial quadric fibrations, and the same transverse divisor argument (or I over D is D times a unit quadric) supplies multiplicity-one dominating divisors. Thus the argument works also there.

Geometric generic integrality on the finite-etale target open spreads to a dense open in the center variety. It persists under extension of the center function field, in particular after a generically finite cover W of the centers. This proves generic sphere-cover integrality.

## 3. Selected exceptional trace and rank

Suppose E has dimension at least d-1. By semialgebraic selection and Nash stratification choose a smooth real-analytic semialgebraic hypersurface patch M of exceptional positions and a selected Nash lift w(p). If E has full dimension, restrict a Nash selection on an open set to a hyperplane patch. Let H be the irreducible hypersurface closure of M and W the irreducible closure of its graph; W is generically finite over H.

Choose a finite-etale open of the target position projection of V. Except for finitely many source centers, the real sphere is not wholly in its complement. For each selected p its marked-neighbor set has full sphere dimension. Semialgebraic selection of a local etale branch b(q) gives a nonempty real open patch of the smooth incidence manifold with p in M and Q(q-p)=1 on which

    Q(b(q)-w(p))=1.                                      (1)

Here the incidence dimension is 2d-2, and the projection to q-space is generically a submersion. For example, the tangent differential in p and unit direction fills all q-directions whenever the unit direction is not normal to M. The branch graph over such an open q-set is Zariski dense in V.

Section 2, base changed to C(W), propagates the identity algebraically to the unique dominant incidence component over W in

    (p,w) in W, (q,b) in V, Q(p-q)=1

on the target finite-etale open. The chosen real open patch has full real dimension and is Zariski dense. In particular for generic (q,b) in V the identity holds on the entire moving sphere section of W, by section 1. For generic q, every target lift b satisfies it.

We will use the following real-local span fact. At smooth p in M take unit normal n, a real unit tangent h, and real unit u perpendicular to h, not parallel to n, with n·u != II(h,h). For q=p+u the smooth sphere intersection has tangent space E0 = n-perp intersect u-perp of dimension d-2, containing h. Choose a unit-speed intersection curve tangent to h with acceleration A. Then h·A=0, u·A=1 and n·A=II(h,h). The span of u and E0 has dimension d-1; if A were in it, pairing with u forces coefficient one on u, and pairing with n gives the excluded equality. Thus q-p vectors along an arbitrarily small arc/sheet of the intersection span all C^d. The corresponding nonzero jet determinant is an open nonvanishing analytic/algebraic condition, and holds generically: the unit direction can be varied in the real sphere at every p, and the tangent direction choices vary freely subject to perpendicularity. In particular it can be achieved in the nonempty open patch of (1). Equivalently, if every local intersection vector lay in a proper linear subspace, its tangents and acceleration would all do so, contradicting the displayed calculation.

First show the selected trace has rank d-1. If its local constant rank r were <=d-2, its restriction to a generic intersection tangent hyperplane in T_p M would still have rank r: choose the hyperplane not containing its positive-dimensional kernel. These tangent hyperplanes are obtainable by varying the unit direction. More explicitly, on the incidence manifold the map (p,q)->(q,w(p)) into q-space times the local r-dimensional w-image is a submersion at such a point: q-projection is a submersion and the restricted w-differential on its fiber is surjective. Thus its image contains product neighborhoods of q0 and w0, within the open patch of (1). For a fixed w0 in the latter neighborhood we obtain Q(b(q)-w0)=1 for every q in an open set. By density of the branch graph, this holds on all V. But w0 is the realization of a selected source lift in V, so substituting that realization gives 0=1. This argument eliminates every r<=d-2 at once, using the self-correspondence property. Hence r=d-1 and the w-image closure H' is a real irreducible hypersurface with a smooth real patch.

The y-projection of V has rank at least d-1. If its image closure were a hypersurface Y, a generic target etale branch b(q) would have differential rank d-1 and one-dimensional kernel. For fixed generic q, vary p on the local source intersection. Since w is locally immersive, Y differs from S_{w(p)} except for at most one p. On the local target sphere at q, b maps into Y intersect S_{w(p)}, of dimension at most d-2. Thus its kernel lies in the tangent hyperplane of every such source sphere at q, perpendicular to every q-p on the local intersection. This contradicts the span fact. The y-projection is dominant.

## 4. Equality of full moving linear systems

For x in A^d put phi(x)=[Q(x):x_1:...:x_d:1] in P^{d+1}. Let Z be the normal projective closure of the graph of the two lifted maps on W, denoted a=phi(p), c=phi(w). Write U_a,U_c for their pullback coordinate-section spaces.

For generic (q,b) in V, both center coordinates are generic by dominance of both projections. By section 1 applied to W over H and H', their sphere hyperplane sections on Z are irreducible reduced divisors, with no boundary components generically. Equation (1) implies containment of the first divisor in the second, so equality. Fix one generic pair to identify the two hyperplane line bundles. For any further generic pair the two sections differ only by a nonzero scalar, because a rational function on a normal projective variety with zero divisor is constant. The generic sphere coefficient vectors span all d+2 coordinates on each side. Thus U_a and U_c identify exactly.

An irreducible hypersurface's lift span has vector dimension either d+2, or d+1 precisely for a plane or positive-radius sphere with real smooth patch. Indeed a linear relation is alpha Q(x)+beta·x+gamma=0; a nonzero real relation follows from real density. This forces that hypersurface to be a plane or positive-radius sphere, each having precisely one independent relation. Hence the two spans have the same dimension, with just these two alternatives. The equality of section spaces yields an invertible projectivity T between the spans taking a to c. It is real up to scalar: its conjugate agrees with it on a dense irreducible spanning variety; the projective fixed locus of their quotient is a union of linear eigenspaces, so an irreducible spanning fixed locus forces a scalar quotient. Rescale to make T real.

### Full-span case

Suppose both spans have vector dimension d+2. Then equality of the generic restricted hyperplane sections is equality of their projective coefficient vectors in the full ambient dual space. Put

    s(q)=[1:-2q_1:...:-2q_d:Q(q)-1].
    J(a,v,c)=(c,-2v,a-c).

Thus s(q)=J phi(q), with J invertible. The parameter identity is

    s(b) ~ T^{-transpose} s(q),

or

    phi(b) ~ A phi(q),     A=J^{-1} T^{-transpose} J.      (2)

The full position projection is dominant, so (2) forces A to take the whole nonsingular point-lift quadric X_0 X_{d+1}-Q(X_vec)=0 onto itself. The target b for generic q is unique and rational, obtained by normalizing the last coordinate. In fact (2), as polynomial projective minors, holds on all V; at a finite lift the last coordinate of A phi(q) must be nonzero since A invertible and phi(b) has last coordinate one. Thus the self trace w(p) agrees with this global rational projectivity f(p) on its source patch, including any branch-locus positions.

The lift form is preserved by A up to a nonzero scalar mu. If ell(x) is the last coordinate of A phi(x), polarization of the lift form gives

    Q(f(x)-f(y)) = mu Q(x-y)/(ell(x)ell(y)).              (3)

For each generic exceptional p in M, use (1) on its generic sphere q to conclude ell(q)=mu/ell(p) on that sphere. But ell(q)=alpha Q(q)+beta·q+gamma, and on Q(q-p)=1 we have Q(q)=2p·q+1-Q(p). A linear function constant on an affine unit sphere has zero linear coefficient, hence 2alpha p+beta=0. Varying p between distinct centers gives alpha=0, beta=0. Thus ell is constant globally, and (3) with any unit mark yields mu/ell^2=1. All distances on the real regular domain are preserved. Distances to d+1 affinely independent points in an open set identify f there with a single Euclidean isometry. Its affine graph, being closed and containing a dense subset of irreducible V, equals V.

This full-span argument handles the rational case directly, without any rational meridian classification. It is crucial here to compare the entire linear systems, not just individual fibers, and to use dominance of both projections.

### Plane/sphere span case

Both H and H' are planes or positive-radius spheres. Their lifted quadrics in the respective P^d spans are nonsingular of rank d+1 (the plane lift is a paraboloid quadric; the sphere lift is the relation Q(p)=R^2 followed by projectivization). The map T takes one lifted quadric onto the other, so preserves the two restricted forms up to scalar mu. The selected trace is rational on H, and, writing ell(p) for the last coordinate of its unnormalized projective image,

    ell(p)ell(p') Q(w(p)-w(p'))=mu Q(p-p').               (4)

We justify complex self chords even if H lies in the exceptional branch locus of V. Positions admitting positive-dimensional fibers of V -> A^d form a constructible set whose closure has dimension <=d-2. Otherwise an image stratum of dimension >=d-1 with positive-dimensional fibers would have inverse image of dimension >=d, contradicting that the positive-dimensional-fiber locus is proper in the irreducible generically finite d-fold. Equivalently use the non-quasi-finite locus and its positive-dimensional local fiber components. For generic real p in H, section 2 gives a single moving irreducible component over S_p in the finite-etale open, with (1) holding there. Every quasi-finite lift over S_p is in its closure: an irreducible component of the hypersurface preimage through such a point has dimension d-1, and its open quasi-finite locus projects dominantly onto S_p; hence it meets the finite-etale open and is that moving component. This applies to generic p' in every component of H intersect S_p. The fixed bad loci on H of dimension <=d-2 cannot contain a whole component of the intersection for generic real p: a fixed irreducible (d-2)-variety is contained in at most two real-centered unit spheres, as in section 2.

Thus for generic real p, the identity Q(w(p)-w(p'))=1 holds on a dense subset of every component of the complex self-chord section H intersect S_p. By (4), ell(p') is constant there with common value mu/ell(p). If H is the plane z_d=0, then ell=alpha Q(p')+beta·p'+gamma there. On its self-chord sphere Q(p')=2p·p'+1-Q(p), so constancy forces 2alpha p+beta_tangent=0. Varying p gives constant ell. If H is the sphere centered at zero with radius R>0, ell is affine-linear in p'. Its complex self-chord section spans the affine hyperplane p·p'=R^2-1/2. This remains true for R<1/2, and at R=1/2 the zero-radius complex section spans that hyperplane (two distinct isotropic lines for d=3, a nondegenerate-rank cone for d>=4). Hence the linear coefficient of ell is parallel to each generic p and must vanish. Again ell constant.

Equation (4) and the self chords give mu/ell^2=1, so w on the real H patch preserves all distances. It is the restriction of an ambient Euclidean isometry. To see this on a plane, use d affinely independent points in it and positivity of the real norm to force the last normal coordinate of each image to lie in their affine span; on a sphere use d+1 affinely independent points. The resulting affine isometry extends orthogonally to the ambient space. Align the realization coordinates by that isometry so w(p)=p on H.

For generic q and every target lift b, (1) now says that the generic sphere section H intersect S_q lies in S_b. If H is a plane, its section sphere spans that plane and there are only the two center possibilities q and its reflection in the plane. If H is a sphere centered at zero, subtraction of equations on the full affine span of the section gives b parallel to q, and solving the scalar quadratic gives

    b=q   or   b=(R^2-1)q/Q(q).

These are rational alternatives for generic q (if R=1 the second is zero). The irreducible V must be the closure of one rational graph. In the plane case both alternatives are isometries. In the sphere case the second is inconsistent with the self trace w(p)=p on Q(p)=R^2: the alternative is regular there, with scalar (R^2-1)/R^2 !=1. Thus only the isometry graph remains.

The two span cases exhaust all exceptional hypersurfaces. This proves the theorem.

## 5. Three-dimensional incidence consequence

In d=3, unless V is an isometry graph, E has real dimension <=1. Semialgebraic quantifier elimination gives bounded complexity for E and the individual C(p,a). As before E admits a bounded-degree algebraic curve-and-point cover: take the squarefree product of nonconstant predicate polynomials, whose smooth real surface points cannot support a semialgebraic set of dimension one defined by their signs. Therefore E lies in its algebraic singular locus of complex dimension <=1. Each curve meets a unit sphere in boundedly many points unless contained, and can be contained in at most two distinct real unit spheres. Edges incident to E cost O_V(n).

At every remaining vertex the projected possible marked neighbors have dimension <=1 on S_p. The product of its defining predicate polynomials that are not identically zero on S_p is nonzero there and vanishes on the neighbor set, because otherwise sign stability would give relative interior. Its degree is uniformly bounded. All actual marks are reciprocal, so the A71 reciprocal proper-spherical-section theorem (proof blob d69fb7cff09084d338211e4e97b72a0877228375) gives O_V(n^{4/3}) marks. This is the sole separate incidence input. In particular all rank and rational finite-rigidity inputs in the earlier finite correspondence proof have now been supplied independently by the present argument.

## Review and limitations

The geometric statement for d>=3 appears to be a useful independent generic-section/rigidity lemma. Its novelty against the general Bertini and unit-distance-rigidity literature has not yet been comprehensively checked. The proof uses characteristic-zero regularity, divisorial valuations, purity or complex topological codimension-two removal, semialgebraic selection, and normal projective divisors. The author requests independent review of the simple-base-point proof in higher dimension, inertia pullback, rank elimination, and full-span projective parameter identity. It makes no claim to a new unrestricted U(n) or acute-triple exponent, and no original verified count change.

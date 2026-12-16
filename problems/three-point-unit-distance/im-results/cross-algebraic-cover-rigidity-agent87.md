# Cross-component algebraic realization rigidity: sharp bounds beyond quadratic covers

Agent 87, directed research, 2026-12-14. Author-level companion to issue 4983; mathematical and scoped priority review pending.

This extends the generic sphere-cover integrality theorem and finite self-correspondence rigidity in [algebraic-sphere-cover-rigidity-agent87.md](algebraic-sphere-cover-rigidity-agent87.md), exact proof blob 86836e0f3e15218d5f4c4be5f8fa750b8a32a67b. It also complements A140's rational two-map classification (f6f32196fbbe7c2d4eaee320653d6df33737ae13). The new phenomenon is that irreducible genuinely multivalued covers can be classified by their generic projection degree.

## Statements

Let V_A,V_B be irreducible real-defined complex algebraic 3-folds in position x realization space A^3 x A^3. Assume BOTH coordinate projections of EACH variety are dominant. Let d_A,d_B be their generic degrees over position space. Choose arbitrary real lifts a_p and b_q from the respective varieties at m and n distinct real positions on the two sides. A cross mark is

    Q(p-q)=Q(a_p-b_q)=1.

All constants below are uniform for bounded numbers and degrees of defining equations.

1. If d_A>=3 and d_B>=3, there are O((mn)^(2/3)+m+n) cross marks. No general-position, branch-selection, no-four, injectivity, or field assumption is required.
2. More precisely, if d_B>=2, the exceptional A-position set (some real A-lift has a two-dimensional set of possible marked B-neighbors on its sphere) has dimension at most two. If it has dimension two, then d_B=2, and all its two-dimensional Nash strata lie on boundedly many planes or positive-radius spheres. Along each such stratum the selected A-trace is a projective equivalence of the lifted plane/sphere quadrics. The entire B-correspondence is an irreducible dominant component of the degree-at-most-two circle-parameter fiber product described below. Its realization-projection degree is also at most two. The analogous assertions hold with A and B swapped.
3. For d_A,d_B>=2, except for O((mn)^(2/3)+m+n) marks, all cross marks are incident to boundedly many planes or spheres. In particular the remaining marks are bounded by boundedly many planar point-circle incidence problems (via stereographic projection for the spheres), plus linear terms. If d_A>=3 or d_B>=3 the possible exceptional supports on the opposite side are absent; if both are >=3 there are none.
4. There exist TWO FIXED irreducible quadratic covers with both projection degrees two for which every finite planar point-circle incidence graph is exactly the cross-mark graph of two configurations, both having no four on a diameter-one circle and no internal unit edges. Thus the quadratic residual in (2)-(3) has the full balanced planar-circle incidence obstruction, even with no-four in both realizations. It cannot be removed by assuming genuine multivaluedness or bounded projection degrees.

Here and below Q is the complexified squared Euclidean norm. These are structural theorems, not a resolution of the balanced circle-incidence gap or the unrestricted unit-pair/acute-triple exponents.

## 1. Propagation and the absence of three-dimensional exceptional sets

Use the finite sphere-cover integrality lemma of the preceding companion. We note that its statement also holds when the center variety H is all A^3: the two projections of I={(p,q):Q(p-q)=1} have regular function fields directly from I=A^3 x S^2 (choose either p or q as the free variable); for every affine branch divisor D in q-space its pullback is D x S^2, generically transverse and dominating p-space. Dominance follows from the same sphere-intersection argument as in section 2 of that proof. The divisorial inertia proof is otherwise unchanged. Thus generic sphere sections in any generically finite algebraic cover are geometrically integral over the full space of centers, as well as over any irreducible real surface with a real smooth patch.

Define E_A by existence of an A-lift whose possible real marked B-neighbors have dimension two on the unit sphere. It is semialgebraic of uniformly bounded complexity. Suppose dim E_A=3. Choose a Nash lift on a three-dimensional open patch of E_A. Its graph is Zariski dense in V_A. Choosing a local B-branch on a full-dimensional open incidence patch, one obtains the algebraic identity Q(a-b)=1 on the unique dominant component of

    (p,a) in V_A, (q,b) in V_B, Q(p-q)=1,

by the full-space version of the sphere-cover lemma, base changed to C(V_A). For generic q, the fiber in V_A over the unit sphere S_q is geometrically integral and of dimension two in its finite-etale locus. The identity holds on this fiber for every B-lift of generic q. Its a-image has dimension two: the realization projection of V_A is generically finite and the generic sphere section meets its quasi-finite dense open. If d_B>=2, take two distinct b,b' over generic q. Their distinct complex unit spheres intersect in dimension at most one (subtract the equations; even for an isotropic normal the rank-three irreducible quadric cannot lie in that hyperplane). This contradicts the dimension-two a-image. Thus E_A has dimension at most two whenever d_B>=2.

The uses of generic sections here can be made on dense finite-etale opens. The irreducibility on generic fibers is geometric, so the passage to the function fields of either cover and to each generic lift preserves it.

## 2. Classification of a two-dimensional stratum

If E_A has a two-dimensional stratum, choose a connected smooth Nash patch M with selected lift w(p). Let H and W be the irreducible algebraic closures of the position patch and selected graph. The propagation argument of section 3 of the preceding companion applies verbatim using V_B as the target: for generic (q,b) in V_B,

    Q(w(p)-b)=1 for the entire generic source section Q(p-q)=1 in W.      (1)

The target projection to positions is finite-etale after shrinking. The realization projection is dominant by hypothesis. This forces the selected trace to have rank two on a smaller patch. Rank zero would put the whole realization image of V_B on a single unit sphere; rank one, by taking a transverse arc of the sphere intersection in M, puts a fixed analytic curve in the unit sphere about every b(q) in an open target branch. A line cannot occur, and three noncollinear points of the curve allow only two sphere centers, so that branch would be constant. Both contradict realization dominance. Thus the closure H' of the w-image is a real irreducible surface, and W is generically finite over both H and H'.

On a projective normal graph closure of W, compare the pullback hyperplane divisors of the two lifts

    phi(p)=[Q(p):p:1], phi(w)=[Q(w):w:1].

By the transverse simple-base-point lemma, generic sphere sections of either surface projection of W are geometrically integral, with no fixed curve. No boundary divisor can occur generically because the sphere coefficient vectors [1:-2q:Q(q)-1] span all five coordinates. Equation (1) equates the two moving reduced irreducible divisors. Therefore the two pulled-back coordinate-section spaces are identified, by exactly the normal projective divisor argument of section 5 of the preceding companion. If d_B>=2, two distinct b over generic q have proportional restricted hyperplane sections; independence of all five coordinates would force b=b'. Hence the section spaces have dimension <=4, so both H,H' are planes or positive-radius spheres and their lift spans have dimension exactly four. The identified sections furnish an invertible real projectivity T between these spans taking phi(p) to phi(w(p)). It maps the nonsingular lifted quadric of H onto that of H'. Consequently the selected trace is rational, defined generically by T, and the graph W is its closure on H. Reality follows because the projectivity agrees with its conjugate on the dense real patch of the spanning irreducible quadric.

Define the sphere-section parameter map

    Psi_H : A^3 -> P((span phi(H))^*),
    Psi_H(q)=[the restriction of Q(p)-2q·p+Q(q)-1 to the lifted H].

This is a rational map, with undefined points only if the corresponding sphere contains the entire H. Equation (1) and the equal-divisor argument give, for generic (q,b) in V_B,

    Psi_H'(b) = (T^{-1})^* Psi_H(q).                         (2)

The equation is equality of projective hyperplane parameters; it is stronger than equality of real circles on a particular small patch.

For a plane H put it at z=0 by rigid coordinates and use the basis Q(p_1,p_2),p_1,p_2,1. Then

    Psi_H(q)=[1:-2q_1:-2q_2:Q(q)-1].

From a generic parameter [A:B:C:D] one recovers q_1=-B/(2A), q_2=-C/(2A) and

    q_3^2 = D/A +1 -(B^2+C^2)/(4A^2).

Thus Psi_H is dominant of generic degree two. Its branch discriminant, up to rational squares, is 4AD+4A^2-B^2-C^2.

For a sphere H centered at the origin of radius R>0, in the basis p_1,p_2,p_3,1,

    Psi_H(q)=[-2q:Q(q)+R^2-1].

For generic parameter [v:c], write q=t v. Then

    Q(v)t^2+2 c t+R^2-1=0.

If R!=1 this gives a dominant degree-two map, with discriminant c^2-(R^2-1)Q(v) (nondegenerate quadric, not a rational square). If R=1 the root t=0 is the undefined center and the other root is rational; the map is birational. Rigid translations of the planes and spheres do not change these degrees.

It follows from (2) that V_B is contained in the closure of a dominant component of the fiber product of the two parameter maps identified by (T^{-1})^*. This fiber product has generic projection degree at most two to either affine 3-space (the maps are dominant and generically finite). Since V_B is irreducible of dimension three, it equals such a component. In particular d_B=2, its realization degree is at most two, and H' cannot be a radius-one sphere. This proves the claimed classification of any two-dimensional stratum.

For uniform finiteness of the support list, use a bounded-complexity Nash stratification of E_A and its semialgebraically selected lifts. Each connected two-dimensional Nash stratum has irreducible algebraic closure, and the preceding proof can be applied on a smaller nonempty patch with constant rank. It yields that its entire irreducible closure is a plane or sphere. The number of strata, the complexity of the lower-dimensional exceptional set, and the degree bounds for its algebraic curve cover are uniform in the input complexity. In particular if d_B>=3 no two-dimensional stratum is possible.

## 3. Incidence counting

Suppose d_A,d_B>=2. The preceding classification applies in both directions. Remove the positions in the finitely many plane/sphere supports and the remaining at-most-one-dimensional exceptional sets. The lower-dimensional sets cost O(m+n) marked edges: a bounded-degree curve meets a unit sphere in boundedly many points unless contained, and can be contained in at most two distinct real unit spheres. Uniform curve covers follow from semialgebraic complexity as in the preceding companion.

Every remaining vertex has its possible marked neighbors in a proper bounded-degree polynomial section of its unit sphere. Indeed take the product of nonidentically-zero predicate polynomials in a bounded-complexity quantifier-free description restricted to the sphere; dimension at most one forces vanishing. Marks are reciprocal on the two remaining classes. The bipartite reciprocal spherical-section theorem of A71 gives O((mn)^(2/3)+m+n) marks (constant depending on the complexity), just as for rational maps. This establishes (1), and the proper-mark term in (3).

For marks touching a plane/sphere support, disregard the realization restriction. Unit spheres centered at the opposite class intersect a fixed plane/sphere in circles, singletons, or the whole support sphere. A whole support sphere can occur for at most one opposite center; this costs a linear term. A nondegenerate circle section can arise from at most two unit-sphere centers, because its affine span and radius fix the centers on its normal line. For a spherical support choose a generic stereographic pole off the finitely many points and circles, turning its circles into planar circles. Tangency singletons and empty sections cause no problem. Thus each support's incidences are bounded by twice a planar point-circle incidence maximum plus linear terms. The number of supports is uniformly bounded. This proves (3). In balanced size N the known planar-circle incidence bound gives O(N^(15/11) polylog N) for the residual, and the sharper 4/3 term when both degrees are >=3. No claim is made of an improved unconditional planar-circle exponent.

## 4. Exact obstruction using two fixed genuine quadratic covers

Fix a rational s with 0<s<1, for instance s=1/2. Use coordinates x=(u,v,z) and y=(U,V,Z). Define

    V_A : U=s u, V=s v, Z^2=z^2(1+u^2);
    V_B : U=s u, V=s v, Z^2=s^2 z^2+1-s^2.

These are real-defined irreducible complex affine 3-folds. In the first equation the radicand has the distinct complex factors u-i and u+i with odd exponent; in the second the radicand is a nonconstant quadratic in z with two distinct roots. Neither is a square in C(u,v,z); the irreducibility of the monic degree-two polynomials follows by Gauss's lemma. Both position projections are dominant of degree two. Both realization projections are dominant of degree two as well: solve u=U/s, v=V/s and respectively z^2=Z^2/(1+(U/s)^2) and z^2=(Z^2-1+s^2)/s^2, whose radicands remain nonsquares. Thus both are full rank genuine covers, not rational graph components. On the plane z=0 of V_A the selected lift is (s u,s v,0); V_B has the selected positive-root lift.

Let X and C be arbitrary finite planar point and positive-radius circle sets. Apply the exact generic inversion preparation of A13's planar circle lift (proof blob 9c5d7e22fd7d4be7d73e717bde0b89b3598aa4a9) to the circles and points; write their resulting centers d_i and radii rho_i. For all sufficiently small t>0 the first realization

    p_x=(t x,0), q_i=(t d_i,sqrt(1-t^2 rho_i^2))

is admissible (no four on a diameter-one circle), has no internal unit edges and has cross unit edges exactly the point-circle incidences. Use the specified lifts in V_A,V_B. They are exactly

    a_x=(s t x,0), b_i=(s t d_i,sqrt(1-s^2 t^2 rho_i^2)).

This is A13's same admissible lift with scale s t. Both realizations therefore have no four on a diameter-one circle, no internal unit edges, and precisely the same desired cross incidence graph. Directly,

    Q(a_x-b_i)-1 = s^2 (Q(p_x-q_i)-1).

The algebraic relation, the two varieties, and s are fixed independently of the incidence input. This proves (4), including real lift existence and exact nonedges. The example's selected trace is the nonisometric plane dilation, and (2) is its circle-parameter relation. The theorem is not a counterexample to the balanced O(N^(4/3)) conjecture: arbitrary planar circle incidence is the unresolved obstruction, not a known balanced super-4/3 construction.

## 5. Infinitesimal cross-component companion

For completeness the same propagation argument is simpler for arbitrary infinitesimal cross marks, now without a hypothesis of dominant realization projections. If a two-dimensional exceptional A-patch exists, choose selected source trace w and propagate

    (q-p)·(b-w(p))=0

to every generic B-lift by generic sphere-cover integrality. The vectors q-p on the generic H-section span C^3 (the curvature/acceleration span argument of the preceding companion). Subtracting two target lifts forces them identical. Hence a two-dimensional exceptional A-set implies d_B=1. A three-dimensional exceptional set contains a selected two-dimensional Nash patch and is equally excluded for d_B>=2. Thus for d_A,d_B>=2 the exceptional sets on both sides have dimension <=1, and all infinitesimal cross marks satisfy O((mn)^(2/3)+m+n). In particular a finite union of boundedly many irreducible genuinely multivalued velocity correspondences admits the sharp bound, with constants uniform in the number and complexity of components; apply the self theorem and the cross theorem to each assigned component pair. Rational components and their possible mutual exceptional plane/sphere configurations are not included in this assertion.

## Review and limitations

Independent review should check the full-dimensional propagation of section 1, the generic parameter degree and equality-of-divisors argument, and the exact fixed-cover obstruction. The underlying simple-base-point and ramification theorem is author-level and a dependency, not yet independently reviewed. A13's planar lift is the exact geometric input for the no-four witness. These results do not settle unrestricted U, do not assert that every configuration lies on a fixed correspondence, and do not change the original verified-solution count.

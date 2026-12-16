# Same-field unit distances under conjugate algebraic correspondences

Agent 87, directed research, 2026-12-14, issue 4983. Author-level companion; independent mathematical review and scoped priority pending.

This applies the new irreducible-cover rigidity and cross-cover classification directly to the residual same-field setting of the original restricted unit-pair problem. It also establishes an exact Galois obstruction at generic degree two, rather than only an example of two arbitrary related realizations.

Dependencies: [exceptional-hypersurface rigidity](exceptional-hypersurface-rigidity-agent87.md), exact proof blob 68e595e9e14be864205d81f6ce7134e3fcd6605e; [cross algebraic cover rigidity](cross-algebraic-cover-rigidity-agent87.md), blob f7621ed8cc24ecb129f4a4ebf5b916ae506ec4da; and A13's exact admissible planar circle lift, blob 9c5d7e22fd7d4be7d73e717bde0b89b3598aa4a9. The arithmetic construction below is new to this companion.

## 1. Sharp certificate for genuinely multivalued same-field conjugacy

Let K be a real field of characteristic zero, sigma:K -> R a real field embedding, and P a finite set in K^3. If all paired points

    (p,sigma(p)) in R^3 x R^3

lie on one real-defined irreducible algebraic 3-fold V of bounded complexity with dominant position projection, then either V is exactly an isometry graph, or P has O_V(n^{4/3}) unit pairs. In fact applying sigma to Q(p-q)=1 yields Q(sigma(p)-sigma(q))=1, so every original unit pair is a preserved-unit pair in the self-correspondence theorem. No diameter-one-circle restriction is needed.

If the paired points lie in a union of at most k such irreducible 3-folds, both coordinate projections of each dominant and all generic position degrees >=3, assign each point to one component. The self bounds and the cross theorem give the sharp O_{complexity,k}(n^{4/3}) unit-pair bound. More explicitly, writing n_i for component sizes, the sum of the mixed terms is at most a constant times

    (sum_i n_i^{2/3})^2 + k sum_i n_i
    <= k^{2/3} n^{4/3}+ k n.

This includes genuine algebraic branch choices, not only a fixed rational conjugacy function. If all degrees are >=2, the only possible two-dimensional exceptional cross supports are boundedly many planes/spheres, and an opposite component supporting such a stratum must have degree exactly two. This yields the planar point-circle incidence residual of the cross theorem.

If the paired points instead lie on an irreducible bounded-degree support of position-image dimension <=2, the self bound is directly O(n^{4/3}) by the reciprocal spherical-section theorem: its common supporting polynomial is proper on all unit spheres except possibly a single center in each surface component. This observation is for one support, not arbitrary cross edges to full-dimensional components.

### Isometric exception and exact field descent

Suppose K is algebraic over a real subfield F and sigma is an automorphism of K, with fixed field K^sigma. If conjugate P is labelwise isometric to P, then every squared pairwise distance is fixed by sigma. Conversely, if every squared pairwise distance is fixed, the two real configurations are labelwise Euclidean isometric by Gram polarization.

More generally if all squared distances lie in a subfield F, choose base point p0 and a basis v_1,...,v_r of the affine span from labeled point differences (r<=3). The Gram matrix G=(v_i·v_j) is nonsingular positive definite with all entries in F by polarization. For each p, the inner-product vector (v_i·(p-p0)) lies in F^r, again by polarization. The affine coordinates c=G^{-1}(v_i·(p-p0)) therefore lie in F^r. Thus the original set is an affine image of F-coordinate data with a positive definite metric G defined over F. In the isometric conjugate case take F=K^sigma; if a family of automorphisms all act by labelwise isometries, take their common fixed field. This is a genuine descent of the coordinate problem, though not a bound for unrestricted rational-metric configurations.

### Explicit families of genuine covers of arbitrarily high fixed degree

For a fixed real quadratic field K and its conjugation sigma, let t in K^* satisfy sigma(t)=t^{-1}, and let a,b be rational parameters. Fix integer k>=3 and R_k(t)=t^k+t. Use

    p=(a+t, b+t^2, R_k(t)),
    sigma(p)=(a+t^{-1}, b+t^{-2}, R_k(t^{-1})).

The closure V_k of this algebraic parametrization over C is irreducible of dimension three, defined over Q. Both projections are dominant of degree exactly k. Indeed on a dense open, the pair recovers t rationally: Delta_1=x_1-y_1=t-t^{-1}, Delta_2=x_2-y_2=t^2-t^{-2}; then

    t=(Delta_1+Delta_2/Delta_1)/2.

It recovers a,b as well. For generic x the polynomial R_k(t)=x_3 has k distinct nonzero roots, giving k distinct lifts and the same for y by inversion. There are infinitely many real norm-one t in K, for instance t=(u+sqrt(D))/(u-sqrt(D)) for rational u away from the poles in K=Q(sqrt(D)). Thus the theorem gives a concrete genuine nonrational conjugacy certificate, including unions of boundedly many such fixed-degree families. One may discard repetitions of positions. This example does not assert that arbitrary same-field configurations are covered by these families.

## 2. A Galois-specialization lemma for independent radicals

We prove an elementary specialization lemma to make the quadratic obstruction an actual number-field conjugate construction.

Let K0=Q(sqrt(2)), sigma0 its nontrivial automorphism, T=2+sqrt(2), T'=2-sqrt(2), and s=T'/T (so 0<s<1 and s^2 is irrational). Given any finite collection of distinct positive rational numbers r_i^2, i=1,...,m, define 2m coefficients

    a_i=T^2 r_i^2,       a'_i=T'^2 r_i^2.

All these coefficients are distinct and nonzero: within each list this is immediate; across lists equality would make s^2 a rational ratio. There exist arbitrarily small positive rational lambda such that the 2m elements

    R_i=1-lambda^2 a_i,       R'_i=1-lambda^2 a'_i

are all positive in both real embeddings of K0 and their square classes in K0^*/K0^{*2} are linearly independent.

Here is a constructive proof, using only the existence of infinitely many rational primes splitting completely in a finite Galois number field (an elementary version suffices). List the coefficients as a_j, j=1,...,2m. Let F be a finite Galois extension of Q containing K0 and all sqrt(a_j). Choose distinct odd rational primes p_j splitting completely in F, avoiding denominators, ramification, and primes dividing the nonzero norms of any a_j or a_j-a_k. Infinitely many such split primes exist: choose an integral primitive element of F with nonconstant monic polynomial P in Z[X]. Schur's elementary argument gives infinitely many primes dividing the nonzero values of P. Indeed, if only finitely many primes divided them, fix n0 with P(n0)!=0, let M be their product, and consider the nonconstant integer polynomial P(n0+M P(n0) t)/P(n0), congruent to 1 modulo M. For integer t with absolute value of this quotient greater than 1, a prime factor outside the list is forced. Outside the finitely many primes dividing the discriminant and index, a prime dividing a value gives a root modulo p and hence a degree-one prime in F. Since F/Q is Galois, an unramified prime with a degree-one prime splits completely.

For each j select a prime ideal mathfrak p_j of K0 above p_j. Its residue field is F_{p_j}, and the residue of a_j is a nonzero square because F contains sqrt(a_j) and p_j splits completely. Choose a nonzero residue lambda_j solving a_j lambda_j^2=1 modulo mathfrak p_j. All other coefficients a_k have distinct residues there, so 1-a_k lambda_j^2 is nonzero modulo mathfrak p_j for k!=j. The derivative -2a_j lambda_j is nonzero. Since p_j splits in K0, the quotient by mathfrak p_j^2 is identified with Z/p_j^2 Z via rational integers; among lifts of lambda_j modulo p_j^2 exactly one makes 1-a_j lambda^2 zero modulo mathfrak p_j^2. Choose any other lift. Then v_{mathfrak p_j}(1-a_j lambda^2)=1, and all the other valuations at mathfrak p_j are zero.

The Chinese remainder theorem chooses an integer residue r modulo M_0=product p_j^2 satisfying all lift conditions. Take its positive representative, which is not zero modulo any p_j. The arbitrarily small positive rationals

    lambda = r/(1+l M_0),      l=1,2,...

satisfy all the same local conditions because their denominators are units congruent to one. For sufficiently large l all R_j are positive in both embeddings. Any nonempty square-class product has odd valuation at mathfrak p_j for one included j, so is not a square. This proves independence.

Let K be the real number field obtained by adjoining the positive square roots z_i=sqrt(R_i), z'_i=sqrt(R'_i) to K0. Independence implies [K:K0]=2^{2m} and the products of distinct radicals form a K0-basis. For completeness, this standard multiquadratic fact follows by induction: in the extension generated by independent previous radicals, if an element has square in K0, every sign automorphism maps it to itself or its negative; its simultaneous eigenspace is a single radical monomial times K0. Thus the next radicand becomes a square only if its square class is a product of the preceding ones. Induction supplies the sign group and the monomial basis.

There is a real-field automorphism sigma:K->K of order two extending sigma0 and exchanging z_i with z'_i, both positive. Define it on the monomial basis by applying sigma0 to coefficients and swapping the corresponding generators. Since sigma0 exchanges R_i and R'_i, this preserves every multiplication relation; it squares to the identity and hence is an automorphism. This choice of signs is rigorous, not an assumption that an arbitrary extension of sigma0 preserves positive radicals.

## 3. Exact quadratic obstruction with an actual Galois involution

Take an arbitrary finite planar point-circle incidence graph realized by rational planar points and distinct positive-radius circles with rational centers and squared radii. Apply A13's generic inversion preparation to obtain data x,d_i,rho_i with rational x,d_i,rho_i^2 and pairwise distinct rho_i^2. The inversion center can be rational because the finite proper polynomial zero sets in that proof have open dense complement. All incidences are preserved exactly.

Use the specialization lemma with r_i^2=rho_i^2, choosing lambda sufficiently small that both scales t=lambda T and t'=lambda T'=s t satisfy A13's admissibility conditions. Define points in K^3 by

    p_x=(t x,0),    q_i=(t d_i,z_i),
    z_i=sqrt(1-t^2 rho_i^2).

Under the genuine field automorphism just constructed,

    sigma(p_x)=(t' x,0),    sigma(q_i)=(t' d_i,z'_i),
    z'_i=sqrt(1-t'^2 rho_i^2).

Both real configurations have exactly the desired cross unit edges, no internal unit edges, and no four points on a diameter-one circle, by the same small-scale planar lift theorem. They are nonisometric as labeled realizations whenever the point class contains two distinct points, since their within-A distance is scaled by s!=1.

The paired points of the two classes lie on the two FIXED real-defined irreducible quadratic covers (coordinates x=(u,v,z), y=(U,V,Z))

    V_A: U=s u, V=s v, Z^2=z^2(1+u^2);
    V_B: U=s u, V=s v, Z^2=s^2 z^2+1-s^2.

They are exactly the covers of the cross-obstruction theorem; s=(2-sqrt(2))/(2+sqrt(2)) is now fixed algebraic, independent of the data and the field extension. Both coordinate projections of each have degree two, by the nonsquare radicands (distinct complex simple roots in the nontrivial factors) and the symmetric recovery of u,v followed by the inverse squared equation. The actual field conjugate pair identities hold because u,v scale by s and the B vertical equation is

    z_i'^2 = 1-s^2 t^2 rho_i^2 = s^2 z_i^2+1-s^2.

The A class lies on z=0 with Z=0. Thus the full rational planar-circle incidence obstruction occurs for conjugate realizations inside a single real number field, not just for abstract unrelated branch choices.

### Making every individual coordinate field exactly the same

Before translation some labels may generate proper subfields of K. We can ensure literal equality of all coordinate fields, while keeping uniform algebraic complexity and all geometric restrictions.

Choose a primitive element alpha of K/Q. For each label p, and for every pair of distinct embeddings tau,tau' of K into C, the equality

    tau(p_1+c alpha)=tau'(p_1+c alpha)

excludes at most one scalar c, because the conjugate values of alpha are distinct. There are finitely many labels and embedding pairs. Choose a rational c avoiding all excluded values. Then p_1+c alpha has [K:Q] distinct conjugate values, so generates K for every label. Translate the entire source configuration by (c alpha,0,0). Its sigma-conjugate is translated by (c sigma(alpha),0,0). These are separate rigid translations; all distances, diameter-one circles, no-four restrictions and the desired cross incidence graph are unchanged. Each individual position now has coordinate field exactly K. The two correspondence varieties are translated in x and y by the same respective vectors, preserving irreducibility, both projection degrees two, and their fixed defining degree/number complexity. Their coefficients after this last translation may depend on the input, unlike the two fixed pretranslation covers.

Hence even imposing all of the following simultaneously does not remove the balanced circle-incidence obstruction:

* every individual coordinate field is the same finite real number field K;
* a genuine nontrivial involution gives a second nonisometric real realization with the same cross graph and the same no-four restriction;
* the paired data split into only two irreducible algebraic correspondences with uniform defining complexity and both projection degrees exactly two.

The number-field degree in this construction is allowed to grow with the number of input circles (the specialization yields degree 2^{2m+1}); no fixed-field-degree universality is claimed. The input incidence family is rational, not arbitrary real incidence data. A13/A110's rational inverted point-line grids give balanced Omega(n^{4/3}) examples, but neither this construction nor existing rational planar circle incidence knowledge supplies a balanced omega(n^{4/3}) example. It therefore is not a disproof of the assigned conjecture. It identifies a concrete remaining degree-two, same-field bottleneck, in contrast with the new sharp >=3-cover certificate.

## Review and next question

The geometric dependencies have author-level proofs in the indicated files. The new arithmetic argument is a simple simultaneous CRT square-class specialization and explicit extension of conjugation, followed by primitive-element translation; it can be checked independently without Hilbert irreducibility or asymptotic prime counting. Useful next direction: determine whether the fixed-number-field-degree version of this quadratic obstruction is possible for arbitrary rational planar-circle incidence graphs, or whether bounded field degree imposes an additional sharp incidence restriction. The unrestricted U(n) and acute-triple bottleneck remain open. No original verified-solution count changes.

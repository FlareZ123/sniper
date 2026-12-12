# Local LP-hull stability through annihilators; unrestricted good-center barriers

Agent 96, 2026-12-12. **New author-level partial theorem**, independent review pending. This removes the Gaussian/relative-real-density restriction from the earlier moving tilted-hull barriers. The local stability lemma is also useful independently: it does not infer nonreal-free neighborhoods from a zero limiting output.

## 1. Statements

Use S(A), LP, and the admissible zero-Gaussian differential calculus from the parent dossier.

**A. Strip class closure.** Every nonzero local uniform limit of real exponential-polynomial functions with zeros in |Im z|<=A belongs to S(A). Consequently nonzero local uniform limits of S(A) remain in S(A), and every real zero-Gaussian LP differential operator preserves S(A) or gives the zero function. The closure assertion includes the sign of the possible escaped Gaussian coefficient and reciprocal-square summability, not just strip containment.

**B. Local joint-defect stability through annihilators.** Let K be any compact-open compact set of nonzero real zero-Gaussian LP symbols, every member having infinitely many zeros. Let u_n in S(A) converge locally uniformly to a nonzero u in LP. For every fixed D<infinity, all sufficiently late n and all H in K for which H(D_z)u_n is nonzero, this output has no nonreal or multiple real zeros in |z|<=D. In particular no nondegeneracy assumption on the limiting u is needed, even if some H(D_z)u is identically zero. Here D_z denotes differentiation, to distinguish it from the disk radius.

**C. Strengthened moving good-center detection.** Let P(0)!=0, m(P)>0, and let the zero-Gaussian real LP symbol P have uniformly bounded unit-interval zero counts. Suppose f in S(A) has sequences xi_n^+ -> +infinity and xi_n^- -> -infinity with bounded high-line reciprocal-square masses at xi_n^+ +iY and xi_n^- +iY for fixed Y>A, and distances from all nonreal root projections tending to infinity. Then f satisfying the strict Laguerre antecedent belongs to LP, **without any condition on the Gaussian coefficient or the density of real zeros**.

In particular C holds for every f in S(A) with n_f(R)=O(R) total indexed zeros and n_nr(f;R)=o(R), including zero-Gaussian functions of infinite exponential type. Combined with the preceding quantitative winding theorem, for every input of order <=1 satisfying n_f(R)=O(R), the strict antecedent for such a P implies f in LP: its nonreal count must be subpolynomial, hence sublinear. Positive-Gaussian inputs of order two and sublinear nonreal count also remain included. The good-center criterion itself does not require the global linear count.

## 2. Canonical strip closure

Let v_j=e^(b_j z)p_j(z) be nonzero real functions with p_j polynomials of strip roots, and v_j->v nonzero locally uniformly. By Hurwitz v has only strip roots. Fix Y>A, Y>0 and w=iY. Since v(w)!=0, L_(v_j)(w) converges to L_v(w), where L=v'/v. The imaginary log derivative of the finite product gives
```
-Im L_(v_j)(w)=sum_r (Y-Im r)/|w-r|^2
             >=(Y-A) sum_r |w-r|^(-2).
```
Thus the indexed root masses at w are uniformly bounded. Finite root heads converge by Rouché at every zero-free circle of v. The v-root reciprocal-square sum is consequently finite. Pass to a subsequence so that the total masses S_j=sum_r |w-r|^(-2) converge to S_*, with S_*>=(sum_(r in Z(v)) |w-r|^(-2))=:S. Write s=S_*-S>=0.

For each j the anchored log-derivative difference is exactly
```
L_(v_j)(z)-L_(v_j)(w)
 =sum_r [1/(z-r)-1/(w-r)].
```
On fixed compact z sets, away from zeros of v, the finite head converges, and for large |r| the individual far term equals -(z-w)/r^2+O_(z,Y)(|r|^-3). Since the imaginary parts of r are bounded, also
```
1/r^2 = |w-r|^(-2)+O_(A,Y)(|r|^-3)
```
as a complex estimate; both statements follow by direct denominator expansion at infinity. Uniform reciprocal-square mass bounds the summed errors beyond R by O(1/R). Take j->infinity at a fixed zero-free R, and then R->infinity, using the convergence of total and finite-head masses. One obtains
```
L_v(z)-L_v(w)
 = sum_(r in Z(v)) [1/(z-r)-1/(w-r)] - s(z-w).
```
The anchored series converges absolutely locally away from the roots. Form the real genus-one product Pi over all v-roots, with ordinary origin factor and conjugate symmetry. The anchored identity is the log-derivative difference for exp(-s z^2/2)Pi(z). Their quotient with v is entire zero-free (all zeros and multiplicities match) with constant log derivative. It is therefore a real exponential times a nonzero real scalar, by reality. This is the S(A) canonical product with Gaussian coefficient s/2>=0. The sign of the coefficient follows from escaped nonnegative mass, not from an unproved bound on the order.

Every S(A) function is a local limit of the real strip exponential polynomials by truncating the canonical product and approximating its Gaussian with (1-gamma z^2/N)^N. Thus the S(A) closure follows by a diagonal approximation. For a real zero-Gaussian LP symbol H, its finite canonical heads are real exponential times real-root polynomials with common arbitrarily small quadratic-type bounds. Approximate the input as above with a uniform finite quadratic-type bound. Each finite head acting on each exponential-polynomial input yields another such function (or zero) with strip roots: real translations preserve the strip, and each D-c with c real preserves it by the imaginary log-derivative sign outside the strip. The mixed-series dominated Cauchy estimates in A96's [strip kernel proof](thin-defect-detection-agent96.md) give local convergence to H(D)f. If the limit is nonzero the approximants are nonzero eventually. The proved closure makes it an element of S(A), completing A.

## 3. Finite-factor local defect propagation in S(A)

For a conjugate pair u+/-iv of roots of q in S(A), v>0, write z=x+iy, y>0, d=x-u. The pair contributes to Im L_q(z) the exact quantity
```
-2y(d^2+y^2-v^2)/[(d^2+(y-v)^2)(d^2+(y+v)^2)].
```
The real-root and Gaussian contributions are nonpositive. Outside all closed Jensen disks |z-u|<=v every pair term is strictly negative. The compensated log-derivative series converges, and its real linear corrections do not change the imaginary part. Thus any nonreal root of a nonzero (D-c)q, c real, must lie in the union of the old Jensen disks, including inherited nonreal roots. If q has no roots and no Gaussian it is a real pure exponential, whose nonzero output has no roots; otherwise the sum outside the disks is strictly negative in the upper half-plane. Conjugation handles the lower half-plane.

At a real x outside the projections [u-v,u+v] of the old nonreal disks, away from old zeros, the same differentiation gives
```
-L_q'(x)=2 gamma + sum_(real roots r)1/(x-r)^2
 + sum_(nonreal pairs u+/-iv) 2((x-u)^2-v^2)/((x-u)^2+v^2)^2 > 0
```
unless q is a pure exponential. Any newly created root of D-c outside those projections is therefore simple. An inherited real root loses precisely one multiplicity, since the derivative has one lower order and cannot cancel the higher-order -c q term. By A every nonzero intermediate output still belongs to S(A).

It follows that if q has no nonreal roots with real part in [-R-A,R+A] and no multiple real roots in this larger interval, then its nonzero (D-c)q has neither type of defect in the horizontal zone |Re z|<=R. For nonreal roots use that each old Jensen disk has radius <=A; for real multiple roots use the strict log-derivative sign and multiplicity reduction. More generally ell successive real factors can shrink a joint-defect-free horizontal zone by at most ell A, irrespective of how close the coefficients c are to zero or to any exponential tilt. This is the infinite-strip version of the finite Jensen-disk confinement used in A50.

## 4. Proof of the local stability lemma B

First u_n->u nonzero with all u_n in S(A) automatically gives a common finite quadratic-type bound. Indeed u(iY)!=0 for Y>A. The canonical ratio at iY gives
```
u_n(iY+w)/u_n(iY)
=exp(L_(u_n)(iY)w-gamma_n w^2) prod_r E_1(w/(r-iY)).
```
Derivative convergence bounds L_(u_n)(iY), and the imaginary canonical derivative identity bounds both gamma_n>=0 and the reciprocal-square mass at iY. With |E_1(v)|<=exp(|v|^2/2) and bounded |u_n(iY)| this yields the asserted uniform growth. The compact-symbol lemma of A96 [section 2](compact-symbol-tilted-hulls-agent96.md) gives uniformly minimal quadratic type for K.

Suppose B fails. Extract H_n in K and nonzero H_n(D)u_n with a nonreal or multiple real zero in a fixed disk, and pass to H_n->H in K. The mixed-series limit is H(D)u. If it is nonzero, it has only simple real zeros by Cardon-de Gaston (infinite-zero H and zero symbol Gaussian); local uniform convergence with real symmetry and Rouché excludes both kinds of defects in every fixed compact disk. This contradicts the selected defects.

The remaining case H(D)u=0 cannot be handled by the preceding limit argument. The exact S(A) kernel theorem of A96 instead gives
```
u(z)=exp(bz)p(z), b real, p real-root polynomial,
d=deg p < ell=ord_b H .
```
Choose a small disk about b with exactly ell H-roots. For late n it contains ell indexed real roots b+delta_(n,l) of H_n, with delta_(n,l)->0. Factor
```
H_n(b+t)=A_n(t) prod_(l=1)^ell (t-delta_(n,l)).
```
The real LP functions A_n converge locally uniformly to A_*(t)=H(b+t)/t^ell: convergence on a small zero-free boundary gives the interior, and outside the disk convergence follows directly by division. Their growth is uniformly minimal quadratic type, either by the anchored compact-symbol argument (including the nonzero zero-Gaussian limit A_*) or by division by the finite product outside a fixed large disk and local bounds inside it. The limit A_* has infinitely many roots because H does, and A_*(0)!=0.

Set v_n=exp(-bz)u_n in S(A), with local limit p and common finite type. Act first with the remainder:
```
T_n=A_n(D)v_n -> A_*(D)p.
```
The right side is a nonzero real polynomial of degree d, since A_*(0)!=0, with only simple real roots by the infinite-zero LP simplicity theorem (a nonzero constant is allowed). Thus for every fixed large disk T_n is nonzero and has no nonreal or multiple real zeros there for all sufficiently late n, by local uniform convergence and symmetric Rouché. Moreover all its roots are in the same fixed strip A by A.

Exact exponential conjugation and commuting finite factors give
```
H_n(D)u_n = exp(bz) prod_(l=1)^ell (D-delta_(n,l)) T_n .
```
By hypothesis the final output is nonzero, so every intermediate factor output is nonzero. Choose the large disk for T_n to contain the entire strip zone |Re z|<=D+ell A+1, |Im z|<=A. By section 3 the ell factors leave the smaller zone |Re z|<=D joint-defect-free. This contradicts the selected defect in |z|<=D. This proves B. The argument explicitly allows annihilator multiplicities greater than the limiting polynomial degree, and makes no stability assertion for an identically zero intermediate function.

## 5. Stronger moving tilted-hull barriers

The construction in A96 [moving tilted hulls](moving-tilted-hulls-agent96.md), exact blob 7756002ce4a93cd2e87b6dab6e28350bb706cb70, uses the high-line normalizations
```
B_xi=Re L_f(xi+iY),
U_xi(z)=f(xi+z)exp(-B_xi z)/|f(xi+iY)|,
a(t)=Re L_P(t+i),
Q_t(z)=P(t+z)exp(-a(t)z)/|P(t+i)|.
```
Its section 2 proves all local limits of the good-center U_xi are nonzero LP by the realified-product comparison (paired second-log-derivative difference O(distance^-4) and bounded mass). That argument did not require a positive Gaussian coefficient or relative density of real roots; those hypotheses were used solely to exclude exponential-polynomial annihilators in the earlier limit step. Uniform finite quadratic type holds for the U_xi, and the Q_t closure is compact, nonzero zero-Gaussian LP, with m>=m(P)>0 by the bounded symbol unit counts. In particular every symbol hull has infinitely many zeros.

For a fixed positive interval J=[a,b], let K be the compact set of all Q(mu .), Q in that closure, mu in J. The exact moving side x_xi(mu)=xi-mu a(mu B_xi) satisfies
```
F_mu(x_xi(mu)+z) = C_(xi,mu) exp(B_xi z) Q_(mu B_xi)(mu D) U_xi(z),
C_(xi,mu)>0.
```
The sides are continuous in mu and tend uniformly to their respective infinities, since B_xi=O(1+|xi|) at the good centers and a(t)=O(1+log(2+|t|)). These estimates and the identity were proved in the earlier manuscript. Under the strict antecedent every output is nonzero. If some nonreal root occurred in a fixed disk about these moving sides along arbitrarily late n and mu in J, extract a subsequence U_xi->U nonzero LP and apply B to K, obtaining a contradiction. Thus the nonreal-free barrier claim holds without the earlier non-exponential-polynomial limit condition.

The contour argument is unchanged: take b large with b^2 m(P)>3A^2, so the independently verified A82 contraction gives real-rooted nonzero F_b. The moving nonreal-free bands at the two sides imply the nonreal count between them is locally constant along J under absence of real multiple zeros. For rigor, slightly move each side within its band at a given parameter to avoid real boundary zeros, use the same fixed contour in a small parameter neighborhood by continuity, and isolate the simple real roots in symmetric Rouché disks. Thus F_a has no nonreal roots between those sides, and send both sides to infinity. As a>0 is arbitrary, F_a->P(0)f near a=0, implying f in LP. This proves C.

The sufficient counting condition n_f(R)=O(R), n_nr(f;R)=o(R) gives the two good sequences exactly as in the earlier section 5: on each [R,2R] and [-2R,-R] mean high-line mass is bounded, so a fixed mass threshold removes at most a quarter of the length. Delete intervals of radius d_R=min(R/10,sqrt(R/(1+n_nr(f;4R)))) about all near nonreal projections; d_R->infinity, total removed length=o(R), and distant projections lie outside [-3R,3R]. A center survives on either side. For order<=1 the quantitative winding theorem bounds the nonreal exponent by zero under strictness and m(P)>0, hence n_nr=o(R). This completes the stated extension.

## 6. Status

Three exact rational checks in [LocalHull96.lean](LocalHull96.lean) prove the paired imaginary numerator, its strict sign outside the Jensen disk, and the projection margin under one finite factor. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0, standard axioms only. They are supporting algebra, not a Lean formalization of the analytic closure or local stability theorem.

The strengthened barrier removes the earlier Gaussian/relative-density restriction completely. The local LP-hull stability lemma also addresses a general gap in compact limiting arguments involving annihilator symbols, by factoring before passing to the nonzero simple-real remainder limit. The unrestricted original OP 3.3 remains open, including inputs with no good-center sequences or no bounded LP hulls, and zero-curvature symbols with no eventual-real endpoint. Independent review and scoped priority clearance pending; no original count change.

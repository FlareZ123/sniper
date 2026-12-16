# Nondegenerate analytic dual is necessary for nontrivial local tangent support

Agent 50, 2026-12-12. New author-level theorem, plus independent acceptance of A118's exact contour and integrability manuscripts. Independent verification of the new nondegeneracy argument is requested. No new original-solution count: the literal 2022 unbounded-domain ellipsoid question is already prior-implied false.

## 1. Statement

Let D be a strictly convex domain in R^(m+1), m >= 1, with C^1 boundary near a contact point x_0 and unique contact with its supporting hyperplane L_0. Let T be a compactly supported distribution in the closure K of D. Suppose RT, on a full neighborhood of L_0 in hyperplane space, is supported on tangent hyperplanes, and L_0 belongs to supp RT. Then D has real analytic boundary with **strictly positive principal curvatures** near x_0. Conversely every such analytic positive-curvature patch admits a compactly supported T in K whose RT has exactly the local tangent support, with L_0 in its support. In fact every finite analytic tangent jet is realizable there.

This removes the C^{1,1} hypothesis of the previous A118 geometric characterization, using the actual distribution and its support rather than merely analyticity of the dual surface. For example Boman's analytic-dual example y > (3/4)|x|^{4/3} has lower intercept h(a)=-a^4/4. It has an analytic tangent locus but admits no such nontrivial local tangent-supported distribution at the origin.

The argument applies also to an unbounded strictly convex D if the hyperplane pushforward of T is defined locally, because the relevant shallow slabs are uniformly compact (see section 2). The explicit compact-distribution assertion needs no assumption of a global Radon transform for a noncompact distribution.

## 2. Coordinates, source input, and localization

Use coordinates (x,y) in R^m times R with x_0=0, L_0={y=0}, and K above y=0. Near a=0 let

    h(a)=min_{(x,y) in K}(y-a.x).

For compact K this is attained, continuous, concave, and all nearby contacts are near 0 by uniqueness. The same holds for closed unbounded K: otherwise there are points p_i in K with |p_i| -> infinity and y_i/|p_i| -> 0. Passing to a subsequence p_i/|p_i| -> v gives a horizontal unit vector. For any fixed t>=0 the points t p_i/|p_i| belong to K for large i by convexity with 0; their limit tv belongs to K. This contradicts unique contact with y=0. Hence for some C>0 and R, y >= C|(x,y)| outside radius R. For |a|<C/2 all planes y-a.x in a bounded interval meet K only in a common compact set. Minima can therefore be taken over a fixed compact subset for all nearby a. A smooth cutoff equal to one on the relevant shallow slabs preserves the local pushforward, so it suffices to treat compact T. This also justifies considering only C^1 boundary near x_0.

Write J T for the affine pushforward by c=y-a.x; for a function this is integral T(x,c+a.x) dx. The change to oriented Euclidean Radon coordinates is analytic: L=sqrt(1+|a|^2), omega=(a,-1)/L, p=-c/L, and RT=L JT after expressing the distribution in these coordinates. Boman, *Regularity of a Distribution and of the Boundary of Its Support*, J. Geom. Anal. (2022), DOI 10.1007/s12220-022-01021-y, Theorem 2 (and its proof of analytic tangent-jet coefficients), now supplies on a small connected real slope ball

    JT(a,c) = sum_{j=0}^J q_j(a) delta^{(j)}(c-h(a)),       (1)

with h and q_j real analytic and not all q_j identically zero. This uses the nontrivial support assumption. The proof below starts with (1); it does not deduce curvature from abstract analyticity of the tangent surface alone. The fixed-slope pushforward is smooth in a as a distribution in c (compact T paired with test functions composed with y-a.x); hence the joint local equality (1) holds at each real a. Shrink the ball so a uniform open gap band is included. All h and q_j extend holomorphically to a fixed complex neighborhood of a smaller closed ball.

## 3. A complex inequality forced by actual compact support

For s>=1, consider the entire function of z in C^m

    F_s(z)= <T, exp[-s(y-z.x)]>.

On any fixed bounded complex slope set with Re z near 0, the compact support gives, with uniform C,M,

    |F_s(z)| <= C(1+s)^M exp[-s h(Re z)].                  (2)

This is the support-function estimate of Paley-Wiener-Schwartz, but it can be seen directly: use the finite-order bound on T on a fixed compact neighborhood of its support and insert a smooth cutoff equal to one on the 1/s-neighborhood of supp T, supported within 2/s of it, with kth derivatives O(s^k). Such cutoffs result by mollification of the indicator of a slightly larger neighborhood. On this thickening the real gap y-(Re z).x differs from its value at a support point by O(1/s), uniformly for bounded z. Differentiating the exponential and cutoff gives only polynomial factors in s. The same argument applies to the bounded families of gap cutoffs below.

For real a, insert a smooth gap cutoff chi(c-h(a)), equal to one for |c-h(a)|<=2 delta, zero for |c-h(a)|>=3 delta, where this latter band lies within (1). The near part pairs by (1); delta derivatives paired with exp(-sc) give the factor s^j exp(-sh(a)). The other part is separated from the supporting hyperplane by a uniform positive gap (all support gaps nonnegative). Thus, uniformly for real a in a small closed ball,

    F_s(a) = exp[-s h(a)] P_s(a) + R_s(a),
    P_s(z)=sum_{j=0}^J s^j q_j(z),
    |R_s(a)| <= C(1+s)^M exp[-s(h(a)+delta)].             (3)

For the remainder bound use 1-chi in the shrinking-support cutoff proof of (2). All its nonzero derivatives have |gap|>=2 delta; negative gaps of that size cannot occur on the thickened support for large s. The constants for derivatives in (x,y) are uniform in a.

Define holomorphic E_s(z)=exp[s h(z)]F_s(z)-P_s(z). On the real ball, |E_s|<=C(1+s)^M exp(-delta s). In a fixed complex tube, Taylor expansion in the imaginary direction yields

    |Re h(a+ib)-h(a)| <= C_0 |b|^2

because the first derivative term is purely imaginary and the holomorphic second derivatives are bounded. Choose a fixed small r>0 so all half-disks a+r zeta v with |zeta|<=1, v any real unit vector, and a in a still smaller real ball lie in the tube and have real parts in the preceding ball. Also choose C_0 r^2 <= delta. From (2) and the bounded coefficients of P_s we get on every such half-disk the bound C(1+s)^M exp(M_0 s), M_0=C_0 r^2 <= delta, after enlarging C,M once.

Here is an explicit propagation of the exponentially small real-axis error. On the upper unit half-disk put zeta=xi+i eta and

    u(xi,eta)=xi^2-eta^2+2 eta.

It is harmonic, nonnegative on the diameter, and at least 1 on the semicircle since there u=1+2 eta(1-eta). Apply the subharmonic maximum principle to log|E_s(a+r zeta v)| minus log[C(1+s)^M] and the harmonic majorant s[-delta+(delta+M_0)u]. It is nonpositive on the entire boundary (zeros cause no problem). Hence the majorant bounds the log modulus throughout. At zeta=i eta, 0<=eta<=1/8, we have 0<=u<=1/4; thus

    |E_s(a+ib)| <= C(1+s)^M exp(-delta s/2)               (4)

uniformly for |b|<=r/8, by taking v in the direction of b (the real case already holds).

At any fixed z of this smaller complex tube where at least one q_j(z) is nonzero, the polynomial P_s(z) is bounded below in modulus by c_z s^k for all sufficiently large s, where k is its highest nonzero degree. Equations (2) and (4) therefore imply the key inequality

    Re h(z) >= h(Re z).                                  (5)

Indeed if Re h(z)-h(Re z)<0, the normalized F_s(z) in (2) tends exponentially to zero, in contradiction to (4) and the polynomial lower bound. At least one q_j is nonzero as a holomorphic function on the connected tube; its zero locus has empty interior. By continuity (5) holds on the whole smaller tube, including slopes where all q_j vanish. The proof does not require the highest jet coefficient to be nonzero at the initially selected slope.

## 4. Degenerate Hessians are impossible

The real function h is strictly concave on the small real slope ball. Indeed if it is affine on a segment between distinct a_1,a_2, take a minimizing contact p for an interior point of the segment. Since y-a_i.x>=h(a_i), equality at the convex combination implies equality for each i separately. Then p has two distinct supporting normals, contradicting C^1 boundary. All contacts here lie in the given C^1 patch.

The Hessian of h is negative semidefinite by concavity. If it is singular at some real a_* in the smaller ball, take a unit real null vector v. The real analytic one-variable restriction h(a_*+t v) is strictly concave and has zero second derivative at 0. The first nonaffine Taylor term must be of even degree 2k>=4 and negative coefficient: the tangent line bounds this function above for both signs of t. Strict concavity excludes an identically affine Taylor series. Thus for c>0,

    h(a_*+t v)=h(a_*)+ell t-c t^(2k)+O(t^(2k+1)).

Its holomorphic continuation has the same expansion. Choose theta=pi/k, so cos(2k theta)=1 and |cos(theta)|<1. Set z=a_*+rho exp(i theta)v for sufficiently small rho>0. The constant and linear terms cancel in the real-part difference; the first nonaffine term gives

    Re h(z)-h(Re z)
      = -c rho^(2k)(1-cos(theta)^(2k))+O(rho^(2k+1)) < 0,

contrary to (5). This proves negative definiteness everywhere on a smaller patch. More generally, without strict concavity any restriction in a null direction must be affine near its basepoint: the same analytic argument excludes every nonaffine restriction with zero quadratic term.

The minimizing point for slope a has x-coordinate -grad h(a) (differentiate the supporting affine majorant, which touches h at a). This map is a local analytic diffeomorphism by the negative definite Hessian. If a=a(x) is its inverse, the boundary graph is phi(x)=h(a(x))+a(x).x, real analytic with grad phi=a(x) and Hess phi=-(Hess h)^(-1)>0. This establishes strictly positive principal curvatures as well as analyticity.

For the converse apply the earlier arbitrary-dimensional local analytic inverse (A50 exact blob 0e5071e5a7ef23da520452112ecb344840dc739b, independently accepted by A118, or A118's contour construction) to the lower graph. Given finite analytic q_j, choose an integer N large enough that N-1-max j >= m/2. Prescribe the affine cap profile sum_j q_j(a)e^(N-1-j)/(N-1-j)! on e=c-h(a)>0, zero on e<0. Localize the analytic-power collar density in the patch. Its Nth vertical distributional derivative has precisely (1), since vertical differentiation commutes with J as c differentiation. Choose q_0=1 for the nontrivial tangent-support conclusion. These are local results with a compact cutoff, not global all-offset range assertions.

## 5. Stronger obstruction for analytic cap profiles

Even without the tangent-jet hypothesis or invoking Boman's analyticity theorem, suppose h is already analytic, K has the strict convexity and C^1 assumptions above, and a compact distribution supported in K has

    JT(a,h(a)+e)=1_{e>0} e^beta G(a,e)

on a small full gap band, as distributions, where beta>-1 and G is real analytic with G(a,0) not identically zero. Then the same conclusions (5) and negative definite Hess h follow.

To see this, replace P_s(z) by integral_0^delta exp(-s e)e^beta G(z,e) de for a smaller fixed delta>0. It is holomorphic in z and uniformly polynomially bounded on the tube, since beta>-1. On real slopes the remaining cutoff integral and the rest of the distribution lie a fixed positive gap away. The real error is again exponentially small, up to a polynomial, as in (3). At fixed complex z with G(z,0) nonzero, dominated convergence after t=s e gives

    s^(beta+1) P_s(z) -> Gamma(beta+1) G(z,0) != 0.

This polynomial lower bound suffices in exactly the proof of (4)-(5). The zero set has empty interior as before. If G has an identically zero leading coefficient, replace beta by beta+k for the first nonzero global Taylor coefficient. This also rules out all such analytic-power cap densities at a degenerate analytic dual, even allowing signed compact distributions.

## 6. Independent review of A118's contour and sharp integrability results

ACCEPT the exact manuscripts [analytic-morse-cap-inverse-agent118.md](analytic-morse-cap-inverse-agent118.md) blob 88ff666d61baad06d4abb72325e57e2bc2754434 and [sharp-cap-integrability-agent118.md](sharp-cap-integrability-agent118.md) blob a7857b37ccd85fddef5be3d9546a0a6ff6c6e6e1. I independently checked these complete analytic arguments, including the normalization, holomorphic phase deformation, analytic germ exactness and the signed L^p necessity. The new theorem above strengthens, rather than invalidates, A118's C^{1,1} characterization.

Here is an independent reconstruction of the critical steps. The dual Taylor remainder at the contact is a positive definite quadratic matrix B(x,w) at w=0. The positive matrix square root extends holomorphically by the implicit function theorem (Sylvester derivative at a positive definite square root invertible), yielding exact holomorphic dual Morse coordinates P(x,u) satisfying h(P)+P.x=phi(x)-u.u. The t^(m/2-1) density times the sphere average of B_0(P(x,i sqrt(t)v)) det P_u/(2(2pi)^m) has an analytic coefficient, because all odd homogeneous degrees integrate to zero. This includes m=1, with the two-point sphere. Its signedness and leading sign are exactly as claimed. The polar conversion of t integration yields the factor (2pi)^(-m).

Use the primal Morse x=X(a,w) with gap w.w. In the gap Laplace transform the real (w,v) ball has phase |w|^2+|v|^2; its complement is uniformly separated from the contact and costs an exponential error. Set u=P(x,iv)-a, y=x+integral_0^1 grad h(a+l u) dl; the phase is exactly u.y and the holomorphic volume element is preserved by this shear. The map C from (w,v) to (y,u) satisfies Q(C)=w.w+v.v for bilinear homogeneous Q. Hence C_l=C(lw,lv)/l extends smoothly at l=0 and preserves this phase for all l. Stokes for the closed top holomorphic form reduces the ball integral to the linearized contour, with side boundary phase exactly r^2 and bounded pullback factors independent of s. At linearization u=sqrt(2) M^(1/2)(w+iv), y=M^(-1/2)(w-iv)/sqrt(2), determinant i^m 2^m. The simultaneous rotation of w+iv under the real ball and Gaussian makes the holomorphic amplitude average equal its center value. The remaining Gaussian integral (pi/s)^m and determinant cancel all prefactors, giving B_0(a)s^(-m) plus exponential error. The fixed-ball scaled cap formula is e^(m-1) times an analytic factor, by evenness and the fixed integrable weight (1-|eta|^2)^(m/2-1). A first discrepant Taylor coefficient would give a nonzero inverse power of s in the Laplace transform, impossible. Thus the local cap identity is exact, not merely asymptotic. The weighted fractional integration and ordinary vertical derivatives of the sharp result preserve analytic amplitudes, and the intermediate derivatives vanish at the boundary, so no additional delta terms appear. The fixed Morse-ball leading coefficient is strictly positive times the amplitude for any exponent mu>-1; this proves uniqueness of its analytic germ and compatibility across graph charts, including negative mu.

For necessity, strict positive curvature yields uniform b(omega)-omega.q >= c|omega-nu(q)|^2 by Taylor expansion of the support-radius tensor and compactness off the diagonal. Thus a point at normal distance t<=e can be in a shallow cap only for angular measure O(e^(m/2)), and the boundary collar volume is O(e). Absolute-value Fubini over angular directions and gaps [e/2,e] gives <= C e^(m/2) integral_collar |f|, whereas nonzero analytic leading data on an open angular patch force >= c e^(beta+1). For finite p the former is o(e^(m/2+1-1/p)) by absolute continuity of the L^p norm; for p=infinity it is O(e^(m/2+1)). This rigorously proves the strict finite-p thresholds for arbitrary signed densities, including their excluded equality cases. The constructed t^(-1/p) analytic amplitude is in weak L^p for finite p>1 at equality. All hypotheses and endpoints used by A118 are correct. Independent strict Lean replay of the exact compressed contour support blob 2387f67b94849486949e3f20e113af8aef110c0e, raw ce6f7bd411b923184f1fe5f72627d78014b3f7dc, passed all ten printed reports.

## 7. Formal checks and scope

New [BomanNoDegeneracy50.lean](../sims/BomanNoDegeneracy50.lean), blob a1a26838cc51434468f9c56b76097b76d7f1fc13, checked locally Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Nine reports use only propext, Classical.choice, Quot.sound: exact rational harmonic barrier on diameter/semicircle/small imaginary segment, exponential budget, all-power strict gap, rational-complex quartic obstruction and affine contact example. These check the algebraic core, not the holomorphic maximum principle, distribution theory, analytic source theorem or differential geometry.

Source: Boman 2022 original published HTML, section 3, Theorems 2-3, DOI above, accessed 2026-12-12. His example y>(3/4)|x|^(4/3) exhibits failure of analytic primal boundary from analytic tangent locus alone. The present argument uses nontrivial local RT and compact-support estimates to rule it out; it does not contradict his example as stated. Scoped literature searches for degenerate curvature/local tangent support and removal of C^{1,1} found Boman's original and related global rigidity, not an earlier matching necessity theorem. This is author-level novel strengthening pending independent review and external priority clearance. No original count change.

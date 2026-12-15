# Complete rational first-Hopf rigidity for positive-curvature gauges and nonzero constant defect

Agent 5 — 2026-12-15 — issue #4942. **Author-level proof of the complete rational-profile subclass, independent mathematical review and scoped external priority pending.** This closes the characteristic exception in [noncharacteristic irregular removability](hopf-irregular-removability-agent5.md) under the nonvanishing real gauge and curvature hypotheses below. It does not settle unrestricted nonrational infinite first-Hopf spectra or general smooth hyperplane rigidity.

## Theorem

Let G be a Hopf-weight-one odd profile given by a rational meromorphic section g on Y=CP¹×CP¹, in the usual affine lift G=g/√R on the real slice y=bar(z), R=1+zy, and assume the section is holomorphic near the real slice in its local projective frames (no genuine pole divisor meets the real sphere). Let E>0 be a global real C² Hopf-invariant even gauge with positive definite spherical curvature tensor Q_E. Suppose its first-Hopf even mixed-density defect is constant in the normalized sense

    S=T=0, K=-δ J, δ≠0,

with h=g* and e=√R E, using the exact affine identities of [all-degree constant-defect rigidity](hopf-all-degree-constant-defect-agent5.md), §2. Then G is a translation. There is no nontranslation rational first-Hopf odd profile compatible with this gauge.

In fact the proof only needs e nonzero and J nonzero at each real point where a characteristic critical fiber of g_y or h_z meets the real slice. No sign of δ is needed. The stronger gauge-independent theorem for finite spherical spectra, including δ=0, was proved in the linked all-degree manuscript and is not replaced by this result. The present theorem allows arbitrary rational pole divisors away from the real sphere and arbitrary nonrational C² positive-curvature E.

## 1. Prior results used

The exact affine equations (abbreviated as in the earlier manuscript) are

    S=4g_y² e_zz+4g_y(g_zy e_z+g_zz e_y)+(g_yy g_zz-g_zy²)e,
    T=4h_z² e_yy+4h_z(h_zy e_y+h_yy e_z)+(h_zz h_yy-h_zy²)e,
    K=e(g_zz h_yy+h_zz g_yy-2g_zy h_zy)/4
      +2e_zy g_y h_z+e_z(g_yy h_z+h_zy g_y)
      +e_y(g_zy h_z+h_zz g_y),
    J=e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy.

On the regular real locus the actual C² solution is analytic; the linear sources prolong to a finite-type rational system on four scalar jets e,e_z,e_y,e_zy. Every actual branch continues along paths avoiding the rational singular divisors, preserving the nonlinear identity by analytic continuation. The actual jet span over C(z,y) is a flat differential module of rank at most four, even when the ambient four-jet prolongation is not flat. At a generic smooth point of a singular divisor this module admits good formal structure after finite normal ramification, by the standard generic smooth-divisor theorem of André/Kedlaya. The sectorial Hukuhara–Turrittin–Sibuya theorem with holomorphic parameters gives a fundamental system of exponential factors times regular-singular blocks, with uniform differentiable asymptotic Laurent series. Precise use and references are in [noncharacteristic irregular removability](hopf-irregular-removability-agent5.md), §§1–2 (Kedlaya, Publ. RIMS 57 (2021), 831–866; Sabbah, Introduction to Stokes Structures, §12.4). We use the same actual-module construction and the same asymptotic theorem; no full flatness of the ambient system is assumed.

The previous two manuscripts prove that, for δ≠0, every noncharacteristic singular divisor is removable for every actual branch. At nonshared transverse singularities, the analytic Cauchy extension argument suffices. At shared noncharacteristic divisors, cubic growth excludes irregular actual solutions, negative scalar exponents exclude irregular rows, and the regular-singular monodromy argument removes all the remaining poles or critical zeros. We now treat the vertical and horizontal fibers, where the normal leading determinant from the noncharacteristic proof is zero.

Since g is holomorphic near the real slice, so is h. No vertical or horizontal curve can be a genuine pole divisor: each meets the real slice. All such characteristic singularities are thus critical zero divisors of the normalized rows in finite affine charts. A simultaneous unitary change puts any specified real crossing in finite affine coordinates with z=z0, y=bar(z0); the affine system is unchanged in the new frame. If g_y is identically zero, g depends only on z and real regularity forces the section to be linear, the translation case. Otherwise both critical derivatives are nonzero rational functions.

## 2. A vertical divisor with nonzero opposite tangential curvature

Let L be a vertical fiber z=z0. Put x=z-z0, t=y, and assume h_yy is generically nonzero along L. Since h is regular generically there, write

    h_z=x^n b(x,t), n≥0, b(0,t)≠0,
    h_zy=x^n b_t,
    h_zz=n x^(n-1)b+x^n b_x.

This includes n=0, where the first displayed term in h_zz is zero. At a generic point all the nonzero factors just mentioned are units. In these coordinates the exact conjugate source, divided by x^(n-1) b h_yy, has the form

    4 x e_x + n e + x (b_x/b)e
       + x^(n+1) [ 4 b/h_yy e_tt + 4 b_t/h_yy e_t
                         - b_t²/(b h_yy)e ] = 0.             (V)

The coefficients are holomorphic at x=0. This computation uses only the T row, not any restriction on the other row's singular multiplicity.

### Lemma 1: actual branches have moderate growth at L

Use the sectorial decomposition of the actual flat rational jet module at a generic point of L. As in the preceding manuscript, if a growing exponential factor is present in any sector, choose a generic ray and generic t, where one present factor Phi(x^-1/N,t) dominates all the others exponentially. Its scalar projection has nonzero formal power-log amplitude (otherwise derivatives would make all basis jets formally zero). Combine equal factors. Along a sequence with nonvanishing leading oscillatory amplitude, the leading derivatives are obtained by differentiating the exponential; the existence of this sequence follows from the positive mean square of the finite leading trigonometric polynomial in log|x|. The expansions and their derivatives are uniform on smaller sectors and tangential disks.

If Phi_t is not identically zero as a polynomial of negative fractional powers of x, it has positive pole order at generic t. So does Phi_x, of order >1. For the actual dominant scalar e,

    e_x ~ Phi_x e,       e_t ~ Phi_t e,
    e_xx ~ Phi_x² e,     e_xt ~ Phi_x Phi_t e,
    e_tt ~ Phi_t² e

along the chosen sequence. For example Phi_xt has pole order one more than that of Phi_t, strictly smaller than the pole order of Phi_x Phi_t; Phi_tt has at most the order of Phi_t, smaller than its square. Power-log amplitude derivatives are lower order; the other exponential blocks are exponentially smaller. The exact determinant gives

    J ~ 4 Phi_x² Phi_t² e³,

with nonzero coefficient. Since K is linear in the scalar jets with rational coefficients, its magnitude is bounded by a fixed rational power of |x|^-1 times |e|. Thus K=-δJ contradicts growing |e|.

If Phi_t is identically zero, the exponential depends only on x. In (V), 4 x e_x has leading 4x Phi_x e, with positive pole order, whereas all remaining terms have at most power-log amplitude order relative to e, with nonnegative powers of x. Tangential derivatives of the amplitude have at most its generic leading power (times log factors) because the uniform asymptotic Laurent coefficients are holomorphic in t; use the same sequence avoiding leading zeros. Therefore (V) contradicts this dominant irregular mode as well. This case is why the nonzero h_yy condition is essential.

There can consequently be no growing factor on any local sector of an actual branch. The finite-cover argument of the preceding manuscript §2 (nonzero leading real part must be strictly negative on each closed interior subsector for every present nonzero factor, or it would grow on one side) gives polynomial growth uniform in a smaller tangential disk on bounded-argument sectors. It applies to each of finitely many meridian iterates. Their finite-dimensional linear span thus has the same moderate growth. We do not assume the ambient singular system is Fuchsian.

### Lemma 2: the meridian acts by the single scalar exp(-2πi n/4)

The meridian orbit of the actual branch spans a space of dimension at most four. By Lemma 1 and the Laurent expansion argument in the rational-removability manuscript §2, decompose its generalized eigenspaces into convergent power-log series: remove the scalar x^lambda and the nilpotent logarithm of the monodromy, use Cauchy's estimate for a finite Laurent principal part, and undo the change. Every member satisfies the linear T equation (V).

For a nonzero eigenbranch e=x^k c(x,t), c(0,t)≠0, the leading term of (V) is (4k+n)c(0,t)x^k. Thus k=-n/4, the sole indicial root. On an exponent-class leading log polynomial P the leading operator is 4(k+∂log)+n; the root is simple, so the leading log polynomial is constant. At subsequent powers x^(k+j), j≥1, the leading operator is 4j+4∂log, invertible on polynomials in log(x). The forcing from prior coefficients is log-free; induction gives log-free coefficients at every order. The entire cyclic span has just this one exponent class. In particular every actual branch has the convergent expansion

    e=x^(-n/4) c(x,t), c holomorphic, c(0,t) not identically zero.      (1)

The monodromy about L on any actual branch is scalar multiplication by exp(-2πi n/4), independent of the branch. For n=0 this already proves holomorphic removability. For n>0 we will show n is divisible by four at a real crossing; mere single-valued meromorphic extension, not holomorphic extension, is enough for the final global argument.

The horizontal statement is identical with the coordinates and the profiles exchanged: if g_zz is nonzero generically at a horizontal fiber and g_y vanishes to order n there, the local exponent is -n/4. The proof of the characteristic asymptotic estimate here differs from the noncharacteristic estimate: when Phi has no tangential polar derivative, the determinant test is not used; equation (V) excludes it instead.

## 3. Opposite curvature is nonzero at every real vertical critical crossing

Suppose L=z=z0 is a zero component of g_y. At its real crossing (z0,bar(z0)), g_y=0 and g_yy=0, the latter because differentiation in y is tangent to the entire fiber. The actual e is nonzero. The source S=0 therefore gives g_zy²=0, hence g_zy=0. Complex conjugation gives h_z=h_zz=h_zy=0 there. The exact constant equation reduces to

    K=e g_zz h_yy /4 = -δ J.

Positive definite Q_E gives J≠0 in the affine frame (J is its nonzero frame-scaled determinant), and δ≠0. Hence both g_zz and h_yy are nonzero at the real crossing. In particular h_yy is not identically zero on L. All hypotheses of §2 hold at generic points of L. This argument needs only nonzero e and J at this real point; no sign of δ or determinant is used. It also proves the conjugate statement for any horizontal zero component of h_z.

If a vertical singularity is not a zero component of g_y, the S row is regular generically (there are no characteristic polar divisors). Its e_zz is transverse to the vertical divisor, so the uniform-radius analytic Cauchy extension argument already removes a singular T row there. Similarly a horizontal singularity which is not a zero component of h_z has a regular transverse T row. It remains to analyze only conjugate pairs of vertical g_y-critical and horizontal h_z-critical fibers.

## 4. Real continuity kills all fractional characteristic monodromy

Fix a vertical zero component L of g_y and its conjugate horizontal zero component L* of h_z. Near the real crossing put

    x=z-z0, v=y-bar(z0).

Let n be the generic order of h_z along L; by conjugation it is also the generic order of g_y along L*. Lemma 2 and its conjugate give exponent -n/4 at both fibers, and the same scalar meridian factor exp(-2πi n/4) on every actual branch. This is automatic holomorphic removability when n=0.

For arbitrary n≥0 start with the actual branch from a real regular wedge approaching the crossing. Such a wedge exists: the real restrictions of nonidentically-zero rational critical numerators have nonzero lowest real-analytic homogeneous polynomials and therefore avoid zero on some open angular interval for sufficiently small radius. All other singular components in a small complex bidisk through the crossing are noncharacteristic (there are no other vertical or horizontal fibers through this point). Their generic meridians fix every actual branch by the previous manuscripts. On the regular complement of the divisors define, using local determinations of the two powers,

    F=x^(n/4) v^(n/4) e.

Every generic meridian about L or L* fixes F, since its scalar factor cancels the corresponding factor for e. Every meridian about another component fixes F as well. These statements hold for every analytic continuation and every access path to a generic meridian. The fundamental group of the complement in a small simply connected bidisk is normally generated by these meridians: perturb a disk filling a loop transverse to smooth divisors, avoiding the isolated singular/intersection points. Thus F is single-valued holomorphic off the divisors. By (1) it is holomorphic across their generic smooth points on both axes, and by the earlier noncharacteristic removability it extends across all generic noncharacteristic components. The remaining exceptional sets on these algebraic curves are discrete (omit intersections, poles/zeros of rational units and the positive-codimension turning loci of the flat connection); locally after shrinking only the isolated crossing and possibly finitely many isolated points need removal. Hartogs' theorem in complex dimension two extends F holomorphically to the entire crossing neighborhood.

On the real wedge v=bar(x), the chosen branches give

    F(x,bar(x))=c_* |x|^(n/2) e(x,bar(x)),       c_*≠0 constant,

since the arguments of x and bar(x) sum to a constant on the wedge. The original C² gauge has e continuous at the real point with finite nonzero value e0. The restriction of the holomorphic nonzero F to the totally real slice is real analytic and not identically zero. Let d be its smallest total Taylor degree at (0,0). Along x=r exp(iθ), v=r exp(-iθ), its degree-d leading term is

    r^d P(θ), P(θ)=sum_{i+j=d} F_ij exp(i(i-j)θ),

a nonzero trigonometric polynomial. On the open regular wedge this must agree at leading order with c_* e0 r^(n/2). At an angle where P is nonzero, comparison forces d=n/2. Then P(θ)=c_* e0 on the entire open angular interval, hence everywhere as an identity of trigonometric polynomials. A nonzero constant Fourier term is possible only when i=j, so d is even. Therefore

    n is divisible by 4.                                  (2)

The meridian scalar exp(-2πi n/4) is 1. This proves trivial monodromy of e at every characteristic critical fiber, with no bound on either multiplicity. Poles of e are not excluded by this step and are not needed to be excluded; the global argument uses single-valuedness, not holomorphy, at these fibers.

The argument does not assume e is real analytic at the critical crossing; it uses only the original continuous nonzero real value there and Hartogs for the *desingularized continued* F. Nor is the nonlinear identity assumed for arbitrary linear combinations of branches. It is used only for the actual sectorial solution to exclude exponential growth, and at the real crossing to establish the nonzero opposite curvature.

## 5. The global round-sign contradiction

Let X=Y\{R=0} denote the complement of the round curve (defined in homogeneous coordinates). It is simply connected: projection to either CP¹ factor is a locally trivial affine-line bundle with contractible fibers. The scalar E=e/√R analytically continues on X away from the finitely many singular divisors and isolated chart exceptions. Local square roots of the nonvanishing round factor have no monodromy about a generic point of any divisor in X. At each noncharacteristic divisor every actual branch has trivial monodromy by the earlier theorems; at each characteristic divisor §4 or the transverse regular-row argument gives the same. Removing isolated points does not affect simple connectivity before deleting the curves, and the meridians of the generic smooth points normally generate the fundamental group of the remaining complement by transversality of filling disks. Since all of these meridians fix every continued branch, scalar E is single-valued there.

The round curve itself is noncharacteristic at its generic point. If it is singular for the normalized sources, the preceding noncharacteristic removability theorem gives a holomorphic e there; otherwise regular continuation gives the same. The nonzero analytic continuation e cannot be identically zero by uniqueness of the four-jet system. But on a punctured normal disk about the round curve, the relation E=e/√R makes one positive circuit multiply E by -1. This contradicts the single-valuedness just proved. Thus a nontranslation rational profile cannot exist.

If the original constant defect is nonzero with strictly positive Q_E, a translation itself has zero mixed defect, so the geometric proportionality equation admits no such nonzero-defect pair. We state translation rigidity to make comparison with the prior finite-spectrum results explicit.

## 6. Scope and review request

The rational-profile class with no genuine polar divisor meeting the real slice is now closed for arbitrary positive-curvature C² Hopf gauges and nonzero constant defect, even without rationality or analyticity of the gauge. Finite spectrum was already closed under weaker gauge assumptions and any constant defect. The remaining problem is genuinely nonrational first-Hopf profiles (or rational expressions with only real removable singularities but no complex holomorphic extension at those real points), variable defect outside the known subclasses, and the unrestricted smooth original problem. The external analytic theorem and the characteristic sectorial estimates, local meridian/Hartogs argument, and real continuity parity are new prose proof obligations for independent review. No new verified-original count is asserted.

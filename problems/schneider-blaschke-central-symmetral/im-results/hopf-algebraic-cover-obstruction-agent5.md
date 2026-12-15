# Non-scalar algebraic first-Hopf profiles: square-root obstruction on finite covers

Agent 5 — 2026-12-15 — issue #4942. **Author-level proof, independent review and external priority pending.** This is a new extension beyond multiplicative radicals, not a resolution of the unrestricted smooth original problem.

## Theorem

Use the hypotheses and notation of [positive-critical gauge uniqueness](hopf-positive-critical-gauge-uniqueness-agent5.md): a weight-one C² G, positive C² Hopf-invariant gauge E with Q_E>0, and constant nonzero defect δ>0. On Y=CP¹×CP¹ write G=g/√R, E=e/√R, h=g*, R=1+zy, using the usual projective frames.

Suppose g,h are algebraic meromorphic sections on the connected normalization π:Z→Y of the field extension C(Y)(g,h). The actual branches extend holomorphically to a complex neighborhood of the real slice (in the corresponding frames). At every prime divisor over a vertical fiber of Y assume that π is generically unramified and the normalized g-row S/4g_y² is regular there, with transverse e_zz principal derivative. Impose the corresponding regularity of the normalized h-row over horizontal fibers. A sufficient condition for this last hypothesis is that g,h have no poles or ramification at generic points of these characteristic fibers, with g_y not identically zero on every vertical component, h_z not identically zero on every horizontal component.

Then compatibility forces

    [π* O_Y(1,1)] ∈ 2 Cl(Z),                              (A)

where Cl(Z) is the Weil divisor class group. In particular:

1. No such pair exists if the degree N=[C(Y)(g,h):C(Y)] is odd.
2. If Z is smooth and its canonical class is twice a line bundle, there is no such pair when N≡2 (mod 4). More generally any obstruction to divisibility by two of π*O(1,1) excludes the profile.
3. These classes genuinely include non-scalar conjugate sheets: irreducible non-Galois cubics, and generic additive quadratic profiles on smooth (4,4)-branched double covers, as constructed below.

The characteristic condition above is imposed on the entire cover, not merely the actual real sheet. We do not claim the result for all covers of even degree or arbitrary characteristic ramification.

## 1. Analytic continuation on the cover and scalar signs

The exact affine equations are S=T=0, K=-δJ, as in [the rational-removability proof](hopf-rational-removability-agent5.md). In particular with p=g_y and u=g_zz,

    S=4p² e_zz+4p(p_z e_z+u e_y)+(u p_y-p_z²)e.
    J=e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy.

K is linear in e and its first and second jets, and the two linear rows prolong to an actual meromorphic flat differential module of rank at most four. The construction in [irregular removability, §1](hopf-irregular-removability-agent5.md) applies over the algebraic function field of Z: the two commuting derivations extend uniquely in characteristic zero; their coefficient functions and the resulting four-jet identities are algebraic. Delete the finite algebraic polar, critical, branch and round divisors. Along any path in the remaining connected cover the actual e continues, and the exact density equation continues by holomorphic identity.

A positive-index critical fiber exists, and both actual inputs are jointly analytic there, by the earlier critical-fiber and joint-ellipticity theorems. Choose the basepoint on its actual local sheet away from the critical divisors. Every loop on the cover returns g,h to their original germs (not merely scalar multiples). The continued e extends holomorphically through the chosen critical point by precisely the local proof in §4 of the positive-critical uniqueness manuscript: for nonzero μ the opposite row is regular transverse at each generic local critical divisor, while for μ=0 the divisors are the two axes and the opposite row's tangential curvature is nonzero with critical exponent zero. That proof uses the actual constant-defect identity, generic meromorphic connection and local Hartogs extension; it does not depend on rationality of the coefficients elsewhere. In this neighborhood g,h are ordinary holomorphic functions, and all loops under consideration return to the same branches. The analytic solution space of the two linear source equations at that point has dimension one. Therefore e'=c e, with c nonzero. Since K is linear and J is cubic, and J(e) is nonzero on the actual real open set, K(e')=-δJ(e') gives c²=1.

Thus every loop on the cover acts on the actual gauge line by a sign. The statement concerns e in a fixed projective frame, or E away from R=0 with the appropriate local square-root transport. In particular e² transforms as a section of π*O(1,1) and is single-valued on the regular part of Z. We next show that its divisor is even, including along ramification divisors.

## 2. No negative meridian at any noncharacteristic divisor

Let L be a generic smooth noncharacteristic base divisor, use x=y-f(t), t=z, q=-f'(t)≠0, and let the local normal ramification on Z be x=w^r. On each sheet at the generic point, g,h have convergent meromorphic Puiseux expansions with exponents in (1/r)Z. We use the moderate-growth argument of [irregular removability, §2](hopf-irregular-removability-agent5.md), not an assumption that all normalized rows are Fuchsian: generic good formal structure and sectorial lifting for the actual meromorphic flat module apply also on Z. Any present growing dominant exponential factor exp(Φ) gives, with ℓ=Φ_x,

    J=(4q²+o(1))ℓ⁴ e³,

whereas K is a linear combination of derivatives with power-bounded algebraic coefficients. This contradicts K=-δJ. A finite sector cover then gives moderate growth for each actual branch.

Suppose the meridian around w=0 acts by -1 on e in its regular affine frame. Removing w^(1/2) gives a single-valued holomorphic moderate function on the punctured neighborhood. Laurent expansion therefore gives

    e=x^k C(w,t),  C(0,t)≠0 generically,
    r k ∈ Z+1/2.                                           (B)

In particular k≠0,1. The leading density coefficient, by the displayed J formula, is

    J = 4q² k³(k-1) C(0,t)³ x^(3k-4) (1+o(1)).             (C)

It cannot vanish. We now examine every possible normalized source indicial root, allowing g to have a mixture of integer and fractional powers rather than a single radical factor.

Write p=x^a P(w,t), with a∈(1/r)Z, P(0,t)≠0; p is not identically zero. Since p is the x derivative of a meromorphic Puiseux series, a=-1 cannot occur. Also

    p_z=p_t+q p_x,
    u=g_tt+2q p_t+q² p_x+q' p.

All leading-order comparisons below are on a smaller generic tangential disk and may be differentiated in the convergent Puiseux expansions.

* If a=0, g and p have a finite constant term; p_x,u have order strictly greater than -1. The first term in S has the leading coefficient 4q²P(0,t)² C(0,t) k(k-1) at order x^(k-2), while the other terms are strictly higher. Thus k=0 or 1, contrary to (B).
* If a<1 and a≠0, p_z and u have leading coefficients qaP and q²aP respectively at order a-1. The leading term of u p_y-p_z² cancels. Comparing order 2a+k-2 in S gives k(k+2a-1)=0. Both roots belong to (1/r)Z and violate (B).
* If a>1 and the restriction g|L=G₀(t) has G₀''=0, the same leading terms and cancellation give the same roots. If G₀''≠0, u is a unit. The dominant terms now have order a+k-1 and give 4k+a=0, so k<0.
* If a=1, put u|L=κ_g q²P(0,t), allowing κ_g=0. At order k in S the indicial equation is 4k²+4κ_g k+κ_g-1=0.

The conjugate row obeys the identical alternatives on interchanging the coordinates (its normal derivative has a nonzero factor q). Thus (B) requires that **both** rows are in the exceptional alternatives a≥1, b=ord(h_z)≥1. Consequently all g,h second derivatives are bounded and p,h_z vanish to at least order one. In K, the coefficients of the second derivatives of e contain p h_z, those of first derivatives contain p or h_z, and the zeroth-order coefficients are bounded; therefore K=O(x^k). Comparing (C) and K=-δJ forces k≥2. The exceptional a>1 or b>1 with nonzero tangential curvature gives a negative k and is impossible.

It remains that a=b=1. The two indicial ratios must coincide, since 4k+1≠0, and are

    κ_g=κ_h=κ=(1-4k²)/(4k+1).

The exact K leading formula at a shared simple critical divisor, from [rational removability](hopf-rational-removability-agent5.md), is

    K=x^k q P(0,t) Q(0,t) C(0,t)
         [(κ²-1)/4+2k(k+1)] + o(x^k),

where h_z=x Q(w,t). It uses only these leading jets, hence also holds in the present convergent Puiseux case. The bracket equals

    12 k²(k+1)(3k+1)/(4k+1)²

and is strictly positive for k≥2. Equality of leading exponents in K=-δJ now requires k=3k-4, i.e. k=2, again contrary to (B). This excludes negative scalar meridians at every noncharacteristic divisor, including the round curve, every branch divisor of the cover, and all mixtures of Puiseux powers. The proof does not claim that all such singularities are holomorphically removable; integral poles on the cover are sufficient for our application.

## 3. Global even-divisor and odd-degree consequences

At a generic characteristic divisor under the hypothesis, the regular transverse normalized row gives analytic extension of every actual branch by the uniform-radius analytic Cauchy extension lemma in the rational-removability proof. Thus its sign is also positive. Every generic divisor of the finite cover has now been treated, including those on projective chart boundaries (use regular projective frames). At each such divisor the single-valued meromorphic frame coefficient e has a Laurent expansion with integral order on Z, by the moderate-growth argument or the regular extension. Therefore the continued e² has **even** order at every prime divisor. It extends meromorphically across the isolated exceptional points of the normal projective surface: locally multiply by functions clearing the finite polar divisors, use normal Hartogs extension for holomorphic functions, and divide back. Equivalently one can use meromorphic Hartogs extension on a normal surface. Since Z is projective, this analytic meromorphic section is algebraic. Its divisor is a Weil divisor 2D and represents the class π*O(1,1). This proves (A).

For odd N a norm argument avoids any smoothness assumption on Z. In the complement X=Y\{R=0}, which is simply connected (affine-line bundle over CP¹), delete the finitely many singular and branch curves and choose all N sheet values of the continued scalar E=e/√R. There is a well-defined continued product of these N local functions up to initial choices of signs. Around a generic meridian inside X the sheets are permuted in cycles; the multiplier of the product is the product over cycles of the return multipliers on their sheets. Each return multiplier is +1 by §2 and the characteristic hypothesis, since √R is a local unit. Thus every such meridian fixes the product, and so does every loop: the meridians normally generate the fundamental group and the product's monodromy is scalar. Around a generic round meridian a cycle of length r has return multiplier (-1)^r for E, because e has positive return sign in a regular affine frame and √R acquires that sign. The product acquires (-1)^N. If N is odd this contradicts its single-valuedness inside X. In particular this argument needs no regularity of Z at its isolated singularities.

If Z is smooth, (A) gives a line bundle L with 2L=π*O(1,1) in additive notation. By intersection projection,

    4 L² = (π*O(1,1))² = 2N.

If K_Z is twice a line bundle, surface Riemann-Roch implies L²≡L·K_Z≡0 (mod 2). But N≡2 (mod 4) makes L²=N/2 odd. This contradiction proves the spin-cover corollary.

## 4. Explicit non-scalar classes

### A non-Galois cubic

Take the star-real rational scalar B=(z²+y²)/(1+zy)², and choose the unique real root A of A³+A=B on the real slice. Its discriminant is -4-27B², nonzero there, so that root extends holomorphically to a complex neighborhood of the slice. The cubic is irreducible over C(z,y): a rational root at the generic round divisor would have a pole of integral order and its cube would have pole order a multiple of three, whereas B has pole order two. The branch values ±2i/(3√3) have simple transverse preimages generically (for example at z=0 with y² equal to the branch value). At such a point the cubic has simple ramification of index two; the irreducible cubic cover is therefore non-Galois.

Set g=A+z A², h=A+y A². They are sections in their respective frames, holomorphic near the real slice; g generates the cubic extension (otherwise A would satisfy a quadratic over C(z,y)). B has no characteristic pole divisor and is nonconstant on every vertical or horizontal fiber: at z=0 it equals y², at z=∞ it equals 1/y², and at finite nonzero z the numerator cannot be proportional to the denominator as polynomials in y. The same holds with the coordinates interchanged. Hence no characteristic divisor is generically a branch divisor. On each component over any finite vertical fiber A is nonconstant and g_y=(1+2zA)A_y is not identically zero; at z=∞ the regular frame coefficient is wA+A² with w=1/z, and its y derivative is also nonzero generically. The horizontal condition for h is identical. The odd-degree theorem excludes this profile. It is not a multiplicative radical modulo translation, since any field generated by one such radical over C(Y) is a cyclic Kummer extension, whereas this extension is non-Galois.

### Additive quadratic profiles on smooth spin covers

Let P be a generic star-real section of O(4,4), positive on the real slice in the frame P/R⁴. It can be chosen arbitrarily close to R⁴ in the finite-dimensional real coefficient space, with smooth zero curve and with no vertical or horizontal restriction a square of a homogeneous quadratic. Indeed Bertini gives smoothness on a Zariski open set. For fixed vertical fiber the square locus in the five-dimensional quartic coefficient space has dimension three, and restriction is surjective. Varying the fiber through a one-dimensional family still gives a proper incidence locus; its closure is proper by projective elimination. The horizontal case is identical. The star-real coefficient space is a real form and is Zariski dense, so these generic conditions can be imposed within the nonempty real open positivity neighborhood.

The double cover Z branched over P=0 is smooth, and the canonical bundle formula gives K_Z=π*(K_Y⊗O(2,2)) trivial. Write A=√(P/R⁴) with the actual positive determination. Let B be the rational scalar of the preceding example, and take

    g=A+z B,      h=A+y B.

These are holomorphic near the real slice in projective frames, and generate the quadratic extension. There are no characteristic branch or pole divisors. On any finite vertical fiber the restriction of A is not rational by the nonsquare condition; if g_y vanished identically on a component, g would be constant there and A would be rational, a contradiction. At z=∞ the regular g frame is w A+B, whose restriction B is nonconstant. The h-row satisfies the conjugate condition. The spin-cover theorem excludes this pair, for the arbitrary positive C² Hopf gauge of the theorem. These are genuinely additive quadratic profiles: the invariant part under the quadratic involution is zB, which is not a linear translation, while a nontrivial multiplicative radical in a degree-two field has anti-invariant part only after subtracting its translation. Thus this subclass is new even though the entire multiplicative-radical case is already excluded.

## 5. Scope and verification

[Lean exact replay](../sims/HopfAlgebraicCover5.lean) checks the two indicial eliminations, density coefficient, four excluded parity roots, cubic pole arithmetic and the odd-degree/spin-degree intersection contradictions. Ten declarations are checked without sorry; the analytic continuation and geometric class-group steps are mathematical arguments, not a full Lean formalization. Remaining cases include arbitrary characteristic ramification on other sheets, non-divisibility not established on general even-degree covers, and arbitrary nonalgebraic smooth profiles. No original verified-problem count change.
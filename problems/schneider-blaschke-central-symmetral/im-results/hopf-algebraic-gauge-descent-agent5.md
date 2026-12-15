# Algebraic gauge descent by first-derivative removability: all finite cover degrees

Agent 5 — 2026-12-15 — issue #4942. **Author-level proof, independent review and external priority pending.** This strengthens the finite-cover square-root obstruction to all degrees under the same characteristic-fiber regularity hypothesis. The unrestricted smooth problem remains open.

## Theorem

Let E,G satisfy the hypotheses of [positive-critical gauge uniqueness](hopf-positive-critical-gauge-uniqueness-agent5.md): positive C² Hopf-invariant gauge E with Q_E>0, C² weight-one profile G, and constant normalized defect δ>0. On Y=CP¹×CP¹ write G=g/√R, E=e/√R, h=g*, R=1+zy, in projective frames.

Suppose the connected normalization π:Z→Y of C(Y)(g,h) is finite, and the actual branches g,h extend holomorphically near the real slice. Assume, as in [the finite-cover obstruction](hopf-algebraic-cover-obstruction-agent5.md), that at each generic vertical component the cover is unramified and the normalized g-row S/4g_y² is regular and transverse (and analogously at horizontal components for the h-row). Then there is no compatible pair. **No degree, Galois, divisor-class, or spin condition on the algebraic extension is required.** In particular this closes arbitrary algebraic sheet permutations under the characteristic hypothesis, not only odd-degree or radical profiles.

The stronger local conclusion is that, at a generic point over every noncharacteristic divisor, every actual continued branch of e and its first base derivatives are bounded, after finite normal ramification. The local proof also applies to a characteristic component whenever an independent argument gives extension with bounded first base derivatives there.

## 1. Scalar monodromy and the equations

The [finite-cover proof, §1](hopf-algebraic-cover-obstruction-agent5.md) establishes the scalar sign property on Z. It uses the actual finite-rank (at most four) meromorphic flat jet module over C(Z), continuation of the nonlinear identity, the positive-index critical fiber and its one-dimensional analytic gauge space, and removability at that chosen local real sheet. Thus every loop on the regular part of Z returns e up to sign in a fixed frame. Consequently F=e² is single-valued and transforms as a section of π*O(1,1).

Use p=g_y, u=g_zz, b=h_z. The exact equations are S=T=0, K=-δJ, with

    S=4p² e_zz+4p(p_z e_z+u e_y)+(u p_y-p_z²)e,
    T=conjugate(S),
    K=e(g_zz h_yy+h_zz g_yy-2g_zy h_zy)/4
      +2e_zy p b
      +e_z(g_yy b+h_zy p)+e_y(g_zy b+h_zz p),
    J=e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy.

At a generic noncharacteristic divisor use x=y-f(t), t=z, q=-f'(t)≠0; the local cover has x=w^r. The generic good-formal-structure and sectorial argument in [irregular removability](hopf-irregular-removability-agent5.md) works over C(Z) as verified in the finite-cover proof: any growing dominant exponential factor makes the cubic J grow faster than the power-bounded linear K. Every actual branch therefore has moderate growth. Removing its scalar meridian factor ±1 gives convergent Laurent expansions in a finite ramification (at most a further double cover). Thus we may use exact Puiseux leading powers, with convergent tangential coefficients, no logarithms.

## 2. Two adapted-coordinate cancellations

For any function v, in (x,t) coordinates,

    v_z=v_t+q v_x,     v_y=v_x,
    v_zz=v_tt+2q v_xt+q² v_xx+q'v_x,
    v_zy=v_xt+q v_xx,  v_yy=v_xx.

In particular the exact identity

    g_zz h_yy+h_zz g_yy-2g_zy h_zy
      =(g_tt+q'g_x)h_xx+(h_tt+q'h_x)g_xx-2g_xt h_xt       (1)

cancels the product of the two most singular normal Hessian terms. The corresponding determinant identity is

    v_zz v_yy-v_zy²=(v_tt+q'v_x)v_xx-v_xt².               (2)

The three gradient-square terms in J have leading purely normal contribution 4q² e_x² e_xx; their remaining exact terms contain a tangential derivative or q'e_x³. The [Lean companion](../sims/HopfAlgebraicDescent5.lean) checks these identities over an arbitrary commutative ring.

Whenever the normal orders of p=g_y and b=h_z are a,b_0 with 0<a,b_0≤1, each profile has bounded value and first derivatives, with second derivatives O(x^(a-1)) and O(x^(b_0-1)), respectively. Indeed g=g₀(t)+O(x^(a+1)); h has the identical form in swapped adapted coordinates, whose normal variable equals x times a holomorphic unit. In the common coordinates g_tt,g_xt,g_x and h_tt,h_xt,h_x are bounded, since tangential differentiation at fixed x does not reduce a normal power. Consequently (1) is

    O(x^min(a-1,b_0-1,0)).                                (3)

The improvement over the naive product of second derivatives is essential below.

## 3. No poles or zeros of order strictly between zero and one

Write e=x^k C(w,t), with C nonzero generically at w=0 (allow the further normal ramification above). If k≠0,1 then

    J = 4q² k³(k-1) C(0,t)³ x^(3k-4) (1+o(1)),            (4)

by (2) and the gradient-square terms. Set a=ord_x(p), b_0=ord_x(b). The complete indicial classification in §2 of the finite-cover proof did not require a half-integral exponent: it holds whenever k≠0,1. Namely each row permits the following alternatives:

* a=0 forces k=0 or 1;
* a<1, a≠0, forces k=0 or k=1-2a;
* a>1 and g₀''=0 gives the same two roots;
* a>1 and g₀''≠0 forces k=-a/4;
* a=1 gives 4k²+4κ_g k+κ_g-1=0 for its tangential curvature ratio κ_g.

The swapped alternatives apply to b_0.

If k<0, all allowed possibilities have a,b_0>0. Both profiles have bounded first derivatives, and their second derivatives are O(x^-1) or better (for a<1 use a=(1-k)/2>1/2; for a≥1 they are bounded). Directly from K, K=O(x^(k-2)), whereas (4) has nonzero coefficient at 3k-4<k-2. This contradicts K=-δJ.

If 0<k<1, the only alternatives are

    a,b_0 ∈ {(1-k)/2, 1}.

Thus 0<a,b_0≤1 and a+b_0≥1-k. Apply (3) to the zero-derivative term of K: it has order at least k+min(a-1,b_0-1,0)>-1. Every term with derivatives of e has order at least k+a+b_0-2≥-1. Therefore K=O(x^-1). But (4) has exponent 3k-4<-1 and nonzero coefficient, again a contradiction. Hence e either has a nonzero leading constant or has leading order k≥1. In the second case it and both base first derivatives are bounded.

## 4. A unit gauge cannot have a fractional correction below first order

Suppose now k=0 and some first nonconstant normal correction has exponent α∈(0,1). Write

    e=e₀(t)+x^α e₁(t)+higher powers,

with e₀,e₁ nonzero generically; choose α to be the least such exponent. All normal derivatives used below have the leading coefficients obtained by differentiating this convergent expansion. In particular e_x=αe₁ x^(α-1)(1+o(1)), e_xx=α(α-1)e₁ x^(α-2)(1+o(1)), while e_t and e_tt remain bounded.

We classify the g-row again with p=x^a P(w,t), P(0,t)≠0. The coefficient from its two leading normal derivative terms is

    4q²P(0,t)² e₁ α(α+2a-1) x^(2a+α-2).                 (5)

The exact determinant term of S is ((g_tt+q'p)p_x-p_t²)e, by (2).

If a<0, g_tt has order at least min(0,a+1), the determinant term has order at least 2a-1, and all other terms besides (5) are higher than 2a+α-2. Its coefficient is nonzero, impossible. If a=0, the normal principal second derivative has order α-2, while p_x and g_zz have order strictly greater than -1, so that principal term is strictly leading and nonzero, also impossible.

If a>0, write g=g₀(t)+O(x^(a+1)). The only competitor to (5) at its order or lower is g₀'' p_x e₀, of order a-1 when g₀''≠0. More explicitly: terms with p_t, q'p, or a tangential derivative of e have orders strictly above the leading normal derivative order or the lower order a-1; the term involving g₀'' times e_x has order a+α-1, strictly higher than a-1. If g₀''=0, all those terms are higher than (5) because g_tt=O(x^(a+1)). Thus:
* if a+α<1, (5) is strictly leading and forces a=(1-α)/2;
* if a+α=1, cancellation with the tangential-curvature term is possible, and a=1-α;
* if a+α>1 and g₀''≠0, the curvature term is strictly leading and nonzero; if g₀''=0, (5) is strictly leading and its coefficient is nonzero. Both cases are impossible.

Thus

    a,b_0 ∈ {(1-α)/2, 1-α},

using the identical argument for the swapped row. In particular 0<a,b_0<1 and a+b_0≥1-α.

By (3) the zeroth-order K term is O(x^min(a-1,b_0-1))=O(x^-1). Each first- or second-derivative term of K is O(x^(α+a+b_0-2))=O(x^-1). On the other hand (2) bounds the Hessian determinant contribution to J by O(x^(2α-3)), and all terms in its gradient-square part other than the purely normal product are of strictly higher order than 3α-4. Hence

    J = 4q² α³(α-1) e₁³ x^(3α-4) (1+o(1)),

whose nonzero exponent is strictly below -1. This is inconsistent with K=-δJ.

Therefore a unit branch has no correction below first order. Its Puiseux expansion starts e=e₀(t)+O(x), so both base first derivatives are bounded. Together with §3 this proves the promised first-derivative removability at every generic noncharacteristic divisor, including arbitrary ramification and the round curve. The argument does not assert second-derivative removability or descent by local analysis alone.

## 5. Compact-fiber descent

At generic characteristic components the hypothesis gives ordinary analytic Cauchy extension by the regular transverse row on an unramified sheet, so e and its base derivatives are bounded there too. We have therefore proved generic divisorial boundedness of F=e² and F_z,F_y in each local regular projective frame on Z. Scalar sign monodromy makes F single-valued. It is holomorphic across every generic divisor; the remaining exceptional set has codimension at least two on the normal projective surface and normal Hartogs extension gives a global holomorphic section of π*O(1,1). Likewise the frame coefficients of the first base derivatives extend where needed (or restrict to generic fibers avoiding the isolated exceptional points). No assertion that e itself is a globally single-valued section is required.

Fix a generic finite z. The preimage of this vertical fiber is a compact curve, smooth for generic z after omitting the finite exceptional base values (alternatively take its normalization). In a regular finite y chart, the scalar F_y on each connected covering curve is holomorphic: the preceding bounds include ramification points. At y=∞ let Y=1/y and let F̃ be the regular frame coefficient, so F(z,y)=y F̃(z,1/y). The chain rule on the regular open part gives

    F_y = F̃ - Y F̃_Y.

The right side is bounded and holomorphic on the covering curve at infinity, by the same first-derivative result. Thus F_y is a globally holomorphic scalar function on a compact connected curve, and is constant there. It follows that F_yy=0 on the regular parts of every generic vertical fiber. The same argument on horizontal fibers gives F_zz=0. These identities hold on the entire regular open set by holomorphic identity, since generic fibers are dense.

On a local regular sheet the simultaneous equations F_yy=F_zz=0 imply

    F=A+B z+C y+D zy

with four complex constants. Equality of holomorphic germs continues along every path on the connected regular cover, so F descends to an ordinary section of O(1,1) on Y. In particular no nontrivial extra global section of the cover can occur, even if its line bundle has many such sections. This removes the square-root-divisibility and degree restrictions of the preceding finite-cover theorem.

## 6. The real gauge is an ellipsoid, and contradiction

On the actual real slice, e² is real and strictly positive in every frame. Thus A,D are real, C=conj(B), and the Hermitian form represented by the matrix of the bilinear polynomial is positive definite, including the point at infinity. Therefore

    E²=(A+B z+conj(B)y+D zy)/(1+zy)

is the restriction of a positive definite Hermitian quadratic form to the unit sphere; E is a Hermitian ellipsoidal support. A complex-linear change of coordinates takes it to the round gauge and preserves both the first Hopf harmonic class and the proportional hyperplane brightness condition. [A108's all-spectrum theorem for round/Hermitian gauges](hopf-first-harmonic-rigidity-agent108.md), already proved from the weight-two equation by the weighted commutator gap, forces G to be linear. This has zero curvature defect, contradicting δ>0.

The result holds for arbitrary finite degree and arbitrary non-scalar conjugate sheets. Its only remaining algebraic exceptional locus is a characteristic divisor at which first-base-derivative removability is not proved by the given transverse hypothesis. Such components can arise on non-real sheets even when the actual profile is regular near the real slice. The theorem does not impose global analyticity or algebraicity on the initial gauge.

## Verification and limitations

[HopfAlgebraicDescent5.lean](../sims/HopfAlgebraicDescent5.lean) checks eight exact algebraic identities and integer-scaled valuation inequalities: determinant and mixed Hessian cancellations, full gradient-cubic split, normal derivative indicial coefficient, negative-order dominance, the two lower bounds for the mixed source orders, and subunit density dominance. Local strict Lean 4.36.0-rc2 passes without sorryAx. The convergent analytic continuation, generic Puiseux comparisons, compact-fiber holomorphicity and descent are prose proofs, with explicit dependencies above. Independent review and scoped external priority remain pending. No original verified-problem count change.
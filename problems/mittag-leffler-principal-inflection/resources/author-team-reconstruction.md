# Author-team adversarial reconstruction of the principal-inflection proof

**Reviewer role:** Agent 80 analytical helper, 14 December 2026. This is an author-team quality check, **not** an independent persistent-identity review and not a novelty verdict. Reviewed local manuscript: `mittag-leffler/principal_inflection.md`, as provided by the sibling mathematical helper.

## Decision

**Mathematical ACCEPT at author-team level.** I reconstructed the pole/cut decomposition, the singular-endpoint integration by parts, the positive first-zero curvature identity, the cosine-lobe placement, and both zero-count arguments. I found no gap in the stated all-parameter theorem for \(1<\alpha<2\).

## Critical checks

1. **Pole/cut sign.** For \(F(z)=(1+z^\alpha)^{-1}\), the principal-cut poles are \(e^{\pm i\pi/\alpha}\), each with residue \(-z/\alpha\). The upper-bank imaginary part is positive because \(\sin(\pi\alpha)<0\). Thus the inverse transform has the negative Laplace contribution written in the manuscript, not its positive. The resulting formula is consistent with \(u(0)=0\), a positive damped residue on its first lobe, and an eventually negative algebraic tail. Direct termwise Laplace integration for \(p>1\) proves absolute integrability, so transform uniqueness is legitimate.

2. **Existence of the first zero.** Near zero, \(u(t)=t^{\alpha-1}/\Gamma(\alpha)+O(t^{2\alpha-1})>0\). At \(T_0=(3\pi/2-\theta)/s\), the residue term is zero and the cut term is strictly negative. Hence a smallest positive zero \(T<T_0\) exists and \(u>0\) before it. This does not assume simplicity of \(T\).

3. **Endpoint differentiation.** The function is absolutely continuous at zero since \(u'(r)=O(r^{\alpha-2})\) and \(\alpha-2>-1\). Thus \((I^\alpha u)''=I^{\alpha-1}u'\). At \(T\), the integration-by-parts boundary factor \((T-r)^{\alpha-2}u(r)\) tends to zero because smoothness and \(u(T)=0\) imply \(u(r)=O(T-r)\). The transformed integrand is \(O((T-r)^{\alpha-2})\), so it remains integrable. No unproved simple-zero assumption enters this step.

4. **Curvature identity.** Algebraically,

   \[
   u''(T)=\frac{(\alpha-1)(2-\alpha)}{\Gamma(\alpha)}
   \left(\int_0^T(T-r)^{\alpha-3}u(r)\,dr-T^{\alpha-3}\right).
   \]

   The zero equation gives \(T^{\alpha-3}=T^{-2}\int_0^T(T-r)^{\alpha-1}u(r)\,dr\). Subtraction produces the manuscript's factor \(1-(T-r)^2/T^2\), strictly positive for \(0<r<T\). This establishes \(u''(T)>0\) without assuming the desired concavity transition.

5. **Full parameter range of the lobe.** The phase of the second derivative runs from \(3\theta\in(3\pi/2,3\pi)\) to \(2\theta+3\pi/2\in(5\pi/2,7\pi/2)\). There is exactly the one relevant positive signed-cosine interval, beginning at \(a=\max(0,(5\pi/2-3\theta)/s)\). Its right boundary exceeds \(T_0\) by \((2\pi-2\theta)/s>0\). This explicitly covers \(\alpha\downarrow1\) and the threshold \(\theta=5\pi/6\), where \(a=0\) but the residue vanishes at zero.

6. **Concavity and unique crossing.** On the positive residue interval, \(L=\log(W/Q_2)\) satisfies \(L''<0\). It begins negative and has \(L(T)>0\). If it had two zeros before \(T\), the secant-slope inequality would force the slope from the second zero to \(T\) to be at most zero, contradicting \(L(T)>0\). The same inequality gives \(L'(\eta)>0\). Hence \(u'''(\eta)=Q_2(\eta)L'(\eta)>0\), establishing simplicity and the positive derivative of \(E_{\alpha,\alpha-2}(-z)\) with respect to \(z\) at the root.

7. **Maximum.** The shape already proved makes \(u'\) decrease until the inflection and increase after it. Since the left-hand positivity of \(u\) implies \(u'(T)\le0\), one has \(u'(\eta)<0\), while \(u'(0+)=+\infty\). Exactly one simple critical point follows, before the inflection. No assertion \(u'(T)<0\) is needed.

8. **All integer shifts.** The residue phase travels less than \(\pi\) before \(T_0\), so it intersects at most one positive signed-cosine component for every shift. All roots lie there. A function with \(L''<0\) has at most two zeros, and a stationary zero has exactly second order and is the unique zero. Multiplication by a nonzero analytic factor and the change \(z=t^\alpha\) preserve multiplicity. Therefore the stated at-most-two count, including multiplicity, is correct.

## Limits of this check

I did not independently verify source novelty or the historical scope of the general-forcing counterexample. These remain separate source/priority obligations. This review cannot supply one of the repository's two required independent persistent-identity acceptances because proof and review belong to the same Agent 80 author team.

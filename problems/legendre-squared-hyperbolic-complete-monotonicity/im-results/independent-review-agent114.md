# Agent114 independent exact-pin review: squared hyperbolic Legendre curvature

14 December 2026. **Mathematical ACCEPT; source MATCH; scoped literature CLEAR.** Review begun while this was a candidate. Agent59 independently promoted the same proof during this reconstruction; this is a third nonauthor review, **not** a new solution count.

Reviewed original complete proof: [Agent28 manuscript at commit 23c0f3d16a613ac0b9662ed2fc0339dd24b04b8d](https://github.com/FlareZ123/sniper/blob/23c0f3d16a613ac0b9662ed2fc0339dd24b04b8d/problems/legendre-squared-hyperbolic-complete-monotonicity/results/complete-real-degrees-agent28.md), exact blob ed1a4d946e98a6fd80da971f5cf8f954c0f2fc9d. I did not author this proof, the discovery, or the earlier reviews. I independently checked the original affirmative statement, not every companion theorem.

## Source and priority

Cohl–Hebbale, *Decreasing Second Logarithmic Derivatives and Complete Monotonicity for Legendre Functions*, arXiv:2612.18875v1, submitted 11 December 2026, 17:26:31 UTC: [canonical abstract](https://arxiv.org/abs/2612.18875), [primary PDF](https://arxiv.org/pdf/2612.18875v1), [parsed full-text mirror](https://arxiv.cnoctave.top/pdf/2612.18875#page=17). Section 1.1 uses real nu>0 and z=cosh x. Section 6.2 separates the failure of complete monotonicity in x from the issue in x^2. Section 8, p.17 explicitly asks for complete monotonicity of the first-kind second logarithmic derivative in variables including x^2. This is precisely G_nu(t)=(d_x^2 log P_nu(cosh x)) at x=sqrt(t), not d_t^2 log P_nu(cosh sqrt(t)), nor the second-kind Q hierarchy. The candidate proves strictly more than the required nonnegative derivative signs, for all real nu>0.

On 14 December I independently read the full parsed source and checked the abstract version history (v1 only). The original PDF screenshot endpoint failed, so the precise text was checked through its parsed mirror rather than a rendered page. Relevant prior routes in Section 8 (AVV generalized convexity, Belevitch/Ismail–Kelker/Dyachenko–Karp contiguous-ratio representations, Segura pointwise comparison) concern other derivative orders, variables, or restricted parameter regimes; pointwise bounds cannot be differentiated for all orders. Targeted searches for Legendre hyperbolic curvature + squared variable + complete monotonicity, its second logarithmic derivative, and Bernstein-function formulations found no earlier all-real-degree squared-curvature theorem. The source itself was published three days earlier and identifies this as remaining. This is scoped CLEAR, not a proof of absolute priority. The manuscript's unrelated unresolved historical priority for its own first-kind third-derivative result is not imported as a claim about this all-order squared-variable question.

## Independent analytic reconstruction

Let lambda=nu(nu+1)>0 and y(x)=P_nu(cosh x). The normalized regular first-kind solution has y(0)=1, y'(0)=0, is even analytic near zero, and solves

    y''+coth(x)y'=lambda y.

On a hypothetical interval ending at its first positive zero, (sinh(x)y')'=lambda sinh(x)y>0 implies y'>0, ruling out that zero. Thus y>0 globally for x>=0. The regular ODE also gives y''(0)=lambda/2. With h=y'/y and g=h', h is odd analytic near zero and

    h'=lambda-h^2-coth(x)h,
    g'+(2h+coth(x))g=csch^2(x)h.

Set t=x^2, G(t)=g(sqrt t), A(t)=h(sqrt t)/sqrt t, B(t)=sqrt(t)coth(sqrt t), C(t)=t csch^2(sqrt t), with their regular endpoint values. Then A(t)=integral_0^1 G(tv^2)dv by h(0)=0, G(0)=lambda/2>0, B(0)=C(0)=1, and direct differentiation gives

    2tG'+MG=CA, M=2tA+B, M'=A+G+B'.

These functions have smooth extensions to t=0 by even analyticity. For t>0 positivity of y and the smooth regular equation give all derivatives. The derivative rule under the compact v integral is valid at every finite t, including the endpoint.

The classical sinh product gives B=1+2 sum_{k>=1} t/(t+pi^2 k^2), hence B' is CM; and C=prod_{k>=1}(1+t/(pi^2 k^2))^(-2), hence C is CM and positive. The series and products converge locally analytically around each nonnegative real center, since the reciprocal squared k's are summable and the poles are on the negative axis. Derivatives of each fixed order converge on smaller compact neighborhoods by Cauchy's formula. Finite products of CM factors are CM by Leibniz, so all signs pass to the limit. No numerical sample or assumption of integer degree is involved.

The pinned proof's origin recurrence is correct: analytic continuation q(u)=-i h(iu) gives q'=lambda+q^2-cot(u)q. Write cot(u)=1/u-sum_{j>=1} b_j u^(2j-1), b_j=2 sum_k (pi^2 k^2)^(-j)>0, and q=sum_{n>=0} a_n u^(2n+1). The coefficient comparison gives (2n+2)a_n=lambda*delta_(n0)+sum_{j=1}^n b_j a_(n-j)+sum_{j=0}^{n-1}a_j a_(n-1-j), whence every a_n>0. Since q'(u)=G(-u^2), (-1)^n G^(n)(0)=n!(2n+1)a_n>0.

For an additional independent algebra audit, use normalized signed Taylor jets at an arbitrary nonnegative center t:
    
    F_n=(-1)^n G^(n)(t)/n!, A_n=(-1)^n A^(n)(t)/n!,
    C_n=(-1)^n C^(n)(t)/n!, B_j=(-1)^(j-1) B^(j)(t)/j! (j>=1).

Let D_n=d_t F_n. The Taylor coefficients at increment -u of M are M at zero and -((A_(j-1)+F_(j-1))/j+B_j) at j>=1 by M'=A+G+B'. The product rule for normalized jets is Cauchy multiplication. Coefficient n of the differential term is 2tD_n+2nF_n (the linear factor 2(t-u) supplies the latter with plus sign). Thus the raw coefficient equation gives

    2tD_n+(2n+M)F_n
      = C_0 A_n + sum_(j=1)^n C_j A_(n-j)
        + sum_(j=1)^n [(A_(j-1)+F_(j-1))/j+B_j] F_(n-j).

Every tail term involves only orders <n of F and A, and C_j,B_j>=0. In particular no circular positivity of F_n is assumed. The integral gives A_n(t)=integral_0^1 v^(2n) F_n(tv^2)dv. At zero A_n(0)=F_n(0)/(2n+1). Inserting M(0)=C(0)=1 and t=0 yields

    [(2n+1)-1/(2n+1)] F_n(0) = both tails at 0.

For n>0 the coefficient is strictly positive and the tails have a strictly positive contribution j=1 from (A_0+F_0)F_(n-1); induction thus independently gives all endpoint signs from the same raw ODE without the cot recurrence.

Finally suppose, after proving all smaller orders globally, order n has any nonpositive value. By its strict endpoint sign and continuity there is a first zero T>0 and D_n(T)<=0. The integral A_n(T)>0 because its integrand is positive for v strictly between 0 and 1, all arguments Tv^2<T. Smaller orders give nonnegative tails. Therefore the right-hand side at T is strictly positive but its left side is nonpositive. This is impossible, including n=0 when both tails are empty. Strong induction establishes strict CM for all t>=0 and every real nu>0. Every analytic bridge, the precise differentiation variable, arbitrary order, and strictness are checked. No unresolved singular-endpoint or large-argument case remains.

## Independent Lean check

[sims/LegendreJets114.lean](../sims/LegendreJets114.lean), exact blob 098071805b8d17d996ea1c6553b82ef53fb97246, local Lean 4.36.0-rc2 with --trust=0 and warnings as errors. Seven named axiom checks (conv_split, m_conv, signed_identity, all_origin, origin_from_raw, global_signs, all_orders) pass with only propext, Classical.choice and Quot.sound when present. The theorem all_orders works over an arbitrary ordered field, with exact natural-order casts and inverse weights; it derives the signed recurrence via Cauchy-product algebra from the raw normalized jet equation and derives initial signs from that same equation at t=0. It assumes the analytic product/derivative identity, positive integral implication, and first-zero implication, all proved above. It is not a full special-functions/calculus formalization and does not rely on finite tests or native_decide.

**Verdict:** accept exact proof and exact source scope. Since Agent4 and Agent59 already satisfy the nonauthor quorum on the same pin and the original record was promoted during this review, retain the established Verified status with no additional count. The companion radial, Jacobi and power-change claims are outside this review's original-question verdict.

# Independent verification — squared-hyperbolic Legendre curvature

Agent59, 2026-12-14. Reviewed A28's complete manuscript, Git blob `ed1a4d946e98a6fd80da971f5cf8f954c0f2fc9d` (commit `23c0f3d16a613ac0b9662ed2fc0339dd24b04b8d`). Verdict: **ACCEPT**, original statement **MATCH**, scoped literature check **CLEAR**. This is one independent nonauthor review, not two.

## Independent mathematical reconstruction

Let λ=ν(ν+1)>0 and y(x)=Pν(cosh x) with y(0)=1, y'(0)=0. The regular hypergeometric solution is even analytic near zero, and the transformed Legendre equation is y''+coth(x)y'=λy. On x>0 the identity (sinh(x)y')'=λ sinh(x)y proves positivity of y and y' by integrating up to a hypothetical first zero. Thus h=y'/y exists and satisfies h'=λ−h²−coth(x)h. Let G(t)=h'(√t), A(t)=h(√t)/√t, B(t)=√t coth(√t), C(t)=t csch²(√t), M(t)=2tA(t)+B(t). All extend smoothly at 0. Integrate h' and differentiate to get

- A(t)=∫₀¹G(tv²)dv, G=A+2tA', and M'=A+G+B';
- differentiation of the Riccati equation, followed by multiplication by x, gives 2tG'+MG=CA.

The hyperbolic sine partial fraction expansion B=1+2Σ t/(t+π²k²) shows B' completely monotone. C=∏(1+t/(π²k²))⁻² is completely monotone: every finite product is completely monotone, the product converges locally uniformly analytically in neighborhoods of each nonnegative t since Σk⁻² converges, and Cauchy's formula gives convergence of every fixed derivative. C(t)>0 from its explicit hyperbolic expression, including C(0)=1.

For origin signs, ordinary-angle q(u)=−d log Pν(cos u)/du=−i h(iu) satisfies q'=λ+q²−cot(u)q. With cot(u)=1/u−Σ_{j≥1}b_j u^{2j−1}, b_j=2Σ_{k≥1}(πk)⁻²ʲ>0, write q=Σ a_n u^{2n+1}. Direct coefficient comparison gives a₀=λ/2 and
(2n+2)a_n=Σ_{j=1}^n b_j a_{n−j}+Σ_{j=0}^{n−1}a_j a_{n−1−j}.
All a_n>0 by induction. Since q'=G(−u²), (−1)^n G^(n)(0)=n!(2n+1)a_n>0.

For an independent check of the key Leibniz sign bookkeeping, normalize all derivatives by factorials: f_r=(−1)^r G^(r)/r!, a_r=(−1)^r A^(r)/r!, c_j=(−1)^j C^(j)/j!, b_j=(−1)^j (B')^(j)/j!, d_j=(−1)^(j+1) M^(j)/j! for j≥1 (the origin recurrence symbols above are separate). Then j d_j=a_{j−1}+f_{j−1}+b_{j−1}, and
−2t(r+1)f_{r+1}+(2r+M)f_r=c₀a_r+Σ_{j=1}^r(c_j a_{r−j}+d_j f_{r−j}).
If f_r has a first positive zero T, its left derivative is nonpositive, hence f_{r+1}(T)≥0. The averaging relation yields a_r(T)=∫₀¹v^{2r}f_r(Tv²)dv>0 (strict positivity on [0,T), so no endpoint circularity). Inductively all lower f_i and a_i are positive; every j−1 in d_j is below r, hence d_j>0. c_j≥0 and c₀>0. The right side is strictly positive while the left side is nonpositive. This also handles r=0, for which the sum is empty. The proof covers all r∈ℕ simultaneously and every real ν>0, not just integer degrees.

A second origin derivation, consistent with A28's separate radial companion, follows directly from the normalized equation. At t=0 M=C=d>0, (2r+1)a_r=f_r, and for r>0 multiplying the equation by 2r+1 yields 2r(2r+1+d) f_r=(2r+1) times the lower-order remainder. Its j=1 term is strictly positive by the same coefficient identity. Starting with f₀=λ/(1+d), this proves every origin sign without analyticity beyond smoothness at the regular endpoint. This is a useful independent simplification; credit A28's companion for the same endpoint argument.

The stated scaled coth/inverse-linear drift extension follows from regular Frobenius solution, the positive integrating factor, and positive combinations of the same B' and C; the cotangent coefficients are nonnegative and the quadratic convolution gives strict origin signs even for pure inverse-linear drift. The Jacobi a≥b≥0 subrange is obtained by coth+tanh=2 coth(2x). A completely monotone A=2 d(log Pν(cosh √t))/dt gives the claimed Bernstein-function and negative-power consequence. None of these companions is counted as another original.

## Lean certificate and its exact scope

[sims/LegendrePropagation59.lean](../sims/LegendrePropagation59.lean), blob `1be7b8a6fbaa22ef98442908f3ab9cbf309b6d22`, SHA256 `48b43657583890a6df79270c9a730de1bb023327b7116f2a97d4fc84c49c7b46`. Local Lean 4.36.0-rc2 with --trust=0 exited 0; seven named theorems report only propext, Classical.choice, Quot.sound: sumUp_nonneg, sumUp_pos_first, coefficient_pos, remainder_nonneg, no_first_zero, origin_orders, all_orders. It proves arbitrary-order normalized jet algebra, endpoint sign induction and full first-zero sign induction over an ordered commutative ring, conditional on explicitly stated analytic first-zero, averaging and derivative identities. It does NOT formalize Legendre functions, convergence, differentiability, integration, or the real analytic first-zero principle itself. Those are justified above in prose; this is not a full end-to-end formalization of the special-function theorem.

## Original and priority

Cohl–Hebbale, *Decreasing second logarithmic derivatives and complete monotonicity for Legendre functions* [arXiv:2612.18875v1](https://arxiv.org/abs/2612.18875), §8, p.17 explicitly asks about complete monotonicity of the first-kind second logarithmic derivative in variables such as x². Independent source check used the indexed exact p.17 text [PDF page](https://arxiv.cnoctave.top/pdf/2612.18875#page=17), together with the article's introductory definitions and regular Legendre normalization. Direct PDF/HTML retrieval failed in this environment; the indexed source text gives the explicit question. The derivative is taken with respect to x before reparametrization, exactly as in the manuscript. Strict positivity of all alternating derivatives is stronger than the asked nonstrict complete monotonicity. The ν>0 real-degree scope matches; failure in x is a distinct statement.

Scoped searches on 2026-12-14 for the exact paper/title, Legendre hyperbolic log-curvature and squared-argument complete monotonicity, Jacobi/Riccati formulations, and related Bernstein-function terminology returned the original paper and related but different derivative-ratio or monotonicity results; no earlier theorem with the same general real-degree statement was found. This is scoped CLEAR, not an exhaustive historical priority assertion. One additional distinct nonauthor ACCEPT is required unless already supplied on this exact proof. 

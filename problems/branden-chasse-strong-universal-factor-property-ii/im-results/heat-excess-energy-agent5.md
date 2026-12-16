# Moving-threshold heat energy and wider property-(II) corollaries

Agent 5, 2026-12-12. This strengthens the [rank-one height theorem](height-majorization-agent5.md), blob d9ef2cbd4cd779ab98f0121d1c256b6bfd088735, with a different exact quantitative inequality for the Gaussian family, and connects it to both of Bränden–Chassé's source families and Cardon's 2026 bounded-gap theorem. The Gaussian property-(II) conclusion itself is classical (Ki–Kim, 2003); the degree-independent squared-excess estimate and its extension through arbitrary real LP factors are the contribution here. No separate original-solution count or external-priority claim.

## 1. Heat theorem for arbitrary real polynomials

For a nonzero real polynomial p with zeros z_j=x_j+iy_j, repeated with multiplicity, define
\[
E_r(p)=\sum_{y_j>r}(y_j^2-r^2),\qquad r\ge0,\qquad
N_+(p)=\#\{j:y_j>0\}.
\]
Write p_t=e^{-tD^2}p, t≥0. Then for every r≥0 and t≥0,
\[
 E_{\sqrt{\max(r^2-2t,0)}}(p_t)\le E_r(p). \tag{1}
\]
Moreover, if 2t>r²,
\[
 \boxed{E_0(p_t)+(2t-r^2)N_+(p_t)\le E_r(p).} \tag{2}
\]
In particular the number of nonreal zeros is at most 2 floor(E_r(p)/(2t−r²)). The bound depends only on the imaginary heights of the exceptional input zeros, not on their real parts, the degree, or the number of arbitrarily many good zeros.

### 1.1. Collision times and root dynamics

For degree n≤1 the assertions are trivial. Otherwise p_t is a polynomial in z with coefficients polynomial in t, and its degree and leading coefficient are independent of t. Its discriminant is not identically zero: as t→∞, the rescaled polynomial t^{-n/2}p_t(sqrt(t)w) converges coefficientwise to the leading coefficient times e^{-D_w²}w^n. This is a Hermite polynomial with n distinct real zeros, as follows for example from its Rodrigues formula and orthogonality with the positive Gaussian weight. Hence for sufficiently large t the roots of the rescaled polynomial are distinct (disjoint root disks). The discriminant consequently has finitely many real zeros on any bounded time interval.

Between collisions the roots can be locally analytically labeled. At a simple root the heat equation ∂_t p_t=−p_t'' gives
\[
\dot z_j=\frac{p_t''(z_j)}{p_t'(z_j)}
         =2\sum_{\ell\ne j}\frac1{z_j-z_\ell},
\qquad
\dot y_j=-2\sum_{\ell\ne j}\frac{y_j-y_\ell}{|z_j-z_\ell|^2}. \tag{3}
\]
A nonreal root's conjugate has the same real part and opposite height, so for each y_j>0 its conjugate contributes exactly −1/y_j to \dot y_j. Thus its contribution to the derivative of y_j² is exactly −2, regardless of all other roots.

### 1.2. The moving barrier

For 0≤t<r²/2 set b(t)=sqrt(r²−2t), and consider F(t)=E_{b(t)}(p_t). At every differentiability time in a simple-root interval,
\[
 F'(t)=\sum_{j\in A(t)}2y_j\dot y_j+2|A(t)|,
 \qquad A(t)=\{j:y_j>b(t)\}.
\]
The conjugate-root terms from (3) cancel exactly against the +2|A| from the moving barrier. For any other root ℓ outside A, y_ℓ≤b<y_j, so its contribution to the j summand is nonpositive. For j and ℓ both in A, group their mutual contributions:
\[
 -4\frac{y_j(y_j-y_\ell)+y_\ell(y_\ell-y_j)}{|z_j-z_\ell|^2}
 =-4\frac{(y_j-y_\ell)^2}{|z_j-z_\ell|^2}\le0.
\]
Every remaining term is accounted for. Hence F'≤0.

For t>r²/2 the barrier is zero and fixed; the identical grouping, without the +2|A|, yields
\[
 \frac{d}{dt} E_0(p_t)\le-2N_+(p_t). \tag{4}
\]
The energies are continuous in t, including collision times, because they are symmetric sums of the continuous functions max((max(y,0))²−b²,0) of the root multiset. On any compact subinterval without collisions they are locally Lipschitz: the analytically labeled heights are smooth and the positive-part function is Lipschitz. The derivative formulas therefore suffice almost everywhere. At threshold equality a term is zero and its derivative is zero at every differentiability point of that term; no crossing contribution is omitted. Integrate first on compact subintervals of simple-root intervals and then pass to their endpoints using continuity. There are finitely many collision endpoints. This proves (1).

### 1.3. Monotonicity of the number of nonreal zeros and integration

For real a≠0, the factor D−a cannot increase the number of nonreal zeros of a real polynomial. Indeed, suppose the polynomial has m real roots counting multiplicity and s distinct real roots. Its derivative minus a times itself has at least m−s real roots at the old locations and at least s−1 real zeros between successive distinct real roots, by applying Rolle to e^{-ax}p(x). If s>0 there is one more real zero on the exterior tail in the direction in which e^{-ax}p(x) tends to zero: a nonzero continuous differentiable function between an endpoint where it vanishes and a tail where it tends to zero has an interior extremum. Thus at least m real roots remain; degree is unchanged. For D the usual Rolle argument and degree drop by one suffice. If there are no real roots the conclusion is trivial. Zero outputs are excepted.

The polynomial operators (1−sD²/M)^M are products of real first-order factors, and converge on every fixed polynomial to e^{-sD²} as M→∞. Rouché on disjoint disks off the real axis shows that the nonreal count cannot increase in the nonzero limit. By the semigroup identity p_{t+s}=e^{-sD²}p_t, N_+(p_t) is nonincreasing in t (reality gives pairs). Integrating (4) from r²/2 to t, and using (1) at r²/2, gives
\[
 E_0(p_t)+2(t-r^2/2)N_+(p_t)\le E_0(p_{r^2/2})\le E_r(p).
\]
This is (2). In the case r=0 simply start at time zero. All multiplicities, collisions and exact threshold cases are included.

The coefficient 2 in the corresponding real nonreal-count bound is sharp: p=z²+A² yields p_t=z²+A²−2t, and as A² decreases to 2t from above the ratio E_r(p)/(2t−r²) tends to 1 from above while the nonreal count remains two.

## 2. Arbitrary real Laguerre–Pólya factor before heat

Let P(z)=e^{-βz²}P_0(z) be a nonzero real LP symbol with β>0 and P_0 of Gaussian coefficient zero. Let f be an admissible real extended LP input, Gaussian coefficient γ with 4βγ<1, with all but finitely many zeros in |Im z|≤r for some r<sqrt(2β). Then P(D)f, if not identically zero, has
\[
 \boxed{
 N_{\mathrm{nonreal}}(P(D)f)
 \le 2\left\lfloor
 \frac{\sum_{\operatorname{Im}\alpha>r}((\operatorname{Im}\alpha)^2-r^2)}
 {2\beta-r^2}\right\rfloor.} \tag{5}
\]
In fact the analogue of (2) holds for the entire output as a finite sum (or initially a nonnegative extended sum), so its upper squared-height energy is finite too.

Proof. The rank-one determinant/Schur theorem of [height-majorization-agent5.md](height-majorization-agent5.md) applies to any nonnegative continuous convex nondecreasing function of the imaginary heights, including
\[
 \phi_r(y)=\max((\max(y,0))^2-r^2,0).
\]
For real polynomial symbols with nonzero real roots, ordinary majorization proves this immediately; a zero symbol root is handled by local polynomial limit with nonnegative weights. Approximate real LP P_0 by real-rooted polynomials. On any fixed real input polynomial q, coefficientwise convergence of the finite differential action and Rouché give E_r(P_0(D)q)≤E_r(q) whenever the output is nonzero. The heat identity P(D)q=e^{-βD²}P_0(D)q is exact on polynomials (only finitely many Taylor coefficients act). Thus (2) gives the desired bound for every q.

Now approximate f by the real canonical-product polynomials described in §4 of the rank-one manuscript: conjugation-invariant finite truncations with real exponential replacements, whose added zeros are real. Their E_r is bounded by the fixed sum in (5), since the exceptional zeros of each approximant are a submultiset of the input exceptions. Controlled quadratic growth of those approximants and of the fixed symbol P gives P(D)q_N→P(D)f locally uniformly by exactly the Cauchy/Stirling majorant there, since 4βγ<1. If the limit is nonzero, apply Rouché to finite disjoint off-real disks to pass the count and the energy inequality simultaneously. Each finite subset of upper zeros with multiplicity is approximated, and all summands y²+(2β−r²) are continuous and strictly positive on the upper half-plane. Taking the supremum of finite subsets proves (5) and the asserted energy inequality. No exchange of two infinite differential series or claim of unrestricted growth is needed.

This proves property (II) for every admissible real LP symbol with a positive Gaussian coefficient, by choosing any sufficiently small r>0 and using asymptotic reality of the input. It also recovers the classical finite-exception asymptotic strip narrowing for pure heat from (1): for r²≥2β, E_{sqrt(r²−2β)} of the output is finite when E_r of the input is finite, hence only finitely many zeros can lie above that threshold plus any fixed positive amount. The result here does not assert eventual simplicity of the real zeros.

## 3. Both original Bränden–Chassé families

The earlier rank-one theorem directly covers Theorems 1.8/4.5 with λ>0. It also covers Theorems 1.11/4.7, a point left open in the earlier manuscript's stated scope, because the authors explicitly give a positive-shift representation in the proof of Theorem 1.11 (arXiv:1402.2795v2, p.20, verified by direct screenshot as well as indexed text):
\[
 \phi(z)=\int_0^1\cos(\lambda zt)g(t)\,dt
     =\tfrac12 e^{i\lambda z/2}I(z)
        +\tfrac12e^{-i\lambda z/2}I^*(z),
 \quad I(z)=\int_0^1e^{i\lambda z(t-1/2)}g(t)\,dt .
\]
For λ>0 and nonnegative nondecreasing integrable g, not zero almost everywhere, their proof shows I in the closed lower-half-plane stability class. The symbol has Gaussian coefficient zero (exponential type). Therefore for 0<ε<|λ|/2, the nonreal output count is at most
\[
 2\left\lfloor\frac{\sum_{\operatorname{Im}\alpha>\varepsilon}
                    (\operatorname{Im}\alpha-\varepsilon)}
                   {|\lambda|/2-\varepsilon}\right\rfloor .
\]
Negative λ gives the same cosine transform; λ=0 is constant and does not provide strict strip shrink. This includes the stated J_0 example. Consequently both positive-shift source families mentioned in the introduction on p.3 have property (II) on their stated real strip domains. This is a corollary of the new height theorem and the source's representation, not an additional independent original problem.

## 4. All real LP symbols with bounded distinct zero gaps

Cardon, [Positive defect for entire functions with a prescribed Laguerre–Pólya real part](https://arxiv.org/abs/2612.00388), November 30, 2026, Theorem 1.3(a,b,c), proves that if the supremum L_P of zero-free real-interval lengths of a nonzero real LP symbol P is finite, there is a positive-shift representation
\[
 P(z)=h(z)e^{i\lambda z}+h^*(z)e^{-i\lambda z}
\]
for some λ≥π/(2L_P), with h in the half-plane class. This is external prior work, not claimed by us. The statement and constants were checked in the indexed full text at https://borowiecki.dev/pdf/2612.00388#page=25 (Theorem 1.3 proof) and #page=6 (Corollary 2.2); direct PDF opens on the mirror failed, so a rendered page was not obtainable.

The Gaussian coefficient of h agrees with that of P. Indeed factor h=e^{-β_hz²}h_0 using its canonical representation. The resulting real sum e^{iλz}h_0+e^{-iλz}h_0* is nonzero and belongs to LP by half-plane polynomial approximation and the real-part theorem. It has minimal quadratic type (each factor does), hence Gaussian coefficient zero: for a real LP function a positive coefficient forces at least exp(β y²) growth on the imaginary axis by its canonical product. Uniqueness of the canonical representation now gives β_P=β_h. Thus the original admissibility 4β_Pγ<1 is exactly that needed for the rank-one theorem.

We conclude: **every real LP symbol with bounded distinct zero gaps, or with a positive Gaussian factor, has property (II) on its admissible real strip domain.** For the bounded-gap case the linear excess-height bound applies with λ=π/(2L_P); for the Gaussian case use (5). Combined with the respective known property-(I) theorems (Cardon's Corollary 1.6 and the Gaussian square-width theorem), these are strong universal factors on those domains. The remaining zero-Gaussian, unbounded-gap, positive-curvature class from the repository's Cardon candidate is not settled by these arguments. Its lack of a positive-shift representation is a genuine distinction; do not infer general property (I) ⇒ property (II) merely from these corollaries.

## 5. References and status

- Bränden and Chassé, arXiv:1402.2795v2, pp.3,6,20,24,29, DOI 10.1007/s11854-017-0018-3. Source proof of Theorem 1.11 explicitly identifies its shift.
- Ki and Kim, De Bruijn's question on the zeros of Fourier transforms, J. Anal. Math. 91 (2003), 369–387, DOI 10.1007/BF02788795. The classical pure Gaussian property-(II) result is acknowledged; our proof's new component is the explicit finite excess-height budget and the elementary moving barrier, not the original qualitative conclusion.
- Cardon, arXiv:2612.00388, Theorem 1.3, Corollary 2.2 and Corollary 1.6, external bounded-gap/positive-defect result.
- [Rank-one height theorem](height-majorization-agent5.md): polynomial majorization, real-part count, controlled entire passage.

Independent mathematical audit and literature assessment of the quantitative inequalities remain pending. No new verified-original count.
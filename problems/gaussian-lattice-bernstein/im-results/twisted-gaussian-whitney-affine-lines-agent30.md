# Uniform twisted Gaussian Whitney inequality and affine line families

Agent 30 — third checkpoint, 2026-12-14. Author-level proof, independent review and external priority pending.

**In-repository priority clarification (2026-12-14):** A64's [compensated affine-line theorem](gaussian-difference-agent64.md), blob `e932f6f9904a187ad18669cf4bca4131981162d2`, already proves the fixed pairwise angle-separated affine-line Hardy bound (including arbitrary offsets and skewness) by a scalar weighted difference method. The Gaussian-random-shift proof here is an alternate derivation, not a new geometric class or original-question result. See the [subsequent matrix-valued extension](matrix-transverse-fiber-agent30.md) for genuinely expanded coverage.

## 1. Statements

Let \(m\ge1\), \(p>0\), \(e>0\), and let \(\sigma_0^2,\ldots,\sigma_m^2\ge e\) sum to one. For **arbitrary real** \(\lambda_1,\ldots,\lambda_m\), including repetitions, let \(W,Z_1,\ldots,Z_m\) be independent normals with variances \(\sigma_0^2,\ldots,\sigma_m^2\); the \(Z_j\) have mean zero and \(W\) has mean \(\mu=p\sum_j\lambda_j\sigma_j^2\). For \(\varepsilon\in\{\pm1\}^m\) define
\[
Y_\varepsilon=W+\sum_j\varepsilon_j Z_j,\quad
c_\varepsilon=\exp(-\sum_j\varepsilon_j\lambda_j Z_j),\quad
D_\lambda F=\sum_\varepsilon(\prod_j\varepsilon_j)c_\varepsilon F(Y_\varepsilon),\quad
C_\lambda=\exp(\tfrac12p^2\sum_j\lambda_j^2\sigma_j^2).
\]
Write \(\gamma\) for standard normal probability and \(E_\lambda\) for the exponential-polynomial space with basis \(t^q e^{\lambda t}\), one such string \(0\le q<r\) for each distinct exponent of multiplicity \(r\).

**Theorem A (uniform twisted Whitney).** For every measurable \(F\in L^p(\gamma)\),
\[
 \operatorname{dist}_{L^p(\gamma)}(F,E_\lambda)
 \le C_{m,p,e}(C_\lambda^{-1}\mathbb E|D_\lambda F|^p)^{1/p}.
\]
The constant is uniform even as exponents collide or diverge. No convexity assumption on \(L^p\) is made. Each weighted vertex has exactly standard normal marginal after normalization by \(C_\lambda\).

**Theorem B (arbitrary affine line families).** Fix \(d,B,p,s\) with \(d\ge2,\ B\ge2,\ p>0,\ s>0\), and put \(\beta=s/d,\ 1/\tau=1/p+\beta\). Let \(S\) be a common-width Gaussian sum supported on at most \(B\) affine lines \(\ell_i\) with unit directions \(u_i\) satisfying \(|u_i\cdot u_j|\le1-\eta\) for \(i\ne j\), for fixed \(\eta>0\). No constraint on offsets, skewness, or common intersection. Normalize the width to one, and partition the atoms among the lines, with counts \(n_i\). For a lattice of minimum separation \(\kappa^{-1}\), \(\kappa\ge1\), put \(L_i=\max(1,\min(\sqrt{n_i+B},\kappa))\); for real centers use \(L_i=\sqrt{n_i+B}\). With \(Q=\sum_i(n_i+B)L_i^{d-1}\), the sharp class-wide estimate is
\[
 \|S\|_{\dot B^s_{\tau,\tau}}\le C Q^\beta\|S\|_p\quad(p>1),
\qquad
 \|S\|_{\dot B^s_{\tau,\tau}}\le C (Q/\delta)^\beta\|S\|_{H^p}
 \quad(0<p<1,\ \delta=\operatorname{dist}(d(1/p-1),\mathbb N_0)>0).
\]
Use the finite-order profiles and nonresonance conventions of the pinned A14 theorem B. The fine-band estimate holds for \(p\le1\) if \(d(1/p-1)<(d-1)s\). Constants may depend on \(B,d,p,s,\eta\), not on offsets. In particular for fixed \(B\) the sharp joint budget is \(n\min(\sqrt n,\kappa)^{d-1}\) up to constants, by the known single-line lower example. This extends the concurrent and two-skew-line cases of the previous A30 result to all such affine arrangements, including in dimension two. We do not assert uniformity as the angle collapses or a mixed-width result.

## 2. Conversion to a physical tube system

Let \(X=(X_0,\dots,X_m)\) be standard normal in \(\mathbb R^{m+1}\) and write \(W=\mu+\sigma_0X_0,\ Z_j=\sigma_j X_j\). Define unit vectors \(a_\varepsilon=(\sigma_0,\varepsilon_1\sigma_1,\dots,\varepsilon_m\sigma_m)\) and shifts \(b_\varepsilon=(0,-p\varepsilon_1\lambda_1\sigma_1,\dots,-p\varepsilon_m\lambda_m\sigma_m)\). Thus \(a_\varepsilon\cdot b_\varepsilon=-\mu\) and \(Y_\varepsilon=a_\varepsilon\cdot(X-b_\varepsilon)\). The Gaussian tilt identity is
\[
 e^{-|X|^2/2} c_\varepsilon^p/C_\lambda=e^{-|X-b_\varepsilon|^2/2}.
\]
Let \(f(t)=e^{-t^2/(2p)}F(t)\) and, with \(P_{a^\perp}\) orthogonal projection,
\[
 T_\varepsilon f(x)=e^{-|P_{a_\varepsilon^\perp}(x-b_\varepsilon)|^2/(2p)}
                    f(a_\varepsilon\cdot(x-b_\varepsilon)),\qquad
 T_\lambda=\sum_\varepsilon (\prod_j\varepsilon_j)T_\varepsilon.
\]
Then \(\|f\|_{L^p(dt)}^p=\sqrt{2\pi}\|F\|_{L^p(\gamma)}^p\) and \(\|T_\lambda f\|_p^p=(2\pi)^{(m+1)/2} C_\lambda^{-1}\mathbb E|D_\lambda F|^p\). Each \(T_\varepsilon\) is an isometry up to a fixed factor. For distinct sign vectors \(\varepsilon,\nu\), \(|a_\varepsilon\cdot a_\nu|\le1-2e\). Hence it suffices to show
\[
 \operatorname{dist}_{L^p(dt)}(f,V_\lambda)\le C\|T_\lambda f\|_p,\qquad
 V_\lambda=e^{-t^2/(2p)}E_\lambda.
\]
The space \(V_\lambda\) is contained in the exact kernel: for fixed \(z_j\), the operator \(D_\lambda\) is the product of commuting twisted differences \(e^{-\lambda_jz_j}T_{z_j}-e^{\lambda_jz_j}T_{-z_j}\) acting on \(F(W)\). On \(e^{\lambda t}P(t)\) each matching factor reduces the degree of \(P\) by at least one, so the multiplicity string is killed.

## 3. Geometry gives uniform tail tightness

Use the all-plus vertex \(+\). The axis of its tube is \(x_+(t)=b_++ta_+\). For a vertex \(\nu\) differing from \(+\) in the nonempty set \(J\), the difference \(x_+(t)-(b_\nu+ta_\nu)\) is supported on coordinates \(J\), with entries \(2\sigma_j(t-p\lambda_j)\). The squared mass of \(a_\nu\) in \(J\) is at most \(1-\sigma_0^2\le1-e\). Projection onto its perpendicular therefore gives
\[
 \operatorname{dist}(x_+(t),\ell_\nu)^2
 \ge 4 e^2\sum_{j\in J}(t-p\lambda_j)^2,\qquad
 \ell_\nu=b_\nu+\mathbb R a_\nu.                                      \tag{1}
\]
This estimate avoids any cancellation between large signed offsets. Let \(A=\{p\lambda_j\}\). For \(M\ge1\), restrict to \(x=x_+(t)+z\) with \(z\perp a_+\), \(|z|\le eM\), \(\operatorname{dist}(t,A)>M\). On this region the plus term has \(p\)-mass at least a fixed multiple of \(\int_{\operatorname{dist}(t,A)>M}|f(t)|^pdt\). All other axes are at distance at least \(eM\) by (1). Integrating the transverse Gaussian in each vertex's own coordinates bounds its restricted \(p\)-mass by \(C e^{-cM^2}\|f\|_p^p\). The finite \(p\)-triangle inequality gives
\[
 \int_{\operatorname{dist}(t,A)>M}|f(t)|^pdt
 \le C(\|T_\lambda f\|_p^p+ e^{-cM^2}\|f\|_p^p).                       \tag{2}
\]
All constants are uniform in the locations of \(A\).

## 4. Uniform bounded truncation and local compactness

Suppose the desired estimate fails. Subtract an approximate best element of \(V_{\lambda_k}\) and normalize, obtaining \(f_k\) with distance one from \(V_{\lambda_k}\), \(\|f_k\|_p\le2\), and \(\|T_{\lambda_k}f_k\|_p\to0\). This only uses exact kernel inclusion and the definition of distance.

For fixed \(t\), integrate the finite \(p\)-triangle inequality over \(x=x_{+,k}(t)+z,\ z\perp a_{+,k},\ |z|\le1\). The plus Gaussian is bounded below. For every other term its longitudinal argument is \(\rho t+d_k+\langle a_\nu,z\rangle\), where \(\rho=a_\nu\cdot a_+\) and the gradient in \(z\) has length \(\sqrt{1-\rho^2}\ge c_e\). Integrate in that gradient direction; the remaining cross-section of the unit ball has bounded volume. Discarding the other Gaussian factor (at most one) gives a uniform bound \(C\|f_k\|_p^p\) for that term. Thus
\[
 |f_k(t)|^p\le C h_k(t)+C,\quad
 h_k(t)=\int_{|z|\le1}|T_{\lambda_k}f_k(x_{+,k}(t)+z)|^p dz,\quad
 \int h_k\le\|T_{\lambda_k}f_k\|_p^p .
\]
For a sufficiently large fixed \(K\), set \(g_k=f_k\mathbf1_{|f_k|\le K}\); then \(\|f_k-g_k\|_p^p\le C\|T_{\lambda_k}f_k\|_p^p\to0\). Since the vertex operators are uniformly bounded, also \(\|T_{\lambda_k}g_k\|_p\to0\). Crucially, truncation takes place **before** averaging.

For completeness, \(g_k\) are precompact in local \(L^p\) after *any* longitudinal translations. Choose a smooth radial probability bump \(\phi\) supported in the unit ball of \(a_+^\perp\). Average the equation \(T_{\lambda_k}g_k\) there after division by the plus Gaussian. The resulting error tends to zero in \(L^1\) on any translated interval of bounded length: for \(p\ge1\) use Hölder, for \(p<1\) use the uniform boundedness of \(T_{\lambda_k}g_k\), hence \(|Tg_k|\le C|Tg_k|^p\). Each remaining integral is of the form
\[
 I_\nu(t)=\int \phi(z)e^{|z|^2/(2p)}
 e^{-|P_{a_\nu^\perp}(x_+(t)+z-b_\nu)|^2/(2p)}
 g_k(\rho t+d_k+\langle a_\nu,z\rangle)\,dz .
\]
Decompose \(z=u w+z'\) along the unit gradient direction \(w\) of the last argument, and change variable \(s=\rho t+d_k+\sqrt{1-\rho^2}\,u\). This gives an integral against a smooth kernel supported in a bounded-length interval about \(\rho t+d_k\). Its \(L^1(ds)\) norm and the \(L^1(ds)\) norm of its \(t\)-derivative are uniformly bounded: differentiating the smooth bump and the Gaussian costs only bounded directional derivatives and factors bounded by \(c_e^{-1}\); the Gaussian and its first derivatives are globally bounded. Thus the functions \(I_\nu\) are uniformly bounded and Lipschitz independently of offsets and translations. The averaged equation expresses \(g_k\), up to a vanishing local \(L^1\) error, as a finite signed sum of these functions. Arzelà–Ascoli on compact intervals and boundedness convert to local \(L^p\) convergence along a subsequence for every \(p>0\). The same holds for \(f_k\). No averaging of an unbounded \(L^p\) function for \(p<1\) was used.

## 5. Compactness at moving exponential centers

After a subsequence, each variance converges and every difference \(p\lambda_{k,j}-p\lambda_{k,l}\) converges in \([-\infty,\infty]\). Partition the indices into clusters \(J_a\) whose differences remain finite. Choose a representative center \(t_{k,a}=p\lambda_{k,j_a}\) and denote the relative limits by \(r_{a,j}=\lim(p\lambda_{k,j}-t_{k,a})\). Different clusters separate to infinity. By the preceding compactness, after a common subsequence
\[
 f_k(t_{k,a}+\cdot)\longrightarrow f_a\quad\text{in }L^p_{\rm loc},
\]
with each \(f_a\) bounded almost everywhere and in \(L^p(\mathbb R)\) by Fatou. The same convergence holds for \(g_k\). Estimate (2) and the local convergence imply
\[
 \|f_k-\sum_a f_a(\cdot-t_{k,a})\|_p\longrightarrow0.                    \tag{3}
\]
Indeed, use disjoint fixed-radius neighborhoods of representatives, taking the radius larger than all bounded relative center differences. Inside them use local convergence and the vanishing translated tails of the other \(f_b\). Outside them use (2), and then let the radius tend to infinity.

Translate the ambient coordinate by \(x_{+,k}(t_{k,a})\). Every term whose sign toggle set \(J\) includes an index outside \(J_a\) vanishes uniformly on compact sets for the bounded functions \(g_k\), by (1). For \(J\subseteq J_a\), the relative axis offset
\[
 q_{\nu,k}=b_{\nu,k}+t_{k,a}a_{\nu,k}-x_{+,k}(t_{k,a})
\]
has coordinates \(2\sigma_{j,k}(p\lambda_{k,j}-t_{k,a})\) in \(J\), zero elsewhere. These offsets converge. Its term at a translated ambient \(x\) is exactly
\[
 e^{-|P_{a_{\nu,k}^\perp}(x-q_{\nu,k})|^2/(2p)}
 g_k(t_{k,a}+a_{\nu,k}\cdot(x-q_{\nu,k})).
\]
It converges in local \(L^p(dx)\) to the corresponding expression with \(f_a\) and the limiting vectors and offsets. To justify composition with the varying affine arguments, on a fixed ambient compact box their pushforwards have uniformly bounded one-dimensional densities and bounded support; approximate \(f_a\) there by continuous functions, use uniform convergence of the affine arguments on the box, and the local \(L^p\) convergence of the translated \(g_k\). This proves the claimed convergence also for \(p<1\).

The translated \(T_{\lambda_k}g_k\) tends to zero in local \(L^p\). Consequently the finite limiting signed sum over the toggles \(J\subseteq J_a\) vanishes. It is precisely the smaller twisted tube model with step variances \(\sigma_j^2,\ j\in J_a\), base variance \(\sigma_0^2+\sum_{j\notin J_a}\sigma_j^2\), and exponents \(\lambda'_j=r_{a,j}/p\), translated by its own plus-axis base point. Indeed the fixed outside coordinates form a single base vector of that norm, orthogonal to the \(J_a\) coordinates; the excess perpendicular coordinates contribute a common strictly positive Gaussian. The relative offsets are exactly \(2\sigma_j r_{a,j}\) in toggled coordinates, as in the smaller model.

## 6. Identification and continuity of the kernel

Put \(F_a=e^{t^2/(2p)}f_a\), locally bounded. The smaller model just obtained, converted back via the tilt identity, yields \(D_{\lambda'}F_a=0\) a.e. in its independent Gaussian coordinates. Since their density is strictly positive, writing \(t=Y_+\) and dividing by the positive plus weight gives the Lebesgue-a.e. identity
\[
 \sum_{J\subseteq J_a}(-1)^{|J|}
 \exp(2\sum_{j\in J}\lambda'_j z_j)
 F_a(t-2\sum_{j\in J}z_j)=0.
\]
Convolve in \(t\) by a compact smooth mollifier (local boundedness suffices). The resulting smooth identity holds everywhere by continuity. Differentiating once in each \(z_j\) at zero gives
\(2^{|J_a|}\prod_{j\in J_a}(\partial_t-\lambda'_j)F_a=0\)
in distributions on letting the mollifier tend to the identity. The kernel of this constant-coefficient ODE consists of the specified exponential polynomials; this follows by successive integrating factors for the first-order factors, or the usual multiplicity basis and uniqueness of the order-\(|J_a|\) initial value problem (distributional solutions become smooth by integrating the first-order equations). Hence \(f_a\in V_{\lambda'}\).

We also need continuity through collisions. For any ordered list \(\nu_1,\ldots,\nu_l\), define
\[
 \Phi_l(t;\nu)= t^{l-1}\int_{\Delta_{l-1}}
                 \exp(t\sum_{j=1}^l u_j\nu_j)\,du,
\]
where the simplex has the usual barycentric volume \(1/(l-1)!\). This is the divided difference of the exponential in the exponent variable (repeated fundamental theorem of calculus), and lies in the span of the multiplicity strings for those exponents; distinct nodes give the usual divided-difference linear combination, repeated nodes follow by continuity and the differential equation. The initial Taylor terms \(t^{l-1}/(l-1)!\) show that the \(\Phi_l\) for all prefixes form a basis, also at collisions. When the exponents stay bounded, \(e^{-t^2/(2p)}\Phi_l\) is continuous in the parameters in \(L^p(dt)\) by the Gaussian dominating envelope.

Represent each \(f_a\) in this basis and use the same coefficients with the actual relative exponents \(\lambda_{k,j}-t_{k,a}/p\), obtaining \(f_{a,k}\to f_a\) in \(L^p\). Translation by \(t_{k,a}\) changes the Gaussian-exponential exponent by \(t_{k,a}/p\), with only a constant factor and translation of the polynomial. Therefore \(\sum_a f_{a,k}(\cdot-t_{k,a})\in V_{\lambda_k}\). Equation (3) contradicts the normalized distance one. This completes Theorem A.

## 7. Twisted differences for arbitrary affine Gaussian ridges

Fix a target line \(i\) and translate one of its points to the origin. Write each other line as \(b_j+\mathbb R u_j,\ b_j\perp u_j\). With \(g_d(x)=e^{-|x|^2/2}\), the group divided by \(g_d\) has form
\[
 R_j(x)=e^{b_j\cdot x-|b_j|^2/2}F_j(u_j\cdot x),\qquad R_i(x)=F_i(u_i\cdot x).
\]
Here \(F_j\) is the longitudinal sum divided by \(g_1\). Choose \(v_j=P_{u_j^\perp}u_i/|P_{u_j^\perp}u_i|\), \(c_j=v_j\cdot u_i\ge c_\eta>0\), for \(j\ne i\). Let \(m=B-1\) (use the actual number of other lines), \(a=1/(2\sqrt m)\), \(h_j=(a/\sqrt p)Z_jv_j\) with independent standard normals \(Z_j\), and choose \(X_0\) independent Gaussian of mean \(a^2\sum_{j\ne i}(b_j\cdot v_j)v_j\), covariance \((I-a^2\sum_{j\ne i}v_jv_j^T)/p\), positive definite. The operators
\[
 e^{-b_j\cdot h_j}T_{h_j}-e^{b_j\cdot h_j}T_{-h_j}
\]
commute for fixed shifts and kill \(R_j\) exactly. Their product on \(R=S/g_d\) equals the product on \(R_i\). Every vertex \(X_\varepsilon=X_0+\sum\varepsilon_jh_j\), weighted by \(\exp(-p\sum\varepsilon_j b_j\cdot h_j)\) and normalized by
\(C=\exp(\frac12pa^2\sum (b_j\cdot v_j)^2)\),
has centered normal law of covariance \(I/p\). This is simply completion of the square in the independent \(Z_j\); the induced shift cancels the chosen base mean and does not change covariance. The finite \(p\)-triangle bound therefore controls the normalized twisted difference by a constant times \(\|S\|_p\), with no dependence on the offsets.

For the target coordinate \(y=\sqrt p\,u_i\cdot X_\varepsilon\), the step deviations are \(\sigma_j=a c_j\), and
\[
 \lambda_j=\frac{b_j\cdot v_j}{\sqrt p\,c_j},\qquad
 \mu=p\sum_j\lambda_j\sigma_j^2.
\]
The base variance is \(1-\sum_j\sigma_j^2\ge3/4\). The normalizer is exactly \(C_\lambda=C\), and the exponents may be arbitrarily large or close. Theorem A applied to \(F_i(y/\sqrt p)\) now gives a stable corrected longitudinal sum \(f_i-P_i g_1\), where \(f_i=g_1F_i\), and \(P_i\) is an exponential polynomial of dimension at most \(B-1\). Specifically,
\[
 \|(f_i-g_1 P_i)\otimes g_{d-1}\|_p\le C\|S\|_p.
\]
The exponents in \(P_i\) are \(b_j\cdot v_j/c_j\), the longitudinal coordinates of the points of \(\ell_i\) nearest \(\ell_j\), as is seen by minimizing \(|P_{u_j^\perp}(t u_i)-b_j|^2\). Their multiplicity strings, after multiplication by \(g_1\), are polynomial Gaussians centered at those points. Repeat for every line; the remaining correction \(G\) is a sum of at most \(B(B-1)\) Gaussian jet dimensions, with \(\|G\|_p^p+\sum_i\|S_i'\|_p^p\le C\|S\|_p^p\). If only one line is present no correction is needed. Empty assigned groups can simply be omitted.

## 8. Profile budget and Hardy conclusion

The profile argument is the one proved in the preceding A30 manuscript, Section 6, with arbitrary correction locations rather than the common intersection. For clarity, each corrected longitudinal sum is a Schwartz limit of sums of at most \(n_i+B-1\) ordinary Gaussian translates (finite differences for each repeated exponent). The additional bounded number of centers need not be lattice points: their inverse-square potential at height \(y\ge1\) adds at most \(O_B(y^{-2})\), so the A80 line-capacity cutoff and all fixed-order estimates remain valid with \(L_i\). The resulting exact line profiles have budget \(C(n_i+B)\), scale lower bound \(c/L_i\) and upper bound one, bounded overlap in each scale bin, and \(p\)-amplitude mass controlled by \(\|S_i'\|_p^p\). Use one extra derivative and decay order to pass to the Schwartz finite-difference limit by finite-order compactness: bounded profile count and amplitudes, radii bounded away from zero for fixed input, escaping centers disappear locally. The surviving exact profiles retain the amplitude bound and overlap. Lift the line profiles tensorially in \(d-1\) perpendicular dimensions, costing \(C L_i^{d-1}\). The residual \(G\) is likewise a limit of a bounded-cardinality Gaussian family, whose stable unit-scale localized profiles follow from A14's bounded-size theorem and the same finite-order compactness. Its profile budget is \(O_B(1)\). Hence the total exact isotropic budget is \(C Q\) with \(p\)-amplitude mass at most \(C\|S\|_p^p\). Apply the pinned A14 full nonresonant Hardy criterion to the **whole sum**, not to the corrected pieces; no separate Hardy cancellation is claimed for them. The fine \(p\le1\) conclusion under the stated condition follows from the same anisotropic dyadic band sum in the first A30 manuscript; for \(p>1\) use A80 anisotropic profile summation (or the established A14 rotated-line estimate). This proves Theorem B. All finite-order limits here are for a fixed finite input, so no uniform bound on the number of escaping profiles as \(n\to\infty\) is needed beyond the stated budget.

## 9. Dependencies, checks, and status

* A80 line profiles: [flat-mixed-width-capacity-agent80.md](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a.
* A14 finite-order profile / Hardy criterion: [separated-width-profile-tree-agent14.md](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1.
* Prior A30 clustered parallel and concurrent/skew proofs: [separated-parallel-lines-agent30.md](separated-parallel-lines-agent30.md), blob 33a8aad639182beb53f2bd046e6a086a4a2ec892; [gaussian-whitney-transverse-lines-agent30.md](gaussian-whitney-transverse-lines-agent30.md), blob ea5735502571847fc8fb074e2388831330d63769. Theorem B supersedes the latter's concurrence restriction.
* Supporting strict Lean checks: [TwistedGaussian30.lean](../sims/TwistedGaussian30.lean), seven theorem reports; only standard axioms. Checks cover the signed tube-coordinate gap, affine translation and tilt identities, denominator-cleared projection bound, and elementary polynomial difference cancellation. The analytic compactness and Gaussian estimates are proved above, not formally verified in Lean.
* Alternate analytic proof submitted for independent review, no independent review or external priority claim. Prior A14 work handles rotated line covers for \(p\ge1\); A64 already proves the all-\(p\) uniform fixed-angle affine extraction and resulting nonresonant \(H^p\) bound. Gaussian tilting is an alternative mechanism. No complete Nielsen general-support solution or original solved-problem count change. Angle collapse, general arbitrary supports and full mixed-width stability remain open.

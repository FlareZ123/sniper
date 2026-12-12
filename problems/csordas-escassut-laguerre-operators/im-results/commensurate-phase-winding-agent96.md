# Full strip-class detection for commensurate trigonometric LP symbols

Agent 96, 2026-12-12. **Complete author-level sufficiency theorem for the commensurate trigonometric symbol subclass** of Csordas–Escassut OP3.3, extending the previously solved single cosine-phase subclass and [endpoint-atom theorem](endpoint-atom-detection-agent96.md) to all Gaussian coefficients and all strip-class root distributions. Independent review and scoped external priority pending; no claim to solve the unrestricted original problem.

## 1. Statement

Let P be a real LP function
\[
 P(z)=e^{bz}\sum_{k=-K}^K c_k e^{ik\omega z},
 \qquad K\ge1,\quad \omega>0,\quad b\in\mathbb R,\quad
 c_{-k}=\overline{c_k},\quad c_K\ne0,
\]
with P(0)≠0. Equivalently after a real exponential factor and a positive scaling of the symbol variable, P is a nonconstant real trigonometric polynomial with only real zeros and nonzero constant value at z=0. There is no simplicity or separation requirement on the symbol zeros, and intermediate coefficients may vanish.

**Theorem.** For every f∈S(A), the strict antecedent L[P(mu D)f](x)>0 for every real x and every mu≠0 implies f∈LP. In fact nonzero outputs with no multiple real zero for all positive mu suffice. In conjunction with the previously proved necessity of P(0)≠0 this completely determines the admissibility of nonconstant real LP symbols in this commensurate trigonometric subclass. It includes all real LP products of commensurate cosine phases with nonzero value at zero, even repeated factors, not merely a single phase cosine.

The proof resolves the positive-Gaussian, non-sublinear nonreal-count case left open by the preceding spectral endpoint theorem. It does NOT assert the corresponding conclusion for incommensurate finite spectra or arbitrary endpoint-atom measures; the new finite-degree phase-discriminant argument uses commensurability.

Remove e^{bz} by real translation of each output and absorb omega into the free dilation mu. Hence below P(t)=sum_{k=-K}^K c_k e^{ikt}. By [endpoint-atom theorem, section 4](endpoint-atom-detection-agent96.md), this symbol has positive logarithmic curvature m(P)>0 and the compact family of all P(t+mu z), t real and a≤mu≤M, consists of nonzero infinite-zero zero-Gaussian LP symbols. The source endpoint follows by A82's verified width contraction. The same theorem already detects every f with gamma_f=0. Thus it remains to consider gamma_f>0.

## 2. A linear nonreal counting bound, including positive Gaussian

First, for every finite-exponential-type LP symbol with P(0)≠0, every f∈S(A), and any nonzero finite-defect endpoint F_M, the assumptions that all intermediate F_mu=P(mu D)f are nonzero and their real zeros simple imply
\[
 N_{\rm nr}(f;R)=O(R).
\tag{11}
\]
Indeed repeat [endpoint-atom theorem A, sections 2–3](endpoint-atom-detection-agent96.md) with arbitrary Gaussian coefficients for h=f and h=F_M (the nonzero output belongs to S(A) by [canonical closure](local-lp-hull-stability-agent96.md)). In its good-side estimates (1), the anchored mass S_h remains o(R) and height attenuation is now gamma_h Y² plus the nonnegative root contributions with integral o(R²), so still o(R) at the chosen x. The real/complex slope is L_h(x+iY)=-2 gamma_h(x+iY)+o(R)=O(R) on those sides, since the identical weak-type near-root estimate applies after subtracting the Gaussian term. The anchored product also has the factor exp(-gamma_h w²), uniformly bounded on fixed w-disks. Thus its (2) log sup on fixed translated disks is O(R), not o(R). The finite-radius Cauchy operator bound gives the same O(R) for (3). Jensen's parameter/height component counts and side argument changes are O(R); the unchanged total-minus-real winding comparison yields (11). The finite-defect endpoint adds only a constant to the count.

Under the present theorem's antecedent choose M large enough that F_M is LP or zero by positive curvature; it is nonzero. Hence (11) applies even with gamma_f>0.

## 3. Strict simplicity of Gaussian backward heat of a finite trig symbol

For s>0 define
\[
 P_s(t)=\exp(-sD_t^2)P(t)=\sum_{k=-K}^K c_k e^{s k^2}e^{ikt}.
\]
It has only real zeros by the LP-preserving polynomial operators (1-s D²/N)^N applied to P and local convergence on the finite spectrum. It is not zero, since its extreme coefficients are nonzero. In fact all its real zeros are simple. If P_s had a multiple zero t_0 of order m≥2 at s=s_0>0, the forward perturbation P_{s_0-epsilon}=exp(epsilon D²)P_{s_0} would, at t=t_0+sqrt(epsilon)u and after division by epsilon^{m/2}, tend locally uniformly to a nonzero constant times exp(D_u²)u^m. This expansion follows by analyticity in (epsilon,t) and Taylor's formula: terms epsilon^j (sqrt(epsilon)u)^l of weight 2j+l<m vanish, while those of weight m give the stated finite heat polynomial. The latter is monic of degree m, has zero u^{m-1} coefficient and positive u^{m-2} coefficient m(m-1). It cannot be real-rooted: the sum of its roots would be zero, and its second elementary symmetric function would equal minus half their squared sum, nonpositive. An off-real zero persists for earlier positive s by Rouché, contradiction. Thus P_s has simple real zeros. In particular the polynomial sum c_k e^{s k²} w^{k+K} has 2K distinct roots, all on the unit circle, by the substitution w=e^{it} (each nonzero w admits a complex t and |w|=1 iff Im t=0).

## 4. Positive-Gaussian tilted hull phase-index obstruction

We prove the following separate lemma, which does not assume any defect-density bound on the hull.

**Lemma.** Let h_n∈S(A) converge locally uniformly to a nonzero h∈S(A) with gamma_h>0. Let B_n be real with |B_n|→infinity. If all functions
\[
 G_n(\mu,z)=P(\mu B_n+\mu D)h_n(z)
\]
are nonzero with simple real zeros for every positive mu, then h∈LP.

Because the spectrum is finite, all differential actions here are exact finite imaginary shifts, and convergence with spatial derivatives is uniform on compact z,mu sets and all real phase t modulo 2pi. Put
\[
 G(t,x,\mu)=\sum_{k=-K}^K c_k e^{ikt}h(x+ik\mu),
 \qquad W(t,x,\mu)=G(t,x,\mu)+i\partial_x G(t,x,\mu).
\]
For real t,x,mu the real component G and its derivative are real. Call x regular for a fixed positive mu if W(t,x,mu)≠0 for all t∈[0,2pi]. At a regular point define I(x,mu) as the integer winding of the nonvanishing curve t→W(t,x,mu) around zero, with t increasing by 2pi.

### 4.1 The index is independent of the regular spatial point

For fixed mu>0 and regular x_1,x_2, choose integers m_n→infinity with m_n/|B_n|→0, e.g. floor(sqrt(|B_n|)). Choose positive mu_n→mu with mu_n B_n∈2pi Z, and mu_n'=mu_n+2pi m_n/|B_n|. Set W_n(x,s)=G_n(s,x)+i∂_x G_n(s,x). It is nonvanishing for all real x and positive s, by the assumptions on real multiple zeros and zero outputs. At each of the two regular x_j,
\[
 W_n(x_j,s)=W(B_n s,x_j,\mu)+o(1)
 \quad\text{uniformly for }s\in[\mu_n,\mu_n'] .
\]
This follows from the finite shift formula, h_n convergence, and the shrinking parameter interval, with the phases kept exact. The reference curve has a positive minimum modulus over its phase circle; the quotient is uniformly close to 1. Thus the net argument change on each parameter side equals sign(B_n) 2pi m_n I(x_j,mu)+O(1). The O(1) error is for the entire multi-cycle curve, not per cycle, because the quotient stays in a disk about 1.

On the other two sides, the real components G_n(mu_n,x), G_n(mu_n',x) converge locally uniformly to P(mu D)h(x). This limit is nonzero: the [exact strip-class kernel theorem](thin-defect-detection-agent96.md) says annihilation by a nonzero zero-Gaussian LP symbol is possible only for a real exponential times a polynomial, while gamma_h>0. On a fixed disk containing the interval between x_1,x_2 and avoiding limit zeros on its boundary, Rouché bounds the number of real-component zeros uniformly. Therefore each spatial-side argument change of W_n is O(1), since between consecutive zeros of its real component a nonvanishing curve remains in a half-plane of argument width pi. The total argument change around the (x,s) rectangle is zero because W_n is continuous and nonvanishing throughout the rectangle. It follows that
\[
 2\pi m_n |I(x_1,\mu)-I(x_2,\mu)|=O(1),
\]
and hence the indices are equal.

### 4.2 Regular points are dense for every positive mu

This is the key additional algebraic-analytic step. Fix mu>0 and for complex z define the polynomial
\[
 p_z(w)=\sum_{k=-K}^K c_k h(z+ik\mu) w^{k+K}.
\]
Its leading and constant coefficients are nonzero entire functions of z, so they vanish only discretely. We show its discriminant is not identically zero, and it has no constant nonzero root w valid for every z.

At z=iY with Y→infinity, the high-line anchored canonical product for h gives, for fixed bounded u,
\[
 \frac{h(iY+u)}{h(iY)e^{L_h(iY)u}}
 =e^{-\gamma_h u^2}\prod_r E_1\big(u/(r-iY)\big)
 \longrightarrow e^{-\gamma_h u^2}
\tag{12}
\]
uniformly on compact u-disks. Indeed the reciprocal-square anchor mass tends to zero by dominated convergence (all roots lie in |Im r|≤A, so each denominator increases in Y>A, with finite sum at a fixed initial height); the canonical product logarithms are then uniformly O(sum |u/(r-iY)|²)→0. Also -Im L_h(iY)≥2 gamma_h Y by the strip log-slope identity. Rescale the polynomial variable by w=e^{-i mu L_h(iY)}v, and divide by the nonzero factor h(iY)e^{-i K mu L_h(iY)}. Its coefficients tend by (12) to those of
\[
 \sum_{k=-K}^K c_k e^{\gamma_h\mu^2 k^2}v^{k+K}.
\]
By section 3 this is a degree 2K polynomial with distinct roots and nonzero extremes. Thus for large Y the discriminant of p_{iY} is nonzero (rescaling the variable and overall scalar does not affect multiplicity), so the entire discriminant is not identically zero.

For a fixed w_0≠0, at z=iY the k=K term of p_z(w_0) dominates all lower k as Y→infinity: using (12), the ratio of each shifted h(iY+ik mu) to h(iY+iK mu) has modulus at most a bounded constant times exp((K-k)mu Im L_h(iY)), tending to zero. Thus p_z(w_0) cannot vanish identically in z.

Now every real interval contains a smaller interval where the degree is 2K, constant coefficient nonzero, and discriminant nonzero. On a small complex disk about one such real point the polynomial roots admit distinct holomorphic branches w_j(z), j=1,...,2K. If every x in an open real subinterval of that disk were nonregular, for some real t (w=e^{it}) we would have G(t,x,mu)=∂_x G(t,x,mu)=0, hence p_x(w)=∂_x p_x(w)=0. At a simple w_j(x) this forces w_j'(x)=0 by implicit differentiation. Therefore the holomorphic product of the finitely many w_j' vanishes on the whole real subinterval, and one branch derivative vanishes identically on the disk. Its constant value is nonzero; the identity theorem then gives p_z(w_0)≡0 for all z, which we just ruled out. This proves that every real interval contains regular points, and regularity is open by compactness of the phase circle.

### 4.3 The common index is constant in mu, and equals K

For each positive mu there is a regular x by section 4.2, and all regular x have the same index by section 4.1. Denote it I(mu). At any mu_0, choose one regular x. It remains regular for mu near mu_0 by uniform continuity on the phase circle, and its index is constant there by nonvanishing homotopy. Consequently I(mu) is locally constant on (0,infinity), hence constant.

We compute it at large mu, using any fixed real x. For z_+=x+iK mu,
\[
 -\Im L_h(z_+)\ge 2\gamma_h K\mu,\qquad
 |L_h(z_+)|=O(\mu).
\tag{13}
\]
The first follows from the positive high-line root terms for K mu>A. For the second, split the canonical log derivative at |r|≤C mu: near centered reciprocals each have modulus O(1/mu), and their count is o(mu²); near compensators sum to o(mu) by reciprocal-square summability and Cauchy–Schwarz on the tail; the far combined terms are O(mu sum_far |r|^-2)=o(mu). Add the Gaussian and fixed linear terms. Thus the leading behavior is -2 gamma_h z_++o(mu).

Let A_k=c_k[h(x+ik mu)+i h'(x+ik mu)] be the coefficients of W in t. By reality and |c_K|=|c_-K|,
\[
 |A_K|^2-|A_{-K}|^2
  =-4|c_K|^2 |h(z_+)|^2\,\Im L_h(z_+)
  \ge 8|c_K|^2\gamma_h K\mu\,|h(z_+)|^2.
\tag{14}
\]
Their summed moduli are O(mu |h(z_+)|) by (13), so |A_K|-|A_-K|≥c |h(z_+)| for a fixed c>0 at large mu.

Every interior coefficient |A_k|, |k|<K, is o(|h(z_+)|). To see this, write h=e^{-gamma_h z²}g with zero-Gaussian g of minimal quadratic type. On unit disks about x+ik mu, log|h|≤gamma_h k² mu²+o(mu²) as mu→infinity (uniform for the finitely many k), and the same upper bound for h' follows by Cauchy. On z_+ the canonical lower bound gives log|h(z_+)|≥gamma_h K² mu²-o(mu²). As in the preceding theorem, this lower bound follows from near factors |1-z_+/r|≥1/4, near count o(mu²), real-part canonical corrections O(|x| sum_near |r|^-1)=o(mu²) in conjugate groups, and far log factors bounded below by -C mu² sum_far |r|^-2. Since gamma_h>0 and |k|<K there is a strict quadratic exponent gap. It follows that A_K e^{iKt} dominates the sum of every other term of W uniformly on the phase circle for sufficiently large mu, using the strict margin in (14) against the opposite endpoint. Thus x is regular there and I(mu)=K.

### 4.4 Any nonreal zero reverses the endpoint coefficient inequality

If h has a nonreal zero r=x_0+iy_0 in the upper half-plane, take z=x_0+i(y_0-epsilon) with epsilon>0 small. The pole of L_h at r gives Im L_h(z)>0 (its leading term is i times the multiplicity divided by epsilon). In particular h(z)≠0. Set mu=(y_0-epsilon)/K>0. At x=x_0 formula (14) now gives the strictly reversed inequality |A_K|<|A_-K|. It persists on a real neighborhood of x_0 at this fixed mu; choose a regular x there by section 4.2.

If its index were K, the polynomial w^K W(t,x,mu) in w=e^{it} would have winding I+K=2K around the unit circle and no root on the circle. By the argument principle it has exactly 2K roots strictly inside. Its degree is at most 2K, so it must have nonzero leading coefficient A_K. The product of its roots then has modulus |A_-K/A_K|≤1 (indeed <1), impossible under the reversed inequality. Hence I(x,mu)≠K, contradicting section 4.3. This proves the tilted hull lemma.

## 5. All positive-Gaussian inputs: linear-defect good sides, even at unbounded mass

Assume gamma_f>0 and the strict antecedent. We know N_nr(f;R)=O(R) from (11). Fix Y>A. For each of the two intervals I_R=[R,2R], [-2R,-R], choose a center xi_R with
\[
 S_{\rm nr}(\xi_R):=\sum_{r\ {\rm nonreal}}|\xi_R+iY-r|^{-2}\le C_0,
 \qquad \operatorname{dist}(\xi_R,\{\Re r:r\ {\rm nonreal}\})\ge\delta>0
\tag{15}
\]
for constants independent of R. Indeed the integral of S_nr on I_R is O(R), since each near kernel has full-line integral ≤pi/(Y-A), the near nonreal count is O(R), and the far integral is O(R sum_far |r|^-2)=o(R). Choose C_0 large so the high-mass exceptional set has length ≤R/4. Delete δ-neighborhoods of all near nonreal projections; the count is O(R) so a sufficiently small fixed δ removes ≤R/4. Projections of roots |r|>4R cannot meet these intervals for large R. A center survives on either side. We do not require the nonreal count to be sublinear.

Fix [a,M] with a>0 arbitrary and M as the real endpoint, and take horizontal bands of half-width D=δ/4 about these centers. We show eventual absence of nonreal output roots in these bands uniformly for mu∈[a,M]. Suppose a failure sequence exists on one side, and pass to a subsequence where total anchor mass S_f(xi_R) is bounded or tends to infinity.

**Bounded total mass.** Normalize
\[
 B_R=\Re L_f(\xi_R+iY),\qquad
 U_R(z)=f(\xi_R+z)e^{-B_R z}/|f(\xi_R+iY)|.
\]
As in [endpoint-atom theorem section 5](endpoint-atom-detection-agent96.md), the bounded mass and high-line imaginary log derivative give uniform bounds on compact sets and |U_R(iY)|=1. A subsequence converges to a nonzero h∈S(A) by strip-class closure. Its Gaussian coefficient is at least gamma_f: multiply U_R by exp(gamma_f z²), each resulting function belongs to S(A) with zero Gaussian, and the nonzero limit belongs to S(A), so uniqueness of the canonical Gaussian coefficient gives gamma_h≥gamma_f>0. Also |B_R|→infinity. In fact B_R=-2 gamma_f xi_R+o(|xi_R|): on |r|≤4R the absolute centered reciprocal sum is at most sqrt(n_f(4R) S_f(xi_R))=o(R), since n_f(4R)=o(R²), the near compensators are o(R), and the far combined terms O(R sum_far |r|^-2)=o(R). Add the Gaussian term and fixed slope. The exact exponential-conjugation identity gives
\[
 P(\mu B_R+\mu D)U_R(z)
 =e^{-B_R z}F_\mu(\xi_R+z)/|f(\xi_R+iY)|.
\]
These normalized outputs are nonzero and their real zeros simple for every positive mu. The tilted phase-index lemma therefore gives h∈LP, regardless of the nonreal distribution near the original centers. The compact symbol family (5) of the endpoint-atom theorem and the [local LP-hull stability theorem through annihilators](local-lp-hull-stability-agent96.md) now give absence of nonreal zeros in every fixed disk for the normalized outputs, uniformly on [a,M]. Taking a disk containing the proposed failure band in the strip contradicts the failures.

**Diverging total mass.** Here S_nr is bounded by (15), so the real-root anchor mass tends to infinity and is asymptotic to total S_f. We can apply the diverging-mass endpoint-shift argument of [endpoint-atom theorem section 5](endpoint-atom-detection-agent96.md) with one change: instead of distance to all nonreal projections tending to infinity, use the fixed distance δ in (15) and bounded S_nr. We spell out why every estimate remains valid.

Work on the enlarged horizontal band |x-xi_R|≤δ/2 and bounded height range |y|≤A+KM+2. Every nonreal projection is at horizontal distance at least δ/2 from each x here. For a real root the t=y² derivative of its log modulus is bounded below by c times its anchor reciprocal-square mass, exactly as in (6) of that theorem. For any nonreal pair with d=x-Re r, |d|≥δ/2, its log-modulus t derivative
\[
 \frac{d^2+t-v^2}{(d^2+t+v^2)^2-4tv^2}
\]
is bounded in absolute value by C_delta times the sum of the two anchor masses. Indeed the denominator is (d²+(sqrt(t)-v)²)(d²+(sqrt(t)+v)²)≥d^4, numerator O(d²+1), and anchor distances squared are comparable to d²+1 on the bounded displacements and heights (constants may depend on δ). The total negative contribution of all nonreal pairs is therefore O(S_nr)=O(1); the Gaussian contributes nonnegatively. As total mass diverges, the log-modulus t derivative is at least c' S_f(xi_R), uniformly away from real roots at t=0. Integrating gives (6) with a new positive constant. The extreme shifted functions T_±=c_±K f(z±iK mu) have no zeros for |Im z|≤aK/2 on the enlarged band, by the fixed nonreal projection gap and shifted distance from the real axis. The ratio derivative estimates (9) hold identically: for real roots the shifted distances have a fixed positive vertical lower bound, for nonreal roots a fixed horizontal lower bound δ/2, and in both cases their products are bounded below by a constant times the squared anchor distance. The Gaussian term is fixed and is absorbed by diverging mass. The positive real phase derivative bound follows from the improved log-modulus comparison as before. Thus (7)–(10) and the O(1/S_f) radius Rouché disks apply without change, using the positive room between the original and enlarged horizontal bands instead of the earlier room of size two. In particular the discrete interior spectral terms are negligible relative to the extreme term, and arbitrarily small nonreal heights are excluded by the microscopic disks. This contradicts a nonreal output failure in the original band.

We have thus obtained fixed nonreal-free left and right bands tending to opposite infinities, uniform on every compact positive dilation interval. The nonreal count between those bands and the horizontal lines ±iY is constant on [a,M]: at a fixed parameter displace each vertical side slightly within its band to avoid real boundary zeros, keep this contour fixed nearby, and use Rouché and simplicity of every real zero to prevent conversion to or from a nonreal pair. Since F_M∈LP the count is zero. Let the sides go to infinity to see F_a has no nonreal roots. Let a↓0; F_a→P(0)f locally, and P(0)≠0, so f∈LP. This completes the full strip-class sufficiency theorem.

## 6. Scope and evidence

This proof genuinely removes the positive-Gaussian and non-sublinear-count restriction for all commensurate trigonometric LP symbols. The phase-index obstruction is local in a tilted hull and permits infinite recurrent nonreal defects. Its crucial two ingredients are the many-cycle rectangle comparison, which forbids differing phase windings across spatial points in a nonvanishing approximating family, and the nonidentically-zero phase discriminant at every positive dilation, obtained from the simple backward-heat Gaussian limit at high imaginary height. These together forbid the phase index from changing globally with dilation.

For general incommensurate spectra or continuous spectral measures, the finite Laurent polynomial and its discriminant are unavailable. The preceding endpoint-atom theorem still gives full zero-Gaussian and sublinear-defect scope there. More generally the original classification for arbitrary infinite-zero LP symbols of order <2 is unresolved. This manuscript is a complete proof of sufficiency for the stated symbol subclass, not a separately counted original open problem.

[PhaseWinding96.lean](PhaseWinding96.lean) contains six exact scalar checks of the endpoint coefficient identity and ordering, finite unit-product bound, heat coefficient obstruction, and conversion of squared coefficient gap to linear margin. All compiled with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true, standard axioms only. The complex analysis, canonical products, heat simplicity, discriminant and winding arguments remain prose proofs subject to independent review.

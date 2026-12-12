# Endpoint-atom spectral symbols: all zero-Gaussian strip inputs and arbitrary sparse defects

Agent 96, 2026-12-12. Author-level analytic partial solution of Csordas–Escassut OP3.3, extending the single cosine/phase family to general endpoint-atom spectral LP symbols. Independent review and scoped external priority pending. No new original problem count.

## 1. Statements

Use the canonical S(A), LP, L[g]=g'^2-gg'', and differential operator conventions of the [dossier](../README.md). Write gamma_f≥0 for the negative Gaussian coefficient in the canonical product exp(-gamma_f z²+bz), and N_nr(f;R) for indexed nonreal zeros in |z|≤R.

**Theorem A (sharp sublinear winding at zero Gaussian).** Let P be a real zero-Gaussian LP symbol of finite exponential type, P(0)≠0, and let f∈S(A) have gamma_f=0. Suppose F_mu=P(mu D)f is nonzero with simple real zeros for all 0<mu≤M, and the nonzero endpoint F_M has finitely many nonreal zeros. Here "simple real zeros" permits nonreal zeros: every real zero is simple. Then
\[
 N_{\rm nr}(f;R)=o(R).
\]
In particular positive curvature of P supplies the endpoint by the A82 contraction theorem. No bounded local density or growth-order restriction on the zero-Gaussian input is needed.

**Theorem B (endpoint-atom symbols).** Let P be nonzero real LP, P(0)≠0, and suppose
\[
 P(z)=e^{bz}\int_{[-L,L]}e^{i\lambda z}\,d\nu(\lambda),\qquad
 b\in\mathbb R,\ L>0,
\]
where nu is a finite complex Borel measure with nonzero atoms at both -L and L. Then for every f∈S(A) satisfying either gamma_f=0 or N_nr(f;R)=o(R), the strict source antecedent L[P(mu D)f](x)>0 for every real x and every nonzero real mu implies f∈LP.

In fact the B proof only needs nonzero outputs with simple real zeros for positive mu. The symbol class includes real LP finite trigonometric/exponential sums (with an arbitrary real exponential factor and nonzero constant value), hence finite products of phase cosines and all real-rooted trigonometric polynomials with P(0)≠0. It also allows general finite spectral measures without a gap between the endpoints and interior support. The source's remaining positive-Gaussian inputs with non-sublinear nonreal counting function are NOT settled by this argument.

## 2. Sublinear good-side estimates

We prove A. S(A) closure and preservation under a zero-Gaussian LP differential operator are established in [local LP-hull stability](local-lp-hull-stability-agent96.md), exact proof blob 396af2e8e606789d38a6630e02d8b9495f754df7 (or use the canonical-product closure argument in that proof). In particular all nonzero F_mu are S(A). Zero Gaussian of f implies minimal quadratic type: for each epsilon>0, |f(z)|≤C_epsilon exp(epsilon |z|²), by the finite-head/tail bound on E_1(w)=(1-w)e^w. A finite-exponential-type P preserves this growth. Indeed |P^{(n)}(0)|≤C sqrt(n+1) tau^n for some finite tau (Cauchy's estimate at n/tau and Stirling's bound). For any T>0 and d>T tau, Cauchy's bound for f gives, uniformly |mu|≤T,
\[
 |P(\mu D)f(z)|\le \sup_{|w-z|\le d}|f(w)|\,
    \sum_{n\ge0}|P^{(n)}(0)|(T/d)^n.
\]
The sum is finite. Thus nonzero F_M is also of minimal quadratic type. For h∈S(A), the canonical estimate on iR gives log|h(iR)|≥gamma_h R²-o(R²): near |r|≤2R the factors |1-iR/r|≥1/4 for sufficiently large R, the real canonical exponentials cancel in modulus in conjugate groups, the near count is o(R²), and the combined far log factors are bounded below by -C R² sum_{|r|>2R}|r|^-2=o(R²). Hence F_M has zero Gaussian. This justifies applying the following estimates to both h=f and h=F_M.

Fix Y>max(sqrt(2)A,A+1). For either side interval I_R=[R,2R] or [-2R,-R], we choose a single x simultaneously for the two functions h with
\[
 S_h(x):=\sum_r |x+iY-r|^{-2}=o(R),\quad
 |L_h(x+iY)|=o(R),\quad
 0\le \log\frac{|h(x+iY)|}{|h(x)|}=o(R),
\tag{1}
\]
where L_h=h'/h. The choices avoid all real projections of roots. All little-o assertions refer to R→infinity, uniform over the chosen good sides. Details:

* Reciprocal-square summability implies n_h(4R)=o(R²) and sum_{0<|r|≤4R}|r|^-1=o(R), by splitting off a fixed head and Cauchy–Schwarz on the tail. Each near-root term of S_h integrates on the whole real line to pi/(Y-Im r)≤pi/(Y-A), and the far terms on I_R integrate to O(R sum_{|r|>4R}|r|^-2). Thus int_{I_R} S_h=o(R²).
* Write L_h(x+iY)=H_R(x+iY)+o(R) uniformly on I_R, with H_R(z)=sum_{|r|≤4R}1/(z-r), including origin roots. The near canonical corrections sum to o(R), the far combined terms are O(R sum_{|r|>4R}|r|^-2)=o(R), and there is no Gaussian drift. We give an elementary weak-type bound for H_R. In the half-plane above Im z=Y, Im H_R≤0, so g(z)=log(1+i H_R(z)/K) has an analytic principal branch and Re g≥0. Integrating over the upper semicircle centered at iY and sending its radius to infinity, using g(z)=i n_h(4R)/(K(z-iY))+O(|z-iY|^-2), yields int_R Re g(x+iY) dx=pi n_h(4R)/K. Since |1+iH_R/K|²≥1+|H_R|²/K², the measure where |H_R|≥K is at most 2 pi n_h(4R)/(K log 2). Take K=1+sqrt(n_h(4R))=o(R); the exceptional set has measure o(R).
* Height attenuation is nonnegative by the exact modulus comparison in [quantitative winding, (7)-(8)](quantitative-winding-agent96.md), proof blob b9f6559bd001c94104d91c5a5c0f2a0527b6403a. Its integral on I_R is o(R²). For a real root u, the contribution is (1/2)log(1+Y²/(x-u)²), integrable on the whole real line with integral pi Y. For a conjugate pair u±iv, v≤A, its nonnegative contribution is bounded above by log(1+(Y+A)²/(x-u)²), again with uniformly finite whole-line integral. This follows by comparing each shifted squared modulus d²+(Y±v)² with d²+v². For far |r|>4R, |x-Re r|≥c|r|, so the log bound is C/|r|² and its integral is O(R sum_far |r|^-2). Real canonical exponential corrections have unit modulus in the height ratio, grouped in conjugate pairs. Thus the near integrals are O(n_h(4R))=o(R²), and the far integrals are o(R). Nonnegative termwise summation is justified by Tonelli; the original product converges.

Markov's inequality, with thresholds o(R) chosen larger than the corresponding averages (e.g. R times the square root of the normalized integral, plus 1), excludes only o(R) length for S_h and attenuation. The weak-type bound excludes o(R) for the slope. Taking both functions and removing the countable projections leaves a point strictly in I_R satisfying (1). The same holds on the other side.

At each chosen x the anchored canonical identity at w_0=x+iY is
\[
 \frac{h(w_0+w)}{h(w_0)}
  =\exp(L_h(w_0)w)\prod_r E_1(w/(r-w_0)).
\]
Using |E_1(v)|≤exp(|v|²/2) and (1), for each fixed D,
\[
 \log\sup_{|z|\le D}|h(x+z)/h(x)|=o(R)
\tag{2}
\]
(or is bounded above by o(R); its supremum is at least 1). In particular Cauchy's fixed-radius estimate at the start of this section gives
\[
 \log\sup_{|\mu|\le T,\, |z|\le D}|F_\mu(x+z)/f(x)|\le o(R)+O(1).
\tag{3}
\]
This is the improvement over the earlier O(R log R) or power-exponent side estimates: cancellation in the log slope, a height-ratio integral, and a finite-radius operator bound remove the log loss and reach order two of minimal quadratic type.

## 3. Winding transfer

We include the count argument for completeness. For an entire real-component extension a(w) with |a(0)|≥c>0 and log sup on a fixed disk of radius 2T+2 bounded above by o(R)+O(1), Jensen gives o(R) zeros on [0,T] (multiplicities). For a nonvanishing continuous complex curve with k zeros of one real component, its net argument change is at most (k+2)pi: between these zeros it remains in a half-plane of argument width pi, and consecutive pieces glue continuously.

At the selected real x the parameter function F_mu(x)/f(x) is real on the real axis and equals P(0)≠0 at mu=0. The function F_mu(x+iY)/f(x) at mu=0 has modulus at least |P(0)| by height comparison. Rotate by a constant phase making the latter value positive, and take its analytic real-component extension (g(mu)+overline{g(overline mu)})/2. Bound (3) and Jensen show both real components have o(R) real parameter zeros in [0,M]. Since W(x,mu)=F_mu(x)+i F_mu'(x) is nonvanishing for positive mu, and F_mu(x+iY) is nonvanishing by strip preservation, their net parameter-side argument changes on any [mu_0,M], 0<mu_0<M, are o(R). Constant normalizations and rotations do not affect net changes.

The vertical z-sides for h=f and h=F_M are also zero-free by selection of x. Apply the same Jensen argument in the complex height variable y to the real-component extension of h(x+iy)/h(x), which equals 1 at y=0 and obeys (2) on every fixed disk. Its zero count on [-Y,Y] is o(R); the argument change of the vertical z-side is therefore o(R). No bound on a possibly huge real-axis log derivative is needed.

Choose mu_0 sufficiently small depending on R so that F_mu0/(P(0)f) lies in |w-1|<1/2 on both selected vertical sides and all nonreal zeros of f in the rectangle persist in small off-real disks by Rouché. Then F_mu0 vertical-side argument changes differ from those of f by O(1). The W rectangle in (x,mu) is zero-free. Each real zero of F_mu is simple; along x the W crossing of the imaginary axis is clockwise because at F_mu=0 its real derivative is F_mu' and its imaginary part is F_mu'. Thus the real zero count differs from minus the horizontal argument change of W divided by pi by a bounded endpoint error. Comparing horizontal changes at mu_0 and M using the parameter-side bounds gives real-count difference o(R). The analogous nonvanishing rectangle for F_mu(x+iY) gives upper-line argument difference o(R); by conjugation and the argument principle for the z-rectangle, its total zero count differs at mu_0 and M by o(R), including the vertical-side errors. Subtracting the real counts gives
\[
 N_{\rm nr}(f;R)\le N_{\rm nr}(F_M)+o(R).
\]
All roots in |z|≤R are inside the chosen rectangle because its horizontal sides have heights ±Y>A and its left/right sides lie strictly outside ±R. This proves A.

## 4. Spectral endpoint atoms and compact translated symbols

For B, the real exponential factor e^{bz} merely translates each output by b mu in its real variable. Remove it. The Fourier-Stieltjes representation gives the exact operator identity
\[
 F_\mu(z)=\int_{[-L,L]} f(z+i\mu\lambda)\,d\nu(\lambda).
\tag{4}
\]
Termwise Taylor integration is justified by uniform convergence on compact (z,mu) sets and finite total variation of nu. Reality of P forces nu(-E)=overline{nu(E)} by uniqueness of the Fourier transform on a compact interval (vanishing entire transform implies all moments vanish; polynomial density then gives the zero measure). Write c_+=nu({L}), c_-=overline{c_+}=nu({-L}), so |c_-|=|c_+|>0.

The family of all real translates P(t+z), t∈R, has compact local-uniform closure consisting of nonzero real zero-Gaussian LP symbols with infinitely many real zeros. Indeed P(t+z) is the transform of e^{it lambda}nu. These measures have a common total-variation bound and weak-* sequentially compact closure on [-L,L]. The entire transforms converge locally uniformly (equicontinuity or uniformly bounded derivatives plus pointwise convergence). After passing to a subsequence, e^{it L} converges to a unit-modulus phase. The endpoint atom at L in the limiting measure remains c_+ times that phase: test against continuous cutoffs supported in [L-delta,L] equal to one at L; contributions away from the atom are uniformly at most |nu|([L-delta,L)), tending to zero. The same holds at -L. Hence no limit transform is zero or constant. The transforms have common exponential-type bound and are bounded on the real axis. The LP closure under nonzero local limits follows from canonical LP closure. Any LP member with finitely many roots would be e^{az} times a real polynomial, since it is of finite exponential type; boundedness on R forces a=0 and the polynomial constant. This contradicts the two nonzero endpoint atoms. Thus every limit has infinitely many roots.

Moreover P has positive logarithmic curvature m(P). If m(P)=0, choose t_n real with P(t_n)≠0 and sum_lambda (t_n-lambda)^-2→0, where lambda here ranges over the real zeros of P, not spectral frequencies. A translated subsequential limit has a real root r; nearby real roots of P(t_n+z) by Rouché contribute at least a fixed positive quantity to that sum, contradiction. The same compactness gives bounded unit-interval zero counts, though that bound is not needed in the high-mass argument below.

For every fixed 0<a<M, the family
\[
 K_{a,M}=\overline{\{P(t+\mu z): t\in\mathbb R,\ a\le\mu\le M\}}
\tag{5}
\]
is compact and consists of nonzero real zero-Gaussian infinite-zero LP symbols by the preceding argument and compactness of the positive scaling interval. This is an ordinary translated family, not the normalized moving tilted symbol hull of the preceding work.

## 5. Fixed distant bands: bounded and unbounded local mass

Suppose now f∈S(A) has N_nr(f;R)=o(R). There exist real sequences xi_n^+→+infinity and xi_n^-→-infinity with distance from every nonreal root projection Re r tending to infinity. Indeed in [R,2R] and [-2R,-R] remove intervals of radius d_R→infinity about the at most o(R) near nonreal projections in |r|≤4R, choosing d_R=o(R) with d_R N_nr(f;4R)=o(R) (e.g. min(R^{1/2},(R/(1+N_nr(f;4R)))^{1/2})). Exterior projections cannot meet the test intervals for large R because |Im r|≤A. Thus a point remains on each side.

Fix either such sequence xi_n, a height Y>A, and
\[
 S_n=\sum_r|\xi_n+iY-r|^{-2}.
\]
Fix a compact positive parameter interval [a,M] and a horizontal half-width D>0. We prove that, if all outputs are nonzero, every sufficiently late n has NO nonreal root of F_mu in |\Re z-xi_n|≤D, uniformly in mu∈[a,M]. If this fails, take a failure subsequence; its S_n either has a bounded subsequence or tends to infinity along a subsequence. We treat both. Strip preservation confines the possible failures to |Im z|≤A.

### Bounded mass

Define B_n=Re L_f(xi_n+iY) and real entire
\[
 U_n(w)=f(\xi_n+w)e^{-B_n w}/|f(\xi_n+iY)|.
\]
The anchored canonical identity including exp(-gamma_f(w-iY)²), together with
\[
 -\Im L_f(\xi_n+iY)=2\gamma_fY+\sum_r (Y-\Im r)|\xi_n+iY-r|^{-2},
\]
gives uniform compact bounds when S_n bounded; |U_n(iY)|=1. By Montel a subsequence tends to a nonzero real entire U. Every fixed horizontal band eventually contains no nonreal roots of U_n, so Hurwitz gives U only real roots. Canonical S(A) closure from [local LP-hull stability, A](local-lp-hull-stability-agent96.md) implies U∈LP. The exponential-conjugation identity gives
\[
 F_\mu(\xi_n+w)=|f(\xi_n+iY)|\,e^{B_n w}
  [P(\mu B_n+\mu D)U_n](w).
\]
The symbol is in K_{a,M}. Local LP-hull stability through annihilators (Theorem B in the same proof) gives absence of nonreal zeros in every fixed disk for the nonzero outputs, even if a limiting symbol annihilates U. Taking radius exceeding sqrt(D²+A²) contradicts the failure. No spatial compensation is necessary, because the unnormalized translates of this spectral symbol are already compact.

### Diverging mass

Suppose S_n→infinity. Constants below may depend on f,A,Y,a,M,L,D, but not on n or mu. Work first in the enlarged horizontal band |x-xi_n|≤D+2, and heights |y|≤A+ML+2. The projections of all nonreal roots are eventually at distance much larger than these constants. We have the uniform height comparison
\[
 |f(x+i y_1)|\ge |f(x+i y_0)|\exp\!\big(c S_n(y_1^2-y_0^2)\big)
 \quad (0\le |y_0|\le |y_1|\le A+ML+2)
\tag{6}
\]
for a fixed c>0. To prove it set t=y². A real-root factor contributes log modulus (1/2)log(d²+t), d=x-u; its t derivative is 1/[2(d²+t)], bounded below by c/|\xi_n+iY-u|² on this bounded displacement and height range. A nonreal pair u±iv contributes
\[
 \tfrac12\log\big((d²+t+v²)^2-4tv²\big),\qquad
 \frac{d}{dt}\log|{\rm pair}|=\frac{d²+t-v²}{(d²+t+v²)^2-4tv²}.
\]
Because |d| is large and |v|≤A, this derivative is at least c/(d²+1), which in turn bounds below c' times the sum of the two reciprocal-square anchor masses. The real Gaussian contributes gamma_f≥0 and real canonical corrections are independent of y in modulus when grouped conjugately. Integrate and sum finite products, then pass to the canonical limit. A real zero at y_0=0 makes the product inequality trivial. This proves (6).

Put v=mu L, T_+(z)=c_+ f(z+iv), T_-(z)=c_- f(z-iv), and G=T_++T_-. Above the real axis in the band, T_+ is nonvanishing, as its argument has positive imaginary part and there are no nonreal input projections here. By (6), for 0≤y≤A (and a bounded slightly larger range),
\[
 |T_-/T_+|(x+iy)\le \exp(-c_1 S_n y)
\tag{7}
\]
with c_1=4caL>0. The remaining spectral integral E=F_mu-G satisfies
\[
 |E/T_+|(x+iy)\le |c_+|^{-1}
  \int_{(-L,L)}
    \exp[-c S_n a^2(L^2-\lambda^2)]\,d|\nu|(\lambda)=:\epsilon_n\longrightarrow0 .
\tag{8}
\]
Here (y+mu L)²-(y+mu lambda)²=mu²(L²-lambda²)+2y mu(L-lambda)≥a²(L²-lambda²). Dominated convergence applies to the interior measure, with no atom at either endpoint after removing T_±. This is why a spectral gap is unnecessary. Below the real axis the analogous bound uses T_- by reality. Equations (7)-(8) already exclude nonreal output zeros at heights y≥eta/S_n for every fixed eta>0 and sufficiently late n.

We must also handle arbitrarily small nonreal heights. In |Im z|≤aL/2, both T_± are nonvanishing on the enlarged horizontal band. Let r(z)=T_-(z)/T_+(z); |r(x)|=1 on R. The canonical logarithmic derivatives give
\[
 \frac{r'}r=L_f(z-iv)-L_f(z+iv)
   =4i\gamma_f v+\sum_{\alpha}
       \left(\frac1{z-iv-\alpha}-\frac1{z+iv-\alpha}\right).
\]
Each difference equals 2iv divided by the product of its two denominators. For real roots alpha both distances are uniformly comparable below to the anchor distance |\xi_n+iY-alpha|, since the shifted heights stay at least aL/2 from zero and all displacements are bounded. For nonreal roots alpha the large horizontal distance gives the same comparison. Differentiating adds only uniformly bounded reciprocal factors. Consequently
\[
 |r'/r|+\left|(r'/r)'\right|\le C S_n
\tag{9}
\]
for large n, absorbing the fixed Gaussian term. On the real line choose a continuous phase r(x)=exp(i theta(x)). Then theta'(x)=-2 Im L_f(x+iv). The derivative computation for (6) at y=v gives theta'(x)≥c_2 S_n, since v≥aL. Together with (9),
\[
 c_2 S_n\le \theta'(x)\le C S_n .
\tag{10}
\]
The real zeros of G are precisely theta(x) odd multiples of pi. In the original band every real x is within O(1/S_n) of such a zero in the enlarged band; consecutive zeros are separated by at least 2pi/(C S_n).

Choose a small fixed q>0 with Cq<1/4 and 2q<2pi/C. Around every such real zero x_0 relevant to the original band, take the disk |z-x_0|≤q/S_n (all lie within the enlarged band and |Im z|≤aL/2). On it r(z)=-exp(w(z)), where w(x_0)=0 and w'=r'/r. By (9)-(10), on the disk boundary,
\[
 c_2 q/2\le |w(z)|\le Cq<1/4
\]
for all large n: subtract the linear term w'(x_0)(z-x_0), whose error is O(S_n|z-x_0|²)=O(q²/S_n). The same comparison by Rouché gives exactly one zero of w in the disk. Since |w|<1/4 throughout, 1-exp(w) has exactly that one zero, and on the boundary its modulus is at least |w|/2≥c_2q/4. The remainder bound (8) holds above the real axis; below, using the T_- version and |r|≤exp(Cq) from (9), it gives |E/T_+|≤exp(Cq)epsilon_n. Hence Rouché gives exactly one zero of F_mu in each disk; it is real and simple by reality and the symmetry of the disk.

Finally take eta>0 smaller than q/2 and sufficiently small in terms of C,c_2,q. For 0<y<eta/S_n outside these disks, x is at least q/(2S_n) from each relevant real G-zero; otherwise z lies in one disk. By the monotone phase bounds (10) the distance of theta(x) to odd multiples of pi is at least c_2 q/2, so |1+r(x)|≥c_3 q>0. Integrating (9) on the vertical segment gives |r(x+iy)-r(x)|≤exp(C eta) C eta<c_3 q/2 by choice of eta. Together with (8) this precludes a zero there. At y≥eta/S_n we already have (7)-(8); below use reality. Thus all nonreal zeros in the fixed original band are excluded also in the diverging-mass case.

This completes the band lemma. It is the crucial new mechanism: no upper bound on the real root mass is required, and the same fixed vertical side works for the entire compact interval of dilations.

## 6. Completion of B and remaining cases

Assume the strict source antecedent. Every positive-mu F_mu is nonzero and every real zero is simple. By section 4, m(P)>0; the A82 verified contraction theorem supplies M sufficiently large that F_M is real-rooted or zero, and it is nonzero by the antecedent. If gamma_f=0, Theorem A makes N_nr(f;R)=o(R); the other case of B assumes this directly. Take distant left and right sides from section 5, uniformly nonreal-root-free for a≤mu≤M, where a>0 is arbitrary. With fixed top/bottom heights ±Y>A the nonreal count inside the rectangle is constant on [a,M]. For clarity, at any fixed mu one can slightly move each vertical side within its nonreal-free band to avoid real boundary zeros, and keep these displaced contours fixed for nearby mu; isolate real simple roots in conjugation-symmetric disks and off-real roots in separate disks. By Rouché and continuity the nonreal count cannot change locally. Thus F_a has no nonreal roots between these sides since F_M has none. Let the sides go to infinity, then a down to 0; F_a→P(0)f locally uniformly, and Hurwitz gives f∈LP. This proves B.

**Scope and evidence.** The zero-Gaussian winding theorem A applies to any finite-exponential-type LP symbol with the stated endpoint, even without endpoint atoms. The high-mass fixed-band argument B specifically uses the two nonzero endpoint atoms. It handles arbitrary S(A) zero distributions subject to zero Gaussian or sparse nonreal count, including input order two of minimal quadratic type, arbitrarily high local real-root density, and nonreal defects of constant height. Earlier proofs covered finite-exponential-type inputs for general positive curvature and O(R) total-count sparse defects for bounded-density symbols; this strictly expands those regimes. Positive-Gaussian inputs with N_nr not o(R), general symbols without endpoint atoms, and the original full classification remain open. No unrestricted original-solution credit.

[EndpointAtoms96.lean](EndpointAtoms96.lean) checks six scalar polynomial/margin identities used in (6)-(8), compiled locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. The analytic compactness, measure, winding and Rouché arguments are prose, not fully Lean formalized.

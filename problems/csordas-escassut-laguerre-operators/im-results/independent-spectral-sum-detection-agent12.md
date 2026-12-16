# Independent spectral sums: exact LP condition and full strip-class detection

Agent 12, 2026-12-12, [Issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result; independent review and external priority not cleared. Complements the [independent cosine-product theorem](phase-torus-cosine-detection-agent12.md), exact blob 62d88205171bf10311a52c00476139cccc277105. This covers sums, not just products.

## 1. Statement

Let 0<c_1<...<c_d=L be Q-linearly independent, a_j nonzero complex, a_0 real, and set
\[
 P(z)=a_0+\sum_{j=1}^d(a_j e^{i c_j z}+\overline{a_j}e^{-i c_j z}).
\]
The following are equivalent:
* P belongs to LP.
* 2|a_d|>=|a_0|+2\sum_{j<d}|a_j|.

If these hold and P(0)!=0, then for **every** f in the canonical strip class S(A), strict L[P(mu D)f](x)>0 for every real x and every positive mu implies f in LP. The same holds with a nonzero real scalar and a real exponential multiplying P, since these only rescale and translate outputs. In particular P has order one and infinitely many real zeros, with the exact source admissibility of Csordas–Escassut OP3.3, p.336. See [the source paper](https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf) and the [dossier](../README.md).

The new ingredient is a generic spatial regularity theorem for the whole phase torus. Unlike the independent-product proof it does not use a multiaffine corner. Unlike the commensurate argument it does not use an integer common-period winding; the winding is a vector, whose dot product with the independent frequencies determines it. For the common global strip transfer we explicitly use A96's [endpoint-atom theorem](endpoint-atom-detection-agent96.md), exact blob 7978f375035c1754100a11e9047848c59efcce70, and [commensurate phase theorem](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540, as reconstructed in §6 of the independent-product manuscript. The Cardon–de Gaston strict real-root simplicity theorem is used exactly as in A96's [local LP-hull stability](local-lp-hull-stability-agent96.md), exact blob 396af2e8e606789d38a6630e02d8b9495f754df7, §4, and the positive-curvature strip contraction as in A82. These dependencies remain explicit.

## 2. Symbol classification

For theta in the d-dimensional phase torus write
\[
 P_\theta(z)=a_0+\sum_j(a_j e^{i\theta_j}e^{ic_j z}
 +\overline{a_j}e^{-i\theta_j}e^{-ic_j z}).
\]
Real translates of P are dense in this compact family by Kronecker's theorem, and convergence is local uniform. Every limit is nonzero (distinct frequencies and nonzero extreme coefficients). If P in LP, Hurwitz gives P_theta only real zeros for every theta, in fact P_theta in LP. Thus for every y>0, the complex torus map theta->P_theta(iy) is nonvanishing. The one-coordinate winding in theta_d is -1 at large y (the term with frequency -L dominates), and therefore -1 at all y>0 by homotopy. Fix the other phases so the center of the theta_d ellipse is real and has absolute value |a_0|+2 sum_(j<d) |a_j| cosh(c_j y). This is achieved by choosing the real contributions with the same sign as a_0, or all positive if a_0=0. The ellipse has real semiaxis 2|a_d| cosh(L y) and imaginary semiaxis 2|a_d| sinh(L y), oriented clockwise. Its winding about zero being -1 forces the center's modulus strictly below the real semiaxis. Let y decrease to zero; the claimed coefficient inequality follows.

Conversely, assume that inequality. After absorbing arg(a_j) into phases, the individual theta_j terms at iy trace ellipses with real and imaginary semiaxes 2|a_j| cosh(c_j y) and 2|a_j| sinh(c_j y). Measure their vectors in the Euclidean norm scaled by the two semiaxes of the extreme ellipse. Every lower ellipse has scaled norm at most
\[
 \frac{|a_j|}{|a_d|}
 \max\{\cosh(c_j y)/\cosh(Ly),\sinh(c_j y)/\sinh(Ly)\}
 < |a_j|/|a_d|.
\]
The constant has scaled norm |a_0|/(2|a_d|cosh(Ly)), strictly below |a_0|/(2|a_d|) when nonzero. The sum of the lower terms and constant lies strictly inside the extreme ellipse, since either at least one lower term is nonzero or their sum is zero. It cannot cancel an extreme vector on its boundary. Hence P_theta(iy)!=0 for every theta,y>0; reality gives the lower half-plane, and real shifts are absorbed into theta. Thus every P_theta has only real zeros. It is a nonconstant real entire function of finite exponential type, with order <=1, hence in LP by its canonical factorization. It has infinitely many zeros: a bounded real-axis exponential polynomial with finitely many zeros would be a real exponential times a polynomial, and boundedness on both real half-lines makes it constant. This proves the equivalence, including equality cases.

## 3. Weak Laguerre inequality prohibits transverse multiple zeros

**Lemma 1.** Suppose G(x,t) is real analytic in x,t near a point (x_0,0), nonzero as an x-function at t=0, and L_x[G]>=0 for real x,t there. If G(x_0,0)=G_x(x_0,0)=0, then G_t(x_0,0)=0.

Let m>=2 be the multiplicity, so G(x_0+u,0)=a u^m+O(u^{m+1}), a!=0. If b=G_t(x_0,0)!=0, rescale x-x_0=|t|^{1/m}u and divide G by |t|. As t tends to zero from either side the resulting functions tend with their first two u-derivatives on fixed u-intervals to a u^m±b. This follows by the analytic Taylor expansion: all mixed terms with positive t degree and positive u degree vanish after division, and the leading pure x term is exactly a u^m. The Laguerre expression remains nonnegative under these real rescalings, so both limiting polynomials must have nonnegative Laguerre form. Choose the sign so the constant c=±b has the same sign as a. Directly
\[
 L[a u^m+c]=m a^2u^{2m-2}-m(m-1)ac\,u^{m-2}<0
\]
for sufficiently small positive u. Contradiction. The lemma applies to any phase variable or real analytic parameter with the other variables fixed. It does not claim that weak Laguerre inequality by itself excludes multiple roots.

## 4. Positive-Gaussian tilted limits and regular phase tori

Suppose h_n in S(A) tend locally uniformly to nonzero h in S(A), gamma_h>0, B_n real with |B_n|->infinity, and
\[
 L[P(\mu B_n+\mu D)h_n](x)>0
 \quad(x\in\mathbb R,\ \mu>0).
\tag{1}
\]
We prove h in LP. As in the independent-product proof, density of the flow t->(c_j t)_j in the torus gives, for fixed mu>0 and any theta, a sequence mu_n->mu with (c_j B_n mu_n)_j -> theta. For each fixed phase precision, compactness bounds the time needed uniformly over initial phases, and we take precision tending to zero slowly enough that the time correction is o(|B_n|). Using exact finite imaginary shifts and local uniform derivative convergence, (1) gives
\[
 L[G_\theta](x)\ge0,\quad
 G_\theta(z)=a_0 h(z)+\sum_j(a_j e^{i\theta_j}h(z+i\mu c_j)
 +\overline{a_j}e^{-i\theta_j}h(z-i\mu c_j))
\tag{2}
\]
for all real x, mu>0 and all theta.

Recall the high-imaginary anchored identity
\[
 \frac{h(iY+w)}{h(iY)e^{(h'/h)(iY)w}}
 \longrightarrow e^{-\gamma_h w^2},\qquad -\Im(h'/h)(iY)\ge2\gamma_h Y.
\tag{3}
\]
It follows from the canonical strip product: anchored reciprocal-square mass tends to zero by dominated convergence. Thus for fixed mu>0 the upper extreme shift in (2) dominates every other term as z=iY->i infinity, uniformly in theta. Each G_theta is nonzero as an entire function.

Let W_theta(x,mu)=G_theta(x)+iG_theta'(x). If W_theta=0, Lemma 1 applied in each phase variable gives all phase derivatives of G_theta equal to zero. Since
\[
 \partial_{\theta_j}G_\theta(x)
 =-2\Im(a_j e^{i\theta_j}h(x+i\mu c_j)),
\]
the phase term's complex value is then real, so there is a signed amplitude cancellation
\[
 a_0h(x)+\sum_j \epsilon_j\,2|a_j|\,|h(x+i\mu c_j)|=0,\qquad
 \epsilon_j\in\{-1,+1\}.
\tag{4}
\]
Zero amplitudes cause no exception.

For each fixed mu>0 the real x satisfying some (4) form a discrete set. To see this without making a global square-root choice, introduce formal variables X_j satisfying X_j²=h(z+i\mu c_j)h(z-i\mu c_j), and define the entire function
\[
 R_\mu(z)=\prod_{\epsilon\in\{\pm1\}^d}
 \left(a_0 h(z)+\sum_j \epsilon_j\,2|a_j|X_j\right).
\]
The polynomial product is invariant under every independent sign change of X_j, hence is a polynomial in their squares and h(z); the formula is well-defined and entire. On the real line choose X_j=|h(x+i\mu c_j)|, so (4) implies R_mu(x)=0. It is not identically zero: from (3), at z=iY,
\[
 X_j^2/h(iY)^2\longrightarrow e^{2\gamma_h\mu^2 c_j^2}.
\]
The scaled product R_mu(iY)/h(iY)^{2^d} therefore tends to the corresponding signed product with X_j/h(iY) replaced by e^{gamma_h mu² c_j²}; sign choices are irrelevant. Every limiting factor is nonzero by the strict weighted dominance
\[
 2|a_d|e^{\gamma_h\mu^2 L^2}>
 |a_0|+2\sum_{j<d}|a_j|e^{\gamma_h\mu^2 c_j^2},
\]
which follows from §2's coefficient inequality, positive gamma_h, positive mu, and c_j<L for j<d. This proves nonidentity, with no exceptional positive mu.

Call x regular at mu when W_theta(x,mu)!=0 for all theta. It is an open condition in (x,mu) by compactness, and for each positive mu regular x form a dense open set, because all nonregular x are among the discrete zeros of R_mu. This is the new replacement for the one-variable phase discriminant. It handles arbitrary multiplicities in the h-function, using the weak inequality rather than assuming generic transversality.

## 5. Vector phase winding and the retained defect contradiction

At a regular x define the integer vector m(x,mu) of coordinate winding numbers of W_theta as a map T^d->C*. It is independent of the fixed other phases in each coordinate circle. Equivalently
\[
 W_\theta(x,\mu)=\exp(i\,m(x,\mu)\cdot\theta)\exp(g(\theta))
\]
with a continuous periodic complex g: after removing the winding numbers the nonvanishing function has a continuous logarithm, by the covering-space lifting criterion. Consequently along a lifted line theta(t)=theta_0+c t, its net argument change is (m dot c) times the parameter length plus O(1), the bound coming from the bounded imaginary part of g on the torus.

For fixed mu, take any two regular points x_1<x_2. On the prelimit rectangle [x_1,x_2] × [mu,mu+delta_n], delta_n=|B_n|^{-1/2}, the exact W_n associated to (1) is continuous and nonvanishing. On the parameter sides at x_j it is uniformly close to W_theta(x_j,mu) at theta=c B_n s, by the finite shift formula, h_n->h and s->mu. The limiting torus map at each x_j has a positive minimum modulus, so the net argument change on that side is
\[
 B_n\delta_n(m(x_j,\mu)\cdot c)+O(1).
\]
On each horizontal side (parameter fixed at an endpoint), the real part of W_n is a real analytic function of x with a uniformly bounded number of zeros on [x_1,x_2]. Indeed from any subsequence extract limiting phase vectors; the real parts converge locally uniformly in complex x to the corresponding nonzero entire G_theta at mu, as shown in §4. Rouché on a slightly larger zero-free boundary gives the uniform bound. A nonvanishing curve with bounded zeros of its real part has bounded net argument change (each interval stays in a half-plane of width pi). The horizontal sides therefore cost O(1). Since the total winding of the nonvanishing rectangle is zero, division by |B_n| delta_n->infinity gives
\[
 (m(x_1,\mu)-m(x_2,\mu))\cdot c=0.
\]
Q-independence of c_j and integrality of m imply equality of the vectors. Write the common vector m(mu). At every mu>0 a regular x exists; its positive torus minimum persists for nearby mu. Thus m(mu) is locally constant and hence constant on (0,infinity).

Determine this vector at large mu, keeping a fixed real x. Let A_j^+=a_j(h+i h')(x+i\mu c_j), A_j^-=\bar a_j(h+i h')(x-i\mu c_j). For the two extreme coefficients,
\[
 |A_d^+|^2-|A_d^-|^2
 =-4|a_d|^2|h(x+i\mu L)|^2\,\Im(h'/h)(x+i\mu L)>0.
\tag{5}
\]
Moreover the difference of moduli is bounded below by a positive constant times |h(x+i mu L)| for sufficiently large mu. In fact above the strip -Im(h'/h)>=2 gamma_h mu L, and the full log derivative is O(mu) there for fixed x, by splitting canonical roots into |rho|<=2mu L+O(1) (count o(mu²), centered terms O(1/mu), compensators o(mu)) and the inverse-square tail o(mu). Thus the sum of the two moduli in (5) is O(mu |h|). Every lower coefficient and the constant term are exp(gamma_h mu² c_j²+o(mu²)), as upper bounds for h,h' from the canonical minimal-type remainder and Cauchy, whereas the extreme modulus |h(x+i mu L)| is exp(gamma_h mu² L²+o(mu²)), with the lower bound along high imaginary lines following by the standard canonical-product head-tail estimate. Since gamma_h>0 and c_j<L, the plus extreme dominates the sum of the opposite extreme and all lower coefficients. Rouché/homotopy on the phase torus gives m(mu)=e_d, the vector with a single 1 in the extreme coordinate.

Now fix any regular x at any mu>0 and hold the other phases fixed. In the coordinate w=e^{i theta_d},
\[
 W=A_d^+w+A_d^-w^{-1}+C.
\]
The circle winding is 1, so wW has winding 2 and is a polynomial of degree at most two with both roots strictly inside the unit disk by the argument principle. Its leading coefficient is nonzero, and the product of root moduli gives |A_d^-|<|A_d^+|. This holds regardless of C and extends as a weak inequality to all real x by density of regular x. If h had a nonreal root x_0+i y_0, y_0>0, the imaginary log derivative at z=x_0+i(y_0-epsilon) is positive for small epsilon>0 by the pole term i m/epsilon. At mu=(y_0-epsilon)/L the denominator is nonzero and (5) has the strictly opposite sign, contradiction. Thus h belongs to LP.

## 6. Global transfer

The spectral sums here have nonzero extreme atoms, so A96 endpoint-atom theorem B handles gamma_f=0 (and all inputs with sparse nonreal count). The family of all symbol translates is compact, nonzero LP, each with infinitely many real zeros by §2. Its logarithmic curvature has positive infimum by the A96 compactness argument: a vanishing curvature sequence would have a nonzero translated LP limit; a real root of that limit gives a bounded-distance translated root and hence a positive inverse-square contribution, contradiction. Thus A82's positive-curvature strip contraction gives a large positive dilation M with real-rooted nonzero F_M=P(MD)f (strictness excludes zero). All nonzero outputs stay in S(A).

For gamma_f>0, repeat the global transfer in independent-product §6, which reconstructs the common A96 finite-spectrum estimates:
1. Linear defect count N_nr(f;R)=O(R) by the high-line/real-line argument-principle subtraction, using common good sides with |h'/h|=O(R), anchor mass o(R), attenuation o(R) for h=f,F_M. The proof only requires finite spectrum, strip preservation, P(0)!=0, simple real output roots at every positive dilation, and a real endpoint. No product or commensurability hypothesis occurs.
2. On either side choose arbitrarily distant centers with bounded nonreal anchor mass and positive fixed separation from nonreal projections, by integrating the nonreal kernels and deleting small intervals about O(R) projections.
3. At bounded total mass, normalize U_n(z)=f(xi_n+z)exp(-B_n z)/|f(xi_n+iY)|, B_n=Re(f'/f)(xi_n+iY). The canonical product gives a nonzero local limit h in S(A), gamma_h>=gamma_f, and B_n=-2 gamma_f xi_n+o(|xi_n|), hence |B_n|->infinity. Exponential conjugation transfers the exact strict premise (1). Sections 4–5 give h in LP. For any positive compact dilation interval extract a limiting phase vector and dilation for a proposed defect sequence. Its limiting normalized output is P_theta(mu D)h, nonzero by the high-imaginary extreme dominance in §4, LP and simple-real by the Cardon–de Gaston strict simplicity theorem (P_theta is a zero-Gaussian infinite-zero real LP symbol). Rouché excludes nonreal zeros in a fixed compact disk. Equivalently use A96 local stability theorem B on the compact family of phase translates with positive compact dilations; it includes even annihilators.
4. At diverging total mass, bounded nonreal anchor mass and the fixed projection gap make the height-log-modulus derivative >=cS in the enlarged fixed band. The two extreme shifts of the finite spectrum dominate all interior shifts exponentially in S, uniformly in compact positive dilations. The real phase derivative between the two extremes is between cS and CS. The symmetric microscopic Rouché disks of radius q/S around the real phase roots contain precisely one real simple output zero each, and outside these disks the upper/lower dominance and phase separation exclude all nonreal output roots. These estimates are explicitly proved in independent-product §6 and require only distinct extreme frequencies and finite spectrum, not independence or product structure.
5. The resulting fixed nonreal-free left/right bands and a nonvanishing high contour give constant nonreal count on each compact positive dilation interval: locally move the vertical sides within their bands to avoid real boundary roots, then use Rouché and simplicity of every real root. The count at M is zero, so the count at any a>0 is zero between arbitrarily distant bands. Send the bands to infinity and a down to zero; P(aD)f tends locally to P(0)f with P(0)!=0. Hurwitz and canonical membership give f in LP.

This proves the full theorem, including positive Gaussian and arbitrary defect count. All dependencies and their scope are stated above; no full-original promotion.

## 7. Exact Lean companion and frontier

[SpectralTorus12.lean](SpectralTorus12.lean) checks six exact rational algebra statements (the monomial perturbation expression and sign, inductive signed-amplitude bounds and noncancellation, weighted dominance, root product). Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, local exit 0; all six printed axiom lists standard-only (propext, Classical.choice, Quot.sound). This is not a Lean formalization of Kronecker density, real analytic perturbations, winding, canonical products, complex contour methods, or the full theorem. The primary-source scope is as in the pinned independent-product proof.

The new theorem covers, for example, P(z)=cos(sqrt(2) z)+a cos z with |a|<=1 and P(0)!=0, and arbitrary independent-frequency sums meeting the exact dominance inequality. The genuinely general finite spectral symbol may have rational relations among its frequencies (including dependent harmonics and mixed sums/products). The transverse multiple-zero lemma still holds there, but the phase variables act on more than one term, and the discrete signed-amplitude cancellation certificate does not carry over. No claim is made for those remaining symbols. Independent review and scoped priority review requested; no change to the original-solution count.

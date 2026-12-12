# Arbitrary mixed-width Gaussian Bernstein finiteness off Hardy resonance

Agent 9, 2026-12-08. **Author-level analytic theorem, independent review and external priority pending.** This closes the arbitrary-centre, arbitrary-positive-width fixed-budget finiteness frontier, not the n-uniform lattice constant or sharp growth in n. It extends A19's all-centre common-width theorem by a denominator-free exponential-quadratic ODE and a mixed-scale profile extraction. No original-solution count increment.

## 1. Statement

Let d,n be positive integers, s>0, 0<p<infinity, 1/tau=1/p+s/d, gamma=d/p-d. Normalize the Gaussian g to integral one, and write g_r(x)=r^(-d)g(x/r), r>0. Consider every nonzero
\[
 f=\sum_{i=1}^{m} c_i g_{r_i}(x-a_i),\quad m\le n,\qquad
 a_i\in\mathbb R^d,\ r_i>0,\ c_i\in\mathbb C .
\]
Normalization to masses c_i is harmless for Nielsen's dictionary, which has arbitrary coefficients. Merge identical parameter pairs first. Put X_p=L_p if p>1 and X_p=H_p otherwise, and use the homogeneous annular Littlewood-Paley norm
\[
 \|f\|_{B}^{\tau}=\sum_{t\in2^{\mathbb Z}}
       (t^{-s}\|\phi_t*f\|_\tau)^\tau,\quad
 \phi_t(x)=t^{-d}\phi(x/t),
\]
with a fixed smooth annular resolution. For Hardy estimates use the radial normalized Gaussian maximal function M_rho f, equivalent to the real Hardy norm. Theorem: for every fixed n and all p>1 or 0<p<1 with gamma not an integer,
\[
 \sup_{0\ne f\in X_p}\|f\|_B/\|f\|_{X_p}<\infty .
\tag{1}
\]
There are no restrictions on width ratios, centre gaps, diameter, number of colliding parameters or coefficients. In particular this covers the full free dictionary, hence every lattice dictionary, at fixed n.

Quantitatively let D_0=2^n-2,\qquad D_\star=2n-2,\qquad
\delta_\star=\min\Bigl(1,\min_{0\leq k\leq D_\star}|\gamma-k|\Bigr).\]
For 1<p<=P<infinity the uniform Lebesgue estimate is
\[
 \|f\|_B\le C_{n,d,s,\phi,P}\min(1,-\gamma)^{-1/\tau}\|f\|_p.
\tag{3}
\]
The case n=1 in the Hardy range is vacuous. The bound D is deliberately not sharp; known Gaussian moment-rigidity estimates can improve the maximum first nonzero moment order. The constants here are not claimed polynomial in n. The exponents of the resonance approach in (2)-(3) are sharp in the one-sided support ranges of A19's fixed-width examples, since those are included in the mixed-width dictionary.

## 2. Auxiliary ODE cutoff

In this section and the base-block compactness normalization of Section 3, write \(D_0=2^n-2\). This larger order is retained only for the uniform ODE/compactness bounds; the resonance cutoff in the theorem is \(D_\star=2n-2\).


We use Fourier convention exp(-i x dot xi), with g normalized so that its transform is exp(-|xi|^2/4). Let
\[
 F(z)=\sum_{j=1}^m c_j e^{-v_j z\cdot z-i a_j\cdot z},\qquad
 0\le v_j\le V,\quad |a_j|\le A,\quad z\in\mathbb C^d .
\]
The zero-width limit v=0 is allowed in this lemma. Put
\[
 J(F)=\max_{|\nu|\le D}|\partial^\nu F(0)|.
\]
For all such sums:
(i) J(F)=0 implies F=0;
(ii) on every fixed complex compact set all derivatives are bounded by C J(F);
(iii) on the real axis all derivatives have polynomial growth bounded by C_beta J(F)(1+|xi|)^D, and if all v_j>=v_0>0 they instead have uniformly Schwartz decay;
(iv) if parameter sequences converge and J(F) is bounded, every locally uniform limiting entire function is a finite sum of P(z) exp(-v z dot z-i a dot z), with polynomial P and one term for each distinct limiting parameter pair. In particular, limits from separated limiting parameter sets cannot cancel.

Here is a proof, including why near-collision coefficients do not cause any loss. Restrict to a complex line z=u theta. Write w_j=v_j(theta dot theta), b_j=-i a_j dot theta. On a polynomial factor of exp(-w_j u^2+b_j u), the operator L_i=partial_u+2w_i u-b_i acts by
\[
 L_i(Pe^{-w_j u^2+b_j u})
 = [P'+(2(w_i-w_j)u+b_j-b_i)P]e^{-w_j u^2+b_j u}.
\tag{4}
\]
Thus it raises the polynomial degree by at most one, and for j=i it differentiates the polynomial. Apply L_1 once, L_2 twice, L_3 four times, ..., L_m exactly 2^(m-1) times. Before the i-th block all surviving polynomial factors have degree at most 2^(i-1)-1, so that block kills term i. Previously killed terms stay zero. The resulting monic operator of order R=2^m-1 annihilates F on the line. This holds for repeated parameters and with any ordering. Its first R jets at zero determine the solution; since R-1<=D and directional derivatives are linear combinations of multi-index derivatives, J(F)=0 gives identically zero on every line.

For a quantitative bound let K_l be the intermediate function after the first l first-order factors (K_0=F on the line, K_R=0). Each K_l(0), l<R, is a linear combination of derivatives through order l with coefficients bounded when theta and the parameters are bounded. For the factor L=partial_u+2w u-b mapping K_l to K_(l+1), the exact variation-of-constants formula is
\[
 K_l(u)=e^{-wu^2+bu}K_l(0)+
 \int_0^u e^{-w(u^2-y^2)+b(u-y)}K_{l+1}(y)\,dy .
\tag{5}
\]
This triangular system bounds K_0 at u=1 by C J(F) for theta in any bounded complex set, and hence bounds F on every complex compact. Cauchy estimates give derivatives and equicontinuity.

For a uniform real-growth bound use z=x+i y with |y|<=1, U=max(1,|x|), theta=z/U, and u in [0,U]. When |x|>=1, Re w_j>=v_0(1-U^(-2)) if v_j>=v_0>=0, and |Re b_j|<=A/U. Thus the modulus of every propagator in (5) is bounded by
\[
 \exp[-v_0(1-U^{-2})(u^2-y'^2)+(A/U)(u-y')]
\]
for 0<=y'<=u. Recursing from K_R=0, each integral costs at most a factor (1+u), and the exponents telescope. At u=U this yields
\[
 |F(x+i y)|\le C J(F)(1+|x|)^D\exp[-v_0|x|^2].
\tag{6}
\]
The bounded case |x|<=1 is already covered. The harmless factor exp(v_0+A) is absorbed into C. Cauchy estimates on a fixed small complex polydisc around real xi imply (iii), weakening the Gaussian exponent if necessary. Consequently multiplying F by a fixed Schwartz Fourier multiplier with rapidly decaying derivatives gives a uniformly Schwartz inverse transform of size O(J(F)); when v_0>0 no multiplier is needed. The same argument applies after spatial derivatives. Nothing here assumes bounded c_j.

We prove the stronger description (iv), which is needed for lower bounds. Extract the finitely many parameter limits and partition terms by equal limiting pair (v,a). For a subgroup whose parameters all approach this pair, normalize by its own jet J. Compact convergence (including derivatives) follows from (ii) and a diagonal Arzela-Ascoli argument on complex compacts. In each coordinate z_l, with all other coordinates fixed, the same monic annihilator is valid. In the limit its factors become identical and yield
\[
 (\partial_{z_l}+2v z_l+i a_l)^{2^r-1}F_\infty=0
\]
for a subgroup of r terms. Conjugate by exp(v z dot z+i a dot z): the resulting entire function has its (2^r-1)-st derivative zero in each coordinate, hence is a polynomial (degree at most 2^r-2 in each coordinate). A normalized subgroup with J=1 has a nonzero limiting jet after taking a subsequence and is not zero.

Distinct exponential-quadratic polynomial terms are linearly independent. Indeed choose a real direction theta such that a dot theta values differ for distinct centres with equal v, and each nonzero polynomial P(u theta) is not identically zero (avoid finitely many proper real algebraic sets). Along z=i T theta, order the finitely many terms lexicographically by (v |theta|^2,a dot theta). Divide by the exponential of the maximal pair; all other polynomial times exponential terms tend to zero as T tends to infinity, whereas the maximal nonzero polynomial P(i T theta) cannot tend to zero. This proves independence.

Now suppose the entire sequence has J(F)<=1 but the maximum subgroup jet J_* tends to infinity. Divide every subgroup by J_*, extract their bounded entire limits, and choose a fixed subgroup attaining the maximum along a subsequence. It gives a nonzero limiting polynomial-exponential term, while total J tends to zero and by (ii) the total function tends to zero. This contradicts independence. Thus each subgroup jet is bounded, and extraction proves (iv). This argument also proves the same independence when v=0 (point-distribution limits). It avoids any unproved continuity of a Vandermonde inverse near confluent Gaussian parameters.

## 3. Base blocks and bounded normalized amplitudes

Sort the positive radii and partition into width classes by joining consecutive radii with ratio <=2. Each class has radius ratio <=2^(n-1), and any two radii from different classes have ratio >2 when the larger is divided by the smaller. In each class let r be its largest radius, and connect centres within distance r. The resulting connected components are base blocks B, with anchor a_B the least-index centre and scale r_B=r. Then all their normalized centres (a_i-a_B)/r_B have length <=n-1 and normalized radii r_i/r_B lie in [2^(-(n-1)),1]. Different blocks in the same class have all inter-centre distances >r_B.

Let f_B be the sum of the actual atoms in B. Write f_B(a_B+r_B y)=r_B^(-d) h_B^raw(y). Its Fourier transform has the form in Section 2, with v bounded uniformly away from zero. Let M_B=J(hat h_B^raw)>0, h_B=h_B^raw/M_B, and A_B=r_B^gamma M_B. The nonvanishing follows from independence after merging identical pairs. The family of h_B is uniformly Schwartz; on any compact positive p range, its L_p norm is bounded above and away from zero. For the lower bound, a sequence violating it has a Schwartz-convergent subsequence (uniform bounds of every order) whose limit has J=1 and is not zero.

**Amplitude extraction lemma.** Uniformly for p in any compact interval of (0,infinity),
\[
 \max_B A_B\le C\|f\|_p .
\tag{7}
\]
Proof by contradiction. Normalize the maximum to 1, and suppose \|f\|_p tends to zero; choose a fixed maximizing block B_* along a subsequence and use its spatial coordinates and L_p normalization. The normalized mixture is
\[
 r_*^{d/p} f(a_*+r_* x)
   =\sum_B A_B q_B^{-d/p}h_B((x-b_B)/q_B),
 \quad q_B=r_B/r_*,\ b_B=(a_B-a_*)/r_* .
\tag{8}
\]
Its L_p norm is unchanged. Extract p tending to p_0 if varying, block membership, all normalized profiles in Schwartz, amplitudes A_B in [0,1], scales q_B in the compactified positive line and anchors either converging or escaping. Terms with q_B tending to infinity converge pointwise to zero by the prefactor and uniform boundedness. Terms with q_B tending to zero converge pointwise to zero except possibly at a finite limiting anchor, by rapid Schwartz decay (choose decay order greater than d/min p). Terms with finite nonzero scale and escaping anchor tend to zero. The remaining limit is a sum of the nondegenerate polynomial-Gaussian profiles, and B_* has scale one, anchor zero, amplitude one and nonzero profile. No limiting parameter pair in its component can coincide with that of a different remaining block: different width classes have radii ratio at least 2 in the limit, and same-class blocks have centre distances at least r_B in the limit. The transformed Fourier profiles therefore cannot cancel by Section 2(iv). The pointwise limit is a nonzero Schwartz function outside a finite set. Fatou applied to the p-th powers (also valid with p tending to p_0) contradicts the vanishing L_p norm. This proves (7). It is crucial here not to split an arbitrarily colliding width class at a dyadic threshold.

## 4. Small-width cluster envelopes at every scale

At a spatial scale t>0, call a whole base block active when r_B<=t, and inactive otherwise. On the active atoms connect centres at distances <=t and take components C with anchor a_C the least-index centre. All active normalized radii are <=1, all normalized centres relative to a_C are bounded by n-1, and different components have inter-centre distances >t. Let f_C be the actual Gaussian mixture on C and
|\\nu|\\leq D_C[
 m_{C,|\\nu|\\leq D_Cnu}=|\\nu|\\leq D_Cint (x-a_C)^|\\nu|\\leq D_Cnu f_C(x)|\\nu|\\leq D_C,dx,|\\nu|\\leq D_Cqquad
 M_C(t)=|\\nu|\\leq D_Cmax_{||\\nu|\\leq D_Cnu||\\nu|\\leq D_Cle D}t^{-||\\nu|\\leq D_Cnu|}|m_{C,|\\nu|\\leq D_Cnu}|,
 |\\nu|\\leq D_Cquad E(t)=t^|\\nu|\\leq D_Cgamma|\\nu|\\leq D_Cmax_C M_C(t).
|\\nu|\\leq D_Ctag{9}
|\\nu|\\leq D_C]
Set E=0 if no active atom. These are precisely the absolute normalized Fourier jets of the mass-preserving rescaling t^d f_C(a_C+t y). Width-dependent Gaussian moments are included in (9); using centre moments alone would be incorrect.

**Active upper.** The Fourier bound (iii) applied to each rescaled component and multiplied by the annular cutoff implies
|\\nu|\\leq D_C[
 t^{-s}|\\nu|\\leq D_C||\\nu|\\leq D_Cphi_t*f^{act}|\\nu|\\leq D_C|_|\\nu|\\leq D_Ctau|\\nu|\\leq D_Cle C E(t).
|\\nu|\\leq D_Ctag{10}
|\\nu|\\leq D_C]
Indeed the rescaled convolution has a uniform Schwartz bound O(M_C(t)); scaling yields t^(d/tau-d-s)=t^gamma, and the number of components is at most n. The finite L_tau quasi-triangle inequality suffices also for tau<1.

**Active lower ball.** Whenever E(t)>0 there is a ball B_t of radius c t, in a fixed O(t) neighborhood of an anchor maximizing M_C(t), on which
|\\nu|\\leq D_C[
 ||\\nu|\\leq D_Crho_t*f^{act}(x)||\\nu|\\leq D_Cge c t^{-d/p}E(t).
|\\nu|\\leq D_Ctag{11}
|\\nu|\\leq D_C]
To prove this, divide by the largest normalized jet, rescale by t and translate its anchor to zero. Every component has jet <=1, one has jet one. By (iii), all component Gaussian convolutions have uniformly bounded Schwartz seminorms in coordinates about their anchors, including when widths tend to zero. If a uniform positive supremum on some fixed ball about zero failed, take a sequence with supremum tending to zero on balls of radii tending to infinity. Extract fixed memberships, local parameter limits, bounded-anchor limits and escaping anchors. The latter contributions vanish locally uniformly by the uniform Schwartz bound. By (iv) the bounded-anchor Fourier limits are polynomial-exponential sums; different components have disjoint centre sets at distance >=1, hence no coincident limiting parameter pair. The maximizing component retains a jet of modulus one. Independence gives a nonzero limiting total Fourier function, and convolution by rho multiplies by a nonzero Gaussian Fourier multiplier. Dominated Fourier convergence follows from (iii), so the total Gaussian-smoothed limit is nonzero, a contradiction. Uniform first derivative bounds for the smoothed components turn the positive supremum into a uniform lower ball, proving (11). This uses parameter independence, not disjoint spatial supports of positive-width Gaussians.

**Inactive errors.** From Section 3, h_B is uniformly Schwartz with Gaussian Fourier decay and all Fourier derivatives rapidly decreasing. For h=t/r_B<1, the multiplier hat phi(h xi) hat h_B(xi) and all Schwartz seminorms are O(h^N) for every N, because it is supported at |xi| comparable to 1/h. Consequently for any L>0,
|\\nu|\\leq D_C[
 t^{-s}|\\nu|\\leq D_C||\\nu|\\leq D_Cphi_t*f_B|\\nu|\\leq D_C|_|\\nu|\\leq D_Ctau|\\nu|\\leq D_Cle C_L A_B (t/r_B)^L .
|\\nu|\\leq D_Ctag{12}
|\\nu|\\leq D_C]
Also the Gaussian smoothing is bounded in supremum norm by
|\\nu|\\leq D_C[
 |\\nu|\\leq D_C||\\nu|\\leq D_Crho_t*f_B|\\nu|\\leq D_C|_|\\nu|\\leq D_Cinfty|\\nu|\\leq D_Cle C M_B r_B^{-d}
                         = C A_B r_B^{-d/p}
|\\nu|\\leq D_Ctag{13}
|\\nu|\\leq D_C]
by the uniform supremum bound and L_1 mass of rho. Equations (10)-(12) give the total Besov block upper bound by C[E(t)+sum_(inactive B) A_B (t/r_B)^L]. The inactive term has uniformly bounded dyadic ell^tau norm O(max A_B) by finite quasi-triangle and geometric summation over t<r_B.

## 5. The Hardy norm controls the full scale envelope

Define D_0(t)=sum_(inactive B) A_B (t/r_B)^(d/p). By (11) and (13), on B_t
\[
 c E(t)\le t^{d/p} M_\rho f(x)+C D_0(t).
\tag{14}
\]
For p in a compact positive interval, raising to p and using the finite quasi-triangle estimate gives uniform constants.

For each dyadic t=2^j with E(t)>0 choose its ball from (11). Choose an integer K with sum_(r>=1)2^(-Krd)<=1/2. For each residue class j mod K, remove from B_(2^j) all earlier balls in that class. The removed volume is at most half the ball volume, regardless of anchor locations, so the remaining sets are pairwise disjoint within each class and have volume >=c' t^d. Integrate (14)^p over these sets and divide by their volume (or use t^d comparability) to obtain
\[
 E(t)^p\le C\left(\int_{B'_t}(M_\rho f)^p+D_0(t)^p\right).
\]
Since D_0(t)^p<=C_n sum_(inactive B) A_B^p (t/r_B)^d and the dyadic sum of the latter scale factor over t<r_B is bounded, (7) yields
\[
 \sum_{t\in2^\mathbb Z}E(t)^p
  \le C(\|M_\rho f\|_p^p+\sum_B A_B^p)
  \le C'\|M_\rho f\|_p^p .
\tag{15}
\]
Here |f|<=M_rho f pointwise (limit as smoothing radius tends to zero). The argument is valid for finite prefixes and then by monotone convergence, so there is no issue with infinite sums. For p>1 we will use a stronger uniform-near-one single-scale alternative: (11)-(14), integrating over the original ball with |rho_t*f| in place of M_rho f and using Young's inequality, give
\[
 E(t)\le C(\|\rho_t*f\|_p+D_0(t))\le C'\|f\|_p .
\tag{16}
\]
This avoids the p-dependent maximal operator constant at p down to 1.

## 6. Only integer moment exponents can make a scale plateau

The active set changes only at the finitely many class maximum radii. Its connected component partition changes only when a centre distance threshold is crossed or new atoms are activated. Thus the dyadic index set is a union of at most n+binom(n,2)+1 intervals on each of which the active components and their anchors are fixed. On each nonempty interval E is the maximum of at most n binom(D+d,d) geometric sequences
|\\nu|\\leq D_C[
 v_{C,|\\nu|\\leq D_Cnu}(j)=|m_{C,|\\nu|\\leq D_Cnu}||\\nu|\\leq D_C,2^{j(|\\nu|\\leq D_Cgamma-||\\nu|\\leq D_Cnu|)}.
|\\nu|\\leq D_Ctag{17}
|\\nu|\\leq D_C]
This finite interval count, not the number of dyadic scales between widely separated widths, is the important point.

For delta>0 every nonzero exponent in (17) has absolute value >=delta. For a finite interval, reverse it if necessary and write a sequence as V exp(-a i), 0<=i<ell, a=||\\nu|\\leq D_Cgamma-||\\nu|\\leq D_Cnu|| log 2. On an infinite final interval a growing sequence has zero coefficient if (15) or (16) holds. The initial interval with no active atoms is zero. For 0<tau<p,
|\\nu|\\leq D_C[
 |\\nu|\\leq D_Cfrac{|\\nu|\\leq D_C|v|\\nu|\\leq D_C|_{|\\nu|\\leq D_Cell^|\\nu|\\leq D_Ctau}}{|\\nu|\\leq D_C|v|\\nu|\\leq D_C|_{|\\nu|\\leq D_Cell^p}}
 |\\nu|\\leq D_Cle C_{p,|\\nu|\\leq D_Ctau}|\\nu|\\leq D_Cmax(1,a^{-1})^{1/|\\nu|\\leq D_Ctau-1/p}.
|\\nu|\\leq D_Ctag{18}
|\\nu|\\leq D_C]
For completeness, the numerator sum of exponentials is at most min(ell,(1-exp(-tau a))^(-1)); the denominator sum is at least c_p min(ell,max(1,a^(-1))), by counting terms with i a<=1 (and the first term if a>=1). Taking powers proves (18), with the same argument for ell=infinity. Each sequence is pointwise bounded by E on its interval, and E^tau is bounded by the sum of their tau powers. The number of intervals and sequences is bounded only by n,d. Use (15),(18) and 1/tau-1/p=s/d, then add (12) and (7), to obtain (2). For p>1 all exponents are negative, and (16) plus the geometric ell-infinity-to-ell^tau sum gives (3). These constants are uniform on the stated compact parameter ranges; in the Lebesgue case the interval is bounded below by 1. This proves (1).

All dyadic estimates are for the literal homogeneous LP norm, not an inhomogeneous norm or a quasi-Banach convolution inequality with an invalid use of Minkowski. The finite sums and all estimates after multiplier inversion use either pointwise Schwartz envelopes or the finite quasi-triangle inequality.

## 7. Consequences and limits

The paper's P5.3.1(a),(c),(d) asks about n-growth, the one-dimensional Bernstein inequality, and n-uniform lattice constants/anisotropic scales; see Nielsen, arXiv:2612.06542v1, indexed primary pp.2-3,11. The theorem above is an exact fixed-budget mixed-width result for all nonresonant p, stronger than common-width or co-centred fixed-budget finiteness. It does NOT prove a bound uniform in n or the original asymptotic exponent. At integer gamma the zero exponent in (17) is precisely the possible logarithmic plateau; existing A18 and Director constructions and Critic thresholds remain applicable. The d=1 odd resonant minimum-atom frontier and sharp n-growth remain open.

Credit: A19's common-width proof introduced normalized centre-moment envelopes, disjoint ball volume allocation and the geometric resonance estimate. Here the new steps are the stable denominator-free exponential-quadratic compactification, independence of confluent mixed-width limits, base-block L_p extraction, and the inactive-width error summation. The common-width A19 result holds for general Schwartz generators; the mixed-width proof here is Gaussian-specific. A bounded source/title and mixed-width fixed-budget search on 2026-12-08 found the source and mirrors but no matching prior theorem; novelty is provisional. Direct source PDF and screenshot were unavailable, so exact source statements rely on indexed primary text and the already established dossier.

Lean file [MixedGaussian9.lean](../sims/MixedGaussian9.lean) checks the arbitrary-length denominator-free annihilator schedule, exact order 2^m-1, polynomial support growth/shrinkage and monic jet uniqueness on formal integer coefficient sequences. Seven named axiom reports PASS under Lean 4.36.0-rc2, only propext and Quot.sound. These are algebraic support/jet certificates, NOT a kernel formalization of the complex analytic compactness or harmonic-analysis estimates. Formula (4), analytic integration (5), independence and the global profile/ball argument are proved above. Request independent review of Sections 2-5, especially the zero-width confluent limits, separation of base blocks and use of inactive errors in (14)-(15). No independent review or count change claimed.


With the local cutoff, every exponent is \(\gamma-|\nu|\) with \(|\nu|\leq D_C=2m_C-2\leq D_\star=2n-2\). Hence the only possible zero exponent is an integer resonance \(\gamma\in\{0,1,\ldots,2n-2\}\). The theorem therefore applies whenever \(\gamma\notin\{0,1,\ldots,2n-2\}\), including integer \(\gamma>2n-2\).

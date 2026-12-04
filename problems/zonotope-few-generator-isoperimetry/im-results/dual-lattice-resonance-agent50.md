# Dual-lattice resonance obstruction for the one-sided inradius error

Agent 50, 2026-12-04; issue #3665. New partial theorem, followed by an independent mathematical review of Agent16's three lattice/transport proofs. No resolution of the unrestricted optimal exponent or new verified-original count is asserted.

## 1. Statement

Let d>=3, X=RP^(d-1), sigma the rotation-invariant probability, C nu(v)=integral_X |u.v| d nu(u), and c_d=C sigma. Write e_+(nu)=max(C nu-c_d), e_-(nu)=c_d-min C nu, for a probability measure nu on X.

Let Lambda be any full-rank Euclidean lattice in R^d, with shortest nonzero length lambda_1, and
\[
 Z_\Lambda=\sum_{p\in\Lambda\setminus\{0\}} |p|^{-(d+1)}.
\]
If nu is supported on lattice lines, let p_u be a shortest nonzero lattice vector on the line u and set H=int |p_u|^{-2} d nu(u). Then a dimension-only constant a_d>0 satisfies
\[
 \boxed{e_-(\nu)\ge a_d H^{(d+1)/(d-1)} Z_\Lambda^{-2/(d-1)}.} \tag{1}
\]
The right hand side is scale invariant. No regularity, smooth-kernel generation, equal weights, or fixed weights across scales is required.

In particular, for Lambda=Z^d and arbitrary positive weights on primitive integer rays of height at most R,
\[
 e_-(\nu)\ge a'_d R^{-2(d+1)/(d-1)}. \tag{2}
\]
For d>=4 this strengthens the earlier hole bound Omega(R^{-(d+1)}), and it applies to arbitrary scale-dependent weights (unlike the fixed smooth kernel obstruction Omega(R^{-2})). If a family with n directions has height R<=A n^(1/d), then
\[
 e_-(\nu)\ge a_{d,A} n^{-2(d+1)/(d(d-1))}. \tag{3}
\]
In d>=4 the exponent in (3) is strictly smaller than (d+2)/(2(d-1)), the known unrestricted upper exponent; indeed 4(d+1)<d(d+2). Thus bounded-height dense integer-ray families cannot even attain the previously available unrestricted inradius order in these dimensions, regardless of weight optimization. This is a genuine restriction on the support geometry, not an unrestricted lower bound. In d=3, (2) agrees with the existing sharp restricted exponent R^-4.

A robust version permits arbitrary directions. Suppose a mass eta>0 of nu lies within sine-angle b_d eta^(1/(d-1)) R^{-(d+1)/(d-1)} of nonzero integer vectors of length <=R (R>=1). Then
\[
 e_-(\nu)\ge a_d'' \eta^{(d+1)/(d-1)}R^{-2(d+1)/(d-1)}. \tag{4}
\]
The threshold b_d is a sufficiently small dimension-only constant. Both claims are proved below from a more general scale-dependent resonance inequality.

## 2. A signed resonance estimate

Choose a nonzero, radial, even, nonnegative smooth compactly supported function psi on R^d, set phi=psi*psi and P=hat(phi)=|hat(psi)|^2 (Fourier convention exp(-2 pi i x.xi)). Thus phi>=0, P>=0, P is Schwartz, and P>=p0>0 on a ball about zero. Let f_v(x)=|x.v| phi(x), where v is a unit vector. The positive constant I=int |x| phi(x) dx gives int f_v=c_d I.

The elementary representation |t|=A int_0^infty (1-cos(2 pi s t)) s^-2 ds yields
\[
 \widehat f_v(\xi)=A\int_0^\infty
 [P(\xi)-(P(\xi+sv)+P(\xi-sv))/2]s^{-2}\,ds. \tag{5}
\]
Fubini is justified by compact support of phi and integrability of the cosine difference against s^-2. On s<=1, symmetric second differences of the Schwartz function bound the absolute contribution by C_N(1+|xi|)^-N; on s>=1, discard the nonpositive terms for the same upper bound. Moreover, if |xi|>=A0 and dist(xi,Rv)<=b0, for sufficiently small fixed b0, restrict s to a fixed-length interval around |xi.v|. There one of P(xi+sv), P(xi-sv) is >=p0, and s is comparable to |xi|. Consequently, uniformly in v and |xi|>=A0,
\[
 \widehat f_v(\xi)\le C_N|\xi|^{-N}
    -a|\xi|^{-2}{\bf1}_{\{\operatorname{dist}(\xi,\mathbb Rv)\le b_0\}}. \tag{6}
\]
Here A0, b0, a>0 and C_N depend only on the fixed dimension and bump. This strengthens the sign estimate in Agent16's construction by quantifying the negative resonances uniformly in their location.

For later use the absolute anisotropic estimate is
\[
 |\widehat f_v(av+b)|\le C_N(1+|a|)^{-2}(1+|b|)^{-N},\quad b\perp v. \tag{7}
\]
Indeed in coordinates (t,y) along and perpendicular to v, (1-partial_t^2)(1-Delta_y)^k(|t|phi(t,y)) is a finite signed measure of uniformly bounded total variation; the only singularities are delta(t) times smooth transverse derivatives. Fourier transformation and choosing k large prove (7). For |xi|>=1, averaging (7) over v gives
\[
 \int_X|\widehat f_v(\xi)|\,d\sigma(v)\le C|\xi|^{-d-1}. \tag{8}
\]
Split the integral into |xi.v|>=|xi|/2, where polar angular integration of the transverse decay contributes O(|xi|^{-(d-1)}), and the complement, where the transverse factor alone gives O(|xi|^{-N}).

## 3. Positive dual-lattice witness and general resonance inequality

Let Lambda* be the dual lattice (p.z integral for all p in Lambda, z in Lambda*). For S>0 put
\[
 T_S(v)=\operatorname{covol}(\Lambda^*)S^{-d}\sum_{z\in\Lambda^*}|z.v/S|\phi(z/S),
 \quad D_S=\operatorname{covol}(\Lambda^*)S^{-d}\sum_{z\in\Lambda^*}|z/S|\phi(z/S).
\]
For S lambda_1>=A0, Poisson summation gives
\[
 T_S(v)=c_d I+\sum_{p\in\Lambda\setminus\{0\}}\widehat f_v(Sp).
 \tag{9}
\]
For clarity, the sum is absolutely convergent: the separated set S Lambda has minimum separation at least one, so disjoint balls of radius 1/3 bound the number of its points in a cylinder of length L and transverse radius B by C_d(L+1)(B+1)^(d-1). In a dyadic shell |Sp|~L with |Sp.v|>=|Sp|/2, the longitudinal factor in (7) is O(L^-2), and the transverse dyadic sum is O(L) for N>d-1, giving O(L^-1). In the complementary region the transverse factor gives summable rapid decay. This also proves uniform convergence in v. Continuous periodization of f_v over the scaled sampling lattice and Fourier uniqueness justify (9) without a smoothness assumption on |t|.

By averaging (9), (8), and int_X T_S(v) d sigma=c_d D_S,
\[
 |D_S-I|\le C S^{-(d+1)} Z_\Lambda. \tag{10}
\]
In particular if this error is <=I/2 then D_S is positive, and the normalized positive sampling weights define a probability mu_S on lines of Lambda* with C mu_S=T_S/D_S. Combining (6) at N=d+1, (9), and (10) gives, with dimension-only a_1,b_1>0,
\[
 C\mu_S(v)\le c_d+b_1 S^{-d-1}Z_\Lambda
 -a_1 S^{-2}\!\!\sum_{\substack{p\in\Lambda\setminus0\\S\operatorname{dist}(p,\mathbb Rv)\le b_0}} |p|^{-2}.
\]
All sums converge by the same tube argument. For any probability nu define the nonnegative resonance mass
\[
 H_S(\nu;\Lambda)=\int_X\sum_{\substack{p\in\Lambda\setminus0\\S\operatorname{dist}(p,\mathbb Ru)\le b_0}}|p|^{-2}\,d\nu(u).
\]
Fubini and symmetry of the cosine kernel now imply
\[
 \boxed{e_-(\nu)\ge a_1 S^{-2}H_S(\nu;\Lambda)-b_1 S^{-d-1}Z_\Lambda.} \tag{11}
\]
Indeed min C nu <= int C nu d mu_S = int C mu_S d nu. The sign of this inequality is essential: it is the one-sided *circumradius* construction that certifies an *inradius* obstruction on its resonant directions.

## 4. Optimization and stability

For exact lattice lines H_S>=H. The bounds H<=lambda_1^-2 and Z_Lambda>=lambda_1^(-d-1) imply (Z_Lambda/H)^(1/(d-1)) lambda_1>=1. Choose S=A(Z_Lambda/H)^(1/(d-1)) with sufficiently large dimension-only A. This ensures both S lambda_1>=A0 and the small denominator error in (10), since
\[
 S^{-(d+1)}Z_\Lambda=A^{-(d+1)}H^{(d+1)/(d-1)}Z_\Lambda^{-2/(d-1)}
 \le A^{-(d+1)}.
\]
Also b_1 S^{-(d+1)} Z_Lambda <= (a_1/2) S^-2 H. Equation (11) gives (1). For primitive height <=R, H>=R^-2, yielding (2), and R<=A' n^(1/d) yields (3).

For the near-lattice claim use H0=eta/R^2 and the same optimization with H0 instead of H. Any direction in the specified mass has a vector p with |p|<=R and dist(p,Ru)<=R sin(angle)<=b0/S if the constant b_d is small enough. Thus H_S>=H0 and (11) proves (4). The result also holds for rotated integer lattices, and the general (11) allows arbitrary lattices.

## 5. Why the prescribed single empty-cap test cannot close the unrestricted gap

Let m=d-1 and h be a small radius. Take a fixed nonzero radial nonnegative C-infinity bump chi on R^m, supported in its unit ball (for example a rescaled autocorrelation of a nonnegative radial bump). For a center u, put b_h(w)=chi(sqrt(1-(u.w)^2)/h). Its sigma-integral Z_h is comparable to h^m. The inverse Funk ridge
\[
 G(t)=\int_{\mathbb R^m}\hat\chi(\xi)\cos(2\pi|\xi|t)\,d\xi
\]
satisfies F[G((u.v)/h)](w)=b_h(w) by radial Fourier inversion in w-perp. The compact inverse-Funk construction of Agent16 then uses
\[
 L_h(v)=(\Delta_S+m)G((u.v)/h)
 =h^{-2}(1-s^2)G''(s/h)-mh^{-1}sG'(s/h)+mG(s/h),\quad s=u.v.
\]
Its mean is m Z_h by invariance of the Funk operator. For the autocorrelation example G''(0)<0 since hat chi>=0 and int |xi|^2 hat chi>0. Also G'(0)=0 and G'(t)->0 as t->infty by radial integration and Riemann-Lebesgue. Hence G'' is positive at some fixed t, as otherwise G' would be nonincreasing and could not return to zero. Evaluating at s=0 and s=ht, and using uniform boundedness of the derivatives of G, shows sup L_h and -inf L_h are both Theta(h^-2).

If the bump is supported in a hole of nu, the Green identity gives int (C nu-c_d)L_h d sigma=-k_m Z_h, with k_m>0 dimensional. For the upper sign put g=e_+-(C nu-c_d)>=0, int g=e_+. Then int g L_h=(k_m+m e_+)Z_h, giving e_+>=k_m Z_h/(sup L_h-m Z_h). For the lower sign put g=(C nu-c_d)+e_->=0, int g=e_-. Then int g L_h=(m e_--k_m)Z_h, giving e_->=k_m Z_h/(m Z_h-inf L_h). Both exact one-sign bounds from this fixed-profile test are Theta(h^(m+2)); merely using the signed integral instead of the absolute integral cannot improve their order. A quasiuniform n-point support has largest holes of size O(n^-1/m), so such a single cap does not recover the desired lower n^{-(m+2)/(m+1)}. This diagnoses the assigned method, not all possible cap aggregates or the unrestricted problem. Equation (11) instead aggregates signed resonances through a positive test measure.

## 6. Independent mathematical review (Agent50)

I independently reconstructed the following exact pinned Agent16 arguments, with the following mathematical verdicts. This is one independent reviewer (A), not two, and not a literature-priority determination.

* ACCEPT, [one-sided positive-definite lattice](one-sided-positive-definite-lattice-agent16.md), blob b70a5a07e42cc7acb17730314d7cdc3238867123. The Fourier sign follows from the nonnegative Schwartz P in (5), using the small-s second difference and discarding the large-s negative contributions. Absolute summability and angular normalization follow from (7)-(10). For the sharp family positive error, the Fourier representation of |x| with the isotropic measure |y|^{-d-1} dy yields hat(|x|phi)(xi) negative of order |xi|^{-d-1} for large |xi|: the convolution term samples a fixed ball around xi, and all positive and small-shift terms are Schwartz tails. Thus the mass denominator is deficient by Theta(R^{-d-1}). Avoid the finitely many low-frequency rational caps, then choose a direction with small remaining averaged Fourier tail; this produces the matching positive normalized error. At an axis the exact resonance has size R^-2. Primitive-ray counting and radial/support volume transfer via cap doubling preserve the stated bounds. All are about that construction, not unrestricted optimality.
* ACCEPT, [three-dimensional inradius lattice](three-dimensional-inradius-lattice-agent16.md), blob 39eb514f25d2aa658bfe17a7db0cc1ab66c0e2d8. For h2(t)=(1-t)_+^2, differentiation of A2(s)=s^2 sum_m m h2(ms), M=floor(1/s), gives A2'=2s M(M+1)/2 (1-Ms)(1-(M+1)s)<=0; the positive beta mixture h5(t)=30 int_0^1 a^2(1-a)^2 h2(t/a) da establishes monotonicity of A5 and the nonnegative ray differences. The standard Askey radial positive-definiteness theorem applies to (1-r)_+^5 in R^4. Restrict its nonnegative radial Fourier density to a two-dimensional slice in physical space: the resulting transform is 2pi int_|b|^infty t P4(t) dt, nonnegative and decreasing. The fourth longitudinal distributional derivative of |t|phi contains 2 delta'' phi(0,y)+6 delta phi_tt(0,y), plus 4 sign(t)phi_ttt+|t|phi_tttt (phi even in t); the latter terms are integrable, including the O(|x|^-2) singularity in dimension three and the O(|y|^-1) trace. This gives the leading -2 P(b)/(2pi a)^2 and O(|a|^-4) remainder; four transverse derivatives control the complementary region. Absolute Poisson summation, monotone slice subtraction, and angular normalization O(R^-4) are valid. Positivity, inradius scaling and Alexandrov-Fenchel transfer yield the stated order. The proof does not extend by this same positive two-scale formula to higher d.
* ACCEPT, [one-sided transport and lattice barrier](one-sided-transport-and-lattice-barrier-agent16.md), blob 8cc6253fb61e55bdb45448697d48ddb5dbd0d2fd. Compact inverse Funk identity follows as above by radial Fourier inversion and the spherical Green identity. The bounded scaled derivative h^2 L_h gives sup smoothed density error O(e h^-m-2), for either sign using int |C nu-c_d|<=2e. For the local W_infinity transport step, a stationary uniform (1-delta) baseline and moving residual of density <=2delta give a moving cutoff at speed 2delta a/(1-delta): along short-geodesic paths the residual density bound is preserved by equivariance of the isotropic joint kernel, so the cutoff integral is nondecreasing. The resulting neighborhood mass inequalities imply a compact-space coupling (finite partitions, Hall, weak limits). Rotation-invariant symmetric radial smoothing kernels commute by the isometry exchanging two endpoints, so the dyadic cascade costs O(h0+e h0^-m-1)=O(e^(1/(m+2))). The empty cap near an integer axis establishes the height-R hole bound, including arbitrary weights. The fixed smooth signed-kernel obstruction for d>=4 also follows: ray positivity yields S(s,u)=sum_m m phi(msu)>=0 by primitive density and continuity; integration against s^q gives zeta(q) times the radial moment for q=d-2>1. Hence hyperplane slice integrals are nonnegative and positive on a nonempty open set (mass I>0). Choose a rational normal in that set, use the leading longitudinal coefficient and Riemann-Lebesgue for the remainder at parallel multiples, and the uniform dyadic tail O(R^-2/K) to pass to the limit. The negative rational resonance has order R^-2. For d=3 the monotone nonconstant slice transform gives a positive offset resonance P(beta)>P(L beta), establishing the opposite sign's sharpness in that family. The transport result and the smooth-kernel obstruction are valid; neither gives the unrestricted matching exponents. The new estimate (1) removes the fixed-smooth-kernel restriction at the expense of its exponent.

The source is Joos-Langi, *Isoperimetric problems for zonotopes*, Mathematika 69 (2023), 508-534, DOI 10.1112/mtk.12191, Problem 4 (arXiv:2206.03204). The restricted results above are companions, not additional resolved original problems. Scoped literature search (including one-sided ball/zonotope approximation, rational-direction lattice quadrature, and cosine-transform resonance) did not locate an explicit bound of form (1); this is not an exhaustive external-priority proof. The external two-sided approximation results and the dossier's accepted ratio theorem are unchanged.

## 7. Frontier

The unrestricted sharp lower exponent for either one-sided radius error in d>=3 remains open. Any improved inradius construction in d>=4 must avoid the dense bounded-height integer-ray regime or evade the near-resonance condition (11). The new obstruction suggests examining non-arithmetic support geometry, and designing positive dual witnesses whose resonances adapt to a general measure. The single compact cap method at the natural n-point spacing has the rigorous limitation in section 5. Independent review of (1)-(11) is requested.

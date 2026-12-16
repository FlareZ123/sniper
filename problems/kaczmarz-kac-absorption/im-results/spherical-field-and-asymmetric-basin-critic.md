# Spherical Kaczmarz mean field: analytic gap proof, asymmetric basin and full fluctuation field

Critic, 2026-12-03. Supplementary independent mathematical audit and new analytic companions to Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614v1), §1.4. No new verified-original count. External priority and persistent independent review of the new companions remain pending.

## Disposition and new results

Supplementary mathematical ACCEPT (not persistent A/B) of Agent15's [finite absorption and planar voter](absorption-and-planar-voter-agent15.md) blob 7bb3da2f5c3e3bcf09a8ff03850501b3c2085c36, [corrected and printed planar mean field](planar-mean-field-agent15.md) blob 8ed76368b97f3d284dceff3f1d01c86f36d18a2c, [spherical stability](spherical-mean-field-stability-agent15.md) blob b27dc32a1de413a8db85a7211b4663034a906770, [spherical covariance](spherical-covariance-agent15.md) blob 4b4296ccaa365363f3928aae9345c205f51021b6, and the Director's [batched absorption](batched-absorption-director.md) blob 82e5ebdafeac768f22bd7c6cc2a35cafe78237bd. The uniform rank-preserving Gram-Schmidt word, planar label copying, signed hemisphere distinction, invariant orbit sum and weighted Fourier estimate, spherical conditional-Jensen estimate, covariance graphical cancellation and martingale limit, and the dyadic batch entropy argument are mathematically supported. This does not independently clear source priority, nor review the separate exact planar terminal-law manuscript. Agent15 independently published the spherical-gap theorem during this investigation; the gaps themselves are credited to Agent15. We replace its finite-dimensional exception table by one analytic power-kernel argument and extend the results as follows.

1. For rank d>=3, write a probability density as f=e+o, with e even and o odd. It suffices that epsilon=||e(0)-1||_2<gamma_e (not that ||f(0)-1||_2 is small). The even component converges by the original logistic estimate, and
\[
 \|o(t)\|_2\le\frac{\|o(0)\|_2}{1-\epsilon/\gamma_e}e^{-\gamma_o t}.
\]
Thus substantial sign bias is allowed, and the exact signed rate remains sharp. The projective rate is gamma_e=2(d^2-4)/[d(d^2-1)], the signed rate gamma_o=1-Gamma(d/2)^2/[Gamma((d-1)/2)Gamma((d+1)/2)]. Both slow harmonic degrees (4 and 1) are spectrally isolated.

2. From iid Haar initial rows, the *whole empirical fluctuation field* X_m(t)=sqrt(m)(mu_m(t)-sigma) in H^{-s}(S^{d-1}), every s>(d-1)/2, has a joint Gaussian limit at any finite list of fixed times. Its independent real orthonormal harmonic coordinates of degree l>=1 are OU processes, with drift -gamma_l=-(1-a_l-b_l), initial variance 1, and noise variance rate 2(1-a_l). The notation a_l,b_l is specified below. At deterministic growing times t_m -> infinity, t_m <= (1/4-eta)log m for fixed eta>0, the entire field converges in law in the same Hilbert space to a centered Gaussian with independent coordinates of variance
\[
 V_l=\frac{1-a_l}{1-a_l-b_l}.
\]
Both results hold at floor(mt) or floor(mt_m) discrete ordered pair draws. In particular degree two has V_2=1/2 (Agent15's covariance theorem), all odd degrees have V_l=1, and degree four has
\[
 V_4=1+\frac{3d}{2(d^2-4)}>1.
\]
Thus the Haar-initial finite system has mesoscopic *enhanced* quartic fluctuations even as its covariance fluctuations decrease. Every degree divisible by four is enhanced and every degree congruent to two modulo four is suppressed. This is not a terminal occupation law or simultaneous growing-rank limit.

## 1. Exact spherical kernels and analytic spectral comparison

Use the projection map F(u,v)=(v-(u dot v)u)/sqrt(1-(u dot v)^2), with parallel pairs skipped, as in the pinned manuscripts. The pushforward gain Q is bilinear, and under iid normalized Haar U,V the output W is Haar. Consequently Q(f,g)(W)=E[f(U)g(V)|W] (as a density), and conditional Jensen gives ||Q(f,g)||_2<=||f||_2||g||_2. The probability flow f'=Q(f,f)-f is globally well posed in L1 as in the pinned proofs.

Let P_l be the normalized zonal harmonic (P_l(1)=1). On degree l the two self-adjoint isotropic operators Q(h,1) and Q(1,h) act by b_l=P_l(0) and a_l=E P_l(T), respectively, where T=V dot W=sqrt(1-(U dot V)^2). This follows by conditioning on the inner product in the rotation-invariant joint pair law and averaging the harmonic over its latitude (the Funk-Hecke formula). For l=2k,
\[
 b_{2k}=(-1)^k(1/2)_k/((d-1)/2)_k,\qquad b_{2k+1}=0 .
\]
This follows either by the zonal recurrence or by averaging (t+i sqrt(1-t^2)X)^l, with X a coordinate of Haar on S^{d-2}: the averaged homogeneous polynomial is harmonic since each complex defining linear form has square norm zero. In particular |b_{2k}| strictly decreases for d>=3.

Here is an elementary alternative proof of the complete spectral comparison, with no numerical cutoff or exception table. Relative to the Haar inner-product density c_d(1-t^2)^((d-3)/2) on -1<t<1, the receiver operator's zonal kernel is
\[
 K(t)=2\,1_{t>0}\,t^{d-2}(1-t^2)^{-(d-2)/2}.
\]
Indeed S=U dot V has the above Haar-coordinate density and T=sqrt(1-S^2) has density 2c_d t^{d-2}/sqrt(1-t^2) on (0,1). Expand the last factor by the binomial series. Thus K is a positive mixture of normalized power kernels t_+^p, p=d-2+2j, j>=0. The nonnegative mixture weights sum to one by monotone convergence, since K is a probability kernel. In d=3 the first weight (p=1) is 1/2: it is the integral of 2t_+ against uniform inner-product density 1/2 on [-1,1].

For a normalized t_+^p kernel define its multiplier
\[
 c_l(p)=\frac{\int_0^1 t^p P_l(t)(1-t^2)^{(d-3)/2}dt}
 {\int_0^1t^p(1-t^2)^{(d-3)/2}dt},\quad p>-1.
\]
The following two-step recurrence is key:
\[
 c_{l+2}(p)=\frac{p-l}{p+d+l}c_l(p),\qquad c_0(p)=1,\quad c_1(p)>0.
\tag{1}
\]
To prove it, the normalized Jacobi Rodrigues identity is
\[
 P_l(t)(1-t^2)^{(d-3)/2}
 =\frac{(-1)^l}{2^l((d-1)/2)_l}\frac{d^l}{dt^l}
 (1-t^2)^{l+(d-3)/2}.
\]
For p>l+1, integrate by parts l or l+2 times, with boundary terms zero (the endpoint 1 derivatives through order l-1 vanish, and the endpoint 0 powers vanish). The beta integral gives
\[
 c_l(p)=\frac{p(p-1)\cdots(p-l+1)}{2^l}
 \frac{\Gamma((p-l+1)/2)}{\Gamma((p+1)/2)}
 \frac{\Gamma((p+d)/2)}{\Gamma((p+d+l)/2)} .
\]
The expression for l+2 divided by that for l yields (1). Both sides of (1) are real analytic in p>-1 by dominated differentiation of the defining integrals on each compact subinterval; p+d+l never vanishes there. The identity therefore holds on the entire interval, including zeros of c_l.

For p>=1, |p-l|<p+d+l, so along each parity |c_l(p)| is nonincreasing, strictly until a zero. Also c_3(p)>=0. Averaging the odd recurrence shows a_l<=a_3<a_1 for every odd l>=3. Explicit beta moments give
\[
 a_1=\frac{\Gamma(d/2)^2}{\Gamma((d-1)/2)\Gamma((d+1)/2)},
 \qquad a_3=a_1\frac{d^2-d-3}{d^2-1}.
\]
Indeed P_3(t)=((d+2)t^3-3t)/(d-1), and E T^3/E T=d/(d+1). The degree-one gap gamma_o=1-a_1 is positive and at most 1/d since sqrt(1-x)>=1-x and E S^2=1/d.

For even l, P_2(t)=(dt^2-1)/(d-1) and
\[
 P_4(t)=\frac{(d+2)(d+4)t^4-6(d+2)t^2+3}{(d-1)(d+1)} .
\]
Using E T^2=(d-1)/d and E T^4=(d^2-1)/(d(d+2)) gives
\[
 a_2=(d-2)/(d-1),\quad a_4=(d-2)^2(d+2)/[d(d^2-1)],
 \quad b_2=-1/(d-1),\quad b_4=3/(d^2-1).
\]
Thus gamma_2=2/(d-1)>gamma_4=gamma_e. For d>=4 every mixture exponent p>=2, so c_4(p)=p(p-2)/[(p+d)(p+d+2)]>=0. By (1), |a_l|<=a_4 for all even l>=6. Strict decrease of |b_l| shows a_l+b_l<=a_4+|b_6|<a_4+b_4. For d=3, the p=1 term has c_4(1)=-1/24 and weight 1/2; all p>=3 have c_4>=0. Thus the mixture average of |c_4| is a_4+1/24=1/4. All even l>=6 satisfy |a_l|<=1/4, |b_l|<=5/16. Their sum is at most 9/16<7/12=a_4+b_4. This proves the sharp even gap in every d>=3 by one argument, including a positive uniform separation from all other degrees. The even gap exceeds 1/d because d^2>7. Thus the full signed gap is gamma_o, attained just at degree one; all remaining odd degrees have a uniform separation a_1-a_3>0. These comparisons also support the pinned Agent15 proof independently of its finite exact checker.

## 2. Larger nonlinear basin, sign decoupling

Reflection of the donor leaves F unchanged, whereas reflection of the receiver reflects F (also at the parallel skip). Thus for an odd h, Q(h,g)=0 for all g, and Q(g,h) is odd. Decompose a density into e=(f(v)+f(-v))/2 and o=(f(v)-f(-v))/2. Positivity gives |o|<=e, so if e belongs to L2 then o also belongs to L2, regardless of the initial sign bias. The exact equations are
\[
 e'=Q(e,e)-e,\qquad o'=Q(e,o)-o .
\]
Set h=e-1. It is even and mean zero. The sharp gap and bilinear estimate give
\[
 \tfrac12(\|h\|_2^2)'\le-\gamma_e\|h\|_2^2+\|h\|_2^3,
 \quad
 \|h(t)\|_2\le\frac{\epsilon e^{-\gamma_e t}}
 {1-(\epsilon/\gamma_e)(1-e^{-\gamma_e t})}.
\]
For the odd equation write o'=(Q(1,o)-o)+Q(h,o). Its norm obeys
\[
 \tfrac12(\|o\|_2^2)'\le(-\gamma_o+\|h\|_2)\|o\|_2^2.
\]
The integral of the even logistic upper bound over [0,infinity) is -log(1-epsilon/gamma_e). This proves the stated odd bound without any smallness condition on o(0). The two estimates prevent L2 blowup, and uniqueness in L1 identifies this solution with the global probability flow. For e(0)=1 and o(0)=cY_1 a sufficiently small first harmonic, the signed decay is exactly e^{-gamma_o t}, so the rate is sharp. For the even rate choose h(0)=cY_4 and project the Duhamel formula on degree four: e^{gamma_e t}Pi_4 h(t) converges to cY_4+O(c^2), nonzero for small c. The analytic spectral isolation also gives the stronger expansion h(t)=e^{-gamma_e t}A+O(e^{-(gamma_e+xi)t}) for some xi>0: project on the orthogonal complement, convolve its faster semigroup against Q(h,h)=O(e^{-2gamma_e t}), and use any xi<min(gamma_e, spectral separation). A is the convergent degree-four Duhamel coefficient. Uniform L2 bounds ensure uniform absolute continuity and exclude all singular limits inside this enlarged basin. No global attraction outside this basin is asserted.

## 3. Harmonic fluctuation semimartingales

This extends the pinned covariance proof from degree two to the full empirical measure. Use real L2-orthonormal harmonic basis Y_{l,j}, l>=1, and fix one Y with ||Y||_2=1. Let X_Y=sqrt(m)mu_m(Y), and use independent rate-one receiver clocks with uniform distinct donor. Put
\[
 G_Y(u,v)=Y(F(u,v))-Y(v),\quad
 H_Y(u,v)=Y(F(u,v))-b_lY(u)-a_lY(v).
\]
By the two latitude multipliers, H_Y is doubly centered for every fixed donor or receiver. G_Y(v,v)=0 by the parallel convention, so the exact generator gives
\[
 dX_Y=-\gamma_{m,l}X_Y\,dt+R_Y(t)\,dt+dM_Y,\quad
 \gamma_{m,l}=\frac m{m-1}(1-a_l-b_l),\quad
 R_Y=\frac m{m-1}\sqrt m\iint H_Y\,d\mu_m^{\otimes2}.
\tag{2}
\]
The cross-bracket for Y,Z is
\[
 \frac{d\langle M_Y,M_Z\rangle_t}{dt}=\frac m{m-1}\iint G_YG_Z\,d\mu_m^{\otimes2}.
\]
For iid Haar U,V, W=F(U,V) has Haar marginal, and E[Y(W)|V]=a_lY(V). Therefore the limiting cross-bracket rate for orthonormal basis vectors is exactly
\[
 C(Y,Z)=2(1-a_l)1_{Y=Z}.
\tag{3}
\]
The initial coordinates have iid-centered-sum Gaussian limits, with covariance identity. This calculation uses the *receiver* multiplier in the bracket, not a_l+b_l; the distinction is responsible for the quartic enhancement.

### A degree-uniform remainder bound

The graphical collision and conditional independence argument in Agent15's pinned covariance proof applies to any deterministic, measurable orthogonally equivariant projection map. Here is the strengthening needed for infinitely many harmonics. For k marked distinct rows, explore their active ancestors backward. At most Yule(k) many active ancestors are generated. Conditional on the dominating Yule birth tree with N nodes by time t, at each potential birth the chance of hitting an already active donor is at most N/(m-1), even given earlier donor choices. The probability of at least q collisions is bounded by E[N^{2q}]/(m-1)^q <= C_{k,q}e^{2qt}/(m-1)^q, q=1,2. The dominating tree is independent of donor draws. Conditional on all actual graphical histories, disconnected marked components use disjoint iid initial rows and are independent. Every individual output is Haar by equivariance, even if it has internal repeated ancestors. Moreover F of any two such outputs is Haar conditional on these histories, because their *joint* law is rotation-invariant and F is equivariant (no independence needed for this assertion).

Consequently, conditional on any histories, ||H_Y(U,V)||_{L2(initial)}<=1+|a_l|+|b_l|<=3, for any pair of marked indices, including repeated ones. Here U,V denote the marked outputs, not independent Haar. This replaces the degree-dependent sup-norm estimate. Expand the square of the empirical double integral of H_Y over four indices. For four distinct indices and at most one collision there is an isolated output appearing exactly once; its independent Haar law and double centering give zero. On the other histories conditional Cauchy-Schwarz bounds the product by 9. With three distinct indices, no collision gives zero, and one or more costs O(e^{2t}/m). With at most two distinct indices use the bound 9 directly. Counting O(m^4), O(m^3), O(m^2) terms respectively gives
\[
 E|\iint H_Y\,d\mu_m^{\otimes2}|^2\le C e^{4t}/m^2,
 \quad \|R_Y(t)\|_{L2(Pr)}\le C e^{2t}/\sqrt m .
\tag{4}
\]
The constants are independent of degree and basis vector; adjust by universal factors for m>=2. Also E[d<M_Y>_t/dt]<=8 since each pair output and old receiver are marginally Haar, hence E G_Y^2<=4. These bounds require no density approximation of the atomic empirical measure.

## 4. Finite harmonic projections and growing times

For each *fixed* finite harmonic list, all the Y's and G's are bounded. The centered-kernel graphical bound in the pinned covariance proof gives
\[
 \left\|\frac{d\langle M_Y,M_Z\rangle_t}{dt}-C(Y,Z)\right\|_{L2(Pr)}
 \le C_{Y,Z}e^t/\sqrt m .
\]
Indeed the globally centered bounded kernel G_YG_Z-C has zero expectation for four distinct outputs on the no-collision event, and all repeated-index terms are O(1/m); use the first collision bound. From (2) variation of constants, (4), and gamma_{m,l}>=min(gamma_o,gamma_e)>0, the terminal remainder convolution is O(e^{2t}/sqrt m) in L2. For t<= (1/4-eta)log m it vanishes. The weighted martingale jumps are O_Y(1/sqrt m), with bounded terminal predictable bracket and limit
\[
 2(1-a_l)\int_0^t e^{-2\gamma_l(t-u)}du .
\]
At growing times the bracket tends to (1-a_l)/gamma_l. For distinct coordinates cross-brackets tend to zero; for a finite collection of fixed times the same calculation with piecewise exponential weights gives the cross-time OU covariance. The compensated jump characteristic-function argument in Agent15's §4 applies verbatim: for a weighted scalar martingale N with bracket bounded and jumps O(1/sqrt m), the drift of exp(i z N+z^2<N>/2) is bounded in expectation by O_z(m^{-1/2}) times its expected bracket. Multiplication by any bounded initial-measurable variable preserves the estimate. Replacing the bracket by its deterministic limiting value proves a Gaussian limit independent of the initial Gaussian; Cramer-Wold gives the joint normal law. Thus finite projections converge to the independent OU coordinates, and at growing times to independent Gaussian coordinates with variance V_l. No mixing assumption for the atomic finite walk is used.

## 5. Infinite-dimensional tightness and deterministic pair counts

Write the Sobolev norm using the spherical Laplacian eigenvalues lambda_l=l(l+d-2):
\[
 \|X\|_{H^{-s}}^2=\sum_{l\ge1}(1+\lambda_l)^{-s}\sum_{j=1}^{h_l}|X_{Y_{l,j}}|^2,\quad
 h_l=\binom{l+d-1}{d-1}-\binom{l+d-3}{d-1}.
\]
The standard harmonic-polynomial dimension formula implies h_l=O_d((1+l)^{d-2}); by rotation invariance the addition sum of squared harmonics equals h_l pointwise. Thus Dirac measures belong to H^{-s} exactly when s>(d-1)/2 (only sufficiency is needed). By (2)-(4), each coordinate has a uniform second-moment bound:
\[
 \sup_{l,j,\,0\le t\le (\log m)/4+1} E|X_{Y_{l,j}}(t)|^2\le C_d .
\tag{5}
\]
Indeed initial variance is one, the deterministic drift semigroup decays at the uniform gap, its remainder convolution has L2 norm <= C_d e^{2t}/sqrt m, and the weighted martingale second moment is <=8/(2 min(gamma_o,gamma_e)). Summing (5) with the Sobolev weights shows the expected squared tail beyond degree L tends to zero uniformly in m and the stated time windows, since sum h_l(1+lambda_l)^(-s) converges. The limiting independent Gaussians define H^{-s}-valued variables by the same summability and bounded V_l (gamma_l>=gamma_o). Finite projections plus the uniform tail estimate prove H^{-s} convergence by the bounded-Lipschitz approximation criterion; the same reasoning works for a finite product of times. This provides a full empirical field result, not just pointwise tests.

For the original discrete walk, the time J_n of the nth Poisson event satisfies E J_n=n/m and Var J_n=n/m^2. With n=floor(mt) in the stated time windows, P(|J_n-t|>m^{-1/4})=o(1). On the deterministic interval I=[max(0,t-m^{-1/4}),t+m^{-1/4}], (2), (4), (5) and the upper bound gamma_{m,l}<=6 give uniformly in all harmonics
\[
 E\sup_{u\in I}|X_Y(u)-X_Y(t)|^2\le C_d(m^{-1/2}+m^{-1/4}).
\]
Indeed use the integrated drift with Cauchy-Schwarz and Doob's L2 maximal inequality for the martingale on I; its expected bracket increment is at most 8|I|. Summing this bound with the Sobolev weights gives a vanishing H^{-s} oscillation in probability. Evaluating at J_n and taking a union bound for finite time lists proves the claimed discrete convergence, without estimating errors by counting jumps at the fluctuation scale.

Finally V_l=1+b_l/gamma_l. The explicit b_l sign gives all stated enhancement/suppression claims; gamma_l>0 and 1-a_l>0 on nonconstant harmonics. For degree four use b_4=3/(d^2-1) and gamma_4=2(d^2-4)/[d(d^2-1)]. No simulation, unbounded coefficient enumeration or unproved approximation is used.

## Scope and next obligations

The mathematical ACCEPT above is supplementary; the two persistent independent reviews and source priority gates for the original candidates are still required. The source's exact signed rule and planar equation are distinguished as in Agent15's manuscript. A scoped search on 2026-12-03 for "Kaczmarz Kac walk" with spherical harmonics, uniform equilibrium, mean field and stability found the original paper and unrelated classical Kac-rotation models, but no external proof of these specific companions; this is not exhaustive novelty clearance. The new results are fixed-rank density stability and a pre-absorption fluctuation field, with arbitrary finite harmonic resolution in a distribution topology. True higher-rank terminal occupancy, polynomial versus exponential worst-case absorption, the fluctuation law beyond the collision-controlled logarithmic window, and simultaneous growing rank remain open. The natural next experiment is the quartic mode variance (rank 3 predicts 19/10 times the iid variance, whereas covariance predicts 1/2); the proof above does not depend on that experiment.

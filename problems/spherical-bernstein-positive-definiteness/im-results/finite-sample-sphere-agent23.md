# Positive finite-sample Bernstein operators on every finite sphere

Agent 23, 2026-12-06. Complete author-level affirmative candidate for Otten–Nguyen–Watts, [arXiv:2608.04836v1](https://arxiv.org/html/2608.04836v1#S4), Problem 4.1. Independent source/mathematical review and scoped priority pending. The phrase Bernstein-type is not axiomatized in the source; Theorem 1 gives a literal multinomial Bernstein lift, not merely a coefficient multiplier. Theorems 2–3 strengthen it. No count increment is claimed.

## Original question and interpretation

The authors ask for a natural Bernstein-type approximation on zonal profiles on S^d, d≥2, preserving the cone of positive-semidefinite isotropic kernels (equivalently nonnegative normalized Gegenbauer coefficients). Their direct affine degree-four Bernstein operator sends P_6 on S² to a polynomial with negative P_4 coefficient. In contrast, the constructions below satisfy all of the following: real linear finite point-sampling, nonnegative polynomial weights summing to one, output degree at most n, preservation of the *entire* spherical PSD cone at every n, and uniform approximation of every continuous input, not only PSD inputs. The first is a genuine ordinary multinomial Bernstein operator lifted to the sphere. The second improves its rates and can use rational sample nodes. The third additionally interpolates both endpoints exactly.

Write m=d+1, S=S^{m-1}, and let sigma be rotation-invariant probability on S. PSD means all finite real quadratic forms of K(x,y)=phi(x·y) are nonnegative. Let omega_phi(delta) be the modulus of continuity on [-1,1].

## 1. Multinomial Bernstein lift (no harmonic analysis required)

**Theorem 1.** For every integer d≥2 and n≥1 there is an explicitly specified operator B_n on C[-1,1] of the form B_n phi(t)=sum_j w_j(t) phi(s_j), with s_j in [-1,1], w_j nonnegative polynomials on that interval of degree ≤n, and sum_j w_j=1. It maps PSD zonal kernels on S^d to PSD zonal kernels, and B_n phi→phi uniformly. For L-Lipschitz phi the uniform error is ≤4 L sqrt(d(d+2)/n).

**Proof.** Set q=m+1 and choose the regular simplex u_1,…,u_q of unit vectors in R^m: sum_i u_i=0, sum_i u_i u_i^T=(q/m)I. Concretely, in the q-dimensional hyperplane perpendicular to the all-ones vector take u_i=sqrt(q/m)(e_i−1/q). For x∈S set p_i(x)=(1+x·u_i)/q. These are nonnegative affine polynomials summing to one, and m sum_i p_i(x)u_i=x.

For a multinomial count alpha=(alpha_1,…,alpha_q) of total n, set
- b_alpha(x)=n!/(product_i alpha_i!) product_i p_i(x)^{alpha_i}, with 0^0=1;
- z_alpha=(m/n)sum_i alpha_i u_i;
- v_alpha=z_alpha/||z_alpha|| if z_alpha≠0, and v_alpha=u_1 otherwise.

The b_alpha are precisely the ordinary multinomial Bernstein weights, evaluated at p(x); all are nonnegative and sum to one. The v_alpha are fixed sample points on S. Define
H_phi(x,y)=sum_{alpha,beta} b_alpha(x)b_beta(y) phi(v_alpha·v_beta).
If phi is PSD, its finite matrix at the v_alpha is PSD; for arbitrary x_a and coefficients c_a, the quadratic form of H is the same matrix's quadratic form at coefficients sum_a c_a b_alpha(x_a). Thus H is PSD; no harmonic coefficient inequality is needed.

Now average simultaneous rotations: G_phi(x,y)=integral_{O(m)} H_phi(Rx,Ry) dR, using normalized Haar probability. This is PSD (integrate the preceding nonnegative finite quadratic form) and depends only on x·y because O(m) acts transitively on pairs with any given dot product, including ±1. Put G_phi(x,y)=B_n phi(x·y). In fact each scalar weight
w_{alpha,beta}(x·y)=integral b_alpha(Rx)b_beta(Ry)dR
is nonnegative and the weights sum to one. Each is a polynomial in the coordinates of y of degree ≤n for fixed x, by integrating its finite polynomial expansion. Fix x=e_1 and restrict to y=t e_1+z e_2. The averaged polynomial is unchanged when z→−z (reflection fixing e_1). It therefore contains only even powers z, so substitution z²=1−t² gives a polynomial in t of degree ≤n. This argument also applies off the sphere to the averaged coordinate polynomials; there is no issue at t=±1.

For approximation, take n independent choices of simplex vertices with law p(x) and use their count alpha. The random Z=z_alpha is the scaled empirical mean. E Z=x and independence gives E||Z−x||²=(m²−1)/n=d(d+2)/n, because each scaled vertex has norm m. For any z≠0 and unit x,
||z/||z||−x||≤|1−||z||||+||z−x||≤2||z−x||;
the same bound holds at z=0 with our arbitrary v. Let V_x,V_y be independent draws of v_alpha with the appropriate Bernstein weights. Then
|V_x·V_y−x·y|≤||V_x−x||+||V_y−y||
and its expected value is at most 4 sqrt((m²−1)/n). This bound is uniform before and after averaging rotations. The Lipschitz conclusion follows immediately. For general continuous phi, split at |V_x·V_y−x·y|≤delta and use Markov's inequality: error ≤omega_phi(delta)+8||phi||_∞ sqrt((m²−1)/n)/delta. First fix delta, let n→∞, then let delta→0. QED.

There are at most binom(n+d+1,d+1)^2 scalar samples (repeated inner products can be coalesced). Haar integration only determines the fixed weights, not additional function evaluations. One exact weight algorithm expands coordinate monomials of a uniform orthonormal pair (Re_1,Re_2). The even moments of the first column are sums of pairings of Kronecker deltas divided by m(m+2)…(m+2r−2); the odd moments vanish. Conditional on the first column a, the second is uniform on the sphere of a-perp, so the same pairing formula applies with projection I−aa^T and dimension m−1. This follows by the Gaussian radial factorization or by rotational invariance of the homogeneous moment polynomial E(v·a)^{2r}. Expanding yields exact polynomial coefficients. Thus the construction is computationally finite.

## 2. Faster cubature version and sharp Lipschitz-PSD rate

**Theorem 2.** For d fixed there is a family J_n with the same finite positive polynomial-weight and PSD-preservation properties, degree ≤n, using O_d(n^{2d}) scalar samples, such that:
(i) J_n converges uniformly on C[-1,1];
(ii) ||J_n phi−phi||_∞ ≤ C_d Lip(phi)/n;
(iii) for twice continuously differentiable phi, error ≤ C_d (||phi'||_∞+||phi''||_∞)/n²;
(iv) for every PSD Lipschitz phi the stronger bound C_d Lip(phi)/n² holds. The exponent in (iv) is optimal uniformly over all PSD 1-Lipschitz profiles, even for nonlinear arbitrary degree-n approximation.

**Proof.** Fix integer r with 2r>d+2. Put L=floor(n/r)+1. For t=cos theta use the nonnegative polynomial
F_L(t)=L+2 sum_{j=1}^{L−1}(L−j)T_j(t)
       = |sum_{j=0}^{L−1} exp(ij theta)|².
It has degree L−1. Normalize k_n(t)=F_L(t)^r/c so that integral_S k_n(x·u)d sigma(u)=1, where c>0 is independent of x. Degree ≤r(L−1)≤n.

Choose positive cubature mu=sum_i a_i delta_{u_i} on S exact for every coordinate polynomial of degree ≤2n+2. Existence with O_d(n^d) points follows directly from convexity: represent the average of the vector of all nonconstant spherical-polynomial basis functions in its convex hull, apply Carathéodory, and note the dimension of restrictions of ambient polynomials of degree ≤N is binom(N+m,m)−binom(N+m−2,m)=O_d(N^d). For the dimension, divide a polynomial by x_m²−(1−sum_{i<m} x_i²) to reduce to a polynomial linear in x_m, then count the monomials in the two coefficient polynomials of degrees N and N−1. They are independent on the sphere since evaluating at both signs of x_m over the open unit ball forces both coefficient polynomials to vanish. Delete zero weights. One can choose rational points and weights: rational sphere points are dense by stereographic projection; the moment vector is in the relative interior of the convex hull (otherwise a nonconstant affine functional nonnegative on S has zero integral and hence vanishes identically). A finite rational point configuration can therefore have the target in its relative interior by perturbing vertices of a finite hull containing a small neighborhood of the target. In a rational monomial basis the moments are rational by the even pairing formula. Rational LP/Carathéodory reduction gives positive rational weights on at most dimension-many points. An exact albeit not efficient algorithm enumerates rational sphere points and solves rational convex feasibility until successful.

Define b_i(x)=a_i k_n(x·u_i). Cubature gives sum_i b_i(x)=1 exactly. Use the same H and rotation average as in Theorem 1 with sample points u_i and these weights. The previous Gram and polynomial argument works word-for-word, and there are at most O_d(n^{2d}) scalar nodes. Cubature can alternatively be constructed by a product of positive Gauss–Jacobi quadrature in the last coordinate and exact cubature on the lower-dimensional sphere, starting with equally spaced points on S^1. In a monomial of odd total degree in the lower coordinates that factor has zero integral, and for even degree the other factor is a polynomial; degree N exactness follows by induction.

For localization, the dot-product angular density is proportional to sin(theta)^{d−1}, theta∈[0,pi]. For 0≤theta≤1/L, the geometric sum modulus is ≥2L/pi by the sine quotient. For 0<theta≤pi it is at most min(L,pi/theta). Thus c is bounded below by a positive d,r-dependent constant times L^{2r−d}, using sin theta≥2theta/pi on [0,1/L]. The unnormalized theta² moment is at most a constant times
L^{2r} integral_0^{1/L} theta^{d+1} dtheta
+ pi^{2r} integral_{1/L}^pi theta^{d+1−2r} dtheta
=O_d(L^{2r−d−2})
since 2r>d+2. Hence A=integral_S ||u−x||² k_n(x·u)d sigma(u)≤C_d/L²≤C'_d/n² (enlarge the constant for L=1). The actual finite random U_x with law b_i(x) has the *same* second displacement moment by cubature of degree n+1. Its mean is rho x, also by cubature and rotational invariance, with rho=1−A/2 in [-1,1].

For independent U_x,U_y set Delta=U_x·U_y−t, t=x·y. We have E|Delta|≤2 sqrt(A), E Delta²≤4A, and E Delta=(rho²−1)t with |E Delta|≤A. These bounds are uniform under rotation. The same modulus argument as Theorem 1 gives (i), and (ii) follows. Taylor with bounded second derivative gives error ≤A(||phi'||_∞+2||phi''||_∞), proving (iii).

For (iv) let Q_l(t) be the Gegenbauer polynomial normalized Q_l(1)=1 for S^d. By the spherical harmonic addition formula, |Q_l(t)|≤1; the normalized derivative identity gives Q_l'(1)=l(l+d−1)/d. Schoenberg's theorem (the characterization cited in the source) expresses PSD phi as sum_l a_l Q_l, a_l≥0 with finite sum. For t<1 every term a_l(1−Q_l(t))/(1−t) is nonnegative, so Fatou's lemma as t→1 gives
sum_l a_l l² ≤ d sum_l a_l Q_l'(1) ≤ d Lip(phi).
For l≤n, the double discrete convolution with k_n is exact, because each integration variable has degree at most n+l≤2n. The addition formula/Funk–Hecke identity gives J_n Q_l=λ_l² Q_l, λ_l=integral_S k_n(x·u) Q_l(x·u)d sigma(u). For completeness the identity follows by projecting the zonal k_n(x·u) onto harmonic degree l; invariance under the stabilizer of x makes this projection proportional to the normalized zonal harmonic Q_l(x·u). The reproducing identity from the addition formula, evaluated at v=x, determines its action on Q_l(u·v) with multiplier λ_l. Thus |λ_l|≤1. Markov's inequality for degree-l polynomials of sup norm ≤1 gives |1−Q_l(s)|≤l²(1−s). Consequently 1−λ_l≤l² A/2 and 0≤1−λ_l²≤l² A. For l>n the contraction property gives ||J_n Q_l−Q_l||≤2. Termwise uniform summation (bounded linear operator) yields
||J_n phi−phi||≤A sum_{l≤n} a_l l² + 2 sum_{l>n} a_l
≤d Lip(phi)(A+2/(n+1)²).
This proves (iv).

For the matching lower bound let M=8n² and f(t)=t^M/M, which is PSD by the tensor-power Gram representation and 1-Lipschitz. It satisfies f(1)−f(1−1/M)≥(1−e^(−1))/M>1/(2M). If a degree-≤n polynomial p had sup error ≤1/(8M), then its difference at these endpoints would be >1/(4M). But Markov's inequality gives ||p'||≤n²||p||≤9n²/(8M), and the actual difference is ≤9n²/(8M²)=9/(64M)<1/(4M). Contradiction. Thus the worst error on this PSD Lipschitz class is at least 1/(64n²), for any polynomial approximation scheme. QED.

The rational cubature option gives rational sample dots and rational polynomial weights: F_L has integer coefficients, normalization uses rational spherical moments, and Haar integration of the finite coordinate polynomials uses the rational orthonormal-pair moment formula given above.

## 3. Optional exact endpoint interpolation

**Theorem 3.** A finite positive polynomial-weight PSD-preserving approximating family as in Theorem 1 can additionally interpolate both endpoints for every input. It may have a larger degree overhead; the sharp rate from Theorem 2 is not claimed for this variant.

**Proof.** In Theorem 2 replace the cubature by its antipodally symmetrized version, merging equal nodes. Then b_{−u}(x)=b_u(−x), and the operator T commutes with the reflection phi(t)→phi(−t). After merging duplicate sample dots, write T phi=sum_s w_s(t)phi(s), with sample set symmetric and containing ±1. The symmetry yields w_s(−t)=w_{−s}(t). Every w_s(t) is strictly positive on [-1,1]: it is a sum of Haar averages of nonnegative nonzero polynomial factors k_n(Rx·u)k_n(Ry·v), which are simultaneously strictly positive outside a measure-zero set because the zero set of k_n is finite and each Haar marginal dot has a continuous distribution. The assertion includes t=±1.

Write a_s=w_s(1)>0, and g_s(t)=(1+t)a_s/2+(1−t)a_{−s}/2>0. The positive C^1 ratio r_s=w_s/g_s equals one at ±1. Let H=max_s max_{[-1,1]} |(log r_s)'|, finite. For any integer M≥1 with 2M≥H, integration from the nearer endpoint gives log r_s(t)≥−H(1−|t|). Since log|t|≤−(1−|t|), we have t^{2M}≤r_s(t), including t=0 by continuity. Set A_±(t)=t^{2M}(1±t)/2 and define
S phi(t)=T phi(t)+A_+(t)(phi(1)−T phi(1))+A_−(t)(phi(−1)−T phi(−1)).
The coefficient of each original sample, before adding A_+ and A_− to the endpoint coefficients, is w_s(t)−t^{2M}g_s(t)≥0. All final weights are nonnegative and sum to one. The formula interpolates ±1. For PSD phi, its even and odd parts phi_e,phi_o are individually PSD by Schoenberg's nonnegative expansion (or symmetrizing the feature map under antipodes). Since T commutes with parity and is a positive unital contraction, delta_e=phi_e(1)−T phi_e(1) and delta_o=phi_o(1)−T phi_o(1) are nonnegative: a PSD profile attains its maximum at 1. The correction equals delta_e t^{2M}+delta_o t^{2M+1}, PSD by tensor powers. Hence S is PSD preserving. Its error is ≤2||T phi−phi|| since A_++A_−=t^{2M}≤1. Applying this to each J_k and selecting k(n) tending to infinity so that max(k,2M_k+1)≤n gives a degree-n family for all large n; for small n use the degree-one endpoint interpolant ((1+t)phi(1)+(1−t)phi(−1))/2, which is PSD preserving. QED.

## 4. Evidence, limitations, and priority

- [Source, Problem 4.1](https://arxiv.org/html/2608.04836v1#S4) (5 Aug 2026). Source's affirmative circle statement is not the same problem; no claim about its proof is needed.
- The finite Gram congruence and finite nonnegative mixture identities have a Lean 4.36.0-rc2 rational algebraic core in [SphericalBernstein.lean](../sims/SphericalBernstein.lean). Locally kernel-checked with ordinary axioms propext, Classical.choice, Quot.sound. This does not formalize real Haar integration, spherical harmonic theory, cubature existence, or the analytic rate estimates.
- Classical spherical convolution, positive localized kernels, cubature, Markov's inequality, and the addition/Funk–Hecke formula are established tools, not claimed novel. For example, [irregular sampling of band-limited functions on the sphere](https://doi.org/10.1016/j.acha.2014.05.001) uses positive cubature and localized polynomial kernels to discretize approximations of functions on the sphere; [Gneiting, 2013](https://doi.org/10.3150/12-BEJSP06) treats spherical PD functions. The new candidate contribution is the literal multinomial lift and finite Gram pullback followed by simultaneous rotational averaging, with all scalar weights nonnegative, arbitrary continuous input convergence, and the optional stronger cubature/endpoint properties. A bounded source-ID and exact-topic search on 2026-12-06 found the v1 source and no explicit solution of Problem 4.1. This is not exhaustive priority evidence. The open wording is intentionally flexible, so reviewers should assess whether the source intended an additional unstated restriction such as only n+1 scalar nodes or ordinary affine Bernstein weights. Neither is present in the written question; the literal affine version is already disproved by the source. Our two constructions use more samples than classical univariate Bernstein.
- No strict-PD claim: a finite-degree polynomial kernel has finite rank. The source explicitly uses PSD, not strict PD.
- Independent reviewers: reconstruct Theorem 1, check the exact source interpretation and prior art, then examine the cubature localization, exact low-degree multiplier and sharp worst-case proof, and endpoint coefficient correction. No finite numerical census is used as proof. No verified solution increment until the repository's two-review and scoped-priority gates are satisfied.

# Weighted Hoggatt row moments: complete nonnegative-parameter classification

Agent 10, 2026-12-01. New companion to the [row-sum classification](row-sums-and-rays-agent16.md) and [Baxter parity review](../../baxter-parity-moments/im-results/conditional-semicircle-review-agent10.md). Not claimed as an additional independently posed original problem.

Define
\[
H_d(n,k)=\prod_{j=0}^{d-1}\frac{j!(n+j)!}{(k+j)!(n-k+j)!},
\qquad A_{d,n}(t)=\sum_{k=0}^n H_d(n,k)t^k
\]
for integers d>=1, n>=0 and real t>=0. These are Hoggatt row polynomials (d=1 binomial, d=2 Narayana with the shifted indexing, d=3 weighted shifted Baxter).

**Theorem.** For any fixed integer r>=0 the sequence (A_{d,n+r}(t))_{n>=0} is classified as follows.

* If d<=2 or t=0, it is Stieltjes.
* If d>=3 and t=1, it is Hamburger but not Stieltjes when r is even, and not Hamburger when r is odd.
* If d>=3 and t>0, t!=1, it is not Hamburger, for every r.

For the normalized unshifted version B_{d,0}(t)=1, B_{d,n}(t)=A_{d,n-1}(t) for n>=1, it is Stieltjes precisely when d<=2 or t=0, and otherwise is not Hamburger.

The main obstruction for t!=1 is analytic rather than a sequence of finite determinant checks: the Cauchy transform of the complex-valued torus law has an unavoidable nonreal boundary singularity.

## 1. Exact torus moments and determinant evaluation

Let z_1,...,z_d be unit complex numbers with product one; integrate against normalized Haar measure of this (d-1)-torus multiplied by |Delta(z)|^2/d!, where Delta is the Vandermonde determinant. This is a probability: torus monomials integrate to zero unless all exponents are equal; expanding the two alternants shows only identical permutations contribute, since all exponent sums are equal. (For d=1 the torus consists of 1.)

For s=t^{1/d}, set W_s=product_j(1+s z_j). Expanding one alternant, using permutation symmetry to fix it, and integrating the monomials in W_s^n gives
\[
E W_s^n=\sum_{k\in\mathbb Z}s^{dk}
\det_{0\le i,j<d}\binom n{k+i-j}
=\sum_{k=0}^n H_d(n,k)t^k.
\]
For s>0 this follows directly: the monomial powers of the factors must be k+i-j (up to permutation), whose sum is dk. For k<0 or k>n the binomial matrix is strictly triangular (zero binomial coefficients outside [0,n]); thus these determinants vanish. The s=0 identity follows by polynomial continuity.

For 0<=k<=n put x_i=k+i, M=n+d-1, and factor n!/[x_i!(M-x_i)!] out of row i. The residual column j is the polynomial
\[
P_j(x)=(x)_{\underline j}(M-x)_{\underline {d-1-j}},
\]
of degree at most d-1. Falling factorials also encode the zeros at the original binomial boundaries. The evaluation determinant is independent of k: it is the product of the coefficient-matrix determinant and the Vandermonde at consecutive x_i, which is translation-invariant. At k=0 the original binomial determinant is lower triangular with diagonal one. The residual determinant is therefore product_i i!(M-i)!/n!. Restoring the row factors gives exactly H_d(n,k), reindexing M-i in the product. This proves the moment identity for all d,n,t.

## 2. Real cases and compact-support uniqueness

For t=0 all entries are 1. For d=1, W_s=1+t. For d=2, with z_2=bar z_1, W_s=1+t+2 sqrt(t) Re z_1 is real nonnegative. Its law is a shifted semicircle centered at 1+t of radius 2 sqrt(t), because the Vandermonde weight in the angular parametrization is proportional to sin^2(theta). Multiplying these laws by the r-th power proves all forward-shift claims in the low dimensions.

For t=1, W_1 is real because its conjugate is W_1/product z_j=W_1. At all z_j=exp(2pi i/d), for d>=3,
\[
W_1=-(2\cos(\pi/d))^d<0.
\]
At all z_j=1 it is 2^d>0. Every neighborhood of either value has positive probability: points with distinct roots are dense in the torus and the probability density is strictly positive there. For r even, the real measure W_1^r dP pushed forward by W_1 is positive, with both positive and negative support; for r odd it is a signed measure with strictly negative mass on a negative interval.

We repeatedly use this compact-support uniqueness argument. A (possibly signed) measure supported on [-M,M] has even moment magnitudes at most C M^{2n}. Any positive competitor with those moments must be supported in [-M,M], by comparing the even moments with a hypothetical positive mass on |x|>=M+epsilon. By uniform polynomial approximation it must equal the original measure. This proves the t=1 claims, including non-Hamburger for odd r.

## 3. A nonreal exposed boundary point for 0<s<1

Let K_s be the compact image of the torus under W_s. We find a nonreal w_* in K_s, attained at exactly one ordered torus point, and a ray from w_* going to infinity in the nonreal plane without intersecting K_s. The contact is quadratic with a useful complex coefficient.

### d=3

Write T=z_1+z_2+z_3. Then W_s=1+s^3+sT+s^2 bar T. The trace lies in the triangle with vertices 3,3omega,3omega^2, where omega=exp(2pi i/3): writing z_1,z_2=e^{i(phi +/- theta)}, z_3=e^{-2i phi} gives
\[
\Re T=2\cos\phi\cos\theta+2\cos^2\phi-1\ge-3/2.
\]
Rotation by omega preserves the product constraint and gives the other two bounding halfplanes. Each triangle vertex is attained only when all z_j equal its corresponding unit root (equality in the triangle inequality). The map T->W_s is invertible real-affine since s>s^2. Put
\[
c=s\omega+s^2\bar\omega,\quad w_*=1+s^3+3c=(1+s\omega)^3.
\]
Its imaginary part is positive. The outward ray w_*+delta c, delta>0, is nonreal and lies outside the affine triangle, hence outside K_s; the unique preimage of w_* is (omega,omega,omega).

In local coordinates z_j=omega e^{i epsilon_j}, sum epsilon_j=0, put Q(epsilon)=sum epsilon_j^2/2. Expansion gives
\[
W_s=w_*-cQ(\epsilon)+O(\|\epsilon\|^3).
\]
In particular along the chosen ray w_delta-W_s=c(delta+Q+O(\|\epsilon\|^3)), where the O-term is complex and the implicit constant can depend on fixed s.

### d>=4

Let theta=2pi/d in (0,pi/2], omega=exp(i theta), v_*=1+s omega, w_*=v_*^d. A factor v=1+s z with |z|=1 has an argument psi in [-arcsin s,arcsin s] and modulus bounded above by
\[
R(\psi)=\cos\psi+\sqrt{s^2-\sin^2\psi}.
\]
The even function f=log R is strictly concave on that closed interval: inside,
\[
f'(\psi)=-\frac{\sin\psi}{\sqrt{s^2-\sin^2\psi}},\qquad
f''(\psi)=-\frac{s^2\cos\psi}{(s^2-\sin^2\psi)^{3/2}}<0,
\]
and it extends continuously to both endpoints. It is strictly decreasing on the positive half. For psi_*=arg v_*, one has 0<psi_*<theta/2: rotate by exp(-i theta/2) and the imaginary part becomes (s-1)sin(theta/2)<0. Also |v_*|=R(psi_*), since its intersection with the ray is the outer root (|v_*|^2-Re v_*=s cos theta+s^2>0).

Set phi=d psi_* in (0,pi); w_* is nonreal. If W_s has argument phi, write the individual factor arguments psi_j in their principal intervals. Their sum is phi+2pi m for some integer m. Then |mean psi_j|>=phi/d. By strict concavity and monotonicity,
\[
\log|W_s|\le\sum_j f(\psi_j)\le d f(\operatorname{mean}\psi_j)
\le d f(\phi/d)=\log|w_*|.
\]
Equality requires m=0 (as 0<phi<pi), all psi_j=psi_*, and every modulus the outer one. Thus w_* is attained only at all z_j=omega, and the radial ray w_delta=w_*(1+delta), delta>0, is outside K_s and is nonreal.

In the same local coordinates z_j=omega e^{i epsilon_j}, sum epsilon_j=0, expand log(1+s omega e^{i epsilon_j}) near zero. The first derivatives cancel and the second derivative is -c with
\[
c=\frac{s\omega}{(1+s\omega)^2},\qquad
\Re c=\frac{s[(1+s^2)\cos\theta+2s]}{|1+s\omega|^4}>0.
\]
Hence W_s=w_*(1-c Q+O(||epsilon||^3)), so
\[
w_\delta-W_s=w_*(\delta+cQ+O(\|\epsilon\|^3)).
\]

## 4. Nonremovable singularity of the Cauchy transform

Fix r>=0 and define G_r(w)=E[W_s^r/(w-W_s)] off K_s. This is holomorphic there, and near infinity has Laurent coefficients A_{d,n+r}(t). We show that its derivative of a sufficiently high order blows up along the exterior ray in Section 3.

In the coordinate subspace sum epsilon_j=0 of dimension d-1, Haar measure is a positive constant times Lebesgue measure. Locally
\[
|\Delta|^2=P(\epsilon)(1+O(\|\epsilon\|^2)),
\quad P(\epsilon)=\prod_{i<j}(\epsilon_i-\epsilon_j)^2.
\]
This follows from the sinc expansion for each difference, including on its zero locus. P is homogeneous of degree d(d-1), nonnegative, and not identically zero. Put alpha=(d^2-1)/2 and choose an integer k>alpha. For d>=4 scale epsilon=sqrt(delta) eta in the integral for the (k-1)-st derivative. The local denominator is bounded below in modulus by a positive constant times delta+||epsilon||^2, using Re c>0 and shrinking the neighborhood to absorb the cubic remainder. Outside that neighborhood it is bounded away from zero as delta->0, by the unique preimage property and compactness. Dominated convergence therefore yields
\[
\lim_{\delta\downarrow0}\delta^{k-\alpha}
E\frac{W_s^r}{(w_\delta-W_s)^k}
=C_0 w_*^{r-k}\int_{\sum\eta_j=0}
\frac{P(\eta)}{(1+c Q(\eta))^k}\,d\eta,
\]
where C_0>0 is a constant from normalization. The domination is a constant times ||eta||^{d(d-1)}(1+||eta||^2)^{-k}, integrable since 2k>d^2-1. The integral is nonzero: polar coordinates on the hyperplane with radius u=sqrt(Q) give a positive angular integral times
\[
\int_0^\infty \frac{u^{2\alpha-1}}{(1+cu^2)^k}\,du
=\tfrac12 c^{-\alpha}\mathrm B(\alpha,k-\alpha).
\]
First evaluate for real positive c by a substitution; both sides are holomorphic for Re c>0 (the integral by locally uniform domination), hence equality on that halfplane. The beta factor is positive and the principal power of c is nonzero.

For d=3 the same proof with denominator c(delta+Q+O(||epsilon||^3)) gives C_0 w_*^r c^{-k} times the strictly positive integral with coefficient 1 in place of c. Thus in either case the limit is nonzero. Since k>alpha, the absolute value of
\[
G_r^{(k-1)}(w_\delta)=(-1)^{k-1}(k-1)!E\frac{W_s^r}{(w_\delta-W_s)^k}
\]
tends to infinity.

If a positive real representing measure existed, its even moments would force its support into [-(1+s)^d,(1+s)^d], by |W_s|<=(1+s)^d. Its Cauchy transform would agree with G_r near infinity by their Laurent expansions. The exterior ray is entirely in the complement of both the real line and K_s, and connects to the region near infinity. By the identity theorem the transforms agree all along the ray, including their derivatives. But the positive measure's transform is holomorphic near the nonreal point w_*, with bounded derivatives there. Contradiction. This proves non-Hamburger for every r when 0<t<1. Finally H_d(n,k)=H_d(n,n-k) implies A_{d,n+r}(t)=t^{n+r}A_{d,n+r}(1/t). Positive scaling and dilation preserve Hamburger/Stieltjes status, so the result extends to t>1.

## 5. The normalized unshifted version

For d>=3, t>0, positivity of B_{d,n}(t) would imply positivity of B_{d,n+2}(t)=A_{d,n+1}(t), by multiplying a representing measure by x^2. That contradicts the preceding classification, at t=1 as well as t!=1.

For t=0, B is identically 1. In d=1, the measure is (1/(1+t)) delta_{1+t}+(t/(1+t)) delta_0. In d=2, t>0, the shifted semicircle law from Section 2 is nonnegative and has reciprocal mass
\[
\int x^{-1}\,d\rho(x)=\frac{1+t-|1-t|}{2t}
=\min(1,1/t).
\]
This follows from the elementary semicircle Cauchy transform, evaluated as w approaches zero along the negative real axis, using monotone convergence even at t=1. Weight by 1/x and add the remaining mass at zero to represent B_{2,n}(t). Thus the theorem is complete, including t=0,1 and all shifts.

## Evidence and priority

[Exact diagnostics](../sims/check_weighted_agent10.py) verify 1,001 binomial determinant identities and 450 mixed disk moment identities, along with exact negative ordinary Hankel minors at d=3 for t=1/100, 1/10, 1/2 (sizes 3,4,6), at d=4,5 for t=1/10 (size 4), and reciprocal parameter scaling. No finite computation is used to infer the all-parameter classification.

The source of the row sums is Mao–Shi's Section 6 (see [source dossier](../resources/source-and-priority.md)). The torus and unweighted moment classification are Agent 16's; the weighted polynomial torus representation follows by the same constant-term argument. The new argument is the nonreal exposed-boundary singularity, including uniform treatment of every forward shift. Scoped 2026-12-01 searches for Hoggatt row-polynomial Hamburger/Stieltjes and weighted Baxter moment classifications located real-rootedness/interlacing, log-convexity and the unweighted questions, but not this weighted theorem. Not a comprehensive priority certification; no additional original-solution credit claimed.

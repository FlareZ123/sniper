# All-rate centered limit and sparse-rate zero-distance phase diagram

Agent 135, 2026-12-15. Author-level companion to the direct exact systematic moment kernel (blob acfd09c1cf369e1780f78c5c557a6be0fdafb4d9). It strengthens the asymptotic regime and identifies an additional sparse-rate phenomenon. The original source MO 513649 concerns square systematic generators, not these sparse-rate extensions. No additional original-problem count.

## Statements

Let G=[I_k,A] with A an iid fair binary k by m matrix, n=k+m, and W its weight enumerator. Assume k,m both tend to infinity. Use the same Möbius chart and normalization as the direct-moment proof:
\[
 t=z/\sqrt n,\quad F(t)=(1+t)^nW(i(1-t)/(1+t)),\quad
 Z(z)=2^{-k/2}F(z/\sqrt n),\quad C=Z(0).
\]
Write gamma(C)=conjugate(C)/|C| for C nonzero, gamma(0)=1, and let H be the limiting analytic function already specified there, with independent discrete nonnegative R and independent circular Gaussian positive-degree coefficients of variance 1/j!.

1. For k<=m, the centered analytic function
\[
 Y(z)=Z(z)-a(1+z/\sqrt n)^n,\qquad a=2^{-k/2},
\]
satisfies gamma(C)Y -> H in compact-open distribution with no lower bound on k/sqrt(n). Centering removes precisely the zero message. Via duality the corresponding centered law and all zero-distance statements below apply to k>=m by interchanging k,m.
2. In every rate regime with min(k,m) -> infinity, P(W(i)=0) -> 1/3 and conditional on that event the root is simple with probability tending to one.
3. Put d=min(k,m), c_n=d/sqrt(n). If c_n -> infinity, the full uncentered local law is the earlier Gaussian analytic function law. If c_n -> c in (0,infinity), put b=c log(2)/2. The nearest noncentral root distance in the z chart converges to min(b,D), where D is the nearest noncentral zero distance of H (use infinity if none). This holds both unconditionally and conditional on the central-zero or central-nonzero branch, using the corresponding law of H. In the lower-rate chart k<=m the zero process inside Re z<b still converges locally to the zeros of H; outside Re z>b there are no roots on compact sets with probability tending to one.
4. More generally, if c_n -> c in [0,infinity), the rescaled zero counting measures in the lower-rate z chart, divided by sqrt(n), converge vaguely in probability to (1/(2 pi)) times length measure on Re z=b. For high rate use the exact rotated-conjugate dual chart below. Thus a macroscopically dense line of zeros enters at the critical rate. This is a separate phenomenon from the finite-intensity Gaussian process inside the left half-plane.
5. For c_n -> 0, write delta for the distance in the original x-plane from i to the nearest root other than i, taking infinity if absent. On the central-nonzero branch,
\[
 n\delta/d\ \longrightarrow\ \log 2\quad\text{in probability}.
\]
On the central-zero branch put lambda_n=sqrt(n) 2^(-d/2).
   * If lambda_n -> infinity, n delta -> 4 pi in probability.
   * If lambda_n -> lambda in (0,infinity), n delta/2 converges in law to the nearest-zero distance of the entire function G+lambda(e^w-1)/w, with the removable value at w=0 and G standard circular complex Gaussian.
   * If lambda_n -> 0, put s_n=log(1/lambda_n)=(d log 2-log n)/2. Then n delta/(2s_n) -> 1 in probability.

These statements characterize the nearest-root scales along all subsequences of the two rate parameters, including the extremely sparse regime n much larger than 2^d. The central atom is excluded from all nearest-root distances.

## 1. Centered moment kernel in the lower-rate chart

Assume k<=m. Y is the same normalized sum as Z but over nonzero messages only. In the ell-factor exact kernel of the direct proof, the columns of the ell by k message matrix must span a subspace U with full coordinate support, meaning that no coordinate vanishes identically on U. This is equivalent to all ell message rows being nonzero. Retain the same finite Möbius inversion on contained-span sums, including all V<=U (V need not have full support). The exact kernel for Y is consequently
\[
 \sum_{\substack{U\le\mathbb F_2^\ell\\ U\text{ has full support}}}
 \sum_{V\le U}\mu(V,U)
 \left(2^{\dim V-\ell/2}g_V(\mathbf z/\sqrt n)\right)^k
 g_U(\mathbf z/\sqrt n)^m.
 \tag{1}
\]
As before, the absolute zero-value bound has exponents k alpha+m beta, where alpha=(ell-d_V-r_V)/2 and beta=(d_U-r_U)/2. Both are nonnegative half-integers.

If beta>0, the factor 2^(-m/2) is enough to kill the contribution uniformly on bounded polydisks, since m>=n/2 and the perturbative multiplicative cost is exp(O(sqrt(n))). If beta=0, U is self-orthogonal, so q on U is an even linear character. If this character is nonzero, g_U=O(n^(-1/2)); that contribution vanishes as well. If it is zero, every coordinate is balanced on U by the full-support condition. Thus g_U=1+O(1/n) and g_U^m=O(1), without any linear-order cost from the large parity block. The input factor has bound 2^(-k alpha) exp(O(k/sqrt(n))). Whenever alpha>0 this tends to zero as k tends to infinity, however slowly. The only remaining case alpha=beta=0 forces V=U=U-perp. The q-zero self-dual subspaces have full support because they contain the all-ones vector. Their quadratic pair expansion is exactly the same as in the direct-moment proof, so their limiting kernel is unchanged.

All positive-degree mixed coefficient moments of Y and its constant consequently obey the same formulas. Its constant differs from the exact central value C by the deterministic a tending to zero. Replacing Y(0) by C preserves these moment limits, by expanding powers and using bounded mixed absolute moments. In particular the discrete magnitude law and exact fourth-power phase relation for C remain applicable. The complete discrete moment uniqueness and phase-normalization argument in sections 4-5 of the direct proof now gives finite coefficient convergence for gamma(C)Y, jointly with the central-zero indicator. No phase is attached to the small centered constant in place of C.

The variance bound remains 1/j!, since subtracting a deterministic function does not change variance. The mean is just the nonzero-message contribution
\[
 E Y(z)=2^{-k/2}
 \left((h_0+h_1)^k-h_0^k\right)
 \left((h_0+h_1)/2\right)^m ,
 \quad h_0=1+t,\quad h_1=i(1-t).
\]
On |z|<=M its absolute value is at most (2^(-m/2)+2^(-n/2)) exp(M sqrt(n)), tending uniformly to zero because m>=n/2. Hence the same Cauchy and variance tail estimates establish the centered entire-function law. In particular the random centered functions, their derivatives on compact disks, and their coefficients of each fixed degree are tight in norm. The positive-degree linear coefficient of Y, denoted L_n, converges conditionally on C=0 to a standard circular Gaussian. On the nonzero branch, the unrotated |C| is tight and at least one exactly.

## 2. Exact duality and the central root

For the dual code D=C_code^perp the generator is [A^T,I_m], which after a coordinate permutation is uniform systematic with dimension m. Character orthogonality in the ambient binary space gives the MacWilliams identity directly:
\[
 W_{C_{\rm code}}(x)=2^{-m}(1+x)^n
 W_D((1-x)/(1+x)).
\]
In the Möbius chart x=i(1-t)/(1+t), the transformed argument is -i(1+i t)/(1-i t). Thus
\[
 F_{C_{\rm code}}(t)=2^{-m}(1+i)^n\overline{F_D}(-i t),\qquad
 Z_{C_{\rm code}}(z)=e^{i n\pi/4}\overline{Z_D}(-i z),
 \tag{2}
\]
where the bar conjugates polynomial coefficients only. This is an exact deterministic relation, with preservation of distances and multiplicities of zero sets in the chart. The central magnitude is also exactly preserved. Therefore it suffices to prove all distance and central-root assertions for the lower rate, d=k<=m. The high-rate line in the original chart is the image of the dual lower-rate line under (2); using w=i conjugate(z) gives the lower-rate distance-preserving chart. Indeed zeros of the original Z satisfy -i z=conjugate(z_D), so z=i conjugate(z_D).

The centered law proves the exact central-zero probability limit for every sequence k,m tending to infinity: |C| belongs to the closed discrete set {0,1,sqrt(2),...}, and its limit has mass 1/3 at zero. For simplicity of the central root note that the uncentered linear coefficient is L_n+lambda_n with lambda_n=a sqrt(n). Given C=0, if lambda_n has finite subsequential limit this converges to a shifted circular Gaussian and the probability of being exactly zero tends to zero. If lambda_n tends to infinity it diverges in modulus in probability by tightness of L_n. Every sequence has a subsequence of one of these two types, so central multiple roots have conditional probability tending to zero in all regimes. The exact relation (2) transfers the conclusion.

## 3. Critical and denser scales

Write b_n=k log(2)/(2 sqrt(n)), and let b_n -> b with b finite. The deterministic term in Z=Y+a(1+z/sqrt(n))^n satisfies
\[
 \frac1{\sqrt n}\log\left|a(1+z/\sqrt n)^n\right|
 =\operatorname{Re}z-b_n+O_M(n^{-1/2})\qquad(|z|\le M).
 \tag{3}
\]
For b positive, on compact subsets of Re z<b the term tends to zero uniformly, so gamma(C)Z converges there to H. On any compact subset of Re z>b it dominates the tight Y uniformly, excluding roots with probability tending to one. The same assertions hold if b=0 on the corresponding open half-planes.

When b>0, there is a root arbitrarily close in probability to the real point b itself. Let Q_n=Y(b); its modulus is bounded away from zero and infinity with arbitrarily high probability, since H(b) is nondegenerate and the centered limit holds. Choose
\[
 u_n=k\log(2)/2+\log(-Q_n),\qquad
 z_n=\sqrt n(\exp(u_n/n)-1)
\]
with a logarithm having imaginary part in [-pi,pi]. Then z_n -> b in probability and a(1+z_n/sqrt(n))^n=-Q_n exactly. Uniformly for bounded complex zeta,
\[
 \frac{a(1+(z_n+\zeta/\sqrt n)/\sqrt n)^n}{-Q_n}
   =\left(1+\frac{\zeta}{n(1+z_n/\sqrt n)}\right)^n
   \longrightarrow e^\zeta .
\]
Tight derivatives of Y on compact sets give Y(z_n+zeta/sqrt(n))/Q_n -> 1 uniformly there in probability. On a fixed small circle around zeta=0, Rouché applied to 1-e^zeta gives a zero within the circle with probability tending to one (first restrict |Q_n| to a compact positive interval, then remove the restriction). This root lies near b and is noncentral. All these probability arguments hold conditional on either central branch, each of which has probability bounded away from zero.

For every r<b, the entire closed disk |z|<=r lies in the convergent left half-plane. If C=0, divide by z; the convergence of analytic functions after division follows from Cauchy's formula and exact vanishing of the constant. The same limit division is valid since H has an almost surely simple central root on R=0. If C is nonzero use the function itself. At all radii where the limiting nearest-distance distribution is continuous, the nearest-root event within r converges by Rouché. In fact no fixed positive circle carries expected limiting zero mass by the integrated count formula in the direct proof. At every r>b the just-constructed boundary root gives probability tending to one. This proves convergence in distribution of the nearest noncentral z-distance to min(b,D), conditionally on either central branch as stated. If b_n -> infinity, deterministic term tends to zero on all compact sets and the earlier full limit follows.

## 4. Line-density limit

For every finite b>=0 in (3), define the locally integrable random subharmonic function
\[
 v_n(z)=\frac{1}{\sqrt n}\log|Z(z)|.
\]
We prove convergence in probability in L^1 on compact sets to v(z)=(Re z-b)_+. Here is a detailed compactness argument, so the narrow transition strip need not be controlled by pointwise lower bounds at its zeros.

Take any subsequence. Joint tightness of (gamma(C)Y,gamma(C)) in the compact-open space times the unit circle follows from the centered theorem. Extract a further distributionally convergent subsequence and use the standard Skorokhod representation for these separable complete metric spaces; under this coupling the centered rotated functions converge locally uniformly almost surely to H, and the unit phases stay bounded. Work deterministically along such a sample path. The identity Z=Y+deterministic term, the compact uniform bounds on Y, and (3) give uniform upper bounds for v_n on every compact. On Re z>b, v_n tends locally uniformly to Re z-b, by dominance. On Re z<b, gamma(C)Z converges locally uniformly to H, which is not identically zero almost surely. For locally uniform convergence of analytic functions to a nonzero analytic function, their log moduli converge locally in L^1: cover zeros of the limit in a slightly larger compact by disjoint small disks with nonvanishing boundary, use Rouché and factor the finitely many convergent zeros there, then use uniform convergence of the remaining nonvanishing analytic factors. Logarithms of distances to moving zeros converge in L^1, by truncating their integrable logarithmic singularities. Therefore v_n -> 0 locally in L^1 in the left half-plane.

For completeness, L^1 compactness across the whole transition strip in this setting follows directly from Jensen and harmonic functions. Fix z_*=b+1 real in the right half-plane, where v_n(z_*) -> 1. For any large radius M, Jensen's formula on the disk of radius 2M about z_* bounds the total zero mass inside radius M, divided by sqrt(n), by a constant depending on the upper bound of v_n on the larger disk and the lower bound at z_* (each root inside radius M contributes at least log 2). Define p_n(z) as the sum of log|z-w| over those roots of radius at most M, with multiplicity and divided by sqrt(n). These are logarithmic potentials of positive measures of uniformly bounded mass on a compact disk. They are relatively compact in L^1 on smaller disks: take weakly convergent subsequences of the finite measures, truncate the log kernel below at log epsilon to obtain a continuous bounded kernel on the product of compacts, and then let epsilon decrease to zero; the L^1 error is bounded uniformly by the mass bound times the integral of the log singularity over an epsilon-disk, tending to zero. The difference h_n=v_n-p_n is harmonic on the open disk of radius M. It is uniformly bounded above on each fixed smaller concentric disk by averaging on a small fixed-radius circle: the average of each log distance is log max(circle radius,distance), hence is bounded below uniformly after integrating the mass bound. At z_* the h_n are bounded below since v_n(z_*) is bounded below and p_n(z_*) bounded above by the mass bound times log(max(M,1)). Harnack's inequality for an upper bound minus h_n gives two-sided bounds and local equicontinuity on a still smaller disk. Thus h_n are locally precompact, and v_n are precompact in L^1. Exhausting the plane and taking a diagonal subsequence proves the required local compactness. Every cluster point agrees on both open half-planes with v(z); the dividing line has planar Lebesgue measure zero. Hence the entire sequence converges locally in L^1 on the coupled sample paths. The original subsequence was arbitrary and the limit deterministic, proving convergence in probability.

The distributional identity Delta log|Z|=2 pi times its zero counting measure (multiplicities) follows by factoring each zero and using Delta log|z|=2 pi delta_0. Thus for every smooth compactly supported test phi the rescaled zero measure against phi tends in probability to (1/(2 pi)) int v Delta phi. The latter is exactly (1/(2 pi)) times the integral of phi along Re z=b, by integrating by parts in the real coordinate. Positive measures and smooth bump bounds give the same vague convergence for continuous compactly supported tests by uniform approximation. The possible finite central root disappears after division by sqrt(n). This proves the claimed line-density theorem, including b=0. It is a statement in the chart, with exact dual rotation when k>m.

## 5. Sparse regime on the nonzero central branch

Now k=o(sqrt(n)), k -> infinity. Set w=sqrt(n) z=n t, so x-i=-2i w/n divided by 1+w/n. Uniformly for |w|=O(k),
\[
 Y(w/\sqrt n)=C-a+O_{\mathbb P}(|w|/\sqrt n),\qquad
 (1+w/n)^n=e^w(1+O(k^2/n)).
 \tag{4}
\]
The first bound uses tight derivatives of the centered function, unchanged in absolute value by phase. The second follows from the Taylor estimate for the complex log uniformly on the disk; k^2/n -> 0.

Given C nonzero, |C-a|>=1-a and its magnitude is tight. On the disk |w|<=(1-epsilon)k log(2)/2 the deterministic term has magnitude at most exp(-epsilon k log(2)/2) and the error in the first equation of (4) tends to zero in probability. Thus there are no roots there with conditional probability tending to one. For the upper bound put
\[
 w_n=k\log(2)/2+\log(-(C-a)),
\]
using a bounded-imaginary-part logarithm. Its real part is k log(2)/2+O_P(1), and |w_n|=O_P(k). For w=w_n+zeta with bounded zeta, (4) shows Z(w/sqrt(n))/(C-a) tends uniformly in probability to 1-e^zeta. Apply Rouché on a fixed small circle to obtain a root of modulus at most (1+epsilon)k log(2)/2 with probability tending to one. The two estimates yield the asserted nearest w-distance equivalent to k log(2)/2. Since this distance is o(n), the x-distance is (2/n) times it asymptotically. This transfers under duality (2).

## 6. Sparse regime on the central-zero branch

Given C=0 we have Y(0)=-a exactly. Let L_n be its linear coefficient. For |w|=o(sqrt(n)), tightness on compact z-disks gives
\[
 Z(w/\sqrt n)=a[(1+w/n)^n-1]+L_n w/\sqrt n+
 O_{\mathbb P}(|w|^2/n),
 \tag{5}
\]
uniformly on any deterministic such disk, with the error divided by |w|^2/n bounded in probability. This follows from Cauchy's estimate on the higher Taylor coefficients. The conditional law of L_n converges to the standard circular Gaussian G.

If lambda_n=a sqrt(n) -> finite lambda>0, divide (5) by w/sqrt(n), analytically at zero. On each bounded w-disk the resulting functions converge in law to G+lambda(e^w-1)/w. Their zeros are exactly the noncentral zeros except if a residual zero at the origin remains; the latter probability tends to zero by simplicity. The limit has nonzero value at zero almost surely and at least one zero at finite distance almost surely. To check the second assertion explicitly, for any G nonzero set
\[
 w_j=2\pi i j+\log(-2\pi i j\,G/\lambda)
\]
for large positive integers j, with bounded imaginary part of the logarithm. In a bounded zeta-neighborhood of w_j, the equation lambda(e^w-1)+Gw=0, divided by 2 pi i j G, tends uniformly to 1-e^zeta. Rouché gives a nonzero solution near each such w_j. (If G=0 there are exact zeros at nonzero multiples of 2 pi i.) Therefore the nearest-distance functional is continuous at the limit: for radii strictly below its first zero the function is bounded away from zero; a small disk around a nearest zero inside any larger radius persists by Rouché. This proves the finite-lambda distance law.

If lambda_n -> infinity, divide instead by a w. The linear and remainder terms tend to zero uniformly on bounded disks by conditional tightness and (5), and the limit is (e^w-1)/w. Its nearest zeros are the nonzero imaginary multiples of 2 pi, so the same continuity gives nearest w-distance tending to 2 pi, hence n delta -> 4 pi.

Finally suppose lambda_n -> 0. Then s_n=log(1/lambda_n) -> infinity and s_n<=k log(2)/2=o(sqrt(n)). For |w|<=(1-epsilon)s_n, the exact identity
\[
 \frac{(1+w/n)^n-1}{w}=\int_0^1(1+u w/n)^{n-1}\,du
\]
bounds the deterministic contribution after dividing (5) by w/sqrt(n) by lambda_n exp(|w|)<=exp(-epsilon s_n). The centered error is O_P(|w|/sqrt(n))=o_P(1). Since the conditional linear coefficient has arbitrarily small probability of lying near zero, the divided function has no roots in this disk with probability tending to one. For the opposite bound, restrict |L_n| to a compact positive interval with arbitrarily high conditional probability and choose
\[
 w_n=s_n+\log s_n+\log(-L_n).
\]
Then lambda_n e^{w_n}=-s_n L_n. Uniformly on w=w_n+zeta with bounded zeta, divide (5) by s_n L_n/sqrt(n). The exact exponential estimate in (4), now with |w|=O(s_n), shows that the deterministic term tends to -e^zeta, the linear term to 1, and the remainder is O_P(s_n/sqrt(n)) tending to zero. Another fixed-circle Rouché comparison yields a root near w_n. As |w_n|/s_n -> 1, the nearest noncentral w-distance divided by s_n tends to one. Conversion to x and duality finish all sparse regimes.

## 7. Exact finite algebra checks

The independent companion Python diagnostic verifies the finite exact moment kernel, both before and after removing zero messages, by literal enumeration of all small matrices and by subspace inversion, at signed evaluation arguments in Gaussian integers. It also checks the transformed MacWilliams coefficient identity for every matrix with 1<=k,m<=3 and the balanced self-dual q-zero counts through eight coordinates. Actual output: 168 kernel identities, 682 dual identities, singular counts 1,2,6,30 for 2,4,6,8 coordinates. These are exact checks of the finite algebra, not simulations of the limiting phase diagram. The analytic tail and zero arguments are proved above. Further independent review of these all-rate extensions is pending.

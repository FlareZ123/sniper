# Quantitative growth, zeros and differentiated raw-integral criteria (A88)

Author-level companion to the A82/A24 resolution of Brändén–Chassé Conjecture 6.1. Not another original-problem count. Independent review requested. All analytic arguments below are written mathematics, not Lean certificates.

## Statement

Assume G is real entire, P=G' is nonzero LP with positive Gaussian coefficient β or infinitely many zeros, and D(t)=log|P(it)|−Re G(it)→+∞ as t→+∞. Write M(t)=|P(it)| and let T(s) be its eventual increasing inverse. Let F be the nonzero entire LP continuation of the ordinary real Fourier transform, in the normalization F(x)=integral exp(G(it)+ixt) dt. Then:

1. On the real line, F(x)=O_ε((1+|x|)^(1+ε)) for each ε>0. If the original kernel k(t)=exp G(it) is bounded, F(x)=O_ε((1+|x|)^ε).
2. For all sufficiently large R, with M_F(R)=max_(|z|≤R)|F(z)|,
   
   (T(R^(1/16))−2)/2 ≤ log M_F(R)/R ≤ 4 T(R²).

   In particular F has exactly order one and infinite exponential type. If log M(t) is comparable to t^ρ for some fixed ρ>0, then log M_F(R) is comparable to R(log R)^(1/ρ). In particular β>0 gives ρ=2. If β=0 then log M_F(R)/(R sqrt(log R))→∞.
3. For the zero count N(r) (multiplicities, nonzero zeros of F with absolute value ≤r), under the regular growth hypothesis log M(t) comparable to t^ρ, N(r) is comparable to r(log r)^(1/ρ) for all sufficiently large r. In particular β>0 gives Θ(r sqrt(log r)). If β=0, limsup N(r)/(r sqrt(log r))=∞. In every case the exponent of convergence is one and the sum of reciprocal absolute zeros diverges.
4. For each fixed nonnegative integer n, the positive ordinary raw integral weighted by t^n exists at z iff D(t)+t Im z−n log t→∞. For the negative end change the sign of Im z. Bilateral ordinary convergence, and symmetric convergence at nonreal z, are equivalent to D(t)−t|Im z|−n log t→∞; its value is i^(−n) F^(n)(z). If k is bounded, all these real derivative integrals converge locally uniformly, and all F^(n)(x) are O_ε((1+|x|)^ε).

The constants depend on G and on fixed exponents. No assertion about a single real symmetric integral when its ordinary tails fail.

## Input from the verified contour argument

Use the A24 exact proof for the assumptions, including the bounded primitive U of k, M growing faster than every power, A=(log M)' >0 with tA→∞ and A≤Ct for large t, and the negative-level tail u=t+iv(t) satisfying |v|≤2π/A, |v'|=o(1), G(iu)=−m(t), m∼M/A. The negative tail is the reflected conjugate. In particular m is superpolynomial and T(s)=s^{o(1)}. For a vertical moving connector, the first part toward the deep negative cone has real exponent slope ≤−cM/A per unit scaled displacement, and the rest stays at real part ≤−cM/A. Here c>0 can be chosen fixed on the sufficiently late tail.

## 1. Real-axis growth

Let R=|x| and t0=R^ε. Since M(t0)/R→∞, the moving connector slope stays negative by at least cM/(2A) after including the real Fourier factor, whose scaled slope is at most R/A. The first-part integral is bounded by C exp(Re G(it0))/M(t0)=C exp(−D(t0))=o(1); the deep part is O(A^(-1) exp(−cM/(2A)))=o(1). Uniformly for t≥t0, M(t)≥M(t0), so |xv|≤2πR/A≤m/2 eventually. The contour tail integral is bounded by a constant times the tail integral of exp(−m/2), which tends to zero. Consequently F(x) differs by o(1) from the real truncated integral at t0. Integration by parts with bounded U gives its modulus ≤2||U||∞(1+Rt0). If k is bounded, directly bound by 2t0||k||∞. For a fixed polynomial weight t^n with bounded k, the connectors and tails remain negligible (M superpolynomial absorbs t^n and m dominates log t); take t0=R^(ε/(n+1)) and integrate |k| |t|^n. The weighted criterion below identifies the result with i^(−n)F^(n).

## 2. Inverse-growth sandwich

Upper bound: put t0=T(R²). On t≥t0 the ratio M(t)/t² increases since tA>2, and its initial value is R²/t0²≫R. Using A≤Ct, m∼M/A and |u|≤2t gives m≥2R|u| there for large R. Thus the contour-tail integral is uniformly bounded by a constant times the integral of exp(−m/2). The remaining contour has length O(t0), bounded |exp G| and |u|≤2t0+O(1). It follows that log M_F(R)≤4Rt0 eventually.

Lower bound: put t=T(R^(1/16))−1, δ=R^(−1/4). For large R, t≥1 and |G(it)|≤C+tR^(1/16)≤R^(1/8), by the primitive integral and T(s)=s^{o(1)}. On |q−t|≤δ, the difference |G(iq)−G(it)|≤R^(1/16)δ=R^(−3/16), hence k(q)=k(t)(1+o(1)) uniformly.

With γ_R(w)=sqrt(R/(4π)) exp(−Rw²/4), Fourier inversion for tempered distributions and the polynomial real-axis bound give the absolutely convergent smoothing identity

    I_R(t) = (k*γ_R)(t)
           = (1/(2π)) integral_R F(x) exp(−x²/R−ixt) dx.

The Gaussian mass of |q−t|≤δ tends to one. The two exterior integrals are defined distributionally using U'=k; integration by parts on each half-line bounds their absolute sum by 4||U||∞ γ_R(δ). This is O(sqrt(R) exp(−sqrt(R)/4))=o(|k(t)|). Therefore |I_R(t)|≥(1/2)exp(−R^(1/8)) eventually.

Set a_R=max(1,log M_F(R)/R). Choose an integer N so |F(x)/(x−i)^N|≤C on the real axis, C≥1, by part 1. On the lower half-disk |z|≤R, the quotient F(z)/(z−i)^N is holomorphic, and |z−i|≥1. Its log modulus on the diameter is ≤log C, and on the semicircle is ≤log M_F(R)≤R a_R. Harmonic measure of the semicircle is

    ω(z)=(2/π)|arg((R+z)/(R−z))|.

For |z|≤R/2, this is at most (16/(3π))|Im z|/R < 2|Im z|/R. Indeed the argument's tangent in absolute value is 2R|Im z|/(R²−|z|²). The subharmonic maximum principle yields

    |F(z)|≤C(1+R)^N exp(2a_R |Im z|)  (|z|≤R/2, Im z≤0).

Suppose t≥2a_R+1. Shift the central real segment [−R/4,R/4] of the Gaussian Fourier integral to the horizontal segment at Im z=−R/4, using the rectangle entirely inside the lower half-disk of radius R/2. For z=x−iy and y≥0 the exponent in the product with the preceding bound is at most

    −x²/R+y²/R−(t−2a_R)y.

On either vertical side this is ≤−R/16−3y/4 for 0≤y≤R/4. On the bottom it is ≤R/16−R/4=−3R/16. The real tails |x|>R/4 are bounded by a polynomial in R times exp(−R/32), splitting the Gaussian into two equal factors and using the polynomial bound on F. Cauchy's theorem thus gives |I_R(t)|≤poly(R) exp(−R/32), contradicting its lower bound. Consequently t<2a_R+1 for all large R. As t→∞, the maximum defining a_R must select log M_F(R)/R. Substituting t proves the stated lower bound.

The two bounds and T(s)=s^{o(1)} prove order exactly one and infinite type. If log M(t) comparable to t^ρ, then T(R^c) comparable to (log R)^(1/ρ) for every fixed c>0. In the LP product, log M(t)/t²→β by dominated convergence of the summands (1/2)log(1+t²/x_j²)/t², dominated by 1/(2x_j²). Thus β>0 gives the special case; β=0 implies T(R^c)/sqrt(log R)→∞, proving the stronger lower growth.

## 3. Zeros

By the LP representation and order one the Gaussian coefficient of F is zero: a positive coefficient would give quadratic lower growth on the imaginary axis. Write

    F(z)=C z^ell exp(bz) product_j (1−z/ξ_j) exp(z/ξ_j),

with real b and nonzero real zeros ξ_j, repeated with multiplicities. Put f=F/z^ell and

    H(R)=log|f(iR)/f(0)|=(1/2) sum_j log(1+R²/ξ_j²).

We claim log M_F(R/2)≤C1(H(R)+log(2+R)+1). For |ξ|≤R there are at most 2H/log2 terms; for |ξ|>R, R² sum ξ^(−2)≤4H, using log(1+s)≥s/2 for 0≤s≤1. Combine the finite near linear exponent into b_R=b+sum_(|ξ|≤R)1/ξ. For |z|≤R/2 the sum of near log factor moduli is at most 2H (use log(1+s/2)≤log(1+s²) for s≥1). The far logarithmic remainder in absolute value is at most sum |z/ξ|²≤H, by the logarithmic power series on |z/ξ|≤1/2.

To control |b_R|R, average log|f(x)/f(0)| on x=η R s with s∈[1/4,1/2], η the sign of b_R (either sign if zero). For a near root with a=ξ/R, the contribution log|1−ηs/a|≥log|a−ηs|. Its average is at least −8 uniformly in |a|≤1, since the total integral of the negative part of log|w| over the real line is 2. The far remainder contributes ≥−H and b_R x≥|b_R|R/4. Part 1 gives polynomial real-axis growth also for f, so this average is at most O(log(2+R)+1). Thus |b_R|R=O(H+log(2+R)+1). The upper bound for the maximum follows by including the origin factor z^ell. Conversely H(R)≤log M_F(R)−ell log R−log|f(0)|. This comparison proves H(R) comparable to R(log R)^(1/ρ) under the regular growth assumption, and H(R)/(R sqrt(log R))→∞ when β=0.

For N(r)=#{j: |ξ_j|≤r}, Tonelli integration of each log term gives exactly

    H(R)=integral_0^∞ N(t) R²/[t(t²+R²)] dt.

In particular N(r)≤2H(r)/log2. Suppose H(R) comparable to R L(R), L(R)=(log(e+R))^(1/ρ), so N(t)≤C t L(t) for all t (adjust C for the first finite interval; no nonzero zero arbitrarily close to zero). For fixed K>1 the contributions t≤R/K and t≥KR are at most C' R L(R)/K for sufficiently large R, with C' independent of K. For the first use the kernel bound 1/t and monotonicity of L. For the second use R²/t³, substitute t=KR s and use (log(e+KR s))^p≤C_p[(log(e+KR))^p+(log s)^p] for p=1/ρ and the finiteness of integral_1^∞ (log s)^p/s² ds; for each fixed K, L(KR)/L(R)→1. Choose K so these two contributions sum to less than half the lower bound for H(R). The middle contribution is at most N(KR) 2log K. This proves N(r) comparable to rL(r) for all sufficiently large r. If β=0 and N(t)/(t sqrt(log t)) were eventually bounded, the same integral estimate (without the middle lower bound) would contradict H(R)/(R sqrt(log R))→∞. Thus the asserted limsup is infinite.

In all cases, H(R)/R→∞ and H(R)=R^(1+o(1)) imply the exponent of convergence is one: N(t)≤t^(1+ε) eventually for each ε, while N(t)=O(t^σ) for any σ<1 would yield H(R)=O(R^σ) by the same integral. The reciprocal sum diverges, for otherwise H(R)/R→0 by dominated convergence of log(1+R²/ξ²)/(2R), bounded by a constant times 1/|ξ|.

## 4. Polynomially weighted raw criterion

For fixed n≥0 the A24 short interval of length 1/(10M(t)) still gives a relative integrand near 1, now after division by t^n k(t) exp(izt), because (s/t)^n→1 uniformly there. The lower bound is c_n t^n exp(−D−t Im z), proving ordinary necessity. Reflection gives the other sign, and for nonreal symmetric truncation the opposite-end ratio is still O(exp(−2t|Im z|)), even if the polynomial sign differs. Conversely the claimed positive-tail condition implies the unweighted positive condition. The same negative-level contour is available; multiplying the moving connector by u^n bounds its first part by C_n t^n exp(−D−t Im z), and its deep part tends to zero by superpolynomial m. The contour tail is absolutely integrable including the polynomial. Cauchy's theorem proves sufficiency. If both ordinary ends converge then D→∞; differentiating the entire contour integral under the integral sign is justified by its superpolynomial decay on both ends. This identifies the value and gives the real uniform derivative claim when k is bounded, because D≥log M−O(1). The strengthened real-axis estimate follows from part 1.

## Scope

This provides an actual quantitative consequence of the contour theorem, including sharp growth orders up to constants for regularly growing derivative modulus and exact polynomial-weight convergence at arbitrary complex arguments. The proof uses standard Fourier inversion for tempered distributions, the maximum principle and LP canonical products, plus the independently verified A24 contour estimates. No claim is made of an exact leading asymptotic constant or all-r regularity for the zero count without the additional regular-growth hypothesis. No additional original solution count or novelty clearance is claimed.

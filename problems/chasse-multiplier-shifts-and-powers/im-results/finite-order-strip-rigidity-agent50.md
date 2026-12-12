# Finite-order difference rigidity and unbounded-height zeros of rational-EGF perturbations

Agent 50, 2026-12-12 UTC. Companion to the internally verified Chasse Problem 62. This extends the order-at-most-two results of Agents 44 and 46 to **arbitrary finite order, complex coefficients, and zeros confined to an arbitrary horizontal strip**, not merely finitely many nonreal zeros. No additional original-problem count. The companion awaits nonauthor review.

## 1. Order reduction for a difference of entire functions

**Theorem 1 (strip-zero difference rigidity).** Let f and g be entire functions of finite order, with all zeros of each nonzero function in a horizontal strip (the widths may differ). Suppose R=g-f is nonzero and of exponential type, meaning |R(z)| <= C exp(T|z|) for finite C,T. Then both f and g are of exponential type. They need not be real entire. More generally, if |R(z)| <= C exp(T(1+|z|^s)) for a fixed real s>=1, the same kind of bound holds for f and g, with new constants.

If f or g is identically zero the assertion is immediate. Otherwise choose Y>1 so that both functions are zero-free on Im z>=Y-1 and Im z<=-Y+1, and set L_f=f'/f, L_g=g'/g. On both higher half-planes, these logarithmic derivatives are holomorphic and bounded by a fixed polynomial in 1+|z|.

Indeed Hadamard factorization of a finite-order function allows a canonical product of integer genus p chosen strictly above its order (increase p if necessary); the exponential factor is a polynomial exponential, and the nonzero zeros a_j satisfy sum |a_j|^(-p-1)<infinity. Increasing genus preserves the representation by adding convergent sums to the exponent polynomial. A single canonical factor contributes
\[
\frac{d}{dz}\log E_p(z/a)=\frac{z^p}{a^p(z-a)}.
\]
For |a|>2|z| this is bounded by 2|z|^p/|a|^(p+1); for |a|<=2|z| in the high half-planes the denominator |z-a| is at least 1, so the bound is 2|z|^(p+1)/|a|^(p+1). The monomial and polynomial exponent contribute polynomial bounds too. Normal convergence justifies termwise differentiation. This yields a uniform polynomial bound, with no exceptional sets.

Put H=L_g-L_f. If H is identically zero on the upper half-plane, f and g are proportional there and hence everywhere. Since R is nonzero, both are constant multiples of R, proving the result. Otherwise H is nonzero as an analytic function on each half-plane. The exact differential identity
\[
 fH=R'-R L_g
\]
is obtained by differentiating g=f+R. The derivative R' has the stated exponential growth bound with modified constants, by Cauchy's estimate on the unit circle about z.

In the upper half-plane Im z>Y, normalize H by h(z)=H(z)/(A(z+iB)^N), with B>=1, N large and A>0 chosen so that |h|<=1. Thus
\[
 \log |f(z)| \le C_0(1+|z|^s)-\log|h(z)|
\]
where the inequality is understood away from the isolated zeros of h, with the right side +infinity there. In fact f h is the right side of the differential identity divided by the normalization polynomial; the polynomial factors can all be absorbed into the exponential growth bound. Choose z_0 in the half-plane with h(z_0) !=0 and map this half-plane conformally to the unit disk by
\[
 \zeta=\frac{z-z_0}{z-z_0^*},\qquad z_0^*=\overline{z_0}+2iY.
\]
The bounded nonzero disk function b(w)=h(z(w)) has |b|<=1 and b(0)!=0. Jensen's formula gives for every 0<r<1
\[
 \frac1{2\pi}\int_0^{2\pi}-\log|b(re^{it})|\,dt
 \le -\log|b(0)|=:K.
\]
This holds also for radii with a zero on the circle, by the integrable logarithmic singularity or continuity of the Jensen means.

Write d=1-|\zeta|. In the Euclidean disk D centered at \zeta with radius d/2, the inverse map satisfies |z(w)|<=C_1/d because |1-w|>=1-|w|>=d/2. For the nonnegative function -log|b|, polar integration over the annulus of radii within d/2 of |\zeta| (clipped at zero) bounds its integral on D by 2*pi*K*d. Therefore its area average over D is at most 8K/d. The function log|f(z(w))| is subharmonic (indeed harmonic since f is zero-free in the domain). Its mean inequality and the preceding pointwise bound give
\[
 \log|f(z)|\le C_2(1+d^{-s})+8K/d.
\]
For any fixed closed subsector of the upper half-plane, Im z>=epsilon |z| with epsilon>0, and |z| large, the Cayley identity
\[
 1-|\zeta|^2=\frac{4(\Im z-Y)(\Im z_0-Y)}{|z-z_0^*|^2}
\]
gives d >= c_epsilon/(1+|z|). Since s>=1, the upper bound is O(1+|z|^s) in every such subsector. The lower half-plane has the same proof by reflection of the domains (complex conjugation of the functions is allowed but no reality hypothesis is needed). This establishes the desired growth bound away from arbitrarily small wedges about the positive and negative real axes.

To fill those wedges, pick an angle delta>0 so small that 2delta < pi/max(s,rho+1), where rho is a finite order bound for f. On the rays arg z=+/-delta we have |f(z)|<=C exp(T |z|^s). Choose M so that M cos(s delta)>T. In the right wedge apply the sector Phragmen-Lindelof theorem to f(z) exp(-M z^s), taking the branch of z^s on that wedge. It is analytic in the open wedge, continuous and bounded near its vertex, bounded on the boundary rays, and has growth order strictly less than pi/(2delta), by the finite order of f and the choice of delta. Consequently it is bounded throughout the wedge. The left wedge uses (-z)^s instead. This proves |f(z)|<=C' exp(T'(1+|z|^s)) globally. Finally g=f+R satisfies the same bound. QED.

In particular, under the strip-zero hypothesis the nonzero difference of two finite-order entire functions cannot have strictly smaller order than both when either has order >1. For a polynomial difference, this recovers order-at-most-one rigidity (indeed finite exponential type); it needs no assumption on genus or common real zeros.

## 2. A log-strip lower bound with bounded-height complex zeros

**Lemma 2.** Suppose f is a nonzero entire function of exponential type, has infinitely many zeros, all with imaginary parts bounded in modulus by A, and C>0 is fixed. Then in at least one of the two logarithmic strips |Re z|<=C log |Im z|, Im z tending to +infinity or -infinity, f dominates every power of |Im z|, uniformly.

By the genus-one Hadamard representation, sum |a_j|^-2<infinity over the nonzero zeros. Moreover |Im(1/a_j)|<=A/|a_j|^2. The imaginary parts of the linear canonical-factor exponents can therefore be absorbed into the single exponential by an absolutely convergent sum, giving
\[
 f(z)=C_1 z^m e^{\lambda z}
       \prod_j (1-z/a_j)\exp(z\,\Re(1/a_j)),
 \qquad C_1\ne0 .
\]
This modified product still converges normally: its change from the ordinary genus-one product is the exponential of an absolutely convergent linear series. Choose the sign of y=Im z so that -Im(lambda)*y>=0; if Im(lambda)=0 either sign is allowed.

Let V=|y| and x=Re z. For a=u+iv put t=xu/|a|^2. For V>=4A,
\[
 |1-z/a|^2
 =1-2t+(x^2+y^2-2yv)/|a|^2
 \ge 1-2t+(x^2+V^2/2)/|a|^2.
\]
For all sufficiently large V and all |a|>=R_0>2C+1, this is at least e^(-2t). For t>=0 use e^(-2t)<=1-2t+2t^2 and t^2<=x^2/|a|^2. For -1<=t<0 use the uniform Taylor bound e^(-2t)<=1-2t+K_0 t^2, together with V/|x| tending uniformly to infinity when x is nonzero. If t<-1, then |a|<|x|<=C log V, so |1-z/a|^2 >= (V-A)^2/|a|^2 >= V^2/(4 C^2 log^2 V), whereas e^(-2t)<=V^(2C/R_0). The latter is eventually smaller. The case x=0 is included in t=0.

Hence every modified canonical factor with |a|>=R_0 has nonnegative log modulus, uniformly. For each fixed such a it is in fact at least
\[
 (1-C/|a|)\log V-\log(2|a|)
 \ge \tfrac12\log V-\log(2|a|),
\]
using |a-z|>=V-A. The finitely many smaller factors contribute at worst -O(log V); so do the monomial and the real part of lambda times x. The imaginary part of lambda times y contributes nonnegatively by the chosen sign. Selecting arbitrarily many fixed large zeros establishes, for every M>0, the uniform limit
\[
 \inf_{|x|\le C\log V}|f(x+iy)|/V^M\longrightarrow\infty
\]
as y goes to the chosen signed infinity. QED. For real entire f the paired conjugate factors make lambda real, so both strips have this property. The complex-coefficient statement above only needs one side.

## 3. Application: arbitrary finite-order starting functions, arbitrary strips

**Theorem 3.** Let p,q be relatively prime real polynomials, deg q>=1, and q(k)!=0 for every nonnegative integer k. Let
\[
 R(z)=\sum_{k\ge0}\frac{p(k)}{q(k)}\frac{z^k}{k!}.
\]
For every complex entire function phi of finite order whose zeros are confined to some horizontal strip, the nonzero entire function F=phi+R has zeros of unbounded imaginary part in modulus. The zero function phi=0 is allowed by separate interpretation.

We use the exact rational-EGF results of the [verified original proof](rational-egf-perturbation-agent5.md), blob 4a4f3676cff09bd7c8bbd8b3d3f3085900324afa, Sections 1–2. They give R of exponential type, polynomially bounded on each fixed logarithmic strip |Re z|<=C log |Im z| at sufficiently large heights, and a sequence of distinct zeros in such an upper strip with positive heights y_j tending to infinity and sum 1/y_j=infinity. Reality of R gives the conjugate sequence in the lower strip. This is stronger than merely infinitely many nonreal zeros. The original rational coefficients are nonzero and nonpolynomial by coprimality.

If phi=0 the conclusion follows from those sequences. F cannot be identically zero since otherwise phi=-R has zeros at unbounded heights. Suppose for contradiction that F too has zeros confined to some horizontal strip. Both are of finite order (sum with exponential-type R preserves finiteness), so Theorem 1 forces both to have exponential type.

If one of phi,F has infinitely many zeros, call it f and the other g. By Lemma 2 choose a signed log strip where f dominates every power. With sufficiently large C this includes the corresponding zero sequence of R. Since g=f+R or f-R, R/f tends uniformly to zero there. In the sufficiently high signed half-plane the quotient g/f is analytic and zero-free, so it admits an analytic logarithm L. Normalize its additive constant to agree on the connected log strip with the near-one branch of log(1+R/f) or log(1-R/f). Thus L vanishes at all sufficiently high selected zeros of R and is not identically zero (R!=0).

The polynomial logarithmic-derivative bound from the proof of Theorem 1 applies to both f,g, hence L'=g'/g-f'/f is polynomially bounded in a slightly higher signed half-plane. Integrating along the straight segment from a fixed point there gives a polynomial bound on L. Dividing by a sufficiently high power of z+iB in the upper half-plane, or z-iB in the lower, makes it bounded and nonidentically zero without changing its zeros there. The necessary Blaschke condition for a bounded analytic function in a shifted upper half-plane is
\[
 \sum_j\frac{\Im z_j-Y}{1+|z_j-iY|^2}<\infty.
\]
The chosen log-strip zeros instead give summands asymptotic to 1/y_j with divergent sum, as in the original proof. The lower half-plane is identical after reflection. Contradiction.

If both phi and F have finitely many zeros, their finite exponential type gives phi=e^(lambda z)P(z) and F=e^(mu z)Q(z) with complex polynomials P,Q and complex lambda,mu. Their difference R is an exponential polynomial and is annihilated by some nonzero constant coefficient differential operator sum_{j=0}^J c_j D^j with c_J!=0 (for example the product of the corresponding powers of D-lambda and D-mu). Comparing EGF coefficients yields
\[
 \sum_{j=0}^J c_j\,p(k+j)/q(k+j)=0,\qquad k\ge0.
\]
Hence the corresponding rational identity in k holds identically, since its numerator polynomial vanishes on infinitely many integers. This is impossible for a nonpolynomial rational function: choose a pole a of p/q with smallest real part. At z=a-J, the term c_J p(z+J)/q(z+J) has a pole with nonzero principal part; each term of smaller shift j<J is holomorphic there, since Re(a-J+j)<Re(a) and no pole of p/q has smaller real part. No cancellation is possible. This argument also handles repeated and nonreal poles and arbitrary complex exponential frequencies, without a parity argument.

All possibilities contradict the strip hypothesis for F. This proves Theorem 3, strictly extending the original LP statement and both order-two extensions. QED.

## 4. General reusable version and limitations

The same proof works with any nonzero entire exponential-type R that is not an exponential polynomial, has polynomial upper bounds in the two logarithmic strips, and has a non-Blaschke zero sequence in each of them. No special rational-coefficient identity is needed except to establish those facts and rule out the exponential-polynomial exception. The proof does not claim both signs of imaginary height must occur for complex phi; for real phi, conjugation forces both. No claim is made for infinite-order phi.

The order-reduction lemma is independent of the rational EGF. It uses only Hadamard factorization, Jensen's formula, an explicit disk-area estimate, and sector Phragmen-Lindelof. The genus-one strip product bound is independent of the order-reduction lemma. The algebraic core (logarithmic derivative comparison, arbitrary-genus finite telescoping identity, extremal-pole separation, Cayley difference) is checked in Lean 4.36.0-rc2 in [FiniteOrder50.lean](../sims/FiniteOrder50.lean), blob 19961d45bd5f35dc8618ed5eb29a94dc48d39ed1, with no sorryAx and only standard axioms propext, Classical.choice, Quot.sound. These are rational scalar identities, not a Lean formalization of complex analysis. The full analytic theorem is proved above. A scoped search of finite-order strip-zero functions, difference rigidity, and rational EGF perturbations did not identify this exact extension; novelty beyond the prior repository proofs remains subject to independent review.

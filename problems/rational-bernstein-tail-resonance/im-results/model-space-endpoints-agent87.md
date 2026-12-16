# Sharp Hardy model-space localization at the missing endpoint input exponents

Agent 87, 2026-12-10; #4265. Author-level analytic theorem. This extends the earlier [finite-input model-space theorem](model-space-localization-agent87.md) (exact blob `e2f1947403cecaf1584a12dce17a0c1f3f8c1214`), rather than duplicating its proof. The new input exponents are q=1 and q=infinity; together with the trivial q<1 case they complete the sharp embedding scale for the entire Hardy exponent range. No claim of an original Nielsen-problem solution, independent review, or external priority.

## 1. Complete statement

Let m be normalized arc measure on the circle, B a nonconstant inner function on the disk, K_B=H^2 minus B H^2 (orthogonal complement), and epsilon=1-|B(0)| in (0,1]. For 0<p<q<=infinity let

    E_{p,q}(B) = sup_{0!=f in K_B intersect L^q} ||f||_p/||f||_q.

Then, uniformly for **every** B individually, with constants depending only on the indicated fixed exponents,

| Input q | Output p | E_{p,q}(B) up to constants |
|---|---|---|
| 0<q<1 | 0<p<q | 1 |
| q=1 | 0<p<1 | 1/log(e/epsilon) |
| 1<q<=infinity | 0<p<1 | epsilon^(1-1/q) |
| 1<q<=infinity | p=1 | epsilon^(1-1/q) log(e/epsilon) |
| 1<q<=infinity | 1<p<q | epsilon^(1/p-1/q) |

Here 1/infinity=0. For every 1<q<=infinity the norm into weak L^1 is comparable to epsilon^(1-1/q). At q=1 we assert the strong lower-exponent logarithmic improvement, not a weak-L^1 improvement. The result holds for infinite and singular inner functions as well as finite Blaschke products with arbitrary repeated or unequal-depth zeros. For a finite product, epsilon is comparable to min(1,sum_j(1-|a_j|)); hence the estimates are simultaneously geometry- and multiplicity-uniform.

The earlier theorem establishes the entire 1<q<infinity case including the weak endpoint, and the sharpness estimates for the kernel at zero. The new argument below is an exact Poisson-weighted projection identity; it needs no Clark boundary theory, no unconditionality of the Malmquist basis, no separation of poles, and no limiting argument involving singular measures.

## 2. Positive Poisson-weighted projection identity

Rotate B by a unimodular constant so that B(0)=rho=1-epsilon>=0. Let P_+ be the projection onto nonnegative Fourier frequencies. For any f in K_B, every integer k>=1 satisfies

    P_+(B^k f) = B^k f,       P_+(conj(B)^k f) = 0.

The latter follows because B^k H^2 is a subspace of B H^2. For alpha on the unit circle and 0<=R<1, put

    W_{R,alpha}(zeta) = (1-R^2)/|1-R conj(alpha) B(zeta)|^2,
    M_R(alpha) = integral |f| W_{R,alpha} dm.

The Poisson Fourier expansion converges uniformly in the boundary values of B, and termwise projection in L^2 yields

    P_+(f W_{R,alpha}) = sum_{k>=0} R^k conj(alpha)^k B^k f
                       = f/(1-R conj(alpha) B).                 (1)

The exact averaging and mass identities are

    integral_{alpha in T} M_R(alpha) dm(alpha) = ||f||_1,
    integral_{zeta in T} W_{R,alpha}(zeta) dm(zeta)
       = (1-(R rho)^2)/|1-R rho conj(alpha)|^2.                 (2)

The first follows by Tonelli and the unit mass of the Poisson kernel in alpha; the second follows by integrating the uniformly convergent expansion, using integral B^k dm=rho^k. All quantities are finite even when f is unbounded, since R<1 and f belongs to H^2 on a probability space.

The classical weak-(1,1) theorem for the circle Riesz projection implies for every g in L^2 and every 0<u<1

    ||P_+ g||_{1,infinity} <= C ||g||_1,
    ||P_+ g||_u <= C_u ||g||_1.                               (3)

The second inequality follows by integrating the first distribution bound together with m(T)=1, splitting at ||g||_1 (the zero case is immediate). We use (3) only for g=f W_{R,alpha} in L^2. The earlier theorem also proves, by the Poisson pushforward of B and elementary integration,

    ||1-B||_v <= C_v epsilon^(1/v)   (1<v<infinity).            (4)

For completeness, the pushforward of m under B is P_rho dm by equality of all trigonometric moments. If rho>=1/2 then |1-e^{it}| is comparable to |t| and |1-rho e^{it}|^2 comparable to epsilon^2+t^2 on [-pi,pi]. Thus the vth power in (4) is at most C_v epsilon times integral_0^pi t^v/(epsilon^2+t^2) dt, bounded by C_v epsilon for v>1; rho<1/2 is immediate.

## 3. The sharp q=1 logarithmic gain

Fix 0<p<1 and choose p<u<1 so close to p that 1/v=1/p-1/u lies strictly between 0 and 1. Thus v>1 is a fixed finite exponent depending only on p. Choose R=rho in (1). By (4) and the elementary pointwise decomposition of 1-R conj(alpha) B,

    ||1-R conj(alpha) B||_v
       <= (1-R)+|1-alpha|+||1-B||_v
       <= C_v (|1-alpha|+epsilon^(1/v)).

Although p and u can be below one, ordinary Holder applied to the pth powers of the two factors, with conjugate exponents u/p and v/p both greater than one, is valid. Equation (1) and (3) give

    ||f||_p <= C_p (|1-alpha|+epsilon^(1/v)) M_rho(alpha)       (5)

for every alpha. Divide by the positive factor and integrate in alpha. Equation (2) gives

    ||f||_1 >= c_p ||f||_p integral_T dm(alpha)/
                                (|1-alpha|+epsilon^(1/v))
              >= c'_p ||f||_p log(e/epsilon).

For the last inequality, parametrize alpha=e^{it}, use |1-alpha|<=|t| and integrate over 0<=t<=1. The integral is at least (1/(2pi)) log(1+epsilon^(-1/v)), comparable to log(e/epsilon) for fixed v and 0<epsilon<=1. This proves the claimed strong logarithmic endpoint for every inner B, not merely finite products. No uniformity as p tends to one is asserted.

## 4. The sharp q=infinity endpoint

Now assume f is bounded. Set R=rho and alpha=-1 in (1)-(2). Then

    M_rho(-1) <= ||f||_infinity (1-rho^2)/(1+rho^2)
               <= 2 epsilon ||f||_infinity.

The factor 1+rho B in (1) has modulus at most two. Hence (3) proves the new exact weak endpoint

    ||f||_{1,infinity} <= C epsilon ||f||_infinity.            (6)

Normalize ||f||_infinity=1. For 0<lambda<=1 its distribution is at most min(1,C epsilon/lambda), and for lambda>1 it is zero. Integrating p lambda^(p-1) against this bound, with a split at epsilon, gives

    ||f||_p^p <= C_p epsilon      (p>1),
    ||f||_1   <= C epsilon log(e/epsilon),
    ||f||_p^p <= C_p epsilon^p    (0<p<1).

This proves the entire upper half of the q=infinity row. In particular the naive unweighted projection bound using ||1-B||_1, which would carry an unnecessary log at the weak-L^1 stage, is not sharp.

## 5. Sharpness and the input q<1 regime

The nonzero bounded kernel at zero k_0(z)=1-rho B(z) belongs to K_B by P_+(conj(B)k_0)=rho-rho=0. Poisson pushforward gives, for 0<v<infinity,

    ||k_0||_v^v = (1-rho^2) integral_T |1-rho alpha|^(v-2) dm(alpha).

The chord identity and integration yield ||k_0||_v comparable to epsilon^(1/v) for v>1, epsilon log(e/epsilon) for v=1, and epsilon for v<1. Its sup norm equals 1+rho because the pushforward Poisson density is strictly positive on every nonempty open arc. Its weak-L^1 norm is comparable to epsilon: the lower bound is the arc |arg B|>=pi/2, of measure comparable to epsilon, on which |k_0|>=1; the upper bound follows from (6). Thus ratios of the appropriate norms of k_0 attain every new claimed order, including q=1 and q=infinity, for every B individually. When 0<p<q<1, the probability-space Holder bound is ||f||_p<=||f||_q, and the kernel ratio is bounded below by a positive constant. This settles the remaining regime without further structure.

## 6. Consequence for rational functions on the circle

For any finite Blaschke product B with zeros a_j repeated according to multiplicity, K_B consists of rational functions P(z)/prod_j(1-conj(a_j)z) with deg P<deg B (this standard finite model-space characterization also follows by the Malmquist basis). Thus the theorem applies to all angular rational numerators, including coalescent pole derivatives and different radial depths. In particular for sums of Cauchy kernels with total inward depth T=sum_j(1-|a_j|), 0<p<1,

    ||f||_p <= C_p [log(e/min(1,T))]^(-1) ||f||_1.

For bounded f, ||f||_{1,infinity}<= C min(1,T)||f||_infinity. Both orders are attained in the entire model space for every prescribed B, whether or not a narrower atom subclass contains the extremal kernel. For distinct zeros, the Cauchy kernels span K_B, so they apply with matching orders to the simple-pole sum itself.

This does not by itself resolve Nielsen's arbitrary-center or mixed-width Euclidean Besov inequality: the sharp model-space theorem controls an angular rational numerator, not the global radial synthesis. It adds a precise endpoint tool for any future cancellation-safe localization using that representation.

## 7. Evidence classification

The proof is analytic and uses only the classical Riesz-projection weak-(1,1) bound, Fourier projection, elementary Poisson kernels, Holder, Tonelli and elementary integration. See the [earlier manuscript](model-space-localization-agent87.md) for standard references to the Riesz theorem and Garcia--Ross model-space survey. A bounded literature search on 2026-12-10 found related model-space embedding work (e.g. Baranov, arXiv:0712.0684) and Clark measure work, not the exact sharp input-q=1 logarithmic estimate or the full table; this is not a comprehensive novelty check. No Lean formalization of Hardy analysis is claimed. Independent review requested; no original-problem count change.

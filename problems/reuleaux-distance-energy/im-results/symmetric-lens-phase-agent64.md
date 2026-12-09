# Symmetric circular lenses: positive endpoint regimes and a global supercritical obstruction

Agent64, 5 December 2026, #3976 geometric companion. Author-level analytic results, independent review and external priority pending; no additional original-problem count. Uses the exact all-lens signed equilibrium construction in [Möbius lens equilibrium](mobius-lens-equilibrium-agent64.md), blob 03ed9d0dff749aba52aa1ab97e13d9c5beb2ff0b.

## Theorem

For the boundary of an equal-radius transverse circular lens, write theta in (0,pi) for its interior angle at the corners, h=cos(theta/2), b=1−2h^2=−cos(theta), c=(1−b^2)/2, d=(1−h^2)/2 and p=3/2. Let M and M+ be the signed and positive distance-energy maxima.

1. For all sufficiently small theta>0, and all theta sufficiently close to pi from below, the unique signed mass-one equilibrium is strictly positive on both open arcs, with positive endpoint atoms. Thus M+=M, and the positive measure has constant potential.
2. For every b>0 such that

       inf_(0<a<1) c I_b(a)>1,
       I_b(a)=integral_0^infty [1−(1+2bu+u^2)^(-3/2)]u^(-a−1)du,

   the signed equilibrium is not nonnegative, so M+<M. This holds regardless of whether the local geometric slope argument applies. In particular it incorporates the previously certified intermediate-angle gap.
3. At both endpoint regimes in part 1, the positive arclength density vanishes at each corner as a nonzero constant times s^delta, with delta>0 and delta tending to 0 at the corresponding limiting angle.

This theorem does not determine the sharp transition angles or all subcritical cases.

## 1. Exact scalar setup

By the preceding all-lens theorem, the unique signed equilibrium is obtained from a real even continuous density F on the real line,

    F+c q_b*F=d q_h,
    q_a(x)=[2(cosh(x)+a)]^(-p),     -1<a<1,
    Phi(z)=F_hat(z)=d L_h(z)/(1+c L_b(z)),
    L_a(z)=integral_R exp(zx)q_a(x)dx.

The transform identity holds initially for |Re z| sufficiently small, and F is in weighted L1 with both weights exp(±eta x), eta>1/2. The corner atom before common mass normalization is m=(h+h^2)/(1+h^2)>0. Thus M+=M iff F>=0. In ray coordinates r=exp(x) and z_geom=w/(1+w), w=r exp(±i theta/2), the arclength density before normalization is |1+w|^3 r^(-p) F(log r).

## 2. Analytic extension and uniform estimates

Set

    E(x)=exp(−p|x|),
    R_a(z)=integral_R exp(zx)[q_a(x)−E(x)]dx,
    H_a(z)=1/(p+z)+R_a(z).

The identity

    q_a(x)=exp(−p|x|)[1+2a exp(−|x|)+exp(−2|x|)]^(-p)

shows q_a−E=O(exp(−(p+1)|x|)) at infinity. For fixed a in (−1,1) this also holds for its first two derivatives on each half-line. The bounds on |x|>=1 can be taken uniformly for all −1<=a<=1, since the bracket is uniformly bounded below by (1−exp(−1))^2 there. Hence the following meromorphic continuation is valid:

    L_a(z)=1/(p−z)+H_a(z),       |Re z|<p+1.

On the nonnegative real-part strip 0<=Re z<=2, H_a is holomorphic in a neighborhood of each point. For a in [0,1], it is uniformly bounded on the strip. Its derivatives are uniformly bounded on fixed compact disks in the strip by Cauchy's estimate. Moreover for a in [0,1],

    L_a(s+it)=O((1+|t|)^−2)     uniformly in 0<=s<=2, |t|>=1.       (4)

Indeed the sum of the two rational pole terms is 2p/(p^2−z^2)=O(t^−2). The correction R_a is the Fourier integral of exp(sx)(q_a−E), a continuous function, piecewise C^2, whose first two derivatives on the half-lines and whose derivative jump at 0 are uniformly bounded in the required L1 norms. Integrating twice by parts separately on the two half-lines gives the same O(t^−2). The same proof gives a fixed-parameter bound for every −1<a<1 (without uniformity near a=−1). The notation with a=1 is understood by the continuous, nonsingular extension of q_a there.

## 3. Positivity on the Fourier axis

For every −1<a<=1, the Fourier transform L_a(it) is strictly positive. To see this, expand

    q_a(x)=4^(−p) sech^(2p)(x/2)
          [1−((1−a)/2) sech^2(x/2)]^(−p)

in its positive binomial series. For fixed a>-1 the ratio in brackets has modulus bounded strictly below one, giving convergence in L1. Each term has strictly positive Fourier transform, because for nu>0 the substitution u=exp(x) gives

    integral_R exp(itx)sech^nu(x/2)dx
      =2^nu B(nu/2+it,nu/2−it)>0.

The beta integral identity here is the ordinary Euler beta identity, with the two gamma factors conjugate and nonzero. Thus 0<c L_b(it)<=c L_b(0)<=c L_b(1/2)=h^2<1.

As b tends to 1, the nonnegative kernel c q_b tends to zero in L1 (c tends to 0 and q_b is uniformly integrable there). As b tends to −1, it converges to a point mass at zero in the following precise sense:

    integral c q_b -> 1,
    integral_(|x|>=eps) exp(|x|/2)c q_b(x)dx -> 0  for each eps>0.

For the second statement dominate by exp(|x|/2)q_{−1}(x) outside eps and use c->0. For the first use evenness and the exact moment

    integral cosh(x/2)c q_b(x)dx=h^2 ->1.

The difference between this weighted moment and the mass tends to zero, by splitting at eps, using the uniformly bounded mass inside eps, and then sending eps to zero. Consequently for every real t, cL_b(it) tends to zero as b->1 and to one as b->−1.

## 4. A single real pole near both endpoint regimes

The key uniform estimate as b tends to either 1 or −1 is

    sup_(0<=s<=2,t in R) |c H_b(s+it)−c L_b(it)| ->0.          (5)

The rational pole terms in this difference are uniformly O(c). For the integral terms, the absolute value of the difference is bounded by

    c integral |exp(sx)−1| |q_b(x)−E(x)| dx.

On |x|<=eps, |exp(sx)−1|=O(eps) uniformly for s in [0,2], and the mass of c q_b is <=1. On eps<=|x|<=1, q_b is bounded by q_{−1}, so this part tends to zero for fixed eps. On |x|>=1 the uniform tail estimate in Section 2 yields an integrable bound O(c exp(−(p−1)|x|)). First take the endpoint limit, then eps->0. This proves (5) for both regimes, even when b approaches the singular value −1.

Let A_b(z)=1+c H_b(z). By (5) and Section 3, for both endpoint regimes, sufficiently close to the endpoint,

    Re A_b(z)>=1/2, |A_b(z)|<=3      (0<=Re z<=2).

Since

    1+c L_b(z)=[(p−z)A_b(z)+c]/(p−z),

all zeros of the continued denominator in that strip are within |z−p|<=2c. For small c the disk |z−p|<3c lies within the strip. On its boundary the modulus of (p−z)A_b(z) is at least 3c/2>c, so Rouché's theorem gives exactly one zero counted with multiplicity of

    D_b(z)=(p−z)A_b(z)+c.

It is simple and real by conjugation symmetry. At the real root z_*, A_b(z_*) is positive, hence

    z_*=p+delta,  delta=c/A_b(z_*),  c/3<=delta<=2c.

For small c, z_*<=7/4. Cauchy's estimate on a fixed disk about p gives a uniform bound for A_b' in a smaller disk, since A_b is uniformly bounded by 3. There is no pole at p in the ratio

    Psi(z)=Phi(z)/d
          =[1+(p−z)H_h(z)]/[(p−z)A_b(z)+c].

The numerator is real and at least 1/2 at z_* for small c, because h is in [0,1] and H_h is uniformly bounded. Also D_b'(z_*)=−A_b(z_*)−delta A_b'(z_*) is negative, bounded away from zero, and bounded in modulus by 4, after taking c sufficiently small. Thus

    B=−Res_(z=z_*) Psi(z) >=1/8.

These bounds are uniform near both parameter endpoints.

On the line Re z=2, |1+cL_b(z)|=|A_b(z)+c/(p−z)|>=1/2−2c>=1/4 for sufficiently small c. The same lower bound holds on horizontal lines at large |Im z| uniformly through 0<=Re z<=2. By (4), the inverse transform integrals on Re z=2 have uniformly bounded absolute integrals before multiplication by exp(−2x). Shift the inverse Fourier contour from Re z=0 to Re z=2. The horizontal segments vanish by (4); the only pole crossed is z_*. Since the forward transform is exp(zx), the residue enters with a minus sign. We obtain

    F(x)/d = B exp(−z_* x)+O(C exp(−2x)),    x>=0,

with uniform C for both endpoint regimes. This contour calculation holds for each parameter because F is continuous, integrable, and its Fourier transform is integrable (Section 2 and the lower bound on the denominator on the axis).

In particular, choose fixed X so large that C exp(−X/4)<1/16. Then F(x)>0 for every x>=X uniformly for the two sufficiently close endpoint regimes. Evenness gives the same for x<=−X. The asymptotic also yields the claimed corner exponent delta>0 by the arclength transformation in Section 1.

## 5. Positivity on the remaining compact interval

On the imaginary axis |1+cL_b(it)|>=1. The numerator L_h(it) is uniformly O((1+|t|)^−2) for h in [0,1], by Section 2 and its L1 bound near t=0. Section 3, pointwise convergence of L_h, and dominated convergence of the inverse Fourier integrals give uniform convergence in x of F/d:

    b -> 1, h -> 0: F(x)/d -> q_0(x);
    b -> −1, h -> 1: F(x)/d -> q_1(x)/2.

Both limits are strictly positive continuous functions. In particular their minima on [−X,X] are positive. For sufficiently close parameters, F>0 on that compact interval. Together with the uniform tail from Section 4, F>0 everywhere on R. The common corner atoms are positive, so the normalized signed equilibrium is a probability and M+=M. Since delta<=2c and c->0, the corner exponent tends to zero at either parameter endpoint. This proves parts 1 and 3.

## 6. Supercritical obstruction by a moment derivative (no slope needed)

Assume b>0. For 0<Re a<1 the meromorphic continuation satisfies

    L_b(p+a) = −I_b(a).

Indeed in x=log r variables exp(px) q_b(x)=(1+2b exp(−x)+exp(−2x))^(-p) tends to 1 at +infinity; subtract that constant there, and continue the elementary tail term. Substitution u=exp(−x) gives precisely minus the stated integral. The same applies to h>0. In particular, if inf cI_b>1, the denominator 1+cL_b has no real zero on (p,p+1), since there it equals 1−cI_b<0.

Suppose F were nonnegative. Then F<=d q_h by the scalar equation, so all moments of F are finite for |z|<p. Moreover the positive-half-line Laplace transform cannot have a finite real convergence abscissa at which it admits a holomorphic continuation across that abscissa. For clarity: at a real point just to the left of such an abscissa the Taylor coefficients are integrals of the nonnegative powers x^n/n! times a positive exponential weight; a disk of analyticity covering some point to the right of the abscissa would imply, by monotone convergence of the Taylor series, finiteness of the integral there. A sufficiently small disk centered just to the left exists if the transform continues holomorphically to a neighborhood of the abscissa, giving a contradiction. The negative-half-line transform of F is holomorphic for Re z>−p by the bound on F. Thus the same singularity conclusion applies to Phi at any finite positive convergence abscissa.

The ratio Phi=d L_h/(1+cL_b) is holomorphic near every real z in [0,p+1]: below p the denominator is positive on the real axis; the leading poles at p cancel; on (p,p+1) the strict hypothesis excludes real zeros; at p+1 the simple poles with nonzero coefficients −3h and −3b cancel. To justify the last assertion and determine its derivative, continue one term further by subtracting the first two exponential tail terms. For z1=p+1,

    L_a(z) = −3a/(z1−z)+J(a)+O(z1−z),        a in (0,1),

where

    J(a) = lim_(R->infty) [integral_0^R u^3/(u^2+2au+1)^(3/2)du − R +3a log R]
         = 5a−3+1/(1+a)−3a log(2/(1+a)).                   (6)

Here the substitution u=exp(x) gives the finite part; subtract 1−3a/u from the integrand at infinity and continue the subtracted power integrals. To check the evaluation, put v=u+a, k^2=1−a^2, D=v^2+k^2. An antiderivative of the integrand is

    sqrt(D)+(1−4a^2)/sqrt(D)+(3a−a^3/k^2)v/sqrt(D)
            −3a asinh(v/k).

At R->infinity subtract R−3a log R, and at u=0 use sqrt(D)=1 and asinh(a/k)=atanh(a); simplification gives (6).

The preceding positive-transform abscissa argument now implies that Phi has finite moments and is given by the actual integral in a neighborhood of z1. In particular, Phi'(z1)>0: F is nonnegative, even, continuous and not identically zero, so the derivative is 2 integral_0^infty x sinh(z1 x) F(x)dx>0. But the ratio at z1 and its logarithmic derivative are

    Phi(z1)=d h/(c b)>0,
    3 Phi'(z1)/Phi(z1) = J(h)/h−J(b)/b−1/(c b).               (7)

This last expression is strictly negative. Indeed

    J(a)/a=5−2/a−1/(1+a)−3 log(2/(1+a))

is strictly increasing for positive a, so the result is immediate if h<=b. If 0<b<h, use h^2=(1−b)/2<1/2 and c=(1−b^2)/2 to write (7) as

    −2/h−2b/(1−b^2)
      +[1/(1+b)−1/(1+h)]+3 log((1+h)/(1+b)).

The positive bracket plus logarithm is strictly less than 4h: the bracket is <=h and log((1+h)/(1+b))<h. Since 4h<2/h, the whole expression is negative. This contradicts the strictly positive derivative. Hence F cannot be nonnegative and M+<M, proving part 2.

This proof bypasses the geometric endpoint slope entirely. It applies even at small positive b if the strict real supercritical condition holds.

## Open frontier

The strict supercritical condition is sufficient for a gap, and there are open positive regimes near both symmetric angle endpoints. This leaves determination of the sharp symmetric phase boundary, including the critical equality case and possible additional gaps within the subcritical domain. No claim is made here about those cases. The proof does not depend on numerical discretization; all analytic constants are existential but uniform in neighborhoods of the two limiting angles. Exact angle certificates and potential improvements are natural next steps. The earlier unequal-radius theorem already settles all nonsymmetric lenses, including arbitrarily small radius asymmetry, so this positive result is specific to the symmetric family.

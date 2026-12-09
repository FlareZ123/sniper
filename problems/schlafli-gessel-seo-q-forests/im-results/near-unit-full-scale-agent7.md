# Near-unit lower scale on the full mixed range

Agent 7, issue #1169, 2026-12-01. Analytic companion; independent review and external priority pending.

## Statement

Use q=e^s>1, p=1/q, rho>-1, 0<K<=1+rho, z=(y-u)/v>=0, where u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v and K=x/v. The scaled moments are m_0=1 and m_n=K h_n for n>=1, where

    h_n=q^{n(n-1)} product_{j=1}^{n-1}(1+rho p^j+z p^n).

Write rho_+=max(rho,0).

**Theorem.** There are absolute constants c>0 and s_0>0 such that for every 0<s<s_0, every rho>-1 (with no upper restriction and no separation from -1), every physical K, and

    0<=z<=c(1+rho_+),

the sequence is Stieltjes and both naturally Gaussian-normalized Hankel operators are coercive. Explicit component bounds:
* Uniformly for -1<rho<=0, z<=10^(-10) suffices for all sufficiently small s, with no separation from -1; for -1<rho=-B<0 the stronger component bound z<=B(1-B)/9 also suffices.
* For every r>0 there is a uniform s_r>0 such that for rho>=r and z<=rho exp(-A)/100, where A=8+max(0,log(2/r)), positivity and coercivity hold for 0<s<s_r.
* The [constant-scale saddle theorem](near-unit-constant-scale-agent7.md) supplies z<=4/25 on |rho|<=10^(-10), uniformly for sufficiently small s.

Thus the near-unit upper obstruction of [Agent 25](near-unit-newton-obstruction-agent25.md) and this lower theorem have **matching order 1+rho_+**, uniformly for every rho>-1 whenever s(1+log(1+|rho|)) is below the upper theorem's absolute threshold. This covers the entire physical mixed-parameter range, including rho tending to -1 and growing positive rho in the joint subexponential regime. The first frontier and the maximal feasible z are between positive constant multiples of 1+rho_+ there. No connectedness beyond the entire proved initial interval, sharp constant, or original coefficientwise theorem is asserted.

The proof on the negative side uses an exact positive Hausdorff factor transfer. The positive side uses a different analytic interpolation, adapted from the telescoping identity of [Agent 23](mixed-positive-law-agent23.md): numerator zeros are harmless, and all denominator poles lie far left of the chosen contour. This avoids the problematic poles of the direct q-product interpolation at positive rho.

## 1. Negative rho: an exact Hausdorff transfer

For B in (0,1), z>=0, define the analytic ratio

    R(v)=product_{j>=0} (1+zv-B p^{j+1})/(1+(z-Bp^j)v).

For z<=B(1-B)/9, this converges analytically on a disk of radius strictly greater than 1. Indeed, factor the numerator as (1-Bp^{j+1})(1+b_j v) and denominator as (1-a_j v), with

    b=B/9, b_j=z/(1-Bp^{j+1})<=b,
    a_j=Bp^j-z.

All |a_j|,b_j are bounded strictly below 1. Each original ratio is 1+O(p^j) locally uniformly on a disk with radius >1 (choose the radius below the reciprocal of max |a_j|,b_j), giving convergence. The analytic logarithm equals the constant sum of log(1-Bp^{j+1}) plus sum_j [log(1+b_j v)-log(1-a_j v)]; convergence follows from b_j-z=O(p^j), a_j+z=O(p^j). Its coefficient for v^m, m>=1, is

    (1/m) sum_{j>=0} [a_j^m+(-1)^{m+1}b_j^m].

For odd m each term is nonnegative, because a_j<0 implies |a_j|<=z<=b_j. For even m>=2 we show the sum is positive. If p^j>=1/2 then a_j>=B/2-z>=(7/2)b, so the positive contribution per such j is at least ((7/2)^m-1)b^m. The number of these j is at least 1/(2(1-p)): their sum of p^j alone exceeds that quantity, by subtracting the geometric tail starting with the first p^j<1/2.

A negative term requires |a_j|<b_j, hence Bp^j=a_j+z<=2b, p^j<=2/9. In that case

    b_j-|a_j| <= (b_j-z)+|z-|a_j||
               <= b Bp^j+Bp^j <= (10/9) Bp^j.

The first bound uses b_j-z=b_j Bp^{j+1} and the second uses the reverse triangle inequality. By the mean value theorem,

    b_j^m-|a_j|^m <= m b^{m-1}(10/9) Bp^j = 10m b^m p^j.

The total negative contribution is therefore at most (20m/9)b^m/(1-p), since the geometric sum over p^j<=2/9 is at most (2/9)/(1-p). But ((7/2)^m-1)/2 > 20m/9 for every m>=2 (at m=2 directly, then the left grows by a factor at least 7/2 while the right grows by at most 3/2). This proves the claimed coefficient sign.

Consequently R(v)=sum_{k>=0} r_k v^k has all r_k>=0, and r_0=product_{j>=1}(1-Bp^j)>0. Its coefficient sum R(1)=(1+z)/(1+z-B) is finite. Thus (R(p^n))_{n>=0} is a positive Hausdorff moment sequence, the measure having weights r_k at p^k.

For n>=1, exact cancellation at v=p^n gives

    R(p^n)=product_{j=1}^{n-1}(1-Bp^j/(1+z p^n)),
    h_n(-B,z)=q^{n(n-1)}(1+z p^n)^{n-1} R(p^n).

At n=0 the same formula, with the first factor extended as (1+z)^(-1), gives (1+z-B)^(-1). The constant-scale theorem at rho=0 actually proves Stieltjes positivity and coercivity of this **extended** rho=0 sequence before adding the physical atom at zero. Since z<=B(1-B)/9<=1/36<4/25, multiply the two representing measures independently to obtain the extended negative-rho sequence. Add the nonnegative atom of mass 1/K-1/(1+z-B) after dividing the desired moments by K. Coercivity follows as well: in either shift the Hausdorff moment matrix is a sum of PSD rank-one matrices from the atoms p^k; its atom at 1 has weight r_0>0. Entrywise multiplying the extended normalized rho=0 matrix thus gives a form bounded below by r_0 times that matrix (Schur product theorem on every finite section). This proves the first component uniformly in B, since the base theorem's s threshold is uniform in z<=4/25.

The ratio transfer itself is valid for every p in (0,1), independently of the near-unit restriction: it applies whenever the extended rho=0 sequence is Stieltjes.

### Uniform transfer up to rho=-1

There is a simpler complementary factorization which removes any need for B bounded away from 0 or 1. Put epsilon=10^(-10) and assume 0<=z<=epsilon. For each B in (0,1) choose the least integer J>=0 with B'=Bp^J<=epsilon. The product defining R_B(v) factors exactly as

    R_B(v)=R_{B'}(v) product_{j=0}^{J-1}
             (1-Bp^{j+1}+zv)/(1-(Bp^j-z)v).

For j<J, Bp^j>epsilon>=z, hence 0<=Bp^j-z<1 and 1-Bp^{j+1}>0. Each finite ratio therefore has nonnegative Taylor coefficients, converges at v=1, and has strictly positive constant coefficient. The finite product is a positive Hausdorff factor at v=p^n, including n=0. By the same exact cancellations as above the extended moments at rho=-B equal those at rho=-B' multiplied by this Hausdorff factor. Since |rho'|=B'<=epsilon and z<=epsilon, the [constant-scale theorem](near-unit-constant-scale-agent7.md) proves the extended rho' sequence Stieltjes and coercive, with a threshold on s independent of B'. Multiplicative transfer and the atom at 1 of the finite Hausdorff factor give both positivity and coercivity at rho=-B. This also includes z=0 with the same finite J, and B'=B if J=0. The final physical atom correction is again nonnegative. Thus the bound z<=epsilon is uniform over the entire negative range, even when B tends to 1 jointly with s.

## 2. Positive rho: alternative analytic interpolation

Fix r>0 and assume rho>=r. Put

    L=max(0,log(2/r)), A=L+8, c_r=exp(-A)/100,
    0<=z<=c_r rho, 0<s<=1.

Then z exp(A)/rho<=1/100 and exp(-A)/rho<=exp(-8)/2<1/1000. On Re t>=-A define the analytic function

    M_s(t) = [(rho+1) exp(-t/2)/(rho+1+z exp(-t))]
             exp((t^2/2+t log rho)/s)
             product_{i>=1} (rho exp(si)+exp(t)+z)/
                              (rho exp(si)+1+z exp(-t)).       (1)

The product converges locally uniformly, because on each compact t set the factors differ from 1 by O(exp(-si)) for fixed s,rho,z. No denominator vanishes: z exp(A)/(rho exp(si)+1)<=exp(-si)/100. Numerator zeros may occur but are not singularities. The same assertions hold on a slightly larger half-plane.

At t=sn, n>=1 integer, use F(n,i)=rho q^i+q^n+z. For M>=n the product of the first M ratios in (1) is

    q^{nM} product_{i=1}^n F(n,i) /
               product_{i=M+1}^{M+n} F(n,i),

since rho q^i+1+z p^n=q^(-n)F(n,i+n). Taking M to infinity, the denominator is asymptotic to rho^n q^{nM+n(n+1)/2}. As F(n,n)=q^n(rho+1+z p^n), it follows that

    M_s(sn)=(rho+1) h_n, n>=1;
    M_s(0)=(rho+1)/(rho+1+z).                                (2)

The n=0 identity follows directly, all product ratios being 1 there. After proving positivity we divide the measure by rho+1 and add the nonnegative physical atom at zero.

For real t>=-A write

    M_s(t)=a(t) exp(Phi_s(t)/s),
    a(t)=(rho+1) exp(-t/2)/(rho+1+z exp(-t)),
    Phi_s(t)=t^2/2+t log rho+Psi_s(t),
    Psi_s(t)=s sum_{i>=1} log[(rho exp(si)+exp(t)+z)/
                              (rho exp(si)+1+z exp(-t))].

The logarithms also extend analytically to the local vertical strip |Im t|<=1/2, since there both numerator and denominator have positive real part; locally uniform convergence and differentiation hold there. Unlike (1), we do not need a global analytic logarithm of the numerator.

### Uniform bounds on the real phase

For real t>=-A,

    Psi_s'(t)=s sum_{i>=1} [
      exp(t)/(rho exp(si)+z+exp(t))+
      z exp(-t)/(rho exp(si)+1+z exp(-t))] >=0.

In particular, using s/(exp(s)-1)<=1,

    0<=Psi_s'(-A)<1/50,  Psi_s(-A)<=0.                       (3)

The last inequality follows by comparing numerator and denominator at negative t. Put B=(1+z exp(A))/rho<=exp(L). On the whole real half-line the numerator is at least rho exp(si), so

    Psi_s(t)>=-s sum_{i>=1} log(1+B exp(-si))
             >=-integral_0^infty log(1+B exp(-x)) dx
             >=-delta, delta=L^2/2+L+2.                     (4)

The right-endpoint sum is bounded by the integral of a decreasing function. For the final bound split the integral at L, bounding the integrand by L-x+log 2 below L and exp(L-x) above L.

### Global vertical Gaussian decay

For real t>=-A the numerator ratios of absolute values at t+iy versus t are at most 1, by the triangle inequality. For the denominator let w_i=z exp(-t)/(rho exp(si)+1), so 0<=w_i<=exp(-si)/100 and s sum_i w_i<=1/100. The logarithm of its modulus ratio (real denominator divided by complex) satisfies

    log((1+w_i)/|1+w_i exp(-iy)|)
         <= w_i y^2/[2(1-w_i)^2],

by the absolutely convergent log series and 1-cos(ky)<=k^2 y^2/2. Summing and combining with exp(-y^2/(2s)) from the Gaussian in (1), we have

    |M_s(t+iy)| <= 2 M_s(t) exp(-2 y^2/(5s)).                 (5)

The factor 2 bounds the amplitude ratio |a(t+iy)/a(t)|, since z exp(-t)/(rho+1)<=1/100. The same estimate without the factor 2 holds for the exponential phase alone (in the local log strip), hence Phi_s''(t)>=4/5 by taking the second-order expansion at y=0.

There is also a uniform upper bound for Phi_s'' and a uniform bound for its third derivative in |Im t|<=1/2, independent of rho>=r, z<=c_r rho, t>=-A and s<=1. Here are details, important because t may grow without bound. For the numerator put b_i=rho exp(si)+z, and u_i=exp(Re t)/b_i. Since b_i/(rho exp(si)) is between 1 and 2, the absolute second and third derivatives of log(b_i+exp(t)) are at most a constant times

    min(u_i,u_i^(-1)) <= 2 exp(-|Re t-log rho-si|).

This uses |1+u_i exp(iy)| >= (1+u_i)/2 in the local strip, and the explicit second derivative u/(1+u)^2 and third derivative u(1-u)/(1+u)^3. For every real v, s sum_{i>=1} exp(-|v-si|)<=2s/(1-exp(-s))<=4 by splitting the geometric sums at v/s. For the denominator log derivatives of orders two and three, the same formulas with exp(-t) instead of exp(t) give bounds by a constant times w_i, whose s-sum is <=1/100. This proves the uniform derivative bounds. Also the amplitude ratio tends uniformly to 1 as y tends to zero, directly from its formula and w_0=z exp(-t)/(rho+1)<=1/100.

## 3. Uniform signed saddle and reference Gaussian

Let f_s(xi) be the real signed inverse Mellin log-density defined by

    f_s(xi)=(1/(2pi s)) integral_R M_s(t+iy)
                              exp(-(t+iy)xi/s) dy,           (6)

with any real t>=-A. Analyticity and (5) show independence of t by rectangular contour shift (horizontal integrals tend to zero uniformly on each compact real t interval). Conjugation gives reality. As in the previous saddle theorem, t=-A gives integrability on the left and t>sn gives integrability of exp(n xi)f_s on the right, and Fourier inversion on t=sn gives exact moments M_s(sn) for all integers n>=0.

Put xi_s=Phi_s'(-A). The derivative Phi_s' is strictly increasing on [-A,infinity) and tends to infinity, by Phi_s''>=4/5 and Psi_s'>=0. For xi>=xi_s let t solve Phi_s'(t)=xi. Substitution y=sqrt(s)v in (6) and the uniform local third derivative bound prove

    f_s(xi)=a(t) exp((Phi_s(t)-t xi)/s)/sqrt(s)
               [1/sqrt(2pi Phi_s''(t))+o(1)],               (7)

uniformly over the full parameter and saddle range. Explicitly, on bounded v sets the Taylor exponent differs from -Phi_s''(t)v^2/2 by O(sqrt(s)|v|^3), and amplitude ratio tends uniformly to 1; the normalized integrands are bounded by 2 exp(-2v^2/5) by (5), and the comparison Gaussians have uniform tails and positive lower integrals by the second derivative bounds. Thus (7) gives a positive uniform lower prefactor for sufficiently small s depending only on r.

Use the reference lognormal log-density g_s of mean log rho-s/2 and variance s, whose moments are

    mu_n^0=rho^n exp(s n(n-1)/2).

At a saddle xi-log rho=t+Psi_s'(t)>=t. By (4),

    Phi_s(t)-t xi = t^2/2-t(xi-log rho)+Psi_s(t)
                   >= -(xi-log rho)^2/2-delta.

Also a(t)>=exp(-t/2)/(1+1/100)>=c exp(-(xi-log rho)/2). Since

    g_s(xi)=(2pi s)^(-1/2) exp(-(xi-log rho)^2/(2s)
                                    -(xi-log rho)/2-s/8),

(7) gives

    f_s(xi)>=c exp(-delta/s) g_s(xi), xi>=xi_s.               (8)

The lower prefactor is uniform even as rho grows without bound.

On the remaining left tail use contour t=-A and (5). The amplitude at -A is bounded by exp(A/2), independent of rho. Thus

    integral_{xi<xi_s} |f_s(xi)| dxi <= C_A sqrt(s) exp(-I_s/s),
    I_s=-Phi_s(-A)-A xi_s
        =A^2/2-Psi_s(-A)-A Psi_s'(-A)
        >=A^2/2-A/50,                                      (9)

where we used (3). Furthermore

    -A<=xi_s-log rho=-A+Psi_s'(-A)<-A+1/50.

Because A=L+8 and delta=L^2/2+L+2,

    I_s-delta>3,     (xi_s-log rho)^2/2>3.                  (10)

These margins are very conservative and uniform. The reference Gaussian left-tail mass is at most

    exp(-(xi_s-log rho)^2/(2s)-(xi_s-log rho)/2)

by tilting its moment generating function at the negative real t=xi_s-log rho. Its prefactor is at most exp(A/2).

## 4. Relative left-tail bound and Stieltjes conclusion

For shift sigma=0 or 1 and any finite coefficient vector u, define

    P_{sigma,u}(x)=sum_i u_i x^{i+sigma/2}/sqrt(mu^0_{2i+sigma}).

Its squared integral under g_s(exp-log variable) is exactly the Gaussian energy with G_{s/2}[i,j]=exp(-(s/2)(i-j)^2). For x/rho<=1/7 its evaluation vector is bounded componentwise by (x/rho)^i: the other factor is (x/rho)^{sigma/2} exp(-s(2i+sigma)(2i+sigma-1)/4)<=1. Applying the exact relative Gaussian evaluation inequality of [constant-scale theorem, Section 4](near-unit-constant-scale-agent7.md) with Gaussian parameter s/2 (and argument x/rho), we obtain

    |P_{sigma,u}(x)|^2 <= (49/48) exp(2/s) <u,G_{s/2}u>.

Throughout xi<xi_s, exp(xi)/rho<exp(-A+1/50)<1/7. Equations (9)-(10) and the reference Gaussian tail bound therefore show, relative to the reference Gaussian energy,

    integral_{xi<xi_s}|P(exp xi)|^2 g_s(xi) dxi
         <= C_A exp(-1/s) <u,G_{s/2}u>,
    integral_{xi<xi_s}|P(exp xi)|^2 |f_s(xi)| dxi
         <= C_A sqrt(s) exp(-delta/s-1/s) <u,G_{s/2}u>.

Using (8) on the complement, the full signed-density quadratic form is bounded below by

    (c/2) exp(-delta/s) <u,G_{s/2}u>

for all sufficiently small s, uniformly in rho>=r and z<=c_r rho. By exact moments (2),(6), this proves positivity of both full Hankel forms for M_s(sn), hence Stieltjes by the classical criterion. Divide by rho+1 and add the atom of mass 1/K-1/(rho+1+z)>=0 to the extended h_n, obtaining the physical moments up to the factor K.

### Coercivity in the natural stronger normalization

The reference Gaussian here has half the log variance of the full Gaussian normalization. The previous relative lower bound by itself is not a uniform gap in the stronger normalization, but it excludes a kernel there. Indeed for fixed s,rho,z,K define B_sigma[i,j]=exp(-s(i-j)^2)L_{sigma+i+j}, with L_n=product_{j<n}(1+rho p^j+z p^n) for n>=1 and L_0=1/K. The proved form bound, after diagonal congruence, is

    B_sigma >= c_s D G_{s/2} D,

where c_s>0 (allowed to depend on rho), and D has diagonal sqrt(mu^0_{2i+sigma}/q^{(2i+sigma)(2i+sigma-1)}). This diagonal is bounded and injective on the square-summable space for each fixed s,rho; its Gaussian quadratic decay dominates the geometric rho factor. Both operators are bounded, so the inequality extends from finite vectors to all square-summable vectors. As G_{s/2} is strictly coercive by its exact Gaussian factor, no nonzero vector can belong to ker B_sigma.

Finally L_n tends to lambda=product_{j>=1}(1+rho p^j)>0: the baseline product converges and the perturbative multiplicative ratio tends to 1 since n z p^n tends to zero (rho>0). The analogous statement holds for negative rho by 1+rho>0. Thus B_sigma=lambda G_s+E with E compact: outside a finite head square all i+j are large and |L_{sigma+i+j}-lambda| is arbitrarily small, and summable Gaussian rows control the remainder norm. Since lambda G_s is coercive, B_sigma is a selfadjoint Fredholm operator, and positivity plus trivial kernel implies invertibility with a strictly positive lower bound. This proves the asserted natural coercivity. No uniform gap in rho or s is claimed.

## 5. Combine the bands

Take epsilon=10^(-10). On the entire negative range use z<=epsilon by the finite factor transfer in Section 1. On 0<=rho<=epsilon use z<=4/25 from the prior constant-scale theorem. For rho>=epsilon the positive theorem with r=epsilon supplies z<=c_epsilon rho, and rho/(1+rho)>=epsilon/(1+epsilon). Thus it is enough to take the absolute constant

    c=min(epsilon,
          (4/25)/(1+epsilon),
          c_epsilon epsilon/(1+epsilon)).

Use the smaller of the two s thresholds, for the rho=0 band and the positive-rho theorem with r=epsilon. The negative transfer requires no additional restriction on s. This proves the full statement.

All proofs are analytic; only the earlier constant-scale theorem depends on its separately replayable exact contour certificate. The constants above are intentionally conservative. The principal improvement is removal of both the small mixed-parameter restriction and upper-rho restriction, and even of separation from rho=-1, giving a matching scale throughout the near-unit joint regime under the upper theorem's condition. Further work: quantitative optimization, actual connectedness, and the sharp limiting frontier. Independent review and external priority pending; no original-problem count increment.

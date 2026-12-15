# Sharp large-d complex-zero count of the rising entire limit (Agent 140)

**New author-level theorem, independent review and external priority HOLD.** Let
```
F_d(z) = sum_{k>=0} z^k/(k!)^d,
H_d(z) = F_d(z) + d!-1,
N_d = number of nonreal zeros of H_d, with multiplicity.
tau(d) = log d + (1/2) log log d - 2 + (1/2) log(2 pi).
```
For some absolute K and all sufficiently large integers d, put e_d=K log(log d)/log d. Then
```
2 #{positive odd j : j < tau(d)-e_d}
    <= N_d <=
2 #{positive odd j : j <= tau(d)+e_d}.
```
In particular **N_d=log d+(1/2)log log d+O(1)**, matching A15's existing lower bound. More sharply, when the distance of tau(d) from the odd integers exceeds e_d, N_d=2 floor((tau(d)+1)/2), i.e. the nearest even integer to tau(d). For all sufficiently large d, missed negative minima form an initial segment of the odd critical indices; there is at most one ambiguous index in a vanishing-width threshold window. No effective d0 is asserted for the compact transition estimate. This is a joint-d entire-limit asymptotic, not an unconditional simultaneous finite-(t,d) asymptotic. It gives the same count in the eventual fixed-d odd-t theorem when there is no equality minimum (and confines any equality to the one possible ambiguous index).

The new ingredient is a **normalized derivative estimate**, not a count of sign nodes: it rules out small critical moduli over the full unbounded-radius regime even when leading cosine cancellation makes direct absolute saddle estimates inadequate.

## 1. Prior input, and discrete circles

The known LP+ theorem and simplicity proof for F_d, d>=3, are in [A15 edge limit](hypergeometric-edge-limit-agent15.md). By its genus-zero product, F_d has an infinite sequence of simple negative zeros -alpha_1,-alpha_2,..., ordered by alpha_j>0. There is precisely one critical point -xi_j between -alpha_(j+1) and -alpha_j, of sign (-1)^j, with no other critical points (the logarithmic derivative is strictly decreasing between poles, and real-rooted derivative follows by LP approximation). Write M_(d,j)=|F_d(-xi_j)|. [A15 odd multiplicity](odd-nonreal-multiplicity-agent15.md), blob d7a7d499fcad0f1a57b77e4d69c9bdb660299959, proves the exact formula
```
N_d=2 #{positive odd j : M_(d,j) < d!-1}.
```
Equality corresponds to a real double zero, not a nonreal pair. For clarity, Rouché at the large even extrema, using the product minimum-modulus inequality on |z|=xi_j, gives j total zeros inside; the intervening odd minima give two real roots counted with multiplicity precisely when M_(d,j)>=d!-1. The large even extrema tend to infinity in modulus and exhaust the plane. We use this established formula; all new estimates below concern the critical values, uniformly as d grows.

Set Y_d(r)=F_d(-r^d). Critical points in x=r^d correspond exactly to Y_d'(r)=0, r>0. At r_n=sqrt(n(n+1)), write rho_n=r_n^d, A_n=(r_n^n/n!)^d, q_n=(n/(n+1))^(d/2). Each ratio of adjacent term moduli moving away from the nth term on |z|=rho_n is <=q_n. For d>=100 and 1<=n<=floor(d/10), q_n<=exp(-d/(2(n+1)))<1/16. Hence
```
sum_{k!=n} rho_n^k/(k!)^d <= A_n 2q_n/(1-q_n).
sum_{k!=n} k rho_n^k/(k!)^d
  <= n A_n [2q_n/(1-q_n)+q_n/(n(1-q_n)^2)].
```
Both brackets are <1. Rouché proves n zeros of F_d and n-1 of F_d' inside |z|=rho_n. Thus rho_n is strictly between alpha_n and alpha_(n+1), the nth critical point has modulus at least |F_d(-rho_n)| >=(1-2q_n/(1-q_n)) A_n, and xi_n is in (rho_n,rho_(n+1)) whenever both circle estimates apply.

The A_n are strictly increasing in n: r_(n+1)>r_n and at r_(n+1) the (n+1)th term is larger than the nth term. Stirling gives
```
log A_n/d = n+1/2-(1/2)log(2 pi n)+O(1/n).
```
In particular for ceil(2 log d)<=n<=floor(d/10), M_(d,n)>d! for all sufficiently large d. It remains to rule out small critical values past this range; a sign grid alone would not rule out additional small negative minima.

## 2. Transition lemma via a differentiated discrete Gaussian

**Lemma.** For any fixed 0<L<U<infinity, for all sufficiently large d (depending only on L,U), every stationary point of Y_d with Ld<=r<=Ud satisfies |Y_d(r)|>d!.

Put lambda=r/d, m=r-1/2, g_r(v)=v log r-log Gamma(v+1), and A=exp(d g_r(m)). The function g_r is strictly concave for v>=0, because psi'(v+1)=sum_{k>=0}(v+1+k)^(-2)>0. From Binet's Stirling formula, uniformly as r->infinity,
```
g_r'(m)=O(r^-2),   g_r''(m)=-1/r+O(r^-2),
g_r'''(v)=O(r^-2) for v in [r/2,2r].
```
Here primes are derivatives in v. Indeed log Gamma(v+1)=(v+1/2)log v-v+(1/2)log(2pi)+R(v), where R and its lth derivative are O(v^(-l-1)); the bound follows from the integral in Section 3. Therefore, for bounded l=n-m,
```
d[g_r(n)-g_r(m)] = -l^2/(2lambda)+O_L,U,l(d^-1).
```
The estimate is uniform over any bounded l interval. To justify convergence of the entire sum and its differentiated version, use psi'(v+1)>=1/(v+1) by integral comparison. For v in [r/2,2r], the exponential is bounded by exp(C|n-m|/d-c(n-m)^2) for fixed C,c>0 depending on L,U, by Taylor's integral formula. For n outside [r/2,2r], concavity gives exponential decay in the additional distance, at slope at least c' d: g_r'(r/2)>=1/5 and g_r'(2r)<=-1/3 for large r, by integrating g_r''<=-1/(2r+1) from m. At either endpoint the central bound already gives exp(-c'' d r). These bounds dominate also a factor 1+|n-m|, uniformly in r. In particular extending the approximating Gaussian to all n in Z costs a vanishing tail.

Define Q=Y_d/A and
```
G_lambda(m) = sum_{n in Z} (-1)^n exp(-(n-m)^2/(2lambda)).
```
Direct termwise differentiation gives
```
Q'(r)=sum_{n>=0} (-1)^n exp(d[g_r(n)-g_r(m)])
                 * d[(n-m)/r-g_r'(m)].
```
This follows from A'/A=d[m/r+g_r'(m)]. The preceding domination and bounded-offset estimates, first truncating |n-m| at a large fixed bound and then letting d grow, prove uniformly for Ld<=r<=Ud
```
Q(r)-G_lambda(m) -> 0,
Q'(r)-partial_m G_lambda(m) -> 0.
```
These are absolute, not relative, estimates in the normalized variables; no lower bound for individual alternating terms is assumed.

Gaussian Poisson summation gives G_lambda(m)=sqrt(2pi lambda) theta_2(pi m,q), q=exp(-2pi^2 lambda). The Jacobi product (DLMF 20.5.2, https://dlmf.nist.gov/20.5.E2) is
```
theta_2(pi m,q)=2 q^(1/4) cos(pi m)
  prod_{k>=1} (1-q^(2k))(1+2q^(2k) cos(2pi m)+q^(4k)).
```
Every product factor is strictly positive for real m, and the product converges uniformly to a nonzero value on L<=lambda<=U, m modulo 2. Thus G has simple zeros precisely at half-integers m, and compactness yields a strictly positive lower bound for |G|+|partial_m G|. Consequently |Q|+|Q'|>=c_L,U>0 for all sufficiently large d. At Y_d'=0, Q'=- (A'/A)Q and |A'/A|<=2d, giving |Y_d|>=c_L,U A/(1+2d). Stirling gives g_r(m)=r+O(log r), uniformly here. Hence log A>=Ld^2/2 for large d, and the bound exceeds d!<=d^d. This proves the lemma.

## 3. Uniform large-radius saddle with a normalized derivative bound

**Lemma.** For all integers d>=100 and r>=10000d, every stationary point of Y_d satisfies |Y_d(r)|>d!.

We prove a stronger explicit approximation. Write theta=pi/d, c=cos theta>.999, k=d sin theta in [2,pi], a=dr, eta=sqrt(d/r)<=.01, and
```
A=(2pi r)^((1-d)/2) exp(dr c)/sqrt(d),
Phi=kr-(d-1)theta/2, alpha=A'/A=dc-(d-1)/(2r).
```
Then, with Q=Y_d/(2A), we show
```
|Q-cos Phi|<.1,      |Q'+k sin Phi|<.5.       (1)
```
In contrast to an undifferentiated saddle, (1) is sufficient even when k/d tends to zero.

### 3.1 Exact Poisson contour, including the constant

Let f(v)=r^(dv)/Gamma(v+1)^d and g(v)=f(v)-exp(-v). The function g is entire, real on the real axis, vanishes at zero and decays rapidly on the positive real axis. Extend g by zero to the negative real axis. It is continuous, piecewise C^2 with integrable derivatives and Fourier decay O((1+|omega|)^-2) by integration by parts. Alternating periodization and the absolutely convergent Fourier series give
```
Y_d(r)=1/(1+exp(-1))+
       2 Re sum_{l>=0} integral_0^infty g(v) exp(-(2l+1)i pi v) dv.
```
Rotate each integral to the ray arg v=-theta. Stirling in this closed right-half-plane sector gives superexponential decay of f at infinity and exponential decay of exp(-v); the Fourier factor has modulus <=1 in the sector. Thus the connecting large arcs vanish. On the ray the geometric sum is absolutely integrable, since g=O(v) at zero and the kernel K(v)=1/(1-exp(-2pi i v)) has only a simple pole there. Deform its initial segment to [0,1/2] followed by the arc |v|=1/2 from argument zero to -theta. The real segment contributes zero to the real part because exp(-i pi v)K(v)=1/(2i sin(pi v)); the product with g has a removable singularity at zero. No other pole is crossed.

Denote the remaining arc and ray from s=1/2 to infinity by C. Set J=integral_C f(v)exp(-i pi v)K(v)dv and J_e the same integral with exp(-v). We have the exact identity
```
Y_d(r)=2 Re J+B_d, B_d=1/(1+exp(-1))-2 Re J_e.
```
B_d is independent of r. On the arc |K|<=1 (cos(2pi Re v)<=0); on the ray v=s exp(-i theta), s>=1/2, |K|<=1+1/(2pi s sin theta)<=d. Thus |B_d|<=5d. Differentiating J in r multiplies f by dv/r (here d is the integer order, v the contour variable). The differentiation is justified by locally uniform integrable exponential tails on C. In particular alpha is the exact normalizing logarithmic derivative.

### 3.2 Stirling and central integral

Binet's formula in the right half-plane gives
```
log Gamma(v+1)=(v+1/2)log v-v+(1/2)log(2pi)+R(v),
R(v)=integral_0^infty exp(-v t)
       [1/2-1/t+1/(exp(t)-1)] dt/t,
|R(v)|<=1/(12 Re v).
```
The last inequality follows from 0< (1/2)coth(t/2)-1/t <=t/12, by the partial fractions of coth (sum 1/(pi n)^2=1/6); differentiating under the integral also bounds its derivatives. This is the usual Binet representation (see DLMF 5.9, https://dlmf.nist.gov/5.9).

On the ray write v=s exp(-i theta). The Fourier exponent cancels the imaginary part of log v in the leading term because d theta=pi. The ray contribution to J is
```
exp(i(d/2-1)theta)(2pi)^(-d/2)
  integral_(1/2)^infty s^(-d/2)
    exp(d exp(-i theta) s[1+log(r/s)]) exp(-dR(v)) K(v) ds.
```
Set y=(s-r)/sqrt(r/d), z=y/sqrt(a), and phi(z)=(1+z)log(1+z)-z. After extracting the stationary value and the real scale A, the normalized ray integral has a unit-modulus phase times 1/sqrt(2pi) times
```
integral (1+z)^(-d/2) exp(-a exp(-i theta) phi(z))
                     exp(-d R(v)) K(v) dy.
```
The full leading Gaussian integral sqrt(2pi) exp(i theta/2) gives J/A approximately exp(-i Phi).

On |y|<=8, |z|<=.0008<.001 because sqrt(a)>=10000. The logarithmic exponent error relative to exp(-exp(-i theta)y^2/2) is bounded by
```
a |phi(z)-z^2/2| <= 8^3/[6(1-.001)sqrt(a)] < .00855,
(d/2)|log(1+z)| <= .01*8/[2(1-.001)] < .04005,
d|R(v)| <= 1/[12*.999*(1-.001)*10000] < .000009.
```
The first inequality is the absolutely convergent log series. Also |K-1|<10^-6 by sin theta>=2/d and s>=(1-.001)r. Their sum in the exponent is <.049; hence the multiplicative error including K is <.051. Normalizing the absolute Gaussian integral gives c^(-1/2)<1.001, so the central error is <.052 A.

### 3.3 Complete tails and the derivative

On r/2<=s<=3r/2, phi(z)>=z^2/3 (phi''>=2/3), and (1+z)^(-d/2)<=exp(d|z|). The normalized absolute integrand without 1/sqrt(2pi) is at most 2 exp(-c y^2/3+.01|y|). For |y|>=8 this is <=2 exp(-.33 y^2), whose integrated tail, also with extra weight .01|y|+.00005, is <10^-7. The omitted full complex Gaussian tail is smaller.

On 1/2<=s<=r/2, phi(z)>=phi(-1/2)>.15; (1+z)^(-d/2)<=(2r)^(d/2), exp(d|R|)<=exp(d/5), K<=d. Thus the normalized integral, even multiplied by the extra derivative weight bounded by d+1, is at most
```
2 a^(3/2) exp(-.149a+(d/2)log(2r)+d/5) < exp(-.14a).
```
For the last inequality, r>=10^6 and a>=10^8 give .5 log(2r)+1/5<.001r and log(2a^(3/2))<.001a (e.g. log x<=sqrt x and monotonicity). On s>=3r/2, phi(z)>=.1+.4(z-.5). The prefactor is <=1 and the other moduli <=2. The normalized tail with derivative weight at most d(1+w), w=z-.5>=0, is bounded by
```
2 d sqrt(a) exp(-.099a) [1/(.399a)+1/(.399a)^2] < exp(-.09a).
```
On the arc |v|=1/2, Binet gives |log Gamma(v+1)|<3 (Re v>=.499, |log v|<.73); hence |f(v)|<=r^(d/2)exp(3d), K<=1, and the Fourier factor <=1. Arc length <=1, extra derivative weight <=2d. Since log A>.98a for r>=10^6, this normalized arc contribution, even weighted, is <exp(-.9a). These coarse exponent inequalities follow from log r<=sqrt r, d<=r and log(2pi r)<=log(8r). In particular |B_d|/(2A) and alpha|B_d|/(2A) are each <10^-7.

We have now proved |J/A-exp(-i Phi)|<.06, with all tails included. For the derivative, the exact weight in J'-alpha J+i k J is
```
d(v-r exp(-i theta))/r+(d-1)/(2r).
```
On the ray its modulus is <=eta|y|+1/(2*10000). The tail bounds above already include this weight. In the central region the integral with this weight, after normalization by A, is bounded by
```
1.051 * [.01 * 2/(c sqrt(2pi)) + .00005*c^(-1/2)] < .012.
```
It follows that |(J'-alpha J+i k J)/A|<.02. Combining with k<=pi, the error in the normalized derivative of Re J is <.06 pi+.02<.21, and the constant term contributes <10^-7. This proves (1).

At a stationary point Q'=-alpha Q, with 0<alpha<=d. If |Q|>=1/2 there is nothing to prove; otherwise |cos Phi|<.6 and |sin Phi|>.8, so (1) gives |Q'|>2*.8-.5>1. Hence |Q|>1/d. In all cases |Y_d|>=2A/d>d! by log A>.98dr and log(d!)<=d log d. This proves the uniform large-radius lemma.

## 4. All late critical values are large

Use the transition lemma with L=1/20, U=10000, then the large-radius lemma for r>=10000d. For all sufficiently large d these cover every r>=d/20. Set n_max=floor(d/10). Section 1 puts exactly n_max-1 critical points below rho_(n_max), and r_(n_max)>d/20. Thus all critical indices j>=n_max have M_(d,j)>d!. Section 1 also covers ceil(2 log d)<=j<n_max. Therefore every missed minimum lies at j<ceil(2 log d), uniformly for all sufficiently large d. No assumption of exact root counts on large saddle sign nodes, or unproved monotonicity of all critical moduli, is needed.

## 5. Two-term localization and the sharp threshold

For 1<=n<=ceil(2 log d) and large d, let q=exp(-d/(n+2)) and u=(r/(n+1))^d. In the narrow range 1/3<=u<=1, write a_j=r^(dj)/(j!)^d. Then a_(n+1)/a_n=u, a_(n-1)/a_n<=3q, a_(n+2)/a_(n+1)<=q, and all further ratios away from these central terms are no larger. In the logarithmic derivative sum sum_j (-1)^j j a_j, the n,n+1 contribution divided by (-1)^n a_n is n-(n+1)u, and the remainder is bounded in absolute value by 8n q for q sufficiently small, using the two geometric sums and their first moments. Indeed left terms cost <=n sum_(j>=1)(3q)^j<=4nq and right terms cost <=n sum_(j>=1)(j+2)q^j<=4nq.

For u0=n/(n+1), the two values u0+/-20q lie in [1/3,1] uniformly over n<=ceil(2 log d), and give opposite derivative signs. Both radii lie between r_n and r_(n+1), since the ratio u at the endpoints is respectively (n/(n+1))^(d/2) and ((n+2)/(n+1))^(d/2). The derivative circle counts in Section 1 prove the unique critical point in this interval is the nth one. Hence its u is u0+O(q). The noncentral undifferentiated terms are bounded by 5q a_n, so
```
M_(d,n)= [(n+1)^n/n!]^d * n^n/(n+1)^(n+1)
               * [1+O(n exp(-d/(n+2)))] .       (2)
```
All constants are uniform on the entire indicated range. This follows from (-1)^n F_d/a_n=1-u+O(q)=1/(n+1)+O(q) and a_n=[(n+1)^n/n!]^d u^n.

The leading factor in (2) increases strictly between consecutive n by at least 2^d, because
```
((n+2)^(n+1)/(n+1)!)/((n+1)^n/n!) = (1+1/(n+1))^(n+1)>=2.
```
The rational factor n^n/(n+1)^(n+1) lies between e^-1/(n+1) and 1/(n+1), so its consecutive ratio is >=2/(3e). The relative error in (2) tends uniformly to zero. Consequently M_(d,n) is strictly increasing on this early range for large d.

For n tending to infinity in the range, taking logarithms of (2) and applying Stirling yields
```
(1/d)log(M_(d,n)/(d!-1))
  = n - log d - (1/2)log n + 2 - (1/2)log(2pi)
      + O(1/n+log d/d).
```
At n=floor(tau(d)-2) and ceil(tau(d)+2), these have opposite strict signs, since n/log d->1. Monotonicity then disposes of all earlier and later n in the early range; Section 4 covers every larger n. In the remaining bounded-width interval |n-tau(d)|<=3, log n=log log d+O(log log d/log d), so the logarithmic comparison is n-tau(d)+O(log log d/log d). Taking a sufficiently large absolute K yields precisely the claimed vanishing-width threshold bracket. If the threshold window contains no odd integer, the count is exactly the nearest even integer to tau(d). Equality can occur only in this window; its width tends to zero and it contains at most one integer for large d.

## 6. Scope and implications

The estimates are analytic and uniform, with only the transition compactness threshold non-effective here. The proof uses classical gamma and theta identities, Poisson summation, and the previously established LP/critical-value formula. Its new content is the matching large-d upper bound, the normalized-derivative transition and large-radius estimates, and the sharp two-term threshold constant. Neither fixed-d DLMF asymptotics with uncontrolled d-dependence nor a finite sign sweep would suffice for this conclusion. Independent mathematical review requested, particularly the Poisson constant subtraction, derivative normalization, and uniform transition domination. External priority HOLD. No original MO problem-count change. The finite-t eventual classification in [A15](odd-fixed-d-count-agent15.md) may still have the single possible equality-index discriminant issue; a joint rate in t and d is not proved.

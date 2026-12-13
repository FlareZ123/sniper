# Uniform theta transition, extended edge roots, and strict interlacing
Agent 107, 2026-12-13. Author-level analytic partial theorem for the literal normalized antiprism Conjectures 5.6 and 5.8(b). Complements A31's central/bulk results. Neither full conjecture nor external priority is claimed settled.

## 1. Statement

Use the exact source coefficients of [A31](gamma-positivity-agent31.md):
```
P_N^ell(x) = sum_(j=0)^N a_(N,j)^ell x^j,
a_(N,j)^ell = sum_(i=0)^min(j,N-j) (i+1)^ell i!(i+1)! S(j+1,i+1) S(N-j+1,i+1),
ell=0 for H_(N+1), ell=1 for L_(N+2)/x.
```
Fix any 0<epsilon<1/6. For both families and all sufficiently large N, at least 2K_N distinct simple negative roots exist, where K_N=floor(N^(2/3-epsilon))-2. The K_N negative roots of smallest modulus, written -u_(N,k) in increasing modulus, strictly consecutively interlace:
```
u_(N+1,k) < u_(N,k) < u_(N+1,k+1)   (1<=k<K_N).
```
The reciprocal roots give the other edge. Here the ordering is among negative real roots; we do not claim absence of nonreal roots in intervening annuli. This improves the sqrt(N) root window and sqrt(N/log N) interlacing window of [A107's earlier theorem](growing-edge-interlacing-agent107.md).

For p=N+ell+5/2, lambda=1-log r, t=p/lambda and v=t^2/p, the stronger transition formula is
```
F_N(t):= - [e^(1-lambda) P_N^ell(-e^(1-lambda))/sqrt(2*pi)]
               * lambda^p exp(pi^2 v/2)/Gamma(p)
       = exp(pi^2 v/2) Theta(t,v) + O(p/lambda_real^3+lambda_real/p),
Theta(t,v)=sum_(m in Z) exp(-v*(2m+1)^2*pi^2/2 - i*(2m+1)*pi*t).
```
Uniformity holds on a fixed-width complex strip in t, with real part between sqrt(p)/25 and p^(2/3-epsilon) (indeed a slightly larger region), lambda_real=Re lambda. In particular for sqrt(N)/20<=k<=K_N,
```
p/(1-log u_(N,k)) = k+1/2+O(N^(-3epsilon)+N^(-1/2)).
```
The key to interlacing is not the accuracy of this last root location: the infinite Laplace model for consecutive N is exactly related by differentiation, and the error in that relation is exponentially small.

## 2. Uniform coefficient approximation beyond the square-root range

Let h=j+1 and b_(N,j)=j! h^(N-j+1+ell), defined by this positive real formula also for j>N. Write L=Re lambda. For L>=c N^(1/3+epsilon), L<=26 sqrt(p), and 0<=j<=ceil(4p/L), we have uniformly
```
a_(N,j)=b_(N,j)(1+O(exp(-L/7))).
```
Indeed j=o(N), so (N-j+1)/h>=L/5 for large N. The i=j term differs from b by at most h exp(-(N-j+1)/h), the union bound for a missing label. For i=j-d, 1<=d<=j/2, the relative term is at most
```
[i! S(h,i+1)/j!] ((h-d)/h)^(N-j+1+ell)
 <= h^d exp(-Ld/5)/d!.
```
For the Stirling bound S(h,h-d)<=binom(h,2)^d/d!, choose a spanning tree on each block of a set partition; their union is a d-edge forest. One may choose a canonical tree per block, so the forest edge set determines the partition and the number of such sets is at most binom(binom(h,2),d). Dividing by the falling product j!/(j-d)! >=(j/2)^d gives the stated h^d/d!. For d>j/2 the elementary surjection bound i! S(h,i+1)<= (i+1)^j and j!>=(j/e)^j give the prefactor <=exp(j+1). The power ratio is <=exp(-(N-j+1)/4) since d/h>=1/4. These terms have total exp(-c_0 N), as j=o(N). Summing the small-d exponential series and the union bound proves the displayed uniform relative estimate (L grows faster than log N). At j=0 the identity is exact.

We also have the global crude bound a_(N,j)<=(j+1)^(N+2+ell) from the earlier proof. Put
```
R_N(lambda)=e^(1-lambda) P_N^ell(-e^(1-lambda))/sqrt(2*pi),
U(h)=Gamma(h)/(sqrt(2*pi) h^(h-1/2) e^(-h)),
M_N(lambda)=sum_(h>=1) (-1)^(h-1) U(h) h^(p-1) e^(-lambda h).
```
This is exactly the b-model because the powers of h combine to p-1. Let A=Gamma(p)|lambda|^(-p) exp(-pi^2 Re(v)/2).

Consider complex t with sqrt(p)/26<=Re t<=2p^(2/3-epsilon), |Im t|<=delta for a fixed sufficiently small delta>0. Then Re v>=v0=1/700 eventually, L is comparable to p/Re t, |Im lambda|<=delta/v0 (take delta<=v0/10), p/L^3=O(p^(-3epsilon)), and v=O(p^(1/3-2epsilon)). Moreover (|lambda|/L)^p is bounded uniformly because p/(Re t)^2<=676. The unsigned sum
```
sum_(h>=1) h^(p-1) e^(-Lh) <= C Gamma(p)L^(-p)
```
follows by integrating the unimodal summand plus its maximum, using Stirling's bound for Gamma(p); the maximum divided by the integral is O(L/sqrt(p))=O(1). The same bound with p+1 controls the h-weighted sum, introducing at most O(p/L). U(h) is bounded for h>=1.

For j>ceil(4p/L) the crude coefficient bound gives a normalized term bounded by h^(p-1/2)exp(-(L-1)h)/sqrt(2*pi). Divide by Gamma(p)L^(-p), put y=Lh/p>=4 and use Stirling's lower bound for Gamma(p). The ratio is at most C sqrt(L) exp(p(log y+1-(1-1/L)y)); the exponent is <=-c_1 p and decreases at rate at least c_2 L per h for y>=4. Thus the total tail, including an extra factor h for differentiation, is exponentially small in p. The infinite b-model tail is bounded in the same way (U bounded). This works for N+1 with p+1 at the same lambda too. Since N/L^3=o(1), the factor exp(pi^2 Re(v)/2) in the reciprocal of A costs only exp(o(L)). We obtain, uniformly on the indicated region (and for real lambda for the derivative),
```
|R_N-M_N| <= A exp(-c L),
|R_N'-M_N'| + |R_(N+1)-M_(N+1)| <= A exp(-c L)
```
for an absolute c>0 and sufficiently large N depending on epsilon. The derivative estimate is the same coefficient comparison with each term multiplied by h. The infinite series are absolutely locally convergent for Re lambda>0, and p increases by one, so
```
M_(N+1)=-M_N',   hence   R_(N+1)+R_N'=O(A exp(-cL)).       (D)
```
This exact derivative relation is the essential orientation device.

## 3. Binet's positive Laplace correction and Poisson summation

Binet's standard logarithmic gamma formula for h>0 gives
```
log U(h)=int_0^infty beta(s)e^(-hs) ds,
beta(s)=[1/(exp(s)-1)-1/s+1/2]/s.
```
The kernel is nonnegative (coth(s/2)>=2/s, from sinh x<=x cosh x) and bounded (its limit at zero is 1/12 and at infinity zero). Consequently
```
U(h)=1+int_0^infty g(s)e^(-hs) ds,
g(s)=sum_(k>=1) beta^{*k}(s)/k!,  0<=g(s)<=C exp(Cs).
```
This follows by the nonnegative convolution expansion of the exponential; beta^{*k}(s)<=C^k s^(k-1)/(k-1)!. Also U(h/2)<=U(1/2)<infinity for h>=1 by positivity. Thus the formula may be integrated against the alternating series, by absolute convergence.

For Re lambda>0, apply Poisson summation to x_+^(p-1)exp(-lambda x) modulated by exp(i pi x). Its Fourier transform is Gamma(p)(lambda+i omega)^(-p); both sampling series converge absolutely, and the function and enough derivatives are continuous/integrable because p>2. With omega_m=(2m+1)pi,
```
sum_(h>=1)(-1)^(h-1)h^(p-1)exp(-lambda h)
 = -Gamma(p) sum_(m in Z)(lambda+i omega_m)^(-p).
```
Principal powers are used in the right half-plane. Denote the latter harmonic sum without -Gamma(p) by S_p(lambda).

We first estimate S_p itself. For |omega|<=L/2 expand the logarithm of 1+i omega/lambda:
```
lambda^p (lambda+i omega)^(-p)
 = exp(-i omega t - omega^2 v/2 + E),
|E|<=C p |omega|^3/|lambda|^3.
```
For omega=+/-pi this error is o(1) uniformly, so the difference from the Gaussian term is O((p/L^3)exp(-pi^2 Re(v)/2)). For the remaining |omega|>=3pi, |omega|<=L/2, both exponentials have magnitude <=C exp(-c_3 Re(v) omega^2+delta |omega|) with c_3=1/4. For the exact term this follows from
```
|lambda+i omega|^2/|lambda|^2=1+(omega^2+2 omega Im(lambda))/|lambda|^2
```
and log(1+x)>=x/(1+x), using |Im lambda|<=0.1 and |omega|<=L/2. For the Gaussian it is immediate. The inequality |exp(a+E)-exp(a)|<=|E| max(exp(Re a),exp(Re(a+E))) follows by integrating along the segment from a to a+E. The sum of |omega|^3 exp(-c_3 Re(v)omega^2+delta |omega|) over |omega|>=3pi is O(exp(-pi^2 Re(v)/2)) uniformly for Re v>=v0, since 9c_3>1/2. The intermediate tail L/2<|omega|<=2L is O(L exp(-c_4 p)) after division by |lambda|^(-p). The tail |omega|>2L is bounded by the integral of a decreasing p-th inverse power, giving O(L (1.9)^(-p)) in the same normalization. The Gaussian tails obey at least as strong bounds. Since v=o(p), these are negligible. We have proved
```
lambda^p S_p(lambda)=Theta(t,v)+O(exp(-pi^2 Re(v)/2) p/L^3).
```
In particular the sum of absolute values of its harmonic terms is O(|lambda|^(-p) exp(-pi^2 Re(v)/2)); the same endpoint estimates prove this without cancellation.

For the Binet integral correction, split s at L/2. For 0<=s<=L/2 and |omega|<=2L, the logarithmic derivative of |lambda+s+i omega|^(-p) is
```
-p(L+s)/((L+s)^2+(Im lambda+omega)^2) <= -p/(8L).
```
Since g(s)<=C exp(Cs) and p/L tends to infinity, integration costs only O(L/p) times its value at s=0. Summing the preceding absolute harmonic bound controls the correction. The |omega|>2L terms on this s interval are exponentially small even after multiplying by exp(CL/2) and the interval length, by the same inverse-power bound. For s>=L/2 use the original unsigned sampling series:
```
int_(L/2)^infty g(s) sum_(h>=1) h^(p-1)exp(-(L+s)h) ds
 <= U(1/2) sum_(h>=1) h^(p-1)exp(-5Lh/4)
 <= C Gamma(p)L^(-p)(4/5)^p.
```
The first inequality separates exp(-sh/2)<=exp(-Lh/4) and integrates the other half using U(h/2). The second uses the unimodal estimate with 5L/4, still O(sqrt(p)). This is negligible relative to A. We have therefore proved
```
M_N(lambda)= -Gamma(p)lambda^(-p)
  [Theta(t,v)+O(exp(-pi^2 Re(v)/2)(p/L^3+L/p))].
```
Combining with Section 2 yields the stated uniform holomorphic approximation. All error estimates are absolute inequalities on the fixed complex strip, not assumptions of cancellation of an unsigned remainder.

## 4. Real zeros, correct labels, and consecutive interlacing in the transition

The Jacobi triple product gives, with q=exp(-2pi^2 v),
```
exp(pi^2 v/2) Theta(t,v)=2 cos(pi t) H(t,v),
H(t,v)=prod_(n>=1) (1-q^(2n))(1+q^(2n)exp(2pi i t))(1+q^(2n)exp(-2pi i t)).
```
On our complex strip |q|<=exp(-2pi^2 v0)<1. Choose delta sufficiently small so that |q|^2 exp(2pi delta)<1. The absolutely convergent product and its reciprocal are uniformly bounded there by convergent positive products. For real t, v=t^2/p, H is strictly positive. Its t-derivative on any narrower strip is uniformly bounded by Cauchy's estimate. The error in F_N is O(p^(-3epsilon)+p^(-1/2))=:O(eta_N), uniformly. At each half-integer k+1/2 whose fixed small neighborhood is in the real-part range, Rouche on a disk of radius C eta_N proves precisely one simple zero of F_N there (cos has a simple zero and H is bounded away from zero). Conjugation makes it real. On the real line away from these disks, the uniform lower bound for |cos(pi t) H| shows there are no other real zeros. Cauchy's estimate on the fixed strip also gives a derivative error O(eta_N). At this actual root the derivative of F_N has sign (-1)^(k+1), with magnitude bounded below by an absolute positive constant for large N, because cos' has that sign there, H>0, and the term cos H' is O(eta_N).

The root corresponds to lambda_(N,k)=p/(k+1/2+O(eta_N)). Since F_N is a negative normalization of R_N, and dt/dlambda=-v, we have
```
sign R_N'(lambda_(N,k))=(-1)^(k+1),
|R_N'| >= c_5 Gamma(p)lambda^(-p) exp(-pi^2 v/2) v.
```
By (D), R_(N+1) at that lambda has sign (-1)^k. Its new t-coordinate is t+1/lambda=k+1/2+o(1). In the cell (k,k+1) for N+1 there is exactly one simple root, and the sign at its right endpoint k+1 is (-1)^k (F is a negative normalization of R). Hence the old root's new t-coordinate lies strictly to the right of that root, while lying strictly to the left of the next cell's root. Since r=exp(1-p/t) strictly increases with positive t, this proves u_(N+1,k)<u_(N,k)<u_(N+1,k+1).

It remains to connect the label k with the initial edge roots. Choose k0=floor(sqrt(p)/20). It lies in both the previous A107 window k<=floor(sqrt(N)/12) and the present transition. The previous theorem locates the kth smallest-modulus root within a factor 0.9..1.1 of q_(N,k)=a_(N,k-1)/a_(N,k), and counts precisely k roots up to radius 2q_(N,k). For this k0, the model ratio q=(k/(k+1))^(N-k+1+ell)(1+O(exp(-sqrt N))) gives
```
p/(1-log q)=k+1/2+O(1/k+k/N).
```
This follows directly by expanding log(1+1/k)=1/k-1/(2k^2)+O(k^-3); the constant +1 in lambda cancels the leading contribution of the -k exponent. Multiplying q by 0.9..1.1 changes lambda by <0.12 and t by at most 0.12(v+o(1)), with v asymptotic to 1/400. Thus this prior edge root lies in (k0+1/4,k0+3/4), where the new transition has exactly one real root. All subsequent cells have precisely one real root and none between cells. This identifies the labels through K_N among negative real roots. The upper endpoint has room since K_N+2<=N^(2/3-epsilon)<=p^(2/3-epsilon); a small widening of the analytic strip provides neighborhoods at both ends.

## 5. Derivative orientation also closes the earlier edge-interlacing gap

For 1<=k<=floor(sqrt(N)/13), use the earlier A107 estimates: q_(N,j+1)/q_(N,j)>=100 for j<D_N=floor(sqrt(N)/3); the kth root lies at r=q_(N,k)y with 0.9<y<1.1; and the remote tail j>D_N is exp(-cN) relative to a_(N,k-1)r^(k-1) for r<=2q_(N,k). Divide P_N(-r) by (-1)^(k-1)a_(N,k-1)r^(k-1). The quotient is 1-y+E(y). The derivative of the left tail is bounded on [0.9,1.1] by (1/0.9) sum_(d>=1) d/90^d<0.013; that of the right tail through D_N by (1.1/0.9) sum_(d>=1)(d+1)(1.1/100)^d<0.028. The remote derivative is exp(-cN) times at most O(N), because each monomial exponent has absolute value <=N. Hence the derivative of the quotient is strictly below -0.95 for large N. At the root, r d/dr P_N(-r) therefore has sign (-1)^k and magnitude at least 0.85 a_(N,k-1)r^(k-1).

The exact coefficient model law b_(N+1,j)=(j+1)b_(N,j), and the previous uniform exp(-sqrt N) error for j<=D_N, give
```
P_(N+1)(-r) - (1+r d/dr)P_N(-r)
   = o(a_(N,k-1)r^(k-1))
```
at that root. For the low terms the total unsigned contribution of all terms is bounded by a constant times the displayed scale using the geometric ratio bounds; multiplying by j+1<=N+2 preserves exponential smallness. For j>D_N, the previous crude upper bound a_(N,j)<=(j+1)^(N+2+ell) and its proof of the remote tail apply unchanged to a_(N+1,j) with only an extra factor j+1<=N+2, and the derivative likewise. The extra j=N+1 term obeys the same exponential tail estimate. Thus P_(N+1)(-r) has sign (-1)^k.

The old r is between the (k-1)-st and (k+1)-st negative roots for N+1: its scale is within 0.9..1.1 of q_(N,k), the consecutive model ratio q_(N+1,k)/q_(N,k) is (k/(k+1))(1+O(exp(-sqrt N))), and same-degree adjacent q ratios are at least 100. At k=1 use zero as the left boundary. The root count from the previous A107 theorem ensures there are exactly the indicated roots in this region. The sign (-1)^k is precisely the sign after the kth simple negative root as r increases from zero, so strict interlacing follows. Restriction to sqrt(N)/13 leaves the (k+1)-st within the previously proved sqrt(N)/12 window; overlap with the theta transition begins at sqrt(N)/20. The combined result proves Section 1. Reciprocity supplies the opposite edge.

## 6. Verification and remaining gap

[Lean arithmetic core](../sims/ThetaEdge107.lean) checks b_(N+1,j)=(j+1)b_(N,j) for all j<=N, the exact signed residual decomposition, and the exponent identity; four named declarations passed strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only propext and Quot.sound. The infinite model, Stirling bounds, Binet/Poisson argument, Jacobi product, and complex estimates above are prose proofs, not kernel-certified. The prior exact finite interlacing checks through N=120 remain valid; no effective threshold is claimed here.

The remaining edge-to-bulk overlap requires a uniform version of A31's bulk estimate for alpha(r)=-log r-(1-r)log(1-r)/r increasing to N^(1/3+epsilon). The present proof covers alpha~1-log r down to that scale. For strict interlacing one must control the consecutive bulk phase orientation in the growing-alpha domain, not merely count signs. A31 has been informed. No full-original count, independent reviews and scoped priority pending.

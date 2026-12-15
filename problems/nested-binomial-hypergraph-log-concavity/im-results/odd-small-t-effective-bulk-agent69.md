# Effective finite-small-odd-uniformity bulk and seam

Agent 69, 2026-12-15, issue #5592. **Author-level proof, review/priority HOLD.** This makes the bounded-t analytic step of [A15](odd-fixed-t-asymptotic-agent15.md) quantitative, including the t=3 cubic correction. Combined with [effective entropy tangent](odd-effective-tangent-agent69.md), it gives exact all-odd classification and monotonicity for L=log d>=10^12. No original-problem count change.

## 1. Statement

Let d be integer, L=log d>=10^12, t odd integer 3<=t<=47, M=td, E=t(d-1), alpha=(t+1)/2, J=ceil(sqrt(M)/3)+10, K=floor(E/2). Put
\[
 B(u)=\prod_{i=1}^t(u+i)/t!,\quad p_\sigma(u)=\prod_{j=0}^{d-1}(B(u)+\sigma j)/d!,\quad
 h_\sigma(z)=(1-z)^{M+1}\sum_{k\ge0}p_\sigma(k)z^k
\]
for sigma=+1,-1. For x>=0 put Z_sigma(x)=S_sigma(-exp(-x)), with rational evaluation at x=0. There are ordered positive slopes X_J^sigma>...>X_K^sigma>=0 giving strict signs (-1)^k Z_sigma(X_k^sigma)>0. If E is even X_K^sigma=0, otherwise X_K^sigma>0. The discrete centered slope at J-1 is strictly larger than X_J^sigma for both signs. The falling centered signs extend from s=min{k:B(k)>=d} to J-1. For rising coefficients the explicit chart's outer count k_0 from the companion theorem lies below J-1, and its sign grid continues through J-1. Therefore reflection and exact degree exhaust all roots outside the chart, and its count equals N(t,d). This completes the effective universal odd-count theorem.

We give generous explicit error bounds; every use of a huge-M inequality below holds for log M>=10^12 (in particular sqrt M is larger than 10^100000). No numerical evaluation of a polynomial of such degree is asserted.

## 2. Uniform quantified Gamma/Laplace expansion

Let a=(t!)^(-d)/d!, P(u)=u prod_(ell=1)^((t-1)/2)(u^2-ell^2), r_sigma(u)=p_sigma(u-alpha)/a (monic degree M). Its reverse polynomial is
\[
 C_\sigma(y)=y^M r_\sigma(1/y)=\prod_{j=0}^{d-1}
 \left[\prod_{\ell=1}^{(t-1)/2}(1-\ell^2 y^2)+\sigma t!j y^t\right].
\]
Write c_t=(t^2-1)/24<=92 and I=1 if t=3, else 0. For every complex v with |v|<=16, we have a specific analytic logarithm given by the sum of small factor logarithms:
\[
 \log C_\sigma(v/\sqrt M)=
 -c_t v^2+I(\sigma\sqrt M v^3/3-2v^6/9)+R_\sigma(v),
 \qquad |R_\sigma(v)|\le 10^{160}/\sqrt M. \tag{1}
\]
To see this for t>=5, sum ell^2=t(t^2-1)/24<=4324. The sum of absolute product perturbations ell^2 v^2/M is <2*10^6/M; the product differs from 1 minus their sum by at most half the squared absolute sum times its exponential, <10^13/M^2. The added term t!j(v/sqrt M)^t has modulus <=752^47 M^(-3/2)<10^136 M^(-3/2). Each factor is thus 1+z_j with |z_j|<3*10^6/M. The log remainder after the linear term has modulus <=2|z_j|^2. Sum at most M such factors; the main term is -d*t(t^2-1)v^2/(24M)=-c_t v^2, and all errors fit (1).

At t=3, z_j=-v^2/M+sigma6j v^3/M^(3/2), |z_j|<=10^4/sqrt M. Sum z_j-z_j^2/2 with error <=2 sum |z_j|^3<=2*10^12/sqrt M. The linear cubic coefficient is sigma(sqrt M/3-1/sqrt M); the squared cubic coefficient before minus sign is 18 sum j^2/M^3=2/9-1/M+1/M^2. The other quadratic contributions are bounded by |v|^5/(3sqrt M)+|v|^4/(6M), and all residuals are smaller than 10^14/sqrt M. This proves (1).

For Re w>=0, w!=0, |w|<=8sqrt M, put v=w/sqrt M and define
\[
 Q_t(v)=\exp[-c_t v^2+I\,5v^6/18].
\]
We prove the explicit Laplace expansion
\[
 {\cal L}_\sigma(w)=aM!e^{\alpha w}w^{-M-1}
  e^{\sigma I w^3/(3M)}[Q_t(v)+\epsilon_\sigma(w)],\quad
 |\epsilon_\sigma(w)|<M^{-1/5},\quad
 |\epsilon_\sigma(w)/Q_t(v)|<M^{-1/6}. \tag{2}
\]
Here L_sigma is the polynomial Laplace transform, rationally continued from Re w>0. Let U have Gamma density e^(-u)u^M/M! on u>0. The termwise polynomial integral and shift by alpha give exactly
\[
 \frac{{\cal L}_\sigma(w)}{aM!e^{\alpha w}w^{-M-1}}
 =\mathbb E C_\sigma(w/U)-\frac{w^{M+1}}{M!}\int_0^\alpha r_\sigma(u)e^{-wu}du. \tag{3}
\]
Indeed E U^(-j)=(M-j)!/M!, including j=M. This holds also on the imaginary axis by rational continuation of both expressions.

A root of r_sigma satisfies P(u)=-sigma t!j for some j<d. If |u|>2t d^(1/t), then each squared factor has modulus >=(3/4)|u|^2 and hence |P(u)|>(|u|/2)^t>t!d, impossible. The centered root bound is <=94 M^(1/3), and uncentered root modulus, as well as centered root distances from [0,alpha], are <=200 M^(1/3). Thus the omitted integral in (3) has normalized modulus <=192sqrt M (1600e M^(-1/6))^M, using M!>=(M/e)^M. Even after multiplying by the inverse cubic exponential (modulus <=e^(171sqrt M)), this is <e^(-M).

For U<M/2, let b=|w| max|root r_sigma|<=800 M^(5/6)<M/100. Then |U^M C_sigma(w/U)|<=(U+b)^M. Integration and the shifted variable give a contribution <=e^b Pr(U<=M/2+b). Gamma's exponential moment at -1 yields Pr(U<=.51M)<=e^(.51M)2^(-M-1)<e^(-.18M). After cubic normalization this contribution is <e^(-.1M).

For U>=M/2 put Z=(U-M)/sqrt M, s=Z/sqrt M, v'=v/(1+s), so |v'|<=16. Set
\[
 G=C_\sigma(w/U)e^{-\sigma I\sqrt M v^3/3},\qquad
 g=\exp[-c_t v^2-I(2v^6/9+\sigma v^3 Z)].
\]
Using (1), |G|,|g|<=exp(10^7+10^4|Z|): (1+s)^(-3) is 48-Lipschitz for s>=-1/2, giving cubic difference <=8192|Z|; remaining exponent modulus <=92*16^2+(2/9)16^6+1<10^7. The bound for g holds for all real Z. On |Z|<=M^(1/10), Taylor gives |(1+s)^(-3)-1+3s|<=100s^2, and |(1+s)^(-p)-1|<=20|s| for p=2,6 when |s|<=.1. Thus the log-exponent difference is at most 10^161(1+Z^2)/sqrt M<=10^162 M^(-3/10)<1/2. Hence |G-g|<=2*10^162 M^(-3/10)|g| there.

The exact Gamma moment generating function is
\[
 \mathbb E e^{qZ}=e^{-q\sqrt M}(1-q/\sqrt M)^{-M-1}.
\]
For real |q|<=10001, -log(1-u)-u<=u^2 for |u|<=1/2 gives E e^(qZ)<=e^(1+2q^2); therefore E e^(10001|Z|)<e^(3*10^8). The central expectation error is bounded by e^(5*10^8)M^(-3/10). The contribution of |Z|>M^(1/10) to the G integral on U>=M/2 and the full g expectation is at most 2e^(4*10^8-M^(1/10)), by one additional exponential moment. With the previous U<M/2 and translation bounds, the total difference of the normalized expression in (3) from E g is <M^(-1/4); for the power error use .05 log M>=5*10^10, much larger than 5*10^8, and each other error is exponentially smaller.

For I=0, E g=Q_t(v). For I=1 use q=-sigma v^3, |q|<=512. The convergent log series gives
\[
 \left|-q\sqrt M-(M+1)\log(1-q/\sqrt M)-q^2/2\right|
 \le (|q|+|q|^2+4|q|^3)/\sqrt M<10^9/\sqrt M.
\]
Thus E g differs from exp(-v^2/3-2v^6/9+v^6/2)=Q_3(v) by <=2*10^9 exp(10^5)/sqrt M. In all cases e^(-10^5)<|Q_t(v)|<e^(10^5), since c_t*64+(5/18)8^6<10^5. Adding the preceding bounds proves the absolute and relative estimates in (2). In particular the cubic correction 5/18 is not a fitted coefficient: it equals 1/2-2/9 from the Gamma expectation and the log expansion.

## 3. Quantified pole sum and exact phase signs

Let c_sigma=p_sigma(0), equal to 1 for plus and 0 for minus. For real x>0 put w_l=x+(2l+1)pi i. The function equal to (p_sigma(u)-c_sigma)e^(-xu+i pi u) on u>=0 and zero below is continuous, piecewise smooth, exponentially decaying; two integrations by parts give absolutely summable periodization Fourier coefficients. Evaluating its Fourier series at zero gives
\[
 Z_\sigma(x)=\frac{c_\sigma}{1+e^{-x}}+
 2\Re\sum_{l\ge0}[{\cal L}_\sigma(w_l)-c_\sigma/w_l]. \tag{4}
\]
The subtracted transforms are finite polynomials in 1/w without the 1/w term, so the sum converges uniformly up to x=0 for fixed d. The identity extends there by rational continuation.

Consider 0<=x<=3sqrt M. Here |w_0|<=4sqrt M. The first-pole modulus in (2) exceeds e^M: using d!<=d^d, t!<=t^t and M!>=(M/e)^M, the log of aM! |w_0|^(-M-1) is at least (1/2-1/t)M log M-M(1+log t+log4)-log(4sqrt M), which exceeds M log M/6-7M-log(4sqrt M) or equals that bound at worst; subtracting 22sqrt M+10^5+1 for cubic and Q/error factors leaves >M. The factor e^(alpha x)>=1.

For l>=1 with |w_l|<=8sqrt M, the power ratio has bound
\[
 (|w_0|/|w_l|)^{M+1}\le\exp[-2\pi^2 l(l+1)/64].
\]
This follows from the difference of squared moduli 4 pi^2 l(l+1) and log(1+u)>=u/(1+u). For 1<=l<=9, |w_l|^2<=10M, so replace 64 by 10. The cubic exponential ratio has absolute log modulus <=120 l(l+1)/sqrt M. The derivative of the polynomial exponent log Q_t(v) has modulus <10^5 on |v|<=8, since 2*92*8+(5/3)*8^5<10^5. Thus the Q ratio has modulus <=exp(7*10^5 l/sqrt M); relative errors in (2) add a factor <1.001. The combined additional exponential is <=exp(.001 l(l+1)). Using pi>3, all near-pole ratios are <=1.001 exp(-.25 l(l+1)), and for l<=9 improve to 1.001 exp(-1.79 l(l+1)). The near sum is <.04: bound its first nine terms by 1.001 exp(-3.58)/(1-exp(-3.58))<.03, and the remaining l>=10 by 1.001 exp(-27.5)/(1-exp(-2.75))<.001. The sum of near subtracted c_sigma/w_l has modulus <=10sqrt M, negligible compared to e^M.

For |w_l|>8sqrt M, the uncentered monic polynomial has roots bounded by R'=200M^(1/3). Its coefficient at degree M-j has modulus <=binom(M,j)(R')^j. Since (M)_j>= (M/e)^j and binom(M,j)<=M binom(M-1,j) for j<M, the subtracted transform satisfies
\[
 \frac{|{\cal L}_\sigma(w)-c_\sigma/w|}{aM!}
 \le M |w|^{-2}(|w|^{-1}+eR'/M)^{M-1}.
\]
Dividing by the first-pole bound from (2) gives a power base |w_0|/|w_l|+eR'|w_0|/M<=.5+800e M^(-1/6)<.6. All other factors sum to at most 16M^2 exp(22sqrt M+10^5+1), since sum |w_l|^(-2)<1. Thus the far ratio sum is <.001. The isolated first-pole subtraction and c_sigma/(1+exp(-x)) in (4) are also negligible. In total the correction to 2 Re L_sigma(w_0) is <.1 times its modulus scale 2|L_sigma(w_0)|.

Use the corrected phase
\[
 \Phi_\sigma(x)=(M+1)\arg(x+i\pi)-\alpha\pi-\sigma I\,\pi x^2/M.
\]
The first-pole phase is -Phi_sigma up to absolute error <.01: the omitted cubic phase is -sigma I pi^3/(3M), the log Q exponent differs from its real-axis value by <=10^5 pi/sqrt M, and the relative error logarithm has modulus <=2M^(-1/6). Its derivative satisfies Phi_sigma'(x)/pi<=-(M+1)/(9M+pi^2)+6/sqrt M<-.09 throughout [0,3sqrt M]. At zero Phi_sigma(0)=E pi/2. At 3sqrt M, Phi_sigma/pi<=sqrt M/3+1/(3sqrt M)-alpha+9I<J. Hence there are unique strictly decreasing slopes X_j^sigma with Phi_sigma(X_j^sigma)=j pi for J<=j<=K. Since the main cosine at each has signed magnitude >=cos(.01)>.99, and total pole error is <.1, the signs (-1)^j Z_sigma(X_j^sigma)>0 are strict. The last slope is zero exactly if E even.

## 4. Explicit discrete-to-bulk seam

Put u=J+alpha, v=u-1. Then sqrt M/3+12<=u<=sqrt M/3+40. For the discrete centered slope
\[
 x_{J-1}^\sigma=\tfrac12[\log p_\sigma(J)-\log p_\sigma(J-2)]
\]
all factors are positive (B(J-2)>d by the bounds below). Apply (1) at sqrt M/(v+-1), using the exact centered identity p_sigma(k)=a(k+alpha)^M C_sigma(1/(k+alpha)). We get
\[
 |x_{J-1}^\sigma-(M/v-\sigma I M^2/v^4)|<.001. \tag{5}
\]
In detail, M/2 log((v+1)/(v-1)) differs from M/v by <=20/sqrt M by the atanh series. The quadratic exponent centered difference is bounded by 2c_t M/(v-1)^3<=5000/sqrt M. The sextic contribution is <=(4/3)M^3/(v-1)^7<=3000/sqrt M. The centered difference of the cubic term sigma M^2/(3v^3) differs from its derivative -sigma M^2/v^4 by <=(10/3)M^2/(v-1)^6<3000/M by the third derivative bound. Adding the (1) log errors yields <10^161/sqrt M<.001.

Let x*=M/u-sigma I M^2/u^4. It lies between 2sqrt M and 3sqrt M: M/u>=2.9sqrt M, cubic size <=81; and 3sqrt M-M/u>=3sqrt M*12/(sqrt M/3+40)>100. At x* the arctangent estimate gives
\[
 |(M+1)\arctan(\pi/x^*)/\pi - M/x^*|<100/\sqrt M.
\]
For I=1 put z=sigma M/u^3, |z|<=27/sqrt M. Then x*=(M/u)(1-z) and
\[
 M/x^*-\sigma(x^*)^2/M-u
 =u z^2/(1-z)+2u z^2-u z^3.
\]
Its modulus <=4u|z|^2<1000/sqrt M, since u<.34sqrt M. For I=0 that difference is zero. Therefore |Phi_sigma(x*)/pi-J|<1100/sqrt M. The derivative margin .09 and the mean-value theorem give
\[
 |X_J^\sigma-(M/u-\sigma I M^2/u^4)|<.001. \tag{6}
\]
Finally M/(u-1)-M/u>=M/u^2>8.9, and M^2|(u-1)^(-4)-u^(-4)|<=4M^2/(u-1)^5<=972/sqrt M<.001. Subtract (6) from (5): the discrete slope precedes the bulk slope by more than 8.897, uniformly even at t=3. This is the quantitative seam, including cancellation of the large cubic shifts.

## 5. Discrete signs and degree exhaustion

Use the notation m_0,U,k_0 from [effective tangent](odd-effective-tangent-agent69.md). The chart outer count k_0<=U+1<J-1 since J~sqrt(M)/3 and U<=2d^(2/5). Also s<=m_0<k_0. For 1<=k<J, base binomial curvature is -log(1-g_k)>=g_k=t/((k+1)(t+k)), hence d*g_k>=M/(sqrt M/3+60)^2>8.9. Falling p_-(k) is positive on k>=s, zero below; its log is concave on the support, with curvature at least d times base, because log(1-i exp(-b)) is increasing concave in b=log B. At each centered slope k=s+1,...,J-1, adjacent ratios <=e^(-4) and outward ratios decrease; the entire relative off-center absolute sum <=2e^(-4)/(1-e^(-4))<1. The first sign at s follows by taking a larger slope so the subsequent ratio is <1/4, using concavity. Thus the ordered falling signs are (-1)^k.

For rising k_0<k<=d^(9/20), the companion bound (3) gives curvature >(3/40)d^(1/10)>100L. For k>d^(9/20) and k<J, B_k>=binom(k+3,3)>=k^3/6>d^(27/20)/6, giving B_k/d>d^(7/20)/6, and the companion factor f_(k,i)>.999, because t<=47. Hence actual curvature >=.999 d g_k>8.8. In particular J-2>d^(9/20) ensures p_-(J-2)>0 as used above. So on every centered slope k_0+1,...,J-1 the two adjacent ratios <=e^(-4) and off-center tail sum <2e^(-4)/(1-e^(-4)); the earlier prefix and constant, negligible at the chart outer slope, decrease relative to the chart central term and hence to each subsequent central term. All signs are strict (-1)^k, ordered from the chart outer slope. The seams (5)-(6) connect both discrete grids to the bulk grids.

The exact odd reflection is h_+(z)=z^E h_-(1/z), degree h_+=E-s and constant term 1 (the falling support starts at s by triangular convolution). The chart disk contains k_0 zeros with multiplicity; rising signs supply K-k_0 distinct exterior negative roots in (-1,-r_out), reflected falling signs supply K-s distinct roots below -1, and if E odd the two reflected final signs are opposite, giving one central root. If E even both end at the common nonzero node -1. Thus the total with multiplicity is k_0+K-k_0+K-s+E-2K=E-s. All outside roots are real simple. This proves the claimed total classification and, with the explicit real chart theorem, completes effective monotonicity across every odd t>=3 for log d>=10^12.

## Evidence and limits

The [exact scalar replay](../sims/effective_tangent69.py) and [Lean scalar checks](../sims/EffectiveTangent69.lean) include these finite inequalities; the Gamma, Fourier, contour-free Laplace expansion and root-count proof remain written mathematics, not an end-to-end Lean formalization. The threshold is conservative, not optimal. The t>=49 part of the complete all-odd theorem still depends on the A15/A140 author-level bulk framework. Independent review, priority, and smaller-d or near-tie frontier remain HOLD.

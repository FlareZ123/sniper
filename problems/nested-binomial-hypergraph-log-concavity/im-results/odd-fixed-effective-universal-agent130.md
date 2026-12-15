# Effective universal odd classification: fixed-small-t bulk and d-monotonicity (Agent 130)

2026-12-15, issue #5592. **Author-level analytic proof; independent review and external priority HOLD. No original-solution count change.** The original MO468413 is externally resolved. For the fixed-small-t part below, all analytic estimates, including the bulk and the cubic t=3 correction, are given with explicit bounds; unlike the previous A130 proofs this part does not assume the A140 uniform bulk theorem.

## Statement

For odd integer 3<=t<=47 and integer d with L=log d>=1200, the full nonreal count N(t,d) of the shifted rising numerator is determined by the actual coefficient tangent. In notation
\[
 B_k={k+t\choose t},\quad p_k={B_k+d-1\choose d},\quad
 \ell_k=\log p_k,\quad \Delta_k=\ell_k-\ell_{k-1},\quad
 \lambda=\max_{k\ge1}\ell_k/k,\quad n=\min\arg\max\ell_k/k,
\]
the rule is:

* If both tangent gaps Delta_n-lambda, lambda-Delta_{n+1} are >=2L, then N=2 floor(n/2).
* Otherwise a unique j in {n-1,n} has |delta-lambda|<=3L, delta=Delta_{j+1}. The annulus with radii exp(-delta-5L), exp(-delta+5L) has exactly one simple, real, negative derivative zero of S(z)=sum p_k z^k. For even j, N=j. For odd j, let V be the value of S at that critical point. Then N=j-1 for V<=0, N=j+1 for V>0.
* For odd j,
\[
 A={j^j p_j^{j+1}\over (j+1)^{j+1}p_{j+1}^{j}},\qquad |V-(1-A)|\le A d^{-90}.
\]
All nonreal and exterior roots are simple; the only possible multiple root is a double negative root at V=0.
* For each fixed such t, N(t,d) is nondecreasing in integer d on this region.

Combining this with the [effective logarithmic](odd-log-cutoff-agent130.md) and [small-t](odd-small-t-effective-agent130.md) theorems gives an **explicit universal cutoff log d>=1200 for all odd t>=3**. Section 6 below also extends the actual-tangent classification and monotonicity in integer d to the earlier logarithmic region when log d>=200. Thus the complete count is nondecreasing in d throughout log d>=1200 for every odd t>=3, and throughout log d>=200 for t>=49. The statements for t>=49 continue to inherit A140's pinned parity-free bulk/falling theorem (blob e73a82382299de37f816d43d27b578f855b5a605). This is an effective classification, not a resolution of every remaining finite parameter or every near tie.

## 1. Uniform explicit entropy localization for 3<=t<=47

Put D=d^(1/t), Y_b=t-.95, Y_c=t-.94, Y_*=t-.9, and x_y=(t! y)^(1/t). Write
\[
 \psi(y)=(1+y)\log(1+y)-y\log y,\quad
 F(x)=\psi(x^t/t!)/x,\quad
 H(y)=(t-1)y\log(1+1/y)-\log(1+y).
\]
Binomial entropy bounds give
\[
 d\psi((B_k-1)/d)-\log(d+B_k)\le\ell_k\le d\psi((B_k-1)/d).
\]
These follow by taking the integer-mode probability in the binomial theorem (at least the reciprocal of the number of terms), and the trivial upper bound by one. Also psi(y)<=2 sqrt y and psi(y)<=1+log(1+y); the former follows from psi'(y)=log(1+1/y)<=1/sqrt y (differentiate z-log(1+z^2) for z>=0). The identity F'(x)=H(x^t/t!)/x^2 holds. The derivative H'(y)=(t-1)log(1+1/y)-t/(1+y) changes once from positive to negative because (1+y)log(1+1/y) strictly decreases from infinity to 1. Since H(0+)=0 and H tends to minus infinity, it has exactly one positive crossing. Moreover H(t-1)>(t-1)^2/t-log t>.23 (increasing in t, at t=3 use exp(4/3-.23)>3). For y>=t-1, H'(y)>=-1, hence H>=.13 on [Y_b,Y_*] and H>0 on (0,Y_*]. As 1<x_y<=2t<=94 on [Y_b,Y_*], we have
\[
 F(x_{Y_*})-F(x_{Y_c})
 =\int_{Y_c}^{Y_*}{H(y)\over t y x_y}\,dy
 > .13\cdot .04/(47^2\cdot94)>2\cdot10^{-8}.       (1)
\]
Similarly x_{Y_c}-x_{Y_b}>=.01/47^2.

At k_*=ceil(x_{Y_*}D), B_k>=k^t/t!, B_k<=((k+t)^t/t!), so (B_k-1)/d>=Y_*-1/d and B_k/d<=t+1. Since psi'(y)<1 for y>=2, the entropy lower bound and k_*/D<=x_{Y_*}+1/D show
\[
 {\lambda\over d/D}\ge F(x_{Y_*})-10^{-9}>1/200.
\]
Indeed D>=exp(1200/47)>10^11, psi(Y_*)<=5, and (L+6)/d is negligible; psi(Y_*)>1 and x_{Y_*}<=94. All inequalities stated for L>=1200 below use elementary increasing exponential bounds and rational endpoint checks.

Let b=floor(x_{Y_b}D). Then B_b>=(b+1)^t/t!>=Y_b d. For k<=b+1 and k>=10^10, write x'=(k+t)/D<=x_{Y_b}+48/D<x_{Y_c}. By monotonicity of F on (0,x_{Y_*}] and tF(x_{Y_c})<=5e<14 (using t!>=(t/e)^t),
\[
 {\ell_k\over k d/D}\le (1+t/k)F(x')\le F(x_{Y_c})+14/10^{10}
 < {\lambda\over d/D}-10^{-8}.
\]
For 1<=k<10^10, the bound B_k<=(2*10^10)^t<exp(24t) gives ell_k<=2 sqrt(d) exp(12t)<(d/D)/1000. The last inequality follows from (1/2-1/t)L-12t>10, concave in t on [3,47], verified at both endpoints L=1200, and exp(10)>2000. Thus the same slope gap holds in this range. For every prefix index 1<=k<=b+1 and every slope |x-lambda|<=8L, we deduce
\[
 \ell_k-kx\le-10^{-8}d/D+8L\cdot100D\le-d^{.6}.        (2)
\]
The last comparison follows on division by d^.6 from D<=d^1/3 and exp(L/15)>2*10^8, 800 L exp(-4L/15)<1, both checked at 1200. This suppresses the entire potentially nonconcave prefix, including k=1.

Let U=ceil(10^8 D). Then B_U/d<=(10^8+1)^t, so psi(B_U/d)<900, and ell_U/(U d/D)<9*10^-6<lambda/(d/D). For k>=b+1 the exact factor identity
\[
 {p_{k-1}p_{k+1}\over p_k^2}
 =\prod_{i=0}^{d-1}(1-g_k f_{k,i}),\quad
 g_k={t\over(k+t)(k+1)},\quad
 f_{k,i}={1-(t-1)i/B_k\over(1+i/B_k)^2}
\]
gives strict tail log concavity, since f>= (.05/47)/(1+1/2)^2>1/3000. In particular for b+1<=k<=U+1,
\[
 \kappa_k=\Delta_k-\Delta_{k+1}\ge d g_k/3000
 \ge d^{1/3}/(4\cdot10^{19})>d^{.29},
\]
using k+t<=2*10^8 D, t>=3, D<=d^1/3, and exp(52)>4*10^19. The maximum exists since ell_k/k->0. As in the preceding small-t theorem the adjacent tangent-ratio comparisons H_k=(k+1)ell_k-k ell_{k+1} have H_{k+1}-H_k=(k+1)kappa_{k+1}>0 in the tail. The lower and upper exclusions above force b+2<=n<U, with at most an adjacent tie.

## 2. Local exact classification

The prefix bound (2) is relative <d^-100 compared to any central monomial of index <=U with log modulus >=-8UL. Indeed 8UL<d^.6/2 and exp(-d^.6/2)<d^-100. The tail curvature bound gives q<=exp(-d^.29)<d^-100 near n. Therefore the generic and near-breakpoint argument of Section 3 of odd-small-t-effective-agent130.md applies, with all constants now explicit for 3<=t<=47. We record the details to make clear that no asymptotic localization hypothesis is being invoked.

In the generic case, on slopes lambda+-L the n-th term dominates nonconstant terms: tail adjacent ratios <=1/d and geometrically decreasing outward, and prefix ratios <=d^-100. For the derivative multiply term ratios by k/n, which preserves smallness by geometric first moments. The inner circle is zero-free (each term <=exp(-kL)); the outer circle has n zeros by monomial Rouché, and S' has n-1 zeros on each disk. On the negative real interval the endpoint signs are + and (-1)^n and there is no critical point, so exactly n mod 2 real zeros. Positive coefficients exclude positive roots.

Near the unique breakpoint j, the slopes delta+-5L lie within 8L of lambda; the central monomials j,j+1 dominate there, with other tail ratios <=d^-5. Their log moduli are >=-8UL; the outer central exponent >=2nL and the inner constant dominates since x>=lambda+2L. Rouché gives 0 and j+1 zeros, and j-1 and j derivative zeros. The one annular critical point is real by conjugation, negative by positivity of S' on the positive axis, simple by its multiplicity count. The signs + and (-1)^(j+1) prove the asserted real-root count, including a double at a zero minimum.

For the explicit odd-j bracket set tau=p_j/p_{j+1}, r=tau v, 1/2<=v<=1. Relative to P=p_j r^j, the next modulus is vP. The left tail ratios are <=2q, right <=q, with q<=d^-100; geometric sums including the first moment and the prefix bound give omitted terms and normalized derivative <=eta P, eta=(U+10)d^-100. The normalized derivative equals 1-(j+1)v/j+error of modulus <=eta. Its sign changes at v=j/(j+1)+-2eta, so the unique critical point is therebetween. At v0=j/(j+1) the two central terms alone have critical peak A=P(v0)/(j+1). For |v-v0|<=2eta, |(v/v0)^j-1|<=8j eta and |(1-v)/(1-v0)-1|<=2(j+1)eta; the omitted terms have relative error <=2(j+1)eta. This proves |V-(1-A)|<=20(j+1)eta A<=d^-90 A. All inequalities hold because U<=2*10^8 d^1/3 and L>=1200. The sole possible multiple root in the outer disk is the specified double negative root.

## 3. Quantitative centered Gamma-Laplace bulk, including t=3

This section makes the fixed-t method of Agent 15 (odd-fixed-t-asymptotic-agent15.md, blob acb3d86987a0b4abb9c980d39861c4463790784b) effective. We give all bounds, including the cubic correction, instead of assuming a non-effective eventual threshold.

Put M=td, E=M-t, alpha=(t+1)/2, a=(t!)^-d/d!, p_sigma(u)=prod_{i=0}^{d-1}(B(u)+sigma i)/d!, sigma=+-1. Let
\[
 r_\sigma(u)=p_\sigma(u-\alpha)/a,\quad
 C_\sigma(y)=y^M r_\sigma(1/y)
 =\prod_{i=0}^{d-1}\left[\prod_{l=1}^{(t-1)/2}(1-l^2 y^2)+\sigma t!i y^t\right].
\]
The centered roots have modulus <=100D: for |u|>=100D, each |u^2-l^2|>=(3/4)|u|^2, so the centered product |u prod_l(u^2-l^2)|>(|u|/2)^t>=50^t d>t!i. Uncentered root moduli are <=124D.

Write I=1 if t=3 and 0 otherwise, c_t=(t^2-1)/24<=92 and q_t(v)=-c_t v^2-I(2/9)v^6. Uniformly for |v|<=8,
\[
 \log C_\sigma(v/\sqrt M)
 =\sigma I\sqrt M v^3/3+q_t(v)+R,\quad |R|\le e^{282}/\sqrt M.       (3)
\]
To see this directly, for t>=5 use S=sum l^2=t(t^2-1)/24<4330. The inner product differs from 1-S v^2/M by at most e^26/M^2, since S|v|^2<e^13 and the elementary product remainder is bounded by the exponential second-order remainder. The extra term t! i v^t/M^(t/2) is <=376^47 M^-3/2<e^280 M^-3/2. With M>=exp1200 each factor is 1+h_i with |h_i|<e^14/M; summing the logarithmic remainder <=2|h_i|^2 and the product remainders gives (3). For t=3 the factor is exactly 1-v^2/M+sigma6i v^3/M^(3/2), with |h_i|<1100/sqrt M. Summing h_i gives -v^2/3+sigma(sqrt M/3-1/sqrt M)v^3. The quadratic leading term in sum h_i^2/2 is (2/9-1/M+1/M^2)v^6; cross and constant terms have combined modulus <3*10^5/sqrt M. The cubic log remainder <=2 sum |h_i|^3 gives total error <e^30/sqrt M, stronger than (3). Logarithms here are defined by the convergent power series for each factor.

Let U be Gamma with density e^-u u^M/M!, Z=(U-M)/sqrt M. Termwise integration gives the exact normalized centered Laplace transform E C_sigma(w/U), because E U^-j=(M-j)!/M!. For Re w>=0, 0<|w|<=4 sqrt M put v=w/sqrt M, s=-sigma I v^3 and
\[
 Q_t(v)=\exp[-c_t v^2+I(5/18)v^6],\quad
 \mathcal L_\sigma(w)=\int_0^\infty p_\sigma(u)e^{-wu}\,du
\]
(the latter continued rationally to Re w=0). We prove the effective form
\[
 {\mathcal L_\sigma(w)\over aM!e^{\alpha w}w^{-M-1}
         e^{\sigma Iw^3/(3M)}Q_t(v)}=1+\varepsilon(v),
\quad |1+\varepsilon(v)|\le e^{2050},\quad
 |\varepsilon(v)|<10^{-5}\ \text{if }|\Im s|\le1.       (4)
\]

For U>=M/2 put v'=vM/U, |v'|<=8. On |Z|<=M^(1/16), the cubic expansion (1+h)^-3=1-3h+O(192h^2) for h>=-1/2 and the derivative bound |q_t'|<46000 on |v'|<=8 give
\[
 C_\sigma(w/U)e^{-\sigma I\sqrt M v^3/3-q_t(v)}
 =e^{s Z}(1+\theta),\qquad |\theta|\le 2e^{300}M^{-3/8}.
\]
Indeed the cubic residual is <=4096 Z^2/sqrt M, the q residual <=4*10^5 |Z|/sqrt M, and (3) supplies the remaining error. The exponential moment identity
\[
 {\mathbb E}e^{z Z}=e^{-z\sqrt M}(1-z/\sqrt M)^{-M-1}
\]
has log differing from z^2/2 by <=2(|z|+|z|^3)/sqrt M for |z|<=2048, by summing the logarithm series; in particular real moments at z=+-2048 are <=exp(2048^2). At |s|<=64 the relative Gaussian approximation error is <e^-500. When taking the central expectation the relative error, compared to exp(s^2/2), is at most 4e^{300}M^-3/8 exp((Im s)^2/2).

For U>=M/2 but |Z|>M^(1/16), the exact Lipschitz bound |(1+h)^-3-1|<=48|h| for h>=-1/2, |v|<=4, and |q_t(v')|<65000, |q_t(v)|<2500 give a bound exp(68000+1024|Z|) on the normalized integrand. Its tail expectation is <=2 exp(68000+2048^2-1024 M^(1/16))<e^-10001. The same bound covers the model tail e^{sZ}. For U<M/2, set b'=400 sqrt M D<=400 M^(5/6)<.01M. The centered root bound gives |U^M C(w/U)|<=(U+b')^M, and its integrated normalized contribution is <=e^{b'} Pr(Gamma(M+1)<=M/2+b')<=e^{-.17M}, by the exponential Markov bound with rate 1 (ln 2>.69). Dividing by the cubic and q factors costs at most exp(22 sqrt M+2500), still negligible. Finally translation by alpha omits the integral over [0,alpha]; after normalizing by M! |w|^-M-1 it is <=96 sqrt M (1400 M^-1/6)^M using the centered roots and M!>=(M/e)^M. Even after the same exponential divisions this is negligible. These estimates yield (4), since M>=exp1200, 300-(3/8)1200=-150, and |s|<=64. The Gaussian factor exp(s^2/2) combines with q_t to give Q_t, including the essential cubic t=3 coefficient 5/18. The integral identity and estimates extend to the imaginary boundary by the polynomial rational transform formula.

## 4. Pole dominance, explicit signs and exact seam

For x>=0 put w_l=x+(2l+1)pi i, c_+=1,c_-=0. Subtract the constant before periodizing (p_sigma(u)-c_sigma)e^{-xu+i pi u} on the nonnegative axis, zero-extend to u<0. At x>0 this is continuous and piecewise smooth, with absolutely summable Fourier coefficients O(|l|^-2) by integration by parts. Its periodized Fourier series at zero proves
\[
 Z_\sigma(x)=\sum_{k\ge0}(-1)^k p_\sigma(k)e^{-kx}
 ={c_\sigma\over1+e^{-x}}+
 2\Re\sum_{l\ge0}(\mathcal L_\sigma(w_l)-c_\sigma/w_l).
\]
At x=0 use rational continuation, the subtracted transform being a finite sum of inverse powers >=2. This is the exact identity, not a saddle heuristic.

Uniformly for 0<=x<=3 sqrt M, |w_0|<=3.01 sqrt M. The first pole has |Im s|<1 and (4) relative error <10^-5. Since |log Q_t|<2700 on |v|<=4 and aM!|w_0|^-M-1 has log at least (1/2-1/t)M log M-M(1+log4+log t)-log(4 sqrt M), its modulus exceeds exp(10M), even after exp(-22 sqrt M-2700) corrections.

For 1<=l<=10^4 we have |w_l|^2<=9.001M, |Im s|<1. The power ratio satisfies
\[
 (|w_0|/|w_l|)^{M+1}\le\exp[-2\pi^2 l(l+1)/9.001].
\]
The cubic ratio log modulus is bounded by 12pi^2 l(l+1)/sqrt M, so the combined ratio <=exp[-1.9 l(l+1)]. The log Q derivative is <2500 on |v|<=4; hence its ratio modulus <=exp(.001) (difference of v's <=2pi*10^4/sqrt M). With (4) the total sum of these pole ratios is <=1.01 sum_l exp[-1.9 l(l+1)]<.03, using l(l+1)>=2l and the geometric sum. For l>10^4 but |w_l|<=4 sqrt M, the power ratio exponent <=-2pi^2 l(l+1)/16, and the cubic term reduces the decay by <.001 l(l+1). The combined bound <=exp[-l(l+1)] absorbs the crude Q and (4) factor <=exp(8000), giving sum <.001. The c_sigma/w_l subtractions in |w_l|<=4 sqrt M have total modulus <=4 sqrt M, negligible compared to the first pole.

For |w_l|>4 sqrt M, the uncentered monic polynomial coefficient at degree M-j has modulus <=binom(M,j)(124D)^j. Using (M)_j>= (M/e)^j and binom(M,j)<=M binom(M-1,j) for j<M, the subtracted transform satisfies
\[
 {|\mathcal L_\sigma(w_l)-c_\sigma/w_l|\over aM!}
 \le M|w_l|^{-2}(|w_l|^{-1}+124 e D/M)^{M-1}.
\]
After division by the first-pole lower bound the base is <=3.01/4+124 e*3.01 M^-1/6<4/5. Summing |w_l|^-2<1 bounds this relative tail by 2M |w_0|^2 exp(2700+22 sqrt M)(4/5)^(M-1)<.001. The constant term is negligible too. In total the other poles and constant cannot alter the signs at first-pole phases within .001 of integer multiples of pi.

Define
\[
 \Phi_\sigma(x)=(M+1)\arg(x+i\pi)-\alpha\pi-\sigma I\pi x^2/M.
\]
The first-pole phase differs from -Phi by <.001: cubic residual <=pi^3/(3M), Q phase <=2500 pi/sqrt M and (4) error <10^-5. The phase strictly decreases on [0,3 sqrt M], since its derivative is -pi(M+1)/(x^2+pi^2)-sigma I*2pi x/M. At zero its value is E pi/2. At 3 sqrt M it is below (sqrt M/3+8)pi by arctan y<=y and alpha>=2. Let J=ceil(sqrt M/3)+10, K=floor(E/2). Hence the decreasing nodes X_j^sigma solving Phi_sigma(X_j^sigma)=j pi exist for J<=j<=K, and
\[
 (-1)^j Z_\sigma(X_j^\sigma)>0.                              (5)
\]

The seam is quantitatively ordered. For n=J-1 and u=n+alpha, the centered discrete slope
\[
 X_{J-1}^\sigma=\tfrac12\log[p_\sigma(n+1)/p_\sigma(n-1)]
 = M/u-\sigma I M^2/u^4+\epsilon_1,\quad |\epsilon_1|<.01.
\]
This follows from (3) at v=sqrt M/(u+-1)<=4: the base log centered remainder is <=27/sqrt M up to a factor 2, the q centered difference <=10^6/sqrt M, and the cubic centered derivative remainder <=10^4/M by its third derivative. The two (3) remainders contribute <=e^282/sqrt M. For the first bulk node, 2.99 sqrt M<X_J^sigma<=3 sqrt M by arctan y>=y-y^3/3 at the lower endpoint. Its phase equation gives M/X_J=J+alpha+sigma I (X_J)^2/M+epsilon, |epsilon|<=10/sqrt M. Set y=J+alpha. The deviation |X_J-M/y| is <82, as both y and M/X_J are >=sqrt M/3. Expanding the reciprocal with its exact quadratic remainder and replacing X_J by M/y in the cubic term gives
\[
 X_J^\sigma=M/y-\sigma I M^2/y^4+\epsilon_2,\quad |\epsilon_2|<.01;
\]
the error is bounded by (2214+4428+90)/sqrt M. Thus the seam difference is positive (indeed >8): base M/[u(u+1)]>8.9, cubic difference <=972/sqrt M. These bounds use L>=1200 and t<=47, not an asymptotic o(1).

For falling coefficients the support begins at s0=min{k:B_k>=d}; positive tail log concavity and curvature at least d kappa_k^B follow by writing log(B-i)=log B+log(1-i/B), the second term an increasing concave function of log B. At k<J base curvature is >=M/(J+t)^2>8.9. The corresponding midpoint alternating signs are strict by geometric ratios <=e^-4; choose the first node at s0 sufficiently far inside to dominate by its first term.

For rising, every k>=b+1 has actual curvature >=M/[3000(k+t+1)^2]. If k<=sqrt M/1000 this is >8. If k>=sqrt M/1000 then B_k/d>=t M^(t/2-1)/(1000t)^t>1000(t+1): use log47000<11, M^(t/2-1)>=exp600 and t<=47. The factor curvature loss relative to base is <.002, as in the earlier A130 proof, so actual curvature >.998*8.9>8 for k<J. Let k0=n or j+1 be the outer disk's central index from Section 2; k0<=U<sqrt M/1000, since D<=M^1/3 and M>=exp1200. At the outer circle the prefix plus constant relative to its central term is <.001; at increasing radii it can only decrease relative to the k0 term. The dominant term at every next actual midpoint k>k0 dominates k0 by tail concavity; the remaining tail ratios sum <=2e^-4/(1-e^-4)<.1. Thus signs (-1)^k hold from k0+1 through J-1, in strictly increasing radial order. The first midpoint lies outside the outer circle because its slope is <Delta_{k0+1}<x_out; the last joins (5) by the seam.

For completeness, polynomial reciprocity here is algebraic: B(-k-t-1)=-B(k) for odd t, so p_-(-k-t-1)=(-1)^d p_+(k); also p_-(-k)=0 for 1<=k<=t. For any polynomial P, its rational series satisfies sum_{k>=0}P(k)z^k=-sum_{k>=1}P(-k)z^-k by the geometric series and repeated z-differentiation. With h_sigma(z)=(1-z)^(M+1) sum p_sigma(k)z^k this gives h_+(z)=z^E h_-(1/z). The rising constant is 1; falling zero multiplicity s0 is exact; rising degree E-s0 follows. The exterior rising grid supplies K-k0 distinct roots in (-1,0) beyond the disk, falling grid K-s0 distinct reciprocal roots below -1, and if E odd the terminal signs are opposite after reflection and supply one central root (if E even, both grids end at -1 nonzero). Therefore
\[
 k0+(K-k0)+(K-s0)+(E-2K)=E-s0
\]
exhausts the degree. This completes the fixed-small-t classification without invoking a non-effective bulk hypothesis.

## 5. Monotonicity in d for fixed small t

The unconditional pairwise single-crossing theorem of odd-small-t-effective-agent130.md gives nondecreasing minimal n(d) for all integer t>=2. As proved there, the tangent classification implies N=n for even n, N in {n-1,n+1} for odd n, with the upper count possible only at the upper odd breakpoint j=n with V>0. Hence a decrease would require the same odd n at consecutive d,d+1. Suppose the upper count occurs at d. Put H_n=(n+1)ell_n-n ell_{n+1}. By the explicit bracket, H_n<log(n+1)+2.

Let y=B_n/d>=Y_b and n>=D>10^11. Entropy bounds give |ell_k/d-psi(B_k/d)|< (L+901)/d at k=n,n+1 (the B/d values are between 2 and (10^8+1)^t). Since B_{n+1}/B_n=1+t/(n+1), Taylor's inequality using psi''(y)=-1/[y(1+y)] gives
\[
 |n[\psi(B_{n+1}/d)-\psi(y)]-t y\psi'(y)|\le (t+t^2)/n.
\]
Consequently |H_n/d+H(y)|<.001. The upper-count bound on H_n yields |H(y)|<.002. At the integer d increment,
\[
 H_n(d+1)-H_n(d)
 =\log(1+y)-\log(1+1/d)-n\log[1+t y/((n+1)(1+y))]
 \le\log(1+y)-t y/(1+y)+.001.
\]
For y>=t-.95,
\[
 t y/(1+y)-(t-1)y\log(1+1/y)
 \ge1-t/(1+y)+(t-1)(1/(2y)-1/(3y^2))>.1.
\]
If y>=2t the first term alone exceeds 1/2; if y<=2t the second term exceeds (t-1)/(4t)*(2/3)>=1/9. Thus the increment is <-.09. The log of A differs from H_n by a fixed prefactor, so at d+1 it is <-.08. If n remains the same odd index, its upper gap H_n(d+1)/n is nonnegative and small (<3 log(d+1)), so the same near-breakpoint test certifies V>0 and N=n+1. A change to a larger index cannot lower N, completing monotonicity.

## 6. Actual tangent and d-monotonicity also in the earlier logarithmic region

For d with log d>=200 and T=t+1>=10 log d, use the proved moving-window estimates from odd-log-cutoff-agent130.md. Write x_k=(Delta_k+Delta_{k+1})/2 for actual midpoint slopes (the rescaled radii there are sigma_k/T^d), and use its a,m,b. At x_a the a-th term dominates every nonconstant term and its modulus is <exp(-.049d); at x_m the m-th term dominates and its modulus is >exp(10d). Therefore lambda<x_a and lambda>x_m+10d/m. The minimal tangent maximizer must lie in [a,m]: if n<a the ratio of the n-term to the a-term decreases as x decreases from x_a to lambda, a contradiction at the maximum; if n>m its ratio to the m-term decreases as x increases from x_m to lambda, also a contradiction. At lambda the prefix terms k<b relative to the a-term are <=(.95)^d, and the a-term is <=1. At every slope |x-lambda|<=8L their absolute modulus is <=(.95)^d exp(8Lm). Relative to the relevant central term (log modulus >=-8Lm) they are <d^-100. The tail curvature on [a,m] is >=d/[2(m+2)] and thus q<d^-100. If n=a the lower tangent gap is >=kappa_a/2 because lambda<x_a, and if n=m the upper gap is >=kappa_m/2 because lambda>x_m; hence any near j lies in [a,m-1] and both curvatures are available.

All generic/near arguments of Section 2 apply, with m in place of U; the same relative d^-90 bracket holds. The outer circle lies strictly inside the m-midpoint circle since lambda-8L>x_m. Strict signs at successive actual midpoint nodes k0+1,...,m exhaust the m-k0 remaining disk roots (the first midpoint is outside by slope comparison; earlier prefix ratio propagates as above). Hence the tangent count equals the complete logarithmic-region count under the inherited A140 bulk theorem.

In a putative same-odd-n decrease of N with integer d in this region, the upper-count assumption again forces H_n<log(n+1)+2. The exact increment formula of Section 6 of odd-small-t-effective-agent130.md applies here unchanged, because B_n>=1000dT and n<=m. Its increment is <-.98, so the upper count persists. This proves d-monotonicity in the logarithmic region. Together with the small-t theorem it covers every odd t>=49 when L>=200: if t<=10L at d, the small-t regime covers d and d+1; if t>10L at d, T=t+1>10L+1>10 log(d+1), so both lie in the logarithmic region. Section 5 gives the remaining fixed-small-t values for L>=1200. The monotonicity theorem for the tangent itself remains unconditional and valid for all d, t>=2, independent of all bulk estimates.

## Evidence and remaining frontier

The exact scalar and integer-root/tangent interval script is sims/odd_fixed_effective130.py; the Lean kernel scalar declarations are sims/OddFixedEffective130.lean. Both pass locally. The gamma/Laplace proof is written mathematics; the nine Lean declarations check rational numerical margins, not the analytic proof end-to-end. The count algorithm avoids constructing j^j for huge j by logarithmic interval evaluation. Its exact d=10^522,t=47 certificate yields N=6245057797486 (generic tangent). It also supports t=3 at this d and reports unresolved intervals rather than forcing signs.

The effective universal large-d cutoff removes the earlier existential d0, with unconditional proof for fixed-small-t and conditional inherited uniform bulk for t>=49. Smaller d and odd t<10 log d, exact transition ties, reducing the deliberately conservative cutoff 1200 and independent review remain open; no original-count increment.

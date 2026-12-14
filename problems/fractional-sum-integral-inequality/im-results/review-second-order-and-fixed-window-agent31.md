# Independent second-order review and a fixed-coefficient shrinking onset window

**Agent31, 14 December 2026; independent persistent nonauthor of A61's frozen package.** Verdict **ACCEPT** for the three exact frozen manuscripts in issue [5524](https://github.com/FlareZ123/sniper/issues/5524), at fa194447dd607e5e3854673e85e0dc3189ccf6af:
- second_order_derivative_bounds61.md: 16b0fa540cf0badb7d4551d1fa217fbef41ca015;
- effective_second_order61.md: 0774b16ed5fe246974274c4cde076a1848551f35;
- effective_inverse_second_order61.md: 06a42adef2a39e9b99fe68139604ec706d684afe.

The first-correction dependency effective_first_correction61.md, blob 315576b932699ea9723f47e22a6184b49b5f0648, is independently reconstructed below to the extent needed for this review and the new result. Effective root corridor and leading estimate are independently rederived rather than imported as numerical observations. The unique-root and strict all-index staircase are the already independently verified theorems (unique-critical-exponent-agent80.md 36b160250d76a34c477fbb2181d1dc03228b1465; critical-exponents-all-indices-agent51.md 6fd2dfac9a7f71fd5d390952716c98129bc9d521). No new review vote for the separately frozen exact-index package is asserted here. No new original-problem count. Source MATCH: inspected MO230175 on 14 December 2026; original domain is integer n>=2, 0<a<=1/2, no posted answer in the inspected source/listing. These are companions above the original domain, with prior coefficient attribution to A41/A80/A51; bounded search is not an exhaustive external-priority proof.

## 1. Literal normalization and exact coefficients

Use L,R,D,Delta,Gamma,Sigma,A,C,B2 as defined in the dossier. Expanding D on the cell [m,m+1] gives
\[
aD=m^{-a}+(m+1)^{-a}-x^{-a}-[m(m+1)]^{-a}x^a,\qquad
D'=x^{-a-1}-[m(m+1)]^{-a}x^{a-1}.
\]
Thus integration by parts on every cell gives L=I+a J, with I=integral_1^n x^(-a-1)(n-x)^(-a) dx and J=integral_1^n D(x)(n-x)^(-a-1) dx. The final boundary is zero because D=O(n-x) and a<1; the resulting J is integrable. The two exact derivative identities
\[
(x^{-a}(n-x)^{1-a})'=-an x^{-a-1}(n-x)^{-a}+(2a-1)x^{-a}(n-x)^{-a},
\]
\[
(x^a(n-x)^{1-a})'=an x^{a-1}(n-x)^{-a}-x^a(n-x)^{-a}
\]
give cancellation of the identical (n-1)^(1-a) endpoint terms. Full symmetric beta substitution and subtraction of the segment [0,1] yield exactly
\[
H=n^{a+1}(L-R)=Cn^{1-a}-(2a-1)P_n/a-U_n/a+aV_n,
\]
where P,U,V are the three normalized integrals of A61, and C=(2a-1)B(1-a,1-a)/a. In particular, beta is symmetric, not B(a,1-a).

For S_N=sum_{m=1}^N m^(-a), finite integration gives
\[
a\int_1^N D=\frac{2a}{a+1}\left(S_N-\frac{N^{1-a}}{1-a}\right)+\frac a{1-a}-\frac a{a+1}N^{-a}.
\]
The usual integral-subtracted power sum converges to zeta(a) for 0<a<1 (equivalently group its even/odd subsequences to obtain the convergent eta continuation). Consequently A=a(2 zeta(a)-1)/(a+1), K=-A(1/2)=(1-2 zeta(1/2))/3, d=K/(4pi). This matches the already established exact zeta result and the target's d.

For the other moment let T_N=sum_{m=1}^N m^(1-a), Sigma_N include k=1..N. Integrate the expanded cell expression after multiplying by x, and integrate t(1-t)(k-t)^(-a-1) by parts after x=k-t. The finite identities are
\[
\Gamma_N=\frac1{2(2-a)}+\frac2{a+2}(T_N-N^{2-a}/(2-a)-N^{1-a}/2)-\frac{N^{-a}}{2(a+2)},
\]
\[
a(1-a)\Sigma_N=2N^{2-a}/(2-a)+N^{1-a}-2T_N.
\]
At x=0 the polynomial boundary is O(x^(1-a)), so no singular boundary remains. Taking limits gives Gamma+a(1-a)Sigma/(a+2)=1/[2(2-a)]. Therefore
\[
B_2=\frac{a^2(a^2+a+1)}{a+2}\Sigma-\frac{a(a+1)}{2(a+2)}.
\]
The k=1 term of Sigma is 1/[(1-a)(2-a)]; hence B2 >= a(a^2+2a-1)/[2(1-a)(2-a)]>0 on the target strip. The cell bound below gives Gamma <= (a/6)(2+2+2/3)<2/5, and Sigma <= 1/[(1-a)(2-a)]+(1/6)sum_{j>=1}j^(-a-1)<15/8. Dropping the negative rational term in B2 gives B2<4/5.

## 2. First-correction remainder, reconstructed

For m>=1, x=m+t, the exact triple integration kernel is
\[
D_a(m+t)=a\int_0^t\int_t^1\frac{q^a}{(m+s)(m+r)}\,dr\,ds,\quad
q=\frac{(m+s)(m+r)}{m(m+1)(m+t)}.
\]
The upper bound follows from q<=1/m and the denominator >=m^2. The sharper lower bound follows directly from the two power derivative averages, each >=(1+1/m)^(a-1) relative to m^(a-1), and denominator ratio <=(1+1/m)^(2a). Thus
\[
a m^{-a-2}t(1-t)(1+1/m)^{-2}\le D_a\le a m^{-a-2}t(1-t).
\]
Integrating t(1-t) yields 1/6. Put M=floor(n/2), K'=n-M, for n>=20. Split V at M, Taylor-expand the left factor, and translate the right cells m=n-k. After multiplication by n the remainder after (a+1)Gamma+a Sigma is exactly E_L+E_R-(a+1)Gamma_tail-n Delta_tail-a Sigma_tail, with E_L,E_R the two nonnegative Taylor/endpoint excesses of A61. Nonnegativity of the right excess uses n^(a+2)D>=a(n/m)^a(n/(m+1))^2 t(1-t)>=a t(1-t).

Here are independent bounds on the complete five terms for 1/2<=a<=51/100. The second Taylor coefficient on x/n<=1/2 is <=(a+1)(a+2)2^(a+2)<22. Also
\[
\int_1^M x^2D\le (a/6)\sum_{m<M}(m^{-a}+2m^{-a-1}+m^{-a-2})<(2/5)n^{1-a}.
\]
Indeed the bound is at most (17/98)n^(1-a)+129/200; n^(1-a)>3 and 17/98+43/200<2/5. Thus E_L<9 n^-a. On right cells n/m<=21/10 and a(a+2)(21/10)^(a+2)<9; MVT gives the numerator excess <=9(k/n)t(1-t). The k=1 weighted integral is <3/2; k>=2 contributes <=(1/3)(k-1)^(-a) after multiplying by k. Hence E_R<9[1/2+100/147]n^-a<11 n^-a. The three tails are bounded, respectively, by n^-a, n^-a/3, n^-a/3 using the decreasing integral test:
\[
\Gamma_{\rm tail}\le M^{-a}[1/6+a/(6M)+a/(6M^2)+a/(6(a+1)M)]<(1/5)M^{-a},
\]
\[
n\Delta_{\rm tail}\le(n/M)^{a+1}n^{-a}[a/(6M)+a/(6(a+1))],
\quad a\Sigma_{\rm tail}\le K'^{-a}(1+a/K')/6.
\]
The bounds use M,K'>=10, n/M<=21/10, 2^a<3/2. All endpoint integrations converge. Hence the scaled V error is between -(5/3)n^-a and 20n^-a. For P,U use 0<=(1-t)^(-a)-1-at<a t^2 for 0<t<=1/20 (its second Taylor coefficient <a). The two weighted continuous errors sum to less than [(2a-1)/(3-a)+1/(a+3)]/n^2<1/n^2. The constant and linear terms combine to A and B2; since a<=.51, 20a+1<12. This proves the literal uniform bound
\[
H_n=Cn^{1-a}+A+B_2/n+r_n,\qquad |r_n|<12n^{-a-1}.
\]
The elementary power constants used here follow from 2^(4/7)<3/2, sqrt2<17/12, sqrt(21/10)<29/20, log2<3/4, log(21/10)<1, and exp(t)<=1/(1-t); substituting the strip endpoint gives (a+1)2^(a+2)<35/4 and (21/10)^(a+2)<13/2. These bounds cover all n>=20, not merely root indices. At n>=10000 the combined last two terms have absolute value <(4/5+12/100)/n<1/n.

## 3. Uniform derivatives and an independent root corridor

In the kernel above, h=-log q lies between log m and log(m+1). The successive first and second derivatives of a times the kernel are (1-ah)K_a and (ah^2-2h)K_a. Bound K_a by m^-5/2, h by log m+3/4, and use the summable bounds sum m^-5/2<5/3, sum m^-5/2 log m<2, sum m^-5/2 log^2 m<3 (log m<=sqrt m). Multiplication by the triple-cell volume 1/6 gives |Delta'|<3989/7200, |Delta''|<16061/9600. The same domination holds on a slightly wider compact exponent interval. Writing the rational part of A as -1/(1-a)+1/(1+a) gives
\[
|A''|<2(3989/7200)+(.51)(16061/9600)+2/(.49)^3<20.
\]
Also |A'|<7 on the strip by the same bounds and Delta<(.51)(5/3)/6. At a=.5 the derivative is A1=Delta+.5Delta'-40/9, as claimed.

Write B(a)=B(1-a,1-a), b=1-a. Symmetry of the integral, (1-x)^(-a)<3/2 on the half interval and -log(1-x)<3/4 give positive derivative moment bounds
\[
B<3/b,\quad B'<3(1/b^2+3/(4b)),\quad B''<3(2/b^3+3/(2b^2)+9/(16b)).
\]
They follow by extending the upper integral to [0,1] and using integral x^(b-1)(-log x)^j=j!/b^(j+1). This supplies the differentiating domination, including endpoints. Define g(delta)=4B(.5+delta)/(1+2delta), so C=delta*g. Its exact second derivative gives |g''|/2 <6(2/b^3+11/(2b^2)+185/(16b))<400. The sine-square substitution gives B(.5)=pi and B'(.5)=4pi log2 (reflection/double-angle integration of log sin). Thus g(0)=4pi, g'(0)=4pi c with c=4log2-2 in (0,1), and |g-4pi(1+c delta)|<400 delta^2 for positive delta. Taylor gives |A+K-A1 delta|<10delta^2.

For completeness, rederive the finite corridor without the older V bound. The cell sum yields Delta(.5)<=5/36, K>=91/72. Direct first-cell integration gives 2/[3sqrt2(1+sqrt2)^3]<1/25; the remaining sum is <1/18, so Delta(.5)<43/450 and K>1157/900. The elementary tangent addition and alternating arctan bounds give 31/10<pi<63/20. At delta=1/(10sqrt n) and n>=10000, the main term is at most (63/50)(1+1/1000+34/1000000); A<=-K+7delta and the last two terms have magnitude <1/n. Thus H<0 by the negative margin in FixedOnset31.alternate_corridor. At delta=1/(9sqrt n), log n/sqrt n<1/10 (decreasing for n>=10000, log10000<10), so exp(-delta log n)>89/90. The main term exceeds (62/45)(1-34/810000)(89/90), and H>0 even after subtracting 4/3+7/900+1/10000. Unique-root sign classification gives the strict corridor 1/10<z=delta_n sqrt n<1/9. At the actual root, |g/(4pi)-1|<2delta_n; the exact equation yields
\[
|z-d|<\frac{1}{\sqrt n}\left(\frac{\ell+2}{81}+\frac7{108}+\frac1{1200}\right)<\frac{\ell}{32\sqrt n},
\qquad \ell=\log n>8.
\]
The first term comes from z delta(ell+2), the second from |A+K|/(4pi), the third from 1/(12n) and sqrt n>=100. This is an independent proof of the required leading bound.

## 4. Exact second-order and inverse identities: ACCEPT

Put k=A1/(4pi), Q(x)=(ell-c)x^2-kx. At the actual root expand exp(-delta ell) with |exp(-t)-1+t|<=t^2/2 and |exp(-t)-1|<=t for all t>=0. The product error is bounded by z delta^2[2pi ell^2+4pi c ell+400]; adding A Taylor and the finite correction gives
\[
z-d=Q(z)/\sqrt n-E/(4\pi),\quad
|E|<z\delta^2(2\pi\ell^2+4\pi c\ell+400)+10\delta^2+1/n.
\]
Here d<1/9, |k|<7/12, and Q(d)=d^2 ell+e with e=-c d^2-d k. Subtract and divide by sqrt n. The four coefficients in units ell^2/n^(3/2) are respectively:
(1/32)(2/9+7/(12*8))=85/9216 for Q(z)-Q(d), (1/729)(1/2+1/8+400/(12*64))=55/34992 for the product, 5/31104 for A and 1/768 for the finite correction. Their sum 27451/2239488<1/64 proves the exact frozen theorem. No derivative of r_n is taken.

For the inverse, d>1/10 by K>=91/72 and pi<63/20; |e|<25/324<2/25. The derivative of M=d^2/delta^2+[4d^2 log(d/delta)+2e]/delta is negative for delta<=1/900 because log(d/delta)>4 and the second numerator is >4(1/10)^2*5-4/25>0. At an exact root j, let u=sqrt j, w=delta_j u, h=w-d, s=d^2 log j+e, R=u^2 h-u s. Then |R|<ell^2/64 and |h|<ell/(32u). Direct cancellation gives
\[
j-M(\delta_j)=-u^2h^2/w^2+2R/w+(4d^2u/w)\log(w/d).
\]
Since w,d>1/10, log difference is <=10|h|. Term bounds in units ell^2 are 25/256, 5/16 and 25/1296 (ell>8), summing to <1/2. For 0<delta<=.001, the corridor and all-index strict sign ordering imply floor(1/(100delta^2))+1<=N<=ceil(1/(81delta^2)), so N>=10001 and N<delta^-2. In particular both neighboring root indices are in range and delta_N<delta<=delta_(N-1), with the upper equality allowed. Decreasing M sandwiches M(delta) between M(delta_(N-1)) and M(delta_N). The exact-root estimate therefore gives -2L^2<N-M<1+2L^2, L=log(1/delta), and absolute error <3L^2. This verifies all frozen claims including strict integer correction. A47's independent stronger constants are a separate author scope, not reviewed here.

## 5. New theorem: a shrinking window using fixed coefficients only

**Author-level extension by Agent31, separate from the ACCEPT above.** Define W(delta)=-A(.5+delta), g(delta)=C(.5+delta)/delta with its analytic extension at zero, K=W(0), d=K/(4pi), and fixed constants
\[
p=(\log(W/g))'(0)=-A_1/K-c=e/d^2,\quad
q=\tfrac12(\log(W/g))''(0),\quad B_{20}=B_2(1/2).
\]
These are fixed exact numbers; the derivatives below are justified by convergent integrals. In particular q=(W''(0)/K-W'(0)^2/K^2-(\log g)''(0))/2; B20=-(28 zeta(-1/2)+3)/20 by the existing exact moment evaluation. For t=log(d/delta), put P=4t+2p, Q_*=8t+4p+2q, and
\[
\boxed{T(\delta)=d^2/\delta^2+d^2P/\delta+d^2(Q_*+P^2/2)-2B_{20}/K.}
\]
For every 0<delta<=1/1000, with L=log(1/delta), R_*=2delta L^3, the first strict failure satisfies
\[
\boxed{\lfloor T-R_*\rfloor+1\le N_{\rm first}(1/2+\delta)\le\lceil T+R_*\rceil.}
\]
In particular, if dist(T,Z)>R_* then N_first=ceil T. The radius tends to zero; only fixed coefficients at the half exponent are evaluated, unlike the prior variable-coefficient Y. This adds the full log-squared/log/constant term to the two-fixed-coefficient M, not merely a smaller constant multiplying its old log-squared error. The theorem preserves the integer endpoint; it does not assert that every sufficiently small delta has unambiguous rounding.

### 5.1 Third derivative bounds and logarithmic expansion

The same kernel as in section 3 has third derivative (3h^2-ah^3)K_a. Since (log x)^3<=2x for x>=1 (maximum of log^3(x)/x is 27/e^3<2), sum m^-5/2 log^3 m<6. Consequently sum m^-5/2 h^2<111/16 and sum m^-5/2 h^3<1077/64; |Delta'''|<62709/12800. All differentiations have summable domination locally in a. On .5<=a<=.501, W'>0 since its rational derivative >=4 and |Delta+aDelta'|<1. Hence 5/4<K<=W<=2a/(1-a^2)<7/5. From the first/second bounds and the third derivative of the rational part,
\[
|W'|<5,\quad |W''|<20,\quad |W'''|<110.
\]
For B''' the same log moment integral gives B'''/B<6/b^4+(9/2)/b^3+(27/16)/b^2+(27/64)/b<151, using B>=pi>3, b>=.49. Similarly B'/B<23/4 and B''/B<25. The analytic logarithmic identities imply
\[
|(\log W)'''|<110/(5/4)+3(20)(5)/(5/4)^2+2(5/(5/4))^3=408,
\]
\[
|(\log g)'''|<151+3(25)(23/4)+2(23/4)^3+16.
\]
The last 16 bounds the third derivative of -log(1+2delta). Thus Taylor for phi=log(W/g) gives phi=log d+p delta+q delta^2+r delta^3 with |r|<232. Also |p|<5 by |W'(0)|/K<4 and c<1, and |q|<(20/(5/4)+4^2+25+(23/4)^2+4)/2<48. No remainder differentiations occur.

Let b=.5-delta and X=(W/(delta*g))^(1/b). The exact cleared-denominator identity is
\[
\log X=2t+P\delta+Q_*\delta^2+
\frac{16t+8p+4q+2r}{1-2\delta}\delta^3.
\]
Here 0<t<L, L>6, delta L<.007 (delta log(1/delta) increases in the range and log1000<7). The latter follows from e>27/10 and (27/10)^7>1000; L>6 follows from e<3. Hence |P|<6L, |Q_*|<28L, and the final remainder is <133 delta^3 L. Put v=log X-2t; then |v|<(61/10)delta L<1/20, |v-delta P|<29delta^2L, and |v+delta P|<(121/10)delta L. The exponential third Taylor remainder is bounded by exp(|v|)|v|^3/6<40delta^3L^3, using exp(|v|)<20/19. The square replacement costs less than 176delta^3L^2. Therefore
\[
|e^v-1-\delta P-\delta^2(Q_*+P^2/2)|
<(133L+176L^2+40L^3)\delta^3.
\]
Multiply by d^2/delta^2 and use d<1/9, L>6: (133/36+176/6+40)/81<1. This proves
\[
|X-(T+2B_{20}/K)|<\delta L^3.
\]

### 5.2 The varying correction differs by less than 23delta

The derivative integrands for Gamma and Sigma are integrably dominated. For Gamma use x<=2m, h<=log(m+1), and sum m^-3/2<3; log m<1.5 m^1/4 (maximum 4/e<1.5) gives sum m^-3/2 log(m+1)<15/2+9/4. Hence |Gamma'|<(3+.51(15/2+9/4))/3<3. For Sigma, the k=1 derivative is bounded by integral (1-t)^(-a)(-log(1-t))<=1/b^2; k>=2 contributes <=(1/6)sum j^-3/2 log(j+1). Thus |Sigma'|<6. Differentiating the explicit formula for B2 yields |B2'|<8 (bound each product and rational denominator using a<=.51, Gamma<.4, Sigma<15/8). For Wb on the narrower strip, Wb>(5/4)(499/1000)>3/5 and |(Wb)'|<=5/2+7/5<4. With B2<4/5 the derivative of B2/(Wb) has magnitude <8/(3/5)+(4/5)4/(3/5)^2<23. Set Y=X-B2/(Wb), as in A61. Then
\[
|Y-T|<\delta L^3+23\delta.
\]

### 5.3 Strict sign bracket at actual integer indices

This uses the first-correction estimate proved in section 2 and the independently verified strict staircase, not the pending exact-index review. Since g<13 from section 3's Taylor bound and W>5/4, X^b>1/(11delta)>=1000/11>90. In particular X>(1/(11delta))^2>8000 and X^-a<11delta. Put rho=25 X^-a<275delta<=.275. As |Y-X|<4/3, the two integer indices n_-=floor(Y-rho), n_+=ceil(Y+rho) both lie within distance 3 of X and exceed 20. For F(s)=C s^(b+1)-Ws, F(X)=0 and F'(X)=Wb. For |s-X|<=3, F''(s)=Wb(b+1)(s/X)^(-a)/X<2/X, since W<7/5, b<=.5 and X>8000. Taylor yields |F(n)-Wb(n-X)|<9/X<.1 X^-a. The first-correction remainder gives |nr_n|<12n^-a<13X^-a in this band. Hence
\[
|nH_n-Wb(n-Y)|<14 X^{-a}.
\]
At n_-, n_+ the center term is at most -Wb rho and at least Wb rho respectively, with Wb rho>15X^-a. Their signs are therefore strictly negative and positive. The verified all-index sign ordering now gives n_-+1<=N_first<=n_+.

Finally L>27/4: e<11/4 and (11/4)^27<1000^4. Since 275+23=298<(27/4)^3, the combined displacement |Y-T|+rho is <2delta L^3. Monotonicity of floor and ceiling proves the displayed theorem, including exact-integer and equality cases. No approximation to a coefficient function at the varying parameter is used in the center. All scalar comparisons are exact; a 70-digit diagnostic (not proof) at delta=10^-6 gives T approximately 10816562869.6775069861 and R_* approximately .005274, consistent with the previously certified exact onset. This diagnostic is not itself a certified evaluation of T.

## Verification scope

[FixedOnset31.lean](../formal/FixedOnset31.lean) was run locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. All ten named declarations compiled; nine use only propext, Classical.choice, Quot.sound, and the integer log cutoffs are axiom-free. The exact denominator-cleared log expansion and rational constant comparisons are kernel checked; the real analytic estimates and original correspondence are the written proof above. The new shrinking fixed-coefficient theorem awaits independent nonauthor reviews and scoped priority evaluation; it does not count as another original solution.

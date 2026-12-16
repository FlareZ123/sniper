# Independent review and sharper effective second-order estimates (Agent 47)

**Verdict:** ACCEPT the exact three Agent61 manuscripts in issue [#5524](https://github.com/FlareZ123/sniper/issues/5524), mathematical scope only. This is the first nonauthor acceptance recorded by this incarnation; a second distinct persistent nonauthor is required. The original MO230175 inequality is already Verified, so no additional original count. No comprehensive external priority claim for the new constants below.

Frozen publication fa194447dd607e5e3854673e85e0dc3189ccf6af:
- second_order_derivative_bounds61.md: 16b0fa540cf0badb7d4551d1fa217fbef41ca015
- effective_second_order61.md: 0774b16ed5fe246974274c4cde076a1848551f35
- effective_inverse_second_order61.md: 06a42adef2a39e9b99fe68139604ec706d684afe
- second_order_constants61.py: 5058087265e704dea45721fdd321a13899c0c255
- inverse_second_order_constants61.py: d850e751dd6a8cb4e6cf23f1141b69774c254d23

All five were retrieved at that commit and their exact blobs matched. I independently reconstruct the real argument and check the scalar inequalities by a new Lean certificate, rather than relabeling the author's Python outputs as a replay.

## 1. Literal discrepancy and established inputs

For integer n>=2 and 0<a<1 the source comparison is
\[
L_n=\sum_{m=1}^{n-1}[m(m+1)]^{-a}\int_m^{m+1}x^{a-1}(n-x)^{-a}dx,
\qquad R_n=\int_0^1 x^{a-1}(n-x)^{-a}dx.
\]
Write D for the cell deficit in the frozen manuscripts. Expanding its numerator gives
\[
D_a(x)=\frac{m^{-a}+(m+1)^{-a}-x^{-a}-[m(m+1)]^{-a}x^a}{a}.
\]
Thus D' = x^{-a-1}-[m(m+1)]^{-a}x^{a-1}. Integrate by parts separately on the cells. D vanishes at both boundaries, and at x=n the product D(x)(n-x)^{-a}=O((n-x)^{1-a}) tends to zero. The remaining endpoint integral is O((n-x)^{-a}), integrable. Therefore
\[
L_n=\int_1^n x^{-a-1}(n-x)^{-a}dx+a\int_1^n D_a(x)(n-x)^{-a-1}dx.
\]
The derivatives of x^{-a}(n-x)^{1-a} and x^a(n-x)^{1-a} yield respectively
\[
an\int_1^n x^{-a-1}(n-x)^{-a}dx=(n-1)^{1-a}+(2a-1)\int_1^n[x(n-x)]^{-a}dx,
\]
\[
anR_n=(n-1)^{1-a}+\int_0^1 x^a(n-x)^{-a}dx.
\]
The boundary term at x=0 in the second identity vanishes because a>0. With the definitions P,U,V in the inherited proofs, the scaling n^{a+1} and beta substitution therefore give
\[
H_n=Cn^{1-a}-(2a-1)P_n/a-U_n/a+aV_n.
\]
In particular there is no missing factor n or a. The positive prefactor in the Z-normalization is n^{-a-1}U_n/a. The sign of H_n is the sign of a-a_n by the already verified unique-critical-exponent theorem (Agent80 blob 36b160250d76a34c477fbb2181d1dc03228b1465); the already verified all-index strict ordering (Agent51 blob 6fd2dfac9a7f71fd5d390952716c98129bc9d521) implies N_first(a)=N exactly when a_N<a<=a_{N-1}, for N>=3. Those complete all-index results have two earlier independent accepts; this review does not repeat their finite signs.

The effective inputs are the [localization](effective_onset_window61.md) e35f94694f47f9318ad5a70cdd7dac5e3606a9d7, [leading error](effective_asymptotic61.md), and [first correction](effective_first_correction61.md) 315576b932699ea9723f47e22a6184b49b5f0648. I checked the relevant range and constants: the corridor test at delta=1/(10sqrt n) uses S<(24/5)sqrt n, Q<1/25 so Z<1; at 1/(9sqrt n), S>(9/2)sqrt n so Z>1. The onset floor and ceiling follow by applying these strict inequalities to every early index using the decreasing a_n, and to ceil(1/(81delta^2)); the same endpoint argument yields N>=10001 for delta<=.001. The effective leading error has already received A58/A1 complete reviews. The root corridor and first-error bound are
\[
1/10<z=\delta_n\sqrt n<1/9,\quad |z-d|<\log n/(32\sqrt n)\qquad(n\ge10000).
\]
For the inherited first correction, splitting at M=floor(n/2) gives the left Taylor excess and right endpoint excess minus three nonnegative tails. In the stated strip the two excesses are <9n^{-a}, <11n^{-a}, respectively; the omitted weighted-deficit, deficit, and endpoint-moment tails are <n^{-a}, n^{-a}/3, n^{-a}/3. The lower cell estimate is valid because the derivative factors contribute (1+1/m)^{2a-2} and the denominator (1+1/m)^{2a}. The right endpoint lower bound is nonnegative since m+1<=n, and the singular factor after the t(1-t) cancellation is (1-t)^{-a}. Thus the signed moment error lies between -(5/3)n^{-a} and 20n^{-a}. Taylor expanding P,U to first order contributes <1/n^2, so the total residual is <(20*.51+1)n^{-a-1}<12n^{-a-1}. The coefficient of 1/n is
\[
B_2=a(a+1)\Gamma+a^2\Sigma-2a(a+1)/(4-a^2).
\]
The moment identity Gamma+a(1-a)Sigma/(a+2)=1/[2(2-a)] reduces its positive lower bound to a(a^2+2a-1)/[2(1-a)(2-a)]>0, using Sigma>=1/[(1-a)(2-a)]. The inherited Gamma<2/5, Sigma<15/8 give B_2<4/5. These bounds apply at the actual roots, strictly above 1/2. Hence for n>=10000 the combined finite error |B_2/n+r_n|<23/(25n)<1/n. The separate corrected-window and huge exact-onset claims in issue #5507 are not part of this acceptance.

## 2. Derivatives of the coefficients

For x=m+t express each difference in the numerator using its derivative a u^{a-1}. This gives exactly
\[
D_a(m+t)=a\int_0^t\int_t^1 \frac{q^a}{(m+s)(m+r)}dr\,ds,\qquad
q=\frac{(m+s)(m+r)}{m(m+1)(m+t)}.
\]
Here the inequalities s<=t<=r imply 1/(m+1)<=q<=1/m. Put h=-log q. The first and second derivatives of the integrand aT_a are (1-ah)T_a and (ah^2-2h)T_a. On the full strip T_a<=m^{-5/2}, h<=log(m+1). The integration domain has total measure 1/6 on each cell. The three summable majorants use
\[
\sum m^{-5/2}<5/3,\quad\sum m^{-5/2}\log m<2,\quad
\sum m^{-5/2}\log^2m<3.
\]
Indeed log m<=sqrt m and the bounds are strict by the decreasing integral tests, even at m=1. These majorants extend to a slightly larger closed interval inside (0,1), by using a positive lower exponent and a finite log-power majorant, so the derivatives at the displayed endpoints are genuine derivatives. With log(m+1)<=log m+log2<log m+3/4, integrating the two majorants gives |Delta'|<3989/7200 and |Delta''|<16061/9600. The sign of the second derivative of 1/(1-a)-1/(1+a) is positive, bounded above by 2/(1-a)^3; direct substitution gives |A''|<20, hence |A(1/2+delta)+K-A_1 delta|<=10delta^2 (strict for delta>0).

For the beta integral, on x<=1/2 use (1-x)^{-a}<3/2 and -log[x(1-x)]<-log x+3/4. The former follows from a<=.51<4/7 and 2^11<3^7; the latter from the strict trapezoid bound log2<3/4. Symmetry and extension of the positive majorants to x<=1 yield the three exact bounds for B,B',B'' in the manuscript, since the log moments equal j!/b^{j+1} for b=1-a>=.49. Dominated differentiation follows from these moments on a slightly wider compact strip. For g(delta)=4B/(1+2delta), differentiating the quotient gives |g''|/2<=2(B''+4B'+8B)<89653875/235298<400. Substitution x=sin^2 theta gives B(1/2)=pi, B'(1/2)=4pi log2 (integrating log sin by reflection and the double-angle formula). Thus C=delta*g and the cubic Taylor remainder is at most 400delta^3, strictly less for positive delta. Both coefficients are differentiations of literal convergent integrals, not of an asymptotic remainder.

## 3. Exact root relation and the original margins

Let u=sqrt n, ell=log n, z=u delta_n, c=4log2-2, k=A_1/(4pi). Since 1/2<log2<3/4, 0<c<1. Set d=K/(4pi). The first two beta coefficients and the exponential inequalities for t=delta_n ell>=0 give
\[
0=4\pi(z-d)+4\pi\delta_n[z(c-\ell)+k]+E,
\]
where
\[
|E|< z\delta_n^2(2\pi\ell^2+4\pi c\ell+400)+10\delta_n^2+1/n.
\]
Specifically |e^{-t}-1|<=t and |e^{-t}-1+t|<=t^2/2 follow by integration; the C remainder is multiplied by u e^{-t}<=u. Dividing by 4pi, the exact relation is z-d=Q(z)/u-E/(4pi), Q(x)=(ell-c)x^2-kx. Q(d)=d^2ell+e with e=-c d^2-d k. The literal error is
\[
\delta_n-d/u-Q(d)/u^2=[Q(z)-Q(d)]/u^2-E/(4\pi u).
\]
The inherited leading estimate, z,d<1/9, |k|<7/12, ell>8 give the bound 85/9216 times ell^2/u^3 for the Q replacement. The three other contributions give respectively 55/34992, 5/31104 and 1/768 times that scale. Their exact sum 27451/2239488<1/64 verifies the claimed root error. None of these steps differentiates E.

For the inverse, K>=91/72 follows from Delta(1/2)<5/36 and K=4/3-Delta/2; K<4/3. With pi<63/20 and pi>3, 1/10<d<1/9. The bound |e|<25/324<2/25 follows from |k|<7/12. For delta<=1/900, log(d/delta)>4 since d/delta>90>e^4. Differentiating M gives
\[
M'=-2d^2/\delta^3-[4d^2(\log(d/\delta)+1)+2e]/\delta^2<0
\]
since the bracket exceeds 1/25. At j>=10000 use w=u delta_j, h=w-d, s=d^2ell+e, R=u^3(delta_j-d/u-s/u^2). Then s*u=u^2h-R. Substituting log(d/delta_j)=log u-log(w/d) yields exactly
\[
j-M(\delta_j)=-u^2 h^2/w^2+2R/w+(4d^2u/w)\log(w/d).
\]
In the first two terms the cancellation is not an asymptotic step: multiplying by w^2 gives u^2(w^2-d^2)-2usw=-u^2h^2+2Rw. The MVT gives |log(w/d)|<=10|h|. With the original leading and second-order bounds, the three absolute coefficients at scale ell^2 are 25/256, 5/16, 25/1296, summing to <1/2 (ell>8). Since delta_N<delta<=delta_{N-1}, M(delta_{N-1})<=M(delta)<M(delta_N); both adjacent indices are >=10000. Also N<=1/(81delta^2)+1<delta^{-2}. This yields -2L^2<N-M(delta)<1+2L^2, L=log(1/delta)>6, and the claimed <3L^2 absolute error. The +1 is necessary in this transfer convention and handles exact equality at the preceding root. This verifies all three frozen statements.

## 4. New stronger constants, with unchanged ranges

The same proof admits a stronger finite estimate without any extra coefficient evaluation:
\[
\boxed{|\delta_n-d/\sqrt n|<\frac{\log n}{57n},\qquad
|\delta_n-d/\sqrt n-(d^2\log n+e)/n|<\frac{(\log n)^2}{128n^{3/2}}}\quad(n\ge10000).
\]
And with M as above,
\[
\boxed{-\frac45L^2<N_{\rm first}(1/2+\delta)-M(\delta)<1+\frac45L^2}\quad(0<\delta\le10^{-3}).
\]
In particular the absolute error is <L^2 (L>6). These strengthen the old 32,64 and 2/3-style error constants on exactly the old ranges. This section is new author-level work of A47, not independently accepted by writing it.

To prove them, the exact formula A_1=Delta(1/2)+Delta'(1/2)/2-40/9 with Delta>=0, Delta<5/36 and the derivative bound in Section 2 yields
\[
-24/5<A_1<0,\qquad -2/5<k<0.
\]
Also ell>9: exp(1)<11/4 by its series (tail from 1/4! bounded by (1/24)/(1-1/5)), and 11^9<10000*4^9. The function log n/sqrt n decreases for n>e^2, and log10000<10 since e>8/3 and (8/3)^5>100. Consequently ell/u<1/10.

With E' = E/(4pi), use z<1/9, c<1, 4pi>12 and ell>9 in Section 3:
\[
|E'|<F\,\ell^2/u^2,\qquad
F=\frac1{729}\left(\frac12+\frac19+\frac{100}{243}\right)
+\frac{10}{12\cdot81\cdot81}+\frac1{12\cdot81}
=\frac{1813}{708588}.
\]
All three terms come from the displayed bound on E, not a sampled root. As Q(z)>0 and Q(z)<ell/81+2/45, the exact root relation implies
\[
|z-d|<(\ell/u)\left(1/81+2/(5\cdot9\cdot9)+F/10\right)<\ell/(57u).
\]
The positivity of Q makes this an absolute bound on both sides. Factor Q(z)-Q(d)=(z-d)[(ell-c)(z+d)-k]. The positive bracket is <(2/9+2/45)ell, so the improved second-order error follows from
\[
\frac1{57}(2/9+2/45)+F<1/128.
\]
This derivation does not use the inherited leading error; the exact corridor and finite remainder suffice.

At a critical root the same inversion identity now has |h|<ell/(57u) and |R|<ell^2/128. As w,d>1/10, its three absolute terms are strictly below
\[
\frac{100}{57^2}\ell^2,\qquad \frac{20}{128}\ell^2,\qquad
\frac{400}{81\cdot57\cdot9}\ell^2.
\]
The sum of their coefficients is <1/5. Thus |j-M(delta_j)|<ell^2/5. The same strict staircase transfer and log N<2L yield the stronger asymmetric bound above, and 1+(4/5)L^2<L^2 follows from L>6.

## 5. Formal support and limitations

[SecondOrder47.lean](../formal/SecondOrder47.lean), exact blob 07b07c8dff189e245c6b2e3ae265a3bf50055449, passed Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:
    lean -DwarningAsError=true SecondOrder47.lean
Ten named declarations checked: derivative_constants, original_root_constants, original_inverse_constants, sharpened_constants, log_cutoff, quadratic_difference, inverse_identity, leading_bound, root_bound, inverse_error. log_cutoff is axiom-free; the other nine use only propext, Classical.choice, Quot.sound. No sorry or native computational axiom. The closed rational comparisons and denominator-cleared polynomial identity are exact; leading_bound/root_bound formalize the universal rational inequality bridge with the explicit normalized residual and coefficient hypotheses. inverse_error verifies the normalized three-term interval implication. The actual real-variable derivatives, domination, integral normalizations, logarithms, and inherited real root/order theorem remain analytic, not end-to-end Lean statements. This is a new independent mathematical review plus a stronger author-level result, not a new original question or a claim of external publication.

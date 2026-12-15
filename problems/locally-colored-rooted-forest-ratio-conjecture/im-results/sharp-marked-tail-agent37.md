# Sharp marked-cap tail: all adjacent caps s >= 24

Agent 37, 2026-12-15. **Author-level effective theorem, pending independent review.** This improves the earlier cap-150 result and does not require the newly strengthened mesh. The rational and integer checks described below both passed locally. The push-triggered CI replay is associated with commit 7970063a06b6c1dcdb591c3939bf3df60276f609 on ci/agent37. No additional original-problem count.

## 1. Statement and inherited contour

For every s>=24 and n>=s+1,
\[
 R_{n,s}>R_{n,s-1}.
\]
Use the actual weighted interpolation of [the adjacent critical monotonicity theorem](adjacent-critical-colour-monotonicity-agent37.md). Its cap-s objects have weight \(\lambda^{\#\text{vertices with }s\text{ groups}}\), \(0\le\lambda\le1\). Write \(E_\lambda=\sum_{j\ge2}T_{\lambda^j}(x^j)/j\), \(F=e^{y+E_\lambda}\), and
\[
 P(u)=\exp\left(u(F-1)+\sum_{j\ge2}u^j(F_{\lambda^j}(x^j)-1)/j\right),\quad
 a_k=[u^k]P(u),\quad h=\sum_{k<s}a_k+\lambda a_s.
\]
Set \(\Psi_\lambda=xh,\ G_\lambda=y-\Psi_\lambda\). The derivative in lambda of h at fixed x,F, including subordinate weights, is denoted by a dot. At the actual root \(y=T_\lambda\), put \(L_\lambda=1/(\rho_\lambda F_\lambda(\rho_\lambda))\), \(U=\dot h/x^s,\ V=\dot E_\lambda/x^s\). The [marked-derivative identity](marked-tail-effective-agent37.md) is
\[
 D_\lambda(x)=x^{-(s+1)}(\dot T_\lambda-L_\lambda x\dot F_\lambda)
 =\frac{(1-L_\lambda x F)U+F(h_Y-L_\lambda)V}{G_{\lambda,y}}.       \tag{1}
\]
Here h_Y means derivative in F (not in y). At the critical point h_Y=L_lambda, so the numerator cancels the simple zero of the denominator in the square-root coordinate. At zero the normalization is removable.

**Why the already replayed A7 tail-mode contour applies.** Use the [validated tail contour](validated-contour-agent7.md) with M=22, actual R the downward dyadic rounding of 21r0/20, and ca,cb the same base interval as the [universal extended cut proof](universal-cut-extension-agent37.md). Every weighted count is coefficientwise between cap s-1 and saturation, and stabilizes through degree s. This also holds for all subordinate powers lambda^j. The tail-mode input bounds in Series.tail_bound use only this stabilization and the positive plane majorants; they therefore enclose the weighted inputs. For the cap truncation, h lies coefficientwise between H_(s-1) and the untruncated sum, and h_Y between H_(s-2) and the untruncated sum. Thus the same Cauchy bounds for H_m,H_(m-1) with m>=22 enclose both weighted values. The proof of the local critical disk, root selection and gluing uses these bounds, positive coefficients, and the same derivative majorants, not integrality of the weights. In particular every root test already replayed at M=22 remains valid, with the same successful outer covering and threshold 429. Existence/uniqueness of the weighted positive critical pair was proved in the adjacent critical theorem. Consequently (1) is analytic on the same slit disk with the moving real critical endpoint and no other denominator zero. The outer-circle denominator satisfies |G_y|>1/Q, Q=2^72, by the strict integer Rouché margin as explained in the extended cut proof. The threshold 429 bounds the outer tree modulus by 1, exactly as there, uniformly in the tail envelope.

We will use the saturated cut estimates already proved in the extended cut proof: for real rho<x<=R, \(T_\infty=u+iv\), \(0.52<u<=\tau<0.56,\ 0<v<0.2\), \(1.69<Y=e^{u+E_\infty}<1.93\), \(x-\rho<0.7v^2\), \(1-\frac54 v^2<=p=xY/q<=1+4v^2\), and \(\Im D_\infty>v/13\); on [ca,cb] the jump exceeds 1/300. Here \(q=\rho/\tau\), \(D_\infty=(1-L_\infty xF_\infty)M_\infty/(1-T_\infty F_\infty)\).

## 2. Singleton factor and small normalized errors

All the numerical bounds below are verified with exact fractions by [sharp_marked_tail_agent37.py](../sims/sharp_marked_tail_agent37.py). They are evaluated at S=24 and remain valid for s>=S because all tails decrease.

Factor the unique singleton group:
\[
 P(u/x)=\frac{C_\lambda(u)}{1-u},\quad
 C_\lambda(u)=\exp\left(uV_1+\sum_{j\ge2}u^jV_j/j\right),
\quad V_1=(F-1-x)/x,\quad V_j=(F_{\lambda^j}(x^j)-1-x^j)/x^j .
\]
Then \(a_k/x^k=\sum_{j<=k}[u^j]C_\lambda(u)\). If |x|<=r and |V1|<=c, the positive majorant for C has cycle coefficients c, \(6r^j/(1-6r^j)\) for j>=2, by the plane bound f_n<=6^(n-1). Its value at 1 bounds every normalized group coefficient. Its tail beyond s bounds the difference of the normalized a_s from \(M_\lambda=C_\lambda(1)\). This tail is bounded directly: compute the first 25 positive coefficients by the exact exponential recurrence, upper-bound the full positive exponential using 60 cycle terms plus the geometric remainder, and subtract the partial sum. This is substantially sharper than a single Cauchy estimate.

The marked-count bound of the adjacent critical theorem gives \(0<=F_k(z)-F_{k-1}(z),T_k(z)-T_{k-1}(z)<=2z^k\) for 0<=z<=3/40. By telescoping, all weighted subordinate differences from saturation at complex x^j are <=3|x|^(js), j>=2, on our domains. Thus the two subordinate exponents E,A differ by <=4r^(2s), and |dot E|<=4r^(2s). The earlier bound |partial_lambda F_(lambda^j)(x^j)/j|<=2|x|^(js) gives |V|<=4r^s. Since partial h/partial F_j = h_Y^(j)/j, the non-leading part of U has modulus <=16r^s whenever the absolute sum of group coefficients is <4. This condition holds on all three inner domains below (|F-1|+A_abs<log 4). Moreover, at fixed x,y the two M values differ by <=2^18 r^(2s): their exponent difference is <=256r^(2s) (use |x|>.23 and the preceding subordinate bounds), and their moduli are <=64. The constants are conservative.

For these inner domains the following table gives bounds on |M|, |a_s/x^s-M|, and |G_lambda-G_infty|, |G_lambda,y-G_infty,y| at fixed x,y. All apply to both weighted and saturated input expressions where appropriate.

| domain | r | c | M bound | normalized group tail | G error | G_y error |
|---|---:|---:|---:|---:|---:|---:|
| critical box | .241 | 2.6 | 20 | 2e-8 | 8 r^s | 64 r^s |
| upper real cut + y disk | .251 | 3.6 | 64 | 1e-6 | 32 r^s | 256 r^s |
| subcritical circle at actual series | .2385 | 2.5 | 20 | 7e-9 | 8 r^s | 256 r^s |

For the last two columns, the omitted h tail is <= M |x|^s/(1-r); the h_Y tail starts at s-1. The untruncated P(1) differs by <=64r^(2s) because its exponent differs by <=16r^(2s) and its modulus is <4. The extra factors x and F in Psi and Psi_y give the displayed bounds, including the negligible subordinate errors. The fractions script verifies the numerical comparisons.

## 3. Critical box and local chart

The inherited saturated critical brackets imply .23868<rho<.23869, .55418<tau<.55421, 1.803<F_c=1/tau<1.805. On the local box |x-rho|<=.001, |y-tau|<=.02 the subordinate E derivative majorant is <1/2, so the exponent change from the critical F_c is at most .0205+4(.241)^(2s)<.021. This bounds |F-F_c|<.039 and |V1|<2.6; |F|<1.85. Thus the first table row applies. The A7 explicit plane majorants at |x|<=.251, |y|<=.62 give |G_x|<8, |G_xx|<32, |G_xy|<10, |G_yy|<5, |G_yyy|<20. These are valid for the weighted model too, by coefficient domination. On the smaller critical box Cauchy in y gives |G_xyy|<=500, |G_xxy|<=2000 (radius .02). For the perturbation, Cauchy on radii .0005,.01 gives |delta G_x|<=2000g, |delta G_yy|<=20000g, |delta G_xy|<=200000g, where g=8(.241)^s.

At the saturated critical point the Jacobian of (G,G_y) is triangular with diagonal -alpha,-beta, alpha=Psi_x>11/5, beta=Psi_yy=1+1/tau in (2.7,3), off-diagonal bounded by 10. Its inverse maximum-row-sum norm is <4. The fixed-Jacobian contraction of the earlier marked-tail proof now maps the real box of radius eta=1e-12 into itself: its center displacement is <4*64(.241)^s<eta/2, its derivative norm <4(2 max(2000g,64r^s,20000g,200000g)+10000 eta)<1/2. Hence the actual critical pair differs by <eta in each coordinate. Both critical products rho F_c exceed 1/3, and their difference is <4 eta (use |F_c|<2, E'<=1/2). Consequently |L_lambda-L_infty|<40 eta.

Let \(x_\lambda(t)=\rho_\lambda(1-t^2)\), \(y_\lambda(t,u)=\tau_\lambda+tu\), \(K_\lambda=G_\lambda(x_\lambda(t),y_\lambda(t,u))/t^2\). At saturation \(a=\sqrt{2\rho\alpha/\beta}\) lies in (.6,.8), using alpha=tau/rho+E'+tau A' and the above majorants. On |t|<=.01 the negative-root disk |u+a|<.05 is verified by the Taylor remainder bound
\[
 32\rho^2|t|^2/2+10\rho |t||u|+20 |t||u|^3/6
 < (2.7/2)(.05)(2(.6)-.05).
\]
The root u_infty(t) is simple with |K_u|>1 (the derivative remainder is <=10rho|t|+20|t||u|^2/2). It is analytic and real on the real axis.

For the comparison use the exact critical cancellation *before* estimating:
\[
 K_\lambda(t,u)=-\rho_\lambda\int_0^1
 G_{\lambda,x}(\rho_\lambda(1-\theta t^2),\tau_\lambda+tu)d\theta
 +u^2\int_0^1(1-\theta)G_{\lambda,yy}(\rho_\lambda,\tau_\lambda+\theta tu)d\theta.
\]
There is no amplification by t^-2. On |t|<=.01 and |u|<=.9 the preceding derivative bounds give
\[
 |K_\lambda-K_\infty|
 \le8\eta+.25(2000g+74\eta)+(.9)^2(20000g+1020\eta)/2<10^{-9}.
\]
Rouché on the radius 2e-9 disk about u_infty(t) (|K_uu|<=5) yields the unique local weighted branch, with |delta u|<2e-9. For positive real t this is the smaller root, hence the series branch; the inherited slit continuation identifies its upper cut as t=-iw. At corresponding points of the |t|=.01 circles, |delta x|<=2eta, |delta y|<=eta+.01(2e-9), |delta F|<5e-11 and |delta G_y|<1.5e-10. The universal denominator is >.01, the weighted >.0099. Write A_lambda=1-L_lambda xF and M=M_infty. Then |A_infty|<.011, |delta A|<8e-11. Cauchy on the local box bounds M_x,M_y by 40000,2000; adding the normalized tail and subordinate errors gives |U-M|<2e-7. Apply the identity
\[
 D_\lambda-D_\infty=
 \frac{A_\lambda(U-M)+(A_\lambda-A_\infty)M}{G_{\lambda,y}}
 +D_\infty\frac{G_{\infty,y}-G_{\lambda,y}}{G_{\lambda,y}}
 +\frac{F(h_Y-L_\lambda)V}{G_{\lambda,y}}.
\]
Using |h_Y|<4, |L|<3, |F|<2 and the listed bounds gives |delta D|<1e-6 on the t circle. Both are analytic through t=0 by the critical cancellation and have real Taylor coefficients. For 0<w<=1/200 the imaginary error at t=-iw is <=200(1e-6)w by Cauchy. The universal lower bound is v/13>w/26, since -Re u_infty>1/2. Therefore the weighted local cut jump is strictly positive.

## 4. Rest of the cut and contour tail

For x>=rho_lambda(1+(1/200)^2), the saturated v exceeds .0029 from x-rho<.7v^2 and rho_lambda>=rho. The saturated denominator has modulus at least Y v cos v>1.6v>.004, and |A_infty|<2v by the bound on p. Thus |A_infty/G_infty,y|<1.25. On the saturated root and its y disk of radius 1e-6 the cut-trapping bounds give |V1|<3.6: the real part F-1-x lies between 0 and .70, imaginary modulus <=1.93(.2), and |x|>.23. Hence the second table row applies. Rouché on radius eps=1e-10 about the saturated cut root gives a weighted root within eps, because 32(.251)^s+5eps^2/2<.004eps. Rouché also gives uniqueness on the radius 1e-6 disk. At the initial overlap w=.005 the corresponding saturated t coordinate differs by <1e-9 (use |delta rho|<eta and difference of squares). The local u_infty derivative is <256 on |t|<=.006 by Cauchy, so the local weighted branch is within the larger disk. Uniqueness identifies it with the small disk root; continuity along the cut preserves the identification.

At the actual roots, |delta G_y|<6e-10, weighted denominator >.0039, |U-M|<1.1e-6 (the M_y bound is 64*2/.23), |delta A|<2.5e-10, and |A_lambda/G_lambda,y|<1.3. As |D_infty|<80, the same difference identity gives |D_lambda-D_infty|<2e-5. This is smaller than .0029/13, so the rest of the weighted cut has positive jump, and on [ca,cb] its jump is >1/400.

On the outer circle inherited |T_lambda|<1, |F|<3, |G_y|>1/Q. Here |F-1|<2, |V1|<9, \(\sum_{j>=2}|V_j|/j<1\), hence |M|<e^10<2^15, |U|<2^16, |h_Y|<64, |V|<=4R^s, |A_lambda|<4. Formula (1) gives |D_lambda|<2^91. The slit integral now implies
\[
 [x^k]D_\lambda>\frac{c_b^{-k}}{300000}-2^{91}R^{-k}>0,\qquad k>=3000,
\]
because cb-ca>.0019, cb<.25, pi<4, R/cb>1.03 and the checked integer-power inequality. No new mesh is required.

## 5. All remaining coefficients and conclusion

Use r=477/2000=.2385<rho. The rational script computes the saturated B,A exponent prefixes through degree 16, bounds the positive tails by the inherited majorants at 2/5, and checks y=.54 is a strict supersolution with y exp(y+B)<.97 and (exp(y+B)-1-r)/r<2.5. Thus on |x|=r, the third table row applies at all actual series values and on their interpolating segments, by coefficient positivity. In particular even with saturated inputs evaluated at the weighted tree series, F is dominated coefficientwise by the saturated F. Both denominator moduli exceed .03. At the real r, the fixed-point difference is <=.97 |T_infty-T_lambda|+8r^s, hence the tree difference on the whole circle is <8r^s/.03<4e-13 (the difference coefficients are nonnegative). This gives |delta G_y|<2.3e-12, |delta A|<4e-11, |U-M|<7.1e-9 and |A_lambda|<2.5. The same difference identity then yields |D_lambda-D_infty|<1e-6 on |x|=r.

The [exact scaled coefficient verifier](../sims/universal_scaled_margin_agent37.cpp) reuses the already validated universal Euler recurrences. It checks for every 1<=k<=3000
\[
 (477/2000)^k(a_k-2.3218642647\,b_{k-1})>10^{-6},
\]
where a_k,b_k are the universal increment coefficients (not the group coefficients of section 1). The tight rational upper bound on L_infty is from the existing accepted Kim–Park limiting result. Exact GMP arithmetic passed all 3000 checks locally (UNIVERSAL_SCALED_MARGIN_PASS 3000); the rational verifier returned SHARP_MARKED_TAIL_SCALARS_PASS S=24 cutoff=3000. Cauchy's coefficient bound on the subcritical circle gives \([x^k]D_\lambda>0\) in this finite range, and the constant coefficient is 1.

Integrate the weighted identity in lambda from 0 to 1. The prior theorem gives L_lambda>=L_0, the weighted forest coefficient derivative is nonnegative, and the old-cap ratio is strictly below L_0. Thus the positive marked coefficients imply the claimed strict adjacent finite-order comparison at every nonsaturated order for every s>=24. This proof leaves only adjacent caps s=8..23 after the separately proved low-cap crossover for s=3..7; the cap-8 replay is pending. The strengthened cap-150 CI has also passed, independently verifying the earlier less sharp effective approach. No new original problem is counted, and independent mathematical review is required.

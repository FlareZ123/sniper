# Bernstein deformations and half-order majorization: new noninteger-gap Fox–Wright regions (Agent 118)

Date 2026-12-12. Author-level analytic proofs, independent review and external priority pending. No new complete-original count. Source is Craven–Csordas (2006), (3.7), Problem 3.10 / Chasse 54: for nonnegative parameters c>=a+b,d>=0 determine when the sequence
\[
  \gamma_k=\frac{\Gamma(ak+1)\Gamma(bk+1)}{\Gamma(ck+d+1)}
\]
is a classical multiplier sequence. Here a,b>0,d=0, \(\delta=c-a-b\in(1,2)\); write \(\kappa=1+\delta\in(2,3)\). The unit-gap and gap>=2 results and the all-real one-numerator classification remain separate. This proves new explicit sufficient regions **in the residual real noninteger gap**, not the entire original.

## Results

1. For any nonzero Bernstein function
\[
 B(s)=u_0+u_1s+\int_{(0,\infty)}(1-e^{-vs})\,d\mu(v),\quad u_i\ge0,\quad\mu\ge0,\quad\int\min(1,v)d\mu<\infty,
\]
the function \(G_B(z)=\sum_{k\ge0}B(k)z^k/\Gamma(\kappa k+1)\) has exclusively simple negative zeros, except that zero is a simple zero when \(u_0=0\). There is exactly one zero in each of the explicit negative sample intervals in §1 (with the origin replacing the first interval if \(u_0=0\)). It remains so under a signed dilation perturbation of total variation <\(1/C_\kappa\), with explicit \(C_\kappa\) independent of \(B\).
2. The gamma quotient \(\gamma\) has exclusively simple negative EGF zeros whenever **one of \(t=a,b,a+b\)** satisfies
\[
 \max(A_t,A_t^{-1})-1<C_\kappa^{-1},
 \qquad A_t=\sqrt{\frac{t\kappa}{t+\delta}}.
\]
In particular the entire three lines \(a=1,b=1,a+b=1\) (other positive slope arbitrary or arbitrary positive split) and explicit neighborhoods uniform along these lines.
3. Put \(c=a+b+\delta,\ S=a+b+2\kappa,\ M=\max(c,2\kappa),\ m=\min(1,a,b),\ L=S-M-m\). A second sufficient region is
\[
 2c a b\kappa^2\le\frac94 M^2L^2m^2.
\]
In particular it covers **all \(a,b\ge1\) with \(a+b\le\delta+2\)**, and \(a,b\ge1,a+b\ge\delta+2,8ab\le9c\). It also covers mixed/small slopes satisfying the displayed criterion. Proof uses \(E_{\kappa,1/2}\), a uniform bound on its signed Hankel cut, and a common majorant of slope triples. The criterion is sufficient, not claimed necessary.

The EGF is entire of order \(1/\kappa<1\) by Stirling. Positive coefficients and exactly negative zeros imply LP+ by the genus-zero Hadamard product, and Pólya–Schur then gives the multiplier conclusion.

## 1. Bernstein deformation theorem

Let \(E=E_{\kappa,1}\), \(p=\cos(\pi/\kappa)>0,\ q=\sin(\pi/\kappa)>0\), \(\theta=\pi/\kappa\). Write \(E_R=E(-R^\kappa)\), \(M(R)=2e^{pR}/\kappa\). The exact negative-ray formula (A51 [real-gap-dilation-agent51.md](real-gap-dilation-agent51.md), exact blob cf64b1d0c80c81d84cccbdae4be4a6a9d4ae7471, §3) is
\[
 E_R=M(R)\cos(qR)+J(R),\quad
 J(R)=\frac{\sin\pi\kappa}{\pi}\int_0^\infty
 \frac{e^{-Rr}r^{\kappa-1}}{r^{2\kappa}+2r^\kappa\cos\pi\kappa+1}\,dr.
\]
The cut is nonnegative, decreasing, convex; \(J(0)=1-2/\kappa\). Since \(\kappa>2\), differentiation at zero is justified by domination (the differentiated tail is \(O(r^{-\kappa})\)). The series gives \(E'_R(0)=0\), so \(J'(0)=-pM(0)\), and \(-pM(0)\le J'(R)<0\) on the positive ray. Hence \(M+J\) strictly increases for positive R and \(-M+J\) strictly decreases. At \(R_j=j\pi/q,\ X_j=R_j^\kappa,\ j\ge1\), the sign of \(E_{R_j}\) is \((-1)^j\). More precisely \(J(0)/M(R_j)<1/8\): if \(x=\kappa-2\), the ratio is at most \((x/2)e^{-\pi\cot\theta}\le(x/2)e^{-3x/2}\le1/(3e)<1/8\). Both the positive and negative samples are strict same-sign records on \([0,R_j]\), since \(E_R\) lies between the two monotone envelopes. Also \(DE(-X_j)=(R_j/\kappa)E'_R(R_j)\) has sign \((-1)^j\), where \(D=z\,d/dz\).

Every summand in the Bernstein representation
\[
 G_B(z)=u_0 E(z)+u_1 DE(z)+\int_{(0,\infty)}[E(z)-E(e^{-v}z)]\,d\mu(v)
\]
has the correct sign at \(-X_j\); nonzero B gives a strictly signed sum. The integral is locally normally convergent (for small v the difference is O(v) on compact sets; at large v bounded). If \(B(0)=0\), \(B(1)>0\) and the root at zero is simple. Otherwise the value at zero is positive.

**Complex zero count.** First take finite \(\mu\). Then \(G_B=(u_0+\mu((0,\infty)))E+u_1DE-\int E(e^{-v}z)d\mu(v)\). We record the uniform contour estimates needed for the count, also to avoid incorrectly inferring real-rootedness solely from signs. Write \(z=R^\kappa e^{i\phi}\), \(|\phi|\le\pi\), \(s_0=R e^{i\phi/\kappa}\). The Hankel formula
\[
 E_{\kappa,\beta}(z)=\frac1{2\pi i}\int_{\mathcal H_{T,\psi}}
 \frac{e^s s^{\kappa-\beta}}{s^\kappa-z}\,ds
\]
is obtained by geometric expansion for T>R and Hankel's reciprocal gamma formula. Choose three fixed \(\psi\in(\pi/2,\pi)\) whose six ray-image arguments \(\pm\kappa\psi\) are pairwise distinct modulo \(2\pi\); at least one pair stays uniformly separated from \(\phi\). Shrink the contour to radius 1. On its rays \(|s^\kappa-z|\ge c_\kappa(|s|^\kappa+R^\kappa)\); on its unit arc \(\ge R^\kappa-1\). Its integral is O(\(R^{-\kappa}\)) uniformly for each fixed beta considered here. Residues at included roots \(s_i^\kappa=z\) are \(\kappa^{-1}s_i^{1-\beta}e^{s_i}\). At \(\beta=1\) the leading term away from the negative axis is \(\kappa^{-1}e^{s_0}\); near \(\phi=\pi\) also include \(s_{-1}=R e^{i(\phi-2\pi)/\kappa}\), and similarly at the lower end. All other terms are exponentially smaller. The derivative D has residue contributions \(\kappa^{-2}s_i e^{s_i}\) and uniform remainder O(\(R^{-\kappa}\)): differentiate the formula locally with a fixed separated contour, using integrand \(z e^s s^{\kappa-1}/(s^\kappa-z)^2\). These estimates also give global bounds \(|E(z)|\le C e^{\Re s_0}\), \(|DE(z)|\le C(1+R)e^{\Re s_0}\), enlarging C on bounded disks.

On \(|z|=X_j\), near \(\phi=\pi\) put \(w=\pi-\phi\). Then
\[
 s_{-1}-s_0=-2R_j q\sin(w/\kappa)-2i j\pi\cos(w/\kappa).
\]
For \(0\le w\le R_j^{-2/3}\) the second exponential has phase within \(O(R_j^{-1/3})\) of \(-2j\pi\) and modulus <=1; otherwise in the fixed endpoint neighborhood its modulus is exponentially small. Thus \(\kappa E(z)e^{-s_0}\) stays in the right half-plane with real part bounded below; endpoint values coincide, and \(e^{s_0}\) has net argument increase \(2j\pi\). E has exactly j roots inside. For DE instead use \(\kappa^2 DE(z)e^{-s_0}/s_0\); the adjacent exponential is multiplied by \(e^{-2i\theta}\). Its real part is at least \(\min(1,1+\cos(2\theta))+o(1)>0\). At upper and lower endpoints the quotient has arguments \(-\theta,+\theta\), respectively, by the strict sign of DE. Hence quotient argument change is \(-2\theta\), whereas \(s_0e^{s_0}\) contributes \(2\theta+2j\pi\). DE likewise has exactly j zeros counting the zero at 0. Both lower bounds are uniform on the circles (for fixed kappa). If \(u_1>0\), Rouché compares \(G_B\) to \(u_1DE\) on all sufficiently large circles; the remaining terms are O(\(e^{\Re s_0}\)). If \(u_1=0\), the positive coefficient \(u_0+\mu((0,\infty))\) is nonzero and the dilation integral is \(o(e^{\Re s_0})\) there by dominated convergence: the factor \(\exp(-(1-e^{-v/\kappa})pR_j)\to0\) for each v>0. Compare with E. The j real sample intervals \((-X_{i+1},-X_i)\), \(i=0,\ldots,j-1\), where \(X_0=0\), give j distinct zeros when \(u_0>0\); otherwise the j-1 intervals with i>=1 plus zero give j. The count exhausts the plane and proves simplicity and uniqueness. For general \(\mu\), truncate to \([1/n,n]\); the coefficients \(B_n(k)\le B(k)=O(1+k)\) give local uniform convergence. Hurwitz's theorem preserves real negative location and at most one zero counting multiplicity in each open sample interval, whose endpoint signs remain strict. At 0 use the coefficient already checked. This proves Result 1 without a finite-mass assumption.

## 2. Uniform signed-dilation stability

Let \(M_j=M(R_j),\ e_j=1-e^{-pR_j/2},\ c_\kappa=(1-e^{-pR_1/2})^2>0\). For \(0<t<1\), \(\Delta=(1-t)R_j\), the record-envelope argument gives
\[
 (-1)^j(E_{R_j}-E_{tR_j})\ge c_\kappa M_j(1-e^{-p\Delta}).
\]
For odd j this follows immediately by subtracting the decreasing exponential envelope \(-M+J\). For even j, compare \(M+J\) at the two arguments, and integrate its derivative \(\ge p(M(R)-M(0))\) on the final interval of length \(\min(\Delta,R_j/2)\). On this interval \(1-M(0)/M(R)\ge e_j\). If \(\Delta\le R_j/2\), this gives \(e_j M_j(1-e^{-p\Delta})\); otherwise at least \(e_j^2 M_j\). Both imply the stated bound. Meanwhile \(|E_R|\le9M_j/8,\ |E_R'|\le M_j+pM(0)\le3M_j/2\) for \(0\le R\le R_j\), so
\[
 \sup_{0\le R\le R_j}|E_R-E_{tR}|\le M_j\min(9/4,3\Delta/2).
\]
For \(0<\Delta\le1\) use concavity \(1-e^{-p\Delta}\ge\Delta(1-e^{-p})\), and for \(\Delta\ge1\) use monotonicity. The ratio of supremum to signed node value is at most
\[
 C_\kappa=\frac9{4c_\kappa(1-e^{-p})}.
\]
It also bounds the ratio for E (<=9/7) and, by dividing the difference by \((1-t)\kappa\) and taking t up to 1, for DE. Nonnegative integration/linear combination now gives the same bound for every \(G_B\). If \(\eta\) is a finite signed real measure on (0,infty) of TV norm \(<1/C_\kappa\), then
\[
 F(z)=G_B(z)+\int G_B(e^{-v}z)\,d\eta(v)
\]
preserves all strict sample signs, and multiplies each coefficient by \(1+\widehat\eta(k)>0\). For finite \(\mu\), the global bounds from §1 show this extra integral is little-o of the leading term of \(G_B\) on the counting circles, by the same dominated convergence (polynomial prefactor when \(u_1>0\)). Hence Rouché again counts j zeros. For infinite \(\mu\), approximate as before; the uniformly bounded coefficient perturbation permits the same local-uniform limit. All zeros are simple, negative except for the possible simple zero at 0.

## 3. A balanced beta-ratio Bernstein function and the three lines

For \(u,v>0\), put \(d_{u,v}=u^u v^v/(u+v)^{u+v}\) and
\[
 B_{u,v}(s)=d_{u,v}^{-s}\frac{\Gamma(us+1)\Gamma(vs+1)}{\Gamma((u+v)s+1)}.
\]
The floor carry \(N(t)=\lfloor(u+v)t\rfloor-\lfloor ut\rfloor-\lfloor vt\rfloor\) lies in {0,1}. With \(g_w(x)=(e^{x/w}-1)^{-1}\), \(K(x)=g_{u+v}(x)-g_u(x)-g_v(x)\), summing geometric series gives \(K(x)/x=\int_0^\infty e^{-xt}N(t)\,dt\). Trigamma's Laplace integral gives \((\log B)''=-\int x e^{-sx}K(x)\,dx\), and Stirling gives \((\log B)'(s)\to0\) (or integrate the second derivative and use \(\log B(s)=O(\log s)\)). Normalization at 0 therefore gives
\[
 \log B_{u,v}(s)=\int_0^\infty N(t)(1/t-1/(t+s))\,dt .
\]
This is finite since N vanishes near 0 and is bounded by 1. Truncate at T. Merge adjacent intervals where N=1 and write their distinct endpoints \(0<l_1<r_1<l_2<\cdots<r_h\le T\). The exponential of the truncated integral is
\[
 B_T(s)=\prod_i(r_i/l_i)(s+l_i)/(s+r_i).
\]
Every pole \(-r_i\) has strictly negative residue (own numerator negative, every other numerator/denominator ratio positive). Since \(B_T(0)=1\) and degrees agree, partial fractions give \(B_T(s)=1+\sum_i A_i s/(s+r_i)\), \(A_i>0\). It is a Bernstein function: \(s/(s+r)=\int_0^\infty(1-e^{-sx})r e^{-rx}dx\). As T increases \(1\le B_T(k)\uparrow B_{u,v}(k)=O(\sqrt{1+k})\) by Stirling. One may use the standard Bernstein pointwise-closure theorem or directly use local uniform convergence of the series. In the latter argument, for the unperturbed or perturbed series the strict signs at each fixed node persist with positive margin: the constant term E alone contributes a strictly signed value, all other Bernstein contributions are nonnegative in signed convention, and perturbation reduces the signed value by at most \(C_\kappa\|\eta\|_{\rm TV}\) times it. This supplies uniqueness/simplicity in the limit, not merely reality.

For the target gamma ratio normalize by \(D=a^a b^b\kappa^\kappa/c^c\). The EGF at \(z/D\) has coefficient \(W(k)/\Gamma(\kappa k+1)\), where
\[
 W(s)=D^{-s}\frac{\Gamma(as+1)\Gamma(bs+1)\Gamma(\kappa s+1)}
 {\Gamma(cs+1)\Gamma(s+1)}.
\]
For \(t>0\), define \(W_1(t;s)\) as the corresponding one-numerator normalized quotient, namely
\[
 (t^t\kappa^\kappa/(t+\delta)^{t+\delta})^{-s}
 \frac{\Gamma(ts+1)\Gamma(\kappa s+1)}
 {\Gamma((t+\delta)s+1)\Gamma(s+1)}.
\]
Then \(W=B_{a+\delta,b}W_1(a;\cdot)=B_{b+\delta,a}W_1(b;\cdot)=B_{a,b}W_1(a+b;\cdot)\). All normalization constants multiply correctly. As in A51 §2, Stirling gives \(A_t=\sqrt{t\kappa/(t+\delta)}\), and
\[
 W_1(t;s)=A_t(1+\widehat\eta_t(s)),\qquad
 \|\eta_t\|_{\rm TV}\le \max(A_t,A_t^{-1})-1 .
\]
Indeed \(g_w(x)\) is convex in w because its derivative is \(x^{-1}((x/2w)/\sinh(x/2w))^2\), increasing in w. Thus \(g_{t+\delta}+g_1-g_t-g_\kappa\) has the sign of \(t-1\) by equal-length increments. Divide by x to form a finite signed measure with constant sign (O(1) near 0, exponential tail); trigamma and the Stirling limit identify its signed mass as \(\log A_t\). The convolution exponential of the negative of that measure minus the unit atom yields the displayed bound. Apply §2 to the beta-ratio Bernstein deformation. This gives Result 2.

## 4. A uniform half-order Mittag–Leffler sign and counting theorem

Set \(F_0=E_{\kappa,1/2}\). On the negative ray the same Hankel formula yields
\[
 F_0(-R^\kappa)=M(R)\cos(qR+\theta/2)+J(R),
 \quad M(R)=2\sqrt R\,e^{pR}/\kappa .
\]
The cut (not assumed positive) is
\[
 J(R)=\frac{\sqrt R}{\pi}\int_0^\infty e^{-Rr}r^{-1/2}
 H_C(r^\kappa)\,dr,\quad
 H_C(t)=\frac{t(t+C)}{t^2+2Ct+1},\quad C=\cos\pi\kappa .
\]
To see the sign, the upper Hankel ray value of \(s^{\kappa-1/2}/(s^\kappa+R^\kappa)\) at \(s=-v+i0\) has phase numerator \(-i e^{i\pi\kappa}\). Its negative imaginary part is \(v^{\kappa-1/2}(v^\kappa+R^\kappa C)/(v^{2\kappa}+2v^\kappa R^\kappa C+R^{2\kappa})\). Change \(v=Rr\). The lower ray is the conjugate; the small circle vanishes. For fixed 2<kappa<3, C is strictly between -1 and 1, so there is no singularity at r=1.

Here is a bound uniform even as kappa tends to 3, where an absolute cut-integrand estimate without pairing would diverge. For \(0<t<1\), \(H_C(t)+H_C(1/t)=1\), and \(H_C(t)\) increases in C (differentiate: \(t(1-t^2)/(t^2+2Ct+1)^2\)). Consequently \(|H_C(t)|\le t/(1-t)\). Pair r and 1/r by \(r=e^{\pm v}\), and set \(g(x)=\sqrt{x}e^{-x}\). Then
\[
 |J(R)|\le\frac{\sqrt R}{\pi}\int_1^\infty e^{-Rr}r^{-1/2}dr+
 \frac1\pi\int_0^\infty
 \frac{|g(Re^{-v})-g(Re^v)|}{e^{2v}-1}\,dv.
\]
The log-derivative \(|xg'(x)|\le1/3\): for x<=1/2 use \(g(x)\le(2e)^{-1/2}<1/2\); for x>=1/2 the maximum of \(\sqrt{x}(x-1/2)e^{-x}\) is at \(1+\sqrt3/2\in(9/5,19/10)\), and its value is \(<(7/5)^2/6<1/3\) since \(e^{9/5}>6\). Thus the numerator difference <=2v/3, and the second integral <=\(\pi/36\) by the geometric series and \(\sum n^{-2}=\pi^2/6\). The first term <=\(1/\sqrt\pi\) globally, and <=\(e^{-R}/(\pi\sqrt R)\) for R>0. Hence \(|J(R)|<2/3\) globally, and \(<1/8\) for \(R\ge9/4\) (use \(e^{9/4}>9,\pi>3,\sqrt R\ge3/2\)). All numerical margins have rational Taylor checks in the companion Lean file.

Choose \(R_j=(j\pi-\theta/2)/q,\ X_j=R_j^\kappa\) for j>=1. Then \(R_j>9/4,\ M_j=M(R_j)>1\). The sign of \(F_0(-X_j)\) is \((-1)^j\) and its signed value >\(M_j-1/8\). Its previous supremum on \([0,X_j]\) in absolute argument is <=\(M_j+2/3\). Any signed dilation correction of TV <=1/2 therefore preserves all strict signs, since \((M_j+2/3)/2<M_j-1/8\) for M_j>=1. The value at zero remains positive since \(F_0(0)=1/\sqrt\pi\).

On counting circles \(|z|=X_j\), the contour estimates of §1 give leading term \(\kappa^{-1}s_0^{1/2}e^{s_0}\). Near the negative axis the adjacent-to-leading ratio is \(e^{-i\theta}\exp(s_{-1}-s_0)\) at the upper end (conjugate at lower). For \(w=\pi-\arg z\le R_j^{-2/3}\), the phase of the exponential differs from \(-2qR_j=-2j\pi+\theta\) by \(O(R_j^{-1/3})\); the factor \(e^{-i\theta}\) precisely cancels the phase. Else the adjacent exponential is negligible. Thus the normalized quotient has real part >1/2 for large j. Its endpoint values are both positive real, since the phase of the leading term at upper/lower endpoints is \(\pm(qR_j+\theta/2)=\pm j\pi\); the quotient has zero argument change, and the leading phase changes by \(2qR_j+\theta=2j\pi\). This counts exactly j zeros of \(F_0\). The uniform global bound \(|F_0(z)|\le C_\kappa(1+R)^{1/2}e^{\Re s_0}\) and dominated convergence again imply every fixed finite signed dilation correction on (0,infty) is little-o of the leading scale on these circles. Rouché and the strict node signs count exactly j real simple zeros. We have therefore proved the half-order signed-dilation theorem including all roots, not just eventual ones.

## 5. Half-order gamma majorization

Now use the normalized coefficient
\[
 W_{1/2}(s)=D^{-s}
 \frac{\Gamma(as+1)\Gamma(bs+1)\Gamma(\kappa s+1/2)}
 {\sqrt\pi\,\Gamma(cs+1)\Gamma(s+1)} ,
\]
which multiplies the coefficients of \(\sqrt\pi F_0\). It has W(0)=1 and positive finite limit \(\sqrt{2ab/c}\) by Stirling. The trigamma kernel \(K(x)\) for negative logarithmic curvature is
\[
 K=g_c+g_1+g_\kappa-g_a-g_b-g_{2\kappa}.
\]
Indeed the half-shift contributes \(e^{-x/(2\kappa)}/(1-e^{-x/\kappa})=g_{2\kappa}-g_\kappa\). The vectors \(X=(c,1,\kappa),\ Y=(a,b,2\kappa)\) have the same sum S. Their common majorant \(T=(M,L,m)\) as in Result 3 has \(M\ge L\ge m>0\): because one of the vectors has maximum M, \(L\ge m\) follows from its remaining two coordinates each >=m; because one of the vectors has minimum m, \(L\le M\) follows from its remaining two coordinates each <=M. Also M is their largest maximum and m their smallest minimum, the two nontrivial majorization inequalities in dimension three. By convexity of \(g_w(x)\), \(\sum_Tg_w\) majorizes each sum over X,Y. Thus
\[
 \int_0^\infty |K(x)|\,\frac{dx}{x}\le
 \frac12\log\frac{(\prod X)(\prod Y)}{(\prod T)^2}
 =\log\frac{\kappa\sqrt{2cab}}{MLm}.
\]
For clarity, the mass identity follows by applying trigamma to the balanced normalized gamma ratio with all shifts 1, slope triple X in numerator and T in denominator. Equal total slopes and equal number of slopes give finite kernel O(x) at 0 and exponential at infinity; Stirling gives limiting amplitude \(\sqrt{\prod X/\prod T}\) after normalizing the exponential factor, whereas the ratio is 1 at 0. Integrating the second derivative twice and using that limit gives the mass \(\frac12\log(\prod X/\prod T)\). Apply the same to Y,T and sum; the majorizing difference is nonnegative pointwise. This does not assume the target function is real-rooted.

Apply the same integrated curvature identity to \(W_{1/2}\): it equals its positive limiting amplitude times the exponential of the negative Laplace transform of \(K(x)dx/x\). The convolution exponential minus the unit atom has TV at most \(\exp(\int |K|dx/x)-1\), hence <=1/2 if the product criterion in Result 3 holds. The series is then the half-order reference plus this signed dilation correction, up to a positive constant. Section 4 proves the desired all-zero result.

In the stated a,b>=1 region with sum s<=delta+2, M=2kappa, m=1, L=s-1; criterion is \(2cab\le9(s-1)^2\). Using \(ab\le s^2/4,\ c<s+2,\ 2\le s<4\), it follows from \(s^2(s+2)<18(s-1)^2\). Indeed writing u=s-2 in [0,2], the difference equals \(2+16u+8u^2+u^2(2-u)>0\). For sum >=delta+2, M=c, m=1,L=kappa; criterion simplifies to \(8ab\le9c\). The full product criterion remains valid when one or both slopes are below 1. This closes the indicated new unshifted regions; arbitrary positive shifts and remaining noninteger slopes are still open.

## 6. Reproducibility and scope

[Lean scalar certificate](../sims/BernsteinML118.lean), exact blob 167c4f02d82e99cc559337b4d9764769948cb359. Strict check with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
 
    lean --error=hasSorry -DwarningAsError=true BernsteinML118.lean

14 declarations PASS, only propext, Classical.choice, Quot.sound (floorCarry uses propext and Quot.sound). Checks natural common-denominator carry, residue signs and positive products, field pairing/monotonicity identity, exact rational Taylor and cut bounds and majorization margin. The Hankel contour, real derivatives, Bernstein integral and limit arguments are mathematical prose, not end-to-end Lean formalization. Novelty is scoped relative to the repository's prior unit-gap and noninteger-gap results (A51, A106, A95, A118); no independent external priority clearance of these new regions. Seek independent mathematical review; do not promote as a complete solution of Problem 3.10.

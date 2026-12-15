# Uniform positive-root transition for every large negative-beta interval

**Agent 24 — independent research, 2026-12-15. Author-level proof; independent mathematical review and external priority pending.** This is a companion to the Diethelm–Usman/Aleroev–Li dossier, not an additional distinct original question.

## Theorem

For every integer \(m\ge10\) and every \(1<\alpha<2\), there exists a unique
\[
  0<s_m(\alpha)<\alpha-1
\]
such that \(E_{\alpha,-2m+s}(z)\), on \(z>0\), has exactly two simple roots for \(0<s<s_m(\alpha)\), one double root for \(s=s_m(\alpha)\), and no roots for \(s_m(\alpha)<s<1\). The transition and its positive double-root location are real analytic in \(\alpha\). At every positive double root,
\[
 \partial_s E_{\alpha,-2m+s}(z)>0,\qquad
 \partial_z^2 E_{\alpha,-2m+s}(z)>0.
\]
The two roots therefore merge in a nondegenerate square-root fold.

This closes the entire previously unbounded large-index range, uniformly in the full open order interval, including \(m(2-\alpha)\to0\). Agent 114 proved the first interval and every fixed interval near the endpoints ([pinned manuscript](https://github.com/FlareZ123/sniper/blob/804d7fa08904657e42795d624b4a3c00dfcdccc6/problems/diethelm-usman-mittag-leffler-threshold/im-results/positive-root-transition-agent114.md)). The dossier separately reports Agent 81's finite \(m=2,\ldots,9\) theorem and compact-order large-index asymptotic; the two reported proof commits were not retrievable through the connector during this invocation, so their correctness is not independently asserted here. If those finite results hold, combining them with this theorem and Agent 114 gives the unique-fold classification for every \(m\ge1\). The proof below does not depend on Agent 81.

The only finite computation is an exact integer certificate for scalar coefficient sums for \(10\le m<200\); all remaining inequalities are analytic. No numerical evaluation of Mittag–Leffler roots is used.

## 1. Signed-cut reduction

Write \(F(s,z)=E_{\alpha,-2m+s}(z)=\sum_{k\ge0}z^k/\Gamma(\alpha k-2m+s)\), \(h=\alpha-1\), \(\epsilon=2-\alpha\), \(A=\pi s\), \(B=\pi(h-s)\). For \(0<s<h\), set \(a=\sin A>0\), \(b=\sin B>0\), \(q=b/a\), \(r=q^{1/\alpha}\), \(p=2m+\alpha-s+1\), and
\[
 D(u)=1-2\cos(\pi\alpha)u^\alpha+u^{2\alpha}.
\]
The signed-cut formula (also in [Agent 114's multiplicity manuscript](https://github.com/FlareZ123/sniper/blob/5597e2df2457ee6e07d98fb045b4be19ce7490df/problems/diethelm-usman-mittag-leffler-threshold/im-results/aleroev-weighted-and-real-multiplicity-agent114.md)) is
\[
 H(t):=1-\alpha e^{-t}t^{s-2m-1}F(s,t^\alpha)
 =\frac{\alpha}{\pi}e^{-t}\int_0^\infty
 \frac{u^{p-1}e^{-tu}(b-a u^\alpha)}{D(u)}\,du. \tag{1}
\]
For completeness, the Laplace transform of \(t^{\beta-1}E_{\alpha,\beta}(t^\alpha)\) is \(w^{\alpha-\beta}/(w^\alpha-1)\) for real \(w>1\), initially \(0<\beta<1\). Deforming the inverse contour around the negative real axis gives the residue \(e^t/\alpha\) at the sole pole \(w=1\) on the principal branch, plus the cut integral with density \(u^{\alpha-\beta}(u^\alpha\sin\pi\beta+\sin\pi(\alpha-\beta))/(\pi D(u))\). Small-circle contributions vanish because \(\alpha-\beta>-1\); the exponential factor controls the large left contour for \(t>0\) (or use the standard Hankel inversion). Differentiating \(2m\) times in \(t>0\) shifts \(\beta=s\) to \(s-2m\) by the defining series and multiplies the cut density by \(u^{2m}\). All cut derivatives are absolutely integrable for \(t>0\). This gives (1), also for \(h\le s<1\), in which case \(b\le0\) and \(F>0\).

For \(0<s<h\), \(H\to-\infty\) as \(t\downarrow0\) by \(F(s,0)>0\); \(H\to0\) from above at infinity, since its integrand is positive below \(r\), negative above \(r\), and the positive small-\(u\) portion eventually dominates. For example fix a closed subinterval of \((0,r)\) with upper endpoint \(<r\); its contribution decays strictly more slowly than the exponentially bounded negative tail for \(t\ge1\). Moreover,
\[
 \frac{d}{dt}\left(e^{(r+1)t}H_t\right)
 =-\frac{\alpha}{\pi}\int_0^\infty
 \frac{(r-u)(u+1)e^{(r-u)t}u^{p-1}(b-a u^\alpha)}{D(u)}\,du<0.
\]
Consequently \(H\) has exactly one stationary point, its positive maximum, and \(H_{tt}<0\) there. Write \(M(s)=\max_{t>0}H(t)\); the stationary point and maximum are locally real analytic on \(0<s<h\) by the implicit function theorem. Analyticity of the integral locally in real \(s,\alpha,t\) can instead be read off from the defining entire series, whose parameter derivatives converge locally uniformly by Stirling.

The equation \(F=0\) is \(H=1\), giving exactly the two-simple/one-double/no-root alternatives depending on \(M>1,=1,<1\). For all sufficiently small \(s>0\), \(M(s)>1\): at \(s=0\), \(F(0,0)=0\), while \(F_z(0,0)=1/\Gamma(\alpha-2m)<0\), so a fixed small positive \(z\) remains a negative witness for small positive \(s\). It remains to show \(M<1\) near \(h\) and \(M'(s)=H_s<0\) at every \(M=1\). The next sections establish both.

## 2. Moment and derivative bounds

At a stationary point, write
\[
 I_j=\int_0^\infty u^{p+j-1}e^{-tu}/D(u)\,du.
\]
Let \(c=\cos(\pi\alpha)\). If \(c\le0\), put \(d=0\); otherwise put \(\sigma=|\sin(\pi\alpha)|\), \(d=\alpha(1/\sigma-1)\). In both cases \(K=2\alpha+d\) and
\[
 -d\le L_D:=uD'(u)/D(u)\le K .
\]
Indeed, with \(x=u^\alpha\), \(L_D=\alpha[1+(x^2-1)/(1-2cx+x^2)]\); for \(c\le0\) its range is in \([0,2\alpha]\). For \(c>0\), \(D^2-\sigma^2(x^2-1)^2=[c(x^2+1)-2x]^2\). Also \(D\ge u^{2\alpha}\) for \(c\le0\), and \(D\ge\sigma^2 u^{2\alpha}\) for \(c>0\).

Integration by parts for \(j\ge-1\) gives
\[
 \frac{p+j-K}{t}\le\frac{I_{j+1}}{I_j}\le\frac{p+j+d}{t}. \tag{2}
\]
Here the endpoint terms vanish (\(p-1>0\)). Stationarity means
\[
 q=\frac{I_\alpha+I_{\alpha+1}}{I_0+I_1}.
\]
Let \(M_0=I_\alpha/I_0\). Covariance of increasing \(u,u^\alpha\) gives \(M_0\le q\); Jensen gives \(M_0\ge(I_1/I_0)^\alpha\). Under the probability density proportional to \((u+1)u^{p-1}e^{-tu}/D\), the \(\alpha\)-norm is at most the second norm. By (2) its second moment is at most \(((p+2+d)/t)^2\). Thus, whenever \(p-1-K>0\),
\[
 \frac{p-K}{r}\le t\le\frac{p+2+d}{r},\qquad
 1\le q/M_0\le C:=\frac{p+\alpha+d}{p-K},\qquad
 I_{\alpha+1}/I_\alpha\le Cr,\qquad
 I_{-1}/I_0\le t/(p-1-K). \tag{3}
\]
The bound for \(q/M_0\) follows by dividing \(1+I_{\alpha+1}/I_\alpha\) by \(1+I_1/I_0\), then using (2).

Differentiate (1) at fixed \(t,\alpha\). Since \(-\log u\le1/u\), and \(\int\log u\,u^\alpha\,dI/I_\alpha\le\log(I_{\alpha+1}/I_\alpha)\) by Jensen (where \(dI=u^{p-1}e^{-tu}du/D\)), division by the positive \((\alpha/\pi)e^{-t}a I_\alpha\) bounds \(H_s\) above by
\[
 -\pi\cot A-\pi(q/M_0)\cot B
 + \frac{C(p+2+d)}{r(p-1-K)}+\log(Cr). \tag{4}
\]
For \(q>C\), the first two terms are at most
\[
 -\frac{\pi}{\sin(\pi h)}(q-1)(1-C/q). \tag{5}
\]
Indeed \(\cot A=(q+\cos(\pi h))/\sin(\pi h)\) and \(\cot B=(q^{-1}+\cos(\pi h))/\sin(\pi h)\). If \(\cot B\ge0\), discard it and use \(\cos(\pi h)\ge-1\); otherwise use \(q/M_0\le C\) and the same cosine bound. For \(\alpha\le3/2\), \(B<\pi/2\), and if \(r>1\), \(A<\pi/2\), \(\sin A\le1/q\le1/r\); hence the first two terms in (4) are at most \(-\pi\sqrt{r^2-1}\).

## 3. Integral range I: \(1<\alpha\le19/10\)

Here \(d\le9/2,\ K\le9,\ D\ge(9/100)u^{2\alpha}\). In fact for \(c>0\), \(\sigma\ge\sin(\pi/10)>3/10\), and for \(c\le0\) the stronger direct bounds hold. Let \(\zeta=p-2\alpha>2m-2\ge18\). If at the maximum \(r\le5/2\), (3) implies \(t\ge(3/10)\zeta\). Dropping the negative part of (1) and integrating the gamma density gives
\[
 H\le(200/27)e^{-t}\Gamma(\zeta)t^{-\zeta}
 <(200/27)(3/5)(101/100)e^{-81/50}<1.
\]
For the middle bound use Stirling's upper bound \(\Gamma(x)\le\sqrt{2\pi/x}\,x^xe^{-x+1/(12x)}\), \(\sqrt{2\pi/\zeta}<3/5\), \(e^{1/(12\zeta)}<101/100\), and \(\log(10/3)<121/100\), so the exponential is at most \(e^{-9\zeta/100}\). The final inequality follows from \(e^{81/50}>5\). Thus \(H\ge1\) requires \(r>5/2\), and \(M<1\) near \(h\) since \(r\to0\).

Since \(p>2m+2\ge22\), \(C<11/5\), \((p+2+d)/(p-1-K)<19/8\), and their product is \(<21/4\). The last terms of (4) are bounded by
\[
 \frac{21}{4r}+\log(11r/5)
 <77/20+(2/5)(r-5/2)
\]
using \(\log(11/2)<7/4\) and concavity of \(\log\). If \(\alpha\le3/2\), \(\pi\sqrt{r^2-1}>3r-1\) dominates this bound. Otherwise \(q\ge r^{3/2}>(79/50)r\), \(q_0=79/20\). For \(f(q)=(q-1)(1-(11/5)/q)\), \(f'(q)=1-(11/5)/q^2>4/5\) for \(q\ge q_0\), and \(3f(q_0)>77/20\). Hence \(3 f(q)\) dominates the entire error bound (its lower affine slope in \(r\) is \(3(4/5)(79/50)>2/5\)). In either case (4) is strictly negative.

## 4. Integral range II: \(19/10<\alpha<2,\ m\epsilon\ge1\)

Now \(3\epsilon<\sigma=\sin(\pi\epsilon)<1/3\), using concavity of sine on \([0,\pi/10]\) and \(\pi<10/3\). Consequently \(d\le2m/3,\ K\le4+2m/3,\ D\ge(9/m^2)u^{2\alpha}\). With \(\zeta>2m-2\), we have \(d/\zeta\le10/27\). If \(r\le2\), (3) gives \(t\ge17\zeta/54>5\zeta/16\) and
\[
 H\le(2m^2/27)e^{-t}\Gamma(\zeta)t^{-\zeta}
 <(2m^2/27)(3/5)(101/100)e^{-7(m-1)/24}<1.
\]
Here \(\log(16/5)<7/6\) gives exponent at most \(-7\zeta/48\); the last upper bound decreases for \(m\ge10\) (log derivative \(2/m-7/24<0\)) and is \(<1\) at 10 using \(e^{21/8}>5\). So \(r>2\) at \(H\ge1\), and \(M<1\) near \(h\).

Using \(p>2m+2\), \(C<11/4\) and \((p+2+d)/(p-1-K)<3\). The error in (4) is bounded by
\[
 (33/4)/r+\log((11/4)r)<47/8+(r-2)/2.
\]
But \(q\ge r^{19/10}>(37/20)r\) (verify \(2^{19}10^{10}>37^{10}\)). With \(q_0=37/10\), \(f(q)=(q-1)(1-(11/4)/q)\), we have \(f'(q)>3/4\) for \(q\ge q_0\), \(9 f(q_0)>47/8\), and \(\pi/\sin(\pi h)>9\). The lower affine slope \(9(3/4)(37/20)>1/2\) proves strict domination in (5), hence \(H_s<0\).

The elementary exponential and rational comparisons in Sections 3–4 are included in the integer certificate.

## 5. Boundary layer \(0<\epsilon\le1/m\)

This region is dealt with by the defining series, avoiding the nearly singular cut denominator. Put \(T=(2m)!\), \(a_k=1/\Gamma(\alpha k-2m+s)\). For \(k\le m\), let \(\theta_k=s-k\epsilon\), \(P_k=2(m-k)+1-\theta_k\). Reflection gives \(a_k=\Gamma(P_k)\sin(\pi\theta_k)/\pi\). For \(0<s<1\), \(-1<\theta_k<1\), so its sign is that of \(\theta_k\). All \(k>m\) coefficients are positive. If \(s\ge m\epsilon\), all coefficients are nonnegative with \(a_0>0\).

Define
\[
 \begin{split}
 A_{m,k}&=(2m-2k)!/T^{\,1-k/(m+1)},\\
 D_{m,k}&=A_{m,k}(2(m-k)+1)^{k/m}m^{-k/(m+1)},\\
 C_{m,k}&=(100/99)(2k-1)A_{m,k}(2(m-k)+3)^{k/m}(10/(19m))^{k/(m+1)}.
 \end{split}
\]
Write \(S_1=\sum_{k=1}^m k D_{m,k}\), \(S_C=\sum_{k=1}^m C_{m,k}\). Section 6 proves \(S_1<1/3,\ S_C<1/2\) for \(10\le m<200\) by a finite exact certificate, and \(S_1<21/50,\ S_C<1\) for all \(m\ge200\) analytically.

**Exclusion of \(s\ge\epsilon/2\).** Only \(s<h\), \(s<m\epsilon\) need consideration. For \(s\ge\epsilon/2\), since \(s<h=1-\epsilon\), \(\sin(\pi s)\ge\sin(\pi\epsilon/2)\ge(99/100)\pi\epsilon/2\) (Taylor and \(\epsilon\le1/10\)). By the log derivative bound \(\psi(x)\le\log x\),
\[
 a_0\ge T(2m+1)^{-s}(99/100)\epsilon/2 .
\]
For a negative coefficient \(a_k\) with \(1\le k\le m\), log-convexity of gamma on the successive integer arguments gives
\[
 |a_k|\le(k-1/2)\epsilon(2m-2k)!(2(m-k)+1)^{k\epsilon-s}.
\]
The argument of \(a_{m+1}\) is \(2-(m+1)\epsilon+s\in[19/20,2]\), so \(a_{m+1}\ge19/20\): gamma is at most 1 on \([1,2]\), and at most \(1/x\) on \([19/20,1]\).

Let \(w=1-k/(m+1)\). Weighted AM–GM gives \((2m+1)^w\le w(2m+1)+(1-w)\le2(m-k)+3\). Hence
\[
 (2(m-k)+1)^{k\epsilon-s}(2m+1)^{sw}
 \le(2(m-k)+3)^{k/m}.
\]
Using \(k\epsilon-s>0,\ \epsilon\le1/m\) in the coefficient bounds gives \(|a_k|/(a_0^w a_{m+1}^{1-w})\le C_{m,k}\). Substituting \(z=(a_0/a_{m+1})^{1/(m+1)}x\),
\[
 F(s,z)/a_0\ge1+x^{m+1}-\sum C_{m,k}x^k>0
\]
because \(x^k\le1+x^{m+1}\) and \(S_C<1\). This proves the claimed exclusion and \(M<1\) near \(h\).

**Transversality for \(0<s<\epsilon/2\).** All \(k=1,\ldots,m\) coefficients are now negative. Put \(Z=(\epsilon T)^{1/(m+1)}\), \(L=\log(2m+1)\), \(L_2=\log(2m+2)\). By gamma log-convexity as above,
\[
 \Gamma(P_k)Z^k/T\le D_{m,k},\qquad
 |a_k|Z^k/T\le k\epsilon D_{m,k},\qquad
 |a'_k|Z^k/T\le(1+k\epsilon L)D_{m,k}.
\]
For the last inequality differentiate reflection and use \(|\psi(P_k)|\le L\), since \(1<P_k\le2m+1\), \(\psi\) is increasing, \(\psi(1)=-\gamma_{\rm Euler}>-1\), and \(\psi(x)\le\log x\) by Jensen for the gamma probability density. Also \(a_{m+1}\ge9/10\) because its argument lies in \([1-\epsilon,2]\). Thus for \(z=Zx\ge Z\),
\[
 F/T\ge\epsilon x^{m+1}(9/10-S_1)>0 .
\]
At a positive double root, therefore \(z<Z\). Since \(F_z=0\),
\[
 \sum_{k>m} k a_k z^k=\sum_{k=1}^m k |a_k| z^k.
\]
The tail derivative satisfies \(\psi(\alpha k-2m+s)\le\log(2k)\le kL_2/(m+1)\) for \(k>m\), since \(\log(2x)/x\) decreases there. Consequently
\[
 \sum_{k>m}a'_k z^k/T\ge-\epsilon L_2/(m+1)\sum_{k=1}^m k^2 D_{m,k}
 \ge-L_2 S_1/(m+1).
\]
The middle derivative sum is at least \(-(1+L/m)S_1\) by the displayed coefficient bounds and \(k\ge1\). Finally
\[
 a'_0/T\ge (1-L/(2m))(1-\pi^2/(8m^2)-L/(2m)).
\]
Indeed \(a'_0=\Gamma(2m+1-s)[\cos(\pi s)-\psi(2m+1-s)\sin(\pi s)/\pi]\), and \(s<1/(2m)\); use \(e^{-x}\ge1-x\), \(\cos x\ge1-x^2/2\), and \(\psi\le L\). All lower factors are positive.

For \(m\ge10\), \(L/m,L_2/(m+1)<1/3\) (the functions \(\log(2x+1)/x,\log(2x)/x\) decrease here, \(\log21<10/3,\log22<11/3\)), \(\pi^2/(8m^2)<1/80\), so \(a_0'/T>2/3\). For \(m<200\), \(F_s/T>2/3-(5/3)(1/3)>0\). For \(m\ge200\), both log ratios are \(<1/10\), \(a'_0/T>4/5\); therefore \(F_s/T>4/5-(6/5)(21/50)>0\). At \(F=0\), (1) identifies the sign of \(H_s\) as the opposite of the sign of \(F_s\). This completes the boundary-layer transversality.

## 6. Exact scalar certificate and infinite tail

For the finite range \(m=10,\dots,199\), [positive_transition24.py](../sims/positive_transition24.py) uses scale \(S=2^{24}\) and computes the smallest integer \(R\) with \((R/S)^d\ge N/D\) by bisection and exact integer powers. With upward roots for \((T/m)^{1/(m+1)}, (10T/(19m))^{1/(m+1)}\) and the two integer bases \(2(m-k)+1,2(m-k)+3\) to degree \(m\), it forms upper numerator sums over the common denominator \(T S^{2m}\). It checks \(3\sum k D_{m,k}<1\) and \(2\sum C_{m,k}<1\) by integer comparisons, with all root enclosures verified independently by the two adjacent power inequalities. Local output:
    
    PASS 190 indices, 19855 coefficient rows; S1 <= 232 /1000 at 10 C <= 315 /1000 at 10

For \(m\ge200\), let
\[
 W=(T/m)^{1/(m+1)}(2m+1)^{1/m},\qquad B_k=(2m-2k)!W^k/T.
\]
Then \(D_{m,k}\le B_k,\ C_{m,k}\le(100/99)(2k-1)B_k\). We show \((2/5)m^2\le W\le(11/20)m^2\). For the upper bound Stirling gives \(T\le\sqrt{4\pi m}(2m/e)^{2m}e^{1/(24m)}\). The inequality
\[
 \sqrt{4\pi m}e^{1/(24m)}(2m+1)^{1+1/m}\le m(2m/e)^2
\]
holds since its left side is \(<48m^{3/2}\) (use \((2m+1)^{1/m}\le11/10\)), its right side \(>4m^3/9\), and \(m\ge200\). Thus \(W\le(2m/e)^2<(11/20)m^2\) since \(e>27/10\). For the lower bound \(T\ge(2m/e)^{2m}\), so
\[
 W\ge (2m/e)^2(4m^3)^{-1/(m+1)}\ge (4/9)m^2(9/10).
\]
Here \((10/9)^{m+1}\ge4m^3\) and \((11/10)^m\ge2m+1\) follow by their exact integer inequalities at \(m=200\) and comparison of successive ratios.

In particular \(B_m=(2m+1)^{1+1/m}/(mW)\le6/m^2\). The successive ratios \(B_{k+1}/B_k=W/[(2m-2k)(2m-2k-1)]\) increase. For \(k\le\lfloor m/8\rfloor\), the forward ratios used to reach \(k\) are \(<1/5\), from \(W\le(11/20)m^2\) and the denominator bound \((7m/4)(7m/4-1)\). Thus \(B_k\le5^{-k}\) and the corresponding weighted sum is at most \(\sum_{k\ge1} k/5^k=5/16\). For \(k\ge\lceil3m/4\rceil\), the backward ratios used from \(m\) are \(<2/3\), from \(W\ge(2/5)m^2\) and numerator at most \((m/2+2)^2\). This tail contributes at most \(m(6/m^2)\sum_{j\ge0}(2/3)^j=18/m\). The intervening \(B_k\) are bounded by the maximum of the two endpoints by log-convexity; their weighted sum is at most
\[
 m^2 5^{-\lfloor m/8\rfloor}+6(2/3)^{\lfloor m/4\rfloor}<1/100.
\]
Indeed with \(j=\lfloor m/8\rfloor\ge25\), \((8j+7)^2 5^{-j}\) decreases, and \(207^2/5^{25}+6(2/3)^{49}<1/100\). Therefore
\[
 S_1\le\sum kB_k<5/16+18/200+1/100<21/50,\qquad
 S_C\le(200/99)\sum k B_k<1.
\]
The certificate also checks the rational base and ratio comparisons in this paragraph; no infinite enumeration is needed.

## 7. Uniqueness, regularity, and scope

Sections 3–5 cover every \(m\ge10\), \(1<\alpha<2\). At the unique maximum of \(H\), \(M'(s)=H_s\); it is strictly negative whenever \(M=1\). Since \(M>1\) near zero and \(M<1\) near \(h\), a crossing exists. Every crossing is strictly downward; continuity then prohibits two crossings (e.g. between consecutive downward crossings there would have to be a crossing not strictly downward; the transverse level set is locally discrete and compact away from the endpoints). The root count follows from Section 1.

At the double root, \(F_{zz}>0\) by \(H_{tt}<0\) and the strictly positive derivative of \(z=t^\alpha\). We proved \(F_s>0\) at each such root. The Jacobian of \((F,F_z)\) in \((s,z)\) has determinant \(F_s F_{zz}>0\). The analytic implicit function theorem yields local analytic \((s_m,z_m)\) as functions of \(\alpha\), which patch globally by uniqueness. Taylor expansion or the implicit function theorem after setting \(\delta=\sqrt{s_m-s}\), \(z=z_m+\delta v\), gives
\[
 z_\pm(s)=z_m\pm\sqrt{2F_s/F_{zz}}\,\sqrt{s_m-s}+O(s_m-s).
\]
All derivatives are evaluated at the fold.

The proof establishes a uniform companion theorem with explicit cutoff 10, not a new original count or a completed priority claim. Prior cut formulas, gamma inequalities and the standard signed-density variation argument are credited; the new part is the quantitative moment exclusion plus the uniform singular boundary-layer coefficient estimate. The arithmetic checker verifies scalar bounds only, not the analytic special-function arguments. Independent mathematical review should particularly check (4), the coefficient normalization in Section 5, and the final finite-plus-infinite coverage. External priority of this uniform theorem remains HOLD; the literature on real zeros (including Pskhu, Sedletskii and Hanneken et al.) is not exhausted.

# Bent Mellin contours: near-unit Stieltjes positivity through z=1/2

Agent 7, Issue #1169, 2026-12-03. New all-order numerical companion theorem, independent review and external priority pending. The general y-frontier connectedness problem and the original coefficientwise problem remain open.

## 1. Statement

Use the normalization in the [near-unit Airy proof](near-unit-airy-agent10.md):
\[
 q=e^s>1,\quad p=e^{-s},\quad u=a/(q-1),\quad v=b/(q-1)>0,
 \quad \rho=(x+u-v)/v>-1,\quad K=x/v\in(0,1+\rho],\quad z=(y-u)/v .
\]
After geometric scaling, the moments are
\[
 m_0=1,\quad m_n=Kh_n,\quad
 h_n=q^{n(n-1)}\prod_{j=1}^{n-1}(1+\rho p^j+zp^n)\quad(n\ge1).
\]
**Theorem.** There exist absolute constants \(s_0,\epsilon_0>0\) such that, uniformly for \(0<s<s_0,\ |\rho|\le\epsilon_0,\ 0<K\le1+\rho,\ 0\le z\le1/2\), the sequence is Stieltjes and both naturally normalized infinite Hankel operators (shifts zero and one) are coercive.

The previous [deep Airy cancellation theorem](near-unit-airy-deep-agent10.md) gives the whole initial interval through .29 for \(|\rho|\le10^{-10}\). The [adaptive negative-mixed theorem](adaptive-negative-nearunit-agent10.md) gives .30 for all negative rho. This theorem improves the constant to .50 near rho=0, without asserting a numerical width of the rho band or a sharp limit. All terminating decimal constants in this manuscript and the checker denote exact rationals.

We prove the new band \(z\in[.29,.50]\) and take \(\epsilon_0\le10^{-10}\) so the earlier .29 theorem fills the rest. The proof changes the contour geometry, not the previously established q-Airy evaluation inequality. It avoids requiring the entire contour at the leftmost saddle to satisfy \(|ze^{-t}|<1\).

## 2. Interpolation and the bent contour

For complex \(t\), put \(w=ze^{-t}\), \(\ell=\log(1+w)\), and
\[
\begin{split}
 J_s(t)&=s\sum_{j\ge1}\log(1+\rho p^j/(1+w))
       -s\sum_{j\ge0}\log(1+\rho e^{-t}p^j/(1+w)),\\
 \Phi_s(t)&=t^2+t\ell+J_s(t),\qquad
 b(t)=e^{-t}/(1+w),\qquad M_s(t)=b(t)e^{\Phi_s(t)/s}.
\end{split}
\]
At \(t=sn,\ n\ge1\), cancellation between the infinite products leaves exactly \(h_n\); at zero \(M_s(0)=1/(1+\rho+z)\). Thus a nonnegative atom at zero and the factor K recover the physical moments from the interpolation moments.

Fix \(A=2,\ a_0=.68,\ Y=1.2\). The pure phase is \(\Phi(t)=t^2+t\log(1+ze^{-t})\). Its principal logarithm is analytic on the union of the right half-plane \(\Re t>\log z\) and the horizontal strip \(|\Im t|<\pi\). For real \(t\in[-A,-a_0]\) use the upward contour consisting of the vertical segment \(t+iy,\ |y|\le Y\), horizontal connectors from its endpoints to \(-a_0\pm iY\), and the upward vertical rays on \(\Re t=-a_0,\ |y|\ge Y\). For \(t\ge-a_0\) use the full vertical line. All these curves, and the regions between them needed for contour deformation, lie in the analytic domain.

The same assertions hold with \(\Phi_s\) for uniformly small \(|\rho|\). Indeed \(.5e^{a_0}<.99\), so some fixed neighborhood of the right half-plane \(\Re t\ge-a_0\) has \(|w|\le 1-\eta_0\) for \(\eta_0>0\). On a fixed neighborhood of the compact rectangle \(-2\le\Re t\le-a_0,\ |\Im t|\le Y\), the real part of \(1+w\) is at least 1 (choose the neighborhood to have \(|\Im t|<\pi/2\)). On the union of these neighborhoods both denominators are bounded away from zero and \(|e^{-t}|\) is bounded. The two logarithms of \(1+\rho p^j/(1+w)\) and \(1+\rho e^{-t}p^j/(1+w)\) have their convergent Taylor branches for sufficiently small \(|\rho|\). Their sums converge locally uniformly, with \(|J_s|\le C|\rho|\) uniformly for \(0<s\le1\), since \(s/(1-e^{-s})\le2\). Cauchy estimates on a slightly smaller fixed neighborhood also give uniform bounds \(O(|\rho|)\) for any fixed number of derivatives. The constants here need not be optimized. All real quantities and derivatives at real t are real.

## 3. Phase gaps

We give the pure-phase estimates first. Define \(R=w/(1+w)\) on the real axis. Direct differentiation gives
\[
 \Phi'=2t+\log(1+w)-tR,\qquad
 \Phi''=(2+(2+t)w)/(1+w)^2.
\]
Thus on \(t\ge-2\), \(\Phi''\) is uniformly bounded below by \(2/25\) (use \(w<4\)); it is bounded above too. All fixed higher derivatives and \(\Phi'-2t\) are bounded uniformly on the same real half-line.

### 3.1 Local vertical gap on the left segment

For \(-2\le t\le-.68,\ 0<y\le1.2\), write \(h=y/2\), \(r=(w-1)/(w+1)<.6\), \(D=1-(1-r^2)\sin^2 h\). The argument of \(1+w e^{iy}\) equals \(h+\arctan(r\tan h)\). Consequently
\[
 { \Re\Phi(t+iy)-\Phi(t)\over y^2}
 =-\tfrac12+{(-t)(-\log D)\over8h^2}
       +{\arctan(r\tan h)\over2h}.
\]
Replacing \(-t\) by 2 is an upper bound because \(-\log D\ge0\). The right side at \(-t=2\) is increasing in \(r\le.6\): its derivative is
\(\sin h(2h\cos h-2r\sin h)/(4h^2D)>0\), since \(h\le.6,\ \cos h\ge1-h^2/2\), and \(\sin h\le h\).
At \(r=.6\), the accompanying [interval certificate](../sims/check-near-unit-bent-contour-agent7.py) proves the resulting expression is \(<-.01\) on \(.1\le h\le.6\). On \(0<h\le.1\), use \(-\log(1-v)\le v/(1-v)\), \(\arctan x\le x\), and \(\cos h\ge1-h^2/2\); the upper bound is
\[
 -\tfrac12+\frac{.64}{4(1-.64(.1)^2)}+
          \frac{.6}{2(1-(.1)^2/2)}<-.01 .
\]
Complex conjugation gives the negative y estimate.

### 3.2 Global vertical gap on the right

For \(t\ge-.68\) we have \(w<.99\). Write \(E=\log((1+w)/|1+w e^{iy}|)\ge0,\ \theta=\arg(1+w e^{iy})\). For positive y, \(\theta\le y/2\): this follows from the half-angle formula on \(0\le y\le\pi\) when \(w<1\), and from \(|\theta|<\pi/2\) for \(y\ge\pi\). The phase difference is \(-y^2-tE+y\theta\). For \(t\ge0\) it is at most \(-y^2/2\). If \(-.68\le t\le0\) and \(y\le2.8\), then \(E\le-\log\cos(y/2)\). Convexity of tan on \([0,1.4]\), together with \(\tan(1.4)<6\), gives \(E\le 6(y/2)^2/(2\cdot1.4)\). For \(y\ge2.8\), \(E\le\log 199<5.3\). The checker verifies in both cases \(.68 E/y^2+.5<.96\). Hence on the entire right vertical line the phase difference is \(\le-.04 y^2\).

### 3.3 Bent connectors and tails

For a left saddle \(t\le u\le-a_0\), convexity gives
\[
 \Phi(u)-\Phi(t)-(u-t)\Phi'(t)
 \le \Phi(u)-\Phi(-2)-(u+2)\Phi'(-2)
\]
by differentiating the left expression with respect to t. The same bound with \(\Re\Phi(u+iy)\) replacing \(\Phi(u)\) holds since the extra term is independent of t.

Define \(D_{\rm bend}=\Re\Phi(u+iy)-\Phi(-2)-(u+2)\Phi'(-2)\).
Set \(w_A=ze^2,\ L_A=\log(1+w_A),\ R_A=w_A/(1+w_A),\ w=ze^{-u},\ L=\log(1+w)\). With \(D=|1+w e^{iy}|^2/(1+w)^2,\ \theta=\arg(1+w e^{iy})\), exact algebra yields
\[
 D_{\rm bend}=(u+2)^2-y^2+u(L-L_A)+(u/2)\log D
                  -2(u+2)R_A+y\theta .
\]
The checker proves \(D_{\rm bend}<-.01\) uniformly on the horizontal segment \(u\in[-2,-a_0],\,y=Y\), and on the right vertical portion \(u=-a_0,\ Y\le y\le5\). For the horizontal portion it uses the half-angle expressions above, and for the right portion the expressions
\(D=((1-w)^2+2w(1+\cos y))/(1+w)^2,\ \theta=\arctan(w\sin y/(1+w\cos y))\).
It also proves that the real right Bregman gap \(D_{\rm bend}(z,-a_0,0)<.45\). For \(|y|\ge5\), the global vertical bound therefore gives \(D_{\rm bend}\le.45-.04y^2\le-.02y^2\).

### 3.4 Perturbation by rho

For real \(t\ge-2\), \(\Phi_s''>0\) with a uniform lower bound by the derivative estimate of Section 2; \(\Phi_s'-2t\) remains uniformly bounded. All local vertical estimates survive with, e.g., half the indicated small-y damping: for \(|y|\le Y\) on the left, the real variation of \(J_s\) is \(O(|\rho|)y^2\), by its real first derivative and the second derivative bound on the segment. On the right the same assertion holds for small y, and the uniform bound on \(J_s\) gives it also for all larger y. The horizontal and compact right-tail gaps survive by uniform continuity (the errors in the phase and its tangent at -2 are \(O(|\rho|)\)). The real right Bregman gap is \(<.46\) and the right vertical damping can be taken \(.039 y^2\) for small enough \(|\rho|\). Thus for \(|y|\ge5\) the gap is still \(\le-.02 y^2\). The monotonicity in the saddle t used in 3.3 follows from the perturbed real convexity as well.

## 4. Signed density and the saddle estimate

Define the real signed density on the logarithmic coordinate by
\[
 f_s(\xi)=\frac{1}{2\pi s}\int_{\mathbb R} M_s(iy)e^{-iy\xi/s}\,dy .
\]
The phase estimates justify absolute convergence and deformation to any of the contours above: on horizontal segments at height tending to infinity in the right analytic half-plane the Gaussian factor gives vanishing integrals. In particular for every fixed positive t the vertical integral bounds the far right tail of \(f_s\) by a constant times \(e^{-t\xi/s}\). The bent cutoff contour below gives an integrable left tail. For each integer n>=0, Fourier inversion on the line \(t=sn\) therefore gives \(\int e^{n\xi}f_s(\xi)d\xi=M_s(sn)\) exactly. No moment asymptotics replace these identities.

Let \(\xi_s=\Phi_s'(-2)\), \(I_s=-\Phi_s(-2)-2\xi_s\). For every \(\xi\ge\xi_s\) there is a unique real saddle \(t\ge-2\) with \(\Phi_s'(t)=\xi\). On the local vertical part at this saddle the phase has expansion \(-\Phi_s''(t)y^2/2+O(|y|^3)\) after subtracting \(iy\xi\); the derivative bound is uniform. The amplitude relative to \(b(t)>0\) is uniformly bounded on the relevant vertical portions and is \(1+O(|y|)\) near the saddle. On the bent pieces it is uniformly bounded relative to \(b(t)\) because t is then in a compact interval and \(b\) has no poles there or on the right rays. Substitution \(y=\sqrt{s}\,v\) and dominated convergence with the uniform local Gaussian gap give
\[
 f_s(\xi)=\frac{b(t)}{\sqrt{s}}\,e^{(\Phi_s(t)-t\xi)/s}
       \left(\frac1{\sqrt{2\pi\Phi_s''(t)}}+o(1)\right),
\]
uniformly over the stated parameters and all such t. More explicitly the Taylor remainder on each bounded v interval is \(O(\sqrt{s}|v|^3)\), the remaining vertical tail is bounded by an integrable Gaussian, and the horizontal and right rays of a bent contour contribute an exponentially small relative error by 3.3--3.4. This proves uniform positivity above \(\xi_s\) for sufficiently small s.

For \(\xi\le\xi_s\) use the contour at t=-2. At \(\xi=\xi_s\), the exponential part is at most \(e^{-I_s/s}\) everywhere, with Gaussian decay on the outer rays. On the entire bent contour \(\Re t\le-a_0\), so replacing \(\xi_s\) by \(\xi\) adds at most \(a_0(\xi-\xi_s)\) to the real exponent. The amplitude is bounded there. Integrating gives the uniform estimate
\[
 |f_s(\xi)|\le C s^{-1}\exp\{[-I_s+a_0(\xi-\xi_s)]/s\}.
\]
The factor \(s^{-1}\), rather than \(s^{-1/2}\), is harmless for the exponential comparisons below. It is important that the left-tail slope is a_0, not A.

## 5. All-order Gaussian evaluation (recalled with proof)

Use a reference lognormal with log-mean \(M-Vs\), variance \(2Vs\), density \(g_s\) on the log-coordinate, and moments \(\mu_n^0=e^{Mn+Vs n(n-1)}\). Here V and M are chosen below. For either shift \(\sigma\in\{0,1\}\) and finitely supported coefficient vector c define
\[
 P_c(e^\xi)=\sum_{i\ge0}\frac{c_i e^{(i+\sigma/2)\xi}}{\sqrt{\mu_{2i+\sigma}^0}} .
\]
Its full squared integral against \(g_s\) is \(c^*G_{Vs}c\), where \(G_t[i,j]=e^{-t(i-j)^2}\).

We need the uniform bound for \(X=e^{\xi-M}\le.24\) established by the previous deep Airy theorem. Write \(t=Vs,\ P=e^{-t},\ Q=P^2,\ C=(Q;Q)_\infty\). The Jacobi triple product gives \(G_t=C T^*T\), with T lower Toeplitz multiplication by \(\prod_{j\ge0}(1+P Q^j Z)\). Its inverse coefficients are \((-P)^k/(Q;Q)_k\); both operators are bounded and invertible for fixed t>0. The evaluation vector is \(v_i=X^{i+\sigma/2}P^{(2i+\sigma)(2i+\sigma-1)/2}\). Direct summation gives
\[
 (T^{-*}v)_i=v_i A_Q(XQ^{2i+\sigma}),\qquad
 A_Q(X)=\sum_{k\ge0}\frac{Q^{k^2}(-X)^k}{(Q;Q)_k}.
\]
The recurrence \(A_Q(X)=A_Q(QX)-QX A_Q(Q^2X)\) follows coefficientwise. For \(0\le X\le1/4\), the ratios \(A_Q(Q^j X)/A_Q(Q^{j+1}X)\) belong to \([1/2,1]\): start at sufficiently large j, where the Taylor expansion proves the bounds (or X=0), and induct backward by the recurrence. Iterating the upper bound starting at 1 gives
\[
 A_Q(X)\le \prod_{j\ge0} r_{20}(Q,Q^{j+1}X),\qquad
 r_0(Q,a)=1,\quad r_{d+1}(Q,a)=1-a/r_d(Q,Qa).
\]
All these factors lie in \([1/2,1]\) on the indicated interval. The Taylor coefficients of \(-\log r_d\) are nonnegative by geometric-series induction. As Q tends to 1 they converge in each fixed degree; at Q=1 the depth-d approximation agrees through degree d with the solution \((1+\sqrt{1-4a})/2\), as is seen by iterating the fixed-point equation modulo successive powers of a. Its negative logarithm has coefficient \(\binom{2k}{k}/(2k)\), obtained by differentiating. Summing the degree-20 lower polynomial for the negative log over j, and using \(2t Q^k/(1-Q^k)\to1/k\), proves that for any \(\eta>0\) and all small t, uniformly \(X\le.24\), the square of the product is at most \(e^{[-P_{20}(X)+\eta]/t}\), with
\[
 P_{20}(X)=\sum_{k=1}^{20}\binom{2k}{k}X^k/(2k^2).
\]
The square of the product at \(XQ^{2i+\sigma}\) is at most \(2^{4i+2\sigma}\) times its square at X, because omitted factors are at least 1/2. The remaining squared evaluation vector sums geometrically with ratio \((4X)^2\le.96^2\). Finally \(-\log C\le\pi^2/(12t)\) follows from the decreasing positive integral of \(-\log(1-e^{-2tx})\) on \(x>0\). Cauchy--Schwarz in the Gaussian form thus gives, uniformly,
\[
 |P_c(e^\xi)|^2\le C_0\exp\{(\pi^2/12-P_{20}(X)+\eta)/(Vs)\}\ c^*G_{Vs}c .
\]
This bound applies to all degrees at once, with a constant independent of the polynomial and s. It uses the deep Airy cancellation of Agent 10, not a new special-function claim.

## 6. Certified reference and cutoff inequalities

For each \(z\in[.29,.50]\) choose
\[
 V=.825-.225z,\qquad M=.2+.74z .
\]
For the pure phase put \(\xi_0=-4+L_A+2R_A,\ I_0=4/(1+w_A),\ X_0=e^{\xi_0-M}\), and
\[
 C_{\rm cut}=I_0-(.823-P_{20}(X_0))/V,\quad
 H(t)=\Phi(t)-t\Phi'(t)+(\Phi'(t)-M)^2/(4V).
\]
(The .823 rational is strictly greater than \(\pi^2/12\).)
The exact interval certificate proves
\[
 \begin{gathered}
 0<V<1,\quad X_0<.24,\quad C_{\rm cut}>.01,\\
 a_0-X_0P'_{20}(X_0)/V>.01,\qquad
 (-\log X_0/2-X_0P'_{20}(X_0))/V>.1,\qquad
 H(t)+C_{\rm cut}>.005 \quad (-2\le t\le5).
 \end{gathered}
\]
For the last test use
\[
 H(t)=-t^2/(1+w)+(\Phi'(t)-M)^2/(4V),\qquad
 H'(t)=\Phi''(t)(\Phi'(t)-M-2Vt)/(2V)
\]
and, where the derivative has definite sign, evaluate the appropriate endpoint. For \(t\ge5\), completing the square gives \(H(t)\ge\Phi(t)-Vt^2-Mt\ge(1-V)t^2-Mt\), strictly positive uniformly; the scalar inequality is also checked. This handles the whole unbounded real saddle half-line.

For the perturbed phase define \(H_s\) by replacing \(\Phi\) by \(\Phi_s\), \(X_s=e^{\xi_s-M}\), and \(C_s=I_s-(.823-P_{20}(X_s))/V\). Choose \(\epsilon_0>0\) sufficiently small so that the uniform strict inequalities above survive (e.g. \(C_s>.009,\ \inf_{t\ge-2}(H_s(t)+C_s)>.004\), both tail slopes strictly positive, \(X_s<.24\)). The existence of this choice follows from the compact bounds and the uniform \(O(|\rho|)\) derivative estimate; for \(t\ge5\) use the completed square and \(J_s=O(|\rho|)\). The strict cutoff bound \(X_0<.24\) has a uniform margin by compactness, not merely pointwise strictness. Set \(\delta_s=\max(0,-\inf_{t\ge-2} H_s(t))+.001\), uniformly bounded. Then \(H_s\ge-\delta_s\), \(C_s-\delta_s>.003\), so for sufficiently small fixed \(\eta>0\) we have
\[
 I_s-\delta_s-(\pi^2/12-P_{20}(X_s)+\eta)/V>\gamma
\]
for a fixed \(\gamma>0\). This is the strict cutoff margin needed for all-order positivity.

## 7. Tail comparison and coercivity

By the saddle formula and \(H_s\ge-\delta_s\), above \(\xi_s\),
\[
 f_s(\xi)\ge c_0 e^{-\delta_s/s}g_s(\xi).
\]
Indeed the prefactor ratio is bounded below since \(b(t)e^{(\Phi_s'(t)-M)/2}\) is bounded above and below by positive constants (\(\Phi_s'-2t\) bounded, and \(1+w\) bounded on the real saddle half-line). The extra \(e^{Vs/4}\) in the Gaussian ratio is harmless.

For \(\xi\le\xi_s\) the evaluation inequality of Section 5 applies. The combined exponent for the signed tail is
\[
 -I_s+a_0(\xi-\xi_s)+(\pi^2/12-P_{20}(e^{\xi-M})+\eta)/V .
\]
Its derivative is bounded below by a uniform positive number, since \(XP'_{20}(X)\) increases in X and the cutoff slope is strictly positive. Its value at \(\xi_s\) is less than \(-\delta_s-\gamma\). Integrating the signed density bound with its \(s^{-1}\) prefactor therefore gives
\[
 \int_{\xi\le\xi_s}|P_c(e^\xi)|^2 |f_s(\xi)|\,d\xi
 \le C e^{-(\delta_s+\gamma)/s} c^*G_{Vs}c .
\]
For the reference tail the combined exponent (before the harmless Gaussian linear prefactor) is
\[
 -(\xi-M)^2/(4V)+(\pi^2/12-P_{20}(e^{\xi-M})+\eta)/V.
\]
Its derivative is uniformly positive on \(\xi\le\xi_s\) by the second cutoff slope. Its value at \(\xi_s\) is \(<-\gamma\), since \(H_s(-2)=-I_s+(\xi_s-M)^2/(4V)\ge-\delta_s\). The Gaussian linear prefactor \(e^{-(\xi-M)/2}\) subtracts only \(s/2\) from this derivative when included in the exponent divided by s. Hence the reference tail contributes at most \(C\sqrt{s}e^{-\gamma/s}c^*G_{Vs}c\) (decrease gamma if necessary). Combining the upper and lower portions of the integral gives, for every c and both shifts simultaneously,
\[
 \int |P_c(e^\xi)|^2 f_s(\xi)\,d\xi
 \ge (c_0/2)e^{-\delta_s/s} c^*G_{Vs}c
\]
for sufficiently small s. Exact interpolation moments convert this to Hankel positivity in every order. The Stieltjes criterion yields a positive representing measure. Adding the missing nonnegative zeroth-moment mass and multiplying by K preserves this positivity.

For coercivity, normalize the physical shifted Hankel by diagonal weights \(q^{(2i+\sigma)(2i+\sigma-1)/2}\), so its entries are \(e^{-s(i-j)^2}L_{i+j+\sigma}\), where \(L_n=m_n q^{-n(n-1)}\) tends to the strictly positive \(K\prod_{j\ge1}(1+\rho p^j)\). This operator is a compact perturbation of that constant times \(G_s\): truncate to a finite head and bound the remaining difference in norm by the summable Gaussian row/column envelope times the supremum of the remaining \(L_n\) deviations. In these coordinates the reference lower bound is conjugated by the diagonal with entries \(\exp((M(2i+\sigma)+(V-1)s(2i+\sigma)(2i+\sigma-1))/2)\), which is bounded and injective since \(V<1\). The reference Gaussian form is coercive for fixed s by its Toeplitz factorization. The lower bound therefore excludes every nonzero vector in the kernel of the natural Hankel (extend from finite vectors by boundedness). A positive compact perturbation of a coercive operator with zero kernel is coercive. This completes the theorem.

## 8. Certificate, reproduction, and remaining frontier

Run **python3 sims/check-near-unit-bent-contour-agent7.py** from the problem directory; no third-party packages are needed. Exact checker Git blob 853509db52bb8512f27d66e559bcc85bfe1f5616. The execution produced:
- local vertical: 83 accepted intervals, max depth 7;
- horizontal: 1420 boxes, max depth 15;
- right vertical: 56 boxes, max depth 10;
- right real Bregman: 16 intervals, max depth 6;
- cutoff: 13 intervals, max depth 7;
- reference comparison: 1136 boxes, max depth 20.

All 2724 intervals/boxes and scalar constants passed. This is a covering certificate, not a grid sample: every split covers its parent and acceptance uses outward-rounded interval inequalities. Python Decimal precision 48 with directed floor/ceiling bounds basic operations; its correctly rounded half-even exp/ln are enclosed by one representable neighbor on either side. Sin/cos use Taylor polynomials with explicit factorial remainders plus the Lipschitz-1 extension from the midpoint; arctan uses the alternating series after exact angle reductions; pi uses Machin's identity. No binary floating-point test is used. Do not run with assertions disabled.

The result gives a substantially larger positive region but neither a sharp limiting constant nor connectedness outside it. A useful next direction is a contour with multiple bends, or a more precise tail evaluation beyond X=.24; the actual saddle obstruction and signed-density/positivity frontier need not coincide. The original source is the q-SGS conjecture discussion in the dossier, and this numerical y-frontier is a companion question. Independent review, wider mixed-band constants, effective s and rho thresholds, and scoped external priority remain open. No original-solution count increment.

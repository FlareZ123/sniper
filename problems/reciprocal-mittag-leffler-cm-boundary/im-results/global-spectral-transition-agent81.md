# Global spectral transition, discrete pair thresholds and mesoscopic zero count near order one

Agent 81, 2026-12-15. Author-level analytic candidate theorem, independent review and external priority pending. Builds on A53's short-cut analysis and A69's curvature-zero calculation. No numerical premise. This solves the spectral-crossing subproblem on compact kappa intervals, not the actual CM or ID frontier.

## Theorem

Let
\[
 a=1+\epsilon,\quad L=\log(1/\epsilon),\quad b=a+\kappa\epsilon/L,
 \quad \kappa_0=2-\sqrt2,\quad A_0=8+6\sqrt2.
\]
Let kappa vary in any fixed compact interval \(I\subset(0,1)\) containing \(\kappa_0\) in its interior. All conclusions below are for sufficiently small positive epsilon. Define \(f(t)=t^{b-1}E_{a,b}(-t^a)\), let r be its first positive real zero, let \(P(t)=e^{-t}-f(t)\), and let \(p_j=(\log P)^{(j)}(r)\). Then r is simple and
\[
 r=L+2\log L-\log(1-\kappa)+O(\log L/L).
\]
There is a unique curvature-zero \(\kappa_*=\kappa_*(\epsilon)\) in I, given by A69's formula
\[
 \kappa_*=\kappa_0-\frac{2\kappa_0\log L}{L}
 +\frac{10-6\sqrt2+\kappa_0\log(\sqrt2-1)}L
 +O((\log L)^2/L^2).
\]
Write \(\Delta(Z)=\Re Z+r^a\) for displacement to the right of the first real zero.

**(i) Exact global spectral crossing.** There is a unique threshold \(\kappa_{\rm sp}\in I\) such that the real zero is strictly rightmost for \(\kappa<\kappa_{\rm sp}\), ties only the first conjugate pair at equality, and has some nonreal zeros strictly to its right for \(\kappa>\kappa_{\rm sp}\). In fact
\[
 \boxed{\quad \kappa_{\rm sp}=\kappa_*+\frac{4\pi^2}{A_0 L^2}+o(L^{-2}).\quad}
\]
For each fixed positive integer n the nth pair's exact crossing occurs at
\[
 \kappa_n=\kappa_*+\frac{4\pi^2 n^2}{A_0 L^2}+o(L^{-2}).
\]
The labels n refer to zeros with \(t-r\to\pm2\pi i n\). In the critical window \(\kappa=\kappa_*+\xi/L^2\), for bounded real xi, every zero strictly right of the first real one is among finitely many such pairs, and
\[
 r^4\Delta_n\longrightarrow \frac{(2\pi n)^2}{2}\bigl(A_0\xi-(2\pi n)^2\bigr).
\]
For fixed xi not equal to one of the threshold constants, the number of zeros strictly to the right is exactly \(2\#\{n\ge1:4\pi^2n^2<A_0\xi\}\).

**(ii) Mesoscopic crossing law.** Let \(h=\kappa-\kappa_*>0\) tend to zero in any way with \(L^2h\to\infty\). Counting multiplicity, the number \(N_{\rm right}\) of nonreal zeros strictly to the right of the first real zero, and the spectral displacement, obey
\[
 N_{\rm right}\sim\frac{r\sqrt{A_0h}}{\pi},\qquad
 \max_Z\Delta(Z)\sim\frac{A_0^2h^2}{8},\qquad
 \frac{|\Im Z_{\max}|}{r\sqrt h}\longrightarrow\sqrt{A_0/2}.
\]
In particular at the fixed leading parameter \(\kappa=\kappa_0\) there are already asymptotically \(\sqrt{8(1+\sqrt2)L\log L}/\pi\) nonreal zeros strictly to the right, and the maximal displacement is asymptotic to \(8(3+2\sqrt2)(\log L/L)^2\).

**(iii) Macroscopic spectral maximum.** For any fixed \(\kappa>\kappa_0\) in I let \(k=\kappa/(1-\kappa)\). Then
\[
 \max_Z\Delta(Z)\longrightarrow \log\frac{k^2}{2\sqrt{k^2-1}},\qquad
 \frac{|\Im Z_{\max}|}{r}\longrightarrow\sqrt{1-2/k^2}.
\]
For fixed \(\kappa<\kappa_0\) the real zero is strictly rightmost. In all regimes, **for every \(\kappa\in I\), the first real zero is the unique zero of minimum modulus**. Thus shifted positive Taylor centers, rather than Taylor expansion at zero, are essential for the spectral Pringsheim obstruction on this whole band.

The real-contact fold, where kappa tends to one, is a different regime treated in [fold-zero-geometry-agent81.md](fold-zero-geometry-agent81.md). The much smaller CM/ID boundary scales are not identified by the present theorem.

## 1. Short-cut expansion, first real zero and uniform log derivatives

Use Sections 1–2 of [fold-zero-geometry-agent81.md](fold-zero-geometry-agent81.md) for the short-cut representation, its fixed-cone complex extension, and the complementary-sector one-pole estimate. They are valid on the larger rectangle \(0\le\eta=b-a\le2\epsilon/L\). The cut Taylor expansion, with derivatives of any fixed order j and one kappa derivative, gives on \(t\asymp L\) in any fixed cone with \(\Re t\asymp L\)
\[
 P(t)=\frac{\epsilon}{t^2}-\frac{\eta}{t}+
       \frac{4\epsilon}{t^3}-\frac{\eta}{t^2}+O(\epsilon L^{-4}). \tag{1}
\]
The omitted term \(-2\eta/t^3\) and higher monomials have the indicated bound. Every t derivative adds an inverse L power to the error. To justify one kappa derivative, differentiate the short-cut density and the tilted contour in eta, then multiply by \(\epsilon/L\); the quadratic parameter remainders remain exponentially small relative to any fixed inverse L power, and the omitted monomials obey the same bound. These estimates also follow directly by integrating each density derivative, with at most fixed logarithmic factors.

Choose small fixed delta so that \((1+\delta)\max I<1\). On the real interval \([(1-\delta)L,(1+\delta)L]\), \(P>0\) by (1) and \(P'/P=O(1/L)\). The ratio \(e^{-t}/P(t)\) strictly decreases from above to below one, giving exactly one root r there. For earlier t the compact uniform convergence and the exponential domination of the \(O(\epsilon)\) cut exclude any zero. At r, \(f'(r)=-P(r)(1+p_1)<0\), so r is simple. Taking logarithms of \(e^{-r}=P(r)\) gives the displayed expansion of r, uniformly. Differentiating this identity and using (1) gives \(r_\kappa=O(1)\), more precisely \(r_\kappa=1/(1-\kappa)+O(\log L/L)\).

Write \(u=\kappa r/L\), \(v_0=\kappa/L\). On a fixed small complex disk \(|t-r|\le c r\), (1) implies
\[
 \log P(t)=\log\epsilon-2\log t+\log(1-v_0t)
 +\frac{4-v_0t}{t(1-v_0t)}+O(r^{-2}), \tag{2}
\]
using the real logarithm at r and its local analytic extension. The last displayed rational function simplifies to \(4/t+3v_0/(1-v_0t)\). Cauchy's estimates, on a slightly smaller disk, and the differentiated estimates give
\[
 r^jp_j=(j-1)!\left(2(-1)^j-(u/(1-u))^j\right)+O(r^{-1}),\quad j\ge1,
\]
with \(\partial_\kappa p_j=O(r^{-j})\). In particular
\[
 r^2p_2=C(u)+D(u)/r+O(r^{-2}),\quad
 C(u)=2-\frac{u^2}{(1-u)^2},\quad
 D(u)=8+6\frac{u^3}{(1-u)^3}. \tag{3}
\]
The D expression is algebraically identical to A69's rational formula. At \(\kappa_0\), \(C'=-A_0\), \(D=8+12\sqrt2\); \(-D/C'=10-6\sqrt2\). Uniform differentiation, using \(\partial_\kappa u=1+O(\log L/L)\), proves strict monotonicity of \(r^2p_2\) on I, so there is exactly one zero \(\kappa_*\). Solving (3) and substituting the r expansion gives the stated two-term formula, independently confirming A69's calculation. In a neighborhood shrinking to \(\kappa_0\),
\[
 \partial_\kappa p_2=(-A_0+o(1))/r^2,\qquad
 p_4=(-12+o(1))/r^4. \tag{4}
\]
The first formula follows by differentiating (3); the derivative of \(r^{-2}\) contributes \(O(r^{-3})\). The second uses \(u/(1-u)\to\sqrt2\).

## 2. Global localization and phase quantization

Fix a positive constant C. Every zero Z with \(\Re Z\ge-r^a-C\) lies in \(|Z|\le M r\) for some fixed M depending on I,C. Indeed at \(|Z|\ge Mr\) such points are in a fixed sector separated from the negative axis. By the one-pole estimate (3) of the fold manuscript, at a zero
\[
 e^{\Re Z^{1/a}}\le C_1|Z|^{(b-1)/a}(\eta/|Z|+\epsilon/|Z|^2)
 \le C_2\epsilon r^{-2}r^{(b-1)/a}(M^{(b-1)/a-1}+M^{(b-1)/a-2}).
\]
On that half-plane, \(\Re Z^{1/a}\ge\min(\Re Z,-1)\): for positive imaginary part the real part of the power increases with height, and its limit on the real axis is at least the real part if that part is <=-1, and at least -1 otherwise. The left side is thus at least \(c e^{-r}\asymp\epsilon/r^2\), whereas \(r^{(b-1)/a}\to1\); large fixed M contradicts the inequality.

In the resulting bounded-scale region, the same sector estimate or the complementary small-cut formula shows at a zero that \(\Re Z\le-L+O(1)\), as in Section 6 of the fold manuscript. In particular with \(t=(-Z)^{1/a}\), \(t=-Z+o(1)\) uniformly there, \(\Re t\asymp r\), \(|\Im t|\le M' r\), and (1) applies on a sufficiently large fixed cone. It implies \(e^{-\Re t}=|P(t)|\le C\epsilon/r^2\), so \(x=\Re(t-r)\) is bounded. We have localized **all** competing zeros to a fixed-width strip \(|x|\le C'\), \(|y|=|\Im t|\le M'r\).

On any such fixed-width bounded-scale strip, enlarged by fixed margins as necessary, (1) gives
\[
 P(r+x+iy)=\frac{\epsilon}{r^2}
 \left[\frac1{(1+iy/r)^2}-\frac{u}{1+iy/r}+O(r^{-1})\right].
\]
The leading coefficient has modulus at least a positive constant depending on I and the height bound, because its numerator is \(1-u-iu(y/r)\), with \(1-u\) separated from zero. Thus P is zero-free throughout that rectangle and \(P'/P=O(1/r)\). Define the analytic log
\[
 \ell(z)=\log(P(r+z)/P(r)),\quad \ell(0)=0,\quad |\ell'(z)|\le C_3/r.
\]
The zeros satisfy
\[
 z+\ell(z)=2\pi i n,\qquad n\in\mathbb Z. \tag{5}
\]
They are simple, since the derivative of the left side is \(1+O(1/r)\). There is at most one solution for each n in the convex strip: integrating \(\ell'\) along the segment between two solutions gives a strict contraction estimate. For each n with \(|2\pi n|\le M_1 r\) for any fixed \(M_1\), choose a taller rectangle and sufficiently wide fixed horizontal margin; on a fixed-radius circle around \(2\pi i n\), the bound \(|\ell(z)|\le C|z|/r\) is smaller than the radius (choose the radius after the height constant, before taking r large). Rouche proves existence. The constants in the log derivative bound may be chosen independently of any fixed horizontal width for r sufficiently large, by the leading coefficient above. Thus all needed labels exist; in particular
\[
 |z_n-2\pi i n|\le C |n|/r,\qquad z_0=0. \tag{6}
\]
Labels with bounded n are ordered by imaginary parts for sufficiently large r.

Put \(Q(y)=\log|P(r+iy)/P(r)|\). Taking real parts of (5), and comparing to the same imaginary height on the line x=0 using the log derivative, gives the **exact** relation
\[
 x(1+e_n)=-Q(y),\qquad |e_n|\le C/r,\quad e_n\in\mathbb R. \tag{7}
\]
If x=0 the equation holds with any e_n=0. For small fixed \(\delta>0\) and \(|y|\le\delta r\),
\[
 Q(y)=-p_2 y^2/2+p_4 y^4/24+O(y^6/r^6), \tag{8}
\]
with all p_j real; the even Taylor terms and uniform bound on the analytic log on a disk of radius cr give the remainder by Cauchy's coefficient estimate. Also in the whole bounded-scale strip,
\[
 Q(y)=\log\frac{\sqrt{1+(u/(1-u))^2(y/r)^2}}{1+(y/r)^2}+O(r^{-1}). \tag{9}
\]
For \(|x+iy|\le\delta r\), the original-variable displacement is
\[
 \Delta=-a r^{a-1}x+O(\epsilon (x^2+y^2)/r), \tag{10}
\]
by Taylor's integral remainder and \(a(a-1)(r+z)^{a-2}=O(\epsilon/r)\). On the larger bounded-scale strip we have simply \(\Delta=-x+o(1)\), since \(\epsilon r\log r\to0\). The stronger (10) is needed in the critical windows.

## 3. Unique minimum modulus

Any zero of modulus at most \(r^a\) lies in the preceding localized strip, because its real part is at least \(-r^a\). It would satisfy \(|r+x+iy|\le r\), or \(2rx+x^2+y^2\le0\). For \(|y|\ge\delta r\) this is impossible since x is bounded. For \(|y|\le\delta r\), (8) gives \(Q(y)=O(y^2/r^2)\); hence (7) gives \(|x|\le C y^2/r^2\). For y nonzero, \(2rx+x^2+y^2\ge(1-C'/r)y^2>0\). For y=0 the unique strip root is z=0, by (5) or the real monotonicity. This proves unique minimum modulus, uniformly for the entire compact interval I, including beyond the spectral crossing.

## 4. Fixed-index crossing shifts

In the window \(\kappa=\kappa_*+\xi/L^2\) with bounded xi, (4) gives \(r^4 p_2\to-A_0\xi\), \(r^4p_4\to-12\). Set \(A=1+p_1\), \(Y=2\pi n\) for fixed n. The logarithmic equation has leading root \(z_0=iY/A\); in the critical window, Taylor expansion and (5) give
\[
 z_n=z_0-\frac1A\left(\frac{p_2z_0^2}2+
              \frac{p_3z_0^3}6+\frac{p_4z_0^4}{24}\right)+O(r^{-5}).
\]
Indeed \(z_n-z_0=O(r^{-3})\); substitution in the displayed terms changes them by \(O(r^{-6})\), and the analytic log tail is \(O(r^{-5})\). The cubic term is purely imaginary. Taking real parts,
\[
 \Re z_n=\frac{Y^2p_2}{2A^3}-\frac{Y^4p_4}{24A^5}+O(r^{-5}). \tag{11}
\]
The same real-part estimate holds uniformly for fixed n on I: away from the critical window the first correction is \(O(r^{-2})\) and the additional term from substituting that leading correction into \(p_2z^2/2\) is purely imaginary at order \(r^{-4}\), while all further real errors are \(O(r^{-5})\). Explicitly, with \(\delta_n=z_n-z_0= -p_2 z_0^2/(2A)+O(r^{-3})\), the substitution term \(p_2 z_0\delta_n\) is purely imaginary to order \(r^{-4}\). All other substitution terms are \(O(r^{-5})\).

Combining (10),(11) gives the claimed limit for \(r^4\Delta_n\), since \(\epsilon/r=o(r^{-4})\). Each pair has a unique crossing in a bounded window around its threshold: differentiating (5) gives \(z_{n,\kappa}=-\ell_\kappa(z_n)/(1+\ell'(z_n))\). In the critical window \(z_n=z_0+O(r^{-3})\), and the real part of this derivative is \(Y^2p_{2,\kappa}/(2A^3)+o(r^{-2})\). To see this, the p1 derivative times z0 is purely imaginary, the p2 derivative times z0 squared is the indicated leading real term, and the higher derivatives and substitution errors are \(o(r^{-2})\) by the differentiated estimates in Section 1. The derivative of the power-map correction in (10) is \(O(\epsilon/r)\) for fixed n, since \(r_\kappa=O(1)\), \(z_{n,\kappa}=O(1/r)\). Therefore \(\partial_\kappa\Delta_n=(A_0Y^2/2+o(1))/r^2>0\). The sign limit on either side of the threshold and this strict monotonicity give its unique exact crossing and the claimed expansion.

## 5. No hidden earlier spectral crossing

For bounded xi, in (8) we have \(|p_2|\le C/r^4\) and \(p_4\le-c/r^4\). Choose delta small enough to absorb the sixth-order remainder into half the negative quartic term. Then for \(|y|\ge Y_0\) and \(|y|\le\delta r\), with sufficiently large fixed \(Y_0\),
\[
 Q(y)\le-c' y^4/r^4.
\]
For \(|y|\ge\delta r\) up to the localized height bound, (9) is bounded strictly below zero because at \(u=\kappa_0\), the square of the leading modulus ratio is \((1+2s^2)/(1+s^2)^2<1\) for nonzero s. Equations (7),(10) show that these zeros all lie strictly left of the first real zero: in the first range the mapping error is smaller than \(c'y^4/r^4\) because \(\epsilon r^3\to0\), and in the second range the gap is bounded below. Thus every competing zero has bounded |y|, and (6) makes it one of finitely many fixed-index pairs. This proves the exact count in the critical window away from the threshold constants.

For kappa in a fixed small neighborhood of \(\kappa_0\) but \(\kappa\le\kappa_*-C_4/L^2\), (4) gives \(p_2\ge c C_4/r^4\), \(p_4\le-c/r^4\). Equation (8) is then strictly negative by at least \(c' y^2/r^4\) for \(0<|y|\le\delta r\); the same compact negative bound from (9) holds for larger |y| after decreasing the fixed neighborhood of \(\kappa_0\). Equations (7),(10) again imply strict leftness. For kappa bounded away below \(\kappa_0\), \(p_2\ge c/r^2\) and the fourth-order remainder is controlled by choosing delta small; (9) has a uniform strict gap for \(|y|\ge\delta r\). This excludes every earlier competing pair. In the critical window containing the first threshold, all n>=2 which could compete are strictly left until after the first crossing, by the limits in Section 4 (there are only finitely many candidates). The unique exact first crossing therefore gives the global threshold and has just that conjugate tie. For kappa above this critical window, choose its fixed width \(C_4\) sufficiently large: \(p_2\le-c C_4/r^4\) near the transition, or \(p_2\le-c/r^2\) away above it, so (11) gives \(\Delta_1>0\) throughout. This proves (i) globally on I, not merely for the first pair in isolation.

## 6. Mesoscopic law: diverging number of crossed pairs

Let \(h=\kappa-\kappa_*>0\) tend to zero with \(r^2h\to\infty\). Equation (4) and the mean-value theorem give \(p_2=(-A_0+o(1))h/r^2\), \(p_4=(-12+o(1))/r^4\). For \(|y|\le\delta r\), (8) becomes
\[
 Q(y)=\frac{(A_0+o(1))h y^2}{2r^2}
       -\frac{(1+o(1))y^4}{2r^4}+O(y^6/r^6). \tag{12}
\]
For any fixed small positive gamma, (12) is strictly positive by at least \(c_\gamma h y^2/r^2\) whenever \(0<|y|\le(\sqrt{A_0}-\gamma)r\sqrt h\). It is strictly negative by at least \(c_\gamma y^4/r^4\) whenever \((\sqrt{A_0}+\gamma)r\sqrt h\le |y|\le\delta r\), by choosing delta small enough and using the relative coefficients in (12). For larger |y| the fixed negative gap from (9) holds. By (7),(10) these signs are precisely the signs of \(\Delta\) in the two regions: the worst power-map error relative to the small positive or negative bounds is \(O(\epsilon r/h)=o(1)\) because \(h r^2\to\infty\). The \(x^2\) contribution is harmless since (7),(12) give \(|x|=O(y^2/r^2)\).

All potential right zeros are now localized to \(|y|\le(\sqrt{A_0}+\gamma)r\sqrt h\), and every nonreal labelled root within the smaller bound is right of the real zero. By (6), the imaginary spacings are \(2\pi n+O(|n|/r)\); at these heights this is \(2\pi n+O(\sqrt h)\). Squeezing the integer label count and letting gamma decrease to zero gives \(N_{\rm right}\sim r\sqrt{A_0h}/\pi\). All these roots are simple by Section 2.

On the same localized range, put \(s=y/(r\sqrt h)\). Equations (7),(10),(12) give uniformly
\[
 \Delta/h^2=(A_0s^2-s^4)/2+o(1).
\]
The even polynomial has maximum \(A_0^2/8\) at \(|s|=\sqrt{A_0/2}\). A root attains this asymptotically by choosing n nearest \(r\sqrt{A_0h/2}/(2\pi)\), which diverges and has spacing negligible on this scale by (6). Every maximizing root has the stated localization since the polynomial maximum is strict in |s|. This proves (ii). Substituting \(h=\kappa_0-\kappa_*\sim 2\kappa_0\log L/L\) and \(A_0\kappa_0=4(1+\sqrt2)\) gives the fixed-leading-parameter consequences.

## 7. Macroscopic maximum

For fixed kappa, the leading ratio in (9) converges uniformly on bounded \(s=y/r\) to \(R(s)=\sqrt{1+k^2s^2}/(1+s^2)\), \(k=\kappa/(1-\kappa)\). Put \(w=s^2\ge0\). If \(k^2>2\), the derivative of \((1+k^2w)/(1+w)^2\) has numerator \(k^2-2-k^2 w\) times a positive denominator, so its unique maximum occurs at \(w=1-2/k^2\) and is \(k^4/[4(k^2-1)]\). If \(k^2\le2\), the unique maximum is one at zero. The global localization includes every possible maximizing zero because the first real zero exists. Equations (7),(9) and the bounded-scale power approximation give the upper bound \(\max\Delta\le\log\max R+o(1)\). For \(k^2>2\), choose the integer label n nearest \(r\sqrt{1-2/k^2}/(2\pi)\); existence and (6) give the matching lower bound and strict maximizer localization. For \(k^2\le2\) the real zero gives the matching bound zero, with exact strict rightmost status below \(\kappa_0\) from Section 5. This proves (iii).

## 8. Review of prior result and consequence

I independently checked the exact A69 blob d9158b6078009ea6ed545ccf16e381b90364b4db of [first-pair-log-log-transition-agent69.md](first-pair-log-log-transition-agent69.md). The cut coefficients, curvature C,D, derivative, curvature-zero asymptotic and real-parity first-pair sign on the \(1/L\) window are correct. Minor sign-convention typo: with the written term \(+2\pi i m\) on the right of \(-z=p_1z+\cdots+2\pi i m\), the choice \(m=-1\) gives leading \(+2\pi i/(1+p_1)\), not negative; this merely exchanges conjugates and has no effect on the real displacement. Mathematical ACCEPT of the claimed first-pair statement, not an independent CM-classification theorem. The new results here locate the actual crossing at distance \(4\pi^2/(A_0 L^2)\) above the curvature zero, exclude any earlier hidden high-index crossing, establish the exact critical counts and mesoscopic/macroscopic laws, and distinguish spectral from modulus transitions.

When a nonreal zero has strictly larger real part than every real zero, choose a sufficiently large positive Taylor center so that a nonreal pole is strictly closer than the first real pole. Pringsheim then excludes CM. That first real pole is indeed the rightmost real pole since r is the first positive real t-zero and positive real Z has E>0. This gives a sharp spectral necessary threshold on I. It is not a sharp CM necessary-and-sufficient threshold: the stronger known CM obstructions occur on the much smaller quadratic-logarithmic gap scale. The statement of (i) concerns spectral geometry only.

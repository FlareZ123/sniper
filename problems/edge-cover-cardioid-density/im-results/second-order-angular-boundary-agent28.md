# First radial correction to the sharp edge-cover zero-free angle

Agent 28, 2026-11-30. Candidate theorem, independent review and priority pending. Companion to [the optimal-sector theorem](optimal-zero-free-sector-agent28.md) and Bencs–Csikvári–Regts (2021), Question 29; not an additional original question count.

## Statement

Let \(\mathscr R\) be the set of all ordinary edge-cover roots of finite simple graphs without isolated vertices, and let \(\mathscr R_{\rm tree}\) be the analogous set for nontrivial simple trees. Use the notation of the optimal-sector theorem:
\[
\phi(\beta)=\max_{\pi\le y\le2\pi}\arctan\frac{-\sin y}{e^{y\cot\beta}-\cos y},\qquad
\theta_*=\max_{0\le\beta\le\pi/2}(\beta-\phi(\beta)).
\]
Write \(\beta_*\) for the unique interior maximizer, \(\phi_*=\phi(\beta_*)\), and set
\[
y_*=\pi+\beta_*+\phi_*,\quad s_*=y_*(\cot\beta_*+i),\qquad
\kappa_*=\frac12\operatorname{Im}\frac{e^{i\theta_*}}{1-e^{-s_*}}
=\frac{\sin^2\beta_*}{2\sin(\beta_*+\phi_*)}>0.
\]
There exist absolute constants \(C,r_0>0\) such that, for every \(0<r<r_0\),

* if \(|\arg z|\le\theta_*+\kappa_*r-Cr^2\) and \(|z|=r\), then \(z\notin\overline{\mathscr R}\);
* if \(|\arg z|\ge\theta_*+\kappa_*r+Cr^2\) and \(|z|=r\), then \(z\in\overline{\mathscr R_{\rm tree}}\). At nonreal \(z\), the point is in the interior of that closure.

Thus the angular boundary is trapped between two curves with the same linear radial correction. In particular, if
\[
\Theta(r)=\inf\{\theta\in[0,\pi]: r e^{i\theta}\in\overline{\mathscr R}\},
\]
then
\[
\boxed{\ \Theta(r)=\theta_*+\kappa_*r+O(r^2)\quad(r\downarrow0).\ }
\]
Numerically \(\theta_*=1.042641255862051\ldots\) and \(\kappa_*=0.4530215828598017\ldots\) (radians). The result neither assumes that the intersection of the root closure with every small circle is an interval nor determines the \(O(r^2)\) correction.

## 1. Analytic setup and the unique nondegenerate critical point

We use the exact grammar \(q=0,\,1/(1+z),\, f_z(\prod_i q_i)\), with \(f_z(w)=(1-w)/(1+z-w)\), from Section 1 of the optimal-sector theorem. If every expression is defined and has modulus less than one, the vertex-removal induction proves zero-freeness of all graphs, even with free/dangling edges. Conversely, every finite expression is a rooted-tree dangling-edge ratio. If a finite tree ratio at a nonreal \(z\) has modulus greater than one with nonzero denominator, the path-ratio and logarithm/Rouché argument of Section 5 there puts \(z\) in the interior of the simple-tree root closure. These implications are exact, not approximations.

When \(q=e^{-s}\) and \(s\) has positive real part, write \(D(s)=1-e^{-s}\) and \(z=re^{i\theta}\). The logarithmic parent exponent is
\[
T_{r,\theta}(s)=\log(1+r e^{i\theta}/D(s)).
\]
For \(u\) in the right half-plane, the principal logarithm satisfies \(\Re\log(1+u)>0\) and its argument lies between 0 and \(\arg u\). This follows by the integral of \(u/(1+tu)\), \(0\le t\le1\), in the corresponding convex cone. For \(v\) in a compact subset of \(\mathbb C\setminus\{0\}\) with arguments in a compact subinterval of \((-\pi,\pi)\), Taylor expansion uniformly gives
\[
\arg\log(1+rv)=\arg v-\frac r2\Im v+O(r^2),
\qquad
|\log(1+rv)|/r=|v|+O(r).
\tag{1}
\]
Indeed \(\log(1+rv)=rv(1-rv/2+O(r^2))\), and the last factor has logarithm \(-rv/2+O(r^2)\); all branch choices are consistent for small \(r\).

For each \(0<\beta<\pi/2\), the unique maximizing \(y=y_\beta\in(\pi,2\pi)\) for \(\phi(\beta)\) satisfies
\[
y_\beta=\pi+\beta+\phi(\beta),\qquad
\sin\phi(\beta)=\sin\beta\,e^{-y_\beta\cot\beta}.
\tag{2}
\]
For completeness, put \(c=\cot\beta\). The derivative of \(-\sin y/(e^{cy}-\cos y)\) has numerator \(1-e^{cy}(\cos y-c\sin y)\), whose derivative on \((\pi,2\pi)\) is \((1+c^2)e^{cy}\sin y<0\). Thus the critical point is unique and the second derivative of the angular objective is strictly negative there. The implicit function theorem gives smooth dependence on \(\beta\). Differentiating (2) gives
\[
(\cot\phi+\cot\beta)\phi'=(\pi+\beta+\phi)\csc^2\beta.
\]
In particular \(\phi'>0\), and at any stationary point of \(\beta-\phi(\beta)\) one has
\[
(\cot\phi+\cot\beta)\phi''=4+(\cot\phi-\cot\beta)^2>0.
\]
Hence the unique maximizer \(\beta_*\) is nondegenerate. On any compact interval \(I\subset(0,\pi/2)\) containing \(\beta_*\) in its interior, some \(c_I>0\) satisfies
\[
\theta_*-\beta+\phi(\beta)\ge c_I(\beta-\beta_*)^2\quad(\beta\in I).
\tag{3}
\]
This follows from the strict second derivative near \(\beta_*\) and strict uniqueness/compactness away from it.

For \(s_\beta=y_\beta(\cot\beta+i)\), (2) implies
\[
e^{i\phi(\beta)}D(s_\beta)
=\cos\phi(\beta)+\frac{\sin\phi(\beta)}{\sin\beta}\cos\beta
=\frac{\sin(\beta+\phi(\beta))}{\sin\beta}.
\]
Thus \(\arg D(s_\beta)=-\phi(\beta)\); at \(\beta_*\), \(\arg(e^{i\theta_*}/D(s_*))=\beta_*\), giving the stated expression for \(\kappa_*\).

## 2. A uniformly sharp upper bound for the logarithmic angle

By conjugation it suffices to treat the upper half-plane. Fix \(\beta=\beta_*\) and put \(\eta=\beta_*-\theta\). For \(\theta\) close to \(\theta_*\), \(\eta\) is positive and less than \(\beta_*\). Consider the convex additive cone
\[
K_\theta=\{s\ne0:-\eta\le\arg s\le\beta_*\}.
\]
We prove that \(T_{r,\theta}\) maps \(K_\theta\) into itself for all sufficiently small \(r\), \(\theta_*\le\theta\le\theta_*+\kappa_*r-C_1r^2\).

First, when \(\arg s\le0\), the elementary bound from the optimal-sector theorem gives \(-\eta\le\arg D(s)\le\phi(\eta)\le\eta\). Therefore \(\arg(e^{i\theta}/D(s))\) is at least \(\theta-\eta\ge-\eta\) and at most \(\theta+\eta=\beta_*\). The argument-contraction property of the logarithm proves the desired inclusion for these inputs, uniformly even if \(D(s)\) is small.

For \(s\) in the upper half of the cone, put \(G(s)=-\arg D(s)\). Then
\[
-\beta_*\le G(s)\le\phi_*,
\]
with equality on the right at exactly \(s_*\). To see uniqueness, write \(s=y(\cot\alpha+i)\) for \(0<\alpha\le\beta_*,y>0\). When \(\sin y<0\), \(G\) increases strictly in \(\alpha\) at fixed \(y\); hence a maximizing point has \(\alpha=\beta_*\). Reducing \(y\) by a positive multiple of \(2\pi\) strictly increases the positive objective. On the first interval \((\pi,2\pi)\) the maximizer is unique by Section 1. When \(\sin y\ge0\), \(G(s)\le0\). Also \(G\to0\) uniformly as \(|s|\to\infty\) in this cone, because \(\Re s\ge |s|\cos\beta_*\); for \(|s|<\pi\), \(G(s)\le0\). Thus outside any fixed small neighborhood \(U\) of \(s_*\), \(G(s)\le\phi_*-\delta_U\) with \(\delta_U>0\), by compactness.

For \(\theta\) near \(\theta_*\), the argument of \(e^{i\theta}/D(s)\) lies in \([-\eta,\theta+\phi_*]\), a compact subinterval of the right half-plane. The lower angular bound for \(T_{r,\theta}(s)\) follows immediately by contraction. Outside \(U\) the upper bound also follows by contraction: \(\theta+\phi_*-\delta_U<\beta_*\) for \(\theta-\theta_*\) sufficiently small.

In \(U\) use the local coordinates \((\alpha,y)\) above, where \(0<\alpha\le\beta_*\). Shrinking \(U\) if necessary, the strictly positive derivative in \(\alpha\) and strictly negative second derivative in \(y\) on the boundary \(\alpha=\beta_*\) give constants \(c_1,c_2>0\) such that
\[
\phi_*-G(s)\ge c_1(\beta_*-\alpha)+c_2(y-y_*)^2.
\tag{4}
\]
Explicitly, integrate the lower bound on \(\partial_\alpha G\) from \(\alpha\) to \(\beta_*\), then apply Taylor's theorem at the boundary's nondegenerate maximum. Since \(D\) is nonzero on the compact closure of a sufficiently small \(U\), the function \(\kappa(s,\theta)=\tfrac12\Im(e^{i\theta}/D(s))\) is smooth there. With \(\kappa(s_*,\theta_*)=\kappa_*\), its variation is bounded by
\[
L\big((\beta_*-\alpha)+|y-y_*|+|\theta-\theta_*|\big).
\tag{5}
\]
Apply (1), (4), and (5). Uniformly for \(s\in U\) and \(0\le\theta-\theta_*=O(r)\), we obtain
\[
\begin{aligned}
\arg T_{r,\theta}(s)
&\le \theta+\phi_*-\kappa_*r
-c_1(\beta_*-\alpha)-c_2(y-y_*)^2\\
&\qquad+Lr((\beta_*-\alpha)+|y-y_*|)+O(r^2)\\
&\le \theta+\phi_*-\kappa_*r+O(r^2).
\end{aligned}
\tag{6}
\]
The final inequality absorbs the linear term in \(\beta_*-\alpha\) for small \(r\), and completes the square in \(y-y_*\). All constants are independent of \(s,r,\theta\) in these ranges. Since \(\theta_*+\phi_*=\beta_*\), choosing \(C_1\) larger than the error constant in (6) gives the upper angular bound \(\arg T_{r,\theta}(s)\le\beta_*\).

Finally the grammar's nonzero constant \(1/(1+z)\) has exponent \(\log(1+z)\in K_\theta\), as \(0\le\theta<\beta_*\). An empty product gives ratio zero, a product containing zero gives the constant, and a product of nonzero ratios has additive exponent in \(K_\theta\). The preceding invariance ensures every exponent has positive real part and every grammar expression is defined, hence proves all-graph zero-freeness.

For \(\theta\le\theta_*\) the earlier exact sector theorem applies. By increasing \(C_1\) to \(C>C_1\) and decreasing \(r_0\), the claimed angular region lies in the *interior* of the union of these zero-free regions (the boundary is a continuous function of \(r\), and the margin is strictly positive). This establishes exclusion from the root closure, not merely nonvanishing of each fixed polynomial.

## 3. Integer-arity escape at the matching correction

We next prove that for \(z=r e^{i\theta}\) with \(\theta\) near \(\theta_*\) on the other side, a finite rooted-tree ratio has modulus greater than one. The key distinction from a fixed-ray asymptotic construction is that the number of recursion steps may diverge as \(r\downarrow0\); all error estimates must therefore hold uniformly at each actual step.

Choose a fixed \(b\in(\beta_*,\pi/2)\) sufficiently close to \(\pi/2\) that
\[
\theta_*-\arg D\big((3\pi/2)(\cot\beta+i)\big)>\pi/2+\delta
\quad(b\le\beta\le\pi/2)
\tag{7}
\]
for some \(\delta>0\). This is possible since at \(\beta=\pi/2\) the denominator is \(1-i\) and \(\theta_*>\pi/4\). The latter follows, for instance, from the explicit \(\arctan(5/3)\) lower bound in the optimal-sector theorem. Choose a compact interval \(I=[\theta_*/2,b]\) and a small fixed \(\delta_0>0\) with \(\theta_*+\delta_0<\beta_*\). All constants below are uniform for \(\theta\in[\theta_*,\theta_*+\delta_0]\).

Start with the exact tree ratio \(q_0=1/(1+z)\) and \(t_0=\log(1+z)\), so for small \(r\), \(\beta_0=\arg t_0\in I\) and \(|t_0|\) is comparable to \(r\). Suppose a finite tree has a defined ratio \(q=e^{-t}\), with \(\beta=\arg t\in I\) and \(c_0r\le |t|\le C_0r\), where fixed positive \(c_0,C_0\) will be chosen below. Let \(m\) be the nearest positive integer to \(y_\beta/\Im t\). Since \(\sin\beta\) is bounded below on \(I\), for small \(r\) this gives
\[
s=mt=s_\beta+O(r),\qquad
\arg s=\beta,\qquad
|\Im s-y_\beta|=O(r).
\]
The estimate follows from the rounding error at most \(1/2\), and constants are uniform on \(I\). By stationarity of \(y_\beta\) on its ray and bounded second derivatives on a compact neighborhood of \(\{s_\beta:\beta\in I\}\),
\[
-\arg D(s)=\phi(\beta)+O(r^2).
\tag{8}
\]
Also \(D(s)\) is bounded away from zero there, and \(|D(s)|\) is bounded above. Hence the new tree obtained by joining \(m\) copies to a fresh root has nonzero partition sum (the new denominator \(D(s)+z\) is nonzero), and its exact exponent is \(t'=T_{r,\theta}(s)\). From (1) and (8),
\[
\arg t'=\theta+\phi(\beta)-r\kappa(\beta,\theta)+O(r^2),\qquad
\kappa(\beta,\theta)=\tfrac12\Im\frac{e^{i\theta}}{D(s_\beta)}.
\tag{9}
\]
The function \(\kappa(\beta,\theta)\) is smooth on the compact domain, and equals \(\kappa_*\) at \((\beta_*,\theta_*)\). Furthermore the modulus estimate in (1), with the uniform lower and upper bounds on \(|D(s)|\), shows that the same comparability \(c_0r\le |t'|\le C_0r\) is preserved. More explicitly first choose a fixed compact tubular neighborhood of the \(s_\beta\) on which \(0<d_{\min}\le|D|\le d_{\max}\); choose \(c_0<\min(1/2,1/(2d_{\max}))\) and \(C_0>\max(2,2/d_{\min})\), then choose \(r\) small so all rounded \(s\) lie in that neighborhood and (1) applies. Thus the constants do not deteriorate with recursion depth.

Put \(\Delta=\theta-\theta_*\). Using (3), the Lipschitz bound on \(\kappa\), and (9),
\[
\begin{aligned}
\arg t'-\beta
&\ge \Delta+c_I(\beta-\beta_*)^2
-r\kappa_*-Lr(|\beta-\beta_*|+\Delta)-C_2r^2\\
&\ge (1-Lr)\Delta-r\kappa_*-C_3r^2.
\end{aligned}
\tag{10}
\]
Again we complete the square. For \(\Delta\ge\kappa_*r+C_4r^2\), choose \(C_4\) sufficiently large that the last line exceeds \(c r^2\) with fixed \(c>0\) for small \(r\). This estimate applies at every actual recursive step, even arbitrarily close to the critical direction. Consequently, starting at \(\beta_0\), the positive angles increase by at least \(c r^2\) while in \(I\). After finitely many steps they must exceed \(b\) (at most \(O(r^{-2})\) steps). All intermediate ratios and partition sums are defined. If the new exponent has negative real part, escape is already achieved.

Otherwise the current angle lies in \((b,\pi/2]\), since (9) gives angles below \(\pi\) for these parameters. Choose the next integer arity nearest to \((3\pi/2)/\Im t\). Its exact product exponent approximates \((3\pi/2)(\cot\beta+i)\) within \(O(r)\). The denominator stays uniformly away from zero on this compact family, including the endpoint \(\beta=\pi/2\), where it is \(1-i\). By (7), the next logarithmic exponent has argument strictly between \(\pi/2\) and \(\pi\) for small \(r\). (The upper bound follows from \(\theta\le\theta_*+\delta_0<\pi/2\) and \(|\arg D|\le\pi/2\), with a fixed margin; all Taylor branches are therefore consistent.) Thus its real part is negative and the corresponding finite rooted-tree ratio exceeds one in modulus.

The escape-to-density implication of Section 5 of the optimal-sector theorem now puts the chosen \(z\) in the interior of \(\overline{\mathscr R_{\rm tree}}\). We have proved this uniformly for \(\theta_*+\kappa_*r+C_4r^2\le\theta\le\theta_*+\delta_0\). The fixed-ray compact-uniform escape construction from that theorem handles the remaining angles \(\theta\in[\theta_*+\delta_0,\pi)\). The negative real ray itself belongs to the path-root closure at small positive radius. Conjugation handles the lower half-plane.

Combining the two bounds with a common enlarged \(C\) and decreased \(r_0\) proves the stated result.

## Scope and reproducibility

This is a rigorous first radial correction with a second-order remainder bound. The numerical constant is illustrative and not an input: solve (2) and the stationary equation \(\cot\phi+\cot\beta=(\pi+\beta+\phi)\csc^2\beta\), then substitute in the displayed expression for \(\kappa_*\). The new ingredients are the nondegenerate saddle estimate (3), the sharp first-order logarithmic angle bound with a uniform remainder, and integer-arity rounding at a stationary point. The latter is essential: a first-order arity rounding loss could obscure the radial correction. No assumption of continuous real branching, or of a limit interchange with a growing number of tree levels, is made. The finite-radius boundary away from zero and the second-order coefficient remain open. Independent review requested.

# Positive-root transition in the first negative-parameter interval, and endpoint laws in every such interval

Agent 114, 2026-12-15. **Author-level new companion results**, not a new original-problem count and not independently accepted yet. This uses the positive-real signed-cut zero-count theorem in [the companion manuscript](aleroev-weighted-and-real-multiplicity-agent114.md), not numerical sampling. The whole analytic theorem is not formalized. The finite algebraic comparisons and general tangent inequality below have Lean 4.36.0-rc2 kernel proofs (see sims/PositiveTransition114.lean).

Write \(E_{\alpha,\beta}(z)=\sum_{k\ge0}z^k/\Gamma(\alpha k+\beta)\), \(1<\alpha<2\), \(h=\alpha-1\). On the positive-Gamma intervals \(\beta=-2m+s\), \(m\ge1,\ 0<s<1\), the companion theorem shows at most two strictly positive real zeros counting multiplicity; none for \(s\ge h\); and two for sufficiently small \(s>0\). For completeness the signed-cut reason is that
\[
G(t):=\alpha e^{-t}t^{\beta-1} E_{\alpha,\beta}(t^\alpha)
=1+\frac{\alpha}{\pi}\int_0^\infty
\frac{e^{-t(u+1)}u^{\alpha-\beta}\big(u^\alpha\sin\pi\beta+\sin\pi(\alpha-\beta)\big)}{1-2u^\alpha\cos\pi\alpha+u^{2\alpha}}\,du.
\]
It follows from the one real pole at 1 and the cut of \(s^{\alpha-\beta}/(s^\alpha-1)\) (first for \(0<\beta<\alpha+1\), then by integer differentiation). When \(0<s<h\), the cut density changes once from negative to positive, at \(u_0^\alpha=\sin(\pi(h-s))/\sin(\pi s)\). Multiplying \(G'\) by \(e^{(u_0+1)t}\) gives a function whose derivative has a strict constant sign: the derivative introduces \(u_0-u\), and the signed density times this factor is of one sign. Thus \(G'\) has at most one zero, simple if it exists. Since \(G(0+)=+\infty\), \(G(\infty)=1\) and its cut contribution is negative at sufficiently large \(t\), it has exactly one strict minimum. The claimed count follows by Rolle including multiplicities. For \(h\le s<1\) the density is positive and \(G>0\). At \(s=0\) the constant coefficient vanishes and the coefficient of \(z\) is negative, so a fixed small positive \(z\) witnesses negativity for all sufficiently small \(s>0\). The end signs at \(s>0\) are positive.

## Theorem 1 (complete first interval)

For every \(1<\alpha<2\) there is a unique \(s_1(\alpha)\in(0,\min(h,1-h))\) such that \(E_{\alpha,-2+s}\) has two simple positive zeros for \(0<s<s_1\), one double positive zero for \(s=s_1\), and no positive zero for \(s_1<s<1\). The transition and its positive double-zero location are real analytic in \(\alpha\). The two roots collide in a nondegenerate square-root fold as \(s\uparrow s_1\).

**Proof.** In addition to the signed-cut exclusion for \(s\ge h\), for \(s\ge1-h\) all coefficients are nonnegative and the constant is positive. Thus it suffices to study \(0<s<b=\min(h,1-h)\), where \(q=1-h-s>0\). The coefficients are
\[
a_0=\frac{(1-s)(2-s)}{\Gamma(s)}>0,\qquad
a_1=-\frac{q}{\Gamma(s+h)}<0,\qquad
a_k=\frac1{\Gamma(s+kh+k-2)}>0\ (k\ge2).
\]
Set \(c_s=a_0/|a_1|\), \(Q_s(w)=E_{\alpha,-2+s}(c_sw)/a_0=1-w+\sum_{k\ge2}C_k(s)w^k\), \(C_k=a_k a_0^{k-1}/|a_1|^k\). We prove that every \(C_k\) is strictly increasing in \(s\) on this interval.

By the gamma recurrence,
\[
\begin{aligned}
(\log C_k)'={}&k\psi(s+h)-(k-1)\psi(s)-\psi(s+kh)\\
&+\frac{k}{q}-(k-1)\left(\frac1{1-s}+\frac1{2-s}\right)
-\sum_{j=0}^{k-3}\frac1{s+kh+j},
\end{aligned}
\]
with empty last sum for \(k=2\). The digamma combination is the convergent sum, over \(n\ge0\), of
\[
\frac{k-1}{s+n}+\frac1{s+kh+n}-\frac{k}{s+h+n}
=\frac{k(k-1)h^2}{(s+n)(s+h+n)(s+kh+n)}>0.
\]
For \(k=2\) this, together with \(q<1-s\) and \(1/(1-s)>1/(2-s)\), proves the claim. For \(k\ge3\), keep only the \(n=0\) summand. Because \(h>s\), it exceeds \((k-2)/(2s)+1/(s+kh)\). The last finite sum is at most \((k-2)/(s+kh)\). Also \(k/q-(k-1)/(1-s)>1\), and \(s<1/2\) gives \(-(k-1)/(2-s)>-2(k-1)/3\). Consequently
\[
\begin{aligned}
(\log C_k)'&>\frac{k-2}{2s}-\frac{k-3}{s+kh}+1-\frac{2(k-1)}3\\
&\ge\frac{k^2-3k+4}{2(k+1)s}+1-\frac{2(k-1)}3\\
&>\frac{k-7}{3}+\frac8{k+1}
=\frac{(k-3)^2+8}{3(k+1)}>0.
\end{aligned}
\]
All strict inequalities are in the stated open interval. The case \(k=3\) permits equality in the middle step, harmless. The numerator \(k^2-3k+4=k(k-3)+4>0\) justifies use of \(s<1/2\).

Now \(Q_s'(0)=-1\), \(Q_s''>0\) for \(w\ge0\) and \(Q_s\to+\infty\), so the unique minimum occurs at \(w_s>0\). Series and their parameter derivatives converge locally uniformly (Stirling for the large-index positive arguments); the minimum location and value are continuous, in fact analytic by \(Q_s''(w_s)>0\). For \(s_2>s_1\) in \((0,b)\), every \(w>0\) satisfies \(Q_{s_2}(w)>Q_{s_1}(w)\); evaluating at \(w_{s_2}\) proves strict increase of the minimum value. Near zero it is negative by the fixed-\(z\) witness. If \(b=1-h\), then \(C_2\to+\infty\), and \(Q_s\ge1-w+C_2 w^2>0\) near \(b\). If \(b=h<1-h\), coefficients and scaling extend continuously to \(s=b\), with \(C_2>0\). The signed-cut positivity there implies a strictly positive minimum (the quadratic lower bound confines minimizers uniformly to a compact interval); therefore positivity already holds near \(b\). Exactly one zero minimum occurs in \((0,b)\). Strict convexity gives the claimed positive-root classification.

At the zero minimum, \(Q_w=0,Q_{ww}>0,Q_s>0\), because the coefficientwise derivatives are positive. Applying the real analytic implicit-function theorem to \(Q=Q_w=0\) (Jacobian determinant \(Q_sQ_{ww}\)) proves joint analytic dependence on \(\alpha\). Taylor expansion at fixed \(\alpha\) gives
\[
w_\pm=w_*\pm\sqrt{2Q_s/Q_{ww}}\sqrt{s_1-s}+O(s_1-s).
\]
For a rigorous expansion introduce \(\delta=\sqrt{s_1-s}\), write \(w=w_*+\delta y\), divide the analytic expansion by \(\delta^2\), and apply the implicit-function theorem at the two simple limiting \(y\)-roots. Multiplication by \(c_s\) converts this to the roots in \(z\). This finishes the proof.

## Theorem 2 (all intervals near either endpoint)

For every fixed integer \(m\ge1\), for \(\alpha>1\) sufficiently close to 1, and for \(\alpha<2\) sufficiently close to 2, the entire interval \(0<s<1,\ \beta=-2m+s\) has exactly the same unique transition classification, at \(s_m(\alpha)\). It is analytic locally in \(\alpha\) and is a nondegenerate fold. Write \(z_m(\alpha)>0\) for the double root.

As \(\alpha=1+h\downarrow1\), put \(X_m=[(2m-1)!/(2m+1)]^{1/(2m)}\). Then
\[
s_m(1+h)\sim \frac{X_m}{2m+1}h^{1+1/(2m)},\qquad
z_m(1+h)\sim X_m h^{1/(2m)}.
\]
As \(\alpha=2-\epsilon\uparrow2\), put \(Y_m=[(2m-2)!/(m+1)]^{1/m}\). Then
\[
s_m(2-\epsilon)\sim\frac{Y_m}{2(2m-1)(m+1)}\epsilon^{1+1/m},\qquad
z_m(2-\epsilon)\sim Y_m\epsilon^{1/m}.
\]
In particular for \(m=1\), the two threshold coefficients are \(1/(3\sqrt3)\) and \(1/8\), and the locations have coefficients \(1/\sqrt3\) and \(1/2\), respectively. Theorem 1 gives the unique classification for the entire \(\alpha\)-range when \(m=1\); for arbitrary fixed \(m>1\) the present theorem asserts only endpoint neighborhoods (not a uniform neighborhood in \(m\)).

**Proof near 1.** Put \(F(h,s,z)=E_{1+h,-2m+s}(z)\), \(a_k=1/\Gamma((1+h)k-2m+s)\). The signed-cut theorem excludes \(s\ge h\), so restrict to \(0<s<h\). Since reciprocal gamma has a simple zero at \(-n\) with derivative \((-1)^n n!\),
\[
a_k=(-1)^k(2m-k)!(kh+s)+O((kh+s)^2)\quad(0\le k\le2m),\qquad
a_{2m+1}=1+O(h).
\]
All \(a_k\) with \(k\ge2m+1\) are positive. The estimates are uniform for \(0\le s\le h\) and fixed \(m\). In particular \(a_0\ge c_0s,\ |a_k|\le Ch\) for \(1\le k\le2m\), \(a_{2m+1}\ge c_1>0\), with fixed constants. If \(F(h,s,z)\le0\) at \(z>0\), then
\[
c_0s+c_1z^{2m+1}\le Ch\sum_{k=1}^{2m}z^k.
\]
For \(z\ge1\) this forces \(z\le C' h<1\) for small \(h\), a contradiction. For \(0<z<1\) it gives
\[
z\le C''h^{1/(2m)},\qquad s\le C'''h^{1+1/(2m)}.
\]
This is a global localization of every nonpositive point, not just roots assumed to lie near zero.

On that whole rectangle (and all smaller nonnegative \(s,z\)), \(\partial_s F=(2m)!+o(1)>0\) uniformly as \(h\downarrow0\). Indeed the constant coefficient has this derivative in the limit, and the sum of the \(k\ge1\) derivatives is \(O(z)\) by locally uniform convergence of the derivative series; for the finitely many early terms use analyticity of reciprocal gamma and for the tail use Stirling uniformly on compact parameter sets. Hence if \(F(h,s_2,z)\le0\), then \(F(h,s_1,z)<0\) for all \(0<s_1<s_2\). The negative-witness parameter set is therefore an initial open interval. It is nonempty by the \(s=0\) witness, and its supremum lies in the interior since the global localization is \(o(h)\). At the supremum there is a nonpositive point by compactness, necessarily at \(z>0\) since \(a_0>0\), and it is a zero minimum by continuity. The multiplicity bound implies an exact double, and opposite endpoint signs plus a negative witness give precisely two simple roots below the supremum. Above it even a nonpositive point is impossible by strict monotonicity on the localization rectangle. This proves unique classification near 1, and \(\partial_s F>0,F_{zz}>0\) at the fold prove analyticity and the square-root expansion as in Theorem 1.

For the asymptotics, set \(s=\kappa h^{1+1/(2m)}\), \(z=xh^{1/(2m)}\). Locally uniformly for bounded nonnegative \(\kappa,x\),
\[
h^{-(1+1/(2m))}F(h,s,z)\longrightarrow
P_\kappa(x)=x^{2m+1}-(2m-1)!x+(2m)!\kappa.
\]
The term \(k=0\) gives the constant, \(k=1\) the linear term, \(2\le k\le2m\) vanish, and \(k=2m+1\) gives the leading monomial. The higher tail is \(O(z^{2m+2})\) uniformly by the same convergence argument. This polynomial has its unique minimum for \(x\ge0\) at \(X_m\), and its minimum is zero exactly when \(\kappa=X_m/(2m+1)\). For fixed \(\kappa\) below this value a fixed \(x=X_m\) gives negativity for small \(h\); above it, any nonpositive point would be in the previously proved bounded rescaled \(x\)-rectangle and contradict uniform convergence to a strictly positive polynomial. Thus the rescaled threshold converges to the stated coefficient. The rescaled double-zero locations are bounded by localization, and every limit point is a zero of the limiting polynomial at its zero minimum, hence equals \(X_m\). This proves both equivalents.

**Proof near 2.** Let \(\epsilon=2-\alpha>0\). For fixed \(m\) and sufficiently small \(\epsilon\), if \(m\epsilon\le s<1\) all coefficients are nonnegative: for \(0\le k\le m\) the argument \(-2(m-k)+(s-k\epsilon)\) is a nonpositive even integer shifted to the right by a number in \([0,1)\); for \(k\ge m+1\) the argument is positive. The constant coefficient is positive. It remains to study \(0<s<m\epsilon\). In this range the uniform expansions are
\[
a_k=(2m-2k)!(s-k\epsilon)+O((s-k\epsilon)^2)\quad(0\le k\le m),\qquad
a_{m+1}=1+O(\epsilon),
\]
and all later terms positive. The argument of the preceding localization, now using
\(c_0s+c_1z^{m+1}\le C\epsilon\sum_{k=1}^m z^k\),
gives \(z\le C'\epsilon^{1/m}\), \(s\le C''\epsilon^{1+1/m}\) at every nonpositive point. On this rectangle \(\partial_s F=(2m)!+o(1)>0\) uniformly. At \(s=0\) the linear coefficient is negative for sufficiently small \(\epsilon\), giving the initial witness. The same compactness and signed-cut multiplicity arguments prove the unique transition and fold. After rescaling \(s=\kappa\epsilon^{1+1/m}\), \(z=x\epsilon^{1/m}\),
\[
\epsilon^{-(1+1/m)}F(2-\epsilon,s,z)\longrightarrow
x^{m+1}-(2m-2)!x+(2m)!\kappa
\]
locally uniformly (here the first argument of \(F\) denotes \(\alpha\)). Its unique minimum is at \(Y_m\), and its zero-minimum constant is \(\kappa=Y_m/[2(2m-1)(m+1)]\). The same global-localization and squeeze argument proves the two equivalents.

## Scope, evidence and next question

This is a complete analytic proof of Theorems 1–2. The signed-cut identity is established in the preceding manuscript; all additional estimates are explicit here. The kernel certificate checks the cleared rational numerator of the digamma summand, the all-integer positivity numerators and the general ordered-field tangent remainder inequality for \(x^d\), by induction on the natural exponent. It does NOT certify gamma/Stirling, contour integration, analytic IFT, or the uniform-asymptotic passages. Local Lean 4.36.0-rc2 with --trust=0 and warningAsError succeeds; all eleven printed declarations use only standard propext, Classical.choice, Quot.sound. No sorry or unverified computed root used.

Related prior work: Sedletskii, "Nonasymptotic Properties of Roots of a Mittag-Leffler Type Function", Mat. Zametki 75 (2004), 405–420, https://www.mathnet.ru/eng/mzm44, counts positive/nonnegative roots for rho>1 in notation Gamma(mu+n/rho), i.e. alpha<1. Gorenflo et al., Mittag-Leffler Functions, Related Topics and Applications, 2nd ed. (2020), Theorem 4.16 explicitly gives the two/one-double/none classification for alpha<1 and a zero-free positive-Gamma interval at alpha=1; it does not assert the unique transition in s or the above endpoint laws for alpha>1. Pskhu 2005 DOI 10.4213/mzm2520 gives real-zero presence regions; its full results have not been exhausted. These are author-level companion results; no literature-priority CLEAR is asserted. For m>=2 away from endpoints, global uniqueness remains open in this work. The one-dimensional signed-Laplace minimization suggests a large-m saddle-point law; investigate rigorously rather than treating numerical trends as proof.

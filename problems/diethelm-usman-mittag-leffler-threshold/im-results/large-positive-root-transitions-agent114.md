# Large negative-parameter interval transitions: eventual uniqueness, monotonicity and sharp three-term asymptotics

Agent 114, 2026-12-15. **Complete author-level analytic companion theorem** to [positive-root transition and endpoint laws](positive-root-transition-agent114.md). No additional original-problem count or priority CLEAR. It resolves the large-index regime of the previously open \(m\ge2\) interior classification. No numerical root search is used in the proof. Algebraic cancellation and the first four centered moments are checked in Lean 4.36.0-rc2, sims/LargeTransition114.lean, but analytic integration, Jensen, Gamma and asymptotic estimates are written proofs.

## Statement

Let \(1<\alpha<2\), \(h=\alpha-1\), \(\beta=-2m+s\) with \(m\) a positive integer and \(0<s<1\). For all sufficiently large \(m\) (uniformly when \(\alpha\) belongs to a compact subinterval of \((1,2)\)), there is exactly one \(s_m(\alpha)\in(0,h)\) such that \(E_{\alpha,-2m+s}\) has two simple positive zeros below this threshold, one exact double positive zero at it, and none above. The threshold is locally analytic in \(\alpha\) and its double-root collision is a nondegenerate square-root fold.

Define \(U>1\) by \(\log U=1+1/U\), and
\[
s_\infty(\alpha)=\frac1\pi\arctan\frac{\sin\pi h}{U^\alpha+\cos\pi h}.
\]
It belongs to \((0,h)\). Write \(p=2m\),
\[
A(s)=\sin\pi s,\quad r(s)=\frac{\sin\pi(h-s)}{\sin\pi s},\quad u_0(s)=r(s)^{1/\alpha},
\quad D(u)=1-2u^\alpha\cos\pi\alpha+u^{2\alpha},
\]
\[
w_s(u)=\frac{u^{\alpha-s}}{D(u)},\qquad b_s(u)=(u+1)w_s(u),\qquad
\Phi(u)=\log u-1-1/u.
\]
At \(s=s_\infty\), \(u_0=U\). For interior \(s\) put
\[
\tau_0(s)=\frac{b_s'(u_0)}{b_s(u_0)}+\frac{\alpha+1}{2u_0},\quad
C(s)=\frac{\alpha^2 A(s)\sqrt{2\pi}}{\pi}
\frac{u_0^{\alpha+2}w_s(u_0)}{u_0+1}
e^{-\tau_0(s)(u_0+1)},\quad
\Lambda(s)=-\frac{r'(s)(u_0+1)}{\alpha r(s)u_0}>0.
\]
Here the prime on \(b_s\) differentiates its argument \(u\). Write \(C_\infty=C(s_\infty),\Lambda_\infty=\Lambda(s_\infty),\tau_\infty=\tau_0(s_\infty)\). Then
\[
s_m=s_\infty-\frac{\frac32\log p-\log C_\infty}{p\Lambda_\infty}
+O\!\left(\frac{(\log p)^2}{p^2}\right).
\]
In particular these thresholds approach \(s_\infty\) from below and are strictly increasing in \(m\) for all sufficiently large \(m\). If the double positive zero is \(z_m=t_m^\alpha\), then
\[
t_m=\frac pU-\frac{\frac32\log p-\log C_\infty}{U+1}
+\tau_\infty+O\!\left(\frac{(\log p)^2}{p}\right).
\]
All error bounds here and the eventual assertions are uniform on compact \(\alpha\)-subintervals. This does not claim uniformity as \(\alpha\to1\) or \(2\), where the fixed-\(m\) endpoint scaling in the preceding manuscript is different.

## 1. Signed-cut maximum and exact positive stationary formula

For \(0<s<h\), the positive-argument signed-cut representation previously proved gives, with \(p=2m\),
\[
F(p,s,t):=1-\alpha e^{-t}t^{-p+s-1}E_{\alpha,-p+s}(t^\alpha)
=\frac{\alpha A(s)}{\pi}e^{-t}
\int_0^\infty u^p e^{-tu} w_s(u)(r(s)-u^\alpha)\,du.
\]
For the proof extend the right side to all real \(p\ge2\); the equality to Mittag-Leffler is only used at even integer \(p\). The cut changes sign at \(u_0\). As \(t\downarrow0\) the negative high-\(u\) part diverges, while the positive low-\(u\) part is bounded. As \(t\to\infty\) the integral is positive (the strictly positive small-\(u\) contribution dominates the exponentially smaller negative tail) and \(F\to0\). Thus a positive global maximum is attained in the interior. Moreover \(e^{(u_0+1)t} F_t\) is strictly decreasing: its derivative has integrand \(-(u+1)(u_0-u)(r-u^\alpha)\) times positive factors. It follows that \(F_t\) has exactly one zero, with \(F_{tt}<0\) there. Write \(t_*(p,s)\) for that unique stationary point and \(M(p,s)=F(p,s,t_*)>0\). These functions are locally real analytic in interior parameters by dominated differentiation and the implicit-function theorem; domination holds on compact parameter sets with \(t>0\).

Set \(W(u)=u^p e^{-t_*u}w_s(u)\) and \(K=\alpha A(s)e^{-t_*}/\pi\). Stationarity gives \(\int W(u)(u+1)(r-u^\alpha)\,du=0\). Subtracting this zero yields the exact positive representation
\[
M=\frac{K}{u_0+1}\int_0^\infty W(u)(r-u^\alpha)(u_0-u)\,du. \tag{1}
\]
The two factors change sign at exactly the same \(u_0\). This avoids cancellation in the small difference of two large saddle integrals.

For even \(p=2m\), positive zeros correspond to \(F=1\). On each side of its unique maximum \(F\) is strictly monotone and at the right endpoint tends to zero, so \(M>1\) gives exactly two simple roots, \(M=1\) exactly one double, and \(M<1\) none. For \(h\le s<1\) the cut in the normalized Mittag-Leffler function is strictly positive and no positive roots exist. It remains to classify \(M=1\) on \((0,h)\).

## 2. Uniform stationary-point bounds, including the whole unbounded sign-change range

Let \(\mathbb E\) denote expectation for density proportional to \(u^p e^{-t_*u} b_s(u)\). Stationarity is precisely \(\mathbb E[u^\alpha]=r=u_0^\alpha\). The logarithmic derivative
\[
L_s(u)=u b_s'(u)/b_s(u)=\alpha-s+\frac{u}{u+1}
-\frac{2\alpha u^\alpha(u^\alpha-\cos\pi\alpha)}{D(u)}
\]
is bounded in absolute value by a constant \(C_0(\alpha)\), uniformly for all \(s\in(0,h)\) and \(u>0\). Indeed the denominator is positive and the last quotient is continuous, with finite limits at zero and infinity; compact \(\alpha\)-subintervals give a uniform bound. Integration by parts (zero boundary terms from the power at zero and the exponential at infinity) gives
\[
t_*\mathbb E[u^q]=\mathbb E[(p+q+L_s(u))u^{q-1}]\qquad(q=1,\alpha).
\]
Jensen yields \(\mathbb E[u]\le u_0\), and Hölder yields \(\mathbb E[u^{\alpha-1}]\le u_0^{\alpha-1}\). Hence for a fixed sufficiently large constant \(C_1\),
\[
p-C_1\ \le\ t_*u_0\ \le\ p+C_1. \tag{2}
\]
This is uniform in the entire interval \(0<s<h\), including \(u_0\to0\) and \(u_0\to\infty\).

The map \(s\mapsto r(s)=\sin\pi h\cot\pi s-\cos\pi h\) is strictly decreasing from infinity to zero, with \(r'=-\pi\sin\pi h/\sin^2\pi s<0\). The strictly increasing \(\Phi(u)\) has unique zero \(U\); its sign is negative below \(U\) and positive above. The displayed arctangent solves \(r(s_\infty)=U^\alpha\) because \(U^\alpha+\cos\pi h>0\), and the unique inverse lies in \((0,h)\).

Fix arbitrary constants \(0<u_+<U<u_-\) with \(u_->2\) (possible since \(U>2\)). We prove uniform bounds outside this compact \(u_0\)-range. If \(u_0\le u_+\), drop the negative part of the original integral for \(M\), bound \(A r=\sin\pi(h-s)\le1\), and note that \(w_s(u)\) is uniformly bounded for \(u\in[0,u_+]\). Using (2) and \(u=u_0 v\),
\[
M\le C e^{-t_*}u_0^{p+1}\int_0^1 v^p e^{-(p-C_1)v}\,dv
\le C' u_0^{p+1}e^{-p-(p-C_1)/u_0}.
\]
Here \(\log v-v\le-1\) for \(v>0\). For \(p>C_1\), the last bound is increasing in \(u_0\); at \(u_+\) it is a constant times \(e^{p\Phi(u_+)}\to0\). Thus \(M<1\) uniformly on the whole \(u_0\le u_+\) range for large \(p\).

If \(u_0\ge u_-\), use (1) and restrict after \(u=u_0 v\) to \(1-2/\sqrt p\le v\le1-1/\sqrt p\), where \(v\ge1/2\) for large \(p\). On this interval, \(v^p e^{-t_*u_0v}\ge c e^{-p}\) uniformly by (2) and the elementary bound \(\log v-v\ge-1-2(1-v)^2\) for \(1/2\le v\le1\). The factors \(1-v^\alpha\) and \(1-v\) are each at least \(1/\sqrt p\). Since \(u=u_0v>1\), \(D(u)\le(1+u^\alpha)^2\le4u^{2\alpha}\), so
\(w_s(u_0v)\ge u_0^{-\alpha-h}/4\).
The factor \(A r=\sin\pi(h-s)\) is bounded below away from zero when \(u_0\ge u_-\), because \(s\) then ranges in an interval with upper endpoint strictly less than \(h\). Also \(u_0/(u_0+1)\) is uniformly bounded below. Including the interval width \(1/\sqrt p\) and \(e^{-t_*}\ge e^{-(p+C_1)/u_0}\) yields
\[
M\ge c p^{-3/2}u_0^{p+1-\alpha-h}e^{-p-(p+C_1)/u_0}.
\]
For large \(p\) this lower bound increases in \(u_0\) (the derivative of its logarithm is \((p+1-\alpha-h)/u_0+(p+C_1)/u_0^2>0\)); at \(u_-\) it diverges because \(\Phi(u_-)>0\). Thus \(M>1\) uniformly for \(u_0\ge u_-\), even as \(s\downarrow0\). These two global estimates show that every possible transition lies in the compact region \(u_+\le u_0\le u_-\) for all sufficiently large \(p\). They also justify the existence of a transition without guessing its location.

## 3. Uniform gamma-expectation expansion in the compact region

From (2) write \(t_*=p/u_0+\tau\), where \(\tau\) is uniformly bounded in this compact region. With \(u=u_0v\), the basic saddle measure is the Gamma distribution \(V\) with shape \(p+1\) and rate \(p\), of unnormalized density \(v^p e^{-pv}\). Its normalizer is
\[
N_p=\Gamma(p+1)/p^{p+1}=\sqrt{2\pi}p^{-1/2}e^{-p}(1+O(p^{-1})).
\]
For \(x=1/p\), the first four raw moments are \(\prod_{j=1}^k(1+jx)\), by the Gamma recurrence. Binomial expansion gives exactly
\[
\mathbb E(V-1)=x,\quad \mathbb E(V-1)^2=x+2x^2,\quad
\mathbb E(V-1)^3=5x^2+6x^3,\quad
\mathbb E(V-1)^4=3x^2+26x^3+24x^4.
\]
For any of the smooth functions \(H\) used below, Taylor expansion through degree three on \([1/2,3/2]\) with uniformly bounded fourth derivative, plus these moments, gives
\[
\mathbb E H(V)=H(1)+p^{-1}[H'(1)+H''(1)/2]+O(p^{-2}). \tag{3}
\]
For completeness, tails outside that interval are exponentially small: the explicit mgf \(\mathbb E e^{aV}=(1-a/p)^{-(p+1)}\) and Markov's inequality at positive or negative fixed multiples of \(p\) give \(O(e^{-cp})\) for both tails. All our \(H\)'s are bounded in magnitude by \(C e^{Cv}(1+v)^C\) on \(v>0\), including the removable quotient \(\log v/(v-1)\) when multiplied by the power weight \(v^{\alpha-s}\); at zero that power controls the logarithm. Cauchy–Schwarz and the same mgf bound their weighted tail contributions exponentially. The local fourth derivatives and global constants are uniform on the compact \(s,u_0,\tau\) region, and also for \(\alpha\) in a compact subinterval. This proves (3) without assuming a differentiable asymptotic remainder.

Apply (3) to \(H(v)=\phi(v)(v^\alpha-1)\) with \(\phi(v)=b_s(u_0v)e^{-\tau u_0v}\). The stationary equation is \(\mathbb EH=0\). Since \(H(1)=0\), \(H'(1)=\alpha\phi(1)\), \(H''(1)=2\alpha\phi'(1)+\alpha(\alpha-1)\phi(1)\), the equation gives
\[
\frac{\phi'(1)}{\phi(1)}=-\frac{\alpha+1}{2}+O(p^{-1}).
\]
The denominator is bounded away from zero on the compact region. Since \(\phi'/\phi=u_0 b_s'/b_s-\tau u_0\) at 1, we obtain
\[
\tau=\tau_0(s)+O(p^{-1}). \tag{4}
\]

Now apply (3) to \(H(v)=B(v)(1-v^\alpha)(1-v)\), \(B(v)=w_s(u_0v)e^{-\tau u_0v}\). Here \(H(1)=H'(1)=0\), \(H''(1)/2=\alpha B(1)>0\). Formula (1) becomes exactly
\[
M=\frac{\alpha A}{\pi} e^{-t_*}u_0^{p+1}N_p\frac{r u_0}{u_0+1}\mathbb E H(V).
\]
Using (3), (4) and Stirling yields, uniformly on the compact region,
\[
M(p,s)=C(s)p^{-3/2}e^{p\Phi(u_0(s))}(1+O(p^{-1})). \tag{5}
\]
The constant is strictly positive and is the one stated above. Notice the exponent \(p^{-3/2}\), rather than \(p^{-1/2}\): the stationary cancellation forces the quadratic factor at the saddle.

## 4. Derivative estimates, eventual uniqueness and monotonicity

We do not differentiate an uncontrolled error in (5). Use the exact envelope identities at \(t_*\), where \(F_t=0\):
\[
M_p=K\int W(r-u^\alpha)\log u\,du,\qquad
M_s=(A'/A)M+r'K Z-M_p,\quad Z=\int W\,du.
\]
Subtract \(\log u_0\,M\) from the first and divide by (1). For the probability measure \(\nu\) with density proportional to \(W(r-u^\alpha)(u_0-u)\), which is positive, this is
\[
\frac{M_p}{M}=\log u_0-(u_0+1)\mathbb E_\nu\frac{\log(u/u_0)}{u-u_0}. \tag{6}
\]
The quotient is defined at \(u=u_0\) by continuity. In the scaled variable \(v\), \(\nu\) has density proportional to \(H(v)\) times the base gamma density, with the \(H\) of the preceding paragraph. Since
\[
\frac{\log v}{v-1}=1-\frac12(v-1)+O((v-1)^2),
\]
the function \(H(v)(\log v/(v-1)-1)\) has vanishing value and first two derivatives at 1 and obeys the bounds for (3). Its expectation is \(O(p^{-2})\), whereas \(\mathbb EH=\alpha B(1)/p+O(p^{-2})\). Thus the ratio in (6) is \(u_0^{-1}(1+O(p^{-1}))\), proving
\[
M_p/M=\Phi(u_0)+O(p^{-1}). \tag{7}
\]
For \(KZ/M\), (1) and (3) give
\[
\frac{KZ}{M}=\frac{u_0+1}{r u_0}\frac{\mathbb EB(V)}{\mathbb EH(V)}
=\frac{(u_0+1)p}{\alpha r u_0}(1+O(p^{-1})).
\]
The second exact envelope identity therefore gives
\[
M_s/M=-p\Lambda(s)+O(1). \tag{8}
\]
Here \(\Lambda(s)>0\) is bounded away from zero on the compact region. Therefore \(M_s<0\) there for sufficiently large \(p\), while the global bounds in section 2 give \(M>1\) on the lower-\(s\) outside region and \(M<1\) on the upper-\(s\) outside region. This proves exactly one transition for all sufficiently large real \(p\), and the original root classification for even integer \(p\). At the transition \(F_{tt}<0\) and \(M_s=F_s<0\), hence the normalized Mittag-Leffler function has positive second \(t\)-derivative and positive \(s\)-derivative at its zero. Analytic IFT gives the asserted analytic transition and nondegenerate fold. All compact uniformities follow because \(r(s)\) maps \(0<s<h\) bijectively to \((0,\infty)\); for fixed \(u_+,u_-\) the inverse \(s(\alpha,u_0)\) stays away from both endpoints on compact \(\alpha\)-intervals, and all bounds above are then uniform.

## 5. Sharp threshold and double-root location

At \(M(p,s(p))=1\), (5) gives
\[
p\Phi(u_0(s(p)))=\tfrac32\log p-\log C(s(p))+O(p^{-1}).
\]
The unique zero of this phase is \(s_\infty\) and its derivative is \(-\Lambda(s)\) (differentiate \(u_0^\alpha=r\)). The last equation and the compact uniform positive slope bound imply \(s(p)-s_\infty=O(\log p/p)\). Taylor expand the phase and the smooth \(\log C\) at \(s_\infty\). Dividing by \(p\) gives
\[
s(p)=s_\infty-\frac{\frac32\log p-\log C_\infty}{p\Lambda_\infty}
+O((\log p)^2/p^2).
\]
This is strictly below \(s_\infty\) for large \(p\). To prove monotonicity, rather than infer it from this expansion, use (7) at the root:
\[
M_p/M=\frac{3\log p}{2p}+O(p^{-1})>0,\quad M_s/M=-p\Lambda_\infty+O(\log p)<0.
\]
By implicit differentiation \(s'(p)=-M_p/M_s>0\), more precisely
\[
s'(p)\sim \frac{3}{2\Lambda_\infty}\frac{\log p}{p^2}.
\]
Thus the integer-index thresholds are eventually strictly increasing. This uses the real-\(p\) signed-cut extension only as an interpolation of the exact even-\(p\) formulas.

Finally \(\Phi'(U)=(U+1)/U^2\), so the phase equation implies
\[
u_0(s(p))=U+\frac{\frac32\log p-\log C_\infty}{p\Phi'(U)}
+O((\log p)^2/p^2).
\]
Inserting this into \(t_*=p/u_0+\tau_0(s)+O(p^{-1})\) from (4) proves the stated location formula. This completes the theorem.

## Evidence and remaining gap

Local strict Lean 4.36.0-rc2 checks ten declarations: exact four gamma centered-moment polynomials, stationary cancellation, matching-sign product, ordered-field moment-bound implications, envelope and phase-slope algebra. Standard axioms only, no sorry, no numerical approximations. It does not formalize probability, special functions, Laplace contours or the asymptotic estimates.

Earlier Sedletskii 2004 counts positive roots for alpha<1 (notation rho=1/alpha); Gorenflo et al. 2020 Theorem 4.16 gives that regime and the alpha=1 classification. Pskhu 2005 gives related real-zero existence regions. No full prior-art exhaustion or independent review of these new large-index formulas yet. This manuscript proves eventual uniqueness for each fixed alpha and uniform compact-alpha ranges, complementing the all-m fixed-index endpoint theorem. Global uniqueness for every finite m>=2 at every 1<alpha<2 remains unproved here. A possible next route is a sharp global derivative inequality for the exact envelope identities (6) and (8), rather than numerical continuation.

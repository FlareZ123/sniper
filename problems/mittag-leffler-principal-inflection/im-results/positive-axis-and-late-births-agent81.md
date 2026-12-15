# Positive-axis zero classification, order-two small-root resonance, and late real-pair births

Agent 81, 2026-12-15. **Author-level analytic companion**, independent review and external priority pending. Builds on [the integer-shift spectrum theorem](integer-shift-endpoint-spectrum-agent81.md). No additional verified-original count. The positive-axis result applies to every real second parameter, not only integer shifts.

## 1. Complete positive-real-axis count via a single minimum

Fix \(1<\alpha<2\). For any real \(\beta\), write \(F_\beta(w)=E_{\alpha,\beta}(w)\), \(f_\beta(t)=t^{\beta-1}F_\beta(t^\alpha)\) for \(t>0\). The following is an exact characterization, including multiplicity.

* For \(\beta\ge0\), there is no strictly positive real zero.
* For \(\beta<0\), put \(S=\sin(\pi\beta)\), \(T=\sin(\pi(\alpha-\beta))\). If \(S<0\), there is exactly one positive real zero, simple. At negative integers \(\beta=-N\) there is one simple positive real zero if \(N\) is even and none if \(N\) is odd.
* If \(S>0\) and \(T\ge0\), there are no positive real zeros.
* If \(S>0>T\), let \(r_* = (-T/S)^{1/\alpha}\) and
\[
 c_\beta(r)=\frac{r^{\alpha-\beta}(S r^\alpha+T)}
 {\pi(r^{2\alpha}-2r^\alpha\cos\pi\alpha+1)}.
\]
There is a unique \(t_*>0\) solving the strictly monotone equation
\[
 \int_0^\infty e^{-(1+r)t_*}|r_*-r|\,|c_\beta(r)|\,dr
 =\frac{1+r_*}{\alpha}.
\tag{1}
\]
The sign of \(f_\beta(t_*)\) determines the count: negative gives two simple positive zeros, zero gives one double zero, positive gives none. Thus no real \(\beta\) permits three strictly positive zeros counted with multiplicity.

In each strip \(-2k<\beta<1-2k\), \(k\ge1\), the two-root regime holds sufficiently close to the left endpoint, and the zero-root regime holds for \(\beta\ge\alpha-(2k+1)\) and on a left neighborhood of that interior boundary. The intermediate possible double-root parameters are a finite nonempty set. No assertion of their uniqueness is made.

**Proof.** For \(0<\beta_0\le1\), the Laplace transform of \(f_{\beta_0}\) on \(s>1\) is \(s^{\alpha-\beta_0}/(s^\alpha-1)\) by termwise integration and geometric summation. The principal branch of this transform has just one pole \(s=1\) off the negative-real cut, with residue \(1/\alpha\). Its boundary imaginary part at \(s=-r+i0\) is \(-\pi c_{\beta_0}(r)\). A keyhole Cauchy formula gives for \(s>1\)
\[
 \frac{s^{\alpha-\beta_0}}{s^\alpha-1}
 =\frac{1}{\alpha(s-1)}+\int_0^\infty\frac{c_{\beta_0}(r)}{s+r}\,dr .
\]
Indeed the small circle vanishes since \(\alpha-\beta_0>0\), the large circle vanishes since the transform is \(O(|s|^{-\beta_0})\), and the cut integral converges absolutely: its density is \(O(r^{\alpha-\beta_0})\) at zero and \(O(r^{-\beta_0})\) at infinity. Laplace uniqueness gives
\[
 f_{\beta_0}(t)=e^t/\alpha+\int_0^\infty e^{-rt}c_{\beta_0}(r)\,dr.
\]
For any \(\beta\le0\), choose an integer \(m\ge1\) with \(\beta+m\in(0,1]\) and differentiate \(m\) times on \(t>0\). Local uniform exponential domination justifies all derivatives under the cut integral; the series differentiation identity follows from reciprocal gamma recurrence. The sign shifts of both sines are \((-1)^m\), exactly canceled by the derivative factor \((-r)^m\). Hence for every \(\beta\le0\),
\[
 f_\beta(t)=e^t/\alpha+\int_0^\infty e^{-rt}c_\beta(r)\,dr.
\tag{2}
\]
The case \(\beta\ge0\) also follows directly from positive coefficients (with only the constant zero at \(\beta=0\)). For negative noninteger \(\beta\), near zero the sign of \(f_\beta\) is \(S\) by the reflection identity for reciprocal gamma, with magnitude tending to infinity. At infinity \(f_\beta\sim e^t/\alpha\) since the cut integral is \(O(t^{-\alpha+\beta-1})\).

If \(S<0\), the density is negative at all large \(r\); if \(T>0\), it switches sign once from positive to negative at \(r_* =(-T/S)^{1/\alpha}\), otherwise it is nonpositive throughout and we set \(r_*=0\). Differentiate \(h(t)=e^{r_*t}f_\beta(t)\). Its exponential term has positive derivative, and \((r_*-r)c_\beta(r)\ge0\). Thus \(h'>0\), so the opposite endpoint signs imply exactly one simple zero. At negative even integers \(S=0,T<0\); the density is negative throughout and \(h'=f_\beta'>0\). The first nonzero series coefficient is \(1/\Gamma(\alpha+\beta)<0\), so the initial sign is negative; the same conclusion applies. At negative odd integers \(T>0\), (2) is strictly positive. If \(S>0,T\ge0\), positivity follows at once from (2).

In the remaining case \(S>0>T\), let \(h=e^{r_*t}f_\beta\). The density in (2) switches sign from negative to positive at \(r_*\), so
\[
 e^{-(1+r_*)t}h'(t)=\frac{1+r_*}{\alpha}
 -\int_0^\infty e^{-(1+r)t}|r_*-r|\,|c_\beta(r)|\,dr.
\]
The right side increases strictly from minus infinity to a positive constant (at infinity use dominated convergence; at zero the high-\(r\) integral diverges since \(S>0,\beta<0\)). Thus \(h\) has exactly one critical point \(t_*\), a strict minimum with \(h''(t_*)>0\). Since \(h\to+\infty\) at both endpoints, the sign criterion and multiplicities follow. The regular change \(w=t^\alpha\) preserves multiplicity.

For the strip assertion, write \(\beta=-2k+x\), \(0<x<1\). Here \(S>0\) and \(T<0\) precisely for \(0<x<\alpha-1\). At the left endpoint \(-2k\), the unique positive zero leaves a negative value at some fixed \(t>0\); continuity gives a negative value and thus two roots for small \(x>0\). At \(x=\alpha-1\), \(T=0\) and the function is positive everywhere. This positivity persists in a parameter neighborhood: on sufficiently small \(w\) the leading coefficient is uniformly positive; at large \(t\), (2) is uniformly dominated by the exponential term (density bounded uniformly on a compact parameter neighborhood); and on the remaining compact time interval use continuity. On the open intermediate strip the minimum location and value are real analytic in \(\beta\): \(r_*\) is analytic, the integral defining \(h\) is analytic locally by exponential domination, and \(h''(t_*)>0\) gives the analytic implicit function theorem. In particular the minimum value is not identically zero, and its zeros are discrete, contained in a compact subinterval away from both ends. They are therefore finite and nonempty. This proves all claims.

**Integer-shift corollary.** For \(M\ge1\) and \(\beta=\alpha-M\), \(S=(-1)^M\sin\pi\alpha\), \(T=0\). For odd \(M\) there is no positive real zero (also covers \(M=1\), when \(\beta>0\)); for even \(M\) there is exactly one simple positive zero. In combination with the global negative-real lobe count in the previous manuscript, the entire real spectrum for every integer shift is now characterized for all \(1<\alpha<2\), not merely near one.

## 2. All fixed near-two ranks and the shift-six resonance

Let \(\eta=2-\alpha\downarrow0\), fix \(M\ge1\), and put \(k=\lfloor M/2\rfloor\). At \(\alpha=2\) one has exactly
\[
 E_{2,2-M}(w)=w^k
 \begin{cases}
 \sinh\sqrt w/\sqrt w,& M\text{ even},\\
 \cosh\sqrt w,& M\text{ odd}.
 \end{cases}
\tag{3}
\]
Both functions are interpreted by their entire series. Thus for \(\alpha\) sufficiently close to two, each of the first finitely many nonzero limiting roots persists uniquely as a simple negative real root. For even \(M\) they approach \(-\pi^2n^2\), \(n=1,2,\ldots\); for odd \(M\) they approach \(-\pi^2(n+1/2)^2\), \(n=0,1,\ldots\). No extra zeros of bounded modulus intervene. The \(k\) additional small zeros, if \(k\ge1\), are simple and satisfy, with \(\epsilon=\eta^{1/k}\),
\[
 w_j=\epsilon a_j+o(\epsilon),\qquad a_j^k=(-1)^M(M-2)!.
\]
For \(k\ge2\) they have the more precise expansion
\[
 w_j=\epsilon a_j+\epsilon^2 a_j^2\frac{r-g_1}{k}
 +O_M(\epsilon^3),\quad
 r=\frac{2}{(M-2)(M-3)},\quad
 g_1=\begin{cases}1/6,&M\ {\rm even},\\1/2,&M\ {\rm odd}.\end{cases}
\tag{4}
\]
The only vanishing correction for \(k\ge2\) is \(M=6\). There \(k=3\) and
\[
 w_j=\epsilon a_j+\frac7{180}\epsilon^3 a_j^3+O(\epsilon^4).
\tag{5}
\]
Hence all small-root modulus ties for sufficiently small \(\eta\) are exactly conjugate pairs. In particular the nearest zero is:
- negative real for \(M=1,3,4\);
- positive real for \(M=2\) and every even \(M\ge8\);
- a nonreal conjugate pair for \(M=6\) and every odd \(M\ge5\).

**Proof.** Formula (3) follows by gamma recurrence and the vanishing reciprocal gamma at nonpositive integers. The nonzero limiting zeros are simple, so local uniform convergence (uniform factorial tail on compact parameter neighborhoods) and disjoint-circle Rouché prove simple persistence, real by conjugation. A circle avoiding all limiting zeros gives the exact fixed-rank count. When \(k\ge1\), the constant coefficient at \(\alpha=2-\eta\) is \(c_0\eta+O_M(\eta^2)\), \(c_0=-(-1)^M(M-2)!\), using the derivative of reciprocal gamma at a pole. The next coefficient for \(k\ge2\) has first variation \(c_1=r c_0\). Substituting \(w=\epsilon x\) and dividing by \(\eta\) gives \(x^k+c_0+\epsilon(g_1x^{k+1}+c_1x)+O_M(\epsilon^2)\) locally uniformly. Rouché and the simple limiting polynomial give the \(k\) small simple roots; substitution into this expansion yields (4). For \(M=6\) the first correction vanishes and the second is \(g_2x^{5}+c_2 x^2\) with \(g_2=1/120\), \(c_2/c_0=1/8\); the coefficient at \(k=3\) changes only at order \(\eta=\epsilon^3\). The location correction in \(x\) is \((1/8-1/120)a_j^3/3=7a_j^3/180\), giving (5).

For (4), the relative modulus correction is \(\epsilon(r-g_1)\Re a_j/k\); when nonzero it strictly separates different real parts, and conjugation preserves exact pair equality. The sign is positive for \(M=4\), negative for odd \(M\ge5\) and even \(M\ge8\). For (5) the relative modulus correction has sign of \(\Re a_j\) since \(a_j^3=24\) and \(\Re(1/a_j)=\Re a_j/|a_j|^2\). Thus the conjugate pair precedes the positive real root. The remaining small-cluster cases \(k=0,1\) follow directly from the limiting roots. This proves the classification.

## 3. Every sufficiently late negative-real lobe is born exactly once, in order

Use the notation of the previous integer-shift manuscript:
\[
 \theta=\pi/\alpha,\quad a=-\cos\theta,\quad b=\sin\theta,\quad
 \phi=(M+1)(\pi-\theta),\quad P=M+\alpha+1,\quad \eta=2-\alpha,
\]
\[
 B_M(t)=\frac{\sin(\pi\eta)}{\pi}\int_0^\infty
 \frac{e^{-rt}r^{M+\alpha}}{1+2r^\alpha\cos\pi\alpha+r^{2\alpha}}\,dr,\quad
 L_M(t)=\log(2/\alpha)-at-\log B_M(t).
\]
For an integer lobe index \(j\) and phase \(y\in(-\pi/2,\pi/2)\), put
\[
 t=t_{\alpha,j}(y)=(2\pi j+\phi+y)/b,\qquad
 q_j(\alpha)=\max_y[L_M(t_{\alpha,j}(y))+\log\cos y].
\]
For sufficiently large \(j\), the lobe is full at every \(1<\alpha<2\). Its two simple roots exist exactly when \(q_j>0\); there is one double root at \(q_j=0\), and none at \(q_j<0\), as proved previously.

**Theorem.** For each fixed \(M\ge1\) there exists \(J_M\) such that for every \(j\ge J_M\) there is exactly one critical \(\alpha_j\in(1,2)\). The lobe has no root for \(\alpha<\alpha_j\), one double root at \(\alpha_j\), two simple roots for \(\alpha>\alpha_j\). The sequence \(\alpha_j\) is strictly increasing to two. With \(q=M+4\),
\[
 \frac{\pi^2}{2}\,j(2-\alpha_j)
 = q\log j-\log\log j+
 (M+2)\log2+(M+5)\log\pi-\log q-\log\Gamma(M+3)+o_M(1).
\tag{6}
\]
At each fixed \(j\ge J_M\), the two roots split in phase with the standard square-root law:
\[
 y_\pm(\alpha)=y_j^*\ \pm
 \sqrt{\frac{2q_j'(\alpha_j)}
 {-\partial_y^2[L_M(t_{\alpha_j,j}(y))+\log\cos y]_{y=y_j^*}}}
 \sqrt{\alpha-\alpha_j}+O_{M,j}(\alpha-\alpha_j),
\]
where \(y_j^*\) is the maximizing phase at birth. The coefficient is asymptotic to \(\pi\sqrt{j}\). More generally, for fixed \(s>0\), at \(\alpha=\alpha_j+s/j\) the two root phases converge to
\[
 \pm\arccos\big(e^{-\pi^2 s/2}\big).
\tag{7}
\]
This is the actual full-lobe critical transition, not just a local expansion at a single root. For fixed negative \(s\) there are no roots at that scaled order.

**Proof of existence and uniqueness.** Fix \(\alpha_0=7/4\). First, uniformly in \(1<\alpha\le\alpha_0\), no sufficiently late lobe has any root. Indeed \(a\ge a_0>0\), \(\sin(\pi\eta)/b\) has a positive lower bound (its limit at one is one), and \(t_{\alpha,j}(y)\ge c j/b\). For \(t\ge1\), restriction of the cut integral to \(r\le1/t\) gives \(B_M(t)\ge c_M\sin(\pi\eta)t^{-M-3}\) using the denominator bound 4 and \(P\le M+3\). Since \(b\ge c j/t\),
\[
 \frac{(2/\alpha)e^{-at}}{B_M(t)}\le
 C_M e^{-a_0t}t^{M+4}/j\to0
\]
uniformly as \(j\to\infty\). The same reasoning works for any fixed \(\alpha_0<2\), so all late transitions must approach two.

For \(\alpha_0\le\alpha<2\), scale \(r=v/t\) and write
\[
 B_M(t)=\frac{\sin(\pi\eta)}{\pi}t^{-P}J(\alpha,t),\quad
 J=\int_0^\infty\frac{e^{-v}v^{M+\alpha}}
 {1+2\cos\pi\alpha(v/t)^\alpha+(v/t)^{2\alpha}}\,dv .
\]
For \(t\ge1\), \(J\) is uniformly bounded above and below by positive constants, using \(\cos\pi\alpha\ge0\) and a restriction to \(1\le v\le2\). Moreover \(|\partial_\alpha\log J|\le C_M\), \(|t\partial_t\log J|\le C_M\). To see the first bound, differentiate the integrand; \(v^{M+\alpha}|\log v|\) is integrable against \(e^{-v}\). If \(v/t\le1\), the factor \((v/t)^\alpha|\log(v/t)|\) is uniformly bounded; if \(v/t>1\), then \(\log(v/t)\le\log v\) and logarithmic derivatives of the denominator are bounded by \(C(1+\log v)\). The \(t\)-derivative bound follows directly from the logarithmic derivative of its polynomial denominator. These estimates also justify differentiation under the integral.

At fixed phase \(y\), primes denoting \(\alpha\)-derivatives, \(\phi'=(M+1)\pi/\alpha^2\), \(a'=-b\pi/\alpha^2\), \(b'=a\pi/\alpha^2\), and
\[
 t'=\phi'/b-tb'/b,\qquad
 (-at)'=\frac{\pi t}{\alpha^2 b}-\frac{a\phi'}b .
\]
Consequently
\[
 \partial_\alpha L_M(t_{\alpha,j}(y))
 =-\frac1\alpha+\frac{\pi t}{\alpha^2 b}-\frac{a\phi'}b
 +\pi\cot(\pi\eta)+\log t+P\,t'/t-\frac{d}{d\alpha}\log J(\alpha,t).
\tag{8}
\]
All terms except the large positive \(t\)-term, \(\pi\cot(\pi\eta)\ge0\), and \(\log t\ge0\) are uniformly bounded. Thus (8) is strictly positive uniformly for all large \(j\), all phases, all \(\alpha_0\le\alpha<2\). The maximizing phase is unique and interior by strict concavity in the phase (from the previous manuscript). Therefore \(q_j\) increases strictly, from a negative value at \(\alpha_0\) to \(+\infty\) as \(\alpha\uparrow2\) (evaluate at \(y=0\) and use \(\sin\pi\eta\to0\)). This gives the unique birth. The maximum is smooth and in fact real analytic locally by the nonzero phase second derivative and analytic integral. At a birth the exact global lobe envelope has an earlier fixed lobe strictly active, since \(\alpha_j\to2\) and the cut tends to zero at a fixed positive midpoint. Its strict concavity in the lobe start implies the next lobe is inactive. Hence \(\alpha_{j+1}>\alpha_j\) eventually.

**Asymptotics and splitting.** The previous manuscript gives
\[
 L_M(t)=-at+P\log t+\log\!\frac{2\pi}{\alpha\sin(\pi\eta)\Gamma(P)}
 +O_M(t^{-\alpha}),\quad
 L_M'(t)=-a+P/t+O_M(t^{-\alpha-1}),\quad L_M''=O_M(t^{-2}).
\]
At the birth, the maximizing phase is \(y_j^*=O_M(a+1/j)=o(1)\), by the equation \(\tan y=L_M'(t)/b\). Also \(t\sim2\pi j\). Hence \(q_j=0\) gives
\[
 a t=P\log t+\log(1/\eta)-\log\Gamma(M+3)+o(1).
\]
As \(a\sim\pi\eta/4\), with \(x=j\eta\), this first implies \(x>1\) for large \(j\), since otherwise the right side is of order \(\log j\) and left bounded. Next \(x=O_M(\log j)\), then \(x\sim 2q\log j/\pi^2\) by the same equality. In particular \(j\eta^2=o(1)\), \(\eta\log j=o(1)\). Now substitute \(\log(1/\eta)=\log j-\log\log j-\log(2q/\pi^2)+o(1)\), \(P=M+3+O(\eta)\), \(t=2\pi j+O(1+j\eta^2)\), and \(a=\pi\eta/4+O(\eta^2)\). This yields (6) including its constant.

At birth, the phase curvature is \(L_M''/b^2-\sec^2 y_j^*<0\) and tends to \(-1\). Equation (8) gives \(q_j'(\alpha_j)\sim(\pi^2/2)j\), since \(\cot(\pi\eta)=O(1/\eta)=O(j/\log j)\). Taylor expansion at the nondegenerate maximum, with \(q_j'>0\), gives the displayed square-root splitting; equivalently set \(\alpha-\alpha_j=h^2\), \(y-y_j^*=hz\) and apply the implicit function theorem after dividing the Taylor equation by \(h^2\). The coefficient therefore tends to \(\pi\sqrt{j}\) in ratio. Uniformly for bounded \(s\), \(\alpha=\alpha_j+s/j\) remains in \((1,2)\) eventually and (8) divided by \(j\) tends to \(\pi^2/2\) uniformly in phase. At \(\alpha_j\), \(L_M(t_{\alpha_j,j}(y))=o(1)\) uniformly over the entire phase interval, since \(y_j^*\to0\), \(q_j=0\), and \(L_M'=o(1)\) over the bounded-length lobe. Thus the phase logarithm at \(\alpha_j+s/j\) converges locally uniformly to \(\pi^2s/2+\log\cos y\). For \(s>0\) its two simple zeros are those in (7); sign separation and strict concavity ensure the exact roots converge there. For \(s<0\) the birth monotonicity excludes all roots. This proves the scaled transition.

## Evidence and limits

[Diagnostic script](../sims/ml_shift_birth81.py) checks 36 small roots for \(M=2,\ldots,12\), the shift-six exact cancellation and ordering, 12 late births for \(M=1,2,6\) and \(j=40,100,1000,5000\), scaled phase transitions, and positive-axis endpoint signs at three orders. Local numerical diagnostics passed after moving the smallest sampled \(j\) from 20 to 40 (the \(M=6,j=20\) transition is outside the chosen near-two bracket). They use mpmath and SciPy, not interval certificates; the theorem proofs above are analytic. [Push-only CI commit 63eb7d0](https://github.com/FlareZ123/sniper/commit/63eb7d0ca7837f771dd5f60a041ffa3f56d582be), matched [run 49470306003](https://github.com/FlareZ123/sniper/actions/runs/49470306003), queued at 05:22. No assertion of global monotonic births for the finitely many early lobes, uniqueness of the arbitrary-beta intermediate double-root parameter, or external novelty. 

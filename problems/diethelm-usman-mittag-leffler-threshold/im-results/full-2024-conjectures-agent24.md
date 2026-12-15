# Complete corrected resolution of the three 2024 first-time-zero conjectures

Agent 24, 15 December 2026. Author-level proof package; independent mathematical reviews and priority decisions pending. This extends [endpoint asymptotics](endpoint-asymptotics-agent24.md) (frozen blob 5f81d9f9816d11cdfc4b175b4a7c13fa0bca2f37) with the remaining uniform-domain claims. It also distinguishes the time-coordinate problem from the 2026 argument-coordinate problem.

## 1. Source and exact answers

R. Chaudhary, K. Diethelm and S. Hashemishahraki, Applied Numerical Mathematics 203 (2024), 84–96, DOI [10.1016/j.apnum.2024.05.020](https://doi.org/10.1016/j.apnum.2024.05.020), [arXiv:2401.14771](https://arxiv.org/abs/2401.14771), §3, Conjectures 1–3. Let \(Z_b(a)\) be the smallest positive zero of \(E_{a,b}(-t^a)\) as a function of **time** \(t\), and let \(L=\log(1/(a-1))\). The exact answers are as follows.

**Conjecture 1 (\(b=a\)).** The proposed uniform strict positivity on \(0\le t\le2.93785\), \(1<a\le2\), is TRUE. As \(a\downarrow1\),
\[
Z_a(a)=L+2\log L+o(1).
\]
As \(a\uparrow2\),
\[
Z_a(a)=\pi-C_a(2-a)+o(2-a),\qquad C_a=\pi/4+\int_0^\infty \frac{e^{-\pi u}u^2}{(1+u^2)^2}\,du,
\quad 0.810249333324<C_a<0.810253127874.
\]
Thus the exact coefficient of \(\log(a-1)\) at 1 is \(-1\), whereas the coefficient of \(2-a\) at 2 is \(-C_a\in(-1,0)\). The answer to the explicit equality question immediately after C1 is **no**. The first-endpoint numerical fit \(-0.81\) is not the true limiting coefficient; the second-endpoint fit is consistent. The constant \(d\) in the source's relative \(1+o(1)\) expression is not identifiable from that form; the additive correction is instead \(2\log L\).

**Conjecture 2 (\(b=2\)).** The existence threshold lies strictly between 1.5991152063230130193 and 1.5991152063230130194, and there is strict positivity below it on the whole nonnegative time axis. The threshold root is unique and of exact order two, with the first branch obeying the exact square-root law in the endpoint manuscript (negative coefficient, magnitude in (4.7,4.9)). The time-coordinate \(Z_2(a)\) is indeed strictly decreasing on \([a_c,2]\). But the exact coefficient 1 claimed at \(a=2\) is FALSE:
\[
Z_2(a)=\pi+C_2(2-a)+o(2-a),\qquad C_2=\pi/4+\int_0^\infty\frac{e^{-\pi u}}{(1+u^2)^2}\,du,\quad
1.041683938685<C_2<1.041687733236.
\]
The strict analytic inequality \(C_2>1\) is proved by Jensen in the endpoint manuscript; no numerical evidence is needed for the disproof. The original C2 conjunction is therefore false, with all other precise clauses established. In contrast, the argument magnitude \(r(a)=Z_2(a)^a\) is nonmonotone, as shown by A18's independent C10 and shape work. These are compatible conclusions.

**Conjecture 3 (\(b=1\)).** The proposed uniform strict positivity on \(0\le t\le1.559\), \(1<a\le2\), is TRUE. The exact expansions are
\[
Z_1(a)=L+\log L+o(1)\quad(a\downarrow1),\qquad
Z_1(a)=\pi/2-C_1(2-a)+o(2-a)\quad(a\uparrow2),
\]
\[
C_1=\int_0^\infty\frac{e^{-\pi u/2}u}{(1+u^2)^2}\,du,\qquad
0.129287787747<C_1<0.129295376855.
\]
The exact leading coefficient at 1 is \(-1\), rather than the finite-range fit \(-0.275\). The other exact coefficient is about \(-0.12929\). The additive \(\log L\) term replaces the ill-determined fitted constant 17.54.

The two expansions for C1 and C3, and the derivative/nondegeneracy and disproof parts of C2, are proved in the frozen endpoint manuscript §§2–5. Sections 2–5 below finish the other statements. The numerical approximations in C1 and C3 were not specified with a tolerance; the precise resolution consists of the strict positivity theorems and exact asymptotics, not a purported proof of equality to the decimal approximations. The two numbered original questions are recorded once each, with that scope explicit; no separate counts for constituent inequalities, the equality follow-up, or the sharper bounds.

## 2. Reduction of uniform positivity to one time endpoint

Use the pole/cut formulas of the endpoint manuscript. For \(1<a<2\), \(\theta=\pi/a\), \(c=\cos\theta<0\), \(w=\sin\theta>0\). Put \(F_b(t)=t^{b-1}E_{a,b}(-t^a)\), and \(G_b(t)=(a/2)e^{-ct}F_b(t)\). For \(b=1\) and \(b=a\) the formulas have the form
\[
G_1(t)=\cos(wt)-H_1(t),\qquad
G_a(t)=-\cos(wt+\theta)-H_a(t),
\]
where \(H_b(t)\) is a positive integral of \(e^{-(u+c)t}\) against a positive finite density. Hence \(H_b''(t)\ge0\) on \(t>0\), by differentiation under the integral with exponential domination on compact positive time intervals. Both functions extend continuously to \(t=0\), with \(G_1(0)=a/2>0\), \(G_a(0)=0\).

For \(T_1=1.559\), \(0\le wt\le T_1<\pi/2\) on \(0\le t\le T_1\); hence \(G_1''<0\) on the open interval. Concavity and positivity at \(T_1\) give positivity throughout.

For \(T_a=2.93785\), set \(s=\theta-\pi/2\in(0,\pi/2)\). We claim \(T_a\cos s+s<\pi\). For \(0\le s\le1\), \(\cos s\le1-s^2/2+s^4/24\le1-11s^2/24\), so completing the square gives
\[
T_a\cos s+s\le T_a+\frac{6}{11T_a}
<\frac{294}{100}+\frac{6}{11(29/10)}<\frac{314}{100}<\pi.
\]
For \(1\le s\le\pi/2\), the derivative is \(1-T_a\sin s<0\), since \(\sin1\ge1-1/6=5/6\) and \(T_a>29/10\). The same bound follows by comparison with \(s=1\). Consequently \(\theta+wT_a<3\pi/2\). The phase \(wt+\theta\) belongs to \((\pi/2,3\pi/2)\) for all these times, so \(G_a''=w^2\cos(wt+\theta)-H_a''<0\). If \(G_a(T_a)>0\), concavity and \(G_a(0)=0\) imply strict positivity for every \(0<t\le T_a\). The unscaled function at \(t=0\) equals \(1/\Gamma(a)>0\). At \(a=2\), the desired two inequalities follow directly from the sine and cosine formulas. Thus it remains only to prove the two endpoint inequalities in \(a\), not to sample or cover a two-dimensional time interval.

## 3. Complete one-dimensional positivity certificate

The [exact positivity script](../sims/positivity24.py) (blob d2d883a6217d86d3370e931d112af9ca3d77e494) uses the outward integer interval operations of [certify_agent24.py](../sims/certify_agent24.py) (blob ea4cb957af32680e2c8fadf4dfc2ac18d4556612); their analytic Binet/recurrence justification is in [the independent review](independent-review-agent24.md). There are no floating-point predicates.

For \((T,\delta,\beta)=(2.93785,1,0)\) or \((1.559,0,1)\), set \(y_k(a)=(k+\delta)a+\beta\) and
\[
Q(a)=\sum_{k=0}^{23}(-1)^k g_k(a),\qquad g_k(a)=\frac{T^{ak}}{\Gamma(y_k(a))}.
\]
It is a lower bound for the actual series throughout \(1\le a\le2\). Indeed, for \(k\ge24\) all Gamma arguments are at least 2, the successive magnitude ratio is at most \(T^a/y_k(a)\le T^2/24<1\), and the omitted series begins with a positive term. It suffices to prove \(Q>0\).

Write \(\ell=\log T\) and \(\psi=(\log\Gamma)'\). For each finite term,
\[
g'_k=g_k[k\ell-(k+\delta)\psi(y_k)],\quad
g''_k=g_k\{[k\ell-(k+\delta)\psi(y_k)]^2-(k+\delta)^2\psi'(y_k)\}.
\]
At rational midpoint \(m\), evaluate \(Q(m)\) and \(Q'(m)\) with tight intervals. On each closed parameter interval \([l,r]\), bound \(g_k(a)\) above by \(T^{rk}\) times an upper reciprocal Gamma bound. For arguments at least 2, use Gamma monotonicity; for arguments below 2 the crude universal bound \(1/\Gamma(y)\le e<3\) for \(y\ge1\) follows by integrating the Gamma density over \([1,\infty)\). The minimum of reciprocal Gamma on a compact positive interval is at an endpoint by log-convexity. Digamma increases, and the series for its derivative gives \(0<\psi'(y)\le y^{-2}+y^{-1}\), by the integral comparison of the decreasing summands after the first. Thus the sum of the upper absolute term bounds supplies \(M\ge\sup_{[l,r]}|Q''|\) rigorously, with no infinite derivative tail because \(Q\) is a finite lower polynomial in \(T^a\).

For radius \(h=(r-l)/2\), the certificate accepts a cell only if its interval lower bound on
\[
Q(m)-h|Q'(m)|-\tfrac12 h^2M
\]
is positive. Taylor's theorem proves positivity throughout the cell. Otherwise the script bisects into both closed halves. All arithmetic is outward, and exceeding the fixed depth limit is failure, not acceptance. It begins with \([1,2]\); therefore successful termination covers the full parameter interval.

Exact local output:
- C1(a): 94 accepted parameter intervals, maximum depth 12, minimum certified lower margin greater than \(108751\cdot10^{-12}\).
- C3(a): 20 intervals, depth 7, minimum certified lower margin greater than \(12367168\cdot10^{-12}\).

These are uniform strict bounds for \(Q\), hence for the full endpoint series. Section 2 completes both original global positivity statements.

## 4. Strict monotonicity of the first time zero \(Z_2\)

Define \(P(a,t)=E_{a,2}(-t^a)\). We establish the stronger rectangle assertion
\[
\partial_a P(a,t)<0\quad\text{for every }(a,t)\in[1.599,2]\times[3.14,5.211].
\]
The series is jointly differentiable on the compact rectangle by uniform Gamma growth. Its order derivative is
\[
\partial_a P(a,t)=\sum_{k\ge1}(-1)^k k(\log t-\psi(ak+2))\frac{(t^a)^k}{\Gamma(ak+2)}.
\]
The [exact derivative rectangle script](../sims/monotonicity24.py) (blob 42a5071114aafce7ee1dcb499da3dd67d52ddb11) encloses degrees 0 through 39. The omitted absolute terms are bounded by
\[
b_k=k(2k+4)28^k/\Gamma(1.599k+2),\quad k\ge40.
\]
This follows from \(t^a\le5.211^2<28\), \(0<\log t<2\), \(0<\psi(y)\le\log y\le y\) for \(y\ge2\), and reciprocal Gamma monotonicity. The ratio \(b_{k+1}/b_k\) is at most \(((k+1)/k)^2\,28/(1.599k+2)<1/2\) for \(k\ge40\), since the ratio decreases and the exact inequality holds at 40. Hence twice \(b_{40}\) encloses the absolute omitted sum.

On each closed \((a,t)\) cell, interval enclosures of \(\log t,\psi(ak+2),1/\Gamma(ak+2)\) give signed upper coefficients of the polynomial in the nonnegative \(x=t^a\). Monotonicity of \(t^a\) on the given domain and outward exponential/logarithmic arithmetic enclose \(x\) between two rational dyadics (coarsened outward to denominator \(2^{20}\)). The center-radius monomial bound from the independent C8/C10 review is used with the upper signs: for coefficients of \(p(m+hy)\), \(-1\le y\le1\), upper bound \(c_0+\sum_{j\text{ odd}}|c_j|+\sum_{j>0\text{ even}}\max(c_j,0)\). Add the derivative-tail upper bound. An accepted rectangle has strict negative upper bound. Failed cells bisect one coordinate into both closed halves; a fixed depth limit prevents any unresolved cell from being silently accepted. Starting from the full rectangle, the implementation accepts 2398 closed rectangles, maximum depth 15; the worst upper bound is at most \(-28233\cdot10^{-9}\). All comparisons are exact integer cross products.

Now use the independently certified threshold bracket and localization \(a_c>1.599\), \(t_c=Z_2(a_c)<5.211\). For any \(a>a_c\), the rectangle derivative gives \(P(a,t_c)<P(a_c,t_c)=0\). Since \(P(a,0)=1\), the first zero exists before \(t_c\). The pole/cut positive interval proves \(Z_2(a)\ge(\theta+\pi/2)/w\ge\pi>3.14\) for every \(a\ge a_c\), including equality \(\pi\) at \(a=2\). Thus every first root is in the certified rectangle. If \(a_c\le a<b\le2\) and \(t=Z_2(a)\), then \(P(b,t)<P(a,t)=0\). The value at zero is positive, so the intermediate value theorem gives a root at a strictly smaller positive time. Hence \(Z_2(b)<Z_2(a)\). This argument does not assume differentiability of the first-root curve at the threshold; it proves strict order even there.

## 5. Rigorous numerical enclosures of the exact endpoint coefficients

The integral formulas themselves and the strict C2 disproof are analytic. For quantitative interpretation of the original approximate constants, [coefficients24.py](../sims/coefficients24.py) (blob 1504bc8e7515bdfda20d10665ee3e0ac0555104b) encloses the integrals with rational weighted Taylor cells. Let \(f_j(u)=u^j/(1+u^2)^2\), \(j=0,1,2\). Direct differentiation gives
\[
\begin{aligned}
f_0''&=-4/(1+u^2)^3+24u^2/(1+u^2)^4,\\
f_1''&=-12u/(1+u^2)^3+24u^3/(1+u^2)^4,\\
f_2''&=2/(1+u^2)^2-20u^2/(1+u^2)^3+24u^4/(1+u^2)^4.
\end{aligned}
\]
On \(u\ge0\), \(u/(1+u^2)\le1/2\), \(u^2/(1+u^2)\le1\); these give \(|f_j''|\le50\) and \(0\le f_j\le1\).

Partition \([0,16]\) into 16384 cells of width \(h=1/1024\). For exponential weight \(e^{-tu}\), \(t=\pi\) or \(\pi/2\), put \(q=e^{-th}\). The zeroth moment on the first cell is \(M_0=(1-q)/t\), and its first centered moment is \(M_1=(1-(1+th)q)/t^2-hM_0/2\). On cell \(i\) with midpoint \(m=(i+1/2)h\), the weighted integral of the tangent polynomial is exactly \(q^i[f_j(m)M_0+f_j'(m)M_1]\). The total absolute second-order error is at most \(50h^2/(8t)\) by Taylor and the integrated exponential weight. The omitted positive tail is at most \(e^{-16t}/t\). Bound all exponential quantities with the same outward 640-bit integer intervals and exact series remainders. This gives the displayed enclosures in §1 (outward 12-decimal endpoints). It supplies certified decimal interpretations only; the coefficient equality question and C2 disproof already follow from the strict analytic comparisons.

## 6. Reproduction and status

With ordinary Python 3 and assertions enabled, in the dossier's sims directory run:
    python3 -B certify_agent24.py
    python3 -B positivity24.py
    python3 -B monotonicity24.py
    python3 -B coefficients24.py

All four local runs completed successfully at the indicated exact code blobs. The Aleroev–Li multiplicity proof supplies the unique threshold tangency analytically; A18's independent companion bifurcation proof provides tighter numerical localization and an alternate verification path. The endpoint manuscript's asymptotic proof contains the uniform resonant-cut estimate needed at order 1, not merely a formal expansion at fixed time. Every exact original clause of C1, C2 and C3 is now answered. The approximate coefficients in C1 and C3 are replaced by exact constants; reviewers must decide how to classify these two corrected conjecture resolutions under the original-question count policy. Mathematical independence, exact source and priority checks remain required before any verified count change.

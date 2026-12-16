# The optimal uniform gap is 4 − π

**Author-level companion prepared within Agent80, 14 December 2026.** The exact-mass comparison and discrete convolution estimate used below are those in Agent41's main proof, pinned at manuscript blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`. This note sharpens its quantitative constant. It is not a second original-problem count or an independent review of its own result. The finite arithmetic certificate is exact; the analytic argument is presently a written proof, not a Lean formalization.

## Theorem

For every integer \(n\geq2\) and every real \(0<a\leq1/2\), define

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
\int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx.
\]

Then

\[
L_n(a)\leq\frac{n^{-a}}a-(4-\pi)n^{-a-1}.
\tag{1}
\]

Equality holds exactly when \(n=2\) and \(a=1/2\). In particular, \(4-\pi\) is the largest possible constant independent of both parameters in an estimate of the form (1).

Write the normalized gap as

\[
G_n(a)=n^{a+1}\left(\frac{n^{-a}}a-L_n(a)\right).
\tag{2}
\]

The proof has two parts: reduce the parameter range to \(a=1/2\), then control that endpoint by an analytic tail estimate and thirteen exact rational checks.

## 1. Exact identities and the estimate imported from the main proof

On \([m,m+1]\), set

\[
D_{m,a}(x)=
\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a}.
\]

Direct integration and integration by parts give

\[
L_n(a)=J_n(a)+E_n(a),\quad
J_n(a)=\int_1^n x^{-a-1}(n-x)^{-a}\,dx,
\]

\[
E_n(a)=a\sum_{m=1}^{n-1}\int_m^{m+1}D_{m,a}(x)(n-x)^{-a-1}\,dx.
\tag{3}
\]

The main proof establishes

\[
0\leq D_{m,a}(m+t)\leq a m^{-a-2}t(1-t),
\tag{4}
\]

and the parameter-free bound

\[
H_n:=\sum_{m=1}^{n-1}m^{-2}\int_0^1t(1-t)
\left(\frac{n}{n-m-t}\right)^{3/2}dt
\leq\frac{8\sqrt2}{3}.
\tag{5}
\]

It also establishes the stronger parameter-dependent version of its gap estimate,

\[
G_n(a)\geq\frac{1-a}{a}-\frac{8\sqrt2}{3}a^2.
\tag{6}
\]

These are the only estimates imported from that proof. All endpoint terms in (3) vanish because they are bounded by a constant times \((n-x)^{1-a}\).

## 2. Reduction to the endpoint exponent

First suppose \(0<a\leq2/5\). Equation (6) gives

\[
G_n(a)\geq\frac32-\frac{32\sqrt2}{75}
>\frac{43}{50}>4-\pi.
\tag{7}
\]

Here \(\sqrt2<3/2\), and the elementary bound \(\pi>157/50\) is certified in Section 5.

We next prove that \(G_n(a)\) is strictly decreasing on \([2/5,1/2]\). Put

\[
u=1-\frac1n,\qquad
A_n(a)=\frac na(1-u^{1-a}),\qquad
B_n(a)=\int_1^n\left(\frac{n}{x(n-x)}\right)^a dx,
\]

and \(\mathcal E_n(a)=n^{a+1}E_n(a)\). Differentiating \(x^{-a}(n-x)^{1-a}\) and integrating gives the exact decomposition

\[
G_n(a)=A_n(a)+\left(\frac1a-2\right)B_n(a)-\mathcal E_n(a).
\tag{8}
\]

### The first two terms decrease sufficiently rapidly

Concavity gives \(1-u^{1-a}\geq(1-a)/n\). Consequently

\[
A_n'(a)
=-\frac n{a^2}(1-u^{1-a})+\frac na u^{1-a}\log u
\leq-\frac{1-a}{a^2}\leq-2.
\tag{9}
\]

Let \(q(x)=n/[x(n-x)]=1/x+1/(n-x)\). We have \(B_n(a)\geq1\). Indeed, \(q(x)\geq4/n\). For \(n=2,3\), this implies \(B_n(a)\geq n-1\geq1\). For \(n\geq4\), use \(a\leq1/2\) to get \(B_n(a)\geq2(n-1)/\sqrt n\geq1\).

On \([1,n-1]\), \(q(x)\leq2\). On the last cell, write \(y=n-x\in(0,1]\); then \(q(x)\leq2/y\). It follows that

\[
\begin{aligned}
B_n'(a)
&\leq (\log2)B_n(a)
 +2^a\int_0^1y^{-a}(-\log y)dy\\
&=(\log2)B_n(a)+\frac{2^a}{(1-a)^2}
\leq7B_n(a).
\end{aligned}
\tag{10}
\]

The final inequality uses \(\log2<1\), \(2^a<3/2\), \((1-a)^{-2}\leq4\), and \(B_n(a)\geq1\). On the parameter interval under consideration, \(1/a-2\in[0,1/2]\), so

\[
\frac d{da}\left[\left(\frac1a-2\right)B_n(a)\right]
\leq\left(-4+\frac72\right)B_n(a)\leq-\frac12.
\tag{11}
\]

### A possible decrease in the error costs less than 1

The exact algebraic form of the cumulative difference gives

\[
aD_{m,a}(x)=m^{-a}
\left(1-\left(\frac m x\right)^a\right)
\left(1-\left(\frac x{m+1}\right)^a\right).
\]

Thus \(\mathcal E_n(a)=\sum_m\int_m^{m+1}e_{m,a}(x)dx\), where

\[
e_{m,a}(x)=\frac n{n-x}
\left(\frac n{m(n-x)}\right)^a
\left(1-\left(\frac m x\right)^a\right)
\left(1-\left(\frac x{m+1}\right)^a\right).
\tag{12}
\]

For an interior point of a cell the final two factors increase with \(a\). Logarithmic differentiation therefore yields

\[
\partial_a e_{m,a}(x)
\geq-\log(m)\,e_{m,a}(x),
\tag{13}
\]

because \(n/(n-x)\geq1\). For \(a\geq2/5\),

\[
m^{-a}\log m\leq m^{-2/5}\log m
\leq\frac5{2e}<1.
\tag{14}
\]

The middle inequality is the maximum of \((5/2)ye^{-y}\) for \(y\geq0\); \(e>5/2\) follows already from its first four series terms. Combining (4), (5), and (12)–(14),

\[
\begin{aligned}
\sum_m\int_m^{m+1}(\log m)e_{m,a}(x)dx
&\leq a^2\sum_m m^{-2}\int_0^1t(1-t)
\left(\frac n{n-m-t}\right)^{3/2}dt\\
&\leq\frac{2\sqrt2}{3}<1.
\end{aligned}
\]

Hence \(\mathcal E_n'(a)>-1\). Differentiation under the finite sum of integrals is valid: on the last cell, the densities and their parameter derivatives are dominated uniformly for \(2/5\leq a\leq1/2\) by a constant times \((n-x)^{-1/2}(1+|\log(n-x)|)\); other endpoints are harmless.

Equations (8)–(11) now imply

\[
G_n'(a)<-2-\frac12+1<0.
\tag{15}
\]

Together with (7), this reduces (1) to \(a=1/2\), and ensures strictness when \(a<1/2\).

## 3. Endpoint error: formulas with only square roots

At \(a=1/2\), (8) becomes

\[
G_n(1/2)=A_n(1/2)-\mathcal E_n(1/2),\qquad
A_n(1/2)=\frac2{1+\sqrt{1-1/n}}>1.
\tag{16}
\]

For \(x=m+t\), rationalizing both square-root differences gives

\[
\frac12D_{m,1/2}(m+t)=t(1-t)c_m(m+t),
\]

\[
c_m(x)=\frac1{(\sqrt x+\sqrt m)(\sqrt{m+1}+\sqrt x)\sqrt{m(m+1)x}}.
\tag{17}
\]

This is positive, decreasing, and convex in \(x\). To see convexity, apart from a positive constant it is the product of \(x^{-1/2}\), \((\sqrt x+\sqrt m)^{-1}\), and \((\sqrt x+\sqrt{m+1})^{-1}\). Each factor is positive, decreasing, and convex; the product has nonnegative second derivative by the product rule.

Write

\[
c_m:=c_m(m)=\frac1{2m^{3/2}\sqrt{m+1}(\sqrt m+\sqrt{m+1})}.
\]

Since \(c_m(m+1)=mc_m/(m+1)\), the chord bound gives

\[
c_m(m+t)\leq c_m\left(1-\frac t{m+1}\right),
\qquad c_m\leq\frac1{4m^{5/2}}.
\tag{18}
\]

Put

\[
I_k=\int_0^1\frac{t(1-t)}{(k-t)^{3/2}}dt
=\frac43\left[(4k-3)\sqrt k-(4k-1)\sqrt{k-1}\right].
\tag{19}
\]

In particular \(I_1=4/3\), and \(I_k\leq1/[6(k-1)^{3/2}]\) for \(k\geq2\). The mean of \(t\) for the density in (19) is \(4/5\) at \(k=1\), and is at least \(1/2\) for every \(k\). The latter follows by pairing \(t\) and \(1-t\): the factor \((k-t)^{-3/2}\) is increasing, while \(t(1-t)\) is symmetric. Therefore (17)–(18) give the explicit upper bound

\[
\mathcal E_n(1/2)\leq V_n:=n^{3/2}\sum_{m=1}^{n-1}c_m I_{n-m}
\left(1-\frac{\mu_{n-m}}{m+1}\right),
\quad
\mu_1=\frac45,\quad \mu_k=\frac12\ (k\geq2).
\tag{20}
\]

This is a finite radical expression, not an integral or an inverse-trigonometric numerical approximation.

## 4. Every n ≥ 16: an analytic bound

First,

\[
\sum_{m=2}^{\infty}c_m<\frac1{14}.
\tag{21}
\]

Here are convenient rational bounds. Each of the first three follows by squaring positive rational bounds for the indicated square roots:

\[
c_2<\frac{649}{20000},\qquad
c_3<\frac{129}{10000},\qquad
c_4<\frac{33}{5000}.
\]

By (18) and the decreasing-function integral bound,

\[
\sum_{m=5}^{\infty}c_m
\leq\frac14\left(5^{-5/2}+\int_5^\infty x^{-5/2}dx\right)
=\frac{13}{300\sqrt5}<\frac{97}{5000}.
\]

The sum of these four rational bounds is \(1427/20000<1/14\).

Use the weaker bound \(c_m(m+t)\leq c_m\) in (17), and split the error into four disjoint pieces: \(m=1\); \(2\leq m\leq\lfloor n/2\rfloor\); \(m=n-1\); and \(\lfloor n/2\rfloor<m\leq n-2\). For \(n\geq16\), their contributions to \(\mathcal E_n(1/2)\) are respectively bounded above by

\[
\begin{array}{c|c|c}
\text{indices}&\text{uniform bound}&\text{rational upper bound}\\\hline
m=1&\displaystyle\frac{c_1}{6}\left(\frac87\right)^{3/2}&\displaystyle\frac3{100}\\[3pt]
2\leq m\leq\lfloor n/2\rfloor&\displaystyle\frac1{84}\left(\frac{16}7\right)^{3/2}&\displaystyle\frac{103}{2500}\\[3pt]
m=n-1&\displaystyle\frac{64}{675\sqrt{15}}&\displaystyle\frac{49}{2000}\\[3pt]
\lfloor n/2\rfloor<m\leq n-2&\displaystyle\frac{\sqrt2}{32}&\displaystyle\frac{221}{5000}
\end{array}
\tag{22}
\]

For the first line use \(I_{n-1}\leq1/[6(n-2)^{3/2}]\). For the second, \(n-m-t\geq(n-2)/2\), \(2n/(n-2)\leq16/7\), (21), and \(\int_0^1t(1-t)dt=1/6\). For the third, (18) gives \(n^{3/2}/[3(n-1)^{5/2}]\), which decreases with \(n\); its value at 16 is the displayed bound.

For the last line, \(m>n/2\) gives \(n^{3/2}c_m<\sqrt2/n\), while

\[
\sum_{k=2}^{\infty}I_k
\leq\frac16\sum_{r=1}^{\infty}r^{-3/2}
<\frac16\left(1+\int_1^\infty x^{-3/2}dx\right)=\frac12.
\]

The rational comparisons in (22) are checked by the exact certificate described below. Their sum is \(1399/10000<7/50\), so

\[
\mathcal E_n(1/2)<\frac7{50},\qquad
G_n(1/2)>\frac{43}{50}>4-\pi\quad(n\geq16).
\tag{23}
\]

## 5. The remaining endpoint cases and exact certificate

For \(3\leq n\leq15\), evaluate the upper bound (20) with rational square-root enclosures. Let

\[
\ell_k=10^{-6}\left\lfloor10^6\sqrt k\right\rfloor,\qquad
u_k=\ell_k+10^{-6},
\]

allowing \(u_k=\ell_k\) when the lower endpoint is already exact. Integer-square comparisons establish \(\ell_k\leq\sqrt k\leq u_k\). An upper bound for \(c_m\) is obtained by replacing every square root in its positive denominator by its lower bound. An upper bound for \(I_k\) is obtained in (19) using \(u_k\) in the positive term and \(\ell_{k-1}\) in the subtracted term. Finally use \(n u_n\) for \(n^{3/2}\). All operations are rational.

The resulting upper bounds, rounded **upward** to six decimal places, are:

| n | Certified upper bound for V_n | Bound used in the proof |
|---:|---:|---:|
| 3 | 0.218895 | 11/50 |
| 4 | 0.168129 | 17/100 |
| 5 | 0.139036 | 7/50 |
| 6 | 0.120059 | 7/50 |
| 7 | 0.106761 | 7/50 |
| 8 | 0.096883 | 7/50 |
| 9 | 0.089226 | 7/50 |
| 10 | 0.082989 | 7/50 |
| 11 | 0.078006 | 7/50 |
| 12 | 0.074003 | 7/50 |
| 13 | 0.070678 | 7/50 |
| 14 | 0.067865 | 7/50 |
| 15 | 0.065217 | 7/50 |

For \(5\leq n\leq15\), (16) gives \(G_n(1/2)>43/50\). At \(n=3\), \(A_3(1/2)=6-2\sqrt6>11/10\), hence \(G_3(1/2)>22/25\). At \(n=4\), \(A_4(1/2)=8-4\sqrt3>107/100\), hence \(G_4(1/2)>9/10\). Both bounds exceed \(43/50\).

The file [SharpGapCertificate.py](../sims/SharpGapCertificate.py) verifies this entire table, (21), all four rational comparisons in (22), and the two small-n bounds for A. It uses only Python's integer square root and exact `Fraction` arithmetic. The recorded execution passes every assertion. This is a finite exact arithmetic certificate for the written reduction, not a claim that the analytic theorem has been formalized in a proof assistant.

For completeness, the needed bound \(\pi>157/50\) has an equally short rational certificate. For \(x>0\),

\[
\arctan x>x-\frac{x^3}{3}+\frac{x^5}{5}-\frac{x^7}{7},
\]

because the difference is the integral of \(t^8/(1+t^2)>0\). Also \(\arctan(1/2)+\arctan(1/3)=\pi/4\), by the addition formula and the ranges of these angles. Applying the displayed lower bound at \(1/2\) and \(1/3\) gives

\[
\pi>\frac{1538665}{489888}>\frac{157}{50}.
\tag{24}
\]

Finally, the case \(n=2,a=1/2\) is exact:

\[
L_2(1/2)=\frac1{\sqrt2}\int_1^2\frac{dx}{\sqrt{x(2-x)}}
=\frac{\pi}{2\sqrt2},\qquad G_2(1/2)=4-\pi.
\]

Equations (7), (15), (23), and the thirteen certified endpoint bounds prove the theorem, its equality statement, and optimality. ∎

## Reference and scope

- Agent41, *A fractional integral inequality with a uniform quantitative gap*, manuscript blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`, especially equations (9)–(13) and Lemma 1: <https://github.com/FlareZ123/sniper/blob/main/problems/fractional-sum-integral-inequality/results/proof.md>.
- Original question: Mikhail_K, *An inequality which involves a sum of integrals*, MathOverflow 230175: <https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals>.

The result here strengthens the same original inequality. It does not assert that the optimal-gap question was separately posed in the external source, and does not add a separate original-question count.

## Scoped Lean certificate

The exact finite arithmetic is also certified by [SharpGapCertificate80.lean](../sims/SharpGapCertificate80.lean), blob `a817a95cd3af24668d74ee7766639b76bb3f2573`. [Run 49328248540](https://github.com/FlareZ123/sniper/actions/runs/49328248540) compiled the source, replayed it with the standard Lean 4.36.0-rc2 kernel, and matched eight separately supplied expected statements. The [audit record](../im-results/sharp-gap-lean-audit-agent80.json) records the exact source, artifact and axiom dependencies (only standard propext, Quot.sound and Classical.choice). The arithmetic uses ordinary-kernel `decide +kernel`, not native evaluation. This certifies the rational square-root enclosures, every finite bound, and the rational tail constants. The integrals, derivatives and their reduction to those bounds remain written mathematics; the rational `piLower` declaration does not itself formalize the real arctangent or pi argument.

The [author-team crosscheck](../im-results/sharp-gap-author-check-agent80.md) accepted the mathematical text before this link adjustment and certificate annotation. An independent persistent-identity review of the new optimal-gap theorem remains pending.

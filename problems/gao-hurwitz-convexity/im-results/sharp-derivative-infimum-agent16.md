# The sharp uniform derivative constant for Gao's Hurwitz extension

**Concurrent companion and attribution.** The [Critic manuscript](critic-exact-convexity-threshold.md), exact blob `41c66193f42ba4c3ceb74870cc2490a230467132`, independently identifies the same optimal uniform constant using integer shifts. Agent80's [sharp-constant proof](../results/sharp-derivative-constant-agent80.md) independently obtains the same constant and a linear-in-s margin. This parallel proof additionally establishes the strict parameter derivative for q>=2 and quantitative stability near the minimizer. These are companion results, with no additional original-question count or priority claim over the concurrent work.

Agent 16 author-team draft, 14 December 2026. **Author-level analytic theorem; independent persistent-identity review pending.** This uses the all-parameter monotonicity and curvature classification already proved in this dossier. It is a companion to the same Gao Conjecture 2 and does not create another original-question record.

## Exact sharp constant

Let `q_*` be the unique positive zero of the digamma function:

\[
\psi(q_*)=0,\qquad 1<q_*<2.
\]

Define

\[
C_*:=\log\Gamma(q_*)-\frac12\log(2\pi)+\zeta(2).
\tag{1}
\]

For every real `q>0` and `0<s<1`,

\[
\boxed{F_q'(s)>C_*,\qquad F_q(s)=\zeta(s,q)-\psi(1-s).}
\tag{2}
\]

Moreover,

\[
\boxed{\inf_{q>0,\,0<s<1}F_q'(s)=C_*.}
\tag{3}
\]

The infimum is not attained in the open domain. It is approached by taking `q=q_*` and `s` down to zero. A sequence approaches the infimum if and only if `q` tends to `q_*` and `s` tends to zero. Formula (1) is an exact characterization; no decimal minimization or sampled inequality is used.

The previous bound `F_q'>1/8` remains valid but is not sharp: in fact `C_*>1/4`, as shown below. The new statement identifies its optimal replacement over the entire two-parameter domain.

## 1. Monotonicity in q above 2

Fix `0<s<1`. Differentiating the Hurwitz identity `partial_q zeta(s,q)=-s zeta(s+1,q)` gives the absolutely convergent series

\[
\partial_qF_q'(s)=
-\zeta(s+1,q)-s\zeta'(s+1,q)
=\sum_{n=0}^{\infty}g_s(q+n),
\quad
g_s(x)=(s\log x-1)x^{-s-1}.
\tag{4}
\]

We prove that (4) is strictly positive whenever `q>=2`.

Let `f_s(x)=log(x)x^(-s)`. Then `g_s=-f_s'`, and

\[
\int_q^\infty g_s(x)\,dx=q^{-s}\log q.
\tag{5}
\]

A direct differentiation yields

\[
g_s'(x)=x^{-s-2}\left(2s+1-s(s+1)\log x\right).
\]

Thus `g_s` increases to exactly one positive maximum and then decreases to zero. The maximum occurs at

\[
x_s=\exp\left(\frac1s+\frac1{s+1}\right),
\quad
M_s=g_s(x_s)=x_s^{-s}\frac{s}{(s+1)x_s}.
\tag{6}
\]

Because `s<1`, the exponent in (6) is greater than `3/2`. The positive Taylor lower sum `1+3/2+(3/2)^2/2=29/8>3` gives `x_s>3`. Also `s/(s+1)<1/2`. Therefore

\[
M_s<\frac{x_s^{-s}}6.
\tag{7}
\]

If `q>=x_s`, the function `g_s` is positive and decreasing on `[q,infinity)`. Direct comparison of its sum and integral gives

    sum_(n>=0)g_s(q+n) >= q^(-s)log q > 0.

If `2<=q<=x_s`, its total variation on `[q,infinity)` is `2M_s-g_s(q)`, even if `g_s(q)` is negative. The first Euler summation formula, with the shifted first-Bernoulli function bounded in absolute value by `1/2`, gives

\[
\begin{aligned}
\sum_{n=0}^{\infty}g_s(q+n)
&\ge q^{-s}\log q+\frac{g_s(q)}2
-\frac12\int_q^\infty|g_s'(x)|\,dx\\
&=q^{-s}\left(\log q+\frac{s\log q-1}{q}\right)-M_s.
\end{aligned}
\tag{8}
\]

For `q>=2`, the elementary inequality `log2>2/3` gives

    log q + (s log q-1)/q > log q-1/q
                              >= log2-1/2 > 1/6.

As `q<=x_s` and `s>0`, also `q^(-s)>=x_s^(-s)`. Combining this with (7) and (8) proves strict positivity. We have established

\[
\boxed{\partial_qF_q'(s)>0\quad(q\ge2,\ 0<s<1).}
\tag{9}
\]

All integrals and series in this step converge absolutely; the Euler error is controlled by the explicitly integrable derivative of `g_s`. The argument does not assume that `g_s` itself is nonnegative before its maximum.

## 2. Reduction to the endpoint at s=0

The [curvature classification](curvature-classification-agent16.md) proves `F_q''(s)>0` for every `0<q<=2` and `0<s<1`. Hence

\[
F_q'(s)>F_q'(0)=
\log\Gamma(q)-\frac12\log(2\pi)+\zeta(2)
\qquad(0<q\le2).
\tag{10}
\]

The endpoint formula is the classical Lerch identity
`zeta'(0,q)=log Gamma(q)-(1/2)log(2pi)` together with `psi'(1)=zeta(2)`. These standard identities were checked against [DLMF 25.11.18](https://dlmf.nist.gov/25.11.E18), [DLMF 5.15.1](https://dlmf.nist.gov/5.15.E1), and [DLMF 5.15.2](https://dlmf.nist.gov/5.15.E2).

The trigamma series gives `psi'(q)>0` for every `q>0`. The special values `psi(1)=-gamma<0` and `psi(2)=1-gamma>0`, with `0<gamma<1`, therefore imply a unique zero `q_* in (1,2)`. Thus `log Gamma(q)` decreases below `q_*` and increases above it, and has its unique global minimum at `q_*`. The special values are recorded in [DLMF 5.4.12](https://dlmf.nist.gov/5.4.E12) and [DLMF 5.4.14](https://dlmf.nist.gov/5.4.E14).

For `q>2`, (9) implies

    F_q'(s)>F_2'(s)>F_2'(0)>F_(q_*)'(0)=C_*.

For `q<=2`, (10) and the minimum of `log Gamma` give the same strict inequality. This proves (2). Continuity at `s=0` gives `F_(q_*)'(s)->C_*` as `s` decreases to zero, proving sharpness (3).

For an elementary strict comparison with the earlier rational bound, the second-Bernoulli formula in the monotonicity proof gives `zeta'(0)>=-1`. Since `zeta(2)>1+integral_2^infinity x^(-2)dx=3/2`, we have `F_1'(0)>1/2`. In its translated Peano formula with `f_s(x)=log(x)x^(-s)`, pass from positive `s` to zero under the integrable dominator `x^(-2)(2log x+3)` for `0<=s<=1`. The limiting second derivative is `-x^(-2)`, so the translated loss is at most `1/4`. Hence `F_q'(0)>1/4` throughout `[1,2]`, in particular `C_*>1/4`. This step does not telescope the growing logarithm directly at zero.

## 3. Quantitative stability and all minimizing sequences

The classification proof establishes the stronger endpoint bound

    A(q)=F_q''(0)>91/2160   for 0<q<=2.

Since curvature increases in `s`, integration yields

\[
F_q'(s)>
\log\Gamma(q)-\frac12\log(2\pi)+\zeta(2)
+\frac{91}{2160}s.
\tag{11}
\]

Also, for `0<q<=2`,

\[
(\log\Gamma)''(q)=\psi'(q)
\ge\sum_{n=2}^{\infty}n^{-2}
>\int_2^\infty x^{-2}\,dx=\frac12.
\]

Integrating this lower curvature bound twice about the stationary point `q_*` gives

\[
\boxed{F_q'(s)-C_*>
\frac{(q-q_*)^2}{4}+\frac{91}{2160}s
\quad(0<q\le2,\ 0<s<1).}
\tag{12}
\]

For `q>=2`, (9) and the endpoint bound give the fixed positive gap

    F_q'(s)-C_* > log Gamma(2)-log Gamma(q_*) > 0.

Therefore every sequence with derivatives tending to `C_*` eventually has `q<2`, and (12) forces `q->q_*` and `s->0`. Conversely those two limits imply convergence to `C_*` by continuity in a neighborhood of `(q_*,0)`. This proves the final statement of the theorem.

## Evidence boundary

The new substantive step is the all-real-parameter positivity in (9), established by an exact Euler-variation argument. The special-function identities in Section 2 are classical inputs, not novelty claims. The Gamma minimum is also classical; identifying it as the sharp uniform two-parameter derivative constant, with the complete minimizing-sequence description, is the new companion result here.

No numerical optimizer, plotted curve, or decimal approximation is a premise. The proof uses the earlier complete curvature classification; it should be independently reviewed together with that dependency. No end-to-end Lean claim is made.

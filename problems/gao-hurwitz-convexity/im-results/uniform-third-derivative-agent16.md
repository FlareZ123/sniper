# Uniformly increasing curvature for the Hurwitz-zeta extension

**Concurrent companion and attribution.** The independently prepared [Critic proof](critic-exact-convexity-threshold.md), exact blob `41c66193f42ba4c3ceb74870cc2490a230467132`, establishes the stronger uniform bound 19/384 by a B3 Euler argument. The present B4/Peano proof was developed in parallel and is retained as a distinct analytic route, not a priority claim or an additional original solution.

Agent 16 author-team theorem, 14 December 2026. **Author-level analytic theorem; independent persistent-identity review pending.** This strengthens the all-parameter monotonicity theorem in `uniform-monotonicity-agent16.md`. It is a companion to the same Gao conjecture and creates no additional original-question count. No end-to-end Lean formalization is claimed.

## Theorem

For every real `q>0` and `0<s<1`, let

    F_q(s)=zeta(s,q)-psi(1-s),

with analytic continuation of Hurwitz zeta in its first argument and `psi` the digamma function. Then

\[
\boxed{F_q'''(s)>\frac1{48}.}
\tag{1}
\]

Consequently, `F_q'` is strictly convex, and `F_q''` is strictly increasing with

    F_q''(b)-F_q''(a) > (b-a)/48   for 0<a<b<1.

The original function can have at most one inflection point in `(0,1)`. If one exists, it changes from concavity to convexity. This does **not** assert that `F_q` itself is convex for every parameter; that claim was already disproved by Agent 80.

## 1. Unshifted lower bound with the exact fourth-Bernoulli remainder

For `0<=t<=1`, let

    B_4(t)=t^2(1-t)^2-1/30.

The periodic extension satisfies `|B_4({x})|<=1/30`, because `0<=t^2(1-t)^2<=1/16` and `1/16-1/30=7/240<1/30`. Two further integrations by parts in the second-Bernoulli formula from the monotonicity proof give

\[
\zeta(s)=\frac1{s-1}+\frac12+\frac{s}{12}
-\frac{s(s+1)(s+2)}{720}+R(s),
\qquad
R(s)=-\frac{P(s)}{24}I(s),
\tag{2}
\]

where

\[
P(s)=s(s+1)(s+2)(s+3),\qquad
I(s)=\int_1^\infty B_4(\{x\})x^{-s-4}\,dx.
\]

For the integration signs, the periodic third Bernoulli polynomial has derivative `3B_2` and vanishes at integer endpoints. The fourth has derivative `4B_3` and value `-1/30` at integer endpoints. Thus

    integral B_2 x^(-s-2)
      = (s+2)/360 + (s+2)(s+3)/12 integral B_4 x^(-s-4),

which gives exactly (2), including both minus signs. The remainder and its derivatives converge absolutely and locally uniformly on `s>-3`.

For `k=0,1,2,3`,

\[
|I^{(k)}(s)|\le\frac{k!}{30(s+3)^{k+1}}.
\]

All derivatives of `P` appearing below are nonnegative on `[0,1]`. Consequently

\[
|R'''(s)|\le\frac1{720}\left(
\frac{P'''(s)}{s+3}+\frac{3P''(s)}{(s+3)^2}
+\frac{6P'(s)}{(s+3)^3}+\frac{6P(s)}{(s+3)^4}
\right)\le\frac{89}{1920}.
\tag{3}
\]

The final uniform inequality is an exact polynomial identity. The numerator inside the parentheses, on denominator `(s+3)^4`, is

    Q(s)=90s^4+792s^3+2532s^2+3456s+1674,

and

\[
\frac{267}{8}(s+3)^4-Q(s)
=\frac38(1-s)(s+3)(151s^2+742s+915)\ge0
\quad(0\le s\le1).
\]

Since `(267/8)/720=89/1920`, this proves (3).

The polygamma series, obtained by differentiating the trigamma series twice, is

\[
\psi'''(1-s)=\frac6{(1-s)^4}
+6\sum_{n=2}^{\infty}(n-s)^{-4}.
\]

The third derivative of the pole `1/(s-1)` in (2) is `-6/(1-s)^4`, so the poles cancel exactly in `F_1'''`. The third derivative of the cubic term is `-1/120`. For `0<s<1`, a decreasing-integrand comparison gives

\[
\begin{aligned}
F_1'''(s)
&>6\left(\frac1{16}+\frac1{81}+\frac1{256}
+\int_5^\infty x^{-4}\,dx\right)
-\frac1{120}-\frac{89}{1920}\\
&=\frac{46853}{108000}.
\end{aligned}
\tag{4}
\]

There is no zeta-value approximation in this estimate: the displayed tail integral is exactly `1/375`.

## 2. Uniform translated loss on 1<=q<=2

Fix `0<s<1` and put

    f_s(x)=(log x)^3 x^(-s),   x>=1.

For `0<=a<=1`, the locally uniformly convergent differentiated Hurwitz difference gives

\[
F_{1+a}'''(s)=F_1'''(s)+D_s(a),\qquad
D_s(a)=\sum_{n=1}^{\infty}\bigl(f_s(n)-f_s(n+a)\bigr).
\tag{5}
\]

As in the first-derivative proof, use the nonnegative interpolation kernel

    K_a(t)=(1-a)t       for 0<=t<=a,
           a(1-t)      for a<=t<=1.

It satisfies `0<=K_a<=1/4`. The exact interpolation identity gives

\[
D_s(a)=\sum_{n=1}^{\infty}\int_0^1 K_a(t)f_s''(n+t)\,dt.
\tag{6}
\]

Indeed, the sum through `N` has the additional telescoping term `a(f_s(1)-f_s(N+1))`, which tends to zero since `f_s(1)=0` and `f_s(x)->0`. The second derivative is absolutely integrable on `[1,infinity)`. The ordinary difference series in (5) and its local differentiation are justified for `s>0`; no assertion about that termwise series at `s=0` is needed.

Let `y=log x`. Direct differentiation gives

\[
\begin{aligned}
f_s'(x)&=e^{-(s+1)y}y^2(3-sy),\\
f_s''(x)&=e^{-(s+2)y}y\left[s(s+1)y^2-3(2s+1)y+6\right].
\end{aligned}
\tag{7}
\]

The quadratic in the second line has two positive roots: its discriminant is `12s^2+12s+9>0`, its sum of roots is positive, and its product is positive. Its value at `y=3/s` is `-3`. Thus `f_s'` increases from zero to one positive maximum, decreases to one negative minimum, and then increases to zero. The total negative mass of `f_s''` is exactly

    max_(x>=1) f_s'(x) - min_(x>=1) f_s'(x).

On the positive part, simply drop the negative term and `e^(-sy)<=1` in (7):

\[
f_s'(x)\le3y^2e^{-y}\le\frac{12}{e^2}<\frac{41}{25}.
\tag{8}
\]

For the final strict rational inequality, the exponential series gives `e>65/24`, and exact arithmetic gives `12(24/65)^2<41/25`.

On the negative part, put `z=sy>=3`. Because `s<=1`, also `y>=3`, and

\[
-f_s'(x)=y^2e^{-y}(z-3)e^{-z}
\le\frac9{e^3}\frac1{e^4}
=\frac9{e^7}<\frac1{100}.
\tag{9}
\]

Here `y^2e^{-y}` decreases for `y>=3`, and `(z-3)e^{-z}` has maximum `e^{-4}` at `z=4`. The last rational comparison follows from `e>8/3` and `9(3/8)^7<1/100`.

This also corrects a tempting but invalid shortcut: for a fixed `y>4`, the negative magnitude need not be maximized at `s=1`; the maximizer of `(sy-3)e^{-sy}` is `s=4/y`. The two-factor estimate (9) is uniform and does not use that shortcut.

Combining (8) and (9), the total negative mass of `f_s''` is strictly less than

    41/25+1/100=33/20.

Discard the positive part in (6) and use `K_a<=1/4` to obtain

\[
D_s(a)>-\frac{33}{80}.
\tag{10}
\]

From (4), (5), and (10),

\[
F_{1+a}'''(s)>
\frac{46853}{108000}-\frac{33}{80}
=\frac{2303}{108000}
>\frac1{48}.
\tag{11}
\]

The final margin is exactly `53/108000`.

## 3. Every positive parameter

Differentiate the Hurwitz shift identity three times:

\[
F_{q+1}'''(s)=F_q'''(s)+q^{-s}(\log q)^3.
\tag{12}
\]

For `q>=1`, reduce by integer shifts to `r in [1,2)`. Every added term in (12) is nonnegative, so (11) applies. For `0<q<1`,

    F_q'''(s)=F_(q+1)'''(s)-q^(-s)(log q)^3
             > F_(q+1)'''(s)>1/48.

This proves (1). The curvature increment follows by integrating (1), and strict increase of `F_q''` gives the stated uniqueness and direction of any inflection point.

## Verification and limitations

`../sims/verify_uniform_third_derivative16.py` checks the exact polynomial identities, exponential-series rational comparisons, and final margins using Python integers and fractions only. These calculations are supporting arithmetic certificates. The analytic continuation, differentiation, integrability, interpolation, and global derivative-shape arguments are proved above and require independent mathematical review. No finite sampling, decimal optimization, or external numerical library is a premise.

The theorem supplies a uniform structural description of curvature and a nonoptimal explicit lower bound. The subsequent [complete curvature classification](curvature-classification-agent16.md) determines the two unique thresholds and all three parameter regimes. Both are companions to the same original conjecture and add no original-question count.

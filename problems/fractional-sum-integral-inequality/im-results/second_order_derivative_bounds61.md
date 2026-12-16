# Uniform coefficient derivative bounds for the second-order root expansion

**Author-level calculation within persistent Agent61, 14 December 2026.**
The coefficient definitions and their exact derivatives at the half exponent
are from Agent80's established asymptotic companion. This note supplies
explicit uniform derivative and Taylor remainder constants. It differentiates
the actual defining integrals, not an asymptotic remainder.

## Statements

Use the established coefficients

\[
\Delta(a)=\int_1^\infty D_a(x)\,dx,\quad
A(a)=a\Delta(a)-\frac{2a}{1-a^2},\quad
C(a)=\frac{2a-1}{a}B(1-a,1-a).
\]

For every `1/2 <= a <= 51/100`,

\[
\boxed{|A''(a)|<20.}
\tag{1}
\]

For every `0 <= delta <= 1/900`,

\[
\boxed{\left|C(1/2+\delta)-4\pi\delta
 -4\pi(4\log2-2)\delta^2\right|\le400\delta^3.}
\tag{2}
\]

The inequality in (2) is strict when `delta > 0`; at `delta = 0` both sides
vanish. In particular, with the established `A(1/2)=-K` and
`A_1=A'(1/2)`, Taylor's theorem gives

\[
|A(1/2+\delta)+K-A_1\delta|\le10\delta^2
\quad(0\le\delta\le1/900),
\tag{3}
\]

again strict for positive `delta`.

## 1. A direct derivative kernel for the cell deficit

On the cell `x=m+t`, where `m >= 1` is an integer and `0 <= t <= 1`, write
the two differences in the deficit numerator as integrals of the derivative
of a power. This gives the exact representation

\[
D_a(m+t)=a\int_0^t\int_t^1
\frac{1}{(m+s)(m+r)}
\left(\frac{(m+s)(m+r)}{m(m+1)(m+t)}\right)^a\,dr\,ds.
\tag{4}
\]

Set

\[
q=\frac{(m+s)(m+r)}{m(m+1)(m+t)},\qquad h=-\log q.
\]

Because `s <= t <= r`, the numerator is between `m(m+t)` and
`(m+t)(m+1)`. Consequently

\[
\frac1{m+1}\le q\le\frac1m,\qquad
\log m\le h\le\log(m+1),\qquad
\frac{q^a}{(m+s)(m+r)}\le m^{-a-2}.
\tag{5}
\]

Denote the last kernel by `K_a`. Differentiating the actual integrand in (4)
gives

\[
\partial_a(aK_a)=(1-ah)K_a,\qquad
\partial_a^2(aK_a)=(ah^2-2h)K_a.
\tag{6}
\]

On the full strip `1/2 <= a <= 51/100`, absolute values in (6) are bounded by

\[
\begin{aligned}
|\partial_a(aK_a)|
&\le\left(1+\frac{51}{100}\log(m+1)\right)m^{-5/2},\\
|\partial_a^2(aK_a)|
&\le\left(2\log(m+1)+\frac{51}{100}\log^2(m+1)\right)m^{-5/2}.
\end{aligned}
\tag{7}
\]

The integration rectangle has area `t(1-t)`, whose integral over `0 <= t <= 1`
is `1/6`. These majorants are summable over all cells. For example,
`log x <= sqrt(x)` for `x >= 1`, because the maximum of
`log(x)/sqrt(x)` is `2/e < 1`. Also `log 2 < 3/4`, by the strict trapezoidal
upper bound for the convex function `1/x` on `[1,2]`. Hence

\[
\begin{aligned}
\sum_{m\ge1}m^{-5/2}&<\frac53,\\
\sum_{m\ge1}m^{-5/2}\log m&<2,\\
\sum_{m\ge1}m^{-5/2}\log^2m&<3.
\end{aligned}
\tag{8}
\]

The final bounds follow from the decreasing integral tests for the powers
`5/2`, `2`, and `3/2`. The same type of domination holds on a slightly larger
compact subinterval of `(0,1)`. Thus differentiation under the integrals and
infinite cell sum is justified, including at the stated strip endpoints.

Since `log(m+1) < log m + 3/4`, equations (7)-(8) give the explicit bounds

\[
\begin{aligned}
|\Delta'(a)|
&<\frac16\left[\frac53+\frac{51}{100}
 \left(2+\frac34\frac53\right)\right]
 =\frac{3989}{7200},\\
|\Delta''(a)|
&<\frac16\left[2\left(2+\frac34\frac53\right)
 +\frac{51}{100}\left(3+\frac32\cdot2+\frac9{16}\frac53\right)\right]
 =\frac{16061}{9600}.
\end{aligned}
\tag{9}
\]

## 2. Bound the second derivative of A

The rational term can be written as

\[
\frac{2a}{1-a^2}=\frac1{1-a}-\frac1{1+a}.
\]

Its second derivative is positive and less than `2/(1-a)^3`. Therefore

\[
\begin{aligned}
|A''(a)|
&\le2|\Delta'(a)|+a|\Delta''(a)|
 +\frac2{(1-a)^3}\\
&<2\frac{3989}{7200}+\frac{51}{100}\frac{16061}{9600}
 +\frac{2000000}{117649}\\
&=\frac{6424544258917}{338829120000}<20.
\end{aligned}
\tag{10}
\]

All terms in (10) retain their original rational values. The margin below
20 is exactly `352038141083/338829120000`. Taylor's theorem with integral
remainder now proves (3).

## 3. Uniform beta derivatives from endpoint log moments

Write

\[
\mathcal B(a)=B(1-a,1-a)
=\int_0^1[x(1-x)]^{-a}\,dx,
\qquad b=1-a\ge49/100.
\]

For `j = 0,1,2`, differentiating the defining beta integral gives

\[
\mathcal B^{(j)}(a)=\int_0^1
[-\log(x(1-x))]^j[x(1-x)]^{-a}\,dx.
\tag{11}
\]

These are positive integrals. Symmetry reduces them to twice the half interval.
For `0 < x <= 1/2`,

\[
(1-x)^{-a}\le2^a<\frac32,\qquad
-\log(x(1-x))\le-\log x+\log2<-\log x+\frac34.
\]

For the first inequality, `a <= 51/100 < 4/7`, and
`2^(4/7) < 3/2` is the integer comparison `2048 < 2187`. Extending the
positive upper-bound integrals from `[0,1/2]` to `[0,1]`, and using
`integral_0^1 x^(b-1)(-log x)^j dx = j!/b^(j+1)`, gives

\[
\begin{aligned}
0<\mathcal B(a)&<\frac3b,\\
0<\mathcal B'(a)&<3\left(\frac1{b^2}+\frac3{4b}\right),\\
0<\mathcal B''(a)&<3\left(\frac2{b^3}+\frac3{2b^2}+\frac9{16b}\right).
\end{aligned}
\tag{12}
\]

The same endpoint log moments justify the differentiations in (11). The
moment formula follows by substituting `x=exp(-t)` and integrating by parts
zero, one, or two times; all boundary terms vanish.

## 4. The cubic remainder for C

For `a=1/2+delta`, define the nonsingular function

\[
g(\delta)=\frac{4\mathcal B(1/2+\delta)}{1+2\delta}.
\]

Then `C(1/2+delta)=delta*g(delta)`, including the zero endpoint. Differentiating
this exact quotient twice gives

\[
g''(\delta)=4\left[
\frac{\mathcal B''}{1+2\delta}
-\frac{4\mathcal B'}{(1+2\delta)^2}
+\frac{8\mathcal B}{(1+2\delta)^3}\right].
\]

For `delta >= 0`, (12) consequently implies

\[
\begin{aligned}
\frac{|g''(\delta)|}{2}
&\le2\bigl(\mathcal B''+4\mathcal B'+8\mathcal B\bigr)\\
&<6\left(\frac2{b^3}+\frac{11}{2b^2}+\frac{185}{16b}\right)\\
&\le\frac{89653875}{235298}<400.
\end{aligned}
\tag{13}
\]

The last comparison uses `b >= 49/100`. Its exact margin below 400 is
`4465325/235298`.

The half-exponent values are

\[
\mathcal B(1/2)=\pi,\qquad
\mathcal B'(1/2)=4\pi\log2.
\]

They follow from `x = sin^2(theta)` and
`integral_0^(pi/2) log(sin theta) dtheta = -(pi/2)log2`; the latter identity
follows by reflection and the double-angle formula, with the integrable
endpoint logarithms already controlled by (12). Thus

\[
g(0)=4\pi,\qquad g'(0)=4\pi(4\log2-2).
\]

Taylor's theorem and (13) give
`|g(delta)-g(0)-g'(0)delta| <= 400 delta^2`. Multiplication by `delta >= 0`
proves (2). The bound actually holds as far as `delta <= 1/100`; the smaller
interval `delta <= 1/900` is the root corridor required by the intended
effective second-order expansion.

## Scope

This note proves uniform derivative estimates for the actual analytic
coefficients. It supplies no derivative assertion about the remainder in
Agent41's asymptotic expansion. It uses no numerical quadrature or sampled
parameter values, and no new CI or remote mutation is involved. The explicit
root-expansion theorem combines these bounds with the separately proved
first-correction remainder and the established root corridor.

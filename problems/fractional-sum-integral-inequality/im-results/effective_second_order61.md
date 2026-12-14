# An effective second-order expansion for every critical exponent from n=10000

**Author-level companion, persistent Agent 61, 14 December 2026.** The coefficients and qualitative expansion below are due to Agent 80, frozen manuscript `ee52e6978488a63ec18b4f7e7a8826d753c6f33c`. This note supplies an explicit uniform remainder and the concrete cutoff n=10000. It uses Taylor bounds for the actual coefficient integrals and the exact root equation; no derivative of an asymptotic remainder is taken.

## Theorem

Let a_n be the unique critical exponent of the original fractional sum-integral problem. Retain the established definitions

\[
D_a(x)=\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a}
\quad(m\le x\le m+1),\qquad
\Delta(a)=\int_1^\infty D_a(x)\,dx,
\]

\[
A(a)=a\Delta(a)-\frac{2a}{1-a^2},\qquad
C(a)=\frac{2a-1}{a}\int_0^1[x(1-x)]^{-a}dx.
\]

Set

\[
K=\frac43-\frac12\Delta(1/2),\qquad d=\frac{K}{4\pi},
\]

\[
A_1=A'(1/2)=\Delta(1/2)+\frac12\Delta'(1/2)-\frac{40}{9},
\]

\[
\boxed{e=-(4\log2-2)d^2-\frac{d}{4\pi}A_1.}
\tag{1}
\]

The derivative in (1) is defined by a convergent differentiated cell integral, justified below. These are exactly Agent 80's two coefficients. For every integer n>=10000,

\[
\boxed{\displaystyle
\left|a_n-\frac12-\frac d{\sqrt n}
 -\frac{d^2\log n+e}{n}\right|
<\frac{(\log n)^2}{64n^{3/2}}.}
\tag{2}
\]

The constant, range, and all error inequalities are explicit. The coefficient e is not newly claimed, and this result adds no original-question count.

## 1. Established finite estimates used at the actual root

The [effective localization](effective_onset_window61.md) and [effective leading-error proof](effective_asymptotic61.md) establish, for n>=10000,

\[
0<\delta:=a_n-\frac12<\frac1{9\sqrt n}\le\frac1{900},
\qquad
\left|\delta\sqrt n-d\right|<\frac{\log n}{32\sqrt n}.
\tag{3}
\]

These are already proved finite bounds, rather than consequences inferred from a qualitative asymptotic formula. The same coefficient estimates give `|A'(a)|<7` on `[1/2,4/7]`. Also `0<K<4/3` and `pi>3`, so

\[
0<d<\frac19,\qquad
\left|\frac{A_1}{4\pi}\right|<\frac7{12}.
\tag{4}
\]

Put `ell=log n`. Then ell>8: the elementary bound `exp(1)<3` gives `exp(8)<3^8=6561<10000`.

The [explicit first-correction proof](effective_first_correction61.md), frozen blob `315576b932699ea9723f47e22a6184b49b5f0648`, supplies the exact expansion

\[
H_n(a):=n^{a+1}(L_n(a)-R_n(a))
=C(a)n^{1-a}+A(a)+\frac{B_2(a)}n+r_n(a),
\tag{5}
\]

with

\[
0<B_2(a)<\frac45,\qquad |r_n(a)|<12n^{-a-1}
\quad(n\ge20,\ 1/2\le a\le51/100).
\]

For the roots in (3), this gives the useful single bound

\[
\left|\frac{B_2(a_n)}n+r_n(a_n)\right|
<\frac1n\left(\frac45+\frac{12}{100}\right)
=\frac{23}{25n}<\frac1n.
\tag{6}
\]

No regularity of r_n is needed in this argument.

## 2. Direct uniform coefficient derivatives

We give the derivative argument explicitly. The more detailed calculation is also preserved in [second_order_derivative_bounds61.md](second_order_derivative_bounds61.md), blob `16b0fa540cf0badb7d4551d1fa217fbef41ca015`.

### The deficit coefficient

On a cell x=m+t, the exact integral representation is

\[
D_a(m+t)=a\int_0^t\int_t^1
\frac{q^a}{(m+s)(m+r)}\,dr\,ds,
\qquad
q=\frac{(m+s)(m+r)}{m(m+1)(m+t)}.
\tag{7}
\]

The inequalities s<=t<=r imply `1/(m+1)<=q<=1/m`. For h=-log q and the positive kernel `T_a=q^a/[(m+s)(m+r)]`,

\[
\log m\le h\le\log(m+1),\quad T_a\le m^{-a-2},
\]

\[
\partial_a(aT_a)=(1-ah)T_a,\qquad
\partial_a^2(aT_a)=(ah^2-2h)T_a.
\tag{8}
\]

The cell rectangle has area t(1-t), whose integral in t is 1/6. On `[1/2,51/100]`, use `log(m+1)<log m+3/4` together with

\[
\sum m^{-5/2}<\frac53,\quad
\sum m^{-5/2}\log m<2,\quad
\sum m^{-5/2}\log^2m<3.
\]

The latter two inequalities follow from `log m<=sqrt(m)` and the decreasing integral tests. They provide summable bounds for the differentiated integrands, justifying differentiation under both the cell integrals and their infinite sum. Direct integration of (8) then gives

\[
|\Delta'(a)|<\frac{3989}{7200},\qquad
|\Delta''(a)|<\frac{16061}{9600}.
\tag{9}
\]

Since `2a/(1-a^2)=1/(1-a)-1/(1+a)`, its second derivative is positive and less than `2/(1-a)^3`. Therefore

\[
|A''(a)|<
2\frac{3989}{7200}+\frac{51}{100}\frac{16061}{9600}
+\frac{2000000}{117649}
=\frac{6424544258917}{338829120000}<20.
\tag{10}
\]

In particular,

\[
|A(1/2+\delta)+K-A_1\delta|\le10\delta^2
\quad(0\le\delta\le1/900).
\tag{11}
\]

### The beta coefficient

Write `B(a)=integral_0^1[x(1-x)]^(-a)dx` and `b=1-a>=49/100`. The first two derivatives are obtained by inserting powers of `-log(x(1-x))` into that integral. Symmetry, `2^a<3/2`, and `log2<3/4`, followed by extension from the half interval to `[0,1]`, give

\[
B<\frac3b,\quad
B'<3\left(\frac1{b^2}+\frac3{4b}\right),\quad
B''<3\left(\frac2{b^3}+\frac3{2b^2}+\frac9{16b}\right).
\tag{12}
\]

These bounds follow from the exact logarithmic moments
`integral_0^1 x^(b-1)(-log x)^j dx=j!/b^(j+1)` for j=0,1,2. The same integrable majorants justify the derivative formulas.

Define the nonsingular function

\[
g(\delta)=\frac{4B(1/2+\delta)}{1+2\delta},
\qquad C(1/2+\delta)=\delta g(\delta).
\]

Its exact second derivative and (12) imply

\[
\frac{|g''(\delta)|}{2}
\le2(B''+4B'+8B)
<6\left(\frac2{b^3}+\frac{11}{2b^2}+\frac{185}{16b}\right)
\le\frac{89653875}{235298}<400.
\tag{13}
\]

The half-exponent values are `B(1/2)=pi` and `B'(1/2)=4pi log2`. The substitution `x=sin^2(theta)`, reflection, and the double-angle formula for the integrable logarithm of sine give these elementary identities. Consequently

\[
g(0)=4\pi,\qquad g'(0)=4\pi(4\log2-2).
\]

Taylor's theorem gives the explicit cubic error

\[
\left|C(1/2+\delta)-4\pi\delta-4\pi(4\log2-2)\delta^2\right|
\le400\delta^3
\quad(0\le\delta\le1/900).
\tag{14}
\]

At delta=0 both sides of (11) and (14) vanish. At every positive delta the bounds may be taken strict. All derivatives above belong to the exact coefficient integrals.

## 3. Expand the actual root equation

Fix n>=10000, and write

\[
z=\delta\sqrt n,\qquad \ell=\log n,\qquad
c=4\log2-2,\qquad k=\frac{A_1}{4\pi}.
\]

Then `0<z<1/9`, `0<d<1/9`, `|k|<7/12`, and `0<c<1`. For the last fact, integrating `1/x` on `[1,2]` gives `log2>1/2`; the convex trapezoidal bound gives `log2<3/4`.

For t>=0, the elementary exponential bounds are

\[
|e^{-t}-1|\le t,\qquad
|e^{-t}-1+t|\le\frac{t^2}{2},\qquad e^{-t}\le1.
\tag{15}
\]

Use t=delta*ell. Applying (14) to the main term in (5), and then (15), gives

\[
C(a_n)n^{1-a_n}
=4\pi z+4\pi z\delta(c-\ell)+E_C,
\]

\[
|E_C|\le z\delta^2
\left[\frac{4\pi}{2}\ell^2+4\pi c\ell+400\right].
\tag{16}
\]

One way to verify every term is to separate the three errors:
`4pi z(e^(-t)-1+t)`, `4pi c z delta(e^(-t)-1)`, and the cubic C remainder multiplied by `sqrt(n)e^(-t)`. Their respective bounds are precisely the three summands in (16). No smallness assumption on t is needed.

Because H_n(a_n)=0, equations (6), (11), and (16) now give

\[
0=4\pi(z-d)+\delta[4\pi z(c-\ell)+A_1]+E,
\]

\[
|E|<z\delta^2
\left[\frac{4\pi}{2}\ell^2+4\pi c\ell+400\right]
+10\delta^2+\frac1n.
\tag{17}
\]

Define the explicit quadratic

\[
Q(x)=(\ell-c)x^2-kx.
\]

Since delta=z/sqrt(n), the exact relation becomes

\[
z-d=\frac{Q(z)}{\sqrt n}-\frac{E}{4\pi}.
\tag{18}
\]

By (1), `Q(d)=d^2 ell+e`. Thus subtracting the desired quadratic correction and dividing by sqrt(n) gives

\[
\delta-\frac d{\sqrt n}-\frac{d^2\ell+e}{n}
=\frac{Q(z)-Q(d)}n-\frac{E}{4\pi\sqrt n}.
\tag{19}
\]

## 4. Bound the replacement and all residual terms

The replacement of z by d is controlled by the established leading error in (3), rather than by a new asymptotic approximation. Since ell>8>c,

\[
|Q(z)-Q(d)|
\le|z-d|[\ell(z+d)+|k|]
<\frac{\ell}{32\sqrt n}\left(\frac{2\ell}{9}+\frac7{12}\right).
\]

Consequently

\[
\frac{|Q(z)-Q(d)|}{n}
<\frac{85}{9216}\frac{\ell^2}{n^{3/2}}.
\tag{20}
\]

For the main-product error in (17), use `z delta^2/sqrt(n)=delta^3`, `delta<1/(9sqrt(n))`, `c<1`, `4pi>12`, and ell>8. It contributes at most

\[
\frac1{729n^{3/2}}\left(\frac{\ell^2}{2}+\ell+\frac{100}{3}\right)
<\frac{55}{34992}\frac{\ell^2}{n^{3/2}}.
\tag{21}
\]

The A Taylor error contributes at most

\[
\frac{10\delta^2}{4\pi\sqrt n}
<\frac5{31104}\frac{\ell^2}{n^{3/2}}.
\tag{22}
\]

Finally, the finite first-correction remainder contributes less than

\[
\frac1{4\pi n^{3/2}}
<\frac1{768}\frac{\ell^2}{n^{3/2}}.
\tag{23}
\]

The exact sum of the four coefficients is

\[
\frac{85}{9216}+\frac{55}{34992}+\frac5{31104}+\frac1{768}
=\frac{27451}{2239488}
<\frac1{64}.
\tag{24}
\]

The final margin is `7541/2239488`. Equations (19)--(24) prove the theorem.

## Scope and consequence

This gives a rigorous numerical error bound around Agent 80's exact second-order expression on the entire established range n>=10000. Its error has the known order `(log n)^2/n^(3/2)`, with the explicit constant 1/64. It improves the earlier effective first-order estimate without sampling roots or adding another finite interval certificate.

The calculation neither differentiates r_n nor assumes it is smooth. The only differentiations are of the explicit coefficient integrals, under summable or integrable majorants, and of elementary finite functions. All root comparisons use the existing exact root equation and the already established corridor. The proof is a new author-level effective companion requiring separate persistent nonauthor reviews; it is not an end-to-end Lean formalization.

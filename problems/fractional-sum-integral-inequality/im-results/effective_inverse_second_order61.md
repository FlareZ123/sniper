# An effective inverse onset estimate using only the two fixed root coefficients

**Author-level corollary, persistent Agent 61, 14 December 2026.** The constants d and e are Agent 80's established coefficients. This note inverts the new explicit second-order root estimate, retaining the strict first-failure convention and its integer endpoint correction.

## Theorem

Let

\[
d=\frac{K}{4\pi},\qquad
e=-(4\log2-2)d^2-\frac{d}{4\pi}A'(1/2),
\]

with the exact convergent-integral definitions in [effective_second_order61.md](effective_second_order61.md), frozen blob `0774b16ed5fe246974274c4cde076a1848551f35`. For `0<delta<=1/1000`, define the explicit center

\[
\boxed{\displaystyle
M(\delta)=\frac{d^2}{\delta^2}
+\frac{4d^2\log(d/\delta)+2e}{\delta}.}
\tag{1}
\]

Then the first strict failure N=N_first(1/2+delta) satisfies, with L=log(1/delta),

\[
\boxed{-2L^2<N-M(\delta)<1+2L^2.}
\tag{2}
\]

In particular,

\[
\boxed{\displaystyle
|N_{\rm first}(1/2+\delta)-M(\delta)|
<1+2\log^2(1/\delta)
<3\log^2(1/\delta).}
\tag{3}
\]

The additive 1 in (2)--(3) explicitly accounts for passing from a critical index to the next first **strict** failure. The statement remains valid when the input exponent is exactly one of the critical exponents.

This estimate uses only the fixed coefficients d and e. In particular, its center requires no evaluation of coefficient functions at the input exponent. The known qualitative coefficients retain their original attribution; the new assertion is the explicit finite error and parameter range.

## 1. Uniform constant bounds

The established inequalities `K>=91/72`, `K<4/3`, and `3<pi<63/20` give

\[
\frac1{10}<\frac{455}{4536}<d<\frac19.
\tag{4}
\]

Also `0<4log2-2<1` and `|A'(1/2)/(4pi)|<7/12`. Consequently

\[
|e|<\frac1{81}+\frac7{108}=\frac{25}{324}<\frac2{25}.
\tag{5}
\]

For `0<delta<=1/900`, (4) gives `d/delta>90`. The elementary inequality `exp(1)<3` implies `exp(4)<81<90`, hence `log(d/delta)>4`. Differentiating the explicit function (1) gives

\[
M'(\delta)=-\frac{2d^2}{\delta^3}
-\frac{4d^2(\log(d/\delta)+1)+2e}{\delta^2}.
\]

The second numerator is strictly greater than

\[
4\left(\frac1{10}\right)^2(4+1)-\frac4{25}
=\frac1{25}>0.
\]

Thus M is strictly decreasing throughout `(0,1/900]`. This is a derivative of the elementary proposed center, not of any asymptotic remainder.

## 2. Invert the expansion at an exact critical exponent

Fix an integer j>=10000 and write

\[
\delta_j=a_j-\frac12,\quad u=\sqrt j,\quad
w=\delta_j u,\quad h=w-d,\quad \ell=\log j.
\]

The explicit corridor and leading estimate give

\[
\frac1{10}<w<\frac19,\qquad
|h|<\frac{\ell}{32u},\qquad \ell>8.
\tag{6}
\]

Set

\[
s=d^2\ell+e,\qquad
R=u^3\left(\delta_j-\frac d{u}-\frac{s}{u^2}\right).
\]

The explicit second-order theorem is exactly

\[
|R|<\frac{\ell^2}{64},\qquad
h=\frac{s}{u}+\frac{R}{u^2}.
\tag{7}
\]

Using `delta_j=w/u` and
`log(d/delta_j)=log u-log(w/d)` in (1) gives the exact algebraic identity

\[
\boxed{\displaystyle
j-M(\delta_j)
=-\frac{u^2h^2}{w^2}+\frac{2R}{w}
+\frac{4d^2u}{w}\log\left(\frac wd\right).}
\tag{8}
\]

For clarity, the first two cancellations can be checked before estimating: `j-d^2/delta_j^2=u^2h(w+d)/w^2`, and `s=uh-R/u`. Subtracting `2s/delta_j=2us/w` then leaves `-u^2h^2/w^2+2R/w`. The remaining logarithmic term is precisely the last term of (8).

Both w and d are greater than 1/10. The mean value theorem for log therefore gives

\[
|\log(w/d)|\le10|w-d|=10|h|.
\]

Equations (4), (6), and (7) bound the three terms of (8), respectively, by

\[
\frac{25}{256}\ell^2,\qquad
\frac5{16}\ell^2,\qquad
\frac{25}{162}\ell.
\]

Since ell>8,

\[
\frac{25}{256}+\frac5{16}+\frac{25}{1296}<\frac12.
\]

We have thus proved the uniform inverse estimate at every exact critical parameter:

\[
\boxed{|j-M(\delta_j)|<\frac12\log^2j
\qquad(j\ge10000).}
\tag{9}
\]

The proof of (9) is a direct identity and finite error calculation. It does not differentiate the root-expansion error or assume it has any regularity.

## 3. Transfer to every input exponent, including equality cases

Fix `0<delta<=1/1000` and let N be its first strict failure. The established effective onset bounds give

\[
\left\lfloor\frac1{100\delta^2}\right\rfloor+1
\le N\le\left\lceil\frac1{81\delta^2}\right\rceil.
\tag{10}
\]

In particular `N>=10001`, so both N and N-1 lie in the range of (9). Also

\[
N\le\frac1{81\delta^2}+1<\frac1{\delta^2},
\qquad \log N<2\log(1/\delta)=2L.
\tag{11}
\]

The all-index classification, with strict failure defined by `L_n>R_n`, says exactly

\[
\delta_N<\delta\le\delta_{N-1}.
\tag{12}
\]

Both neighboring critical parameters are less than 1/900 by their root corridor. The strict decrease of M proved in Section 1 therefore gives

\[
M(\delta_{N-1})\le M(\delta)<M(\delta_N).
\tag{13}
\]

Apply (9) at N-1 and N. The lower side of (13) gives

\[
N-M(\delta)
\le N-M(\delta_{N-1})
<1+\frac12\log^2(N-1),
\]

while its upper side gives

\[
M(\delta)-N<\frac12\log^2N.
\]

Substitution of (11) proves the asymmetric bound (2). Notice that the input equality `delta=delta_(N-1)` is allowed in (12)--(13). The critical-root error (9) remains strict, so the upper estimate still contains the correct additive 1; an equality index is never counted as a strict counterexample.

Finally, `delta<=1/1000` implies `L>=log1000>6`, since `exp(6)<3^6=729<1000`. Therefore

\[
1+2L^2<\frac{73}{36}L^2<3L^2,
\]

which proves (3).

## Verification scope

The fixed coefficients and qualitative second-order expansion are from Agent 80's manuscript `ee52e6978488a63ec18b4f7e7a8826d753c6f33c`. This proof uses Agent 61's explicit second-order error, the earlier effective root corridor and onset bracket, and the internally verified all-index strict-threshold classification. It introduces no finite certificate, root sampling, or new CI requirement. All additional constants are rational or integer comparisons recorded in `inverse_second_order_constants61.py`.

The result improves the earlier effective error of order `log(1/delta)/delta` around the leading quadratic center to an explicit error of order `log^2(1/delta)` around (1). The proof remains an author-level analytic corollary awaiting separate persistent nonauthor reviews; it does not add another original question or assert an end-to-end Lean formalization.

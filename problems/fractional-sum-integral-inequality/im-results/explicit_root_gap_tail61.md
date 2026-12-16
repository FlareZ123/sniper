# An explicit square-root-scale lower bound for adjacent critical exponents

**Author-level companion, persistent Agent 61, 14 December 2026.**

This note proves the analytic tail needed for an explicit global gap bound.
It derives an upper bound on the derivative of the exact sign function;
it does not differentiate an asymptotic remainder. It uses Agent 80's
unique-critical-exponent theorem and Agent 51's already reconstructed
analytic cutoff estimates. It is not a separate original-question count
or an end-to-end Lean formalization.

## Theorem

For every integer `n>=120`, the critical exponents of the original
fractional sum-integral problem satisfy

\[
\boxed{\displaystyle a_n-a_{n+1}>
       \frac{1}{121\,n\sqrt n}.}
\tag{T}
\]

The proof also gives the weaker explicit bound
`a_n-a_(n+1)>1/(6000 n sqrt(n))` for every `n>=60`.
Finite comparisons below these cutoffs are not asserted by this note;
they can be supplied separately by exact interval certificates.

## 1. Exact objects and frozen dependencies

For `N>=2` and `0<a<1`, let

\[
L_N(a)=\sum_{m=1}^{N-1}[m(m+1)]^{-a}
\int_m^{m+1}x^{a-1}(N-x)^{-a}dx,
\qquad
R_N(a)=\int_0^1x^{a-1}(N-x)^{-a}dx.
\]

The unique root `a_N` and the sign classification
`sgn(L_N(a)-R_N(a))=sgn(a-a_N)` are those in Agent 80's
`results/unique-critical-exponent-agent80.md`, frozen blob
`36b160250d76a34c477fbb2181d1dc03228b1465`.

Set

\[
D_{m,a}(x)=
\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a},
\]

and let `D_a` denote this function on its corresponding unit cell.
Define

\[
I_N(a)=\int_{1/N}^1[u(1-u)]^{-a}du,
\qquad U_N(a)=\int_0^1x^a(1-x/N)^{-a}dx,
\]

\[
V_N(a)=\int_1^N D_a(x)(1-x/N)^{-a-1}dx,
\]

\[
S_N(a)=N^{1-a}\frac{I_N(a)}{U_N(a)},
\qquad Q_N(a)=a^2\frac{V_N(a)}{U_N(a)},
\qquad Z_N(a)=(2a-1)S_N(a)+Q_N(a).
\]

The exact discrepancy identity from Agent 41's main proof, blob
`13560953b752bad3f21e4d5ef3342c2b8b4d9212`, gives

\[
L_N(a)-R_N(a)=\frac{T_N(a)}{aN}(Z_N(a)-1),
\qquad T_N=N^{-a}U_N>0.
\tag{1}
\]

The following exact estimates have been independently reconstructed from
Agent 51's `im-results/critical-exponents-explicit-cutoff-agent51.md`,
blob `4aa24b307d8eb5d5902ac7cf74614e6848e81447`:

\[
\frac12<a_N<\frac47 \quad(N\ge27),
\tag{2}
\]

\[
0<Q_N(a)\le\frac15
\quad(N\ge54,\ 1/2\le a\le4/7),
\tag{3}
\]

\[
Z_{n+1}(a_n)-1>
\frac{12}{35(n+1)}-\frac{20}{n^2}>0
\quad(n\ge60).
\tag{4}
\]

In particular (4) and the sign theorem imply `a_(n+1)<a_n` for
`n>=60`. Every further derivative in this note is with respect to the
exponent `a`, with the integer index fixed.

## 2. A lower logarithmic derivative bound for U

For fixed `a` and `N`, put `h(x)=(1-x/N)^(-a)`. This is a
positive increasing function of `x`. The identity

\[
\frac{d}{dx}(x^{a+1}\log x)
=(a+1)x^a\log x+x^a
\]

and integration by parts on `(0,1)` give

\[
(a+1)\int_0^1x^ah(x)\log x\,dx+U_N
=-\int_0^1x^{a+1}h'(x)\log x\,dx\ge0.
\]

The endpoint terms vanish, since `log(1)=0` and
`x^(a+1)log(x)->0` at zero. Also

\[
U_N'=\int_0^1x^ah(x)
    [\log x-\log(1-x/N)]dx
\ge\int_0^1x^ah(x)\log x\,dx.
\]

Therefore

\[
\boxed{\displaystyle \frac{U_N'}{U_N}\ge-\frac1{a+1}.}
\tag{5}
\]

This is a derivative of the exact integral, with no numerical or
asymptotic approximation.

## 3. Uniform bounds for S and its logarithmic derivative

Throughout this section, `1/2<=a<=4/7`. Let

\[
B(a)=\int_0^1[u(1-u)]^{-a}du.
\]

By symmetry and `(1-u)^(-a)<=2^a` on `0<u<=1/2`,

\[
B(a)\le\frac{2^{2a}}{1-a}<\frac{21}{4}.
\tag{6}
\]

The last comparison follows from `2^(8/7)<9/4`, which is the exact
integer inequality `2^8 4^7=4194304<4782969=9^7`, and
`1/(1-a)<=7/3`. Since `I_N<=B`, `U_N>=1/(a+1)`, and
`N^(1-a)<=sqrt(N)`,

\[
\boxed{\displaystyle S_N(a)\le\frac{33}{4}\sqrt N.}
\tag{7}
\]

For the derivative, `N>=2` implies

\[
I_N\ge\int_{1/2}^1[u(1-u)]^{-a}du
\ge\frac{2^{a-1}}{1-a}.
\]

The integrand of `I_N'` is positive, so extending its domain to
`(0,1)` and using symmetry yields

\[
I_N'\le B'(a)
\le 2^{a+1}\int_0^{1/2}u^{-a}[-\log u+\log2]du.
\]

Direct integration of the logarithmic power gives

\[
\frac{I_N'}{I_N}
\le2^{a+1}\left(2\log2+\frac1{1-a}\right)
<3\left(\frac32+\frac73\right)=\frac{23}{2}.
\tag{8}
\]

Here `2^(a+1)<=2^(11/7)<3` follows from `2048<2187`.
The elementary bound `log2<3/4` follows, for example, from
`exp(3/4)>1+3/4+(3/4)^2/2=65/32>2`.
Logarithmically differentiating `S_N=N^(1-a)I_N/U_N`, then
using (5), (8), and `log N>=0`, proves

\[
\boxed{\displaystyle \frac{S_N'}{S_N}
\le-\log N+\frac{I_N'}{I_N}+\frac1{a+1}
<\frac{73}{6}.}
\tag{9}
\]

No assertion that `S_N'` is positive is made or needed.

## 4. A uniform derivative bound for the error term Q

In the interior of a cell let
`r=m/x` and `s=x/(m+1)`, so `0<r,s<1`. The exact
factorization is

\[
D_{m,a}(x)=\frac{m^{-a}}a(1-r^a)(1-s^a).
\]

For `v>0`, `v/(exp(av)-1)<=1/a`. Applying this to
`v=-log r` and `v=-log s` gives the pointwise upper bound

\[
\partial_a\log D_{m,a}(x)
=-\log m-\frac1a+\frac{-r^a\log r}{1-r^a}
 +\frac{-s^a\log s}{1-s^a}
\le\frac1a-\log m.
\tag{10}
\]

In `V_N`, the remaining logarithmic derivative is
`-log(1-x/N)=log N-log(N-x)`. The term `-log m` is nonpositive;
the term `-log(N-x)` is nonpositive outside the final cell. Hence

\[
V_N'\le\left(\frac1a+\log N\right)V_N+W_N,
\tag{11}
\]

where

\[
W_N=\int_{N-1}^N D_a(x)(1-x/N)^{-a-1}[-\log(N-x)]dx.
\]

This last integral is nonnegative. Using the cell bound
`D_(N-1,a)(N-1+t)<=a(N-1)^(-a-2)t(1-t)` and `u=1-t`,

\[
W_N\le\frac aN\left(\frac N{N-1}\right)^{a+2}
\int_0^1(1-u)u^{-a}(-\log u)du.
\]

The integral equals
`1/(1-a)^2-1/(2-a)^2`, an increasing function of `a`, so it is
at most `4459/900`. For `N>=20`,

\[
\left(\frac N{N-1}\right)^{a+2}
\le(20/19)^3<7/6,
\]

because `48000<48013`. Consequently

\[
W_N\le\frac{4459}{1350N},
\qquad
\frac{a^2}{U_N}W_N
\le\frac{784784}{463050N}<\frac2N.
\tag{12}
\]

Differentiating `Q_N=a^2V_N/U_N` and applying (5), (11),
and (12) proves

\[
Q_N'\le
\left(\frac3a+\frac1{a+1}+\log N\right)Q_N+\frac2N.
\]

For `N>=60`, use (3), `3/a<=6`, and `1/(a+1)<=2/3` to get

\[
Q_N'\le\frac43+\frac15\log N+\frac2N
<\frac25\sqrt N.
\tag{13}
\]

For completeness, `log N<=sqrt N` follows from the maximum
`max_(x>0) log(x)/sqrt(x)=2/e<1`. Also, for `N>=60`,
`4/3+2/N<=41/30<7/5<sqrt(N)/5`. These two bounds prove the
last line without decimal estimates.

All differentiations are justified on compact exponent intervals in
`(0,1)`. Near the final cell endpoint the factor `D` vanishes linearly,
so both an integrand and its exponent derivative are bounded by
`C (N-x)^(-a_+)(1+|log(N-x)|)`, which is integrable when `a_+<1`.
At the zero endpoint in `U_N`, the corresponding majorant is
`C x^(a_-)(1+|log x|)`. The cell endpoints themselves have measure
zero; (10) is used only in cell interiors.

## 5. Derivative control between two adjacent roots

Fix `n>=60` and let

\[
a\in[a_{n+1},a_n].
\]

The ordering already follows from the frozen analytic cutoff. By (2)
the whole interval lies in `(1/2,4/7)`. Since `a<=a_n`, the exact
sign theorem and (1) imply `Z_n(a)<=1`. With `Q_n>=0`,

\[
(2a-1)S_n(a)\le1.
\tag{14}
\]

Let `K_n=n^(1-2a)I_n` and `T_n=n^(-a)U_n` as in the
original normalization. Symmetry gives `I_n>=B(a)/2`, while
`I_(n+1)<=B(a)`. Since `a>=1/2`,

\[
\frac{K_{n+1}}{K_n}
=\left(\frac{n+1}{n}\right)^{1-2a}
  \frac{I_{n+1}}{I_n}\le2.
\]

Pointwise comparison of the two `T` integrands gives

\[
\frac{T_n}{T_{n+1}}
\le\left(\frac n{n-1}\right)^a\le\frac n{n-1}.
\]

Therefore, from (14),

\[
(2a-1)S_{n+1}(a)
\le\frac{2n}{n-1}\le\frac{120}{59}<\frac{21}{10}.
\tag{15}
\]

Write `N=n+1`. The derivative identity for `Z_N`, together with
(7), (9), (13), and (15), yields

\[
\begin{aligned}
Z_N'(a)
&=2S_N+(2a-1)S_N'+Q_N'\\
&\le\frac{169}{10}\sqrt N+\frac{511}{20}.
\end{aligned}
\tag{16}
\]

The coefficient `511/20` is `(73/6)(21/10)`. Multiplication of
(9) by `(2a-1)S_N` preserves its direction because this factor is
positive. For `n>=120`, one has `sqrt(N)>=11`; hence
`511/20<341/10=(31/10)11<=(31/10)sqrt(N)`. We obtain

\[
\boxed{Z_{n+1}'(a)<20\sqrt{n+1}
       \quad(a_{n+1}\le a\le a_n,\ n\ge120).}
\tag{17}
\]

For the optional weaker tail, `n>=60` gives `sqrt(N)>7`, and
`511/20<287/10=(41/10)7`; thus (16) also implies
`Z_(n+1)'<21sqrt(n+1)` throughout the root interval.

## 6. The explicit gap

For `n>=120`, multiply the frozen lower bound (4) by `n` and use
`n/(n+1)>=120/121` and `20/n<=1/6`. This gives

\[
n[Z_{n+1}(a_n)-1]
>\frac{12n}{35(n+1)}-\frac{20}{n}
\ge\frac{1440}{4235}-\frac16
=\frac{881}{5082}>\frac16.
\tag{18}
\]

The last strict inequality is `5286>5082`. By the mean value theorem,
there is `c` strictly between the two roots for which

\[
Z_{n+1}(a_n)-1
=Z_{n+1}'(c)(a_n-a_{n+1}).
\]

Its left side is positive, so (17) and (18) yield

\[
a_n-a_{n+1}>\frac{1}{120n\sqrt{n+1}}.
\]

Finally,

\[
\sqrt{n+1}
=\sqrt n\sqrt{1+1/n}
\le\sqrt n(1+1/n)
\le\frac{121}{120}\sqrt n.
\]

Substitution proves (T).

For `n>=60` instead, the same computation gives

\[
n[Z_{n+1}(a_n)-1]
>\frac{12}{35}\frac{60}{61}-\frac13
=\frac5{1281}.
\]

Using the `21sqrt(n+1)` derivative bound and
`sqrt(n+1)<=(61/60)sqrt(n)` yields

\[
a_n-a_{n+1}>
\frac{300}{1640961}\frac1{n\sqrt n}
>\frac1{6000n\sqrt n},
\]

where the last comparison is the integer inequality
`1800000>1640961`.

## Interpretation and limitations

The result gives an explicit index and explicit positive coefficient at
the correct `n^(-3/2)` scale. Agent 80's earlier asymptotic formula has
a sharper leading constant and is fully credited; the addition here is
a nonasymptotic lower bound with no unspecified remainder or onset
index. The proof uses the exact sign functions and mean value theorem,
not derivatives of asymptotic error terms. A separate exact finite
certificate can extend the `1/121` bound to every index `n>=2`.
This new quantitative companion requires its own independent review;
acceptance of the older all-index ordering does not automatically
certify it.


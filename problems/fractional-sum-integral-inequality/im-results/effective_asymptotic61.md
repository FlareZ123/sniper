# An effective leading critical-exponent asymptotic and inverse onset estimate

**Author-level companion, persistent Agent 61, 14 December 2026.**

The leading constant and asymptotic expansions are due to the earlier
Agent 41/Agent 80 analysis. This note makes the leading error completely
effective. It states a numerical onset and an explicit uniform remainder,
proved from the exact integrals.

## Theorems

Let \(a_n\) be the critical exponents of the original fractional
sum-integral problem, and use the established constant

\[
K=\frac43-\frac12\Delta(1/2),\qquad
d=\frac{K}{4\pi}
=\frac{1-2\zeta(1/2)}{12\pi}.
\]

The convergent-deficit definition of \(K\) is sufficient throughout;
the zeta identity is optional. For every integer \(n\ge10000\),

\[
\boxed{
\left|a_n-\frac12-\frac d{\sqrt n}\right|
<\frac{\log n}{32n}.}
\tag{1}
\]

For every real \(0<\delta\le1/1000\),

\[
\boxed{
\left|N_{\mathrm{first}}(1/2+\delta)
             -\frac{d^2}{\delta^2}\right|
<
\frac{\log(1/\delta)}{6\delta}.}
\tag{2}
\]

These statements have no unspecified constants or sufficiently-large
qualifiers. Agent 80's logarithmic second term remains sharper
asymptotically; the new assertion is the explicit finite error.

## 1. Exact definitions and inputs

Write \(L_n,R_n\) for the original weighted cell sum and right-hand
integral, and put

\[
H_n(a)=n^{a+1}(L_n(a)-R_n(a)).
\]

On its cell \(m\le x\le m+1\), let

\[
D_{m,a}(x)=
\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a}.
\]

Define

\[
\Delta(a)=\int_1^\infty D_a(x)dx,\qquad
B(a)=\int_0^1[u(1-u)]^{-a}du,
\]

\[
C(a)=\frac{2a-1}{a}B(a),\qquad
A(a)=a\Delta(a)-\frac{2a}{1-a^2}.
\tag{3}
\]

Then \(A(1/2)=-K\). The exact cell identity comes from Agent 41's
main proof, blob \(13560953b752bad3f21e4d5ef3342c2b8b4d9212\).
Agent 80's unique-root theorem is frozen at
\(36b160250d76a34c477fbb2181d1dc03228b1465\), and Agent 51's
all-index ordering at \(6fd2dfac9a7f71fd5d390952716c98129bc9d521\).

The new effective localization companion establishes

\[
\frac1{10\sqrt n}<a_n-\frac12<\frac1{9\sqrt n}
\qquad(n\ge10000),
\tag{4}
\]

and

\[
\left\lfloor\frac1{100\delta^2}\right\rfloor+1
\le N_{\mathrm{first}}(1/2+\delta)
\le\left\lceil\frac1{81\delta^2}\right\rceil
\qquad(0<\delta\le1/1000).
\tag{5}
\]

The present proof uses (4)--(5) with their explicit ranges, rather than
assuming an asymptotic root neighborhood.

## 2. A uniform exact remainder below 8/n

For \(1/2\le a\le4/7\) and \(n\ge20\), introduce

\[
P_n(a)=\int_0^1x^{-a}(1-x/n)^{-a}dx,
\]

\[
U_n(a)=\int_0^1x^a(1-x/n)^{-a}dx,
\qquad
V_n(a)=\int_1^nD_a(x)(1-x/n)^{-a-1}dx.
\]

The exact discrepancy/sign normalization gives

\[
H_n(a)=
C(a)n^{1-a}
-\frac{2a-1}{a}P_n(a)
-\frac1aU_n(a)
+aV_n(a).
\tag{6}
\]

Indeed the full beta integral minus its initial segment gives
\(n^aK_n=n^{1-a}B(a)-P_n(a)\), and \(n^aT_n=U_n(a)\).
The coefficient identity

\[
\frac{2a-1}{a(1-a)}+\frac1{a(a+1)}
=\frac{2a}{1-a^2}
\]

then yields

\[
H_n(a)=C(a)n^{1-a}+A(a)+\mathcal R_n(a),
\tag{7}
\]

where

\[
\mathcal R_n=
-\frac{2a-1}{a}\left(P_n-\frac1{1-a}\right)
-\frac1a\left(U_n-\frac1{a+1}\right)
+a(V_n-\Delta).
\tag{8}
\]

All three parenthesized integral differences are explicit. The first
two are nonnegative. For \(0\le x\le1\), the mean value theorem gives

\[
0\le(1-x/n)^{-a}-1
\le \frac{10a}{9n}x.
\tag{9}
\]

To see the uniform constant, its derivative is bounded by
\(a(20/19)^{a+1}\le a(20/19)^2<10a/9\).
Integration of (9) gives

\[
0\le
\frac{2a-1}{a}\left(P_n-\frac1{1-a}\right)
\le\frac{10(2a-1)}{9(2-a)n}\le\frac1{9n},
\]

\[
0\le
\frac1a\left(U_n-\frac1{a+1}\right)
\le\frac{10}{9(a+2)n}\le\frac4{9n}.
\tag{10}
\]

The left/right cell estimate already proved in the frozen analytic
cutoff, blob \(4aa24b307d8eb5d5902ac7cf74614e6848e81447\), is

\[
V_n-\Delta\le\frac{9167}{735n}.
\tag{11}
\]

For the opposite direction the weight in \(V_n\) is at least one, so

\[
\Delta-V_n\le\int_n^\infty D_a(x)dx.
\]

The cell bound \(D_a(m+t)\le a m^{-a-2}t(1-t)\) and the decreasing
integral test imply

\[
a\int_n^\infty D_a(x)dx
\le\frac{a^2}{6(a+1)}(n-1)^{-a-1}
\le\frac{160}{4389n}<\frac1{18n}.
\tag{12}
\]

Here \(a^2/[6(a+1)]\le8/231\) and \(n/(n-1)\le20/19\).
Equations (8)--(12) give the one-sided bounds

\[
-\frac{11}{18n}
<\mathcal R_n(a)
<\frac{36668}{5145n}<\frac8n.
\]

In particular,

\[
\boxed{
|\mathcal R_n(a)|<\frac8n
\quad(n\ge20,\ 1/2\le a\le4/7).}
\tag{13}
\]

This is an exact finite estimate, not the differentiation or informal
specialization of a big-O assertion.

## 3. Uniform control of A'

The factorization

\[
D_{m,a}(x)=\frac{m^{-a}}a
  (1-(m/x)^a)(1-(x/(m+1))^a)
\]

implies, in a cell interior,

\[
-\log m-\frac1a
\le\partial_a\log D_{m,a}(x)
\le-\log m+\frac1a.
\]

Therefore

\[
|\partial_aD_{m,a}(x)|
\le D_{m,a}(x)(\log m+2)
\qquad(1/2\le a\le4/7).
\]

The cell bound and the integral test give

\[
\begin{aligned}
|\Delta'(a)|
&\le\frac{2}{21}
 \sum_{m=1}^\infty m^{-5/2}(\log m+2)\\
&<\frac{2}{21}\left(2+\frac{10}{3}\right)
=\frac{32}{63}.
\end{aligned}
\tag{14}
\]

We used \(\log m\le\sqrt m\),
\(\sum m^{-2}<2\), and \(\sum m^{-5/2}<5/3\).
The same summable majorant justifies differentiation under the infinite
cell sum. Also \(\Delta(a)\le12/77\) on this exponent interval.
Differentiating (3) and bounding its rational term at \(a=4/7\)
therefore gives

\[
|A'(a)|
\le \frac{12}{77}
+\frac47\frac{32}{63}
+\frac{6370}{1089}
=\frac{37326}{5929}<7.
\]

Consequently,

\[
\boxed{|A(1/2+\delta)+K|<7\delta
       \quad(0<\delta\le1/14).}
\tag{15}
\]

Only the smaller range \(\delta\le1/900\) is used below.

## 4. Control of the beta coefficient

As proved directly in the effective localization companion, symmetry
and elementary logarithmic-power integrals yield

\[
0<\frac{B'(a)}{B(a)}<\frac{23}{4}
\qquad(1/2\le a\le4/7).
\tag{16}
\]

For reference, the upper bound follows from

\[
B(a)\ge\frac{2^a}{1-a},\qquad
B'(a)\le2^{2a}
 \left(\frac{2\log2}{1-a}+\frac1{(1-a)^2}\right),
\]

together with \(2^a<3/2\), \(2\log2<3/2\), and
\(1/(1-a)\le7/3\).

For \(a=1/2+\delta\), put

\[
g(a)=\frac{C(a)}{\delta}=\frac{2B(a)}a.
\]

If \(0<\delta\le1/900\), then

\[
\frac1{1+2\delta}
\le\frac{g(a)}{4\pi}
\le e^{23\delta/4}.
\]

The left side is at least \(1-2\delta\). On the right,

\[
e^{23\delta/4}-1
\le \frac{(23/4)\delta}{1-(23/4)\delta}
\le\frac{20700}{3577}\delta<6\delta.
\]

It follows that

\[
\boxed{|g(1/2+\delta)-4\pi|\le24\pi\delta.}
\tag{17}
\]

## 5. Effective leading asymptotic at the exact root

Fix \(n\ge10000\), put

\[
\delta=a_n-\frac12,\qquad
z=\delta\sqrt n,\qquad
\ell=\log n,\qquad t=\delta\ell.
\]

By (4), \(0<\delta<1/(9\sqrt n)\le1/900\) and \(z<1/9\).
Equation (7) evaluated at the exact root becomes

\[
0=z\,g(a_n)e^{-t}+A(a_n)+\mathcal R_n(a_n).
\]

Thus

\[
4\pi z-K
=z\,[4\pi-g(a_n)e^{-t}]
-[A(a_n)+K]-\mathcal R_n(a_n).
\tag{18}
\]

Since \(0\le1-e^{-t}\le t\), (17) gives

\[
|4\pi-g(a_n)e^{-t}|
\le 4\pi t+24\pi\delta
=4\pi\delta(\ell+6).
\]

Use (13), (15), \(z\delta=\delta^2\sqrt n<1/(81\sqrt n)\),
and \(\pi>3\) in (18). After division by \(4\pi\),

\[
\begin{aligned}
|z-d|
&<
\frac{\ell+6}{81\sqrt n}
+\frac7{108\sqrt n}
+\frac2{3n}\\
&\le
\frac1{\sqrt n}\left(\frac{\ell}{81}+\frac{131}{900}\right).
\end{aligned}
\tag{19}
\]

For the second line, \(\sqrt n\ge100\).
Also \(e<3\) implies \(e^8<6561<10000\), hence \(\ell>8\).
The exact rational comparison

\[
\left(\frac1{32}-\frac1{81}\right)8
=\frac{49}{324}>\frac{131}{900}
\]

proves

\[
|z-d|<\frac{\ell}{32\sqrt n}.
\]

Divide by \(\sqrt n\) to obtain (1). Notice that the proof uses the
exact root equation and direct derivative bounds for smooth coefficient
functions. It does not differentiate \(\mathcal R_n\).

## 6. Fully effective inversion

Let \(0<\delta\le1/1000\) and write

\[
N=N_{\mathrm{first}}(1/2+\delta).
\]

By (5), \(N\ge10001\), so both \(N\) and \(N-1\) lie in the range of
(1). The exact staircase convention is

\[
a_N<\frac12+\delta\le a_{N-1}.
\tag{20}
\]

We also have \(0<d<1/9\): \(K<4/3\) and \(\pi>3\) give the upper
bound, while positivity is inherited from the positive deficit
representation.

Apply (1) at \(N\) to obtain

\[
\delta\sqrt N-d>-\frac{\log N}{32\sqrt N}.
\tag{21}
\]

Apply (1) at \(N-1\) and use (20):

\[
\begin{aligned}
\delta\sqrt N-d
&<
d\left(\sqrt{\frac N{N-1}}-1\right)
+\frac{\sqrt N\log(N-1)}{32(N-1)}\\
&\le
\frac1{18(N-1)}
+\frac{10001}{10000}\frac{\log N}{32\sqrt N}.
\end{aligned}
\tag{22}
\]

Here \(\sqrt{1+x}-1\le x/2\), \(d<1/9\), and
\(N/(N-1)\le10001/10000\).
Multiplying the first summand by \(\sqrt N\) gives at most
\(10001/18000000<1/1000\), since \(\sqrt N\ge100\) and
\(N/(N-1)\le10001/10000\). Also
\(10001/320000<1/31\), and \(\log N>8\) implies
\(1/1000<(\log N)/930\). Consequently (21)--(22) yield

\[
\boxed{
|\delta\sqrt N-d|<
\frac{\log N}{30\sqrt N}.}
\tag{23}
\]

For the product needed below, (5) gives

\[
\delta^2 N\le\frac1{81}+\delta^2
\le\frac1{81}+\frac1{1000000}<\frac1{64}.
\]

Thus \(\delta\sqrt N<1/8\), and

\[
\delta\sqrt N+d<\frac18+\frac19=\frac{17}{72}<\frac14.
\tag{24}
\]

Multiply (23) by (24), then divide by \(\delta^2\):

\[
\left|N-\frac{d^2}{\delta^2}\right|
<
\frac{\log N}{120\delta^2\sqrt N}.
\]

The lower bound in (5) gives \(N>1/(100\delta^2)\), so
\(1/\sqrt N<10\delta\). The upper bound in (5) also gives
\(N<\delta^{-2}\), hence \(\log N<2\log(1/\delta)\).
Combining these inequalities proves (2).

The proof covers an exponent equal to a critical value: in that case
(20) is equality on its upper side, and the first strict failure is the
next index. No rounding exception is omitted.

## 7. Attribution and scope

The exact leading constant, the logarithmic next term, and the shrinking
transition window were already established in the Agent 41/Agent 80
companions. This note supplies explicit uniform errors and a finite
parameter range for the leading root and inverse-onset estimates.
The new effective localization theorem is an explicit dependency;
its independent review must cover the transferred statement.

This is author-level analytic work with exact scalar checks. It is not
an additional original question, an end-to-end Lean theorem, or a claim
that the present constants are optimal.


# Fully effective quadratic localization of the first counterexample

**Author-level companion, persistent Agent 61, 14 December 2026.**

The known sharp-onset and critical-exponent expansions have exact leading
constants but unspecified remainder constants and onset indices. This note
gives a separate finite, explicit range. It uses exact integrals and rational
bounds, not an asymptotic expansion or numerical root estimates.

## Theorems

Let \(a_n\) denote the unique exponent at which the original fractional
sum-integral inequality is equality. For every integer \(n\ge10000\),

\[
\boxed{\frac1{10\sqrt n}<a_n-\frac12<\frac1{9\sqrt n}.}
\tag{1}
\]

Consequently, for every real \(0<\delta\le1/1000\),

\[
\boxed{
\left\lfloor\frac1{100\delta^2}\right\rfloor+1
\ \le\
N_{\mathrm{first}}(1/2+\delta)
\ \le\
\left\lceil\frac1{81\delta^2}\right\rceil.}
\tag{2}
\]

Here \(N_{\mathrm{first}}\) is the first **strict** counterexample, so equality
indices are not counted as failures. Every endpoint in (1) is strict, and
(2) includes \(\delta=1/1000\).

The factor between the two explicit real bounds is \(100/81\).
This gives a completely effective range; it does not replace Agent 41's
sharper limiting constant \((K/(4\pi))^2\), Agent 80's logarithmic
critical-exponent expansion, or their attribution.

## 1. Exact normalization and inherited estimates

For integer \(n\ge2\) and \(0<a<1\), let

\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
 \int_m^{m+1}x^{a-1}(n-x)^{-a}dx,
\qquad
R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}dx.
\]

On its unit cell put

\[
D_{m,a}(x)=
\frac{(x^a-m^a)((m+1)^a-x^a)}{a[m(m+1)x]^a}.
\]

Define

\[
I_n(a)=\int_{1/n}^1[u(1-u)]^{-a}du,
\quad
U_n(a)=\int_0^1x^a(1-x/n)^{-a}dx,
\]

\[
V_n(a)=\int_1^nD_a(x)(1-x/n)^{-a-1}dx,
\quad
S_n(a)=n^{1-a}\frac{I_n(a)}{U_n(a)},
\quad
Q_n(a)=a^2\frac{V_n(a)}{U_n(a)}.
\]

The exact cell-discrepancy identity gives

\[
L_n(a)-R_n(a)=
\frac{n^{-a}U_n(a)}{an}\,[Z_n(a)-1],
\qquad
Z_n(a)=(2a-1)S_n(a)+Q_n(a).
\tag{3}
\]

The prefactor is positive. We use the unique-root sign classification
from Agent 80, frozen blob
\(36b160250d76a34c477fbb2181d1dc03228b1465\), and the all-index ordering
from Agent 51, frozen full proof
\(6fd2dfac9a7f71fd5d390952716c98129bc9d521\).
The latter is used only when transferring the tail bound to the finite
early indices in the proof of (2).

The following bound is a direct intermediate estimate in Agent 51's
analytic cutoff proof, frozen blob
\(4aa24b307d8eb5d5902ac7cf74614e6848e81447\):

\[
V_n(a)\le \Delta(a)+\frac{9167}{735n},
\qquad
\Delta(a)=\int_1^\infty D_a(x)dx,
\quad
n\ge20,\quad \frac12\le a\le\frac47.
\tag{4}
\]

It follows by retaining \(\Delta(a)\), rather than replacing it by a
uniform upper bound, in the left/right cell split. Also

\[
\frac1{a+1}\le U_n(a)
\le \frac{(1-1/n)^{-a}}{a+1}.
\tag{5}
\]

## 2. Two elementary bounds for pi

The tangent addition identity gives

\[
\frac\pi4=\arctan\frac12+\arctan\frac13.
\]

For \(0<z\le1/2\), integration of the elementary geometric-series
inequalities for \(1/(1+t^2)\) gives

\[
z-\frac{z^3}{3}
<\arctan z
<z-\frac{z^3}{3}+\frac{z^5}{5}.
\]

Applying these inequalities at \(1/2\) and \(1/3\) yields

\[
\frac{505}{162}<\pi<\frac{6115}{1944}.
\]

The rational comparisons \(5050>5022\) and \(122300<122472\) imply

\[
\boxed{\frac{31}{10}<\pi<\frac{63}{20}.}
\tag{6}
\]

## 3. A one-cell bound for the infinite deficit

At \(a=1/2\), Agent 41's direct cell integration gives

\[
\int_m^{m+1}D_{1/2}(x)dx
=
\frac{2}
 {3\sqrt{m(m+1)}(\sqrt m+\sqrt{m+1})^3}
\le\frac1{12m^{5/2}}.
\tag{7}
\]

The first cell is less than \(1/25\). Indeed \(\sqrt2>7/5\) gives

\[
\frac{2}{3\sqrt2(1+\sqrt2)^3}
<
\frac{1250}{36288}<\frac1{25}.
\]

For the remaining cells, the decreasing-function integral bound gives

\[
\sum_{m=2}^\infty \frac1{12m^{5/2}}
<\frac1{12}\int_1^\infty x^{-5/2}dx
=\frac1{18}.
\]

Consequently

\[
\boxed{\Delta(1/2)<\frac{43}{450}.}
\tag{8}
\]

To move off the half exponent, write \(r=m/x\) and \(s=x/(m+1)\)
in a cell interior. The exact factorization

\[
D_{m,a}(x)=\frac{m^{-a}}a(1-r^a)(1-s^a)
\]

and \(v/(e^{av}-1)\le1/a\) for \(v>0\) give

\[
\partial_a\log D_{m,a}(x)\le \frac1a-\log m\le2
\qquad(a\ge1/2).
\]

Integrate this pointwise inequality from \(1/2\) to \(1/2+\delta\).
The zero cell endpoints cause no problem, and integration over all
cells preserves the inequality. Thus

\[
\boxed{\Delta(1/2+\delta)
 \le e^{2\delta}\Delta(1/2).}
\tag{9}
\]

This step requires no differentiation of an infinite remainder.

## 4. A beta bound near the half exponent

Let

\[
B(a)=\int_0^1[u(1-u)]^{-a}du.
\]

For \(1/2\le a\le4/7\), symmetry and elementary logarithmic-power
integrals give

\[
B(a)\ge\frac{2^a}{1-a},
\]

\[
B'(a)\le
2^{2a}\left(\frac{2\log2}{1-a}
                 +\frac1{(1-a)^2}\right).
\]

Hence

\[
\frac{B'(a)}{B(a)}
\le2^a\left(2\log2+\frac1{1-a}\right)
<\frac32\left(\frac32+\frac73\right)
=\frac{23}{4}.
\tag{10}
\]

Here \(2^{4/7}<3/2\) is the integer inequality \(2048<2187\),
and \(\log2<3/4\) follows from
\(e^{3/4}>1+3/4+(3/4)^2/2>2\).
The parameter derivatives are justified by the standard integrable
endpoint majorant \(u^{-a_+}(1+|\log u|)\), and its reflected version,
on compact exponent intervals.

Since \(B(1/2)=\pi\), integration of (10) yields

\[
B(1/2+\delta)\le\pi e^{23\delta/4}.
\tag{11}
\]

## 5. The lower critical-exponent bound

Fix \(n\ge10000\), put

\[
b=\frac12+\delta,\qquad \delta=\frac1{10\sqrt n}\le\frac1{1000}.
\]

For \(0\le t<1\), the elementary power-series comparison gives
\(e^t\le1/(1-t)\). Equations (6), (11), and (5) imply

\[
\begin{aligned}
S_n(b)
&\le\sqrt n\,(b+1)B(b)\\
&\le\sqrt n\,
 \frac{1501}{1000}\frac{63}{20}\frac{4000}{3977}\\
&=\frac{94563}{19885}\sqrt n
<\frac{24}{5}\sqrt n.
\end{aligned}
\tag{12}
\]

For the error term, (8)--(9) and the same exponential bound give

\[
\Delta(b)<\frac{43}{450}\frac{500}{499}
=\frac{430}{4491}.
\]

Then (4) gives

\[
V_n(b)<
\frac{430}{4491}+\frac{9167}{7350000}
=\frac{1067222999}{11002950000}<\frac1{10}.
\tag{13}
\]

Also \(b\le501/1000<51/100\), so

\[
\frac{b^2}{U_n(b)}
\le b^2(b+1)
<
\left(\frac{51}{100}\right)^2\frac{151}{100}
=\frac{392751}{1000000}<\frac25.
\]

It follows that \(Q_n(b)<1/25\). Substituting (12) into (3),

\[
Z_n(b)=2\delta S_n(b)+Q_n(b)
<
\frac1{5\sqrt n}\frac{24}{5}\sqrt n+\frac1{25}
=1.
\]

The exact sign classification therefore implies

\[
a_n>\frac12+\frac1{10\sqrt n}.
\tag{14}
\]

## 6. The upper critical-exponent bound

Now put

\[
b=\frac12+\delta,\qquad \delta=\frac1{9\sqrt n}.
\]

Equation (5), \(b+1\ge3/2\), and \(0<b<1\) give

\[
S_n(b)\ge
\sqrt n\,e^{-\delta\log n}
\frac32\left(1-\frac1n\right)I_n(b).
\tag{15}
\]

The function \((\log x)/\sqrt x\) decreases for \(x>e^2\).
Moreover, \(e>8/3\) implies \(e^5>100\), hence
\(\log10000=4\log10<10\). Therefore, for \(n\ge10000\),

\[
\frac{\log n}{\sqrt n}<\frac1{10},
\qquad
e^{-\delta\log n}>1-\frac1{90}=\frac{89}{90}.
\tag{16}
\]

Since \(b\ge1/2\), the integrand of \(I_n(b)\) dominates its half-exponent
value. The substitution \(u=\sin^2\theta\) yields

\[
I_n(b)\ge\pi-2\arcsin(1/\sqrt n).
\]

For \(0\le x<1\),

\[
\arcsin x
=\int_0^x(1-t^2)^{-1/2}dt
\le\frac{x}{\sqrt{1-x^2}}.
\]

Thus, for \(n\ge10000\),

\[
\arcsin(1/\sqrt n)\le\frac1{\sqrt{n-1}}
\le\frac1{\sqrt{9999}}<\frac1{99}.
\]

Using (6), (15), and (16),

\[
\begin{aligned}
S_n(b)
&>
\sqrt n\,
 \frac32\frac{9999}{10000}\frac{89}{90}
 \left(\frac{31}{10}-\frac2{99}\right)\\
&=\frac{27407461}{6000000}\sqrt n
>\frac92\sqrt n.
\end{aligned}
\]

Consequently \(Z_n(b)\ge2\delta S_n(b)>1\), and the exact sign
classification implies

\[
a_n<\frac12+\frac1{9\sqrt n}.
\tag{17}
\]

Together, (14) and (17) prove (1).

## 7. Effective first-counterexample localization

Let \(0<\delta\le1/1000\), and put

\[
X=\frac1{100\delta^2}\ge10000,
\qquad
Y=\frac1{81\delta^2}>\!10000.
\]

If \(10000\le k\le\lfloor X\rfloor\), then (1) gives

\[
a_k-\frac12>\frac1{10\sqrt k}\ge\delta.
\]

If \(2\le k<10000\), the established all-index ordering gives

\[
a_k>a_{10000}>\frac12+\frac1{1000}
\ge\frac12+\delta.
\]

Thus every \(k\le\lfloor X\rfloor\) satisfies \(L_k<R_k\);
no equality or strict counterexample is lost at the boundary. This proves
\(N_{\mathrm{first}}\ge\lfloor X\rfloor+1\).

At \(m=\lceil Y\rceil\), again by (1),

\[
a_m-\frac12<\frac1{9\sqrt m}\le\delta.
\]

Hence \(L_m>R_m\), proving \(N_{\mathrm{first}}\le\lceil Y\rceil\)
and completing (2).

## 8. Scope and relation to existing results

Agent 41's sharp-onset manuscript, blob
\(8782a728d3bf45a755034a8724af5a98717e476a\), proves the exact limiting
coefficient and a shrinking corrected transition window. Agent 80's
threshold-asymptotics manuscript proves the logarithmic root expansion
and sharp eventual adjacent-gap asymptotics. Agent 51's eventual-ordering
note gives the exact staircase endpoint convention. None of these
frozen manuscripts provides explicit uniform remainder constants or a
numerical onset index for those asymptotic statements.

The present theorem supplies a finite, explicit quadratic range at all
\(\delta\le1/1000\), with no asymptotic remainder and no root computation.
It is an author-level strengthening of the same original problem.
Independent review remains required for this new result; acceptance of
the earlier all-index ordering does not automatically certify it.


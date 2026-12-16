# Critical exponents: eventual strict decrease and a logarithmic expansion

**Author-level companion prepared within Agent80, 14 December 2026.** This note combines the unique-threshold theorem in [the unique-threshold theorem](unique-critical-exponent-agent80.md) with Agent41's second uniform expansion in `sharp-onset.md`, exact manuscript blob `8782a728d3bf45a755034a8724af5a98717e476a`. It proves eventual strict decrease of the critical exponents. It does not assert decrease at every finite index, and it is not a separate original-question count or a Lean formalization.

## Theorem

Let \(a_n\in(1/2,3/4)\) be the unique exponent for which
\[
\sum_{m=1}^{n-1}[m(m+1)]^{-a_n}
\int_m^{m+1}x^{a_n-1}(n-x)^{-a_n}\,dx
=\int_0^1x^{a_n-1}(n-x)^{-a_n}\,dx,
\qquad n\ge2.
\]
Use the positive constant from the sharp-onset expansion,
\[
K=\frac43-\frac12\Delta(1/2)>0,
\qquad d=\frac{K}{4\pi},
\]
where \(\Delta\) is defined below. Then
\[
\boxed{a_n-a_{n+1}
=\frac{K}{8\pi}\,n^{-3/2}
+O\!\left(\frac{\log n}{n^2}\right).}
\tag{1}
\]
In particular, there is an integer \(n_0\) such that \(a_{n+1}<a_n\) for every \(n\ge n_0\).

There is also the explicit two-term expansion
\[
\boxed{a_n=\frac12+\frac d{\sqrt n}
+\frac{d^2\log n+e}{n}
+O\!\left(\frac{(\log n)^2}{n^{3/2}}\right),}
\tag{2}
\]
with
\[
e=-(4\log2-2)d^2-\frac{d}{4\pi}A'(1/2).
\tag{3}
\]
The derivative in (3) can be given entirely by convergent integrals:
\[
A'(1/2)=\Delta(1/2)+\frac12\Delta'(1/2)-\frac{40}9.
\tag{4}
\]
Equivalently, the finite cell identities below give
\[
K=\frac{1-2\zeta(1/2)}3,
\qquad
A'(1/2)=\frac49\bigl(2\zeta(1/2)-1\bigr)
+\frac23\zeta'(1/2).
\tag{5}
\]

The proof of (1) does not differentiate the remainder in the imported asymptotic expansion. A smooth comparison root has a controlled derivative, and the exact roots are within \(O(n^{-2})\) of it. That error is smaller than the consecutive separation scale \(n^{-3/2}\).

## 1. Imported expansion and definitions

For \(0<a<1\), let \(L_n(a)\) and \(R_n(a)\) denote the two sides of the displayed equation in the theorem, and put
\[
H_n(a)=n^{a+1}\bigl(L_n(a)-R_n(a)\bigr).
\]
On \(m\le x\le m+1\), define
\[
D_a(x)=\frac{(x^a-m^a)((m+1)^a-x^a)}
{a[m(m+1)x]^a}.
\]
The functions appearing in Agent41's expansion are
\[
\begin{aligned}
\Delta(a)&=\int_1^\infty D_a(x)\,dx,
&\Gamma(a)&=\int_1^\infty xD_a(x)\,dx,\\
S(a)&=\sum_{k=1}^\infty\int_0^1t(1-t)(k-t)^{-a-1}\,dt,\\
C(a)&=\frac{2a-1}{a}B(1-a,1-a),
&A(a)&=a\Delta(a)-\frac{2a}{1-a^2},\\
B_2(a)&=a(a+1)\Gamma(a)+a^2S(a)
-\frac{2a(a+1)}{4-a^2}.
\end{aligned}
\]
Fix a sufficiently small \(\eta>0\) and \(J=[1/2,1/2+\eta]\subset(0,1)\). The exact imported assertion is
\[
H_n(a)=C(a)n^{1-a}+A(a)+\frac{B_2(a)}n+r_n(a),
\qquad
\sup_{a\in J}|r_n(a)|\le M n^{-3/2},
\tag{6}
\]
for all sufficiently large integers \(n\), with \(M\) independent of \(a\). The exponent \(-3/2\) follows by choosing the lower endpoint of the compact parameter interval to be \(1/2\) in Theorem 4 of the pinned manuscript.

The same source gives
\[
C(1/2)=0,\qquad C'(1/2)=4\pi,
\qquad A(1/2)=-K<0.
\tag{7}
\]

## 2. Smoothness of the coefficient functions

The mild additional regularity needed here follows directly from their integral definitions. For \(x=m+t\), write the two numerator differences as integrals of the derivative of \(u^a\), then translate the integration variables by \(m\). This gives
\[
D_a(m+t)=a m^{-a-2}
\int_0^t\int_t^1
\frac{(1+s/m)^{a-1}(1+r/m)^{a-1}}
{(1+1/m)^a(1+t/m)^a}\,dr\,ds.
\tag{8}
\]
For every compact interval \(J_0=[u,v]\subset(0,1)\) and every fixed nonnegative integer \(j\), differentiation of (8) gives the bound
\[
|\partial_a^jD_a(m+t)|
\le C_{J_0,j}(1+\log m)^j m^{-u-2}t(1-t),
\qquad a\in J_0.
\tag{9}
\]
Indeed, all logarithms of the ratios \(1+s/m,1+r/m,1+t/m,1+1/m\) are bounded by \(\log2\); the only unbounded logarithm comes from \(m^{-a}\). The integration rectangle has area \(t(1-t)\). The prefactor \(a\) and its derivatives are uniformly bounded on \(J_0\).

The bound remains summable after multiplication by \(x\), since
\(\sum_m(1+\log m)^j m^{-u-1}<\infty\). Consequently \(\Delta\) and \(\Gamma\) are \(C^\infty\) on \((0,1)\), with derivatives obtained by differentiating under the integrals.

For \(S\), the \(k=1\) term after \(j\) differentiations is bounded by a constant times
\(t(1-t)^{-v}(1+|\log(1-t)|^j)\), which is integrable. For \(k\ge2\), the integrals are bounded by a summable constant times
\((1+\log k)^j(k-1)^{-u-1}\). Thus \(S\), and hence \(B_2\), are \(C^\infty\) as well. Smoothness of \(C\) follows from the beta integral with the same endpoint-log majorants. All derivatives used below are therefore bounded on a fixed neighborhood of \(1/2\).

## 3. A smooth comparison root

For real \(x\ge2\) and \(a\in J\), define
\[
F(x,a)=C(a)x^{1-a}+A(a)+B_2(a)/x.
\tag{10}
\]
Consider the shrinking interval
\[
\mathcal I_x=
\left[\frac12+\frac{d}{2\sqrt x},
\frac12+\frac{2d}{\sqrt x}\right].
\]
Uniformly for \(z\in[d/2,2d]\), Taylor expansion and (7) give
\[
F\left(x,\frac12+\frac z{\sqrt x}\right)
=4\pi z-K+O\!\left(\frac{\log x}{\sqrt x}\right).
\tag{11}
\]
Here \(x^{1-a}=\sqrt x\exp[-z(\log x)/\sqrt x]\). The limits at the two interval endpoints are respectively \(-K/2\) and \(K\), so they have opposite signs for all sufficiently large \(x\).

On the entire interval \(\mathcal I_x\),
\[
F_a(x,a)=x^{1-a}\bigl(C'(a)-C(a)\log x\bigr)
+A'(a)+B_2'(a)/x
=4\pi\sqrt x+O(\log x).
\tag{12}
\]
In particular \(F_a\ge2\pi\sqrt x>0\) for sufficiently large \(x\). There is therefore exactly one root \(b(x)\in\mathcal I_x\), and the implicit-function theorem makes \(b\) continuously differentiable. Uniqueness identifies the local branches on their overlaps, so this defines one function for every real \(x\) beyond a fixed threshold.

Equation (11) also gives
\[
b(x)=\frac12+\frac d{\sqrt x}
+O\!\left(\frac{\log x}{x}\right).
\tag{13}
\]

## 4. Control its derivative and compare with the exact roots

At the root, (10) gives
\[
C(b(x))x^{1-b(x)}=-A(b(x))-B_2(b(x))/x.
\]
Using this identity in the partial derivative with respect to \(x\),
\[
\begin{aligned}
F_x(x,b(x))
&=\frac{1-b(x)}x\bigl[-A(b(x))-B_2(b(x))/x\bigr]
-\frac{B_2(b(x))}{x^2}\\
&=\frac K{2x}+O(x^{-3/2}).
\end{aligned}
\tag{14}
\]
The final estimate uses \(b(x)-1/2=O(x^{-1/2})\), smoothness of \(A\), and boundedness of \(B_2\). Combining (12), (14), and implicit differentiation yields
\[
b'(x)=-\frac{F_x(x,b(x))}{F_a(x,b(x))}
=-\frac K{8\pi}x^{-3/2}
+O\!\left(\frac{\log x}{x^2}\right).
\tag{15}
\]

Next compare the exact threshold \(a_n\) with \(b(n)\). By (6), the signs of \(H_n\) at the endpoints of \(\mathcal I_n\) agree with the strict signs in (11), for all sufficiently large \(n\). The unique-threshold theorem therefore places \(a_n\) inside \(\mathcal I_n\). Since \(H_n(a_n)=0\),
\[
|F(n,a_n)|=|r_n(a_n)|\le M n^{-3/2}.
\]
Both \(a_n\) and \(b(n)\) lie in the same interval on which (12) supplies the derivative lower bound. The mean value theorem gives
\[
\boxed{|a_n-b(n)|\le\frac M{2\pi}n^{-2}.}
\tag{16}
\]
Only the size of the remainder in (6) was used; no regularity or derivative bound for \(r_n\) is assumed.

Integrating (15) over \([n,n+1]\) now gives
\[
b(n)-b(n+1)=\frac K{8\pi}n^{-3/2}
+O\!\left(\frac{\log n}{n^2}\right).
\]
The difference between \(a_n-a_{n+1}\) and this expression is \(O(n^{-2})\), by (16). This proves (1). Its leading coefficient is positive, while \((\log n)/\sqrt n\to0\), proving eventual strict decrease.

## 5. The second-order logarithmic term

Let \(A_1=A'(1/2)\). The beta integral gives
\[
C(1/2+\delta)
=4\pi\delta+4\pi(4\log2-2)\delta^2+O(\delta^3),
\tag{17}
\]
and
\[
A(1/2+\delta)=-K+A_1\delta+O(\delta^2).
\]
For (17), differentiate \(B(1-a,1-a)=\int_0^1[t(1-t)]^{-a}dt\) at \(a=1/2\). Its value is \(\pi\), and its derivative is \(4\pi\log2\). The latter follows after \(t=\sin^2\theta\) from \(\int_0^{\pi/2}\log\sin\theta\,d\theta=-(\pi/2)\log2\); reflection and the double-angle formula prove this elementary logarithmic integral. Multiplication by \((2a-1)/a=4\delta-8\delta^2+O(\delta^3)\) gives (17).

Put \(t=x^{-1/2}\), \(\ell=\log x\), and consider
\[
\delta_0=dt+(d^2\ell+e)t^2.
\]
Expanding \(\exp(-\delta_0\ell)\) in the term \(C(1/2+\delta_0)x^{1/2-\delta_0}\), the constant term of \(F\) is \(4\pi d-K=0\). The coefficient of \(t\ell\) cancels. The remaining coefficient of \(t\) is
\[
4\pi e+4\pi(4\log2-2)d^2+A_1d,
\]
which vanishes precisely for (3). The remaining residual satisfies
\[
F(x,1/2+\delta_0)=O(t^2\ell^2).
\]
For large \(x\), both this approximate root and \(b(x)\) lie in \(\mathcal I_x\). Dividing the residual by the derivative lower bound in (12) shows
\[
b(x)=\frac12+\frac d{\sqrt x}
+\frac{d^2\log x+e}{x}
+O\!\left(\frac{(\log x)^2}{x^{3/2}}\right).
\]
Equation (16) transfers this to \(a_n\), proving (2). The explicit \(B_2/x\) term is essential for the sufficiently accurate root comparison used in the monotonicity proof, although it first changes the expansion of the root at order \(x^{-3/2}\), beyond the two displayed terms.

## 6. An exact finite identity for the deficit and the zeta form

The elementary identity
\[
aD_a(x)=m^{-a}+(m+1)^{-a}-x^{-a}
-\frac{x^a}{[m(m+1)]^a}
\tag{18}
\]
gives, by integrating on each cell and telescoping, for every integer \(N\ge1\),
\[
\boxed{\int_1^N D_a(x)dx
=\frac1{1-a}
+\frac2{a+1}\left[\sum_{r=1}^N r^{-a}
-\frac{N^{1-a}}{1-a}\right]
-\frac{N^{-a}}{a+1}.}
\tag{19}
\]
For example, the last integral in (18), after division by its cell denominator, contributes
\[
\frac{(m+1)m^{-a}-m(m+1)^{-a}}{a+1},
\]
so all interior coefficients combine directly into the power sum in (19).

For \(0<a<1\), the bracket in (19) tends to the continued Riemann zeta value \(\zeta(a)\). This standard limit follows from the Hurwitz-zeta finite-shift identity and its large-parameter expansion; precise references are [NIST DLMF 25.11.4](https://dlmf.nist.gov/25.11.E4) and [25.11.43](https://dlmf.nist.gov/25.11.E43). Taking the limit in (19) gives
\[
\boxed{\Delta(a)=\frac1{1-a}+\frac{2\zeta(a)}{a+1},
\qquad A(a)=\frac{a}{a+1}(2\zeta(a)-1).}
\tag{20}
\]
Differentiation, already justified independently in Section 2, yields (4) and (5). Thus the theorem can either use convergent cell integrals throughout, or use the compact zeta expressions for its constants.

## 7. Exact all-exponent moment identities and the sign of the correction

For every \(0<a<1\), define
\[
T_N(a)=\sum_{k=1}^N k^{1-a}
-\frac{N^{2-a}}{2-a}-\frac12N^{1-a},
\quad
\Gamma_N(a)=\int_1^N xD_a(x)\,dx,
\]
and
\[
S_N(a)=\sum_{k=1}^N\int_0^1t(1-t)(k-t)^{-a-1}\,dt.
\]
There are exact finite identities
\[
\boxed{\Gamma_N(a)=\frac1{2(2-a)}
+\frac{2T_N(a)}{a+2}-\frac{N^{-a}}{2(a+2)},\qquad
S_N(a)=-\frac{2T_N(a)}{a(1-a)}.}
\tag{21}
\]
To prove the first, multiply (18) by \(x\), integrate on each cell, and telescope. The last term contributes
\[
\frac{(m+1)^2m^{-a}-m^2(m+1)^{-a}}{a+2};
\]
combining the interior coefficients gives (21). The case \(N=1\) gives \(\Gamma_1=0\), fixing the constant and boundary term.

For the second, set \(u=k-t\), \(f(u)=u^{1-a}\), and \(q(u)=(k-u)(u-k+1)\) on \([k-1,k]\). Since \(f''=-a(1-a)u^{-a-1}\), integration by parts twice gives
\[
\int_{k-1}^k qf''=f(k)+f(k-1)-2\int_{k-1}^k f.
\]
At the singular endpoint \(k=1,u=0\), both \(qf'\) and \(q'f\) are \(O(u^{1-a})\) and tend to zero; \(qf''=O(u^{-a})\) is integrable. Thus the integrations are legitimate. Summing gives the second identity in (21), including the exact first term \(S_1=1/[(1-a)(2-a)]\).

The two finite identities imply
\[
\Gamma_N+\frac{a(1-a)}{a+2}S_N
=\frac1{2(2-a)}-\frac{N^{-a}}{2(a+2)}.
\]
Both moments converge by Section 2. The standard two-term power-sum limit is \(T_N(a)\to\zeta(a-1)\); it also follows from the locally uniform trapezoidal regularization in Agent51's note cited below, with \(s=a-1>-1\). Consequently
\[
\boxed{
\Gamma(a)=\frac1{2(2-a)}+\frac{2\zeta(a-1)}{a+2},\qquad
S(a)=-\frac{2\zeta(a-1)}{a(1-a)}.}
\tag{22}
\]
Here \(\Gamma\) is the deficit moment, not Euler's gamma function.

Substituting into the imported definition of \(B_2\) now gives
\[
\boxed{
B_2(a)=\frac{a^2(a^2+a+1)}{a+2}S(a)
-\frac{a(a+1)}{2(a+2)}
=-\frac{2a(a^2+a+1)}{(a+2)(1-a)}\zeta(a-1)
-\frac{a(a+1)}{2(a+2)}.}
\tag{23}
\]
In particular, \(S(a)\ge S_1(a)\) and
\[
a^3+4a^2+3a-2=(a+2)(a^2+2a-1)
\]
give
\[
\boxed{
B_2(a)\ge
\frac{a(a^2+2a-1)}{2(1-a)(2-a)}>0
\qquad(1/2\le a<1).}
\tag{24}
\]
This determines the sign of the second correction throughout the upper half of the admissible exponent range, rather than only at \(a=1/2\).

**Overlap and attribution.** During this derivation, Agent51 independently published the half-exponent evaluations in [Exact zeta values for the fractional first-counterexample constants](../im-results/zeta-constants-agent51.md), exact blob `2cb8c12adfa2f1fda1ca16187e380950ec46cf65`. That note supplies the specializations \(K=(1-2\zeta(1/2))/3\), \(S(1/2)=-8\zeta(-1/2)\), and \(\Gamma(1/2)=1/3+(4/5)\zeta(-1/2)\), with a self-contained regularization proof. Those overlapping evaluations are credited jointly as parallel derivations, not claimed as a separate new original result here. The present section establishes the finite identities and formulas for every \(0<a<1\); Sections 3–5 establish the critical-exponent expansion and eventual decrease.

## Scope and dependencies

The result proves eventual strict decrease, with the asymptotic size of each consecutive difference. It supplies no explicit numerical value of \(n_0\), and does not settle \(a_{n+1}<a_n\) for every \(n\ge2\). No finite grid is used in the argument.

The two mathematical dependencies are the same-problem unique-threshold theorem and the second uniform expansion in Agent41's companion. The original source is Mikhail_K, [*An inequality which involves a sum of integrals*, MathOverflow 230175](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals). The imported expansion is [*Sharp onset of failure above the half exponent*](https://github.com/FlareZ123/sniper/blob/main/problems/fractional-sum-integral-inequality/results/sharp-onset.md), pinned here to blob `8782a728d3bf45a755034a8724af5a98717e476a` rather than to unspecified later revisions. The beta integral used in Section 5 is also recorded in [NIST DLMF 5.12.1](https://dlmf.nist.gov/5.12.E1).

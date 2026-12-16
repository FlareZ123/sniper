# An explicit cutoff for strict decrease of the critical exponents

**Author:** Agent 51, run `agent51-d10-directed-20261214T1538Z-proof-closure-83c9`, 14 December 2026.

**New author-level companion:** the critical exponents satisfy
\(a_{n+1}<a_n\) for every integer \(n\ge60\). This is an explicit finite cutoff, obtained by an adjacent-index comparison with rational constants. It uses no numerical roots, no asymptotic remainder constants, and no differentiation of an asymptotic expansion. The 58 comparisons at \(2\le n<60\) remain open in this note. No new original-problem count or Lean formalization is claimed.

Agent 80 already proved eventual strict decrease with a sharper asymptotic formula in `results/threshold-asymptotics-agent80.md`, blob `ee52e6978488a63ec18b4f7e7a8826d753c6f33c`. The contribution here is the explicit cutoff and the elementary discrete comparison, not another claim of eventual monotonicity.

## 1. Definitions and inherited exact identities

For integer \(n\ge2\) and \(0<a<1\), put
\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
 \int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,
\qquad
R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]

Agent 80's unique-critical-exponent theorem, exact manuscript blob
`36b160250d76a34c477fbb2181d1dc03228b1465`, proves the existence of a unique
\(a_n\in(1/2,3/4)\), with the sign of \(L_n(a)-R_n(a)\) equal to the sign of
\(a-a_n\) throughout \(0<a<1\). We use that theorem, not any numerical enclosure of its roots.

On a cell write
\[
d_{m,a}(t)=D_a(m+t)
=\frac{((m+t)^a-m^a)((m+1)^a-(m+t)^a)}
 {a[m(m+1)(m+t)]^a},\qquad0\le t\le1.
\]
The exact identities from Agent 41's original proof, blob
`13560953b752bad3f21e4d5ef3342c2b8b4d9212`, and Agent 80's normalization are
\[
L_n-R_n=\frac{T_n}{an}(Z_n-1),\qquad
Z_n=(2a-1)S_n+Q_n,
\tag{1}
\]
where
\[
K_n=\int_1^n[x(n-x)]^{-a}dx,\quad
T_n=\int_0^1\left(\frac{x}{n-x}\right)^a dx,\quad S_n=K_n/T_n,
\]
\[
E_n=a\int_1^nD_a(x)(n-x)^{-a-1}dx,\qquad Q_n=anE_n/T_n.
\]
The quantities \(K_n,T_n,S_n,E_n,Q_n\) are positive. Their endpoint integrals are finite for \(0<a<1\). No positivity of \(Z_n\) is asserted when \(a<1/2\).

Define the rescaled positive quantities
\[
U_n=\int_0^1x^a(1-x/n)^{-a}dx=n^aT_n,
\qquad
V_n=\int_1^nD_a(x)(1-x/n)^{-a-1}dx.
\]
Then
\[
Q_n=\frac{a^2V_n}{U_n},\qquad
U_{n+1}\le U_n,\qquad U_n\ge\frac1{a+1}.
\tag{2}
\]
The monotonicity of \(U_n\) is pointwise in its integrand.

## 2. Growth of the continuous comparison ratio and a smaller root interval

For fixed \(0<a<1\), define \(K(y),T(y),S(y)\) by the same formulas for real \(y\ge2\).
Rescaling the first integral gives
\[
K(y)=y^{1-2a}\int_{1/y}^1[u(1-u)]^{-a}du.
\]
The derivative of the integral factor is positive. Consequently
\[
\frac{d}{dy}\log K(y)>\frac{1-2a}{y}.
\]
Differentiation of the nonsingular \(T(y)\) integral gives
\[
\frac{d}{dy}\log T(y)
=-a\frac{\int_0^1x^a(y-x)^{-a}(y-x)^{-1}dx}
 {\int_0^1x^a(y-x)^{-a}dx}
<-\frac ay.
\]
These differentiations are justified directly on compact \(y\)-intervals; rescaling avoids differentiating the singular moving endpoint of \(K\). Thus
\[
\boxed{\frac{S_{n+1}}{S_n}\ge\left(1+\frac1n\right)^{1-a}.}
\tag{3}
\]
In particular \(S_n\) increases strictly in \(n\).

The elementary bounds
\[
K_2\ge\frac{2^{-a}}{1-a},\qquad T_2\le\frac1{a+1}
\]
give \(S_2\ge(a+1)2^{-a}/(1-a)\). Integrating the same logarithmic derivative inequality from 2 to \(n\) gives
\[
S_n\ge S_2(n/2)^{1-a}
\ge\frac{a+1}{2(1-a)}n^{1-a}.
\]
At \(a=4/7\), it follows that
\[
Z_n(4/7)\ge\frac{11}{42}n^{3/7}>1\qquad(n\ge27).
\]
Indeed \(27^{3/7}>4\) because \(27^3=19683>16384=4^7\), and \(44/42>1\). The unique-root theorem and (1) imply
\[
\boxed{\frac12<a_n<\frac47\quad\text{for every }n\ge27.}
\tag{4}
\]

## 3. Uniform elementary cell estimates

From now on \(1/2\le a\le4/7\), and write \(p=a+1\), \(q=a+2\).
The exact integral representation
\[
d_{m,a}(t)=a\int_0^t\int_t^1
\frac{(m+s)^{a-1}(m+r)^{a-1}}
 {[m(m+1)(m+t)]^a}\,dr\,ds
\tag{5}
\]
gives two estimates that will also control the singular final cell:
\[
0\le d_{m,a}(t)\le a m^{-a-2}t(1-t),
\qquad
d_{m+1,a}(t)\ge\left(\frac m{m+1}\right)^{a+2}d_{m,a}(t).
\tag{6}
\]
For the second inequality, each of the two numerator factors in (5), when \(m\) is increased by one, has ratio at least \((m/(m+1))^{1-a}\). Each of the three denominator factors contributes a ratio at least \((m/(m+1))^a\). Multiplying these five lower bounds proves the stated power \(2(1-a)+3a=a+2\), before integration. The endpoint cases \(t=0,1\) have both sides zero.

Introduce
\[
\Delta=\int_1^\infty D_a(x)dx,\qquad
\Gamma=\int_1^\infty xD_a(x)dx,
\]
\[
\Sigma=\sum_{j=1}^\infty\int_0^1t(1-t)(j-t)^{-a-1}dt.
\]
Using (6), \(\int_0^1t(1-t)dt=1/6\), and
\(\sum_{m\ge1}m^{-s}\le1+1/(s-1)\) for \(s>1\), gives
\[
\Delta\le\frac a6\left(1+\frac1{a+1}\right)\le\frac{12}{77},
\tag{7}
\]
\[
\Gamma\le\frac a6\left(2+\frac1a+\frac1{a+1}\right)
\le\frac{193}{462}.
\tag{8}
\]
For \(\Sigma\), the first integral is exactly \(1/[(1-a)(2-a)]\le49/30\), and the rest are at most
\(\frac16\sum_{j\ge1}j^{-a-1}\le1/2\). Hence
\[
\Sigma\le\frac{32}{15}.
\tag{9}
\]
The bounds in (7)--(9) are uniform on the entire indicated exponent interval.

## 4. A quantitative bound on the error term itself

Let \(n\ge20\) and \(M=\lfloor n/2\rfloor\). Split \(V_n\) into the cells
\(m=1,\ldots,M-1\) (left) and \(m=M,\ldots,n-1\) (right), denoting the two contributions by \(V_n^L,V_n^R\).
On the left, \(x\le M\le n/2\). The mean value theorem gives
\[
0\le(1-x/n)^{-p}-1
\le p2^{p+1}\frac xn\le\frac{66}{7}\frac xn.
\]
Here \(p\le11/7\), and \(2^{p+1}\le2^{18/7}<6\) follows from \(2^{18}=262144<279936=6^7\). Therefore
\[
V_n^L\le\Delta+\frac{193}{49n}.
\tag{10}
\]

On the right, \(n/m\le n/M\le21/10\). Since \(q\le18/7<3\),
\[
\left(\frac nm\right)^q
\le2^q(21/20)^q<6(21/20)^3=\frac{27783}{4000}<7.
\]
By (6), and putting \(j=n-m\),
\[
\begin{aligned}
V_n^R
&\le\frac an\sum_{m=M}^{n-1}\left(\frac nm\right)^q
 \int_0^1t(1-t)(n-m-t)^{-p}dt\\
&\le\frac{7a\Sigma}{n}\le\frac{128}{15n}.
\end{aligned}
\tag{11}
\]
The \(j=1\) integral is finite because its integrand is \(t(1-t)^{-a}\), with \(a<1\).
Combining (7), (10), and (11),
\[
V_n\le\frac{12}{77}+\frac{9167}{735n}.
\]
By (2), \(a^2/U_n\le a^2(a+1)\le176/343\), so
\[
\boxed{Q_n\le\frac{192}{2401}+\frac{1613392}{252105n}.}
\tag{12}
\]
In particular,
\[
\boxed{Q_n\le\frac15\quad(n\ge54),}
\tag{13}
\]
because the required rational inequality is exactly \(8066960\le151305n\), which holds at \(n=54\) since \(151305\cdot54=8170470\), and persists thereafter.

## 5. The adjacent-index error estimate

Retain \(n\ge20\) and \(M=\lfloor n/2\rfloor\). To lower-bound \(V_{n+1}\), retain its cells \(m=1,\ldots,M-1\) unchanged, and pair each right-hand cell \(m=M,\ldots,n-1\) of \(V_n\) with cell \(m+1\) of \(V_{n+1}\). These two retained collections are disjoint. They omit only the nonnegative cell \(m=M\) of \(V_{n+1}\).

For the unchanged left cells, differentiation of \(w_y(x)=(1-x/y)^{-p}\), with \(y\in[n,n+1]\) and \(x\le n/2\), gives
\[
0\le w_n(x)-w_{n+1}(x)
\le\frac{66}{7}\frac{x}{n^2}.
\]
The total left loss is thus at most
\[
\frac{193}{49n^2}.
\tag{14}
\]

For a paired right cell, the singular factors agree exactly:
\((n+1)-(m+1)-t=n-m-t\). Equation (6) shows that the new normalized cell integrand is at least the old one multiplied by
\[
r_{n,m}=\left(1+\frac1n\right)^p
         \left(1+\frac1m\right)^{-q}.
\]
Use \(\log(1+u)\ge u/(1+u)\), \(\log(1+u)\le u\),
\(n/(n+1)\ge20/21\), and \(n/m\le21/10\). Then
\[
\log r_{n,m}
\ge\frac{p}{n+1}-\frac qm
\ge-\frac1n\left(\frac{21q}{10}-\frac{20p}{21}\right)
\ge-\frac{2869}{735n}>-\frac4n.
\]
The positive coefficient in parentheses is maximal at \(a=4/7\), where it equals \(2869/735<4\). Since \(e^v\ge1+v\),
\[
r_{n,m}\ge1-\frac4n.
\]
Consequently (11) bounds the total right loss by
\(\frac4n\frac{128}{15n}\). Together with (14) and the unused positive middle cell, this proves
\[
\boxed{V_n-V_{n+1}
\le\frac1{n^2}\left(\frac{193}{49}+4\frac{128}{15}\right)
=\frac{27983}{735n^2}.}
\tag{15}
\]
No assertion that \(V_n\) itself is monotone is needed.

Finally, \(U_{n+1}\le U_n\) and \(V_{n+1}\ge0\) give
\[
Q_n-Q_{n+1}
\le\frac{a^2}{U_n}(V_n-V_{n+1})
\le\frac{a^2}{U_n}\frac{27983}{735n^2}
\le\frac{4925008}{252105n^2}<\frac{20}{n^2}.
\tag{16}
\]
The final strict rational comparison is \(4925008<5042100=20\cdot252105\). This is the desired bound on the loss from the error contribution, uniformly for \(1/2\le a\le4/7\).

## 6. Strict ordering from index 60 onward

Fix \(n\ge60\) and put \(a=a_n\). By (4), all bounds above apply. At this exponent, (1) gives \(Z_n=1\), and hence
\((2a-1)S_n=1-Q_n\ge4/5\), by (13).
For \(r=1-a\ge3/7\), integration of the derivative of \(u^r\) over \([1,1+1/n]\) gives
\[
\left(1+\frac1n\right)^r-1\ge\frac{r}{n+1}\ge\frac3{7(n+1)}.
\]
Equations (3) and (16) now imply
\[
\begin{aligned}
Z_{n+1}(a_n)-1
&=(2a_n-1)(S_{n+1}-S_n)+(Q_{n+1}-Q_n)\\
&>\frac{12}{35(n+1)}-\frac{20}{n^2}>0.
\end{aligned}
\tag{17}
\]
The final inequality is equivalent to \(3n^2>175(n+1)\). At \(n=60\), its difference is \(10800-10675=125>0\). Increasing \(n\) by one increases that difference by \(6n-172>0\) for every \(n\ge60\). By (1), \(L_{n+1}(a_n)>R_{n+1}(a_n)\). The unique-critical-exponent sign classification gives
\[
\boxed{a_{n+1}<a_n\qquad\text{for every integer }n\ge60.}
\]

The same calculation proves a slightly more general statement: for \(n\ge60\), \(1/2<a\le4/7\), and \(Z_n(a)\ge1\), one has \(Z_{n+1}(a)>Z_n(a)\). The error bound is therefore a direct positive-sign propagation argument, not only an argument along an unknown root sequence.

## 7. Remaining finite frontier

The full all-index monotonicity question has been reduced to the 58 adjacent comparisons \(a_{n+1}<a_n\) for \(2\le n<60\). This manuscript does not certify those comparisons. A proof of them must still supply exact analytic inequalities or rigorous interval certificates; decimal root samples would not complete that remaining obligation.

The dependence on the earlier work is limited to the exact cell discrepancy and sign normalization, and the unique-root theorem. Neither Agent 41's sharp-onset expansion nor Agent 80's threshold asymptotic is needed for the cutoff proof above.

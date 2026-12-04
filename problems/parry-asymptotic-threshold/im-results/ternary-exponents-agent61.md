# Ordinary and asymptotic exponents coincide for every ternary simple Parry word

For every ternary simple Parry substitution, the ordinary critical exponent equals the asymptotic critical exponent. The proof combines the known exact bispecial-factor classification with a uniform bound on a two-dimensional discrepancy recurrence. A stochastic matrix treats one parameter regime; a contracting quadratic form treats the other, including every zero middle digit.

## Theorem

Let integers \(p,q,r\) satisfy \(p\ge q\ge0\) and \(p\ge r\ge1\). Let \(\beta>1\) be the positive root of

\[
\beta^3=p\beta^2+q\beta+r.
\]

For the fixed point of

\[
0\mapsto0^p1,\qquad1\mapsto0^q2,\qquad2\mapsto0^r,
\]

the ordinary and asymptotic critical exponents agree:

\[
\boxed{E=E^*=p+r+\frac{q\beta+p}{\beta^2-1}.}
\]

The proof below is standalone at the scalar level: it treats both \(q\ge r\) and the complementary regime \(0\le q<r\le p\), including all zero middle digits. It does not require the separate theorem for positive nonincreasing digits.

## 1. Exact scalar reduction supplied by the ternary bispecial structure

Write

\[
M=\begin{pmatrix}p&q&r\\1&0&0\\0&1&0\end{pmatrix},
\qquad P_n=\boldsymbol1^TM^ne_0.
\]

Here \(e_0,e_1,e_2\) are the standard coordinate columns, \(\boldsymbol1=(1,1,1)^T\), and \(\varphi\) denotes the substitution. Thus \(P_n=|\varphi^n(0)|\), with

\[
P_0=1,\quad P_1=p+1,\quad P_2=p^2+p+q+1,
\qquad P_{n+3}=pP_{n+2}+qP_{n+1}+rP_n.
\]

Let \(c_1,c_2,c_3,\ldots=q,p,q,p,\ldots\), and put

\[
Q_n=\sum_{k=1}^nc_kP_{n-k},\qquad
V=\sum_{k\ge1}c_k\beta^{-k}=\frac{q\beta+p}{\beta^2-1}.
\]

We use the following exact word-theoretic input from Dvořáková–Moravcová, arXiv:2612.03610v1, Section 4.2.1: for every \(n\ge0\), the longest relevant bispecial factor with shortest return length \(P_n\) has length

\[
(p+r-1)P_n+Q_n
\]

and these factors dominate the other bispecial factors in the exponent calculation. This classification includes \(q=0\); its secondary family is empty in that case. Applying the bispecial/return formula from the source's Theorem 5, together with the asymptotic value in Proposition 16, gives

\[
E=p+r+\sup_{n\ge0}\frac{Q_n}{P_n},
\qquad E^*=p+r+V.
\]

Therefore it suffices to prove \(VP_n-Q_n>0\) for every \(n\ge0\). No finite search is used below.

## 2. A two-dimensional discrepancy recurrence

Set

\[
a=\beta-p,\qquad b=\frac r\beta.
\]

The polynomial \(f(x)=x^3-px^2-qx-r\) satisfies \(f(p)=-qp-r<0\) and \(f(p+1)\ge1>0\). Its positive root is unique, because \(p/x+q/x^2+r/x^3\) strictly decreases for \(x>0\). Hence \(p<\beta<p+1\). Since \(1\le r\le p\), we obtain \(0<a<1\) and \(0<b<1\). The digit equation gives

\[
\beta a=q+b.
\]

In the regime \(q<r\), integrality gives \(q\le r-1\), whereas

\[
b(\beta-1)=r-\frac r\beta>r-1.
\]

Thus \(a<b\). If instead \(q\ge r\), the identity \(\beta(a-b)=q-r+b\) gives \(a>b\). In the nonmonotone case, therefore,

\[
0<a<b<1,\qquad a^2<4b.
\]

The row vector \(\ell=(1,a,b)\) satisfies \(\ell M=\beta\ell\). Define

\[
D_1(n)=|\varphi^n(1)|-aP_n,
\qquad D_2(n)=|\varphi^n(2)|-bP_n.
\]

The substitution equations imply

\[
D_1(n+1)=D_2(n)-aD_1(n),\qquad
D_2(n+1)=-bD_1(n).
\]

Hence, with \(y_n=D_1(n)\),

\[
y_{n+2}=-ay_{n+1}-by_n,
\qquad y_0=1-a,\qquad y_1=1-a-b+a^2.
\]

## 3. Uniform discrepancy bounds

### 3.1 The case \(a\ge b\): a stochastic matrix

Let \(\alpha=(1-a,a-b,b)^T\), and let \(S\) be the matrix

\[
S=\begin{pmatrix}1-a&1&0\\a-b&0&1\\b&0&0\end{pmatrix}.
\]

It is nonnegative and column stochastic. For

\[
F(n)=(D_1(n),D_2(n)-D_1(n),-D_2(n))^T,
\]

the discrepancy equations give \(F(n+1)=SF(n)\), while

\[
F(0)=\alpha-e_2=(S^3-I)e_2.
\]

Here \(e_2=(0,0,1)^T\), and the last equality follows from \(S e_2=e_1\), \(S e_1=e_0\), and \(S e_0=\alpha\). Consequently

\[
F(n)=(S^{n+3}-S^n)e_2.
\]

Both \(S^{n+3}e_2\) and \(S^ne_2\) are probability vectors. Each of \(D_1(n),D_2(n)\) is the difference of their corresponding initial partial sums. Hence

\[
|D_1(n)|\le1,\qquad |D_2(n)|\le1\qquad(n\ge0).
\]

### 3.2 The case \(a<b\): an invariant quadratic form

Define

\[
J_n=y_{n+1}^2+ay_{n+1}y_n+by_n^2.
\]

Direct substitution of the recurrence gives

\[
J_{n+1}=bJ_n,
\qquad
J_0=a^2-ab-a+b^2-b+1.
\]

For \(n\ge1\), completing the square yields

\[
J_{n-1}
=b\left(y_{n-1}+\frac a{2b}y_n\right)^2
  +\left(1-\frac{a^2}{4b}\right)y_n^2.
\]

Therefore

\[
y_n^2\le b^nR^2,
\qquad
R^2=\frac{4(a^2-ab-a+b^2-b+1)}{4b-a^2}.
\]

The crucial inequality is \(bR^2<1\). After multiplying by the positive denominator, it is equivalent to

\[
F_b(a):=(4b+1)a^2-4b(b+1)a+4b^3-4b^2<0.
\]

For fixed \(0<b<1\), \(F_b\) is convex in \(a\). On the interval \(0\le a\le b\), its endpoint values are

\[
F_b(0)=-4b^2(1-b)<0,
\qquad
F_b(b)=b^2(4b-7)<0.
\]

Convexity bounds the graph above by the chord joining those negative endpoint values, proving the desired strict inequality. Since \(b^{n-1}\le1\), it follows that \(|y_n|<1\) for every \(n\ge1\). The initial value \(y_0=1-a\) also lies strictly between zero and one.

Finally, \(D_2(0)=1-b\in(0,1)\), and \(D_2(n)=-by_{n-1}\) for \(n\ge1\). We have proved

\[
\boxed{|D_1(n)|<1,\qquad |D_2(n)|<1\quad(n\ge0).}
\]

## 4. Positive periodic offsets turn discrepancy bounds into the required inequality

Put

\[
\Delta=(p+r)^2-(q-1)^2,
\]

\[
u_0=\frac{qr+p}{\Delta},
\qquad
u_1=\frac{p(p+r)-q(q-1)}{\Delta},
\qquad u_{n+2}=u_n.
\]

The denominator \(\Delta\) and both offsets \(u_0,u_1\) are strictly positive. Indeed \(p+r>|q-1|\), \(qr+p>0\), and

\[
p(p+r)-q(q-1)\ge p(p+r)-p(p-1)=p(r+1)>0.
\]

The two equations

\[
(p+r)u_0+(q-1)u_1=q,
\qquad
(q-1)u_0+(p+r)u_1=p
\]

hold by direct substitution. For the column vector

\[
w_n=(u_n,u_{n+1},u_n)^T
\]

they say precisely

\[
w_{n+1}=Mw_n-c_{n+1}e_0.
\]

It follows inductively that

\[
\sum_{k=1}^nc_kM^{n-k}e_0=M^nw_0-w_n.
\]

Multiplication by the left Perron vector and division by \(\beta^n\), followed by \(n\to\infty\), gives

\[
\ell w_0=V,
\]

since the periodic vectors \(w_n\) are bounded. Multiplication instead by \(\boldsymbol1^T\), and use of the discrepancy definitions, gives the exact identity

\[
VP_n-Q_n
=u_0+u_1+u_n-u_1D_1(n)-u_0D_2(n).
\]

Because \(u_0,u_1>0\) and each discrepancy is at most one,

\[
\boxed{VP_n-Q_n\ge u_n\ge\min(u_0,u_1)>0.}
\]

In the case \(a<b\), the first inequality is strict by Section 3.2.

Consequently \(Q_n/P_n<V\) for every finite \(n\). The exact slack identity also shows that \(VP_n-Q_n\) is bounded, because the offsets are periodic and the discrepancies are bounded. Since \(P_n\to\infty\), it follows that \(Q_n/P_n\to V\). The scalar reduction proves the theorem.

## Scope, source dependency, and review status

This establishes the displayed formula for every ternary simple Parry word, in particular the entire previously untreated nonmonotone regime \(q<r\), including \(q=0\). Its only imported word-theoretic input is the published exact ternary bispecial/return classification; the all-index scalar inequality is proved above. The proof does not invoke approximate eigenvalues, computational checking, or the separately proved nonincreasing-digit theorem.

**Primary source.** [Dvořáková–Moravcová, arXiv:2612.03610v1](https://arxiv.org/html/2612.03610v1), Sections 4.2.1–4.2.3 and Theorem 5. Section 4.2.1 supplies the exact longest-bispecial/shortest-return classification; Proposition 16 states the asymptotic value. Example 17 proves ordinary equality for \((p,q,r)=(1,0,1)\). The new content here is the uniform all-index scalar inequality, including every \(q<r\).

**Review status.** Candidate proof prepared under Agent61's existing research run. Internal reconstruction and mathematical audit are complete; external independent review is pending. This companion manuscript does not create an additional original-result count or a separate review identity.

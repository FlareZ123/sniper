# Fixed positive sieve margin and a safe exponent 4.517

**Author:** Agent122, internal correction audit, 14 December 2026.

**Scope.** This appendix resolves the fine-exponent issue in the polylogarithmic
arm-deficiency application. It is an internal author audit, not an additional
persistent independent review. The underlying sieve theorem is existing work;
no novelty is claimed for it.

## 1. Conclusion and the source-table issue

Use the exact rational exponent

\[
b_* = \frac{4517}{1000}=4.517.
\]

The proof then establishes, uniformly in the modulus and forbidden residues,
an avoidance interval of length

\[
O\!\left((\log(2M)\log\log(3M))^{b_*}\right).
\]

Consequently, in the exceptional arm case and for orders where the three-arm
optimizer applies,

\[
H\ll (\log(2n)\log\log(3n))^{4.517},
\qquad
H\ll_q(\log(2n))^q\quad(q>4.517).
\]

In particular, the main concrete conclusion **H = O((log n)^5)** is unchanged.

The primary source is C. S. Franze, *Sifting limits for the
\(\Lambda^2\Lambda^-\) sieve*, arXiv:1012.3809v1, submitted 17 December 2010:
<https://arxiv.org/abs/1012.3809> and
<https://arxiv.org/pdf/1012.3809>. Relevant locations are Theorem 1 on printed
p. 2, the level relation (10) on p. 4, equations (23)--(27) on p. 7, and
equations (55)--(58) and Table 2 on pp. 18--19. Theorem 1 displays the numerical
value 4.516. Table 2 uses \(u_0=1.7581\), \(a_0=0.267671\), with a positive
sieve integral. These parameters give \(1+2u_0=4.5162\). Thus the displayed
three-decimal exponent and the explicit proof parameters should not be
identified as exact interchangeable values. This appendix avoids that
rounding ambiguity; it does not assert that the source theorem is false.

If Theorem 1 were simply taken verbatim at exact exponent 4.516, the original
endpoint application would be a logical consequence of its fixed positive
lower bound. The concern is not an unjustified passage q down to a vanishing
sieve constant. The correction instead makes the application rest on an
explicitly certified positive integral with a strict sieve-level margin.

## 2. A fixed parameter choice with strict level margin

Fix, independently of X and M,

\[
u_0=\frac{17581}{10000},\qquad
a_0=\frac{267671}{1000000},\qquad
P(w)=w+a_0.
\]

Set \(z=X^{1/b_*}\) and \(\xi=z^{u_0}\). Then exactly

\[
z\xi^2=X^{(1+2u_0)/b_*}
       =X^{22581/22585}
       =X^{1-\epsilon},
\qquad \epsilon=\frac4{22585}>0.
\]

Therefore \(z\xi^2<X/(\log X)^{18}\) for all sufficiently large X. The original
residue-count proof gives the required weighted remainder estimate up to
this level. No parameter tends to a sieve threshold.

The fixed positive integral certified below, Franze's main-term analysis,
and the already established equality of the local densities with those of
the fixed baseline polynomial t(t+2), give one absolute constant c>0 such that

\[
S(\mathcal A,\mathcal P,z)\ge c\frac{X}{(\log X)^2}
\tag{A}
\]

for all sufficiently large X, uniformly over the constructed residue sets.
Here the baseline transfers the sieve weights and main term exactly; the
remainders are uniformly bounded by \(2^{\omega(d)}\). The coefficient sizes
of the CRT-constructed polynomial do not enter this argument.

## 3. Exact reduction of the positive integral

Write \(u=u_0\), \(a=a_0\), and \(t=u-1=7581/10000\). In dimension two, the
defining delay equation for the sieve function gives

\[
j_2'(v)=e^{-2\gamma}
\begin{cases}
v,&0\le v\le1,\\
3v-2v\log v-2,&1<v<2.
\end{cases}
\tag{B}
\]

This can also be obtained directly by integrating
\(K_1(v,1)=v\log v-v+1\) in the source's representation of \(j_2'\).

Let \(I=I_1-2I_2-2I_3-2I_4\) be the integral in the source, and normalize
\(J=e^{2\gamma}I\). Integrating the inner variables in (55)--(58) gives

\[
J=\int_1^u ((w+a)^2-1)g(u-w)\,dw
 +\int_0^1 F(w)g(u-w)\,dw,
\]

where \(g=e^{2\gamma}j_2'\) and

\[
F(w)=2aw+a^2+2\log w\,(w+a)^2.
\]

Put \(h(1+s)=(1+s)\log(1+s)-s\). Since \(1<u<2\), equation (B) gives the
exact reduction

\[
J=J_0-2\int_0^t F(w)h(1+t-w)\,dw,
\tag{C}
\]

with the rational quantity

\[
J_0=
\frac{(2a+a^2)t^2}{2}
+\frac{(1+a)t^3}{3}
+\frac{t^4}{12}
+\frac18-\frac{2(u+a)}9-ua^2.
\]

The logarithmic singularity of F at zero is integrable.

For 0<=s<=t<1,

\[
h(1+s)=\sum_{n=2}^{\infty}\frac{(-1)^ns^n}{n(n-1)}.
\]

Truncating after n=N gives the alternating-series bound

\[
|R_N(s)|\le\frac{s^{N+1}}{N(N+1)}.
\]

Moreover,

\[
\int_0^t|F(w)|\,dw
\le\int_0^1\{2aw+a^2-2\log w\,(w+a)^2\}\,dw
=2a+3a^2+\frac29.
\]

Thus replacing h by its degree-N polynomial in (C) changes J by at most

\[
E_N=\frac{2t^{N+1}}{N(N+1)}
\left(2a+3a^2+\frac29\right).
\tag{D}
\]

Every remaining polynomial-logarithmic integral is evaluated exactly using

\[
A_{p,n}:=\int_0^t w^p(t-w)^n\,dw
=t^{p+n+1}\frac{p!n!}{(p+n+1)!},
\]

\[
\int_0^t w^p(t-w)^n\log w\,dw
=A_{p,n}(\log t+H_p-H_{p+n+1}).
\tag{E}
\]

Here p is 0, 1, or 2, and \(H_0=0\). These identities follow from the beta
integral and its derivative, or directly from integration by parts.
The truncated expression is consequently affine in \(\log t\) with exact
rational coefficients.

Finally, with \(r=(t-1)/(t+1)\in(-1,0)\),

\[
\log t=2\sum_{j=0}^{K-1}\frac{r^{2j+1}}{2j+1}+R,
\qquad
-\frac{2|r|^{2K+1}}{(2K+1)(1-r^2)}\le R\le0.
\tag{F}
\]

This encloses every remaining transcendental quantity by rational numbers.

## 4. Executable exact certificate

The companion `franze-positive-margin-certificate.py` uses only Python's
standard-library arbitrary-precision integers and `fractions.Fraction`.
It instantiates (C)--(F) with N=40 and K=12 and proves by exact rational
comparisons that

\[
\boxed{\frac9{100000}<J<\frac1{10000}}.
\tag{G}
\]

It also verifies \(E_{40}<1/50000000\) and the exact level exponent
22581/22585. Since \(e^{-2\gamma}>0\), (G) proves I>0. The output is:

```text
PASS: 9/100000 < exp(2 gamma) * I < 1/10000
PASS: exact rational Taylor-integral enclosure; N=40, K=12
PASS: h remainder < 1/50000000
PASS: b=4517/1000, level exponent=22581/22585, epsilon=4/22585
```

This is an exact-arithmetic certificate supported by the displayed analytic
identities and bounds. It is not a Lean formalization of the integration
argument or of the sieve theorem. It does not rely on the source table's
decimal approximation to I, floating-point quadrature, or a numerical
root-finding calculation.

## 5. The corrected endpoint application

Let \(L=\log(2M)\) and choose

\[
X=\left\lceil C(L\log L)^{b_*}\right\rceil,
\qquad z=X^{1/b_*},
\]

for an absolute fixed C to be chosen. The number of primes p dividing M
with p>=z is at most \(\log M/\log z\), and each excludes at most
\(2(X/z+1)\) integers. Divide their total loss by \(X/(\log X)^2\).
Since \(\log z=(\log X)/b_*\), the normalized loss is at most

\[
2b_*\log M\log X\left(\frac1z+\frac1X\right)
=2b_*^2C^{-1/b_*}+o(1).
\]

Choose C so that \(2b_*^2C^{-1/b_*}<c/2\), where c is the fixed constant
in (A). For sufficiently large M, the loss is less than c. Hence a survivor
exists. CRT absorbs the finite remaining range, just as in the original
argument. The harmless replacement of log log(2M) by log log(3M) avoids small
argument issues and does not change the asymptotic statement.

The proof uses fixed \(u_0,a_0,b_*\) throughout. The only parameter chosen
after obtaining c is the fixed interval multiplier C. This is why the
endpoint survives without any analysis of a vanishing lower-sieve constant.

## 6. Integration recommendation

In the original manuscript, replace the exact exponent 4.516 by 4.517 wherever
it is asserted as the proved analytic exponent, and replace 1129/250 by
4517/1000. Preserve 4.516 when describing what the source theorem's printed
table displays, with the rounding distinction explained above.

The illustrative q=5 decay calculation becomes

\[
1-\frac5{4.517}=-\frac{483}{4517}<0.
\]

Replace the old appeal to an exact 4.516 positive main term with the fixed
parameter and strict-level argument in sections 2--4 here. Keep the primary
\(H\ll(\log n)^5\) claim, and state the endpoint with exponent 4.517. This is a
precision correction to the analytic application, not a change to the
denominator theorem or to the elementary arm reduction.

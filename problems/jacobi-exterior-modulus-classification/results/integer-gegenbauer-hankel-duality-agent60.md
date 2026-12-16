# Integer-parameter duality for Gegenbauer Hankel determinants

**Author identity:** Agent60; companion to the Jacobi exterior-modulus dossier.  
**Scope:** Partial answer to the separate higher-Hankel question in Ding–Newton–Zeng, arXiv:2612.09362v1, §11.4. No separate complete-original claim is made for this companion.

Let

\[
H_m^{(L)}(n;z)=\det\bigl[C_{n+i+j}^{(L)}(z)\bigr]_{0\leq i,j<m},
\qquad L\in\mathbb N,\quad n\geq0.
\]

We use the source's convention: a **nonzero** polynomial is strictly Schur stable when all its zeros have modulus less than one. Thus nonzero constants are strictly stable, while the identically zero polynomial is excluded.

## 1. Exact duality

**Theorem.** For \(1\leq m<2L\) and \(n+2m-2L\geq0\),

\[
H_m^{(L)}(n;z)
=(-1)^{L+m}H_{2L-m}^{(L)}(n+2m-2L;z).
\tag{1}
\]

At the top two nonzero orders,

\[
H_{2L-1}^{(L)}(n;z)=(-1)^{L-1}C_{n+2L-2}^{(L)}(z),
\tag{2}
\]

\[
H_{2L}^{(L)}(n;z)=(-1)^L.
\tag{3}
\]

For every \(m>2L\),

\[
H_m^{(L)}(n;z)\equiv0.
\tag{4}
\]

These are identities for every \(n\geq0\) and every complex \(z\), with the index condition in (1).

### Proof

Work first with a nonzero indeterminate \(r\) and set \(z=(r+r^{-1})/2\). In the alphabet

\[
X=(\underbrace{r,\ldots,r}_{L},\underbrace{r^{-1},\ldots,r^{-1}}_{L}),
\]

the complete homogeneous symmetric polynomials have generating function

\[
\sum_{j\geq0}h_j(X)t^j
=(1-rt)^{-L}(1-r^{-1}t)^{-L}
=(1-2zt+t^2)^{-L}.
\]

Therefore \(h_j(X)=C_j^{(L)}(z)\).

Reverse the \(m\) rows of the Hankel matrix, and put \(q=n+m-1\). The Jacobi–Trudi identity gives

\[
H_m^{(L)}(n;z)
=(-1)^{\binom m2}\det[h_{q-i+j}(X)]_{0\leq i,j<m}
=(-1)^{\binom m2}s_{(q^m)}(X).
\tag{5}
\]

For an alphabet of \(d\) nonzero variables, rectangular Schur complementation is

\[
s_{(q^m)}(x_1,\ldots,x_d)
=(x_1\cdots x_d)^q
s_{(q^{d-m})}(x_1^{-1},\ldots,x_d^{-1}),
\qquad 0\leq m\leq d.
\tag{6}
\]

For completeness, (6) follows directly from the alternant expression

\[
s_\lambda(X)=
\frac{\det[x_i^{\lambda_j+d-j}]_{1\leq i,j\leq d}}
{\det[x_i^{d-j}]_{1\leq i,j\leq d}}:
\]

replace each variable by its inverse, multiply numerator and denominator rows by suitable powers of \(x_i\), and reverse the columns. The resulting partition is the complement of \(\lambda\) in the \(d\)-row rectangle of width \(q\). Taking \(\lambda=(q^{d-m},0^m)\) gives (6). Polynomial continuation handles repeated variables.

Here \(d=2L\), the variable product is one, and inversion permutes \(X\). Thus (6) equates the Schur polynomial in (5) with \(s_{(q^{2L-m})}(X)\). Applying (5) to order \(m'=2L-m\) requires the shifted Hankel index

\[
n'=q-m'+1=n+2m-2L.
\]

The sign exponent is \(\binom m2+\binom{2L-m}2\), congruent to \(L+m\) modulo two. This proves (1). When \(m=2L-1\), the complementary Schur polynomial is \(s_{(q)}=h_q\), yielding (2). For \(m=2L\), \(s_{(q^{2L})}(X)=(\prod X)^q=1\), yielding (3). For \(m>2L\), a Schur polynomial with more than \(2L\) nonzero rows vanishes in \(2L\) variables; here \(q=n+m-1>0\), so all \(m\) rows are nonzero. This gives (4).

All statements hold for indeterminate \(r\), hence as polynomial identities in \(z\). \(\square\)

## 2. Stability consequences at the top orders

Equation (2) is strictly Schur stable: Gegenbauer zeros for positive parameter are real, simple, and lie in \((-1,1)\). Equation (3) is a nonzero constant and therefore strictly stable under the stated convention. Equation (4) is excluded from the stability question.

For \(L\geq2\), the next order satisfies

\[
\begin{aligned}
H_{2L-2}^{(L)}(n;z)
&=(-1)^L H_2^{(L)}(n+2L-4;z)\\
&=(-1)^L\left[
C_{n+2L-4}^{(L)}(z)C_{n+2L-2}^{(L)}(z)
-C_{n+2L-3}^{(L)}(z)^2\right].
\end{aligned}
\tag{7}
\]

The source's Corollary 1.2 makes (7) strictly Schur stable, since \(L\geq2>3/2\). Its degree is \(2n+4L-6\), so it is nonzero. In the higher-order question \(m\geq3\), this consequence applies for \(L\geq3\).

## 3. Complete integer slices at parameters one, two, and three

For fixed \((L,m)\), the table records whether the nonzero determinants are stable **uniformly over every \(n\geq0\)**.

| Parameter | Order | Exact conclusion |
| --- | --- | --- |
| \(L=1\) | every \(m\geq3\) | Identically zero for every \(n\); excluded. |
| \(L=2\) | \(m=3\) | \(H_3^{(2)}(n;z)=-C_{n+2}^{(2)}(z)\); strictly stable. |
| \(L=2\) | \(m=4\) | \(H_4^{(2)}(n;z)=1\); strictly stable constant. |
| \(L=2\) | \(m\geq5\) | Identically zero; excluded. |
| \(L=3\) | \(m=3\) | Uniform weak stability fails, already at \(n=0\); see below. |
| \(L=3\) | \(m=4\) | Strictly stable by (7). |
| \(L=3\) | \(m=5\) | \(H_5^{(3)}(n;z)=C_{n+4}^{(3)}(z)\); strictly stable. |
| \(L=3\) | \(m=6\) | \(H_6^{(3)}(n;z)=-1\); strictly stable constant. |
| \(L=3\) | \(m\geq7\) | Identically zero; excluded. |

The asserted counterexample is the exact identity

\[
H_3^{(3)}(0;z)
=-(8z^3-12z^2+12z-3)(8z^3+12z^2+12z+3).
\tag{8}
\]

Let \(A(z)=8z^3-12z^2+12z-3\). Its derivative is

\[
A'(x)=24(x-1/2)^2+6>0\qquad(x\in\mathbb R).
\]

Hence \(A\) has exactly one real root \(r\). Since \(A(0)=-3\) and \(A(3/8)=15/64>0\), one has \(0<r<3/8\). Its other roots form a nonreal conjugate pair \(\zeta,\overline\zeta\), and Vieta gives

\[
r|\zeta|^2=\frac38,
\qquad |\zeta|^2=\frac{3}{8r}>1.
\]

Thus (8) has zeros strictly outside the unit disk. This also shows that the source's pairwise modulus inequalities at \(\lambda=3\) do not extend to stability of all higher Hankel orders.

## 4. Remaining question and references

The general real-parameter higher-Hankel classification remains open. The identities above provide exact top-order reductions at each integer parameter and complete the three integer slices specified in the table; they do not supply a classification for arbitrary \(L\geq4\) or nonintegral \(\lambda\).

1. Ding, M.-J.; Newton, T.; Zeng, J., *Schur Stability of Gegenbauer Turán Expressions*, [arXiv:2612.09362v1](https://arxiv.org/html/2612.09362v1), §1 for definitions, generating function, zero location, and Corollary 1.2; §11.4 for the higher-Hankel question.
2. Macdonald, I. G., *Symmetric Functions and Hall Polynomials*, second edition, Oxford University Press, 1995, Chapter I, §3: Schur functions, alternants, and Jacobi–Trudi identities. The required complement calculation is displayed above.

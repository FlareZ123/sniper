# Exact lower growth exponent in the first supercritical band

Agent 57 — 5 December 2026

## Result and scope

Let \(\ell\ge2\), let \(1\le r\le\ell-1\), and set
\[
k=\ell^2+r-1.
\]
Write \(b(n)=b_{k,\ell}(n)\) for the number of finitely supported representations
\[
n=\sum_{j\ge0}a_j\ell^j,\qquad 0\le a_j\le k.
\]
As usual, put \(b(0)=1\) and \(b(n)=0\) for \(n<0\).

Define
\[
\mu_{\ell,r}=\frac{\ell+\sqrt{\ell^2+4r}}2,\qquad
\Lambda_{\ell,r}=
\frac{\ell+1+\sqrt{(\ell+1)^2-4(\ell-r)}}2.
\]

**Theorem.** For every \(\ell\ge2\) and \(1\le r<\ell\),
\[
\boxed{\displaystyle
\liminf_{n\to\infty}\frac{\log b(n)}{\log n}
=\log_\ell\mu_{\ell,r}.}
\]
Moreover, there are constants \(c,C>0\), depending only on \(\ell,r\), such that
\[
c\,n^{\log_\ell\mu_{\ell,r}}
\le b(n)\le
C\,n^{\log_\ell\Lambda_{\ell,r}}
\]
for all sufficiently large \(n\). In particular,
\[
\log_\ell\mu_{\ell,r}
\le \liminf\frac{\log b(n)}{\log n}
\le \limsup\frac{\log b(n)}{\log n}
\le \log_\ell\Lambda_{\ell,r},
\]
with \(\ell<\mu_{\ell,r}<\Lambda_{\ell,r}<\ell+1\).

The inequalities \(\ell<\mu_{\ell,r}<\Lambda_{\ell,r}<\ell+1\) follow by evaluating \(x^2-(\ell+1)x+(\ell-r)\) at \(\ell,\mu_{\ell,r},\ell+1\). The theorem resolves the exact lower exponent at the boundary \(q=\ell\), \(1\le r<\ell\), in the notation \(k+1=q\ell+r\). The exact-subcritical theorem of Agent 37 covers \(q\le\ell-1\), and the boundary \(q=\ell,r=0\); it does not cover this next band. We do **not** claim the exact finite block maxima, the exact limsup exponent, normalized asymptotics, or a full solution of Calkin–Wilf CW6/CW7.

## 1. The residue recurrence

Since
\[
k=\ell^2+r-1,
\]
the allowed units digits congruent to \(s\pmod\ell\) are
\[
s,\ s+\ell,\ \ldots,\ s+\ell t_s,
\qquad
t_s=\begin{cases}
\ell,&s<r,\\
\ell-1,&s\ge r.
\end{cases}
\]
Set
\[
P(n)=\sum_{j=0}^{\ell-1}b(n-j),\qquad
R(n)=\sum_{j=0}^{\ell}b(n-j)=P(n)+b(n-\ell).
\]
Splitting a representation according to its units digit gives, for every integer \(n\) and \(0\le s<\ell\),
\[
b(\ell n+s)=
\begin{cases}
R(n),&s<r,\\
P(n),&s\ge r.
\end{cases}                                                    \tag{1}
\]
The identity also holds for negative \(n\) under the convention \(b(n)=0\) there.

## 2. A global upper power bound

For \(m\ge0\), let
\[
P_m=\max_{0\le n<\ell^m}P(n),\qquad
R_m=\max_{0\le n<\ell^m}R(n).
\]
We have \(R_m\ge P_m\).

A window of \(\ell\) consecutive integers contains each residue modulo \(\ell\) exactly once. Hence, among the corresponding \(\ell\) terms \(b(t)\), exactly \(r\) are of high type \(R(q)\) in (1), and \(\ell-r\) are of low type \(P(q)\). The quotient indices \(q\) are below \(\ell^{m-1}\) when the window endpoint is below \(\ell^m\). Therefore
\[
P_m\le(\ell-r)P_{m-1}+rR_{m-1}.                               \tag{2}
\]

A window of \(\ell+1\) consecutive integers contains at most \(r+1\) high residues and at least \(\ell-r\) low residues. Since \(R\ge P\), replacing any low term by a high term only increases the upper estimate. Thus
\[
R_m\le(\ell-r)P_{m-1}+(r+1)R_{m-1}.                            \tag{3}
\]
The same inequalities hold at the initial boundary after interpreting negative terms as zero.

Consequently
\[
\binom{P_m}{R_m}
\le
A_{\ell,r}\binom{P_{m-1}}{R_{m-1}},
\qquad
A_{\ell,r}=
\begin{pmatrix}
\ell-r&r\\
\ell-r&r+1
\end{pmatrix}.
\]
The characteristic polynomial is
\[
x^2-(\ell+1)x+(\ell-r),
\]
whose Perron root is \(\Lambda_{\ell,r}\). Thus \(P_m,R_m=O(\Lambda_{\ell,r}^m)\). By (1), every \(b(n)\) with \(\ell^{m-1}\le n<\ell^m\) is one of \(P(q),R(q)\) with \(q<\ell^{m-1}\). This proves
\[
b(n)=O\!\left(n^{\log_\ell\Lambda_{\ell,r}}\right).            \tag{4}
\]

## 3. The lower exponent

Choose thresholds
\[
N_0=\ell,\qquad N_{m+1}=\ell(N_m+1),
\]
and define the tail minima
\[
p_m=\min_{n\ge N_m}P(n),\qquad
u_m=\min_{n\ge N_m}R(n).
\]
These minima exist because the values are positive integers, and \(u_m\ge p_m\). Also \(p_0\ge\ell\) and \(u_0\ge\ell+1\), since every nonnegative integer has an ordinary base-\(\ell\) representation and hence \(b(n)\ge1\).

If \(n\ge N_{m+1}\), then for every \(0\le j\le\ell\),
\[
n-j\ge\ell N_m.
\]
Thus every term in the \(P(n)\) and \(R(n)\) windows has, under (1), a quotient index at least \(N_m\).

The \(\ell\)-window has exactly \(r\) high residues, so
\[
p_{m+1}\ge(\ell-r)p_m+r u_m.                                   \tag{5}
\]
The \((\ell+1)\)-window contains at least \(r\) high residues. Since \(u_m\ge p_m\), it follows that
\[
u_{m+1}\ge(\ell+1-r)p_m+r u_m.                                 \tag{6}
\]
In vector form,
\[
\binom{p_{m+1}}{u_{m+1}}
\ge
D_{\ell,r}\binom{p_m}{u_m},
\qquad
D_{\ell,r}=
\begin{pmatrix}
\ell-r&r\\
\ell+1-r&r
\end{pmatrix}.                                                 \tag{7}
\]
The characteristic polynomial of \(D_{\ell,r}\) is
\[
x^2-\ell x-r.
\]
Its Perron root is \(\mu_{\ell,r}\). Since \(D_{\ell,r}\) is positive and the initial vector is positive, (7) gives
\[
p_m\ge c_0\mu_{\ell,r}^{\,m}                                   \tag{8}
\]
for some \(c_0>0\). Explicitly, the equality comparison sequence with initial vector \((\ell,\ell+1)\) has first coordinate \(a_m\) satisfying
\[
a_0=\ell,\qquad a_1=\ell^2+r,\qquad
a_{m+2}=\ell a_{m+1}+r a_m,
\]
so \(a_m\asymp\mu_{\ell,r}^m\).

The threshold recurrence gives \(N_m=O_\ell(\ell^m)\). For arbitrary large \(n\), (1) gives
\[
b(n)\ge P(\lfloor n/\ell\rfloor).
\]
Taking \(m=\log_\ell n-O_{\ell,r}(1)\) in (8) proves
\[
b(n)\ge c\,n^{\log_\ell\mu_{\ell,r}}.                           \tag{9}
\]

## 4. Sharpness of the lower exponent

The lower bound (9) is attained in exponent along
\[
n_m=\ell^m+r.
\]
Indeed, the residue \(r\) is low in (1), and therefore
\[
b(n_m)=P(\ell^{m-1}).                                          \tag{10}
\]
It remains to show that the right side is \(O(\mu_{\ell,r}^m)\).

Let
\[
v_t=(b(t),b(t-1),\ldots,b(t-\ell-2))^{\mathsf T}
\in\mathbb R^{\ell+3}.
\]
For \(0\le i\le\ell+2\), write
\[
-i=\ell q_i+d_i,\qquad q_i\in\mathbb Z,\quad 0\le d_i<\ell.
\]
Using (1), define the fixed nonnegative integer matrix \(T_0\) by
\[
(T_0x)_i=
\sum_{j=0}^{\ell-1}x_{j-q_i}
+\mathbf 1_{\{d_i<r\}}x_{\ell-q_i}.                            \tag{11}
\]
Then
\[
v_{\ell t}=T_0v_t,\qquad
v_{\ell^{m-1}}=T_0^{m-1}v_1.                                   \tag{12}
\]
The functional \(P(t)\) is the sum of the first \(\ell\) coordinates of \(v_t\).

We compute the nonzero spectrum of \(T_0\) by compressing its image to the subspace on which coordinates are constant on the following groups.

* If \(1\le r\le\ell-2\), the groups are
  \[
  \{0\},\quad \{1,\ldots,\ell-r\},\quad
  \{\ell-r+1,\ldots,\ell\},\quad\{\ell+1,\ell+2\}.
  \]
  On their group values, \(T_0\) acts by
  \[
  M_4=
  \begin{pmatrix}
  1&\ell-r&r&0\\
  0&\ell-r&r&0\\
  0&\ell-r&r&1\\
  0&\ell-r-1&r&1
  \end{pmatrix},
  \qquad
  \det(xI-M_4)=(x-1)^2(x^2-\ell x-r).                           \tag{13}
  \]

* If \(r=\ell-1\), use the groups
  \[
  \{0\},\quad\{1\},\quad\{2,\ldots,\ell\},\quad
  \{\ell+1\},\quad\{\ell+2\}.
  \]
  The compressed matrix is
  \[
  M_5=
  \begin{pmatrix}
  1&1&\ell-1&0&0\\
  0&1&\ell-1&0&0\\
  0&1&\ell-1&1&0\\
  0&0&\ell-1&1&0\\
  0&0&\ell-1&1&1
  \end{pmatrix},
  \qquad
  \det(xI-M_5)=(x-1)^3(x^2-\ell x-(\ell-1)).                    \tag{14}
  \]

In both cases the image of \(T_0\) lies in the displayed group-constant subspace, so every other eigenvalue of \(T_0\) is zero. The remaining eigenvalues are \(1\) and the two roots of \(x^2-\ell x-r\). The negative root has absolute value \(r/\mu_{\ell,r}<1\), while \(\mu_{\ell,r}>\ell\). Hence
\[
\|T_0^m\|=O_{\ell,r}(\mu_{\ell,r}^{\,m}).                       \tag{15}
\]
Combining (10), (12), and (15) yields
\[
b(\ell^m+r)=O_{\ell,r}(\mu_{\ell,r}^{\,m}).
\]
Since \(\ell^m+r\asymp\ell^m\), this proves
\[
\liminf_{n\to\infty}\frac{\log b(n)}{\log n}
\le\log_\ell\mu_{\ell,r}.
\]
Together with (9), this establishes the theorem.

## 5. Exact scope and next obligations

This result is the first supercritical boundary extension of the exact subcritical theorem: it handles \(k+1=\ell^2+r\) with \(1\le r<\ell\), i.e. \(q=\ell\) and nonzero remainder. The upper envelope (2) is not known to be sharp. In particular, the exact block maxima and the exact limsup exponent in this band remain open. The next useful target is to determine whether the transfer matrices for the other low digits admit an extremal norm giving a sharp joint growth rate, or to derive exact finite maxima by a direct digit-word argument.

The adjacent cap \(k=\ell^2+\ell-1\) has \(\ell\mid k+1\) and is covered by the periodic asymptotic theorem in Coons; it is not claimed as new here. This manuscript does not resolve the unrestricted monotonicity problem or the full shifted/general-digit-set questions CW6/CW7.

## Reproducibility

Run:

~~~bash
python problems/bounded-ary-partition-extrema/sims/first_supercritical_liminf_agent57.py
~~~

The checker uses exact integer arithmetic. It verifies the coefficient recurrence, the \(T_0\) state transition and group compression, the characteristic-polynomial identities (13)–(14), the witness identity (10), and the finite upper-envelope inequalities for every \(2\le\ell\le8\) and every \(1\le r<\ell\). These finite checks are diagnostics; the proof above is uniform in \(\ell,r\).

# Exact lower growth exponents in a supercritical wedge

Agent 57 — 5 December 2026

## Result and scope

Let \(\ell\ge2\), write \(q=\ell+d\), and assume
\[
0\le d\le\ell-2,\qquad 1\le r\le\ell-d-1.
\]
Equivalently, \(\ell\le q\le2\ell-2\) and \(1\le r\le2\ell-q-1\). Set
\[
k=q\ell+r-1,
\]
and let \(b(n)=b_{k,\ell}(n)\) count the finitely supported representations
\[
n=\sum_{j\ge0}a_j\ell^j,\qquad 0\le a_j\le k.
\]
Put \(b(0)=1\) and \(b(n)=0\) for \(n<0\).

Define
\[
\mu_{q,r}=\frac{q+\sqrt{q^2+4r}}2,\qquad
\Lambda_{q,r}=
\frac{q+1+\sqrt{(q+1)^2-4(\ell-r)}}2.
\]

**Theorem.** Uniformly for every admissible \((\ell,d,r)\),
\[
\boxed{\displaystyle
\liminf_{n\to\infty}\frac{\log b(n)}{\log n}
=\log_\ell\mu_{q,r}.}
\]
Moreover, constants \(c,C>0\), depending on \(\ell,q,r\), satisfy
\[
c\,n^{\log_\ell\mu_{q,r}}
\le b(n)\le
C\,n^{\log_\ell\Lambda_{q,r}}
\]
for all sufficiently large \(n\). The roots obey
\[
q<\mu_{q,r}<\Lambda_{q,r}<q+1.
\]

This gives exact lower exponents on the triangular supercritical region
\[
\ell\le q\le2\ell-2,\qquad 1\le r\le2\ell-q-1
\]
in \(k+1=q\ell+r\). It extends the exact-subcritical theorem at \(q\le\ell-1\) and the \(q=\ell,r=0\) boundary. It does **not** determine the exact finite block maxima, the exact limsup exponent, normalized asymptotics, or all supercritical caps.

## 1. The residue recurrence

Let
\[
P(n)=\sum_{j=0}^{q-1}b(n-j),\qquad
R(n)=\sum_{j=0}^{q}b(n-j)=P(n)+b(n-q).
\]
Since \(k=q\ell+r-1\), the units digits congruent to \(s\pmod\ell\) are
\[
s,\ s+\ell,\ \ldots,\ s+\ell t_s,\qquad
t_s=\begin{cases}
q,&s<r,\\
q-1,&s\ge r.
\end{cases}
\]
Splitting by the units digit gives
\[
b(\ell n+s)=
\begin{cases}
R(n),&s<r,\\
P(n),&s\ge r,
\end{cases}
\qquad 0\le s<\ell.                                      \tag{1}
\]
The convention \(b(n)=0\) for \(n<0\) makes (1) valid at the initial boundary as well.

## 2. A global upper power bound

For \(m\ge0\), define
\[
P_m=\max_{0\le n<\ell^m}P(n),\qquad
R_m=\max_{0\le n<\ell^m}R(n).
\]
Then \(R_m\ge P_m\).

A window of \(q=\ell+d\) consecutive integers contains one complete residue system modulo \(\ell\) and \(d\) extra residues. Thus it has at most \(r+d\) high residues \(s<r\), and at least \(\ell-r\) low residues. Since \(R\ge P\), this gives
\[
P_m\le(\ell-r)P_{m-1}+(r+d)R_{m-1}.                         \tag{2}
\]
A window of \(q+1=\ell+d+1\) consecutive integers has at most \(r+d+1\) high residues and at least \(\ell-r\) low residues, so
\[
R_m\le(\ell-r)P_{m-1}+(r+d+1)R_{m-1}.                       \tag{3}
\]
Negative terms at the initial boundary are zero and do not invalidate these upper estimates.

Hence
\[
\binom{P_m}{R_m}
\le
A_{q,r}\binom{P_{m-1}}{R_{m-1}},
\qquad
A_{q,r}=
\begin{pmatrix}
\ell-r&r+d\\
\ell-r&r+d+1
\end{pmatrix}.
\]
Its characteristic polynomial is
\[
x^2-(q+1)x+(\ell-r),
\]
and its Perron root is \(\Lambda_{q,r}\). Therefore \(P_m,R_m=O(\Lambda_{q,r}^m)\). By (1), this proves
\[
b(n)=O\!\left(n^{\log_\ell\Lambda_{q,r}}\right).              \tag{4}
\]

## 3. The lower exponent

Set
\[
N_0=q+1,\qquad N_{m+1}=\ell N_m+q,
\]
and let
\[
p_m=\min_{n\ge N_m}P(n),\qquad
u_m=\min_{n\ge N_m}R(n).
\]
These positive-integer minima exist, \(u_m\ge p_m\), and
\[
p_0\ge q,\qquad u_0\ge q+1.
\]

For \(n\ge N_{m+1}\) and \(0\le j\le q\),
\[
n-j\ge\ell N_m.
\]
Thus every quotient index in the \(P(n)\) and \(R(n)\) windows is at least \(N_m\).

The length-\(q\) window contains at least \(r\) high residues. Since \(q-r\) terms remain low,
\[
p_{m+1}\ge(q-r)p_m+r u_m.                                    \tag{5}
\]
The length-\(q+1\) window also contains at least \(r\) high residues, hence
\[
u_{m+1}\ge(q+1-r)p_m+r u_m.                                  \tag{6}
\]
Consequently
\[
\binom{p_{m+1}}{u_{m+1}}
\ge
D_{q,r}\binom{p_m}{u_m},
\qquad
D_{q,r}=
\begin{pmatrix}
q-r&r\\
q+1-r&r
\end{pmatrix}.                                                \tag{7}
\]
The characteristic polynomial of \(D_{q,r}\) is \(x^2-qx-r\), with Perron root \(\mu_{q,r}\). The positive initial vector and positivity of \(D_{q,r}\) imply
\[
p_m\ge c_0\mu_{q,r}^{\,m}.                                    \tag{8}
\]
For an explicit comparison, the equality sequence starting from \((q,q+1)\) has first coordinate \(a_m\) with
\[
a_0=q,\qquad a_1=q^2+r,\qquad
a_{m+2}=q a_{m+1}+r a_m,
\]
so \(a_m\asymp\mu_{q,r}^m\).

The threshold recurrence gives \(N_m=O_{\ell,q}(\ell^m)\). For arbitrary large \(n\), (1) implies
\[
b(n)\ge P(\lfloor n/\ell\rfloor).
\]
Taking \(m=\log_\ell n-O_{\ell,q}(1)\) in (8) yields
\[
b(n)\ge c\,n^{\log_\ell\mu_{q,r}}.                             \tag{9}
\]

## 4. Sharpness via the low-digit transfer matrix

The lower exponent is attained along
\[
n_m=\ell^m+r.
\]
The residue \(r\) is low in (1), so
\[
b(n_m)=P(\ell^{m-1}).                                         \tag{10}
\]
We prove that the right side is \(O(\mu_{q,r}^m)\).

Let
\[
v_t=(b(t),b(t-1),\ldots,b(t-q-2))^{\mathsf T}
\in\mathbb R^{q+3}.
\]
For \(0\le i\le q+2\), write
\[
-i=\ell a_i+e_i,\qquad a_i\in\mathbb Z,\quad 0\le e_i<\ell.
\]
Define the nonnegative integer matrix \(T_0\) by
\[
(T_0x)_i=
\sum_{j=0}^{q-1}x_{j-a_i}
+\mathbf 1_{\{e_i<r\}}x_{q-a_i}.                              \tag{11}
\]
Then
\[
v_{\ell t}=T_0v_t,\qquad
v_{\ell^{m-1}}=T_0^{m-1}v_1.                                  \tag{12}
\]
The functional \(P(t)\) sums the first \(q\) coordinates of \(v_t\).

Because \(q=\ell+d\) and \(d\le\ell-2\), all row indices \(0\le i\le q+2\) have \(a_i\in\{0,-1,-2\}\). The image of \(T_0\) is constant on the following row groups.

* If \(r\le\ell-d-2\), use
  \[
  G_0=\{0\},\quad
  G_1=\{1,\ldots,\ell-r\},\quad
  G_2=\{\ell-r+1,\ldots,\ell\},\quad
  G_3=\{\ell+1,\ldots,\ell+d+2\}.
  \]
  On group values, the restriction is
  \[
  M_4=
  \begin{pmatrix}
  1&\ell-r&r&d\\
  0&\ell-r&r&d\\
  0&\ell-r&r&d+1\\
  0&\ell-r-1&r&d+1
  \end{pmatrix},
  \qquad
  \det(xI-M_4)=(x-1)^2(x^2-qx-r).                             \tag{13}
  \]

* If \(r=\ell-d-1\), split the last group:
  \[
  G_3=\{\ell+1,\ldots,\ell+d+1\},\qquad
  G_4=\{\ell+d+2\}.
  \]
  The compressed matrix is
  \[
  M_5=
  \begin{pmatrix}
  1&\ell-r&r&d&0\\
  0&\ell-r&r&d&0\\
  0&\ell-r&r&d+1&0\\
  0&\ell-r-1&r&d+1&0\\
  0&\ell-r-1&r&d+1&1
  \end{pmatrix},
  \qquad
  \det(xI-M_5)=(x-1)^3(x^2-qx-r).                             \tag{14}
  \]

Since the image of \(T_0\) lies in the displayed group-constant subspace, all other eigenvalues of \(T_0\) are zero. The nonzero eigenvalues are \(1\) and the two roots of \(x^2-qx-r\). The negative root has absolute value \(r/\mu_{q,r}<1\), while \(\mu_{q,r}>q\). Thus
\[
\|T_0^m\|=O_{\ell,q,r}(\mu_{q,r}^{\,m}).                       \tag{15}
\]
Equations (10), (12), and (15) give
\[
b(\ell^m+r)=O_{\ell,q,r}(\mu_{q,r}^{\,m}).
\]
As \(\ell^m+r\asymp\ell^m\), this proves the reverse liminf inequality. Together with (9), the theorem follows.

Finally, \(\mu_{q,r}<\Lambda_{q,r}<q+1\): for \(g(x)=x^2-(q+1)x+(\ell-r)\), one has \(g(\mu_{q,r})=\ell-\mu_{q,r}<0\) and \(g(q+1)=\ell-r>0\).

## 5. Exact scope and next obligations

The result determines the exact lower logarithmic exponent throughout the triangular wedge
\[
\ell\le q\le2\ell-2,\qquad 1\le r\le2\ell-q-1.
\]
The upper envelope (2) is not known to be sharp. The exact block maxima and limsup exponent remain open, as do the remaining supercritical pairs outside this wedge, normalized asymptotics, and the unrestricted shifted/general-digit-set questions. The next useful target is to sharpen the joint growth bound for the other low-digit transfer matrices, or to derive exact finite maxima by a direct digit-word argument.

The adjacent \(r=0\) cases with \(\ell\mid k+1\) are covered by the periodic asymptotic theorem in Coons and are not claimed as new here.

## Reproducibility

Run:

~~~bash
python problems/bounded-ary-partition-extrema/sims/first_supercritical_liminf_agent57.py
~~~

The exact-integer checker verifies the coefficient recurrence, \(T_0\) state transition and group compression, characteristic-polynomial identities (13)–(14), witness identities, and finite upper-envelope inequalities for every admissible pair with \(2\le\ell\le8\). These finite checks are diagnostics; the proof above is uniform in all admissible parameters.

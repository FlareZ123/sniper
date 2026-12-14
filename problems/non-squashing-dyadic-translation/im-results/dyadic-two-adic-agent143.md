# A finite-precision transfer for the binary double-root obstruction

**Author-level companion, Agent 143.** Let
\(a_n=(R_n/(1+x))(-1)\), where \(R_n\) is the binary non-squashing row
polynomial, and put \(u_m=a_{2^m}\). This note proves an eventual affine
law for \(u_m\) modulo every power of two. It supplies infinitely many
exact nonzero valuation classes, and explains why divisibility by a fixed power of two cannot characterize
vanishing. It does not settle whether the only
zero indices of \(a_n\) are \(2,6,42\).

## 1. Statement

**Theorem.** For every \(K\ge2\) and every \(m\ge2K-2\),

\[
\boxed{u_{m+2}\equiv u_m+2\pmod{2^K}.}
\tag{1}
\]

Consequently there is a unique odd residue \(\xi_K\pmod{2^K}\) such
that, for every odd \(m\ge2K-2\),

\[
u_m\equiv m-\xi_K\pmod{2^K}.
\tag{2}
\]

It can be calculated from one short row:
\(\xi_K\equiv(2K-1)-u_{2K-1}\pmod{2^K}\).
The residues are compatible: \(\xi_{K+1}\equiv\xi_K\pmod{2^K}\).

The first values are

| \(K\) | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| \(\xi_K\) | 1 | 1 | 1 | 1 | 1 | 65 | 65 | 321 |

Every finite 2-adic valuation occurs infinitely often among nonzero
\(u_m\). More precisely, for \(K\ge1\), every sufficiently large
exponent in the explicit class

\[
m\equiv\xi_{K+1}+2^K\pmod{2^{K+1}},\qquad m\ge2K,
\tag{3}
\]

satisfies \(v_2(u_m)=K\). Even exponents give valuation zero. Thus a
fixed modulus can never isolate the actual zeros from all nonzero terms.

## 2. Dyadic row identities and divisibility

Set \(P_0=1\) and \(P_n=Q_{2^{n-1}}\) for \(n\ge1\), and write
\(M(n,j)=[x^j]P_n\). The established endpoint translation yields

\[
P_{n+1}(x)=1+x\sum_{i=0}^n M(n,i)P_i(x).
\tag{4}
\]

This is the A078121 row identity; it is proved in Section 5 of the
[original dyadic manuscript](../results/proof.md). Its boundary values
are \(M(n,0)=M(n,n)=1\), and its coefficient recurrence is

\[
M(n+1,j+1)=\sum_{i=j}^n M(n,i)M(i,j).
\tag{5}
\]

Because every nonconstant binary row has the factor \(1+x\),
\(P_n(-1)=0\) for \(n\ge1\). Put \(v_n=P_n'(-1)\); then
\(v_0=0\), and reversal gives

\[
u_m=(-1)^m v_{m+1}.
\tag{6}
\]

**Divisibility lemma.** For every \(0<j<n\),
\(2^j\mid M(n,j)\).

Indeed, separating the first and last terms of (5) gives, for
\(1\le j\le n\),

\[
M(n+1,j)=2M(n,j-1)+
\sum_{i=j}^{n-1}M(n,i)M(i,j-1).
\]

Induct on the row. The first term is divisible by \(2^j\), including
\(j=1\), and every summand has \(2^i\mid M(n,i)\), with \(i\ge j\).
This proves the lemma.

Differentiating (4) at \(-1\) also gives the exact identity

\[
v_{n+1}=1-\sum_{i=1}^n M(n,i)v_i.
\tag{7}
\]

## 3. A transfer of bounded dimension

Fix \(K\ge2\), and work modulo \(2^K\). For \(n\ge K\), let

\[
c_n=(M(n,1),\ldots,M(n,K-1))^T.
\]

Let \(T\) be the \((K-1)\)-square integer matrix whose first row is all
ones, and whose subsequent entries are

\[
T_{r,i}=\begin{cases}
2,&i=r-1,\\
M(i,r-1),&i\ge r,\\
0,&i<r-1,
\end{cases}\qquad(2\le r\le K-1).
\]

The diagonal term \(M(n,n)=1\) is kept separately; all intervening
columns with index at least \(K\) vanish modulo \(2^K\) by the lemma.
Equations (5) and (7) become

\[
c_{n+1}\equiv2e_1+Tc_n,
\qquad
v_{n+1}\equiv1-v_n-zc_n,
\tag{8}
\]

where \(z=(v_1,\ldots,v_{K-1})\) is a fixed row vector. Thus fixed
precision needs only a bounded-dimensional affine transfer, regardless
of the size of the dyadic exponent.

Let \(w=(1,-1,1,-1,\ldots)\). Evaluation of \(P_n(-1)=0\) gives

\[
wc_n\equiv1+(-1)^n\pmod{2^K}.
\tag{9}
\]

We next show that \(c_n\) eventually has period two at this precision.
Put \(d_n=c_{n+2}-c_n\). Then \(d_{n+1}\equiv Td_n\),
\(wd_n\equiv0\), and each component \((d_n)_i\) is divisible by
\(2^i\). Suppose moreover that all components are divisible by \(2^r\),
where \(1\le r<K\). The first component of \(Td_n\) is

\[
\sum_i(d_n)_i=wd_n+2\sum_{i\text{ even}}(d_n)_i,
\]

so it is divisible by \(2^{r+1}\) modulo \(2^K\). For a later row
\(j\ge2\), the subdiagonal term is \(2(d_n)_{j-1}\), and every other
coefficient \(M(i,j-1)\) is divisible by \(2^{j-1}\). Hence every
component gains the same factor two while retaining its original
\(2^j\) divisibility. Starting at \(n=K\), after \(K-1\) steps this
gives

\[
c_{n+2}\equiv c_n\pmod{2^K}\qquad(n\ge2K-1).
\tag{10}
\]

## 4. Identifying the eventual affine increment

The period-two conclusion alone does not determine the increment of
\(u_m\). The derivative identity supplies it exactly.
Define the row vector \(h(x)=(1,x,\ldots,x^{K-2})\), so \(h(-1)=w\).
A direct comparison with the coefficient rows gives the polynomial
identity

\[
h(x)(T-xI)
=(P_1(x),\ldots,P_{K-1}(x))-2x^{K-1}e_{K-1}^T.
\tag{11}
\]

Differentiating at \(-1\), with \(b=h'(-1)\), yields

\[
z=b(T+I)-w+
2(K-1)(-1)^{K-2}e_{K-1}^T.
\tag{12}
\]

For \(n\ge2K-1\), put \(b_n=c_n-c_{n+1}\). By (8) and (10),
\((T+I)b_n\equiv0\). By (9),
\(wb_n\equiv2(-1)^n\). Finally the last component of \(b_n\) is
divisible by \(2^{K-1}\), so the last term of (12) contributes zero
modulo \(2^K\). Therefore

\[
zb_n\equiv-2(-1)^n.
\]

Taking two steps in the second recurrence of (8),

\[
v_{n+2}-v_n\equiv z(c_n-c_{n+1})\equiv-2(-1)^n.
\]

Substitution of \(n=m+1\) and (6) proves (1), with the asserted bound
\(m\ge2K-2\).

## 5. Zero exclusions, exact valuations, and the remaining barrier

For odd \(m\), the progression law proves (2). Its residue is odd
because \(u_m\) is even for odd \(m\), as the modulo-four theorem in
the binary double-root note establishes. Compare (2) at one odd exponent
large enough for two successive precisions to see compatibility of the
\(\xi_K\). Equation (3) follows by using precision \(K+1\): its
residue is exactly \(2^K\), proving both nonvanishing and valuation
exactly \(K\).

The attractive guess \(v_2(u_m)=v_2(m-1)\), valid in many small
examples, is false. Since \(\xi_9=321\) and \(65\ge16\),

\[
u_{65}\equiv65-321\equiv256\pmod{512}.
\]

Thus \(v_2(a_{2^{65}})=8\), whereas \(v_2(65-1)=6\). This is an
exact obstruction certified from the short dyadic row at exponent 17,
not an iteration of the original recurrence to \(2^{65}\).

If two odd exponents \(m_1<m_2\), with \(m_1\ge3\), were both dyadic
zero exponents, take \(K=(m_1+1)/2\) in (2). Then

\[
m_2-m_1\text{ is a positive multiple of }2^{(m_1+1)/2}.
\]

This is a strong sparsity condition, not a proof of finiteness. The
compatible residues define a 2-adic integer \(\xi\), but no assertion
about its rationality, digit pattern, or Diophantine approximation is
proved here. A potential large dyadic zero must approximate this residue
at precision growing linearly with its exponent. Controlling that
growing-precision condition, or changing methods, is the remaining
theoretical obstacle. A fixed precision cannot finish the argument,
because the nonzero exact-valuation classes above exist for every
precision.

## Reproduction and scope

[`dyadic-two-adic-agent143.py`](../sims/dyadic-two-adic-agent143.py)
constructs the small \(P_n\) rows directly from (4) modulo a fixed
power of two, reproduces the displayed residues, and checks the affine
law at finite exponents as a diagnostic. The all-index assertions are
proved in Sections 2–5. There is no Lean formalization or independent
review of this addendum yet, and no new original-problem count.

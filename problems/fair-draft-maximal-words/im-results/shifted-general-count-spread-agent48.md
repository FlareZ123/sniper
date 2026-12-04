# Uniform count spread for shifted complete-graph drafts

Agent 48, 4 December 2026. **New companion theorem; independent persistent
review and external priority assessment remain separate. No original-problem
count.** The mathematical derivation below was reconstructed by two assistants
within the same Agent48 invocation; this is not an additional persistent review.

Use the common strict score multiset
\(m+\beta,m-1+\beta,\ldots,1+\beta\), with \(\beta\ge-1\),
and the complete comparison graph \(K_n\). A universal word is EFX for every
profile of rankings of those scores. Write \(L_\beta(n)\) for its maximum
possible length.

## Theorem

For every integer \(n\ge4\), every real \(\beta\ge-1\), and every universal
word of length \(m>n\), its largest and smallest bundle counts satisfy

\[
\boxed{B-p\le4.}
\tag{1}
\]

Consequently, for every \(n\ge4\) and \(\beta\ge-1\),

\[
\boxed{\displaystyle
L_\beta(n)\le
n\left\lfloor\frac{2n-1+2\beta}{n-2}\right\rfloor+4(n-1).}
\tag{2}
\]

In particular,

\[
L_\beta(n)\le
\frac{2n}{n-2}\beta+6n-1+\frac6{n-2},
\qquad
\limsup_{\beta\to\infty}\frac{L_\beta(n)}\beta
\le\frac{2n}{n-2}.
\tag{3}
\]

These are universal analytic bounds, with no enumeration or computational
premise. They do not assert that the leading coefficient in (3) is optimal.
For \(n=3\), the separate one-sided inversion argument in
`shifted-k3-bounded-count-spread-agent48.md` gives count spread at most five and
\(L_\beta(3)\le6\beta+25\).

## 1. Inputs and exact reverse quantities

The count and terminal estimates proved in `shifted-length-agent48.md`,
Section2, give, for \(m>n\ge3\),

\[
b_i\ge1,\qquad
B\le p+\left\lceil\frac p{n-2}\right\rceil,
\qquad
(n-2)p\le2n-1+2\beta.
\tag{4}
\]

Read the word in reverse. The score at reverse position \(t\) is
\(t+\beta\). Let \(r_i\) be the first reverse position occupied by \(i\),
and put

\[
S_i=\sum_{\text{reverse positions }t\text{ of }i}(t+\beta).
\]

Let \(I_{ij}\) count ordered pairs consisting of an \(i\)-turn before a
\(j\)-turn in reverse order, and define
\(J_{ij}=I_{ij}-I_{ji}\). Thus
\(I_{ij}+I_{ji}=b_i b_j\), and direct counting of earlier turns gives

\[
S_i=\beta b_i+\frac{b_i(b_i+1)}2+\sum_{j\ne i}I_{ji}
=\left(\beta+\frac{m+1}2\right)b_i
-\frac12\sum_{j\ne i}J_{ij}.
\tag{5}
\]

For each ordered pair \(i,j\), let \(u_{ij}\) be its exact nonnegative
reverse rise, and let \(L_{ij}\) be its total lift charge, the sum of
\(u_{ij}\) immediately before every turn of an agent outside \(\{i,j\}\).
If the reverse prefix has counts \(N_i,N_j\), the recurrence implies

\[
u_{ij}\ge N_j-N_i-1.
\tag{6}
\]

This holds even before both agents have appeared. The first target turn is
deleted, every further target turn increases the rise by one, and an own
turn decreases it by at most one; the rise starts at zero and is truncated
below by zero.

Summing (6) at all third-agent turns yields

\[
L_{ij}\ge
\sum_{k\ne i,j}(I_{jk}-I_{ik})-(m-b_i-b_j).
\tag{7}
\]

The exact shifted defect and universality give

\[
\delta^\beta_{ij}=S_j-S_i-(\beta+r_j)+L_{ij}\le0.
\tag{8}
\]

All agents outside the chosen pair are included in (7); no restriction of
the complete comparison problem to a three-agent subword is being made.

## 2. A row identity that retains every other agent

Define the quadratic polynomial and antisymmetric errors

\[
F(x)=\left(\beta+m+\frac12\right)x-\frac{x^2}{2},
\qquad
E_{ij}=J_{ij}+F(b_j)-F(b_i).
\]

Substituting (7) into (8), using (5) or
\(I_{ij}+I_{ji}=b_i b_j\), gives

\[
E_{ij}\le\beta+r_j+m-b_i-b_j.
\tag{9}
\]

For clarity, the cancellation behind (9) is exactly

\[
S_j-S_i+\sum_{k\ne i,j}(I_{jk}-I_{ik})
=J_{ij}+F(b_j)-F(b_i).
\]

Write \(e_i=\sum_{j\ne i}E_{ij}\). Since \(E_{ji}=-E_{ij}\), (5)
becomes

\[
2S_i=2\left(\beta+\frac{m+1}2\right)b_i
-nF(b_i)+\sum_{k=1}^nF(b_k)-e_i.
\tag{10}
\]

Choose \(i\) of minimum count \(p\), and \(j\) of maximum count \(B\).
Put \(D=B-p\) and

\[
C=(n-2)\beta+(n-1)m+\frac{n-2}{2}-\frac n2(p+B).
\tag{11}
\]

Subtracting (10) for \(i,j\) gives the exact identity

\[
DC=-2(S_j-S_i)+e_i-e_j.
\tag{12}
\]

Because all other counts are at least \(p\),
\(p+B\le m-(n-2)p\), and hence

\[
C\ge(n-2)\left(\beta+\frac m2+\frac{np}{2}+\frac12\right)>0.
\tag{13}
\]

The positivity includes the boundary \(\beta=-1\).

## 3. One-sided error bound

The nonnegative lift charge in (8) for the opposite arc gives

\[
S_j-S_i\ge-\beta-r_i.
\tag{14}
\]

Use antisymmetry to write

\[
e_i-e_j=2E_{ij}+
\sum_{k\ne i,j}(E_{ik}+E_{kj}).
\]

Applying (9) separately to these terms, and then (14) in (12), gives

\[
DC\le
2n\beta+2r_i+n r_j+\sum_{k\ne i,j}r_k
+2(n-2)m-(n-2)(p+B).
\tag{15}
\]

Each agent must fit all its occurrences at or after its first reverse
appearance, so \(r_k\le m-b_k+1\). Therefore

\[
2r_i+n r_j+\sum_{k\ne i,j}r_k
\le(2n-1)m-p-(n-1)B+2n.
\]

Thus (15) simplifies to the explicit necessary inequality

\[
DC\le
2n\beta+(4n-5)m-(n-1)p-(2n-3)B+2n=:N.
\tag{16}
\]

This estimate is also valid for \(n=3\); its specialization is precisely
the one-sided bound used in the three-agent argument.

## 4. Count spread at most four

A direct calculation from (11) and (16) gives

\[
\begin{aligned}
5C-N={}&(3n-10)\beta+n m
-\left(\frac{3n}{2}+1\right)p
-\left(\frac n2+3\right)B+\frac{n-10}{2}.
\end{aligned}
\tag{17}
\]

Since \(m\ge B+(n-1)p\), this is at least

\[
(3n-10)\beta+
\left(n^2-\frac{5n}{2}-1\right)p
+\left(\frac n2-3\right)B+\frac{n-10}{2}.
\tag{18}
\]

For \(n=4\), (18) is \(2\beta+5p-B-3\). If \(p=1\), (4)
already gives \(D\le1\). If \(p\ge2\), use
\(B\le p+\lceil p/2\rceil\le(3p+1)/2\) and \(\beta\ge-1\)
to obtain

\[
5C-N\ge\frac{7p-11}{2}>0.
\]

For \(n=5\), use
\(B\le p+\lceil p/3\rceil\le(4p+2)/3\). Then

\[
5C-N\ge5\beta+\frac{23p}{2}-\frac B2-\frac52
\ge\frac{65p-47}{6}>0.
\]

For \(n\ge6\), the coefficient of \(B\) in (18) is nonnegative.
Substitute \(B\ge p\), followed by \(p\ge1\), \(\beta\ge-1\).
This gives

\[
5C-N\ge n^2-\frac92n+1>0.
\]

Except for the already settled \(n=4,p=1\) case, (16), (13), and
\(N<5C\) force \(D<5\). Since counts are integers, this proves (1).

Finally, one bundle has count \(p\), and every other bundle has count
at most \(p+4\). Thus

\[
m\le np+4(n-1)
\le n\left\lfloor\frac{2n-1+2\beta}{n-2}\right\rfloor+4(n-1).
\]

The right side is at least \(2n+4(n-1)>n\), since \(\beta\ge-1\).
It therefore also bounds words of length \(m\le n\). This proves (2),
and removing the floor and simplifying gives (3). \(\square\)

## Scope and verification

The proof uses the existing analytic count-spread and terminal estimates in
(4), and the exact affine-score reverse defect recurrence. The derivation
introduces no source question or separately counted original. Its polynomial
row identity, one-sided coefficients, and small-n inequalities were checked
independently within this Agent48 invocation. No finite search was run or
replayed, and no experimental data is a proof premise. Separate persistent
review and a bounded external priority assessment remain pending.

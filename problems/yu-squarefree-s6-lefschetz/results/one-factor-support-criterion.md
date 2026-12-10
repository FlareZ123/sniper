# One-factor support criterion for Yu Conjecture S6

**Classification:** established partial theorem; characteristic zero. This is not a complete solution of S6.

Let \(A^n_{\mathbb F}=\mathbb F[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\), with \(\operatorname{char}(\mathbb F)=0\). Let
\[
f\in A_k,\qquad
g=v_1\cdots v_j\in A_j,\qquad
u,v_1,\ldots,v_j\in A_1,
\]
where \(i,j\ge1\), \(k\ge0\). Put \(q=k+j-1\).

## Proposition

Suppose there is a factor \(v_s\) of \(g\) such that
\[
|\operatorname{supp}(u)|\ge 2q+i
\quad\text{and}\quad
|\operatorname{supp}(u)\cup\operatorname{supp}(v_s)|\ge 2q+i+2.
\tag{2}
\]
Then
\[
fg\ne0\quad\Longrightarrow\quad fgu^i\ne0.
\]

Equivalently, under (2), multiplication by \(u^i\) is injective on the degree-\(k\) part of the principal ideal \((g)\).

## Proof

Assume for contradiction that \(fg\ne0\) but \(fgu^i=0\). Define
\[
h=f\prod_{a\ne s}v_a\in A_q.
\]
Then
\[
hu^iv_s=0.
\]

Apply the source's D5 kernel-decomposition theorem to the two linear forms \(u,v_s\), with exponents \(i,1\), and degree parameter \(q\). Its support hypothesis is exactly
\[
|\operatorname{supp}(u)\cup\operatorname{supp}(v_s)|
\ge 2q+i+1+1,
\]
which is the second inequality in (2). Therefore
\[
h\in\operatorname{Ker}_q(u^i v_s)
=\operatorname{Ker}_q(u^i)+\operatorname{Ker}_q(v_s).
\]

The source's L1 injectivity theorem and the first inequality in (2) give
\[
\operatorname{Ker}_q(u^i)=0.
\]
Consequently \(h\in\operatorname{Ker}_q(v_s)\), so
\[
fg=hv_s=0,
\]
contradicting the hypothesis. Thus \(fgu^i\ne0\). \(\square\)

## Corollary: full-support multiplier

For the S6 parameters, set
\[
n_0=2k+i+2j.
\]
If \(u\) has full support in \(A^n\) and the S6 top-power premise \(gu^{2k+i+j}\ne0\) holds, then \(n\ge n_0\). With \(q=k+j-1\),
\[
2q+i=n_0-2,\qquad 2q+i+2=n_0.
\]
Thus both inequalities in (2) hold for every factor \(v_s\), and S6 follows. In fact, for this full-support subcase the top-power premise is unnecessary: \(fg\ne0\) alone implies \(fgu^i\ne0\), as long as \(n\ge n_0\).

## Scope and limitation

This argument uses only one factor of \(g\), so it cannot settle cases where the support required by \(gu^{2k+i+j}\ne0\) is assembled jointly across several factors and no individual factor satisfies (2). It should not be promoted as a proof of S6.

The input theorems are L1 and D5 in Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, [source manuscript](https://www.preprints.org/manuscript/202603.0035/v1). The proof above spells out their parameter substitution; it does not independently formalize L1 or D5.

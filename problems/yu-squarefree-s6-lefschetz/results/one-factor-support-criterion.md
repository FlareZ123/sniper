# Repeated-factor support criterion for Yu Conjecture S6

**Classification:** established partial theorem; characteristic zero. This is not a complete solution of S6.

Let \(A^n_{\mathbb F}=\mathbb F[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\), with \(\operatorname{char}(\mathbb F)=0\). Let
\[
f\in A_k,\qquad
g=v^m h\in A_j,\qquad
u,v\in A_1,
\]
where \(m\ge1\), \(h\in A_{j-m}\), \(i\ge1\), and \(k\ge0\). Put \(q=k+j-m\).

## Proposition

Suppose
\[
|\operatorname{supp}(u)|\ge 2q+i
\quad\text{and}\quad
|\operatorname{supp}(u)\cup\operatorname{supp}(v)|
\ge 2q+i+m+1.
\tag{1}
\]
Then
\[
f g\ne0\quad\Longrightarrow\quad f g u^i\ne0.
\]

This statement permits arbitrary \(h\); in S6, \(h\) is the product of the remaining \(j-m\) linear factors.

## Proof

Assume for contradiction that \(fg\ne0\) but \(fgu^i=0\). Set
\[
F=fh\in A_q.
\]
Then \(F u^i v^m=0\).

The first inequality in (1) implies \(|\operatorname{supp}(u)|\ge i\). Also \(fg\ne0\) forces \(v^m\ne0\), hence \(|\operatorname{supp}(v)|\ge m\) in characteristic zero. Apply the source's D5 kernel-decomposition theorem to \(u,v\), with exponents \(i,m\) and degree parameter \(q\). Its remaining support hypothesis is the second inequality in (1), so
\[
F\in\operatorname{Ker}_q(u^i v^m)
=\operatorname{Ker}_q(u^i)+\operatorname{Ker}_q(v^m).
\]
The first inequality in (1), together with L1 injectivity, gives
\[
\operatorname{Ker}_q(u^i)=0.
\]
Thus \(F\in\operatorname{Ker}_q(v^m)\), whence
\[
fg=Fv^m=0,
\]
a contradiction. Therefore \(fgu^i\ne0\). \(\square\)

## S6 consequences

For S6, write \(n_0=2k+i+2j\).

1. **One-factor criterion.** Taking \(m=1\), if some factor \(v_s\mid g\) satisfies
   \[
   |\operatorname{supp}(u)|\ge n_0-2,\qquad
   |\operatorname{supp}(u)\cup\operatorname{supp}(v_s)|\ge n_0,
   \]
   then S6 holds.

2. **Full-support multiplier.** If \(u\) has full support in \(A^n\), the S6 top-power premise implies \(n\ge n_0\), so the one-factor criterion holds. In this subcase the top-power premise is unnecessary: \(fg\ne0\) already implies \(fgu^i\ne0\).

3. **Pure power \(g=v^j\).** Taking \(m=j\), the S6 top-power premise implies both inequalities in (1), so this entire subcase follows from D5 and L1.

## Scope and limitation

The argument uses a repeated block \(v^m\) of factors. It does not settle a product of pairwise distinct factors when no individual factor, or repeated block, meets (1). In particular, the remaining S6 difficulty is the joint-support regime in which the nonzero top product is assembled across several distinct factors.

The input theorems are L1 and D5 in Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, [source manuscript](https://www.preprints.org/manuscript/202603.0035/v1). The parameter substitution above is explicit; L1 and D5 themselves have not been formalized in this repository.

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

## Outside-support degree criterion

This independent reduction uses L1 directly and is stronger than the coefficient-support condition obtained from the disjoint-translation lemma.

Let
\[
d=2k+i+j,\qquad S=\operatorname{supp}(u),\qquad r=|S|-d\ge0.
\]
Write the nonzero element \(F=fg\in A_{k+j}\) uniquely as
\[
F=\sum_{T\subseteq[n]\setminus S} X_T F_T,
\]
where each \(F_T\) is supported only on \(S\), and has degree \(k+j-|T|\). If any nonzero component \(F_T\) has
\[
2|T|\ge j-r,
\tag{3}
\]
then \(F_Tu^i\ne0\) by L1, because
\[
|S|=2k+i+j+r
\ge 2(k+j-|T|)+i.
\]
The components with different outside supports \(T\) remain linearly independent after multiplication by \(u^i\), so \(Fu^i\ne0\).

Thus a counterexample to S6 must have every nonzero outside-support component of \(fg\) in degree
\[
|T|<\left\lceil\frac{j-r}{2}\right\rceil.
\]
For minimal support \(r=0\), this says all nonzero components of \(fg\) use fewer than half the \(j\) variables that the top product must obtain outside \(S\). In particular, when \(j=2,r=0\), any counterexample must have \(fg\) entirely supported on \(S\).

Equivalently, the S-degree of such a component is
\[
k+j-|T|>\frac{|S|-i}{2}
\]
precisely when it lies above the Lefschetz midpoint for multiplication by \(u^i\). Thus every possible surviving obstruction is confined to the high-degree/primitive side of the Lefschetz decomposition on the support of \(u\).


**Sharpness of this cutoff using L1 alone.** If (2|T|<j-r), then (q_T=k+j-|T|>(|S|-i)/2). By Gorenstein duality, L1 injectivity in the complementary degree implies that multiplication by (u^i) on (A_{q_T}(S)) is surjective, so
\[
\dim\ker(u^i:A_{q_T}(S)\to A_{q_T+i}(S))
=\binom{|S|}{q_T}-\binom{|S|}{q_T+i}>0.
\]
Thus the low-outside-degree range cannot be eliminated by support-counting and L1 alone; a proof must use the special factorization (F=fg).

This is a necessary structural condition on any unresolved counterexample, not a proof that such a counterexample exists.

## k=1 diagonal-external witness criterion

There is a further sufficient condition for arbitrary (j\ge2). Put (S=\operatorname{supp}(u)), (d=i+j+2), and suppose there are distinct variables (z_1,\ldots,z_j\notin S) such that, after projection onto (S\cup Z), the factors have the diagonal form
\[
v_a=c_a z_a+p_a,\qquad c_a\ne0,\quad p_a\in A_1(S).
\]
Assume also that the projection (F'=\pi(fg)) is nonzero. Then (fgu^i\ne0).

**Proof.** Scale the factors so (c_a=1), and write (f'=\pi(f)=f_0+\sum_a\alpha_a z_a). For (T\subseteq Z), the coefficient of (X_T) in (F') is
\[
F_T=\left(\prod_{a\notin T}p_a\right)
\left(f_0+\sum_{a\in T}\alpha_a p_a\right).
\]
If (fgu^i=0), then (F'u^i=0). The outside-support degree criterion forces (F_T=0) whenever (2|T|\ge j-r), where (r=|S|-d\ge0). For (j\ge2), both (T=Z) and every (T=Z\setminus\{z_b\}) meet this bound. Hence
\[
f_0+\sum_a\alpha_a p_a=0,
\qquad
p_b\left(f_0+\sum_{a\ne b}\alpha_a p_a\right)
=-\alpha_b p_b^2=0
\quad(1\le b\le j).
\]
For any (T\subseteq Z), substitution gives
\[
F_T=-\sum_{b\notin T}\alpha_b p_b^2
\prod_{a\notin T,\ a\ne b}p_a=0.
\]
Thus (F'=0), contradicting the assumption. \(\square\)

The extra projection-nonzero hypothesis is essential to this stated reduction: the argument does not address cases where all of (fg) lies outside the chosen diagonal witness after projection.

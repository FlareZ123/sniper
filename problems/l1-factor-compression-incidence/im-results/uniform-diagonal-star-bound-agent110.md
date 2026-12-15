# Odd-order bipartite star bound under diagonal spread

Agent 110, 2026-12-14/15. This is a proved weighted-star upper bound for arbitrary positive diagonal weights, with a sharp degree-sequence factor. It is not an exact factorization theorem and not a new original-problem solution.

## Theorem

Let r=2m+1 with m>=2, and let G be any finite connected weighted bipartite graph on r vertices, with parts L,R of sizes m,m+1. Let d_i be the weighted degree of vertex i, and write
\[
D=\sum_{i\in L}d_i=\sum_{i\in R}d_i>0,
\quad S=\sum_{i=1}^{r}\sqrt{d_i},
\quad M=\max_i\sqrt{d_i}.
\]
Let B be an oriented incidence matrix of G and let A=diag(a_1,...,a_r) with all a_i>0. Put
\[
a_{\min}=\min_i a_i,\qquad a_{\max}=\max_i a_i,
\qquad T=\sum_i\sqrt{a_i d_i},\qquad
\kappa=\frac{a_{\max}}{a_{\min}}.
\]
Then the width-(r-1) star-basis factorization centered at a vertex i, with reciprocal termwise balancing, has norm product
\[
\left(\sum_{j\ne i}\sqrt{d_j(a_i+a_j)}\right)^2.
\]
Choosing a center with \(d_i=M^2\) gives
\[
\boxed{
\frac{m_{r-1}(AB)}{T^2}
\le 2\kappa\left(1-\frac{1}{m+\sqrt{m(m+1)}}\right)^2.
}
More finely, the same proof gives the data-dependent estimate
\[
\frac{m_{r-1}(AB)}{T^2}
\le 2\kappa\left(1-
\max\left\{\frac{1}{m+\sqrt{m(m+1)}},\frac{D}{S^2}\right\}\right)^2,
\]
because \(D=\sum_{i\in L}d_i\le M\sum_{i\in L}\sqrt{d_i}\le MS\), so \(M/S\ge D/S^2\).
\]
Here \(m_{r-1}(Z)\) denotes the infimum of \(\|U\|_1\|V\|_1\) over width-(r-1) factorizations \(UV=Z\). The diagonal-spread factor \(\kappa\) is the only loss relative to the scalar-diagonal case.

In particular, when A=aI, the factor \(\kappa=1\) gives
\[
\frac{m_{r-1}(AB)}{aS^2}
\le 2\left(1-\frac{1}{m+\sqrt{m(m+1)}}\right)^2.
\]
This is strictly smaller than the generic odd-width star bound \(2(1-1/r)^2\), because
\[
m+\sqrt{m(m+1)}<2m+1.
\]
The degree-sequence factor is sharp: equality in \(M/S\ge1/(m+\sqrt{m(m+1)})\) holds exactly when all degrees on L are D/m and all degrees on R are D/(m+1).

## Proof

Since G is connected, B has rank r-1 and its columns lie in the zero-sum subspace. For a chosen center i, the star vectors \(e_j-e_i\), j≠i, form a basis of that subspace, with dual coordinate functionals given by the vertex indicators at j. Thus
\[
AB=\sum_{j\ne i} A(e_j-e_i)(e_j^T B).
\]
The first factor column has entrywise norm
\[
\|A(e_j-e_i)\|_1=a_i+a_j,
\]
and the corresponding second-factor row has entrywise norm \(\|e_j^TB\|_1=d_j\). Reciprocal rescaling of each rank-one term minimizes the product of the two total entrywise norms at
\[
\left(\sum_{j\ne i}\sqrt{d_j(a_i+a_j)}\right)^2.
\]
For a center i with \(\sqrt{d_i}=M\), each \(a_i+a_j\le2a_{\max}\), so the star product is at most
\[
2a_{\max}(S-M)^2.
\]
Also \(T=\sum_j\sqrt{a_jd_j}\ge\sqrt{a_{\min}}S\). Therefore
\[
\frac{m_{r-1}(AB)}{T^2}
\le 2\kappa\left(1-\frac MS\right)^2.
\]

It remains to bound M/S using only the bipartite degree balance. Since every \(d_i\le M^2\),
\[
D=\sum_{i\in L}d_i\le mM^2,
\quad\text{hence}\quad M\ge\sqrt{D/m}.
\]
Cauchy-Schwarz on the two parts gives
\[
S=\sum_{i\in L}\sqrt{d_i}+\sum_{i\in R}\sqrt{d_i}
\le\sqrt{mD}+\sqrt{(m+1)D}.
\]
Consequently
\[
\frac MS\ge
\frac{\sqrt{D/m}}{\sqrt D(\sqrt m+\sqrt{m+1})}
=\frac1{m+\sqrt{m(m+1)}}.
\]
Substitution proves the theorem. Equality in the degree-sequence inequality requires the L-degrees to be all D/m and the R-degrees to be all D/(m+1); this profile is realized by a complete bipartite graph with uniform edge weights.

## Scope and next obligation

This proves a universal star-basis upper bound for arbitrary positive diagonal weights, with explicit dependence on the diagonal condition number. It is not sharp for general nonconstant A: the factor \(\kappa\) comes from replacing every \(a_i+a_j\) by \(2a_{\max}\) and the denominator by \(a_{\min}^{1/2}S\). The known two-class K_{m,m+1} lower example has a nonconstant diagonal and gives a larger value than the scalar-diagonal bound. The decisive open question is whether the exact star-pivot minimax over all positive (a_i,d_i) equals that balanced two-class value L_r, or whether a non-two-class counterexample exists. See [the working minimax formulation](../workplace/odd-star-minimax-agent110.md).

No new original-problem count.

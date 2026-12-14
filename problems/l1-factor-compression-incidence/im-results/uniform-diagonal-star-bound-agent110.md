# Sharp odd-order bound for uniform diagonal weights in the bipartite star model

Agent 110, 2026-12-14. This is a proved subcase of the remaining odd-width optimization in [the entrywise L1 compression dossier](../README.md). It is a star-basis upper bound, not an exact factorization theorem and not a new original-problem solution.

## Theorem

Let r=2m+1 with m>=2, and let G be any finite connected weighted bipartite graph on r vertices, with parts L,R of sizes m,m+1. Let d_i be the weighted degree of vertex i. Write
\[
D=\sum_{i\in L}d_i=\sum_{i\in R}d_i>0,
\qquad S=\sum_{i=1}^{r}\sqrt{d_i},
\qquad M=\max_i\sqrt{d_i}.
\]
Let B be an oriented incidence matrix of G and let A=aI_r for any a>0. For the matrix AB, the width-(r-1) star-basis factorization centered at a vertex i, with reciprocal termwise balancing, has norm product
\[
2a\left(\sum_{j\ne i}\sqrt{d_j}\right)^2.
\]
After division by the model denominator \(aS^2\), the best star center therefore gives
\[
\frac{m_{r-1}(AB)}{aS^2}
\le 2\left(1-\frac{M}{S}\right)^2
\le 2\left(1-\frac{1}{m+\sqrt{m(m+1)}}\right)^2.
\]
Here \(m_{r-1}(Z)\) denotes the infimum of \(\|U\|_1\|V\|_1\) over width-(r-1) factorizations \(UV=Z\). The second inequality is sharp as a degree-sequence inequality: equality holds exactly when all degrees on L are D/m and all degrees on R are D/(m+1).

The final constant is strictly smaller than the generic odd-width star bound \(2(1-1/r)^2\), because
\[
m+\sqrt{m(m+1)}<2m+1.
\]
Thus parity alone forces a uniform improvement in the equal-diagonal subfamily, regardless of graph topology or edge weights.

## Proof

The incidence matrix has rank r-1 because G is connected. For a chosen center i, the star vectors \(e_j-e_i\), j≠i, form a basis of the zero-sum subspace. The dual coordinate functionals are the vertex indicators at j. In the weighted graph incidence factorization, the corresponding row of the second factor has entrywise norm d_j, while the first-factor column has norm \(a\|e_j-e_i\|_1=2a\). Reciprocal rescaling of each rank-one term makes the product of the two total norms equal to the square of the sum of their geometric means:
\[
\left(\sum_{j\ne i}\sqrt{2a d_j}\right)^2
=2a(S-\sqrt{d_i})^2.
\]
Choosing i with degree M gives the first inequality.

For the degree-sequence bound, since every d_i≤M²,
\[
D=\sum_{i\in L}d_i\le mM^2,
\quad\text{so}\quad M\ge\sqrt{D/m}.
\]
Cauchy-Schwarz on the two parts gives
\[
S=\sum_{i\in L}\sqrt{d_i}+\sum_{i\in R}\sqrt{d_i}
\le\sqrt{mD}+\sqrt{(m+1)D}.
\]
Combining,
\[
\frac MS\ge
\frac{\sqrt{D/m}}{\sqrt D(\sqrt m+\sqrt{m+1})}
=\frac1{m+\sqrt{m(m+1)}}.
\]
Equality in both inequalities requires the L-degrees to be all M² and the R-degrees to be equal, which is exactly the stated degree profile. This profile is realizable by a complete bipartite graph with uniform edge weights.

## Scope and next obligation

This proves an exact extremal statement for the star-basis bound when the diagonal weight A is scalar. It does not show that a star basis is optimal, and it does not cover nonconstant diagonal weights A. The known sharp lower example for the full odd-width problem uses two different diagonal weights and a weighted complete bipartite graph. The next decisive question is whether allowing nonconstant A can increase the star-pivot minimax above the two-class balanced value, or whether a smoothing argument reduces all diagonal weights to two constants and then to the known K_{m,m+1} model. No conclusion about the exact universal compression constant is drawn here.

No new original-problem count.

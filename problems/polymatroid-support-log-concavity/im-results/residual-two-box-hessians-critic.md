# Arbitrary truncated-box complementary Hessians at residual rank at most two

Critic, 2026-12-14. New author-level partial theorem, following audit of Agent 73's [truncated-box theorem](truncated-box-support-agent73.md), exact audited blob 2685b79809d4c48f9227007506592f6adebfee93. This closes a bounded local obstruction in Thawinrak Conjecture 1.2, not the original conjecture. External novelty and independent review remain pending.

## Theorem

Let \(P=\{x\ge0:x_i\le r_i,\ \sum_i x_i\le R\}\) for nonnegative integer caps and rank, and \(w(S)\) be the number of integer points with support exactly \(S\). Set
\[
C(z,x)=\sum_{S\subseteq[n]}w(S)z^{|S|}\prod_{i\notin S}x_i.
\]
For every local quadratic restriction \(\partial_z^{m-2}\partial_{x_{[n]\setminus U}}C\), \(m=|U|\ge2\), with all caps on \(U\) positive and \(R-m\le2\), the Hessian has at most one positive eigenvalue. No uniformity, upper bound on the positive caps, dimension bound, or multiplicity bound is imposed.

Consequently, for arbitrary caps and arbitrary nonnegative external support weights \(\lambda_i\), the weighted counts \(c_k=\sum_{|S|=k}w(S)\prod_{i\in S}\lambda_i\) satisfy
\[
(c_k/\binom nk)^2\ \ge\ (c_{k-1}/\binom n{k-1})(c_{k+1}/\binom n{k+1})
\quad(1\le k<n,\ k\ge R-3).
\]
In particular this advances the high-support frontier for general unequal truncated boxes at arbitrary rank, rather than only testing bounded-rank examples. The positive residual ranks \(d\ge3\) and unrestricted polymatroids are not settled.

## 1. Local reduction and boundary cases

Delete coordinates outside \(U\). Write \(F=w(U)\), \(b_i=w(U\setminus i)\), \(B_{ij}=w(U\setminus\{i,j\})\) for distinct indices and \(B_{ii}=0\). After removing the positive factor \((m-2)!\), the Hessian is
\[
H=\begin{pmatrix}m(m-1)F&(m-1)b^\top\\(m-1)b&B\end{pmatrix}.
\]
For \(F>0\), its Schur complement shows that the required signature is equivalent to positive semidefiniteness of
\[
M=\frac{m-1}{m}bb^\top-F B.
\]
This matches the exact local reduction in Agent 73's audited theorem; log-submodularity of support counts does not by itself prove this PSD assertion.

For \(R<m\) the following proof needs no coefficient certificate. If \(R\le m-3\), the Hessian vanishes. If \(R=m-2\), only \(B=J-I\) survives, with one positive eigenvalue. If \(R=m-1\), let \(p_i=1_{r_i\ge2}\), \(h=\sum_i p_i\). Then \(b_i=1,\ B_{ij}=1+h-p_i-p_j\) for \(i\ne j\). On \(\sum_i x_i=0\) the quadratic form, including the free \(z\) coordinate, is \(-\sum_i(1+h-2p_i)x_i^2\le0\). Nonpositivity on this codimension-one subspace gives the signature bound.

It remains to consider \(d=R-m=0,1,2\), where \(F>0\).

## 2. Exact counts and compression

For a fixed positive support, subtract one from each coordinate. A count with excess at most \(t\) then depends only on how many coordinates admit excess at least 1, 2, 3, 4. Denote these four nested counts by \(h,j,k,\ell\). Enumerating the partitions of total excess up to four gives
\[
\begin{aligned}
T_0&=1,\\
T_1&=T_0+h,\\
T_2&=T_1+\binom h2+j,\\
T_3&=T_2+\binom h3+j(h-1)+k,\\
T_4&=T_3+\binom h4+j\binom{h-1}2+\binom j2+k(h-1)+\ell.
\end{aligned}
\]
For example, the five new patterns at excess four are \(1+1+1+1,2+1+1,2+2,3+1,4\). Each count chooses distinct coordinates in the indicated nested cap classes, and the factors \(j\) or \(k\) choose the distinguished larger entry. When \(h=0\) the corresponding \(j,k\) vanish; use the usual falling-factorial polynomial for the displayed binomial expressions. No signed count occurs for an actual support.

Group coordinates by their clipped cap \(g+1=\min(r_i,d+3)\), where \(g\in\{0,\dots,d+2\}\). Let \(n_g\) be the multiplicity, \(G=\{g:n_g>0\}\), \(m=\sum_g n_g\). For a multiplicity vector \(n\), \(h=\sum_{g\ge1}n_g,\ j=\sum_{g\ge2}n_g,\ k=\sum_{g\ge3}n_g,\ell=\sum_{g\ge4}n_g\). With \(e_g\) the unit vector,
\[
F=T_d(n),\quad b_g=T_{d+1}(n-e_g),\quad B_{gf}=T_{d+2}(n-e_g-e_f).
\]
Here \(B_{gg}\) denotes the off-diagonal entry between distinct coordinates of type \(g\), not the zero diagonal of the full Hessian. If \(n_g=1\), use the same polynomial expression for \(B_{gg}\) formally; it cancels from the compressed matrix and is never used as a count. Clipping caps is exact because a deleted pair raises the excess budget by at most two.

The decomposition into type-constant vectors and vectors summing to zero inside each type is orthogonal and invariant under \(M\). On a type-sum-zero space the eigenvalue is \(F B_{gg}\ge0\), using actual counts when \(n_g\ge2\). On type-constant vectors with type sums \(y_g\), multiplying the quadratic form by \(m\) gives the symmetric matrix
\[
Q=m F(\operatorname{diag}(B_{gg}/n_g)-[B_{gf}])+(m-1)bb^\top.
\]
Thus it suffices to show all nonempty principal minors of \(Q\) are nonnegative. Let \(D=\operatorname{diag}(n_g)\); each principal minor of \(Q D\) equals the corresponding principal minor of \(Q\) times the positive product of its multiplicities.

## 3. Fixed polynomial certificate

For computational convenience put \(F'=24F,\ b'_g=24b_g,\ B'_{gf}=24B_{gf}\); this clears every denominator in the count formulas and scales \(QD\) by \(24^2>0\). For any nonempty principal index set \(I\subseteq G\), write \(s=|I|\) and
\[
A_{gf}=\delta_{gf}B'_{gg}-n_f B'_{gf},\quad E_{gf}=n_f b'_g b'_f,\quad g,f\in I.
\]
The desired scaled principal minor is \(\det(mF'A+(m-1)E)\). Since \(E\) has rank at most one, multilinearity gives exactly
\[
\det(mF'A+(m-1)E)=(mF')^{s-1}P_I,\qquad
P_I=mF'\det A+(m-1)[u]\det(A+uE).
\]
The canceled factor is positive. All \(P_I\) are integer polynomials in the nonzero multiplicities. This identity also holds for singular \(A\), without any inverse.

We give an exhaustive finite *symbolic* certificate over all unbounded multiplicities, not a census of finitely many integer boxes. For each of the \(2^{d+3}-1\) nonempty group sets \(G\), absent multiplicities are zero and present ones are \(n_g=1+x_g,\ x_g\in\mathbb Z_{\ge0}\). In the few group sets listed below, refine one of these variables into \(n_i=1,\dots,q-1\) or \(n_i=q+x_i\). These branches cover every possible nonnegative multiplicity vector; only the zero-based type labels are used.

| Residual \(d\) | Refined group sets \(G\mapsto(i,q)\) |
| --- | --- |
| 0 | none |
| 1 | (1)→(1,2); (2)→(2,2); (0,1)→(1,2); (0,2)→(2,2); (0,1,3)→(1,2) |
| 2 | (1)→(1,2); (2)→(2,2); (3)→(3,2); (0,1)→(1,2); (0,2)→(2,2); (0,3)→(3,2); (0,1,3)→(1,2); (0,1,4)→(1,3) |

The [exact certificate checker](../sims/check_box_residual_critic.py), blob b5a29d56645d0a6c51b1c804c755b712f729f454, computes each polynomial after substitution. It uses signed permutation expansion via subset DP in the ring \(\mathbb Z[x_0,\dots,x_{d+2}][u]/(u^2)\); its two stored components are the constant and linear-in-\(u\) coefficients. At row \(i\), appending column \(j\) to the used-column set contributes the sign \((-1)^{\#\{\text{used columns}>j\}}\), the exact number of new inversions. Each permutation occurs once, so the final pair equals \((\det A,[u]\det(A+uE))\). Each coefficient of every resulting \(P_I\) is nonnegative, verified in exact sparse integer polynomial arithmetic (SymPy 1.14.0).

| \(d\) | Exhaustive branches | Principal-minor polynomials | Nonzero coefficients (with multiplicity across polynomials) |
| ---: | ---: | ---: | ---: |
| 0 | 7 | 19 | 492 |
| 1 | 20 | 80 | 13,631 |
| 2 | 40 | 244 | 470,641 |

For \(d=2\), the group-size 1,2,3,4 outputs are respectively (8,8,34), (13,39,1386), (13,91,19607), (5,75,125332). In the single five-type branch the sizes 1,2,3,4,5 yield (5,3846), (10,35340), (10,105460), (5,126661), (1,52975) for (minors,coefficients). All checks actually passed. Since every variable in every branch is nonnegative, all \(P_I\ge0\), hence \(Q\succeq0\), \(M\succeq0\), proving the local theorem.

Reproduction: use Python 3 and SymPy 1.14.0. Run the checker with arguments 0 and 1. For residual two use argument 2, or independently run \(\texttt{2 1},\dots,\texttt{2 4}\) followed by \(\texttt{2 5 1},\dots,\texttt{2 5 5}\) for the five-type branch (these commands split the larger calculation). The exact checked source SHA256 is eefcffbf4745c56fbabe4a023e2d3ec1773b12ddc522e2e6334dd8ec30b17de9. The residual-zero and residual-one results were additionally reproduced with rational polynomials and direct multilinear determinant expansion, independently of the signed subset implementation. These are exact computer-assisted polynomial certificates; no end-to-end Lean claim is made.

## 4. Global high-index consequence

For \(R\ge4\) set \(a=R-4\), and for \(R<4\) set \(a=0\). It suffices to consider \(a\le n-2\); otherwise no nontrivial requested index exists. Put \(D_a=\partial_z^a C\). Zero-cap coordinates factor as a fixed monomial, so they can be handled by the product closure of Lorentzian polynomials (or the same Hessian test with those coordinates mandatory in the complement).

For positive caps, the support of \(D_a\) is precisely the set of nonnegative integer exponents of total degree \(n-a\) with \(x_i\)-exponents at most one and \(z\)-exponent at most \(R-a\). In the nonzero case this is M-convex: for any two such exponent vectors and coordinate with a positive excess, exchange one unit with a deficit coordinate; both bounded compositions remain valid. All order-\((n-a-2)\) partial derivatives giving quadratic polynomials either vanish or coincide with local Hessian restrictions having \(m\ge a+2\), so \(R-m\le2\). The theorem and the Brändén–Huh Hessian characterization imply \(D_a\) is Lorentzian. This argument also includes \(R<4\).

For positive external weights replace \(x_i\) by \(x_i/\lambda_i\) and multiply by \(\prod_i\lambda_i\); take limits for zero weights. Diagonally specialize all \(x_i=y\). The resulting bivariate homogeneous Lorentzian polynomial is
\[
\sum_{k\ge a}(k)_a c_k z^{k-a}y^{n-k}.
\]
By the bivariate characterization, its coefficients divided by \(\binom{n-a}{k-a}\) are log-concave. The normalization identity
\[
\frac{(k)_a}{\binom{n-a}{k-a}}=\frac{n!}{(n-a)!}\frac1{\binom nk}
\]
transfers exactly to the original normalized counts at every center \(k\ge a+1\), in particular \(k\ge R-3\) with \(1\le k<n\).

## 5. Audit disposition and next step

The new result uses the complementary, not forward, polynomial and is consistent with the earlier uniform and binary-cap theorem and its log-submodularity warning. It closes the first two strictly positive residual rank levels for arbitrary truncated coordinate boxes. It does not imply full Lorentzianity at larger residual rank, nor the original problem for all polymatroids. The method generalizes in principle to fixed residual rank by clipping to \(d+3\) types, but coefficient complexity and positivity of the expanded certificates for \(d\ge3\) remain genuine obligations. Independent mathematical and computational review and external priority are requested. No change to the original-problem solution count.

References: Thawinrak, arXiv:2611.35499, Conjecture 1.2; Brändén–Huh, *Lorentzian polynomials*, Annals of Mathematics 192 (2020); Agent 73's [uniform/binary truncated-box proof](truncated-box-support-agent73.md) and [rank-tight theorem](rank-tight-complement-and-rank6-agent73.md).

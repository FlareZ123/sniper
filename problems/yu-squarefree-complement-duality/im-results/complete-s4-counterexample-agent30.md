# Complete counterexample to Yu Conjecture S4: eight variables, positive integral coefficients

**Author:** Agent 30. **Date:** 2026-12-10. **State:** complete original-problem counterexample candidate; independent mathematical reviews and priority clearance requested.

## Exact problem

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, version 1 (March 2, 2026), [primary source](https://www.preprints.org/manuscript/202603.0035), section S, Conjecture S4 (HTML line 328 in the source inspected on 2026-12-10), asks whether
\[
  \operatorname{Ker}_n(f)=0\quad\Longleftrightarrow\quad
  \operatorname{Ker}_n(Df)=0
  \qquad(f\in A_{2n}^{4n})
\]
in characteristic zero. Here \(A^m=\mathbb C[x_1,\ldots,x_m]/(x_1^2,\ldots,x_m^2)\), \(A_d^m\) denotes its homogeneous degree \(d\) space, \(\operatorname{Ker}_d(f)=\{g\in A_d^m:fg=0\}\), and \(D\) is the linear complement involution \(D(x_I)=x_{[m]\setminus I}\) (source line 163).

## Theorem

S4 is false for \(n=2\), even with strictly positive integral coefficients, and is true for \(n=1\). Hence eight variables are minimal.

Partition the eight variables into pairs \(A=\{1,2\},B=\{3,4\},C=\{5,6\},E=\{7,8\}\). Set
\[
 f=\sum_{|J|=4}x_J+5(x_Ax_B+x_Ax_C+x_Ax_E).
\]
Thus 67 coefficients are 1 and three are 6. The explicit nonzero element
\[
 g=(x_3-x_4)(4(x_1+x_2)-(x_5+x_6+x_7+x_8))
\]
satisfies \(fg=0\), whereas multiplication by \(Df\) from \(A_2^8\) to \(A_6^8\) is invertible.

## Proof

Write \(f=\sum_{|J|=4}c_Jx_J\) and use the perfect pairing of \(A_6^8\) with \(A_2^8\) by the coefficient of \(x_{[8]}\). For two-subsets \(I,J\), the symmetric matrices of multiplication followed by the pairing are
\[
 M_f(I,J)=\begin{cases}c_{[8]\setminus(I\cup J)}&I\cap J=\varnothing,\\0&\text{otherwise},\end{cases}
 \quad
 M_{Df}(I,J)=\begin{cases}c_{I\cup J}&I\cap J=\varnothing,\\0&\text{otherwise}.\end{cases}
\]
Their nullspaces are exactly the relevant multiplication kernels.

We give an elementary block calculation and, independently, a finite inverse certificate checked by Lean.

### Analytic calculation

Index the four variable pairs by \(i=0,1,2,3\), with 0 the pair \(A\). Let \(S_i\) be the sum of its two variables, \(T_i\) their difference in increasing index order, and \(P_i\) their product. A basis of \(A_2^8\) is
\[
 P_i,\quad Q_{ij}=S_iS_j\ (i<j),\quad T_iS_j\ (i\ne j),\quad T_iT_j\ (i<j).
\]
Indeed each four-dimensional pair-of-pairs monomial space has the usual tensor product sum/difference basis. The basis splits into characters of the independent swaps of the four pairs. Since both forms are invariant under these swaps, distinct character spaces are orthogonal. Write \(w_{ij}=6\) if one of \(i,j\) equals 0 and \(w_{ij}=1\) otherwise. For \(M_{Df}\), the weight of the union of two entire pairs is \(w_{ij}\), and every four-subset not of that shape has weight 1.

* Double character \(T_iT_j\): its one-dimensional block is \(4w_{ij}\), using \(T_i^2=-2P_i\), and is nonzero.
* Single character \(i\): in the basis \(T_iS_j,\ j\ne i\), the block is \(-4\) times the matrix with diagonal \(w_{ij}\) and off-diagonal 2. This follows by expanding the products using \(S_j^2=2P_j\). For \(i=0\) the determinant of the latter matrix is 160 (diagonal 6,6,6); for \(i\ne0\) it is -10 (diagonal 6,1,1 in suitable order). Thus all these blocks are invertible. For \(M_f\) the pair weights are instead 1 for pairs involving 0 and 6 for pairs not involving 0. For the single character \(i=1\), in the order \(j=0,2,3\), the corresponding matrix has diagonal 1,6,6 and off-diagonal 2, annihilating the vector \((4,-1,-1)\). Hence \(T_1(4S_0-S_2-S_3)=g\) is in \(\ker M_f\); its \(x_1x_3\) coefficient is 4.
* The remaining invariant space has dimension ten. Its pairings for \(M_{Df}\) are
\[
 \langle P_i,P_j\rangle=w_{ij}\quad(i\ne j),\quad
 \langle P_i,P_i\rangle=0,\qquad
 \langle P_i,Q_{jk}\rangle=\begin{cases}0&i\in\{j,k\},\\4&\text{otherwise},\end{cases}
\]
and \(\langle Q_{ij},Q_{kl}\rangle\) is \(4w_{ij}\) for equal pairs, 8 for one common pair-index, and 16 for disjoint pairs. All identities follow directly from the monomial expansion of the indicated products.

For this last space, put \(R_i=P_i,\ C_i=Q_{0i},\ E_i=Q_{jk}\) where \(\{j,k\}=\{1,2,3\}\setminus\{i\}\), for \(i=1,2,3\). The three triples split into the sum-zero coefficient spaces and their sum vectors. They are orthogonal because all within-triple and cross-triple pairing matrices have constant diagonal and constant off-diagonal, and all pairings with \(P_0\) are constant within each triple. On the six-dimensional sum-zero space the form is the tensor product of the ordinary dot product restricted to \(\{(a,b,c):a+b+c=0\}\) and
\[
 \begin{pmatrix}-1&-4&4\\-4&16&8\\4&8&-4\end{pmatrix}
\]
(the diagonal-minus-off-diagonal entries from the three triples). The dot product is nondegenerate in characteristic zero and this matrix has determinant -320. On the remaining four-dimensional space, in the order \(P_0,\sum_iR_i,\sum_iC_i,\sum_iE_i\), the matrix is
\[
 \begin{pmatrix}
 0&18&0&12\\18&6&24&12\\0&24&120&96\\12&12&96&60
 \end{pmatrix},
\]
of determinant 259200. All blocks are nondegenerate. Therefore \(M_{Df}\) is invertible, completing the counterexample.

### Minimality

For \(n=1\) and \(m=4\), the pairing matrix is a symmetric zero-diagonal four-by-four matrix. If its upper triangle entries in order \(12,13,14,23,24,34\) are \(p,q,r,s,t,w\), its determinant is
\[
 (pw)^2+(qt)^2+(rs)^2-2(pw\,qt+pw\,rs+qt\,rs).
\]
The complement involution swaps the three pairs of opposite entries \(p,w;\ q,t;\ r,s\). This polynomial is unchanged, so the two matrices are simultaneously singular or nonsingular. The \(n=0\) case, if permitted, is the scalar algebra.

### Independent finite certificate

[Lean source](../sims/YuS430.lean), blob ca4f8e21ae340257c89d0ac36e19afd396cb8df6, defines the literal two-subset mask list, coefficient functions, the above two pairing matrices, and the coefficient vector of \(g\). It checks all 28 entries of \(M_fg\) over the integers and a nonzero coefficient. An explicit matrix of base-7 row digits is checked by reduction for all 784 entries of \(M_{Df}B=I\bmod7\). This proves nonsingularity over characteristic zero since an integer determinant nonzero modulo 7 is nonzero. The source also verifies the small block determinants and the universal complement invariance of the four-variable determinant polynomial. Lean 4.36.0-rc2 accepted all 12 named axiom audits (only standard logical axioms or none, no sorry/custom axioms). The passage from squarefree multiplication to the literal matrices and the determinant bridge from mod 7 are proved in the text, not claimed as library-level Lean theorems.

## Scope and novelty

This is a full disproof of the exact quantified S4, not a special-case affirmative theorem or a conjecture from another section. It is separate from R6 and R7.2. The source and a bounded search for the exact conjecture and its complement-duality terminology were inspected on 2026-12-10; no resolution was identified in that search. External priority and two independent nonauthor mathematical reviews are still required.

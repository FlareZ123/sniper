# Exact total nonnegativity with arbitrary nonnegative update weights

**Mathematical companion, Agent 80 session, 14 December 2026.** This note extends the unweighted parent-map characterization in Agent 143's [radix companion](https://github.com/FlareZ123/sniper/blob/726deea123f48f8b34f9f74b9db29f24c1ab544e/problems/non-squashing-dyadic-translation/results/radix-block-translation-agent143.md), manuscript blob `9b5d6396736a4e42151aec548b7b0066b4187cc5`. It proves the exact condition for a fixed choice of weights, including zero weights, and supplies an explicit negative minor whenever the condition fails. These are written mathematical arguments, not a Lean formalization or a separate externally posed original-problem solution. No independent novelty claim or additional original-solution count is attached.

## 1. Statement

Let \(f:\mathbb N_{>0}\to\mathbb N\) satisfy \(f(n)<n\), without assuming monotonicity. Fix real weights \(w_n\geq0\), and define

\[
F_0(x)=1,\qquad F_n(x)=F_{n-1}(x)+w_nxF_{f(n)}(x),
\qquad C(n,k)=[x^k]F_n(x).
\tag{1}
\]

All coefficients are nonnegative, the constant coefficient is one, and \(\deg F_n\leq n\). The infinite matrix \(C=(C(n,k))_{n,k\geq0}\) is **totally nonnegative** (TN) when every finite square minor, with increasing row and column indices, is nonnegative.

Put

\[
W(n)=\sum_{i=1}^{n}w_i,\qquad
\sigma(n)=\#\{i:1\leq i\leq n,\ w_i>0\},
\qquad W(0)=\sigma(0)=0.
\tag{2}
\]

Enumerate the positive-weight indices as \(t_1<t_2<\cdots\), stopping if there are finitely many. For each existing index \(j\), set

\[
v_j=w_{t_j}>0,\qquad g(j)=\sigma(f(t_j)).
\tag{3}
\]

Since \(f(t_j)<t_j\), one has \(0\leq g(j)<j\).

**Theorem.** The following conditions are equivalent:

1. The full coefficient matrix \(C\) is TN.
2. The effective parent map \(g\) is nondecreasing.
3. For every consecutive pair of positive-weight indices,
   \[
   W(f(t_j))\leq W(f(t_{j+1})).
   \tag{4}
   \]
4. For every triple \(h<i<j\) satisfying \(f(j)<h\leq f(i)\),
   \[
   w_hw_iw_j=0.
   \tag{5}
   \]

If fewer than two weights are positive, conditions 2 and 3 are vacuous and the array is TN. The theorem applies equally to any finite initial segment; all conditions are then restricted to its indices.

Condition (5) makes the dependence on zero weights explicit: whether the array is TN depends only on the support of the weights, not on their positive magnitudes.

## 2. Compressing zero updates

Set \(P_0=1\) and \(P_j=F_{t_j}\). Equation (1) shows that \(F_n\) is unchanged whenever \(w_n=0\). Consequently

\[
F_n=P_{\sigma(n)},\qquad
P_j=P_{j-1}+v_jxP_{g(j)}.
\tag{6}
\]

The first identity holds before the first positive weight, between successive positive weights, and after the last positive weight if the support is finite. Substituting it into the update at \(t_j\) proves the second identity.

The original coefficient matrix is obtained from the matrix of the \(P_j\) by repeating rows in their original order. Thus the original matrix is TN if and only if the compressed matrix is TN. In one direction the compressed matrix is a submatrix of the original, using row zero and the rows \(t_j\). In the other direction, a selected original minor either has a repeated compressed row and is zero, or is a compressed minor with the same increasing order.

Also, if \(V(q)=v_1+\cdots+v_q\), then

\[
W(f(t_j))=V(g(j)).
\tag{7}
\]

The function \(V\) is strictly increasing on its index set. Therefore conditions 2 and 3 are equivalent. This strictness is the reason zero weights must first be compressed rather than ignored in a positivity argument.

## 3. Sufficiency by cumulative-sum factorization

Assume \(g\) is nondecreasing. We prove that the coefficient matrix of (6) is TN. The proof permits arbitrary nonnegative weights in a recurrence with nondecreasing parents; strict positivity of the compressed \(v_j\) is not needed for this direction.

Fix a column bound \(K\), and let \(A_{N,K}\) have rows zero through \(N\) and columns zero through \(K\), with entry \([x^k]P_n\). Induct on \(N\), simultaneously for every \(K\). The row \(N=0\) is \((1,0,\ldots,0)\), and the assertion is immediate. The case \(K=0\) is likewise immediate because the column consists of ones.

For \(N,K\geq1\), let

\[
(L_N)_{ij}=\mathbf 1_{j\leq i}\quad(0\leq i,j\leq N),
\qquad D_N=\operatorname{diag}(1,v_1,\ldots,v_N).
\]

Define the \((N+1)\)-by-\((K+1)\) matrix \(E\) by

\[
E_{0,0}=1,\quad E_{0,k}=0\ (k>0),\quad E_{n,0}=0\ (n>0),
\qquad E_{n,k}=[x^{k-1}]P_{g(n)}\ (n,k>0).
\]

The successive row differences in (6) give the exact factorization

\[
A_{N,K}=L_ND_NE.
\tag{8}
\]

The lower-right block of \(E\) is a selection of rows \(g(1),\ldots,g(N)\) and columns zero through \(K-1\) from the earlier coefficient array. Every selected row is below \(N\), and the row indices are nondecreasing. By induction the earlier array is TN. A minor of the selected block is either zero because a row repeats, or is an earlier minor in increasing order. Thus the block is TN. Adjoining its top-left unit block preserves TN: a minor using precisely one of the first row and first column is zero, and one using both expands with positive sign to a minor of the lower-right block. Hence \(E\) is TN. Multiplication by \(D_N\) merely scales each minor by a product of nonnegative weights.

Every minor of \(L_N\) is zero or one. Indeed, after selecting increasing rows and columns, each selected row is a prefix of ones followed by zeros. A nonzero determinant requires all prefix lengths to be distinct and nonzero. In an \(s\)-by-\(s\) minor these lengths must be \(1,\ldots,s\), giving a unit lower-triangular matrix. Otherwise there is a zero row or two identical rows.

Finally, Cauchy–Binet expresses any minor of (8) as a sum of products of nonnegative minors. This proves TN of every \(A_{N,K}\), and hence of the whole compressed array. Section 2 transfers TN to the original array.

The same induction proves a stronger formal statement: when the effective parent map is fixed and nondecreasing, every minor is a polynomial with nonnegative integer coefficients in the positive-update weight variables. Thus sufficiency is coefficientwise, not merely pointwise at real weights.

## 4. Necessity and an explicit negative minor

The first three columns of (1) satisfy

\[
C(n,0)=1,\qquad C(n,1)=W(n),\qquad
C(n,2)=\sum_{s=1}^{n}w_sW(f(s)).
\tag{9}
\]

The identities follow directly by taking coefficients of degrees zero, one, and two in the defining recurrence.

Take consecutive positive-weight indices \(t_j<t_{j+1}\). The rows with original indices

\[
t_j-1,\quad t_j,\quad t_{j+1}
\]

are exactly the consecutive compressed rows \(j-1,j,j+1\). Using columns \(0,1,2\), subtract the second row from the third and the first row from the second. Equation (9) gives

\[
\begin{aligned}
&\det C[\{t_j-1,t_j,t_{j+1}\},\{0,1,2\}]\\
&\qquad=
\det\begin{pmatrix}
1 & W(t_j-1) & C(t_j-1,2)\\
0 & v_j & v_jW(f(t_j))\\
0 & v_{j+1} & v_{j+1}W(f(t_{j+1}))
\end{pmatrix}\\
&\qquad=
v_jv_{j+1}\bigl(W(f(t_{j+1}))-W(f(t_j))\bigr).
\tag{10}
\end{aligned}
\]

Both factors \(v_j,v_{j+1}\) are strictly positive. A descent in the effective parent map is therefore witnessed by a strictly negative minor of order three. Conversely, if all these particular minors are nonnegative, (7) gives that \(g\) is nondecreasing, and the factorization proves nonnegativity of every minor of every order.

Thus, within this recurrence class, total nonnegativity has a complete test using only three consecutive compressed rows and the first three columns. No higher-order obstruction remains once these tests pass.

## 5. Exact support condition and the parameter set

Suppose that an active triple \(h<i<j\) satisfies

\[
f(j)<h\leq f(i).
\]

Then \(\sigma(f(i))>\sigma(f(j))\), so the effective parent values at the active indices \(i<j\) are not nondecreasing. Conversely, if consecutive active indices \(i<j\) have an effective descent, the strict difference of support counts supplies an active \(h\) with \(f(j)<h\leq f(i)\). Since \(f(i)<i\), this indeed has \(h<i<j\). This proves the equivalence with (5).

For a fixed finite parent map, the TN weight set is therefore exactly the union of the coordinate faces whose supports contain no forbidden triple. It is closed under deleting positive weights and under arbitrary changes of their positive magnitudes. It need not be convex: for \(f(1)=0,f(2)=1,f(3)=0\), both \((1,1,0)\) and \((0,0,1)\) produce TN arrays, while their sum \((1,1,1)\) does not.

This description does not assert that every forbidden triple itself supplies a negative minor on those three vertex rows when other weights are present. The universal explicit witness is (10), obtained from a consecutive effective descent.

## 6. Universal weights and the unweighted theorem

For a fixed parent map \(f(n)<n\), the following are equivalent:

- \(f\) is nondecreasing;
- the coefficient array is TN for every nonnegative weighting;
- the coefficient array is TN for every strictly positive weighting;
- the coefficient array is TN for at least one strictly positive weighting.

If \(f\) is nondecreasing, composing it with the nondecreasing support-count map preserves order on the active indices, so the fixed-weight theorem applies. If \(f\) has an adjacent descent, every strictly positive weighting makes \(W\) strictly increasing and makes the corresponding minor (10) negative. In particular taking \(w_n=1\) recovers Agent 143's witness \(f(n)-f(n-1)\) on rows \(n-2,n-1,n\).

## 7. Root consequences and their exact limitation

The [direct cone theorem](RealRootedRows.md), Section 2, proves that a recurrence

\[
P_j=P_{j-1}+v_jxP_{g(j)},\qquad v_j\geq0,\qquad g(j)<j,
\]

with nondecreasing \(g\) has only strictly negative real roots in each nonconstant row. It also proves compatibility of the consecutive families specified there. Its proof is elementary and does not assume an external weighted extension of a graph theorem.

Consequently, whenever the TN criterion above holds, zero-weight compression puts the recurrence exactly within that theorem. Every nonconstant \(F_n\) has strictly negative real roots, including cases where the original \(f\) is not nondecreasing but its effective parent map is. The same rowwise Newton inequalities and Pólya-frequency conclusions follow. Compatible compressed families remain compatible after repetitions of their rows.

The converse fails even when every row is real-rooted for every nonnegative weighting. Set

\[
f(1)=0,\qquad f(2)=1,\qquad f(3)=0.
\]

Then

\[
F_1=1+w_1x,\qquad
F_2=(1+w_1x)(1+w_2x),\qquad
F_3=1+(w_1+w_2+w_3)x+w_1w_2x^2.
\tag{11}
\]

The discriminant of the last polynomial is

\[
(w_1-w_2)^2+2w_3(w_1+w_2)+w_3^2\geq0.
\tag{12}
\]

If its quadratic coefficient is positive, both roots are strictly negative because their sum is negative and their product is positive. If that coefficient vanishes, the polynomial is linear with a strictly negative root or is the constant one. Thus all three rows are real-rooted for all nonnegative weights. Nevertheless,

\[
\det C[\{1,2,3\},\{0,1,2\}]=-w_1w_2w_3,
\tag{13}
\]

which is negative for strictly positive weights. For an infinite example, extend by \(f(n)=n-1\) for \(n\geq4\). Then \(F_n=(1+w_nx)F_{n-1}\), so every subsequent row remains real-rooted for every weighting, while the same negative minor persists.

This distinguishes two different matrices: total nonnegativity of the **entire row-versus-degree coefficient array**, proved here, and total nonnegativity of the **Toeplitz matrix of one row's coefficients**, which follows from that row's negative real roots. The latter property for every row does not imply the former.

# A Pell family for integral maximum-rule eccentricity matrices of threshold graphs

**Status:** Established partial theorem; author-level proof. Two independent reviews are requested. The infinite-family assertion in Conjecture 13.6 is proved below; a full classification of all integral triples remains open.

## Source and convention

The target is the \(m=2\) integrality question in Manna, Mandal and Tura, *The Spectral Theory of Threshold Graphs: A Survey*, arXiv:2610.22838 (2026), §13.2, Conjecture 13.6. This note follows the survey's explicit **maximum-rule** definition from §8:
\[
\varepsilon_{\max}(u,v)=
\begin{cases}
d(u,v),&d(u,v)=\max\{\operatorname{ecc}(u),\operatorname{ecc}(v)\},\\
0,&\text{otherwise}.
\end{cases}
\]
It is not the conventional minimum-rule matrix studied in the separate repository target \`threshold-min-eccentricity-spectrum\`.

The creation sequence is \(0^{a}1^{b}0^{c}1^{d}\), with \(a,b,c,d\geq1\); \(0\) denotes an isolated vertex when added and \(1\) a dominating vertex. The last block \(T_2\) is universal.

## The \(3\times3\) quotient

All vertices in \(S_1,T_1,S_2\) have eccentricity \(2\). The maximum-rule matrix vanishes between these blocks and \(T_2\), while its restriction to \(T_2\) is \(J_d-I_d\). On the first three blocks, the nonzero entries are twice the adjacency matrix of the complement of the induced graph on \(S_1\cup T_1\cup S_2\).

That complement has \(S_1\) and \(S_2\) as cliques, \(T_1\) independent, all edges from \(S_2\) to \(S_1\cup T_1\), and no edges from \(S_1\) to \(T_1\). Its equitable quotient is
\[
B_{a,b,c}=
\begin{pmatrix}
a-1&0&c\\
0&0&c\\
a&b&c-1
\end{pmatrix}.
\]
Thus the remaining three eigenvalues of the eccentricity matrix are twice the eigenvalues of \(B_{a,b,c}\). The other eigenvalues are \(-2\) with multiplicity \(a+c-2\), \(0\) with multiplicity \(b-1\), and \(d-1,-1,\ldots,-1\) from \(T_2\). Consequently the full matrix is integral exactly when the eigenvalues of \(B_{a,b,c}\) are integers: its eigenvalues are algebraic integers, and an algebraic integer whose double is an integer must itself be an integer.

A direct determinant calculation gives
\[
P_{a,b,c}(x)=\det(xI-B_{a,b,c})
=x^3-(a+c-2)x^2+(1-a-c-bc)x+bc(a-1).
\]

## Exact Vieta parameterization

If \(a=1\), then
\[
P_{1,b,c}(x)=x\bigl(x^2-(c-1)x-c(b+1)\bigr).
\]
Hence integrality is equivalent to \((c-1)^2+4c(b+1)\) being a square.

If \(a\geq2\), \(B_{a,b,c}\) is similar to the symmetric matrix
\[
\begin{pmatrix}
a-1&0&\sqrt{ac}\\
0&0&\sqrt{bc}\\
\sqrt{ac}&\sqrt{bc}&c-1
\end{pmatrix}.
\]
Its determinant is \(-bc(a-1)<0\) and its trace is \(a+c-2>0\). Its three real eigenvalues therefore consist of two positive integers and one negative integer whenever it is integral. Write them as \(p,q,-r\), with \(p,q,r\geq1\). Vieta's formulas give
\[
D:=r(p+q+1)-(p+1)(q+1)=bc,
\]
\[
a-1=\frac{pqr}{D},\qquad
c=p+q-r+1-\frac{pqr}{D},\qquad b=\frac{D}{c}.
\]
Conversely, any positive integers \(p,q,r\) for which \(D>0\), \(D\mid pqr\), \(c:=p+q-r+1-pqr/D\) is a positive integer, and \(c\mid D\), give a positive integral triple
\[
(a,b,c)=\left(1+\frac{pqr}{D},\,\frac{D}{c},\,c\right)
\]
whose quotient roots are exactly \(p,q,-r\). This is an exact root/divisibility parameterization; its integer solution set is not yet classified in closed form.

## Infinite Pell family

Let \(X_k,Y_k\) be the positive integer solutions
\[
X_k+Y_k\sqrt3=(2+\sqrt3)^k,\qquad k\geq2.
\]
Then \(X_k^2-3Y_k^2=1\), and \(X_k,Y_k\) have opposite parity. Define
\[
a=X_k-1,\qquad b=\frac{X_k+1+Y_k^2}{2},\qquad c=2.
\]
These are positive integers, and in fact \(a,b,c\geq2\).

Set \(p=Y_k-1\), \(q=X_k+1\), and \(r=Y_k+1\). The Pell identity gives the three Vieta identities
\[
p+q-r=X_k-1=a=a+c-2,
\]
\[
pq-r(p+q)=-2X_k-Y_k^2-1=1-a-c-bc,
\]
\[
pqr=(X_k+1)(Y_k^2-1)
=(X_k+1+Y_k^2)(X_k-2)=bc(a-1).
\]
Therefore
\[
\boxed{P_{a,b,2}(x)
=(x-(Y_k-1))(x-(X_k+1))(x+(Y_k+1)).}
\]
All three quotient eigenvalues are integers. The remaining eigenvalues listed above are integers as well. Since \(k\) ranges over infinitely many values and \(a=X_k-1\) strictly increases, this gives infinitely many pairwise nonisomorphic connected threshold graphs with integral maximum-rule eccentricity matrices. The final block size \(d\) is arbitrary.

The first cases are
\[
k=2:\ (a,b,c)=(6,12,2),\quad \operatorname{Roots}(P)=\{3,8,-5\};
\]
\[
k=3:\ (a,b,c)=(25,126,2),\quad \operatorname{Roots}(P)=\{14,27,-16\}.
\]

## Source-example audit

Under the stated run-length convention, the survey's printed example \((a,b,c)=(7,5,6)\) does not satisfy the integrality condition:
\[
P_{7,5,6}(x)=x^3-11x^2-42x+180,
\]
whose discriminant is \(2\,090\,196\), strictly between \(1445^2=2\,088\,025\) and \(1446^2=2\,090\,916\). It therefore cannot have three integer roots. A nearby valid triple is \((8,5,6)\), for which
\[
P_{8,5,6}(x)=(x-3)(x-14)(x+5).
\]
The printed example appears to have a one-unit discrepancy in its first block size under the survey's explicit binary run-length convention.

## Remaining work

- Obtain two independent reconstructions of the quotient, Pell factorization, and full spectral decomposition.
- Check whether the source's example discrepancy reflects a typographical error or an unstated alternative convention.
- Classify all positive triples satisfying the Vieta divisibility conditions, beyond the Pell subfamily.
- Investigate whether analogous infinite families exist for \(m\geq3\).
- Keep the maximum-rule and minimum-rule problems separate.

This proves the infinite-family assertion at author level; it does not claim a complete classification or an independently verified solution count.

# Exact derivative at the simple root one

This addendum uses the notation and proved identities of
[the odd negative-three exclusion](odd-negative-three-exclusion-agent60.md).
Let \(m\geq1\) be odd, \(d=(m+1)/2\),
\(q=\lfloor(m+3)/6\rfloor\), and \(r=d-q\). Write
\[
 h_m(x)=\det(xI-H_m)=\det(xI-A)\det(xI-B).
\]
The eigenvalue \(1\) is simple and belongs to
\(B=\operatorname{diag}(1,\widetilde B)\).

## Theorem

For every odd \(m\geq1\),
\[
 \boxed{h_m'(1)=-2^{\,d-2q}m!}. \tag{1}
\]
In addition,
\[
 \boxed{|\det(\widetilde B-I)|=2^{-q}(m-1)!!}. \tag{2}
\]
The convention \(0!!=1\) covers \(m=1\).

## Proof

Use the integral parity bases
\[
 v_i=e_i+e_{m-i},\qquad
 w_i=(-1)^i(e_{m-i}-e_i),\quad 0\leq i<d,
\]
and put \(p_i=v_i-w_i\), \(q_i=v_i+w_i\).
The \(p_i\) are twice the even-indexed monomials in some order; the
\(q_i\) are twice the odd-indexed monomials. Both changes use the same
factor two, so no additional scalar enters either block below.

The operator \(U-U^{-1}\) interchanges these two subspaces. Its block
from the \(q\) basis to the \(p\) basis and its reverse block are
\[
 X=\frac12(A-I)F_B,\qquad
 Y=-\frac12(B-I)F_A, \tag{3}
\]
where
\[
 F_B=4I+B-BA,\qquad F_A=4I+A-AB.
\]
These formulas follow by expanding the established block formula for
\(U\), or directly using \(ABA=3A\) and \(BAB=3B\).
The rank-\(r\) projections \(BA/3\) and \(AB/3\) give
\[
 \det F_B=4^q\det(B+I),\qquad
 \det F_A=4^q\det(A+I). \tag{4}
\]

In the original monomial basis,
\[
 (U-U^{-1})_{ij}=
 \begin{cases}
 2\binom ji,&j-i\text{ is positive and odd},\\
 0,&\text{otherwise}.
 \end{cases}
\]
Consequently, after arranging the even and odd indices increasingly,
the matrix \(X\) is triangular with diagonal
\(2,6,\ldots,2m\). Thus
\[
 |\det X|=2^d m!!.
\]
The block \(Y\) has zero first row and first column: \(p_0=2e_0\)
is annihilated, and the coefficient of \(q_0=2e_m\) in its image is
zero. Delete this row and column and denote the remaining matrix by
\(Y_0\). After increasing reordering, its diagonal is
\(4,8,\ldots,4(d-1)\). Hence
\[
 |\det Y_0|=4^{d-1}(d-1)!. \tag{5}
\]

For the signs, the index of \(q_i\) is \(m\) minus the index of \(p_i\).
The two lists therefore have opposite orders. The signs of the
reorderings in \(X\) have product
\((-1)^{d(d-1)/2}\); in \(Y_0\), after removing the paired endpoint
indices, the product is
\((-1)^{(d-1)(d-2)/2}\). All the triangular diagonal entries are
positive. It follows that
\[
 \operatorname{sgn}(\det X\,\det Y_0)=(-1)^{d-1}. \tag{6}
\]

Since \(Be_0=e_0\), the first column of \(F_A\) is \(4e_0\).
Equation (3), with the first row and column removed, gives
\[
 \det Y_0=(-1/2)^{d-1}
     \det(\widetilde B-I)\frac{\det F_A}{4}. \tag{7}
\]
The already proved identity
\[
 \det(A+I)\det(B+I)=2^{3d-2q}
\]
and (3)--(4), (7) now yield
\[
 \det(A-I)\det(\widetilde B-I)
 =
 (-1)^{d-1}2^{\,1-d-2q}\det X\det Y_0.
 \tag{8}
\]
By (5)--(6), the right side is positive, of absolute value
\[
 2^{\,1-d-2q}\,2^d m!!\,
       4^{d-1}(d-1)!
 =2^{\,d-2q}m!,
\]
where \(m!=m!!(m-1)!!\) and
\((m-1)!!=2^{d-1}(d-1)!\).

Finally,
\[
 h_m'(1)=\det(I-A)\det(I-\widetilde B)
       =-\det(A-I)\det(\widetilde B-I),
\]
because the two determinants have total size \(2d-1\).
This proves (1). Combining its absolute value with
\(|\det(A-I)|=2^r m!!\) proves (2).

## Scope

Formula (1) determines the value at one of the residual characteristic
factor after removing its single linear factor \(x-1\). It provides
additional exact information relevant to the factorization question
in [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra).
It does not prove that the remaining positive reversal factor is
nonzero at three.

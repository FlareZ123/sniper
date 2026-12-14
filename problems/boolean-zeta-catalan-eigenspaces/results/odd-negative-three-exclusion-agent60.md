# A uniform exclusion of eigenvalue three in the negative reversal block

## Result and scope

Let \(m\geq1\) be odd, and let \(H_m=\operatorname{Sym}^m(u)+\operatorname{Sym}^m(\ell)\), where
\[
 u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad \ell=u^{\mathsf T}.
\]
Let \(H_{m,-}\) be its restriction to homogeneous polynomials antisymmetric under exchange of the two coordinates. Put
\[
 d=(m+1)/2,\qquad q=\left\lfloor\frac{m+3}{6}\right\rfloor,\qquad r=d-q.
\]
Then
\[
 \boxed{v_2\bigl(\det(3I-H_{m,-})\bigr)=r}. \tag{1}
\]
In particular, 3 is never an eigenvalue of this block. In the notation of the odd spectral structure note, this says
\[
 v_2(P_{m,-}(3))=r-1=\deg P_{m,-},
\]
because the removed factors contribute \(3^q\cdot2\).

This settles the negative-reversal-block part of the nonvanishing problem left in the odd Catalan assertion of [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra). The positive reversal block in odd degrees \(m\geq3\) remains. Reversal here is the standard reversal on each symmetric power. Determinant twists in the full tensor decomposition must be taken into account before translating reversal signs to the original Boolean tensor space.

## 1. Integral bases and the two block identities

Use the monomial basis \(e_i=e_0^{m-i}e_1^i\), \(0\leq i\leq m\). Then
\[
 U_{ij}=\mathbf1_{i\leq j}\binom ji,\qquad
 (U^{-1})_{ij}=\mathbf1_{i\leq j}(-1)^{j-i}\binom ji.
\]
Let \(J e_i=e_{m-i}\), and let \(K=\operatorname{Sym}^m(k)\), where
\[
 k=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
\]
Thus \(K e_i=(-1)^i e_{m-i}\). Define the integral bases
\[
 v_i=e_i+e_{m-i},\qquad
 w_i=K v_i=(-1)^i(e_{m-i}-e_i),\quad 0\leq i<d.
\]
The \(v_i\) span the positive reversal space; the \(w_i\) span the negative one. They give
\[
 K=\begin{pmatrix}0&-I\\I&0\end{pmatrix},\qquad
 H_m=\begin{pmatrix}A&0\\0&B\end{pmatrix}.
\]
Both \(A\) and \(B\) have integer entries. The matrix \(B\) is diagonally conjugate by signs to \(H_{m,-}\), so all their determinants coincide.

The identities established in the odd spectral structure note give
\[
 ABA=3A,\qquad BAB=3B,\qquad
 U=\frac12\begin{pmatrix}A&AB-2I\\2I-BA&B\end{pmatrix}. \tag{2}
\]
Both \(A\) and \(B\) have nullity \(q\), so their rank is \(r\).

## 2. A determinant product from the odd-to-even monomial block

The diagonal parity operator is \(Z=JK\), with \(Ze_i=(-1)^i e_i\), and \(ZUZ=U^{-1}\). In the \(v,w\) coordinates,
\[
 Z=\begin{pmatrix}0&-I\\-I&0\end{pmatrix},\qquad
 U^{-1}=\frac12\begin{pmatrix}B&2I-BA\\AB-2I&A\end{pmatrix}.
\]
The matrix \(U-U^{-1}\) carries the negative \(Z\)-space to the positive \(Z\)-space. In the bases
\[
 q_i=v_i+w_i,\qquad p_i=v_i-w_i,
\]
this map has matrix
\[
 X=\frac12(A-B+AB+BA-4I)
   =\frac12(A-I)(4I+B-BA). \tag{3}
\]
The factorization follows by expanding and using \(ABA=3A\).

The basis scaling in (3) is exact. If \(i\) is even then \(p_i=2e_i\) and \(q_i=2e_{m-i}\); if \(i\) is odd then \(p_i=2e_{m-i}\) and \(q_i=2e_i\). Thus the \(p_i\) are twice the even monomials in some order, and the \(q_i\) are twice the odd monomials in some order. The identical scaling of domain and codomain cancels in the representing matrix. Consequently \(|\det X|\) is the determinant magnitude of the odd-to-even block in the original monomial bases.

That block has entries
\[
 2\binom{2b+1}{2a}\quad(0\leq a,b<d),
\]
interpreted as zero when \(a>b\). It is upper triangular with diagonal \(2(2a+1)\), whence
\[
 |\det X|=2^d m!!. \tag{4}
\]

To evaluate the other determinant in (3), set \(P=BA/3\). It is a rank-\(r\) projection because \(BABA=3BA\), and \(PB=B\). Moreover \(\operatorname{im}P=\operatorname{im}B\), since both have rank \(r\). In the decomposition \(\operatorname{im}P\oplus\ker P\), the matrix \(4I+B-BA=4I+B-3P\) is block upper triangular, with diagonal blocks \(I+B|_{\operatorname{im}P}\) and \(4I_q\). Therefore
\[
 \det(4I+B-BA)=4^q\det(I+B). \tag{5}
\]
Combining (3)--(5),
\[
 \boxed{|\det(A-I)\det(B+I)|=2^{2r}m!!}. \tag{6}
\]
The odd integer \(m!!\) will make the two-adic valuation exact.

## 3. The ranks modulo two

All reductions in this section are over \(\mathbb F_2\). Let \(V=\operatorname{Sym}^m(\mathbb F_2^2)\), and let \(W=V^J\). Since \(m\) is odd, reversal pairs all monomials, and
\[
 W=\operatorname{im}(J-I)=\ker(J-I),\qquad \dim W=d.
\]
The reductions of the two integral parity bases coincide, since signs disappear. Thus the restrictions \(A\bmod2\) and \(B\bmod2\) are the same matrix representing \(H_m|_W\).

This matrix is idempotent. Indeed \(K=J\) modulo two and, with \(R=\operatorname{Sym}^m(uk)\),
\[
 H_m K=R+R^2,\qquad R^3=I.
\]
In characteristic two, \((R+R^2)^2=R+R^2\). Since \(J\) is the identity on \(W\), it follows that \(H_m^2=H_m\) on \(W\).

We next compute its nullity. Put \(T=\operatorname{Sym}^m(u^{-1}\ell)\). Over \(\mathbb F_2\), the underlying two-by-two matrix has order three and eigenvalues \(\omega,\omega^{-1}\) over \(\mathbb F_4\), where \(\omega^3=1\) and \(\omega\ne1\). Because \(H_m=U(I+T)\),
\[
 \ker H_m=V^T,
\]
whose dimension is the number of \(j\in\{0,\ldots,m\}\) for which \(m-2j\equiv0\pmod3\). Since \(m\) is odd, this number is \(2q\).

The projection
\[
 P_0=I+T+T^2
\]
onto \(V^T\) commutes with \(J\): in the two-by-two matrices \(J T J=T^{-1}\) modulo two, and this remains true in the symmetric power.

Here is an elementary way to halve the dimension. Write \(N=J-I\). On all of \(V\), \(\ker N=\operatorname{im}N\). If \(z\in V^T\cap\ker N\), choose \(y\in V\) with \(Ny=z\). Then
\[
 N(P_0y)=P_0Ny=P_0z=z,
\]
and \(P_0y\in V^T\). Thus kernel and image of \(N|_{V^T}\) also coincide. Rank-nullity on the \(2q\)-dimensional space \(V^T\) gives
\[
 \dim(V^T\cap W)=q.
\]
Therefore \(A\bmod2\) and \(B\bmod2\) are idempotents of rank \(d-q=r\). It follows that \(A-I\) and \(B+I\) both have nullity \(r\) modulo two.

## 4. Exact valuation and the shift from -1 to 3

An integral square matrix of nullity \(r\) modulo two has determinant divisible by \(2^r\). This follows by lifting Gaussian elimination over \(\mathbb F_2\) to unimodular integral row operations, so that \(r\) rows become even.

Apply this to \(A-I\) and \(B+I\). By (6), the valuation of their product is exactly \(2r\). Each factor already has valuation at least \(r\), so
\[
 v_2(\det(A-I))=v_2(\det(B+I))=r. \tag{7}
\]

We use one elementary congruence fact. If integral matrices \(C,D\) satisfy \(C\equiv D\pmod4\), if their common reduction modulo two has nullity \(r\), and if \(v_2(\det C)=r\), then \(v_2(\det D)=r\). Indeed, apply the same unimodular row operations to both matrices so that the last \(r\) rows are even, divide these rows by two, and reduce modulo two. The resulting matrices are still congruent; the first has odd determinant, and so does the second.

Now \(B-3I\equiv B+I\pmod4\). Equation (7) and the congruence fact prove
\[
 v_2(\det(B-3I))=r.
\]
This proves (1), including nonvanishing for every odd \(m\).

## 5. Exact determinants and restrictions on rational eigenvalues

The same matrices also give
\[
 \boxed{|\det(B+I)|=2^r,\quad
 |\det(A+I)|=2^{2r+q},\quad
 |\det(A-I)|=2^r m!!}. \tag{8}
\]
Here is the determinant identity needed in addition to (6)--(7). Put
\[
 \mathcal Q=
 \begin{pmatrix}4I-AB&A\\-B&4I-BA\end{pmatrix},
 \qquad
 S=\begin{pmatrix}I&I\\-I&I\end{pmatrix}.
\]
Expanding with \(ABA=3A\) and \(BAB=3B\) verifies
\[
 2(U+I)S=\mathcal Q
 \begin{pmatrix}A+I&0\\0&B+I\end{pmatrix}. \tag{9}
\]
The matrix \(AB\) has eigenvalue 3 with multiplicity \(r\) and eigenvalue zero with multiplicity \(q\). Thus \(D=4I-AB\) is invertible, has determinant \(4^q\), and satisfies \(D^{-1}A=A\). The Schur complement formula gives
\[
 \det\mathcal Q
 =\det D\,\det(4I-BA+BD^{-1}A)=4^{d+q}.
\]
Also \(\det S=2^d\), while unipotence of \(U\) gives \(\det(U+I)=2^{2d}\). Taking determinants in (9) yields the signed identity
\[
 \boxed{\det(A+I)\det(B+I)=2^{3d-2q}}. \tag{10}
\]
Both factors are nonzero integers. Their product is a power of two, so each absolute value is a power of two. Equation (7) determines the exponent for \(B+I\), and (10) determines the exponent for \(A+I\). Finally (6) determines \(|\det(A-I)|\). This proves (8).

For completeness, these identities sharply restrict all rational eigenvalues:
\[
 \boxed{\operatorname{spec}(B)\cap\mathbb Q
 \subseteq\{0,1,-3\}}, \tag{11}
\]
\[
 \boxed{\operatorname{spec}(A)\cap\mathbb Q
 \subseteq\{0\}\cup\{\,2^a-1,\,-2^a-1:a\geq2\,\}}. \tag{12}
\]
To see this, rational eigenvalues of integral matrices are integers. After removing the \(q\) zero roots, the characteristic polynomial of either block reduces modulo two to \((x+1)^r\), because the reduced blocks are rank-\(r\) idempotents. Every nonzero integer eigenvalue is therefore odd. Equation (8) further implies that its shift by 1 is a signed power of two.

The congruence argument in Section 4 excludes every integer eigenvalue of \(B\) congruent to 3 modulo four, since \(B-tI\equiv B+I\pmod4\) for such \(t\). Only \(1\) and \(-3\) remain among the nonzero shifted powers of two. Applying the same argument to \(A-I\) excludes every integer eigenvalue of \(A\) congruent to 1 modulo four. This removes \(1,-3\) from its possibilities and leaves (12).

## Remaining target

The negative reversal factor can now be removed completely from the unresolved condition for the odd Catalan multiplicity. The exact remaining statement is
\[
 \det(3I-H_{m,+})\ne0\qquad\text{for every odd }m\geq3.
\]
No claim of a proof of that positive-block assertion is made here.

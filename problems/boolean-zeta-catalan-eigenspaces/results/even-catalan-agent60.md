# Catalan eigenspaces of the symmetrized Boolean incidence matrix

## Status and scope

This note proves the even-dimensional assertion in Question 2 of Mare's [MathOverflow question 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra), posed on 18 August 2020. It also supplies the explicit Catalan-indexed basis requested in the even case of [MathOverflow question 400865](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers), posed on 2 August 2021. These are two formulations of the same original mathematical assertion, not two distinct solutions.

The proof is complete at author level. Independent persistent-identity review and a final literature decision are pending. It does not settle the claimed number of irreducible factors in Question 1 or the odd-dimensional eigenvalue-3 assertion in Question 3. The exact source statements and the currently visible comments and answers were checked on 14 December 2026.

## Theorem

Let \(B_n\) be the subsets of \([n]\), and let \(C_n\) be the matrix indexed by \(B_n\) with
\[
 (C_n)_{S,T}=\mathbf 1_{S\subseteq T}.
\]
Put \(M_n=C_n+C_n^{\mathsf T}\). For every integer \(r\geq1\),
\[
 \dim\ker(M_{2r}-2I)
 =\binom{2r}{r}-\binom{2r}{r-1}
 =\frac{1}{r+1}\binom{2r}{r}.
\]
As \(M_{2r}\) is real symmetric, this is also the multiplicity of \(x-2\) in its characteristic polynomial.

More precisely,
\[
 \ker(M_{2r}-2I)
 =\ker(C_{2r}-I)\cap\ker(C_{2r}^{\mathsf T}-I).
 \tag{1}
\]
This space has an explicit basis indexed by noncrossing perfect matchings of \([2r]\). Every basis vector is supported only on the middle layer of the Boolean lattice, and each of its nonzero coefficients is \(1\) or \(-1\).

There is also a spectral gap:
\[
 \operatorname{spec}(M_{2r})
 \subset(-\infty,-2)\cup[-1,1]\cup[2,\infty),
 \qquad 0\notin\operatorname{spec}(M_{2r}).
 \tag{2}
\]

## 1. A two-by-two identity detects the eigenvalue 2

Let \(V=(\mathbb R^2)^{\otimes n}\), with standard basis \(e_S\), where coordinate \(i\) is \(e_1\) when \(i\in S\) and \(e_0\) otherwise. Define
\[
 u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 \ell=u^{\mathsf T},\qquad
 k=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 a=uk=\begin{pmatrix}1&-1\\1&0\end{pmatrix}.
\]
The incidence definition gives \(C_n=u^{\otimes n}\). Write
\[
 U=u^{\otimes n},\quad L=\ell^{\otimes n},\quad
 K=k^{\otimes n},\quad R=a^{\otimes n},\quad M=U+L.
\]
Direct multiplication in dimension two gives
\[
 k^2=-I,\qquad a^3=-I,\qquad \ell k=-a^{-1}.
\]
For even \(n\), it follows that \(K\) is a symmetric orthogonal involution, \(R^3=I\), and
\[
 MK=R+R^{-1}=R+R^2.
\]
Consequently \((MK)^2=MK+2I\). Multiplying on the right by \(K\) yields
\[
 MKM=M+2K. \tag{3}
\]

Suppose \(Mv=2v\). Taking the inner product of (3) applied to \(v\) with \(v\), and using symmetry of \(M\), gives
\[
 4\langle v,Kv\rangle
 =2\|v\|^2+2\langle v,Kv\rangle.
\]
Thus \(\langle v,Kv\rangle=\|v\|^2\). Since \(K\) is orthogonal,
\[
 \|Kv-v\|^2=2\|v\|^2-2\langle v,Kv\rangle=0,
\]
so \(Kv=v\). Hence \((R+R^2)v=2v\). The operator
\[
 P=(I+R+R^2)/3
\]
satisfies \(RP=P\), and the preceding equation gives \(Pv=v\); therefore \(Rv=v\). Since \(U=RK\), we obtain \(Uv=v\), and then \(Lv=Mv-Uv=v\). This proves the nontrivial containment in (1). The converse follows immediately from \(M=U+L\).

For completeness, if \(Mv=\lambda v\) and \(v\ne0\), equation (3) gives
\[
 (\lambda^2-2)\langle v,Kv\rangle=\lambda\|v\|^2.
\]
Thus \(|\lambda|\leq|\lambda^2-2|\), which implies \(|\lambda|\leq1\) or \(|\lambda|\geq2\). If \(\lambda=-2\), equality gives \(Kv=-v\), while \((R+R^2)v=2v\) again gives \(Rv=v\). Therefore \(Uv=-v\), impossible because \(U\) is upper triangular with every diagonal entry equal to 1. Finally, \(Mv=0\) in (3) would give \(Kv=0\), also impossible. This proves (2).

## 2. Counting the common fixed space

Let
\[
 e=\begin{pmatrix}0&1\\0&0\end{pmatrix},\qquad f=e^{\mathsf T},
\]
and let \(e_i,f_i\) act on tensor coordinate \(i\) and as the identity on the other coordinates. Set
\[
 E=\sum_{i=1}^{n}e_i,\qquad F=\sum_{i=1}^{n}f_i.
\]
The operators acting on different coordinates commute. Since \(e^2=f^2=0\),
\[
 U=\exp(E),\qquad L=\exp(F).
\]
Both exponentials are finite polynomials. For any nilpotent operator \(N\), the factorization
\[
 \exp(N)-I=N\left(I+N/2!+N^2/3!+\cdots\right)
\]
shows that \(\ker(\exp(N)-I)=\ker N\), because the parenthesized polynomial has constant term 1 and is invertible. Accordingly, (1) identifies the eigenspace with \(\ker E\cap\ker F\).

Let \(V_j\) be the span of \(e_S\) with \(|S|=j\). We have
\[
 E(V_j)\subseteq V_{j-1},\qquad
 F(V_j)\subseteq V_{j+1},\qquad F=E^{\mathsf T},
\]
and direct calculation gives
\[
 [E,F]\big|_{V_j}=(n-2j)I. \tag{4}
\]
A vector annihilated by both \(E\) and \(F\) is annihilated by their commutator. When \(n=2r\), (4) therefore places it in \(V_r\).

Conversely, for \(v\in V_r\),
\[
 \|Fv\|^2-\|Ev\|^2
 =\langle v,[E,F]v\rangle=0.
\]
Thus \(Ev=0\) already implies \(Fv=0\), and
\[
 \ker E\cap\ker F=\ker(E:V_r\longrightarrow V_{r-1}).
\]
For \(w\in V_{r-1}\), (4) similarly yields
\[
 \|Fw\|^2=\|Ew\|^2+2\|w\|^2.
\]
Hence \(F:V_{r-1}\to V_r\) is injective. Since it is the transpose of \(E:V_r\to V_{r-1}\), the latter map is surjective. Its kernel dimension is
\[
 \dim V_r-\dim V_{r-1}
 =\binom{2r}{r}-\binom{2r}{r-1},
\]
as claimed.

## 3. An explicit noncrossing-matching basis

Let \(\pi\) be a noncrossing perfect matching of the ordered vertices \(1,\ldots,2r\). For each pair \(i<j\), place the alternating tensor
\[
 e_0^{(i)}\otimes e_1^{(j)}-e_1^{(i)}\otimes e_0^{(j)}
\]
on its two coordinates, and take the tensor product over the pairs, reordered into the original coordinate order. Denote the resulting vector by \(v_\pi\).

Equivalently, choose exactly one endpoint of every pair. The coefficient of the corresponding subset is \((-1)^b\), where \(b\) is the number of chosen left endpoints; every other coefficient is zero. In particular every supported subset has size \(r\).

For any two-by-two matrix \(g\),
\[
 (g\otimes g)(e_0\otimes e_1-e_1\otimes e_0)
 =\det(g)(e_0\otimes e_1-e_1\otimes e_0).
\]
Since \(\det u=\det\ell=1\), each \(v_\pi\) is fixed by both \(U\) and \(L\); hence it lies in the eigenvalue-2 space.

Order the tensor-basis words lexicographically with \(0<1\). The least word occurring in \(v_\pi\) has a 0 at each left endpoint and a 1 at each right endpoint, with coefficient 1. It is the Dyck word of \(\pi\). A noncrossing perfect matching is uniquely reconstructed from this word by the usual last-opened, first-closed matching rule. Thus the least words are distinct. If a nonzero linear combination of the \(v_\pi\) vanished, choose the least leading word among its nonzero summands. Only that summand can contribute to its coefficient, a contradiction. Therefore these vectors are linearly independent.

There are \(\binom{2r}{r}-\binom{2r}{r-1}\) such matchings: encode them by balanced words, and apply reflection at the first negative prefix to count the non-Dyck balanced words. Their number equals the dimension established above. They are consequently a basis. This gives the requested bijection directly.

## 4. Relation to prior suggestions and remaining questions

In comments on MO 369515, Richard Stanley observes that the symmetric-group action reduces the matrix to blocks associated with two-row representations. In his answer to MO 400865 he proposes, conditional on the Catalan dimension, that the even kernel is the representation indexed by \((r,r)\). Roland Bacher suggests a Temperley–Lieb interpretation. The identity (3) supplies the missing eigenvalue-exclusion step: it forces every eigenvector with eigenvalue 2 into the common fixed space, rather than merely constructing a Catalan-dimensional subspace inside it. The raising/lowering calculation and matching basis then finish the dimension and bijection claims.

The joint-centralizer statement mentioned in [MO 487192](https://mathoverflow.net/questions/487192/centraliser-algebra-of-a-poset) concerns a different space: the algebra commuting with both \(C_n\) and \(C_n^{\mathsf T}\). Its Temperley–Lieb description is compatible with this result but does not, by itself, identify a particular eigenspace of their sum.

The odd eigenvalue-3 assertion and the all-n irreducible-factor count require further arguments. Finite factorizations or numerical spectra are not a proof of either assertion.

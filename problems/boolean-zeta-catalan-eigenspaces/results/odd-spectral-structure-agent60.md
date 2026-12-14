# Odd symmetric-power blocks: zero and one, and the remaining eigenvalue-three question

## Scope

This note proves structural statements for the odd blocks of the Boolean incidence sum. It does **not** prove that 3 is absent in degrees greater than 1. That is the remaining step in Question 3 of [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra).

Let \(m\geq1\) be odd, and let \(U=\operatorname{Sym}^m(u)\), \(L=U^{\mathsf T}\), and \(M=U+L\), using the tensor-induced inner product. Here
\[
 u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 k=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 a=uk.
\]
The transpose statement refers to an orthonormal symmetric-tensor basis. The unnormalized monomial matrix is diagonally similar to it and has integral entries
\[
 H_m[i,j]=\mathbf1_{i\leq j}\binom ji+
 \mathbf1_{i\geq j}\binom{m-j}{m-i}.
\]

## 1. Two parity blocks are generalized inverses

Set \(K=\operatorname{Sym}^m(k)\) and \(R=\operatorname{Sym}^m(a)\). Since \(m\) is odd,
\[
 K^{\mathsf T}=-K,\quad K^2=-I,\quad R^3=-I,\quad MK=R+R^2.
\]
Consequently
\[
 (MK)^3=-3MK,\qquad MKMKM=-3M. \tag{1}
\]
The identity
\[
 R=\frac{MK-(MK)^2-2I}{2}
\]
follows by substituting \(MK=R+R^2\) and \(R^3=-I\). Since \(U=-RK\), it yields
\[
 U-L=2K-MKM. \tag{2}
\]

Let \(J=\operatorname{Sym}^m\begin{pmatrix}0&1\\1&0\end{pmatrix}\). The involution \(J\) commutes with \(M\), anticommutes with \(K\), and has two parity spaces of equal dimension \((m+1)/2\). Choose an orthonormal basis of the positive space and its image under \(K\) as a basis of the negative space. In these coordinates,
\[
 J=\begin{pmatrix}I&0\\0&-I\end{pmatrix},\qquad
 K=\begin{pmatrix}0&-I\\I&0\end{pmatrix},\qquad
 M=\begin{pmatrix}A&0\\0&B\end{pmatrix},
\]
where \(A,B\) are real symmetric. Equation (1) is precisely
\[
 \boxed{ABA=3A,\qquad BAB=3B}. \tag{3}
\]
Equation (2) then gives
\[
 \boxed{U=\frac12
 \begin{pmatrix}
 A&AB-2I\\
 2I-BA&B
 \end{pmatrix}}. \tag{4}
\]
In particular \(A\) and \(B\) have the same rank, by the two inclusions in (3).

## 2. Eigenvalue one is simple; minus one is absent

The unipotent \(U\) has a one-dimensional fixed space on \(\operatorname{Sym}^m(\mathbb R^2)\). For example, its logarithm is the usual raising operator, a single nilpotent Jordan block of length \(m+1\).

If \(Av=v\), (3) gives \(ABv=3v\), and (4) shows
\[
 U(v,v)=(v,v).
\]
If \(Bv=v\), then \(BAv=3v\), and similarly
\[
 U(-v,v)=(-v,v).
\]
These two embeddings of the respective eigenvalue-one spaces into \(\ker(U-I)\) have disjoint images. Thus the total multiplicity of 1 in \(M\) is at most one. On the other hand,
\[
 M(e_0^{\otimes m}-e_1^{\otimes m})
 =e_0^{\otimes m}-e_1^{\otimes m},
\]
as follows by cancellation of the two expansions of \((e_0+e_1)^{\otimes m}\). Hence 1 is simple, and lies in the negative reversal space.

Likewise, if \(Av=-v\), then \(ABv=3v\) and
\[
 U(v,-v)=-(v,-v).
\]
If \(Bv=-v\), then \(BAv=3v\) and
\[
 U(v,v)=-(v,v).
\]
Both contradict unipotence. Therefore \(-1\) is absent.

This proof of absence of \(-1\) works on every odd tensor power, even before decomposition into symmetric powers; the proof of simplicity uses the single Jordan block on a symmetric power.

## 3. Exact nullity and the canonical residual factors

Let \(t=u^{-1}u^{\mathsf T}\). Its eigenvalues are \(\zeta,\zeta^{-1}\), where \(\zeta=e^{i\pi/3}\). Since
\[
 M=U\bigl(I+\operatorname{Sym}^m(t)\bigr),
\]
its nullity is the number of indices \(0\leq j\leq m\) satisfying
\[
 m-2j\equiv3\pmod6.
\]
For odd \(m\), this number is
\[
 z_m=2q_m,\qquad q_m=\left\lfloor\frac{m+3}{6}\right\rfloor.
\]
By equal ranks of \(A\) and \(B\), each reversal block has nullity \(q_m\).

Put \(d=(m+1)/2\). The characteristic polynomial therefore has the canonical factorization
\[
 \boxed{h_m(x)=x^{2q_m}(x-1)P_{m,+}(x)P_{m,-}(x)}, \tag{5}
\]
where the two residual factors are monic integral and
\[
 \deg P_{m,+}=d-q_m,\qquad
 \deg P_{m,-}=d-q_m-1.
\]
They come directly from the positive and negative reversal subspaces, using the integral bases \(e_i+e_{m-i}\) and \(e_i-e_{m-i}\). Both residual factors are nonzero at \(0,1,-1\). This is an exact factorization; irreducibility is not asserted.

The first examples are
\[
 P_{1,+}=x-3,\quad P_{1,-}=1;\qquad
 P_{3,+}=x-7,\quad P_{3,-}=1;
\]
\[
 P_{5,+}=x^2-14x-47,\quad P_{5,-}=x+3;
\]
\[
 P_{7,+}=x^3-29x^2-485x-327,\quad
 P_{7,-}=x^2+14x+9.
\]

For the full Boolean matrix in odd dimension \(n\), the same cyclic-order computation gives
\[
 \dim\ker M_n=\sum_{\substack{0\leq j\leq n\\n-2j\equiv3\ (6)}}\binom nj
 =\frac{2^n-2}{3}.
\]
The final equality follows from the three-term root-of-unity filter: with \(\omega=e^{2\pi i/3}\), the two nontrivial terms have real sum \(-2\). The standard symmetric-power decomposition and the simplicity of 1 in each odd block also give
\[
 \dim\ker(M_n-I)=\binom{n}{(n-1)/2},
\]
by telescoping the multiplicities \(\binom nj-\binom n{j-1}\).

## 4. The precise remaining obstruction

The degree-one block contributes eigenvalue 3 with multiplicity
\[
 \binom n{(n-1)/2}-\binom n{(n-3)/2}
 =\mathrm{Cat}_{(n+1)/2}.
\]
Thus the desired odd Catalan multiplicity is equivalent to proving
\[
 P_{m,+}(3)P_{m,-}(3)\ne0
 \quad\text{for every odd }m\geq3.
\]
Equations (3)--(4) expose this as a problem about symmetric generalized inverses whose assembled matrix \(U\) is a single unipotent Jordan block. They prove the exact behavior at \(0,1,-1\), but the arguments above do not establish the needed behavior at 3.

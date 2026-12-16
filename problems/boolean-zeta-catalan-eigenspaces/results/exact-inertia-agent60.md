# Exact inertia of the Boolean comparability matrix

Let \(C_n(S,T)=\mathbf1_{S\subseteq T}\), and put \(M_n=C_n+C_n^{\mathsf T}\).
The following formulas determine every positive, negative, and zero
eigenvalue count, with multiplicity. They give additional exact
spectral information for the Boolean characteristic-polynomial
question in [MO 369515](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra).

## Theorem

For even \(n\geq2\), the inertia of \(M_n\) is
\[
 \boxed{
 \begin{aligned}
 N_+(n)&=2^{n-1}+2\cdot3^{n/2-1},\\
 N_-(n)&=2^{n-1}-2\cdot3^{n/2-1},\\
 N_0(n)&=0.
 \end{aligned}} \tag{1}
\]
For odd \(n\geq1\), it is
\[
 \boxed{
 \begin{aligned}
 N_+(n)&=(2^n+1)/3+3^{(n-1)/2},\\
 N_-(n)&=(2^n+1)/3-3^{(n-1)/2},\\
 N_0(n)&=(2^n-2)/3.
 \end{aligned}} \tag{2}
\]

## A common congruence

Write
\[
 u=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 \ell=u^{\mathsf T},\qquad
 k=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
\]
Let \(g\) be the positive symmetric square root of
\[
 g^2=\frac1{\sqrt3}\begin{pmatrix}2&1\\1&2\end{pmatrix}.
\]
This matrix is positive definite with determinant one. Thus
\(\det g=1\) and \(gkg=k\). For the rotation
\[
 R=\frac{\sqrt3}{2}I-\frac12 k
\]
through angle \(-\pi/6\), direct multiplication gives
\[
 u=gRg,\qquad \ell=gR^{\mathsf T}g. \tag{3}
\]
Indeed the symmetric part of \(gRg\) is
\(\frac12\begin{pmatrix}2&1\\1&2\end{pmatrix}\), and its
skew-symmetric part is \(-k/2\).

Since \(C_n=u^{\otimes n}\), equation (3) implies
\[
 M_n=g^{\otimes n}
 \left(R^{\otimes n}+(R^{\mathsf T})^{\otimes n}\right)
 g^{\otimes n}. \tag{4}
\]
Sylvester's law of inertia reduces the problem to the middle
real symmetric matrix. Over the complex numbers, its eigenvalues are
\[
 2\cos\!\left(\frac{(n-2j)\pi}{6}\right),
 \qquad 0\leq j\leq n,
\]
with multiplicity \(\binom nj\). The trace identities
\[
 \sum_{j=0}^n\binom nj
 \cos\!\left((n-2j)\theta\right)=(2\cos\theta)^n
 \tag{5}
\]
evaluate the needed counts.

For odd \(n\), each displayed cosine is \(0\) or
\(\pm\sqrt3/2\). Hence the signature is
\[
 N_+(n)-N_-(n)
 =\frac2{\sqrt3}(\sqrt3)^n
 =2\cdot3^{(n-1)/2}.
\]
For every odd integer \(a\),
\[
 \mathbf1_{\cos(a\pi/6)=0}
 =\frac{1-2\cos(a\pi/3)}3.
\]
Summing with (5) at \(\theta=\pi/3\) gives
\(N_0(n)=(2^n-2)/3\). Combining signature and rank proves (2).

For even \(n\), none of the cosines vanish. For every even integer
\(a\),
\[
 \operatorname{sgn}\cos(a\pi/6)
 =\frac43\cos(a\pi/6)-\frac13\cos(a\pi/2).
\]
Equation (5) gives signature \(4\cdot3^{n/2-1}\), since
\((2\cos(\pi/2))^n=0\). Combining with dimension \(2^n\)
proves (1).

## Each symmetric-power block

The same congruence applies to the block
\[
 H_m=\operatorname{Sym}^m(u)+\operatorname{Sym}^m(\ell)
\]
for the standard invariant Euclidean inner product
\(\langle e_i,e_j\rangle=\delta_{ij}/\binom mi\).
The middle matrix has one eigenvalue
\[
 2\cos\!\left(\frac{(m-2j)\pi}{6}\right)
\]
for each \(j=0,\ldots,m\). Thus its inertia is given by these
unweighted sign counts.

There is a further refinement for odd \(m\). Let \(J\) exchange the
two variables, and let \(A,B\) be the positive and negative reversal
blocks of \(H_m\). The matrix \(g\) commutes with the underlying
exchange matrix, so the congruence preserves each reversal space.
For each positive odd weight \(a\leq m\), the rotation weights
\(a,-a\) form a real two-dimensional space. Reversal has one positive
and one negative eigenline in that space, and the symmetric rotation
sum acts there by the scalar \(2\cos(a\pi/6)\). Therefore \(A\)
and \(B\) have exactly the same inertia.

In explicit terms, with \(d=(m+1)/2\), each of \(A,B\) has
\[
 \boxed{
 \begin{aligned}
 p_m&=\left\lfloor\frac{d+5}{6}\right\rfloor
          +\left\lfloor\frac d6\right\rfloor,\\
 n_m&=\left\lfloor\frac{d+3}{6}\right\rfloor
          +\left\lfloor\frac{d+2}{6}\right\rfloor,\\
 z_m&=\left\lfloor\frac{m+3}{6}\right\rfloor.
 \end{aligned}} \tag{6}
\]
These count the sign pattern \(+,0,-,-,0,+\), repeated over the
positive odd weights. The determinant signs in the accompanying
odd spectral notes are consistent with these formulas.

This congruence preserves inertia, not the numerical eigenvalues of
\(M_n\) or \(H_m\). In particular, it does not by itself exclude an
eigenvalue at three.

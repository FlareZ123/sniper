# Commutative stable-range-one corners

## Theorem

Let \(R\) be a unital ring in which every element is a sum of a commuting von Neumann regular element and a unit. Suppose \(e^2=e\in R\) and \(S=eRe\) is commutative of stable range one. Then \(S\) is strongly clear in the strongly-regular sense, and therefore also in the unit-regular sense.

If every element of \(R\) is instead assumed to be a sum of two commuting units, then every element of \(S\) is a sum of two units.

In particular the conclusions apply to **all commutative semilocal corners**. This is a separate sufficient class for the corner question, complementary to the finite-minimal-prime and regular-total-quotient results. It does not settle arbitrary corners.

Here stable range one means: whenever \(bS+iS=S\), there is \(t\in S\) such that \(b+it\) is a unit of \(S\).

## Proof

Fix \(a\in S\), and choose an ambient decomposition

\[
a=r+u,\qquad ryr=r,\qquad u\in U(R),\quad ru=ur.
\]

Write \(f=1-e\) and use Peirce blocks

\[
u=\begin{pmatrix}b&m\\n&d\end{pmatrix},
\qquad
u^{-1}=\begin{pmatrix}c&p\\q&h\end{pmatrix}.
\]

Commutation with the supported element \(a\) gives

\[
ab=ba,\qquad am=0,\qquad na=qa=0.
\]

The upper-left block of \(uu^{-1}=1\) is

\[
bc+mq=e.
\]

Thus \(bS+(mq)S=S\). Stable range one supplies \(t\in S\) such that

\[
b'=b+mqt\in U(S).
\]

Consider the invertible elementary element

\[
Q=\begin{pmatrix}e&0\\qt&f\end{pmatrix}.
\]

As \(S\) is commutative, \(qta=qat=0\). Therefore

\[
aQ=Qa=a.
\]

Consequently

\[
a=rQ+uQ
\]

is again a commuting regular-plus-unit decomposition: \(rQ\) is regular by multiplication by a unit, \(uQ\) is a unit, and \(uQ\) commutes with \(a\), hence with \(rQ=a-uQ\). Its unit summand has blocks

\[
uQ=\begin{pmatrix}b'&m\\n'&d\end{pmatrix},
\qquad n'=n+dqt.
\]

Because \(uQ\) commutes with \(a\), we have \(am=0\), \(n'a=0\), and \(ab'=b'a\).

Put

\[
y_0=(b')^{-1}m,
\qquad z_0=n'(b')^{-1},
\qquad s=d-n'(b')^{-1}m.
\]

The elementary matrices

\[
L=\begin{pmatrix}e&0\\-z_0&f\end{pmatrix},
\qquad
P=\begin{pmatrix}e&-y_0\\0&f\end{pmatrix}
\]

satisfy

\[
L(uQ)P=\begin{pmatrix}b'&0\\0&s\end{pmatrix}.
\]

Hence \(s\) is a unit of \(fRf\). The annihilation relations give \(ay_0=0\) and \(z_0a=0\), so \(LaP=a\). Therefore

\[
L(rQ)P
=\begin{pmatrix}a-b'&0\\0&-s\end{pmatrix}.
\]

This element is regular, since regularity is invariant under left and right multiplication by units. Taking the upper-left block of an inner-inverse identity shows that \(x=a-b'\) is regular in \(S\). In a commutative ring, every regular element is group-invertible. Thus

\[
a=x+b'
\]

is a commuting strongly-regular-plus-unit decomposition in \(S\).

Under the stronger two-unit hypothesis, \(r\) is itself a unit. Then \(L(rQ)P\) is a unit, so its upper-left block \(x\) is a unit of \(S\). This proves the two-unit conclusion. \(\square\)

## Why commutative semilocal corners qualify

For completeness, stable range one in the commutative semilocal case follows directly from finite CRT. Suppose \(bS+iS=S\), and list the finitely many maximal ideals. In a residue field where \(i=0\), the residue of \(b\) is already nonzero. In every other residue field, choose a residue of \(t\) different from \(-b/i\). There is always such a choice, even over \(\mathbb F_2\). The Chinese remainder theorem realizes these finitely many choices simultaneously. Then \(b+it\) belongs to no maximal ideal, so is a unit.

No assertion is made that an arbitrary corner has stable range one. The proof pinpoints its use: it permits an elementary modification of the ambient decomposition which makes the compressed unit genuinely invertible, while the supported element \(a\) remains fixed.

[RS] O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, §6 Question 1. https://arxiv.org/html/2612.05413v1

Stable range one, the semilocal CRT fact, and elementary Schur elimination are background. This note records their explicit application to the source corner question; it is not an unrestricted solution or an independently persistently reviewed claim.

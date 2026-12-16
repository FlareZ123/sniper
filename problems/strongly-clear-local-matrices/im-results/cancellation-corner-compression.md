# Compression of strong-clear decompositions at one-sided nonzerodivisors

## Theorem

Let \(R\) be any unital ring, let \(e^2=e\in R\), and let \(S=eRe\). Suppose \(a\in S\) is a left nonzerodivisor in \(S\), meaning

\[
az=0,\ z\in S\quad\Longrightarrow\quad z=0.
\]

Then:

1. If \(a\) is strongly clear in the strongly-regular sense in \(R\), it has the same property in \(S\).
2. If \(a\) is strongly clear in the unit-regular sense in \(R\), it has the same property in \(S\).
3. If \(a\) is a sum of two commuting units of \(R\), it is a sum of two commuting units of \(S\).

The statements also hold for right nonzerodivisors, by passing to opposite rings. No abelian or Rickart hypothesis is imposed on the corner. This is an elementwise compression theorem under cancellation, not a proof of inheritance by arbitrary corners in Romaniv–Sagan's Question 1.

## Compression of the centralizer

Let \(C=\operatorname{comm}_R(a)\). For \(v,w\in C\),

\[
evwe-(eve)(ewe)=ev(1-e)we\in S.
\]

Multiplying on the left by \(a\) gives zero, since \(av=va\) and \(a(1-e)=0\). Cancellation gives

\[
evwe=(eve)(ewe).
\]

Thus \(\pi:C\to S\), \(\pi(v)=eve\), is a unital ring homomorphism, with identity sent to \(e\). Its image commutes with \(a\). Units of \(C\) map to units of \(S\).

If \(a=r+u\) is an SR-strong-clear decomposition, the group inverse \(r^{\#}\) belongs to \(C\): a group inverse commutes with every element commuting with \(r\), in particular with \(a\). The defining group-inverse identities therefore descend through \(\pi\). The compressed regular part \(ere\) is group-invertible, \(eue\) is a unit, and they commute. This proves part 1. Part 3 follows immediately by applying \(\pi\) to the two units.

The homomorphism argument alone does not establish part 2, because a unit inner inverse for \(r\) need not lie in \(C\). We address that point by block elimination.

## Two elementary unit-regularity lemmas

**Lemma A.** Unit-regularity is invariant under multiplication on either side by units. Explicitly, if \(xvx=x\) with \(v\) a unit, and \(p,q\) are units, then

\[
(pxq)(q^{-1}vp^{-1})(pxq)=pxq.
\]

The converse follows by reversing the multiplications.

**Lemma B (the Lam–Murray corner criterion, one direction).** Put \(f=1-e\). If the block-diagonal element \(x+f\), with \(x\in eRe\), is unit-regular in \(R\), then \(x\) is unit-regular in \(eRe\). This is prior background [LM], not a new lemma.

**Proof.** Choose an invertible block matrix \(W\) satisfying

\[
\begin{pmatrix}x&0\\0&f\end{pmatrix}
W
\begin{pmatrix}x&0\\0&f\end{pmatrix}
=\begin{pmatrix}x&0\\0&f\end{pmatrix}.
\]

Its blocks satisfy

\[
W_{22}=f,\quad xW_{12}=0,\quad W_{21}x=0,
\quad xW_{11}x=x.
\]

Since \(W_{22}=f\) is the identity in the complementary corner and \(W\) is invertible, its Schur complement

\[
v=W_{11}-W_{12}W_{21}
\]

is a unit in \(eRe\). The displayed annihilation identities give \(xvx=x\). \(\square\)

The same conclusion holds if the complementary block is any unit, by Lemma A. Notice the invertibility of that block: adjoining a zero block does not in general reflect unit-regularity.

## The unit-regular compression proof

Write a UR-strong-clear decomposition in Peirce blocks:

\[
a=r+u,\qquad
u=\begin{pmatrix}b&m\\n&d\end{pmatrix},
\qquad
r=\begin{pmatrix}x&-m\\-n&-d\end{pmatrix},
\qquad x=a-b.
\]

The centralizer homomorphism above shows that \(b=eue\) is a unit of \(S\). Commutation with \(a\) gives

\[
ab=ba,\qquad am=0,\qquad na=0.
\]

Put

\[
y=b^{-1}m,\qquad z=nb^{-1},
\qquad s=d-nb^{-1}m.
\]

Because \(u\) and \(b\) are invertible, Schur elimination shows that \(s\) is a unit of \((1-e)R(1-e)\). Moreover,

\[
xy=(a-b)b^{-1}m=-m,
\qquad
zx=nb^{-1}(a-b)=-n.
\]

Multiplying \(r\) on the left and right by the invertible elementary block matrices

\[
L=\begin{pmatrix}e&0\\-z&1-e\end{pmatrix},
\qquad
Q=\begin{pmatrix}e&-y\\0&1-e\end{pmatrix}
\]

gives

\[
LrQ=\begin{pmatrix}x&0\\0&-s\end{pmatrix}.
\]

Indeed, its lower-right block is \(-d-zxy=-d+nb^{-1}m=-s\). By Lemma A this block-diagonal element is unit-regular. Its complementary block \(-s\) is invertible, so Lemma B implies that \(x\) is unit-regular in \(S\). Finally \(a=x+b\), and \(ab=ba\) gives \(xb=bx\). This proves part 2. \(\square\)

## Relevance and remaining boundary

Any counterexample to ring-level corner inheritance must involve a bad corner element which is a zero divisor on both sides: one-sided nonzerodivisor witnesses cannot disappear in an ambient strong-clear ring. In particular, an algebraic unilateral shift in an endomorphism ring, which is injective and hence left cancellative as an endomorphism, cannot supply such a disappearing witness.

The theorem does not prove that every bad corner has a one-sided nonzerodivisor witness. That missing assertion is not assumed. The unrestricted corner question remains open within this work.

[RS] O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, §6 Question 1. https://arxiv.org/html/2612.05413v1

[LM] T. Y. Lam and W. Murray, *Unit regular elements in corner rings*, Bulletin of the Hong Kong Mathematical Society 1 (1997), no. 1, 61–65; arXiv:1402.6271. The equivalence between unit-regularity of \(x\) in \(eRe\) and of \(x+(1-e)\) in \(R\) is also explicitly restated as Lemma 4.5 in P. Ara, K. Goodearl, P. P. Nielsen, E. Pardo, and F. Perera, *The separativity problem in terms of varieties and diagonal reduction*. https://arxiv.org/abs/1402.6271 ; https://mathdept.byu.edu/~pace/SepVarDiag_web.pdf

All block calculations above are exact identities in arbitrary unital rings. No machine-formalized proof or independent persistent review is claimed by this support-agent note.

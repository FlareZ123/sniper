# Strong clearness of abelian Rickart corners

## Statement and boundary

Call a ring \(R\) a **commuting regular-plus-unit ring** if each \(a\in R\) admits

\[
a=r+u,\qquad ryr=r\text{ for some }y\in R,
\qquad u\in U(R),\quad ru=ur.
\]

This hypothesis is implied by either of the strongly-clear ring properties in Romaniv–Sagan [RS]. It uses only von Neumann regularity of the first summand, not unit-regularity or group invertibility.

A ring is called **abelian** here when every idempotent is central; it need not be commutative. A ring \(S\) is **right Rickart** when the right annihilator of every element is generated as a right ideal by an idempotent.

**Theorem.** Let \(R\) be a commuting regular-plus-unit ring, let \(e^2=e\in R\), and suppose \(S=eRe\) is abelian and right Rickart. Then \(S\) is strongly clear in the strongly-regular sense, and therefore also in the unit-regular sense.

In particular this holds whenever the corner \(S\) is a commutative Rickart ring, a commutative integral domain, or even a noncommutative domain.

This proves a corner-inheritance subclass of [RS, §6, Question 1]. It does **not** prove inheritance by arbitrary corners. The global strong-clearness hypothesis is used only to obtain a decomposition of the particular element being compressed.

## Compression at a nonzerodivisor

**Lemma 1.** Let \(e^2=e\in R\), let \(S=eRe\), and let \(a\in S\) be a two-sided nonzerodivisor in \(S\). Suppose

\[
a=r+u,\qquad ryr=r,\qquad u\in U(R),\quad ru=ur.
\]

Then the compressed elements \(b=eue\) and \(x=ere=a-b\) satisfy:

* \(b\) is a unit of \(S\), with inverse \(eu^{-1}e\);
* \(x\) is von Neumann regular in \(S\);
* \(xb=bx\).

**Proof.** Write Peirce blocks relative to \(e\) as

\[
u=\begin{pmatrix}b&m\\n&d\end{pmatrix},
\qquad
u^{-1}=\begin{pmatrix}c&p\\q&h\end{pmatrix}.
\]

Both \(u\) and \(u^{-1}\) commute with the supported element
\(\left(\begin{smallmatrix}a&0\\0&0\end{smallmatrix}\right)\). Therefore

\[
am=ap=0,\qquad na=qa=0,\qquad ab=ba.
\]

The products \(mq,pn\in S\) are annihilated on the left by \(a\), so they vanish. The upper-left blocks of \(uu^{-1}=1\) and \(u^{-1}u=1\) now give

\[
bc=cb=e.
\]

Thus \(b\) is a unit of \(S\).

Since

\[
r=\begin{pmatrix}x&-m\\-n&-d\end{pmatrix},
\]

the upper-left block of \(ryr=r\), writing \(y=(y_{ij})\), is

\[
xy_{11}x-xy_{12}n-my_{21}x+my_{22}n=x.
\]

The term \(xy_{12}n\in S\) is annihilated on the right by \(a\). The other two cross terms are annihilated on the left by \(a\). Two-sided cancellation by \(a\) makes all three cross terms vanish. Hence

\[
xy_{11}x=x,
\]

which proves regularity of \(x\) in \(S\). Finally \(ab=ba\) and \(x=a-b\) imply \(xb=bx\). \(\square\)

This lemma does not claim that compression of an arbitrary ambient unit or arbitrary ambient regular element has the same property. The commutation with \(a\) and cancellation by \(a\) are essential to its proof.

## Two elementary abelian-ring facts

**Lemma 2.** Every von Neumann regular element of an abelian ring is group-invertible.

**Proof.** Suppose \(xyx=x\), and put \(p=xy\), \(q=yx\). Both \(p,q\) are idempotents, hence central. From \(x=xq=px\),

\[
p=xy=xqy=qxy=qp,
\qquad
q=yx=ypx=pyx=pq.
\]

Consequently \(p=q\), so \(xy=yx\). Set \(z=yxy\). Direct multiplication gives

\[
xz=zx=p,
\qquad xzx=x,
\qquad zxz=z.
\]

Thus \(z\) is the group inverse of \(x\). \(\square\)

**Lemma 3.** In an abelian right Rickart ring \(S\), for every \(a\in S\) there is a central idempotent \(f\) with

\[
af=fa=0,
\]

such that \(a\) is a two-sided nonzerodivisor of \((1-f)S\).

**Proof.** First, \(S\) is reduced. If \(w^2=0\), write \(\operatorname{ann}_r(w)=gS\) with \(g^2=g\). Since \(w\in gS\), centrality of \(g\) gives \(w=gw=wg=0\). Absence of nonzero square-zero elements implies absence of all nonzero nilpotents. It also implies reversibility: if \(xy=0\), then \((yx)^2=y(xy)x=0\), so \(yx=0\).

Now write \(\operatorname{ann}_r(a)=fS\), where \(f\) is a central idempotent, and put \(h=1-f\). We have \(af=fa=0\), so \(a\in hS\). If \(az=0\) for \(z\in hS\), then \(z\in fS\cap hS=0\). If \(za=0\), reversibility gives \(az=0\), and again \(z=0\). Thus \(a\) is a two-sided nonzerodivisor on \(hS\). \(\square\)

## Proof of the theorem

Fix \(a\in S\). If \(a=0\), the decomposition \(0=(-e)+e\) uses two commuting units of \(S\), so assume otherwise. Use Lemma 3 to choose a central idempotent \(f\in S\) and put \(h=e-f\), with \(a\in hS\) a two-sided nonzerodivisor there.

Since \(h\le e\),

\[
hRh=h(eRe)h=hSh=hS.
\]

Obtain a commuting regular-plus-unit decomposition of \(a\) in the ambient ring \(R\), and apply Lemma 1 with corner idempotent \(h\). It gives

\[
a=x+b\quad\text{in }hS,
\]

where \(b\in U(hS)\), \(x\) is regular in \(hS\), and \(xb=bx\). The ring \(hS\) is abelian, because it is a direct factor of the abelian ring \(S\). Lemma 2 therefore makes \(x\) group-invertible in \(hS\).

Extend the decomposition to \(S=hS\times fS\) by

\[
a=(x-f)+(b+f).
\]

The second summand is a unit, with inverse \(b^{-1}+f\). The first is group-invertible, with group inverse \(x^{\#}-f\). The two summands commute. This is the asserted strongly-regular strong-clear decomposition. \(\square\)

For a domain, the argument simplifies: the only annihilator idempotents are 0 and 1, every nonzero \(a\) already satisfies the cancellation hypothesis of Lemma 1, and its compressed regular part is either zero or a unit.

## What remains unresolved

For a general corner, Peirce compression yields products of compressed inverse candidates differing from the identity by elements annihilated by \(a\). Such terms cannot be discarded without cancellation or a suitable annihilator decomposition. Nor can unit-regularity of arbitrary supported elements simply be assumed to descend to corners. These are obstacles in the proof, not counterexamples to inheritance. No general affirmative answer or counterexample to [RS, Question 1] is claimed here.

## Source comparison

[RS] O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, §6 Question 1. https://arxiv.org/html/2612.05413v1

The bounded primary comparison included the 2017 paper *Strong 2-sum 3×3 matrices over commutative local rings*, whose first corner proposition is the forward implication from a decomposition in a corner to a decomposition in the ambient ring, and its special triangular-matrix corner results. These do not state the theorem above. Papers using “strongly r-clean” define a different decomposition, regular plus idempotent, and are not being treated as references for the present regular-plus-unit property. The elementary facts in Lemmas 2–3 are background ring theory; novelty is not claimed for those facts.

This is a self-contained mathematical proof, not a separately machine-formalized certificate. It remains a partial answer to the source's unrestricted corner question.

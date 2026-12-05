# Strong clearness of semilocal corners

## Theorem and scope

Let \(R\) be a unital ring, let \(e^2=e\in R\), and put \(S=eRe\). Suppose that \(S\) is semilocal; commutativity is not required. If every element of \(R\) is the sum of a commuting von Neumann regular element and a unit, then every element of \(S\) is the sum of a commuting **unit-regular** element and a unit.

Moreover, **strong clearness in each of the two senses passes to every semilocal corner in the same sense**. If every element of \(R\) is a sum of two commuting units, the same is true of \(S\).

Thus the source corner question has an affirmative answer whenever the corner is semilocal, without commutativity or semilocality assumptions on the ambient ring. The theorem does not assert inheritance by unrestricted corners. The ordinary-regular ambient hypothesis in the first paragraph yields the UR conclusion; the matching SR conclusion uses the additional group inverse, as proved in Section 4.

## 1. Classical semilocal facts

A unital ring \(T\) has right stable range one if, whenever \(bT+iT=T\), some \(t\in T\) makes \(b+it\) a unit. Every semilocal ring has this property (Bass's theorem). Here is a proof of the case needed below. Modulo the Jacobson radical, work separately in the finitely many simple factors \(\operatorname{End}_D(V)\), with \(V\) finite-dimensional over a division ring. The unimodular relation gives

\[
\operatorname{im}b+\operatorname{im}i=V.
\]

Choose a complement \(W\subseteq\operatorname{im}i\) of \(\operatorname{im}b\). Since \(\dim W=\dim\ker b\), choose a linear map \(t\) on \(\ker b\) such that \(it\) maps \(\ker b\) isomorphically to \(W\), and set \(t=0\) on a complement of \(\ker b\). Then \(b+it\) is invertible. Make this choice in every factor and lift \(t\) to \(T\). Invertibility modulo the Jacobson radical implies invertibility in \(T\).

For any \(a\in S\), its centralizer

\[
C=C_S(a)=\{z\in S:za=az\}
\]

is a unital, inverse-closed subring of \(S\): the inverse in \(S\) of any invertible element commuting with \(a\) also commutes with \(a\). The inclusion \(C\hookrightarrow S\) is therefore a local homomorphism in the terminology of Camps and Dicks. Their Corollary 2 states that a ring admitting a local homomorphism to a semilocal ring is semilocal. Consequently both \(C\) and \(S\) have stable range one. This is the only use of the Camps–Dicks theorem.

We also recall, with proof, the standard consequence that every regular element of a stable-range-one ring is unit-regular. If \(x=xyx\), set \(p=xy\), an idempotent. The equality

\[
xy+(1-p)=1
\]

allows one to choose \(t\) such that \(v=x+(1-p)t\) is a unit. Then \(pv=x\), and hence

\[
xv^{-1}x=p^2v=x.
\]

## 2. Making the compressed unit invertible

Fix \(a\in S\). Choose an ambient decomposition

\[
a=r+u,\qquad ryr=r,\qquad u\in U(R),\quad ru=ur.
\]

We view \(a\) as the supported element with Peirce blocks \(\operatorname{diag}(a,0)\). Write \(f=1-e\) and

\[
u=\begin{pmatrix}b&m\\n&d\end{pmatrix},
\qquad
u^{-1}=\begin{pmatrix}c&p\\q&h\end{pmatrix}.
\]

Both \(u\) and \(u^{-1}\) commute with \(a\). Thus \(b,c\in C\),

\[
am=0,\qquad na=qa=0,
\qquad bc+mq=e.
\]

In particular \(mq=e-bc\in C\), and \(bC+(mq)C=C\). Stable range one in **the centralizer** gives \(t\in C\) for which

\[
b'=b+mqt\in U(C)\subseteq U(S).
\]

Set

\[
Q=\begin{pmatrix}e&0\\qt&f\end{pmatrix}.
\]

This elementary element is invertible. Because \(ta=at\) and \(qa=0\), it satisfies \(aQ=Qa=a\). Therefore

\[
a=rQ+uQ
\]

is again a commuting regular-plus-unit decomposition. Indeed, regularity is preserved by multiplication by a unit, and \(uQ\) commutes with \(a\). Its blocks are

\[
uQ=\begin{pmatrix}b'&m\\n'&d\end{pmatrix},
\qquad n'=n+dqt,
\]

with \(am=0\), \(n'a=0\), and \(b'a=ab'\).

## 3. Schur elimination and compression

Put

\[
y_0=(b')^{-1}m,\qquad z_0=n'(b')^{-1},
\qquad s=d-n'(b')^{-1}m.
\]

The invertible elementary elements

\[
L=\begin{pmatrix}e&0\\-z_0&f\end{pmatrix},
\qquad
P=\begin{pmatrix}e&-y_0\\0&f\end{pmatrix}
\]

satisfy

\[
L(uQ)P=\begin{pmatrix}b'&0\\0&s\end{pmatrix}.
\]

Since the left-hand side is a unit, \(s\in U(fRf)\). The annihilation relations and \(b'\in C\) give \(ay_0=0\) and \(z_0a=0\). Thus \(LaP=a\), and

\[
L(rQ)P=\begin{pmatrix}a-b'&0\\0&-s\end{pmatrix}.
\]

The latter element is regular. Taking the upper-left block of an inner-inverse identity gives

\[
x=xwx\quad\text{for some }w\in S,
\qquad x=a-b'.
\]

As \(S\) has stable range one, the calculation in Section 1 makes \(x\) unit-regular in \(S\). Also \(b'\) commutes with \(a\), and hence with \(x\). Therefore \(a=x+b'\) is the required unit-regular strong-clear decomposition.

If the ambient decomposition used two commuting units, \(r\) is itself a unit. Then \(L(rQ)P\) is a unit, so \(x\) is a unit in \(S\). This proves the strongly-two-good conclusion. \(\square\)

## 4. Preservation of the strongly-regular sense

We now prove the matching SR statement. Fix \(a\in S\), and suppose its ambient decomposition is \(a=r+u\), where \(r\) has group inverse \(r^{\#}\) and \(u\) is a commuting unit. Let

\[
p=rr^{\#},\qquad f=1-e.
\]

The support \(p\) commutes with \(r,u,a\). For example, conjugation by \(u\) fixes \(r\), so uniqueness of the group inverse shows that it fixes \(r^{\#}\) and \(p\). Since \(af=fa=0\) and \((1-p)r=r(1-p)=0\),

\[
(1-p)uf=0,\qquad fu(1-p)=0.
\]

Multiplication by \(u^{-1}\), which commutes with \(p\), gives

\[
(1-p)f=f(1-p)=0.
\]

Consequently \(pf=fp=f\), and

\[
p=f+q,\qquad q=ep=pe\le e,
\qquad h=1-p=e-q\le e
\]

are the indicated orthogonal idempotent decompositions. Both \(q\) and \(h\) commute with \(a\).

In \(pRp\), the element \(ap=aq\) is the sum of the two commuting units \(r\) and \(pu\). Their inverses are respectively \(r^{\#}\) and \(pu^{-1}\). The element \(aq\) is supported on \(q\), and

\[
q(pRp)q=qRq=qSq
\]

is semilocal, being a corner of the semilocal ring \(S\). Apply the **elementwise** two-unit compression proved in Sections 2–3 to this decomposition. It gives commuting \(v,w\in U(qSq)\) with \(aq=v+w\). On the complementary corner \(hRh=hSh\),

\[
ah=uh\in U(hSh).
\]

Thus in \(S\) we have

\[
a=v+(w+ah).
\]

Here \(w+ah\) is a unit with inverse \(w^{-1}+(ah)^{-1}\). The element \(v\), extended by zero on the \(h\)-corner, is group-invertible with group inverse its \(q\)-corner inverse. The two displayed summands commute. This proves SR inheritance. The zero-corner cases are included, or follow directly by omitting the corresponding summand. \(\square\)

We used the classical fact that a corner of a semilocal ring is semilocal. Explicitly,

\[
J(qSq)=qJ(S)q,\qquad
qSq/J(qSq)\cong \bar q(S/J(S))\bar q,
\]

and the right-hand ring is semisimple artinian.

## 5. More general elementwise statements

The proof applies to an individual supported element \(a\in eRe\) whenever both \(S\) and \(C_S(a)\) have stable range one. For the two-unit conclusion, only stable range one of \(C_S(a)\) is needed: the final conversion of regularity to unit-regularity is then unnecessary.

For an ambient **UR** decomposition, the stable-range-one assumption on \(S\) can be omitted: if \(C_S(a)\) has stable range one, the same elimination produces \(\operatorname{diag}(a-b',-s)\) unit-regular in \(R\). The Lam–Murray criterion then makes \(a-b'\) unit-regular in \(S\). The criterion and its block proof are recorded in the cancellation manuscript.

The **SR** conclusion likewise only needs stable range one of \(C_S(a)\). In Section 4, \(q\) commutes with \(a\), and

\[
C_{qSq}(aq)=qC_S(a)q.
\]

Stable range one passes to corners: given \(b,i\in qCq\) with \(b(qCq)+i(qCq)=qCq\), apply stable range one in \(C\) to \(b+(1-q)\) and \(i\). The resulting unit is upper triangular in its \(q\)-Peirce blocks, with lower-right block \(1-q\), so its upper-left block \(b+it\), for a suitable \(t\in qCq\), is a unit of \(qCq\). Thus the two-unit compression needed on \(qSq\) still applies.

In particular, for an individual supported element \(a\), **stable range one of its corner centralizer suffices to preserve SR-clearness, UR-clearness, and strong two-goodness, each in the same sense**. Semilocality supplies this hypothesis uniformly by Camps–Dicks. No assumption that the ambient ring is semilocal is made.

## Sources and priority

[RS] O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, Section 6, Question 1. https://arxiv.org/html/2612.05413v1

[CD] R. Camps and W. Dicks, *On semilocal rings*, Israel Journal of Mathematics 81 (1993), 203–211, Corollary 2; author-maintained second edition, with the original theorem and later proof simplification. https://mat.uab.cat/~dicks/SemilocalNew.pdf . DOI: https://doi.org/10.1007/BF02761306 . The exact hypotheses are a unital local homomorphism and a semilocal target; no module-finiteness assumption is required.

Stable range one for semilocal rings and its passage to corners, the regular-to-unit-regular implication, the Lam–Murray criterion, and Schur elimination are classical. The proposed contribution here is their application, using stable range one of the element centralizer, to preservation of each commuting decomposition in arbitrary noncommutative semilocal corners. The SR argument additionally uses the support calculation \(1-e\le rr^{\#}\). This note does not claim that the classical ingredients are new, or that the unrestricted source question has been answered.

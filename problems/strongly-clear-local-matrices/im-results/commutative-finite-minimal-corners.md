# Strong clearness passes to commutative corners with finitely many minimal primes

## Theorem

Let \(R\) be a unital ring in which every element is a sum of a commuting von Neumann regular element and a unit. Let \(e^2=e\in R\), and suppose the corner \(S=eRe\) is commutative and has only finitely many minimal prime ideals. Then \(S\) is strongly clear in the strongly-regular sense, and hence also in the unit-regular sense.

In particular, this conclusion holds for **every commutative Noetherian corner** of an SR- or UR-strongly-clear ring. No Noetherian, commutativity, or finiteness hypothesis is imposed on the ambient ring.

If the stronger ambient hypothesis holds that every element of \(R\) is a sum of two commuting units, then every element of \(S\) is a sum of two units as well.

This gives an affirmative answer to Romaniv–Sagan's corner Question 1 for the stated class of corners. It does not answer the unrestricted question.

## 1. Compression of nonzerodivisors

We first record the cancellation argument needed below. Let \(a\in S=eRe\) be a nonzerodivisor of the commutative ring \(S\). Suppose

\[
a=r+u,\qquad ryr=r,\qquad u\in U(R),\quad ru=ur.
\]

Write \(u\) and \(u^{-1}\) in Peirce blocks:

\[
u=\begin{pmatrix}b&m\\n&d\end{pmatrix},
\qquad
u^{-1}=\begin{pmatrix}c&p\\q&h\end{pmatrix}.
\]

Commutation with the supported element \(a\) gives \(am=ap=0\) and \(na=qa=0\). The products \(mq,pn\in S\) are annihilated by \(a\), so are zero. Hence the upper-left blocks of the inverse equations give \(bc=cb=e\), and \(b\) is a unit of \(S\).

Put \(x=a-b=ere\). The upper-left block of \(ryr=r\) is

\[
xy_{11}x-xy_{12}n-my_{21}x+my_{22}n=x.
\]

Every cross term belongs to \(S\) and is annihilated on one side by \(a\). Since \(S\) is commutative and \(a\) is a nonzerodivisor, all these terms vanish. Thus \(xy_{11}x=x\): the element \(x\) is regular in \(S\), and therefore group-invertible. Consequently \(a=x+b\) is SR-strongly-clear in \(S\).

For the two-unit version, if both ambient summands are units commuting with \(a\), the same inverse-compression argument applies to each of them. Thus a nonzerodivisor of \(S\) which is a sum of two commuting ambient units is a sum of two units of \(S\).

## 2. An orthogonal-sum lemma

**Lemma.** Let \(S\) be commutative, and suppose \(ab=0\).

* If \(a+b\) is a sum of two units, then \(a\) is a sum of two units.
* If \(a+b\) is clear, then \(a\) is clear.

**Proof.** Write first \(a+b=u+v\), where \(u,v\) are units. Then

\[
(a-u)(b-u)=ab-u(a+b)+u^2=-uv.
\]

The product is a unit, so both factors are units. Thus \(a=u+(a-u)\) is a sum of two units.

For the second assertion, we use the elementary structure of clear decompositions in commutative rings: there is an idempotent \(p\) such that \((a+b)p\) is a sum of two units in \(pS\), and \((a+b)(1-p)\) is a unit in \((1-p)S\). To see this directly, if \(a+b=r+u\) with \(r\) regular, choose \(y\) with \(r^2y=r\), put \(p=ry\), and note that \(rp\) is a unit in \(pS\), while \(r(1-p)=0\).

On \(pS\), the first assertion makes \(ap\) a sum of two units. On \((1-p)S\), put \(c=(a+b)(1-p)\), a unit. Orthogonality gives

\[
(a(1-p))^2c^{-1}=a(1-p).
\]

Thus \(a(1-p)\) is group-invertible, and hence strongly clean. Explicitly, in a commutative ring with identity \(f\), if \(c=a+b\) is a unit and \(ab=0\), then \(q=ac^{-1}\) is idempotent, \(a\) is a unit on \(qS\), and \(a=0\) on \((f-q)S\). The idempotent \(f-q\) yields a strongly clean decomposition of \(a\). Combining the clear decompositions in the two direct factors proves the result. \(\square\)

## 3. Reduced rings with finitely many minimal primes

Suppose first that \(S\) is reduced, with distinct minimal primes

\[
\mathfrak p_1,\ldots,\mathfrak p_m.
\]

For each \(i\), choose

\[
z_i\in\bigcap_{j\ne i}\mathfrak p_j\setminus\mathfrak p_i.
\]

Such an element exists: for each \(j\ne i\), minimal-prime incomparability supplies an element in \(\mathfrak p_j\setminus\mathfrak p_i\), and their product has the stated property. If \(m=1\), take \(z_1=1\).

Fix \(a\in S\), let \(I=\{i:a\in\mathfrak p_i\}\), and set

\[
b=\sum_{i\in I}z_i.
\]

At a minimal prime containing \(a\), only the corresponding \(z_i\) survives modulo that prime, so \(b\) is nonzero there. At a minimal prime not containing \(a\), every summand of \(b\) belongs to that prime. It follows that

\[
ab\in\bigcap_i\mathfrak p_i=0,
\qquad
a+b\notin\bigcup_i\mathfrak p_i.
\]

The second statement makes \(a+b\) a nonzerodivisor: if \((a+b)t=0\), primality and avoidance force \(t\) into every minimal prime, and reducedness forces \(t=0\).

By Section 1, the ambient hypothesis makes \(a+b\) clear in \(S\). By Section 2, \(a\) is clear. Since \(a\) was arbitrary, \(S\) is clear, and commutativity identifies this with both strong-clear properties. Under the ambient two-unit hypothesis, both steps preserve the two-unit conclusion, giving the stronger assertion.

## 4. Removing nilpotents

Let now \(S\) be any commutative corner with finitely many minimal primes, and let \(N\) be its nilradical. Put

\[
J=RNR,
\]

the two-sided ideal generated by \(N\) in \(R\). The corner contraction is exactly

\[
eJe=N.
\]

Indeed, for \(n\in N\) one has \(n=ene\), so each term \(er_1nr_2e\) equals \((er_1e)n(er_2e)\in N\); the reverse inclusion is immediate. Therefore the image of \(e\) in \(R/J\) has corner canonically isomorphic to \(S/N\).

The ambient decomposition properties descend to quotients. The reduced commutative ring \(S/N\) still has finitely many minimal primes, so Section 3 makes it clear (or two-good, under the stronger hypothesis).

Finally, these commutative properties lift modulo a nil ideal. Units lift because a nil ideal lies in the Jacobson radical. Idempotents lift modulo nil ideals. If

\[
\bar a=\bar p\bar u+\bar v
\]

is a clear decomposition in \(S/N\), with \(\bar p\) idempotent and \(\bar u,\bar v\) units, lift them to \(p,u,v\) in \(S\). Write \(a=pu+v+n\), \(n\in N\). Then \(v+n\) is a unit, and \(pu\) is group-invertible because \(S\) is commutative. Thus \(a\) is SR-strongly-clear. For a two-unit decomposition, lift its two units and absorb the nilpotent error into either unit in exactly the same way. This completes the proof. \(\square\)

## 5. A broader structural version

The finite-minimal-prime hypothesis can be replaced by the following condition:

\[
Q(S/N)\text{ is von Neumann regular},
\]

where \(N\) is the nilradical and \(Q(S/N)\) denotes localization at all nonzerodivisors, the classical total quotient ring. This condition permits some infinite minimal-prime spectra.

To prove the extension, it suffices to replace the construction in Section 3. Let \(T\) be reduced and commutative, suppose \(Q(T)\) is regular, and fix \(a\in T\). Choose \(q\in Q(T)\) with \(a^2q=a\), write \(q=d/s\) with \(d\in T\) and \(s\) a nonzerodivisor of \(T\), and put

\[
p=aq\in Q(T),\qquad b=s-ad=s(1-p)\in T.
\]

Then \(p^2=p\) and \(ab=0\). In the decomposition \(Q(T)=pQ(T)\times(1-p)Q(T)\), the element \(a+b\) has components \(a\) and \(s\), respectively. The first is a unit of \(pQ(T)\), with inverse \(aq^2\), and the second is a unit of \((1-p)Q(T)\). Explicitly,

\[
(a+b)^{-1}=aq^2+s^{-1}(1-p)
\quad\text{in }Q(T).
\]

Thus \(a+b\) is a nonzerodivisor in \(T\): any element of \(T\) annihilated by it becomes zero in \(Q(T)\), and the localization map is injective. Sections 1–2 and the nilradical reduction now apply unchanged. Both the strongly-clear conclusion and the stronger two-unit conclusion hold under this broader hypothesis.

This generalization uses a standard structural condition on the corner, without assuming that arbitrary annihilator ideals split by idempotents inside the corner itself.

## Scope and source

The finite-prime proof and the regular-total-quotient proof each construct an annihilating perturbation \(b\) for which \(a+b\) is a nonzerodivisor. Neither assumes this construction for arbitrary commutative rings. Thus arbitrary commutative corners, as well as arbitrary noncommutative corners, remain outside the conclusion.

The orthogonal-sum lemma, the cancellation argument, and the nil-ideal reduction are all supplied above. The standard facts used are the minimal-prime description of the nilradical and lifting units and idempotents modulo nil ideals.

[RS] O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, §6 Question 1. https://arxiv.org/html/2612.05413v1

This is a new candidate partial theorem within this invocation, not an unrestricted resolution of Question 1 and not a machine-formalized or independently persistently reviewed claim.

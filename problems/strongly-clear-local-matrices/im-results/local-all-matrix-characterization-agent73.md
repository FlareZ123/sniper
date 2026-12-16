# All matrix rings over local rings and domains with a binary residue field

## Scope and main result

Let \((R,\mathfrak m,k)\) be a commutative local ring. All rings have an identity, and all matrix sizes below are finite. A matrix is **strongly clear in the unit-regular sense** if it is a sum \(X+U\) where \(U\) is invertible, \(X\) is unit-regular, and \(XU=UX\). The strongly-regular sense replaces unit-regularity by group invertibility. The familiar inclusions are

\[
\operatorname{SClean}\subseteq\operatorname{SClear}_{\rm sr}
\subseteq\operatorname{SClear}_{\rm ur}.
\]

**Theorem 1.** The following conditions are equivalent.

1. For every integer \(n\ge2\), every matrix in \(M_n(R)\) is strongly clear in the unit-regular sense.
2. For every integer \(n\ge2\), every matrix in \(M_n(R)\) is strongly clear in the strongly-regular sense.
3. Either \(k\not\cong\mathbb F_2\), or \(R\) is Henselian.

If \(k\cong\mathbb F_2\), these are also equivalent to each of the following.

4. Every companion matrix over \(R\), in every size at least two, is strongly clear in the unit-regular sense.
5. Every matrix over \(R\), in every finite size, is strongly clean.

The theorem classifies the **all-matrix-sizes** property. It does not assert that a single fixed matrix size forces Henselianity. In particular it settles the local PID and local Bézout-domain cases of the all-sizes branch of Question 4 of Romaniv–Sagan [RS]. It also gives an exact ring-level statement relevant to their binary-local Question 3. Corollary 1.1 below settles the binary-residue branch for all commutative integral domains, without a PID assumption. Neither result characterizes arbitrary nonlocal PIDs with no binary residue field or arbitrary individual matrices.

The new necessity argument is the implication from unit-regular strong clearness to Henselianity when the residue field is binary. The implication from Henselianity to strong cleanness, and the nonbinary-residue strong two-unit theorem, are prior background; they are proved below to make the result self-contained.

**Corollary 1.1 (complete binary-residue domain branch).** Let \(D\) be a commutative integral domain having at least one maximal ideal \(\mathfrak m\) with \(D/\mathfrak m\cong\mathbb F_2\). The following are equivalent:

1. Every \(M_n(D)\), \(n\ge2\), is strongly clear in the unit-regular sense.
2. Every \(M_n(D)\), \(n\ge2\), is strongly clear in the strongly-regular sense.
3. \(D\) is local and Henselian.

When these hold, all its matrix rings are strongly clean. The reduction from this global domain statement to the local case is an immediate consequence of the diagonal obstruction in [RS, Theorem 5(3)], and is **not** claimed as new. The new input is the binary-local necessity in Theorem 1.

Here is the obstruction explicitly, including all matrix sizes. If \(D\) has another maximal ideal \(\mathfrak n\ne\mathfrak m\), choose \(a\in\mathfrak n\setminus\mathfrak m\). Then \(a\) is a nonunit and its binary residue is 1, so it cannot be a sum of two units. For every \(n\ge2\),

\[
\operatorname{diag}(a,0,\ldots,0)\notin
\operatorname{SClear}_{\rm ur}(M_n(D)).
\]

Indeed, \(a\ne0\) and the domain property force every matrix commuting with this diagonal matrix to preserve its first rank-one summand and its complementary summand. In a hypothetical decomposition \(X+U\), the first diagonal block \(u\) of \(U\) is a unit. If \(XWX=X\), with \(W\) a unit, its first block \(x\in D\) satisfies \(x^2w_{11}=x\). Thus either \(x=0\), making \(a\) a unit, or \(xw_{11}=1\), making \(a=x+u\) a sum of two units. Both alternatives are impossible. This proves localness; Theorem 1 then proves the corollary.

## A rank-one cokernel lemma

**Lemma 2.** Suppose \(k=\mathbb F_2\) and \(T\in M_n(R)\), where \(n\ge2\), satisfies

\[
\overline{\chi_T}(t)=t^{n-1}(t-1).
\]

If \(T=X+U\), where \(X\) is von Neumann regular, \(U\) is invertible, and \(XU=UX\), then \(\chi_T\) has a root \(b\in R\) with \(\bar b=1\).

**Proof.** Write \(F=R^n\). Choose \(Y\) with \(XYX=X\). The endomorphism \(XY\) is idempotent and has image equal to \(\operatorname{im}X\). Thus

\[
Q:=F/\operatorname{im}X
\]

is a finitely generated projective \(R\)-module, hence a finite free module because \(R\) is local.

Over \(\mathbb F_2\), the primary decomposition of \(\bar T\) gives

\[
\mathbb F_2^n=V_0\oplus V_1,
\qquad \dim V_0=n-1,\quad \dim V_1=1,
\]

where \(\bar T|_{V_0}\) is nilpotent and \(\bar T|_{V_1}=1\). Since \(U\) commutes with \(T\), both \(\bar U\) and its inverse preserve these spaces. On \(V_1\), the only invertible scalar over \(\mathbb F_2\) is 1, so \(\bar X|_{V_1}=0\). On \(V_0\),

\[
\bar X=-\bar U\bigl(1-\bar U^{-1}\bar T\bigr)
\]

is invertible: the commuting product \(\bar U^{-1}\bar T\) is nilpotent there. Consequently \(\operatorname{coker}\bar X\) has dimension one. Tensoring the defining cokernel sequence with \(k\) shows that \(Q/\mathfrak mQ\) has dimension one, so \(Q\) is free of rank one.

As \(T\) commutes with \(X\), it induces an endomorphism of \(Q\); after choosing a basis, that endomorphism is multiplication by a scalar \(b\in R\). Its reduction is the action of \(\bar T\) on \(V_1\), hence \(\bar b=1\). The Cayley–Hamilton identity descends to \(Q\), giving \(\chi_T(b)=0\). \(\square\)

Only ordinary regularity of \(X\) was used. Unit-regularity is more than sufficient.

**Corollary 2.1 (an individual-matrix equality stratum).** Under the characteristic-polynomial hypothesis of Lemma 2, the following are equivalent: \(T\) is strongly clean; \(T\) is strongly clear in the strongly-regular sense; \(T\) is strongly clear in the unit-regular sense; and \(T\) is a sum of a commuting regular element and a unit.

Indeed, Lemma 2 gives \(\chi_T=(t-b)k\), where \(\bar b=1\), \(\bar k=t^{n-1}\), and \(k(b)\) is a unit. The polynomial projector \(P=k(T)/k(b)\) splits off the \(b\)-summand. On its image \(T\) is multiplication by the unit \(b\); on its complement \(I-T\) is invertible. Therefore \(I-P\) is a commuting idempotent for a strongly clean decomposition of \(T\). The reverse implications are the usual inclusions. This is valid for arbitrary \(n\ge2\) and arbitrary commutative local \(R\) with binary residue.

## From isolated binary roots to Henselianity

We use the standard root-lifting definition: a commutative local ring is Henselian if every simple root in \(k\) of every monic polynomial over \(R\) lifts to a root in \(R\). This is Definition 10.153.1 of the Stacks Project [Stacks], with no Noetherian, domain, completeness, or residue-field-closure assumption.

**Proposition 3.** Suppose \(k=\mathbb F_2\). If every companion matrix of every monic polynomial

\[
g(t)\equiv t^{n-1}(t-1)\pmod{\mathfrak m},\qquad n\ge2,
\]

is strongly clear in the unit-regular sense, then \(R\) is Henselian.

**Proof.** Let \(f(x)\in R[x]\) be monic of degree \(n\), and let \(a\in k\) be a simple root of \(\bar f\). Degree one is immediate, so assume \(n\ge2\). Factor

\[
\bar f(x)=(x-a)q(x),\qquad q(a)\ne0.
\]

The two factors are coprime. By the polynomial Chinese remainder theorem choose \(\bar h\in k[x]\) satisfying

\[
\bar h\equiv1\pmod{x-a},\qquad \bar h\equiv0\pmod q.
\]

Lift its coefficients to a polynomial \(h\in R[x]\), let \(C_f\) be the companion matrix of \(f\), and set

\[
B=h(C_f),\qquad g(t)=\det(tI_n-B).
\]

Under the decomposition

\[
k[x]/(\bar f)\cong k[x]/(x-a)\times k[x]/(q),
\]

multiplication by \(\bar h\) is exactly the identity on the first, one-dimensional summand and zero on the second, \((n-1)\)-dimensional summand. In particular,

\[
\bar B^2=\bar B,\quad \operatorname{rank}\bar B=1,
\qquad \bar g(t)=t^{n-1}(t-1).
\]

Apply the hypothesis and Lemma 2 to the companion matrix \(C_g\). We obtain \(b\in R\) with \(g(b)=0\) and \(\bar b=1\). Monic division gives

\[
g(t)=(t-b)k(t),\qquad \bar k(t)=t^{n-1}.
\]

Since \(\overline{k(b)}=1\), the scalar \(k(b)\) is a unit. Define

\[
E=k(b)^{-1}k(B).
\]

The polynomial \(k(t)-k(b)\) is divisible by \(t-b\). Consequently

\[
k(t)^2-k(b)k(t)
\]

is divisible by \((t-b)k(t)=g(t)\). Cayley–Hamilton for \(B\) therefore gives \(E^2=E\). Moreover,

\[
\bar E=\bar B^{,n-1}=\bar B,
\]

since \(n\ge2\) and \(\bar B\) is idempotent. Thus \(P=\operatorname{im}E\) is a finite projective, hence free, \(R\)-module of rank one.

Both \(B\) and \(E\) are polynomials in \(C_f\), so \(C_f\) preserves \(P\). Its restriction to \(P\) is multiplication by some \(\alpha\in R\). Cayley–Hamilton for \(C_f\) yields \(f(\alpha)=0\). Modulo \(\mathfrak m\), \(P\) is the summand \(k[x]/(x-a)\); multiplication by \(x\) on that summand is multiplication by \(a\). Hence \(\bar\alpha=a\), as required. Every simple residue root lifts, so \(R\) is Henselian. \(\square\)

This construction preserves degree: a failed simple-root lift in degree \(n\) produces a degree-\(n\) polynomial \(g\) with \(\bar g=t^{n-1}(t-1)\) whose companion matrix is outside \(\operatorname{SClear}_{\rm ur}\). The matrix \(B=h(C_f)\) itself is also outside that class: applying Lemma 2 to \(B\) would give the same forbidden root of \(g\), and the same projector reconstruction would lift the root of \(f\). Thus one may obtain the obstruction directly as a polynomial in \(C_f\), with \(\bar B\) already an idempotent of rank one. The obstruction is explicit once a failed root-lifting polynomial is supplied.

## The two sufficient cases

**Lemma 4 (nonbinary residue).** If \(k\ne\mathbb F_2\), every \(A\in M_n(R)\) is a sum of two commuting units, for every \(n\ge1\).

**Proof.** Factor the characteristic polynomial of \(\bar A\) over \(k\) into powers of distinct monic irreducibles \(q_i\). In each field \(K_i=k[t]/(q_i)\), write \(\alpha_i=t+(q_i)\). Since \(|K_i|\ge|k|>2\), choose \(\beta_i\in K_i\setminus\{0,\alpha_i\}\). The polynomial Chinese remainder theorem gives \(\bar p\in k[t]\) with residue \(\beta_i\) modulo every \(q_i\). Then both \(\bar p\) and \(t-\bar p\) are coprime to \(\chi_{\bar A}\). Polynomial Bézout identities and Cayley–Hamilton show that \(\bar p(\bar A)\) and \(\bar A-\bar p(\bar A)\) are invertible. Lift \(p\) to \(R[t]\). Their determinants lift to units of the local ring, so

\[
A=p(A)+\bigl(A-p(A)\bigr)
\]

is the required commuting two-unit decomposition. \(\square\)

**Lemma 5 (Henselian case).** If \(R\) is Henselian, every \(A\in M_n(R)\) is strongly clean.

**Proof.** Let \(f=\chi_A\), and factor \(\bar f=t^r q\), where \(q(0)\ne0\). Hensel factorization lifts this to \(f=f_0f_1\), where \(\bar f_0=t^r\), \(\bar f_1=q\), and \(f_0,f_1\) are coprime. Coprimality over \(R[t]\) follows, for example, because their resultant reduces to a nonzero element of \(k\). The corresponding polynomial idempotent splits \(R^n\) into the \(f_0\)- and \(f_1\)-summands. On the first summand, \(I-A\) is invertible; on the second, \(A\) is invertible. The projection \(E\) onto the first summand commutes with \(A\), and \(A-E\) is invertible. This is a strongly clean decomposition. \(\square\)

**Proof of Theorem 1.** Conditions 2 and 5 imply condition 1 by the displayed inclusions; condition 1 implies condition 4. In binary residue, Proposition 3 proves 4 implies Henselianity, and Lemma 5 supplies condition 5. In nonbinary residue, Lemma 4 gives every matrix as a sum of two commuting units, hence strongly clear in both senses. These implications establish the asserted equivalences. \(\square\)

## A finite-degree refinement

For a fixed \(n\ge2\) and binary residue, the following are equivalent:

* Every simple residue root of every monic degree-\(n\) polynomial over \(R\) lifts to a root in \(R\).
* Every companion matrix \(C_g\) with \(g\) monic of degree \(n\) and \(\bar g=t^{n-1}(t-1)\) is strongly clear in the unit-regular sense.
* Every such restricted companion matrix is strongly clean.

The nontrivial implication is the degree-preserving construction in Proposition 3. In the reverse direction, root lifting gives \(g=(t-b)k\) with \(\bar b=1\), \(\bar k=t^{n-1}\), and \(k(b)\) a unit. This coprime factorization yields a strongly clean decomposition of \(C_g\). We deliberately call the first condition degree-\(n\) **simple-root lifting**, without identifying it with other conventions for “\(n\)-Henselian.”

## Source and novelty boundaries

[RS] Oleh Romaniv and Andrij Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, 3 December 2026, §6 Questions 3–4; Theorem 3 gives the prior nonbinary semilocal sufficient case. https://arxiv.org/html/2612.05413v1

[BDD] G. Borooah, A. J. Diesl, T. J. Dorsey, *Strongly clean matrix rings over commutative local rings*, Journal of Pure and Applied Algebra (2008), DOI 10.1016/j.jpaa.2007.05.020. Example 19, Theorem 20, and Corollary 21 provide Henselian sufficient results. https://doi.org/10.1016/j.jpaa.2007.05.020

[C] F. Couchot, *Strong cleanness of matrix rings over commutative rings*, Communications in Algebra 36 (2008), 346–351, arXiv:0804.1221. Theorem 1 characterizes Henselianity using all module-finite algebras; Theorem 6 proves then-current special cases of the converse for all strongly clean matrix rings. These are background, not new claims here. https://arxiv.org/abs/0804.1221

[DD] A. J. Diesl, T. J. Dorsey, *Strongly clean matrices over arbitrary rings*, Journal of Algebra 399 (2014), 854–869, DOI 10.1016/j.jalgebra.2013.08.044. Its stated equivalence between a strongly clean companion matrix and strong cleanness of every algebraic element satisfying its polynomial, together with [C, Theorem 1], supplies prior context for the all-strongly-clean/Henselian equivalence. No novelty is claimed for that equivalence. https://doi.org/10.1016/j.jalgebra.2013.08.044

[Stacks] The Stacks Project, §10.153, Definition 10.153.1 and Lemma 10.153.3: monic simple-root lifting and Hensel factorization. https://stacks.math.columbia.edu/tag/04GE

The bounded primary-source comparison found no pre-existing statement of the binary **unit-regular strong-clear** necessity proved here. This is a novelty assessment, not an exhaustive priority guarantee. The proof itself does not rely on that assessment.

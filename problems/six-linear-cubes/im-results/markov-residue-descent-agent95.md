# All-degree Markov descent for the variable-square-ratio residue surface

Agent 95, 2026-12-09; issue #4269. Author-level theorem with kernel-checked algebraic/degree-theoretic core, independent review pending. This narrows the A91 scalar construction; it does not decide the original fixed-integer six-cube question.

## 1. Statement

The polynomial residue equation in [A100's coefficientwise mod-9 theorem](variable-square-ratio-residue-agent100.md), exact incoming blob 7a9482c9b39c9d7afb6f0bc53f1b0c38ea672a99, has **no nonconstant polynomial solution of any degree** through its specified exceptional point. Precisely, if \(r,s,z\in\mathbb F_3[t]\) satisfy
\[
 r(0)=z(0)=0,\quad s(0)=1,\qquad
 (1+s^2-r^2)(z^2+s^2-r^2s^2)=-(r^2+1)^2,
\]
then \(r=z=0,\ s=1\). This supersedes the finite degree-seven search (4,782,968 pairs) as an obstruction to primitive integral reductions. No search or degree bound is needed.

For the rational polynomial scalar identity
\[
 2h^3(s(t)^6-r(t)^6)+w(t)^3+v(t)^3=B+Dt,\quad D\ne0,
\]
where \(h\) is a nonzero rational constant and \(r,s,w,v\in\mathbb Q[t]\), suppose there is a rational specialization \(t_0\) at which all five parameters are 3-integral and the target is \(4\) or \(5\bmod9\). Translate \(t_0\) to zero. Define
\[
 \rho=\min_{p\in\{r,s,w,v\},\ i>0,\ [t^i]p\ne0}
             \frac{\nu_3([t^i]p)}i=\frac ae
\]
in lowest terms, \(e>0\). The set in this minimum is nonempty since \(D\ne0\).

**Necessary ramification theorem.** Every such identity must have \(3\mid e\). In fact at its primitive Gauss scale in the totally ramified extension with \(\pi^e=3\), the precise error \(\Delta=w+v-(1+s^2-r^2)\) after normalization has Gauss valuation exactly \(1/3\), in the normalization \(\nu(3)=1\). The surviving residue equation is specified in Section 4. In particular every integral or prime-to-3 fractional threshold, of unrestricted polynomial degree and arbitrary rational coefficients, is excluded.

## 2. Transformation to the Markov cubic

In characteristic three put
\[
 x=s^2-r^2-1,\qquad u=z-rs,\qquad y=rs-u=2rs-z.
\]
Direct expansion gives the identity
\[
 (1+s^2-r^2)(z^2+s^2-r^2s^2)+(r^2+1)^2
    =x^2+y^2+u^2-xyu. \tag{1}
\]
Thus our residue equation becomes \(x^2+y^2+u^2=xyu\), with all three polynomials zero at zero.

**Markov descent lemma.** Let \(k\) be a field in which \(-1\) is not a square. If \(x,y,u\in k[t]\), all vanish at \(0\), and \(x^2+y^2+u^2=xyu\), they are all zero.

Proof. If a coordinate is zero, the other two have squares summing to zero. If both were nonzero, equality of their degrees and comparison of leading coefficients would imply that \(-1\) is a square in \(k\). Hence both are zero. Otherwise all three degrees are positive. Permute coordinates so \(d=\deg x\) is maximal. The right side has degree \(d+\deg y+\deg u\); the left has degree at most \(2d\). Consequently \(\deg y+\deg u\le d\), and both are strictly below \(d\). The Vieta move \(x'=yu-x\) preserves the Markov equation and the zero evaluations. Moreover
\[
 xx'=y^2+u^2.
\]
If \(x'\ne0\), then \(\deg x'\le 2\max(\deg y,\deg u)-d<d\); if zero, it already gives the zero-coordinate case. The total degree strictly drops. Induction on the total degree proves the lemma, since the Vieta move is an involution (or simply because the unchanged nonzero coordinates contradict the induction hypothesis). \(\square\)

Apply it with \(k=\mathbb F_3\). Then \(x=y=u=0\). The relation \(y+u=rs\) gives \(rs=0\). Since \(s(0)=1\), \(r=0\), whence \(u=z=0\) and \(x=s^2-1=0\). The evaluation at zero selects \(s=1\) rather than \(-1\). This proves the claimed all-degree obstruction. The classical Vieta move itself is not claimed new; the contribution is the exact coordinate change (1) and its consequence for A100's normalized surface.

## 3. Ramified primitive normalization

First perform the same constant sign/interchange normalization as A100: negate \(h,w,v\) if needed to make the exceptional target 4 mod 9; interchange \(r,s\) and negate \(h\) together if needed, and change the sign of \(s\) if needed. Since a signed cube mod 9 is \(-1,0,1\), the only way the first term (signed residue \(-2,0,2\)) and two cubes sum to 4 modulo 9 is \(2+1+1\). Therefore the normalized values satisfy
\[
 h\equiv1,\quad r(0)\equiv0,\quad s(0)\equiv1,\quad w(0)\equiv v(0)\equiv1 \pmod 3,\qquad B\equiv4\pmod9.
\]
These transformations do not change the minimum ratio \(\rho\).

In \(K=\mathbb Q_3(\pi)\), where \(\pi^e=3\) (Eisenstein, totally ramified of degree \(e\), residue field \(\mathbb F_3\)), replace \(t\) by \(\pi^{-a}t\). Henceforth the four polynomial names denote the rescaled polynomials, as does \(D\) denote the rescaled step. All four are integral coefficientwise in \(K[t]\): for each nonconstant coefficient its valuation is \(\nu_3(c_i)-ai/e\ge0\), and constant terms are integral by hypothesis. At least one nonconstant coefficient has valuation zero, by the minimum definition. Thus at least one of the four reductions is nonconstant. The target step is now integral as well by the identity. Reduction mod the maximal ideal gives a cube polynomial equal to an affine polynomial; Frobenius implies \(\bar D=0\) and
\[
 \bar g=\bar G,\qquad g=w+v,\quad z=w-v,\quad G=1+s^2-r^2 .
\]
Indeed \(2(\bar s^2-\bar r^2)^3+\bar g^3=1\), and Frobenius is injective. Write \(\Delta=g-G\). Its Gauss valuation is positive (or \(+\infty\)); its constant coefficient has valuation at least 1 because all constant coefficients remain rational and have the indicated residues.

Set
\[
 P=s^6-r^6,\quad H=Gz^2+(s^2-r^2)(1+s^2)(1-r^2).
\]
Using the exact identities \(4(w^3+v^3)=g^3+3gz^2\) and \(8P+G^3+3Gz^2=1+3H+9P\), expand:
\[
 4(B+Dt)-1
 =3H+9P+3\Delta G^2+3\Delta^2G+\Delta^3
    +3\Delta z^2+8(h^3-1)P. \tag{2}
\]
Here \(\nu(h^3-1)\ge2\) since the rational constant \(h\) is 1 mod 3. The other terms on the right, except possibly \(\Delta^3\), have valuations at least 1.

If \(0<\nu(\Delta)<1/3\), \(\Delta^3\) is the unique term of least Gauss valuation. The left has constant coefficient of valuation exactly 1, so its normalized reduction at that least valuation is a nonzero scalar times \(t\). On the right the normalized reduction is the cube of a nonzero polynomial with zero constant coefficient (use the uniformizer of \(K\) and the valuation bound on \(\Delta(0)\)). This has degree at least 3, a contradiction. Thus \(\nu(\Delta)\ge1/3\).

If \(\nu(\Delta)>1/3\), including \(\Delta=0\), all the error terms of (2) vanish after division by 3 and reduction, giving \(\bar H=2+\ell t\). The constant term is 2 since \((4B-1)/3\equiv2\pmod3\). The linear term of \(H\) at \(r=0,s=1,z=0\) vanishes in characteristic three (over the integers, the only linear term in \(H-2\) is \(6(s-1)\)). Hence \(\ell=0\). The exact identity
\[
 H+1=(r^2+1)^2+G(z^2+s^2-r^2s^2)-3r^2
\]
gives the residue equation of Section 2. Its all-degree obstruction makes \(\bar r=\bar z=0,\bar s=1,\bar g=\bar G=2\), so \(\bar w=\bar v=1\) too. This contradicts the primitive normalization. Therefore \(\nu(\Delta)=1/3\); the value group \(e^{-1}\mathbb Z\) implies \(3\mid e\). This proves the necessary ramification theorem.

Remark: the same reasoning with integer \(\rho\) subsumes A100's integral reduction obstruction, without its degree restriction or separate coefficient-integrality proof for \(w,v\). It uses the minimum over *all four* polynomials, not just \(r,s\). It also excludes denominators prime to 3, using a genuinely ramified extension.

## 4. Exact remaining primitive equation

Suppose \(3\mid e\). Set \(E=\Delta/\pi^{e/3}\). It is integral with nonzero reduction and zero constant term in the reduction. Dividing (2) by 3 and reducing now gives
\[
 \bar H+\bar E^3=2+\ell t .
\]
The same linear-term argument gives \(\ell=0\). All original rescaled rational polynomials have reductions in \(\mathbb F_3[T]\), \(T=t^e\): a nonconstant monomial \(c_i\pi^{-ai}t^i\) of valuation zero requires \(e\mid i\) since \((a,e)=1\). The same statement applies to \(g,z,G\), since they are polynomials with rational coefficients before scaling.

A monomial of \(\bar E\) arises only if \(\nu_3(c_i)-ai/e=1/3\), so \(ai\equiv -e/3\pmod e\). Consequently \(i\equiv je/3\pmod e\) for the unique \(j\in\{1,2\}\) with \(aj\equiv-1\pmod3\). Thus \(\bar E=t^{je/3}E_0(T)\) for some nonzero \(E_0\in\mathbb F_3[T]\). The surviving Markov equation in \(\mathbb F_3[T]\) is precisely
\[
 x^2+y^2+u^2-xyu=-T^j E_0(T)^3,\qquad
 x=\bar s^2-\bar r^2-1,\quad u=\bar z-\bar r\bar s,\quad
 y=\bar r\bar s-u. \tag{3}
\]
The zero-point conditions remain unchanged. Unlike the zero right side, (3) does have nonconstant solutions: e.g. \(\bar r=0,\bar s=1,\bar z=T\), \(j=2,E_0=1\). This is only a first-residue candidate, not an actual rational polynomial identity. Resolving the critical wild ramification requires additional mixed-coefficient constraints. No assertion is made for variable \(h(t)\), rational functions with poles, arbitrary six-cube templates, or individual fixed exceptional integers.

## 5. Formal evidence and scope

[MarkovResidue95.lean](../sims/MarkovResidue95.lean) was run locally with the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eight named declarations passed kernel checking, with dependencies only on propext, Classical.choice, Quot.sound: both permutations, Vieta move, two degree bounds, strong-inductive Markov descent, the characteristic-three identity (1), and the all-degree residue conclusion. The core is generic over a commutative ring with the explicit DegreeData structure; no axiom or sorry is added. For the concrete ring \(\mathbb F_3[t]\), take usual nonzero polynomial degree, degree(0)=0 and evaluation at zero. The degree bounds follow from coefficient addition and the nonvanishing leading coefficient of a product, positive degree follows from a nonzero polynomial with zero constant term, and anisotropy follows by the leading-coefficient argument in Section 2. Evaluation is a ring homomorphism. These concrete facts instantiate every field of DegreeData analytically; the file does not construct an internal polynomial-ring implementation. Section 3's local-field argument is analytic. Independent review and priority check pending; no original verified-count increment.

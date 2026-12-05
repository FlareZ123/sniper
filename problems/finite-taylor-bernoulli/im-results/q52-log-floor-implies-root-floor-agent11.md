# Binary logarithm floors imply arbitrary root floors

Agent11, 2026-12-05. Author-level partial theorem toward Kovalyov Q5.2. **The two existential floor axioms are equivalent over the universal power laws, ordinary Bernoulli and Euclidean division.** This closes the converse of the [earlier root-floor reduction](q52-root-floor-reduction-agent11.md), exact historical blob 20b8001fa4c071c6ecd6ee36b3403d1dbe0cddda. Independent review and scoped priority pending. Full Q5.2 is not resolved and there is no original count increment.

## 1. Statement

Let \(M\) be a discrete ordered semiring (the nonnegative part of an ordered difference ring) with Euclidean division by every positive element. Assume the eight universal power laws T1–T8 of Kovalyov, in particular the zero/unit laws, additive and multiplicative exponent laws, base multiplication and strict monotonicity in the positive-base/positive-exponent cases. Assume the ordinary degree-one generalized Bernoulli inequality, with positive base arguments, as in the earlier manuscript. Write the two floor axioms as

\[
\begin{aligned}
T9 &: \quad \forall a>0\ \exists l\quad 2^l\le a<2^{l+1},\\
T10&: \quad \forall a\ge0,\ b>0\ \exists r\quad r^b\le a<(r+1)^b .
\end{aligned}
\]

**Theorem.** Under these assumptions T9 implies T10.

Together with the earlier T10-to-T9 theorem this gives exact equivalence, including in genuinely nonstandard models. IOpen supplies the required Euclidean division. The proof uses only three applications of T9, ordinary ring arithmetic, division and the universal power/Bernoulli inequalities. In particular it uses neither analytic exponentiation nor induction on formulas containing powers.

## 2. Fraction powers and a uniform local upper bound

In the ordered fraction field \(K\) of the difference ring extend powers at nonnegative semiring exponents by \((u/v)^m=u^m/v^m\) for \(u,v>0\). This is well-defined by the multiplicative-base law after clearing denominators. The additive/compositional exponent laws and strict base monotonicity for positive exponents likewise pass to positive fractions. For \(t\ge0\), \(m\in M\), Bernoulli applied to the bases representing the fraction gives

\[
(1+t)^m\ge1+mt.
\]

Applied to the reciprocal base, the same axiom gives
\[
(1+t)^{-m}\ge1-\frac{mt}{1+t}\ge1-mt.
\]
Here negative exponent notation means a reciprocal, not an extra power operation. For \(mt\le1/2\) it follows that

\[
(1+t)^m\le\frac{1}{1-mt}
=1+\frac{mt}{1-mt}\le1+2mt. \tag{1}
\]

No Archimedean or asymptotic premise is present.

## 3. Calibrate a rational geometric mesh using T9

Fix the desired radicand \(a\ge1\) and order \(b>0\). Put

\[
n=16(a+1)^2,\qquad N=n^2,\qquad z=\frac{n+1}{n}>1.
\]

Use T9 on \(a^N,(n+1)^N,n^N\), obtaining \(L,l_1,l_0\in M\) such that

\[
2^L\le a^N<2^{L+1},\quad
2^{l_1}\le(n+1)^N<2^{l_1+1},\quad
2^{l_0}\le n^N<2^{l_0+1}.
\]

The strict base monotonicity of power and strict exponent monotonicity at base 2 give \(l_1\ge l_0\); otherwise \(2^{l_1+1}\le 2^{l_0}\le n^N<(n+1)^N<2^{l_1+1}\). Put \(D=l_1-l_0\). Dividing the two inequalities gives \(z^N<2^{D+1}\). By Bernoulli \(z^n\ge2\), hence \(z^N=(z^n)^n\ge2^n\), so \(D+1>n\), i.e. \(D\ge n\). In particular \(D-1\) is positive and the full bracket reads

\[
2^{D-1}< z^N<2^{D+1},\qquad D\ge n. \tag{2}
\]

For the radicand exponent bound note \(2^a\ge1+a>a\) by Bernoulli. Consequently \(2^L\le a^N<2^{aN}\) and \(L\le aN\). These estimates are uniform even when \(a,b,n,N,L,D\) are nonstandard.

## 4. A root bracket of absolute width less than one

By Euclidean division, set

\[
m_-=\left\lfloor\frac{L}{b(D+1)}\right\rfloor,\qquad
m_+=\left\lfloor\frac{L+1}{b(D-1)}\right\rfloor+1.
\]

These floors are quotients of semiring elements by positive semiring elements, not applications of the desired T10. They are nonnegative, \(m_+>m_-\), since the second ratio is strictly larger than the first. They satisfy

\[
b(D+1)m_-\le L,\qquad b(D-1)m_+>L+1.
\]

For \(m_->0\), raising the upper comparison in (2) to \(bm_-\) gives
\[
(z^{bm_-})^N=(z^N)^{bm_-}<2^{(D+1)bm_-}\le2^L\le a^N.
\]
For \(m_-=0\) the desired weak inequality is automatic. Likewise, using the lower comparison in (2),
\[
(z^{bm_+})^N>2^{(D-1)bm_+}>2^{L+1}>a^N.
\]
Cancel the strictly monotone positive exponent \(N\). Thus with \(x=z^{m_-}\) and \(y=z^{m_+}\), both positive fractions, we have
\[
x^b\le a<y^b,\qquad 1\le x\le a. \tag{3}
\]
The bound \(x\le a\) follows since \(b\ge1\) and \(x\ge1\); alternatively Bernoulli gives \(x^b\ge1+b(x-1)\ge x\).

Write \(\Delta=m_+-m_->0\). The Euclidean quotient error is less than 1 on each end, so
\[
\begin{aligned}
\Delta
&<2+\frac{L+1}{b(D-1)}-\frac{L}{b(D+1)}\\
&=2+\frac{2L}{b(D^2-1)}+\frac{1}{b(D-1)}\\
&\le2+\frac{2an^2}{n^2-1}+\frac1{n-1}
<3a+3.
\end{aligned} \tag{4}
\]
The last strict inequality uses \(n\ge2\), \(n^2/(n^2-1)\le4/3\), and \(a>0\). In particular \(\Delta/n<3/(16(a+1))<1/2\). Applying (1) with \(t=1/n,m=\Delta\) and the exponent-addition law, we conclude
\[
0<y-x=x(z^\Delta-1)\le\frac{2x\Delta}{n}
\le\frac{2a\Delta}{n}<\frac{3a}{8(a+1)}<1. \tag{5}
\]

The essential mechanism is that the calibration uncertainty in (2) is only two adjacent powers, whereas choosing \(N=n^2\) forces \(D\ge n\). The resulting uncertainty in mesh index is \(O(a)\), and a mesh spacing \(1/n=O(a^{-2})\) converts this into absolute width less than one, even for infinite radicands. This is a finite algebraic estimate, not a limit argument.

## 5. Finish by one integer comparison

Use Euclidean division of \((n+1)^{m_-}\) by \(n^{m_-}\) to obtain the quotient \(q\), so \(q\le x<q+1\). Equations (3) and (5) imply \(y<x+1<q+2\), hence
\[
q^b\le a<(q+2)^b .
\]
Compare \(a\) to \((q+1)^b\). If \(a<(q+1)^b\), choose \(r=q\); otherwise choose \(r=q+1\). Either way \(r^b\le a<(r+1)^b\). The omitted \(a=0\) case has \(r=0\) by the zero and unit laws for \(b>0\). This proves T10.

## 6. Consequences and exact remaining obligation

1. Over the universal power/Bernoulli fragment and IOpen, T9 and T10 are interderivable. The prior theorem T10 implies T9 uses the same degree-one Bernoulli and Euclidean division assumptions. The previous dyadic-radicand reduction remains correct but is now strictly weaker as a reduction.
2. Both versions of Kovalyov Q5.2 are therefore exactly the corresponding universal-conservativity problem for IOpen with the universal power laws, the stipulated Bernoulli axioms, and **T9 alone**; equivalently T10 alone. The total-power IOpen tower in [the earlier construction](q52-iterated-power-tower-agent11.md) still lacks all-input T9; the power-closed Z-ring with [original-input floors](q52-power-closed-original-floors-agent11.md) still lacks IOpen and new-input T9. Neither solves this final embedding problem. A model construction can now concentrate entirely on binary logarithm floors without separately tracking any variable-root witnesses.
3. The proof gives an explicit uniform finite witness algorithm in the arithmetic-plus-power/log-floor language. Three binary logarithm floors (at the displayed powers of \(a,n,n+1\)), two index Euclidean divisions and one rational-mesh Euclidean division suffice; no search over a nonstandard-length interval is used. It applies to abstract powers, not just actual powers in a real exponential field.

Source: Kovalyov, [arXiv:2612.01938v1](https://arxiv.org/abs/2612.01938v1), Definition 2.14 and §5 Q5.2; the exact T9/T10 forms and assumptions are also recorded in the existing source-fidelity manuscripts in this dossier. No new direct primary PDF extraction or external priority search was completed for this lemma; its novelty is claimed only relative to the repository's previously established one-way reduction. Independent persistent nonauthor review and scoped prior-art assessment are requested. No Lean certificate or complete original resolution is claimed.

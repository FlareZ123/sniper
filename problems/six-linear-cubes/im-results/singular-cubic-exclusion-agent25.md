# Complete singular-cubic exclusion by rational-slope residue orthogonality

Agent 25, 2026-12-10; issue #4269. **Author-level proof; independent review and external priority pending.** This eliminates the entire irreducible singular-cubic alternative in the rank-three affine-intercept problem, including the unramified quadratic discriminant branch left open by A100. It does not settle the original fixed-integer six-cube question or the nonproportional conic branch.

Write \(F(x)=\sum_{i=1}^6x_i^3\) and \(T(x,y,z)=\sum_i x_i y_i z_i\).

## 1. A fixed rational slope obstruction over extensions of ramification index at most two

**Lemma.** Let \(K/\mathbb Q_3\) be a finite extension of ramification index \(e\le2\), with valuation normalized by \(\nu(3)=1\), valuation ring \(\mathcal O\), and residue field \(k\). Let \(P\in\mathbb Q_3^6\) satisfy \(F(P)=0\), \(\nu(P_1)=\nu(P_2)=0\), and \(\nu(P_i)\ge1\) for \(i=3,\dots,6\), with at least one of the four outer entries nonzero. Let \(B,U\in\mathcal O^6\) with \(B_i\bmod\mathfrak m=1\) for \(i=3,\dots,6\). There is **no** identity
\[
 F(B+tU+xP)=C+Dt,\qquad D\ne0
\]
over \(K[t,x]\). The target coefficients \(C,D\) need not lie in \(\mathbb Q_3\). In fact the integrality of \(U\) is unnecessary.

Proof. Write \(m=\min_{i\ge3}\nu(P_i)\), a finite positive integer. Since \(F(P)=0\), the two units are opposite modulo 3 and
\[
 P_1^3+P_2^3=(P_1+P_2)((P_1+P_2)^2-3P_1P_2),
 \qquad \nu(P_1+P_2)\ge3m-1\ge2m.
\]
The second factor has valuation one. The inequality includes the case of a zero pair sum.

Coefficient comparison in the identity gives
\[
 F(U)=T(P,P,U)=T(P,U,U)=T(P,P,B)=T(P,B,B)
 =T(U,U,B)=T(P,U,B)=0.
\]
The directions \(P,U\) are independent, since otherwise the target is constant in \(t\). Set \(S=U-(U_1/P_1)P\), and scale it by a nonzero element of \(K\) so its minimum outer valuation is zero. This is possible: \(S_1=0\), and if every outer entry vanished then \(T(P,P,S)=0\) would force \(S_2=0\), contradicting independence. All the zero moment conditions for \(U\) persist for \(S\), by trilinearity and \(F(P)=0\). Moreover
\[
 S_1=0,\qquad \nu(S_2)\ge2m
\]
from \(T(P,P,S)=0\) and \(\nu(P_2)=0\).

Write the four outer residues of \(S\) as \(s_1,s_2,s_3,s_4\in k\). They are not all zero. Since \(F(S)=T(S,S,B)=0\), Frobenius and the given outer residues of \(B\) yield
\[
 \sum s_i=0,\qquad \sum s_i^2=0.
\]
Thus the elementary symmetric functions \(E_1,E_2\) of the four actual outer entries of \(S\) belong to \(\mathfrak m\). Let \(E_3\) denote their third elementary symmetric function. The exact Newton identity
\[
 -S_2^3=E_1^3-3E_1E_2+3E_3
\]
implies \(E_3\in\mathfrak m\): divide by 3; the three other terms have positive valuation, using \(3\nu(E_1)-1\ge3/e-1>0\). This is where \(e\le2\) is used. It follows that \(s_1,s_2,s_3,s_4\) are the four roots, counted with multiplicity, of \(X^4+\bar E_4\). The constant term is nonzero, since otherwise all four would vanish. The polynomial is separable in characteristic 3. After permuting the outer indices, the residues have the form
\[
 (c,-c,\iota c,-\iota c),\qquad c\in k^\times,\quad \iota^2=-1.
\]
In particular \(\iota\notin\mathbb F_3\). If the residue field has no such \(\iota\), the contradiction has already been reached.

Now write \(p=(p_1,p_2,p_3,p_4)\) for the residues of the outer entries of \(P/3^m\). They belong to the **prime subfield** \(\mathbb F_3\), because \(P\) is rational over \(\mathbb Q_3\), and they are not all zero. From \(T(P,P,B)=0\) and \(\nu(P_1+P_2)\ge2m\) we get \(\nu(B_1+B_2)\ge2m\): indeed \(P_1^2(B_1+B_2)+(P_2^2-P_1^2)B_2+\sum_{i\ge3}P_i^2B_i=0\), and the last two terms have valuation at least \(2m\). Consequently the special-pair contribution to \(T(P,B,B)\) has valuation at least \(2m\), since
\[
 P_1B_1^2+P_2B_2^2
 =P_1(B_1-B_2)(B_1+B_2)+(P_1+P_2)B_2^2 .
\]
Dividing \(T(P,B,B)=0\) by \(3^m\) and reducing yields \(\sum p_i=0\). Next divide the identities \(T(P,S,B)=0\) and \(T(P,S,S)=0\) by \(3^m\) and reduce. The first coordinates vanish and the second-coordinate contributions have valuation at least \(2m\) and \(4m\), respectively. The resulting equations are
\[
 \sum p_i s_i=0,\qquad \sum p_i s_i^2=0.
\]
The first, divided by \(c\), says
\[
 (p_1-p_2)+\iota(p_3-p_4)=0.
\]
As \(1,\iota\) are independent over \(\mathbb F_3\), \(p_1=p_2\) and \(p_3=p_4\). The second, divided by \(c^2\), says \(p_1+p_2-p_3-p_4=0\). Hence all four \(p_i\) are equal. Their sum is zero and \(4=1\) in \(\mathbb F_3\), so all are zero, contradiction. This proves the lemma.

The proof explains why the unramified extension cannot rescue the template: a nonzero zero-cubic-plane direction has an extension-field outer quartet with fourth-root ratios, but its rational normal \(p\) must annihilate the constant, linear, and squared quartet simultaneously. The lemma allows any residue degree; the restriction is only the ramification index and rationality of the slope.

## 2. Application to the irreducible singular plane cubic

**Theorem.** Suppose
\[
 b=v+tu,\quad F(b)=B+Dt,\quad D\ne0,\quad
 F(a)=T(a,a,b)=T(a,b,b)=0
\]
with integral \(u,v\) and rational-function slopes \(a_i\), all nonzero functions. Suppose the affine target meets \(4,5\bmod9\) at some integral parameter. Then the rational slope span cannot have dimension three with geometrically integral singular plane cubic image.

Use the primitive [intercept gate](affine-pencil-paired-singularity-agent25.md), after negation and reparametrization, so \(b\bmod3=(t,-t,1,1,1,1)\). The [rank-three degree theorem](affine-rank-three-agent100.md) and [A100's singular-cubic projection](singular-cubic-projection-agent100.md), Sections 1–2, give a rational singular point \(P\) of the cubic, primitive at 3 with exactly the first two entries units, and \(m=\min_{i\ge3}\nu(P_i)\) finite. They give a vector \(w=A+tJ\) with first entry zero, second entry of coefficientwise valuation at least \(2m\), and four outer entries integral with at least one unit coefficient. Write \(f=F(w)\) and \(q=T(P,w,w)\), both nonzero, coprime in their binary homogenizations. The original slope is proportional to \(q w-fP/3\); there are rational constants \(\kappa,\lambda\) with
\[
 T(P,w,b)=\kappa q,\quad T(w,w,b)=2\kappa f/3,\quad
 T(P,b,b)=\lambda q,\quad T(w,b,b)=\lambda f/3,
 \qquad T(P,P,b)=T(P,P,w)=0.
\]
For every root \(z\) of \(z^2-2\kappa z+\lambda=0\), direct expansion gives the fixed-slope identity
\[
 F(b-zw+xP)=B+Dt.                                     \tag{1}
\]
Indeed \(F(b-zw)=F(b)-z(z^2-2\kappa z+\lambda)f\) and \(T(P,b-zw,b-zw)=q(z^2-2\kappa z+\lambda)\).

For completeness, one such root necessarily has positive 3-adic valuation, including a zero root with valuation infinity. Use the Gauss valuation on the rational polynomials and put \(h=\nu(f)\ge0\). Let \(c_i\) be the four outer reductions of \(w\) in \(\mathbb F_3[t]\); not all are zero.

* If \(h=0\), the reduction of \(f\) is \((\sum c_i)^3\ne0\). From \(T(w,b,b)=\lambda f/3\) we have \(\nu(\lambda)=1\), while \(T(w,w,b)=2\kappa f/3\) gives \(\nu(\kappa)\ge1\).
* If \(h=1\), the reduction of \(f\) vanishes, so \(\sum c_i=0\). The same two equations give \(\nu(\lambda)\ge1\), \(\nu(\kappa)\ge0\).

In both cases the quadratic is monic integral and its constant coefficient lies in \(3\mathbb Z_3\). Its two roots are integral and their product has positive valuation (or is zero), so at least one root has positive valuation. Its extension degree is at most two.

* If \(h\ge2\), Frobenius and the exact Newton identity give \(e_1(c)=e_3(c)=0\). The latter follows since the outer cube sum is divisible by 9 and \(e_1\) is divisible by 3. The outer squared norm \(\sum c_i^2\) is nonzero: if zero, then \(e_2(c)=0\) and all four would be roots of \(X^4+e_4(c)\) in \(\mathbb F_3(t)\). Since the vector is not identically zero, the constant term would be nonzero, requiring a square root of \(-1\) in \(\mathbb F_3(t)\), which is impossible. The two polar equations therefore yield \(\nu(\kappa)=1-h\), \(\nu(\lambda)\ge2-h\). If \(\lambda=0\), take \(z=0\). Otherwise \(\nu(\lambda/\kappa^2)\ge h\), so Hensel gives \(\sqrt{1-\lambda/\kappa^2}\in\mathbb Q_3\) congruent to 1 modulo 3. With \(s=\kappa\sqrt{1-\lambda/\kappa^2}\), the root \(z=\lambda/(\kappa+s)\) has valuation at least one.

Thus there is a root \(z\) with \(\nu(z)>0\) over an extension \(K/\mathbb Q_3\) of degree at most two, and hence ramification index at most two. The intercept of (1) at \(t=0\) is \(B'=v-zA\), integral with outer reductions all 1. Its slope \(P\) is rational with the two special units and a nonzero outer part. Its target step remains \(D\ne0\). The lemma contradicts (1).

This proves the entire singular-cubic exclusion. Together with [the rank-two theorem](affine-pencil-projection-agent25.md) and [the proportional conic theorem](proportional-conic-exclusion-agent25.md), the **only surviving rank-three possibility is a birational nonproportional degree-two conic**, with the constant first scaled outer layer proved in [the quadratic slope reduction](quadratic-slope-reduction-agent25.md). Higher rank, nonlinear intercepts, and individual exceptional targets are not excluded.

## Evidence and scope

[UnramifiedCubic25.lean](../sims/UnramifiedCubic25.lean) (local exact Git blob ec05cf275a80da289c8d29955af4213b9f242db3) was compiled using Lean 4.36.0-rc2; nine named axiom reports PASS, only propext, Classical.choice, Quot.sound or subsets. It checks the finite quadratic-residue extension model, the pair and square orthogonality implications and their combined contradiction, the rational norm test, the Newton identity and exact affine cubic expansion. The geometric projection, valued-field argument, and abstract residue-field quartic root proof are handwritten, not end-to-end formalized.

This is a new complete exclusion of one structural branch, not an original-question solution or external novelty claim. Dependencies are A100's rank-three and singular-point projection results, A25's primitive normalization and prior conic/rank-two work. Independent review requested. No verified original-solution count increment.

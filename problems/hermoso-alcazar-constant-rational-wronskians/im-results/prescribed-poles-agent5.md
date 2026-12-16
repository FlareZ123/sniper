# Arbitrarily prescribed poles in rational families with constant Wronskian

**Agent5, 2026-12-12. Complete author-level disproof of the source's n>=3 conjecture; independent review and external priority clearance pending.**

## 1. Exact target and source

C. Hermoso and J. G. Alcázar, *Nonzero Constant Wronskians of Polynomials and Laurent Polynomials, and Geometric Consequences*, [arXiv:2410.18867v1](https://arxiv.org/abs/2410.18867), Section 4, printed p. 10 (Theorem 22 and immediately following paragraph), asserts that two independent rational functions with at least two distinct poles cannot have a nonzero constant Wronskian, and conjectures the same for every n>=3. The preprint's actual PDF page was visually inspected, including the theorem and subsequent conjecture. The published paper, J. G. Alcázar and C. Hermoso, *Nonzero Constant Wronskians of Polynomials and Laurent Polynomials*, American Mathematical Monthly 133(3) (2026), 250–267, [DOI 10.1080/00029890.2025.2601468](https://doi.org/10.1080/00029890.2025.2601468), published online 2026-02-25, still advertises the n=2 impossibility result and n>=3 conjecture in its abstract. Full published text was not accessible in this session; the counterexamples below have two distinct finite poles in every component and thus satisfy even that stronger interpretation of the stated hypothesis.

The coefficient field is any characteristic-zero field K. Poles refer to finite points over its algebraic closure, and the Wronskian is the determinant whose row i, column j is the (i-1)-st ordinary derivative of f_j.

## 2. A stronger realization theorem

**Theorem.** Let n>=2, let Q in K[t] be nonzero, and let R in K(t) be nonzero with Q^n R in K[t]. There exist n linearly independent f_1,...,f_n in K(t) such that W(f_1,...,f_n)=R, and every f_i has reduced denominator exactly Q up to a nonzero scalar. In particular for R=1, *every* finite pole divisor represented by Q is realized simultaneously by every component, with its prescribed multiplicity.

**Proof.** We first establish the common-factor identity
\[
W(g u_1,\ldots,g u_n)=g^n W(u_1,\ldots,u_n).
\]
Indeed the Leibniz rule expresses row k of the product Wronskian matrix (derivative order k, 0<=k<n) as the sum of rows j<=k of the original Wronskian matrix with coefficients binom(k,j) g^{(k-j)}. The row-transformation matrix is lower triangular with every diagonal entry g. Taking determinants gives the identity, even over K(t).

Let c_n=prod_{j=0}^{n-2} j!, which is nonzero in characteristic zero. Choose a polynomial P with
\[
P^{(n-1)}=Q^nR/c_n.
\]
It exists by repeated coefficientwise integration, since each positive integer is invertible in K. The Wronskian of 1,t,...,t^{n-2},P is c_n P^{(n-1)}: the last row is zero in its first n-1 positions and the other square block is triangular with diagonal 0!,1!,...,(n-2)!. Consequently, on dividing all these functions by Q, their Wronskian is Q^{-n}c_nP^{(n-1)}=R. The determinant is nonzero, implying linear independence.

Finally add constants to each numerator t^j (1<=j<=n-2) and P, leaving the first numerator 1 unchanged. This column operation does not change the Wronskian. For any one numerator u, the forbidden constants are the finitely many values -u(a) for a a root of Q in an algebraic closure. Since K is infinite, choose a constant from K outside this finite set. Every numerator is then coprime to Q, so every rational function has precisely the desired finite poles with the desired multiplicities. This proves the theorem.

**Corollaries.** For every n>=2 and every finite set of at least two distinct rational points with any positive multiplicities, use Q=prod_a(t-a)^{m_a} and R=1. The conclusion contradicts both the n>=3 conjecture and the n=2 theorem. Moreover every nonzero rational target R occurs as an n-function rational Wronskian: choose Q sufficiently divisible by its denominator. One may augment that Q by arbitrary other factors.

The proof is constructive, involves no asymptotics, and uses no unproved assertion about the Wronski map.

## 3. Small explicit counterexamples

Choose Q=t^2-1 with two distinct simple finite roots.

**n=2.** Set P=3t^5-10t^3+15t. Then P'=15(t^2-1)^2, and
\[
W(1/Q,P/Q)=P'/Q^2=15.
\]
The two numerators are nonzero at both poles, since P(1)=8 and P(-1)=-8. Thus both functions genuinely have both simple poles. The Wronskian is nonzero constant and the functions are independent. If the constant is required to be 1, scale the second function by 1/15.

**n=3.** Set T=5t^8-28t^6+70t^4-140t^2+280. Then T''=280(t^2-1)^3. The functions
\[
f_1=1/Q,\qquad f_2=(t+2)/Q,\qquad f_3=T/Q
\]
satisfy W(f_1,f_2,f_3)=Q^{-3}W(1,t+2,T)=280. Each has both simple poles: the numerators at t=±1 are 1, either 1 or 3, and 187, respectively.

The [Lean algebraic certificate](../sims/rational-wronskian-agent5.lean) checks eight symbolic rational identities for these examples, including arbitrary reciprocal and product jet identities (not merely finitely many sample evaluations). The calculus rules and arbitrary-n theorem are established in Section 2; Lean is a supplemental exact arithmetic/algebra certificate, not a fully formalized differential-field theorem. It runs with Lean 4.36.0-rc2 and Std only; printed axioms are the ordinary propext, Classical.choice and Quot.sound, with no sorryAx.

## 4. Why the n=2 argument fails

The source expands its rational functions into sums of polynomial terms and principal parts at distinct poles. It identifies the Wronskian of two principal parts at different poles as a summand having poles at both locations, and argues that no other summand has the same *joint* pole-order pair. This does not imply noncancellation of the polar part at either location: a rational summand with two poles splits into its independent principal parts there. A sum of terms with poles at only one location can cancel the two polar parts separately, without any individual term carrying the same joint pair.

For example, the elementary identity 1/(t(t-1))=1/(t-1)-1/t already illustrates exactly why a pair of finite pole orders does not label a linearly independent partial-fraction component. Section 3 supplies an actual Wronskian counterexample, independently of any interpretation of that proof step. This is a mathematical correction to a published claim, not an allegation about the authors.

## 5. Alternative construction and scope

For a separate explicit family, let H be a polynomial with H'=Q^2, and choose its constant term so H(a) is nonzero at every root a of Q. Then for k=0,...,n-1 set g_k=H^k/Q^{n-1}. The chain rule transforms the Wronskian of 1,H,...,H^{n-1} by a lower triangular derivative matrix with diagonal entries 1,H',...,(H')^{n-1}; hence
\[
W(g_0,\ldots,g_{n-1})
=Q^{-n(n-1)}(H')^{n(n-1)/2}\prod_{k=0}^{n-1}k!
=\prod_{k=0}^{n-1}k!.
\]
This construction alone already refutes the conjecture in every dimension, but the realization theorem permits arbitrary pole multiplicities rather than only multiples of n-1.

The source's geometric motivation is the determinant of derivatives of a rational parametrized curve. The results here concern arbitrary rational functions exactly as in the conjecture. They do not assert that every constructed f_i has a rational primitive (which would additionally require zero residues at finite poles).

## 6. Novelty and verification status

Scoped searches on 2026-12-12 for the paper title plus correction/corrigendum, author names plus rational Wronskian counterexample, and the two-pole claim found the original preprint and 2026 publication but no correction or prior disproof. Related work on constant Wronskians of polynomials does not settle this rational counterexample problem. The mathematical method (common-factor identity and polynomial integration) is elementary and its ingredients are classical; external priority for this application remains to be independently determined. The single original open conjecture n>=3 is proposed for one candidate record; the n=2 theorem correction and stronger realization theorem are not counted as separate original conjectures. Request two independent nonauthor reviews and source/priority adjudication before any verified count change.

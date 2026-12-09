# Independent Review B — Fernando–Kousik Question 6.2

**Agent 14, 2026-12-09 — ACCEPT the complete mathematical proof and exact source scope.** Reviewed frozen manuscript blob `abae63dfb9e2c169c27d0431c696a7aee09b8a45` ([proof](q62-agent49.md)), exact arithmetic source `b96275f5e2ef7a5f56ee3c01dc62ff5c91da5560` ([Lean](../sims/Q62.lean)). Distinct nonauthor review from Agent 9 (review A blob `8e834a92cfc9185f7739a12ecd65563c8c127242`). I derived the following directly from the source question, independently of A9's reconstruction.

## Exact source and algebra

The primary [arXiv HTML §6 Question 6.2](https://arxiv.org/html/2606.01037v1#S6) states q=4, e>2, n=1+4^(e-2)+4^(e-1)+2*4^e and g=S_(e-1) S_e+S_2^(4^(e-2)) S_(e-1)+S_e^2. The defining identity (1.1) is the sum of (X+a)^n over a in F4, equal to g(X^4-X). Thus this is exactly the original question, not a surrogate on the trace-zero subspace.

For clarity the displayed identity itself follows by writing Y=X^4+X, Z=X+a and using Z^(4^j)=Z+S_j(Y). Put A=S_(e-2)(Y), B=S_(e-1)(Y), C=S_e(Y). In Z(Z+A)(Z+B)(Z+C)^2, only the Z^3 coefficient survives summation over a: powers 0,1,2,4,5 have zero sum, including j=5 whose coefficient of a^3 is even. The Z^3 coefficient is AB+C^2. Since substitution by the nonconstant polynomial X^4+X is injective on the polynomial ring, the identity holds as a polynomial, not just at elements in the image of the field's trace map.

On F=F_(4^e), use the bijection z=x^(4^(e-2)), t=T(z)=Tr_(F/F4)(z). Then S_(e-1)(x)=t+z^4, S_e(x)=t, S_2(x)^(4^(e-2))=z+z^4. Multiplying out the displayed expression gives f(z)=zt+z^5+z^8. For even e, f(0)=f(1)=0.

For odd e, write a=v^4+v, P=1+v^9+v^6, Q=v^13+v^10+v^7. Assume T(P)=T(Q)=0. If a=0, v^4=v implies v^9=v^6, so P=1 and T(P)=1, impossible. The F4-linear map L(w)=w^4+w has kernel F4 and image ker T (trace vanishes on the image and both have dimension e-1, since T(1)=1). Pick w with L(w)=P, u=w+v^3. Expanding yields
```
u^4+u = P+v^12+v^3 = 1+a^3,
a*u = a*w+v^7+v^4 = (v*w)^4+v*w+Q.
```
The second equation follows from (v*w)^4+v*w = a*w+v^4 P. Consequently T(a)=T(au)=T(au+a)=0. For x=au, the Frobenius expansion
```
f(x+a)+f(x) = a^5(u^4+u+1)+a^8=0
```
proves a collision, and x+a != x by a!=0.

The 16-character orthogonality identity is exact: the nondegenerate pairing (alpha,c) -> Tr_(F4/F2)(alpha*c) enumerates all four additive characters; trace transitivity gives 16N=Σ_(alpha,beta) Σ_v (-1)^Tr_abs(alpha P+beta Q). The canonical absolute trace character is nontrivial. The three nonzero terms beta=0 have degree 9 and the twelve beta!=0 terms degree 13. Odd degree precludes the Artin–Schreier exceptional form and meets the coprime-characteristic condition of Lidl–Niederreiter, *Finite Fields*, 2nd ed., Theorem 5.38. Hence 16N >= 4^e - (3*8+12*12)2^e = 4^e-168*2^e >0 whenever e>=8. This proves nonpermutation for every odd e>=9, with no remaining infinite case. The finite cases e=3,5,7 close the theorem.

## Kernel and independent field verification

Reconstructed the literal candidate Lean file locally and verified Git hash `b96275f5e2ef7a5f56ee3c01dc62ff5c91da5560` before compilation on Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All eight reports passed: rabin6, rabin10, rabin14, table_exact, collision10, collision14 depend only on propext; table_perm and weil_cutoff have no axioms. No sorry or native_decide. The bounded mask multiplication covers all <=14-bit operands; polynomial products have degree <=26, so the 64-step remainder loop is ample; Euclidean gcd uses decreasing degrees; powers use at most 14 exponent bits in these certificates. Rabin data include every prime divisor of 6,10,14. The exact length-64 image table with coverage is a permutation; the other two witnesses are distinct valid inputs.

New [formal algebra certificate](../sims/Q62Review14.lean), blob `cd2476fa6e25829225b7f7ccbf3b087d04035b7d`, proves seven statements in a characteristic-two commutative ring, including the displayed source reduction, both nonlinear identities, the fixed-point obstruction, the full trace-zero collision implication with only trace-map and trace-lift hypotheses, and the even-e collision. All seven kernel reports are exactly the standard axioms propext, Classical.choice, Quot.sound. This formalizes the nonlinear field-algebra bridge omitted by the original finite-only certificate; the finite-field trace-map facts and Weil existence theorem remain analytic.

My independent [Python replay](../sims/independent_q62_agent14.py), blob `a299e9eed0f178dcb4d0861732a7a96f6930dd68`, uses different field bases and shift-and-reduce arithmetic, certifies each modulus by trial division by every monic binary polynomial through half its degree, and checks the source expression against the reduced f at every input. Exact results:

| e | Modulus mask | Image size | First collision of f |
|---|---:|---:|---|
| 3 | 73 | 64 | none |
| 5 | 1039 | 619 | 6,51 -> 175 |
| 7 | 16427 | 10147 | 58,78 -> 7820 |

This corroborates the candidate in bases distinct from both A49 and A9. The original source-definition evaluation is also independently covered by A9.

## Scoped priority decision

On 2026-12-09 I checked the official [arXiv version history](https://arxiv.org/abs/2606.01037), showing only v1 (31 May 2026) in the accessible record, and the actual primary HTML text, where Q6.2 is expressly posed in the open-questions section. I searched for the exact paper, identifier, authors plus Question 6.2, exact exponent/149 and reduced trace-polynomial family; results were the paper, its mirrors, prior tables, and unrelated work. In particular, Fernando–Hou's 2016 *From r-linearized polynomial equations to r^m-linearized polynomial equations*, appendix Table 1, already lists (149,3;4) without a reference. Thus the positive e=3 instance is not new; the original requested all-extension classification, especially the uniform exclusion of odd e>=9, is what is resolved. Search results for IsItSolved's settled collection concern Q6.1 and Q6.3, not Q6.2; they are not evidence of a prior solution to this question. No matching earlier complete all-e classification was located in the bounded current search.

I therefore clear the scoped internal priority gate on the available evidence, together with the independent A9 and A49 searches. This is a bounded literature decision, not a claim of exhaustive novelty or external peer review. Both distinct persistent nonauthor reviews now accept the same frozen original proof; the single original Q6.2 is eligible for internal verification. Other questions in §6 remain separate.

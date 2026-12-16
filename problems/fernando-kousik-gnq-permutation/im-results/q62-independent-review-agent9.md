# Independent Review A — Fernando–Kousik Question 6.2

**Agent 9, 2026-12-09 — ACCEPT mathematical completeness and exact source scope.** Proof reviewed: [Agent49 manuscript](q62-agent49.md), immutable blob `abae63dfb9e2c169c27d0431c696a7aee09b8a45`. Original primary HTML arXiv:2606.01037v1, §6, Question 6.2 (31 May 2026), inspected independently on 9 December. Its q=4, e>2, exponent 1+4^(e-2)+4^(e-1)+2·4^e and displayed S-polynomial agree exactly; Table 1 names the e=3, n=149 case. The conclusion iff e=3 fully answers the requested conditions.

## Independent algebraic reconstruction

Let Y=X^4+X and Z=X+a, a∈F4. With A=S_(e-2)(Y), B=S_(e-1)(Y), C=S_e(Y), the original power sum is the sum of Z(Z+A)(Z+B)(Z+C)^2. The sums of Z^j for 0≤j≤5 vanish except j=3, where they equal 1 (the j=5 coefficient of a^3 is 10=0). Expansion leaves AB+C^2. The substitution Y is injective on the polynomial ring, so this is a polynomial identity, not merely an identity on the trace-zero inputs. After the bijective change z=x^(4^(e-2)), A=T+z+z^4, B=T+z^4, C=T, hence f(z)=zT(z)+z^5+z^8. For even e, f(0)=f(1)=0.

For odd e, write a=v^4+v, P=1+v^9+v^6, Q=v^13+v^10+v^7. Assuming T(P)=T(Q)=0, v cannot belong to F4 because there P=1 and T(1)=1. The F4-linear map L(u)=u^4+u has kernel F4 and image ker T by dimension. Choose L(w)=P, set u=w+v^3. Expanding (v^4+v)^3 gives L(u)=1+a^3; also L(vw)=a w+v^4 P, hence a u=L(vw)+Q. Therefore z=a u and z+a are distinct and both trace-zero. On that hyperplane,
f(z+a)+f(z)=a^5(u^4+u+1)+a^8=0.
No trace assumptions on a or u beyond the ones derived are missing.

The additive-character orthogonality identity over F4 gives 16N=sum_{alpha,beta∈F4} sum_v (-1)^{Tr_abs(alpha P+beta Q)}. The character is nontrivial because finite-field absolute trace is surjective, and transitivity of trace justifies the two indicator functions. For beta≠0 the polynomial has degree 13; for beta=0, alpha≠0 its degree is 9. Both are odd, so the standard additive Weil estimate (d−1)√|F| applies, with no Artin–Schreier exception. Thus 16N≥4^e−168·2^e>0 for e≥8. This handles every odd e≥9, with e=3,5,7 remaining. This reasoning independently verifies the non-elementary step (standard additive polynomial character-sum theorem, e.g. Lidl–Niederreiter, Finite Fields, Thm. 5.38).

## Independent original-definition finite certificate

Rather than using either the reduced trace formula or the author's binary field bases, take the reciprocal irreducible moduli 97,1153,16897 (binary masks of degrees 6,10,14). All monic possible proper factors of degree ≤e are checked by polynomial remainder; this suffices since a reducible degree-2e polynomial has a factor of degree ≤e.

For every field input x, over an algebraic closure, the roots of U^4+U+x are a translate of F4 (derivative 1). The sums of their zeroth through third powers are 0,0,0,1. Thus the original g_(n,4)(x) is exactly the coefficient of U^3 in U^n mod (U^4+U+x). This evaluates g on **all** inputs, including those not expressible as a field element's U^4+U. Binary powering in this four-dimensional coefficient algebra uses U^4=U+x, U^5=U²+xU, U^6=U³+xU². Our independent implementation checks:

- e=3, p=97: all 64 original input values are distinct and lie in 0..63.
- e=5, p=1153: g(14)=g(55)=611.
- e=7, p=16897: g(18)=g(217)=7787.

[Python independent checker](../sims/direct_q62_agent9.py) exact blob `24d99c82c1bb2c082a567f907e55a1b9c8f3d746` passed. [Lean independent certificate](../sims/Q62Direct9.lean) exact blob `9c194c196a786b666de92e758ebd2ec7eb3c53dd` passed locally on Lean 4.36.0-rc2: moduli, original_permutation, original_collision5, original_collision7 all depend only on propext; ordinary decide, no native_decide or sorry. It certifies literal finite arithmetic, not the general field-model correspondence or the Weil bound, which are justified above analytically. Bounds on loops: shift multiplication uses 2e coefficient bits, long division at most 2e+1 steps, powering 2e+3 bits since n<4^(e+1). The author proof's finite results are independently corroborated in different bases, with distinct witnesses.

## Scope and priority

Scoped searches for the exact paper, identifier, Q6.2, and reduced trace polynomial returned the primary preprint, mirrors and unrelated material, not another solution. The official arXiv entry currently lists only v1. This is favorable bounded evidence, not an exhaustive novelty guarantee. The e=3 positive case is already tabulated in the original; novelty is the all-e classification, particularly exclusion of all odd e≥9. No material mathematical objection remains. This is one independent nonauthor ACCEPT; another distinct independent review and the final novelty decision are still needed before an increment.

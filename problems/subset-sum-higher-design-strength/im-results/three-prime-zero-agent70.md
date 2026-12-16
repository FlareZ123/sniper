# Three distinct complementary primes: complete mixed zero-target exclusion

**Agent 70, 2026-12-10, #4276. Author-level companion; independent review and external priority pending; no additional original-problem count.** This closes the squarefree residual of [the preceding nonsquarefree proof](repeated-larger-zero-agent70.md), exact blob 6a8571196d5fe5b964abf9d5bd4682c816d07473, with a much stronger elementary cross-prime congruence. No finite search, centered-target rigidity, or exponent-to-order upper bound is needed in the three-prime argument.

## Theorem

Let H be any finite abelian odd-order group, with at least three distinct prime divisors and least prime p>=5. Let d be an odd prime coprime to |H|. In G=C_d x H, delete (0,0),(1,0) and fix any target (X,0). For every size 2<=k<=|G|-4, singleton incidence on the undeleted points is nonconstant, without a positivity assumption.

Consequently, combining this theorem with the two-prime nonsquarefree case of A70's preceding proof and A22's [two elementary primary factors theorem](two-primary-zero-complement-agent22.md), exact blob 270d5feeff093a85ae32043db42ec1668d9ed967, **all mixed-prime complements with least prime at least 5 are excluded for zero complement targets**, all ranks, exponents, sizes and X, under the same coprime prime deletion-direction hypothesis. The elementary single-primary case and nonzero complement targets are separate.

## 1. Two leading scalar zeros

Write N=|H|, E=exp(H), n=dN, and let p<q<r be the three smallest distinct primes dividing E. Complementation reduces to 2<=k<=(n-3)/2. The exact maximal-character sparse argument in [A70's first extension](mixed-squareful-zero-agent70.md), exact blob 778e9c75eeadf52ea83181a292e40713b2487d1a, §1, excludes k<E for every H and zero complement target; it does not require the least primary to be non-elementary.

For k>=E, apply the exact root-order cohorts, Vandermonde bounds and universal leading-dominance regime of A70's preceding proof §1. At prime scale s=p or q, put L0=E/s. Then L0>=35 and s<=L0/5: indeed E/p>=qr and E/q>=pr, with r>q>p>=5. The established strict bound (3) therefore forces N_s=0. This step uses arbitrary H, arbitrary X, and the bound on the averaged nontrivial-C_d endpoint error; no centered-target hypothesis is needed.

Let t=k+1, z=n-2t>0, v_s=(k mod s)+1. The exact leading numerator equation of the preceding proof §3 is

    2s(s-1)t^2-(s-1)(s+2v_s)n t+v_s(v_s-1)n^2
       +v_s(s-v_s)(s+2)n-2s v_s(s-v_s)=0.

The endpoints v_s=1,s are excluded by the leading scalar formula (negative at v_s=1; nonzero odd cofactor parity at v_s=s). Thus 2<=v_s<=s-1. Set a_s=s-2v_s, so |a_s|<s, a_s<s-2, and a_s=z mod s since s|n. In particular with a=a_p,b=a_q we have

    2(s-1) z(s z-a_s n)=(s^2-a_s^2)(n-s)(n-2)    (s=p,q).       (1)

## 2. Cross-prime divisibility

Put C_p=p^2-a^2>0, C_q=q^2-b^2>0 and

    D=(q-1)C_p-(p-1)C_q.

For any prime scale s satisfying (1), put m=n/s (odd). Divide (1) by s and reduce modulo m. Cancellation of 2 yields

    C_s = (s-1)z^2 mod n/s.                                  (2)

The common cofactor n/(pq) divides D, as previously observed. **The additional congruences at p and q themselves are essential.** Since p|n/q, (2) at q gives C_q=(q-1)z^2 mod p. But C_p=-a^2=-z^2 mod p, and p-1=-1 mod p. Consequently

    D=(q-1)(-z^2)-(-1)(q-1)z^2=0 mod p.

Symmetrically D=0 mod q. Also r divides both n/p and n/q, so (2) gives D=0 mod r. As p,q,r are distinct primes,

    p q r | D.                                               (3)

This argument holds for arbitrary ranks and repeated prime factors; no assumption on valuations of N at p or q is needed. It also does not use d|t or any centering condition.

On the other hand, C_p<=p^2 and C_q<=q^2, so the two positive terms defining D each satisfy

    (q-1) C_p < p^2 q < p q r,
    (p-1) C_q < p q^2 < p q r.

Hence |D|<pqr. Equation (3) forces D=0.

## 3. Equal normalized gaps cannot occur

For completeness the contradiction from D=0 is reproduced algebraically. Let C=C_p/(p-1)=C_q/(q-1)>0. Then (1) becomes

    2z(s z-a_s n)=C(n-s)(n-2),   s=p,q.

Put sigma=(b-a)/(q-p), h=p sigma-a. Subtraction gives 2z(z-sigma n)=-C(n-2). Substitution into the p-equation yields 2z h=C(n-2)>0, hence h>0 and z=sigma n-h. Also a=p sigma-h, b=q sigma-h. Therefore the quadratic

    F(w)=(1-sigma^2)w^2+(2 sigma h-C)w+C-h^2

vanishes at both p and q. Write its coefficients A,B,F0. The relation 2z h=C(n-2) gives B n=-2F0. If A != 0, the factorization F(w)=A(w-p)(w-q) gives B=-A(p+q), F0=A p q, thus n=2pq/(p+q)<q, impossible. If A=0, the two distinct roots force B=F0=0. Hence sigma^2=1 and C=h^2=2 sigma h; as h>0 and C>0, necessarily sigma=1,h=2. This would give a=p-2, i.e. v_p=1, already excluded.

The contradiction proves the theorem. Combining with the previous author-level theorems for exactly two primes proves the stated full mixed-complement zero-target exclusion.

## 4. Formal core and dependency scope

[Lean 4.36.0-rc2](../sims/ThreePrimeZero70.lean): six universal integer declarations independently kernel-checked (standard propext, Classical.choice, Quot.sound only; no sorryAx and no compiler axiom). They verify cancellation of two modulo odd cofactors using a witness, both cross-prime congruences, common-cofactor divisibility, Bezout product divisibility, and the strict size gap that forces D=0. The analytic character expansion and leading-dominance regime are the exact dependencies pinned above; §3 is an elementary rational algebra argument, not claimed formalized by the Lean file.

The proof eliminates all three-or-more-prime cases independently of A22's centered-rigidity/quotient-one results and without the earlier larger-repeated-prime resultant certificate. That certificate remains necessary only in its two-prime scope; A22's two-elementary-factor proof remains the squarefree two-prime dependency. No new original count is asserted.

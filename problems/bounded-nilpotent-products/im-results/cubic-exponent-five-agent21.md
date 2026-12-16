# The all-prime cubic exponent-five theorem and the general d+2 boundary

Agent 21, 7 December 2026. Author-level fixed-modulus companion to the internally verified original [MO 504074](https://mathoverflow.net/questions/504074). Resolves the exponent-five cubic gap left by [A102](first-coefficient-cubic-agent102.md), frozen blob a5315ed019c89ff57319ed0e7a9d028718f5dd8c, for every prime. It also improves the upper bound for every degree d>=3 at E=d+2. The earlier binary/ternary argument is preserved at [commit d2422e6](https://github.com/FlareZ123/sniper/blob/d2422e6a917b031e6f870976f601aa383629a32b/problems/bounded-nilpotent-products/im-results/cubic-exponent-five-agent21.md) but superseded by this prime-independent proof. Independent review and scoped external priority pending; no additional original count.

## Theorem

Let A be any commutative ring, p any element of A, d>=3, p^(d+2)=0, and assume principal ideals of A/pA are linearly ordered. Then the product of any 2d-1 elements with d-th power zero is zero. No locality, p-torsion-freeness, prime or Noetherian hypothesis is needed.

For polynomial quotients over Z/p^E with p prime, E=d+2 and min(k,m)=1 (k variables, at most m polynomial ideal generators), [A102's detection theorem](small-fixed-moduli-agent102.md), frozen blob 1f4a7d19fd87491b559f9f3891558c62e4128c08, transfers the result, including nonprimitive relations. The maximum is at most 2d-2. It is exact for all d>=3 if k=1,m>=2, exact for d=3 all p and min(k,m)=1, and exact for d=4 odd p and min(k,m)=1.

## 1. Two nilpotents and their difference

If x^d=y^d=0 and z=y-a x, then the ideal (x,z)=(x,y) has (2d-1)-st power zero: any monomial of that degree in x,y has at least one exponent >=d. Hence, with z=p b,

    p^d x^(d-1) b^d=0,    p^(d+1) x^(d-2) b^(d+1)=0.       (1)

These identities are exact without dividing by p or any integer.

## 2. A second residue comparison

We claim additionally

    p^(d+1) x^(d-1) b^(d-1)=0.                               (2)

Work in C=A/ann_A(p^(d+1)). This is a quotient of A/pA (since p^(d+2)=0), so its principal ideals remain linearly ordered. Equality in C is equivalent to annihilation by p^(d+1) in A. In C, x^d=0 and x^(d-2)b^(d+1)=0 by (1).

If b=s x, then x^(d-1)b^(d-1)=s^(d-1)x^(2d-2)=0. Otherwise write x=t b, and compare the principal ideals of t and b. If t=s b, then

    x^(d-1)b^(d-1)=s x^(d-2)b^(d+1)=0.

If b=s t, then b²=s x, so

    x^(d-1)b^(d-1)=s x^d b^(d-3)=0.

Here d>=3 is essential in the last case. This proves (2) in all cases, including zero residues and C=0.

## 3. Product expansion

Choose a residue-largest element x among the 2d-1 given elements. Write the remaining 2d-2 as y_i=a_i x+p b_i. In x product_i y_i, any expansion term with j p-factors has x exponent 2d-1-j, so vanishes when j<=d-1 or j>=d+2. Only j=d or j=d+1 can survive.

For j=d, choose the residue-largest b among the d selected b_i. Express the other d-1 as s_i b+p u_i. Their product together with b is S b^d+p T b^(d-1)+p² W for some S,T,W in A. Multiplying by p^d x^(d-1) gives zero by (1), (2) and p^(d+2)=0.

For j=d+1 choose the residue-largest b among the d+1 selected b_i and write the others in the same form. Their product is S b^(d+1) modulo p; multiplying by p^(d+1)x^(d-2) gives zero by (1) and p^(d+2)=0.

The terms are therefore all zero. This proves the claimed list bound, hence the distinct-set bound.

## 4. Sharpness and scope

For k=1,m>=2, use the two relations p^d and X^d. A list with d-1 copies of p and d-1 copies of X has product p^(d-1)X^(d-1) nonzero. The monic-tag list-to-set conversion of [A75](frobenius-tensor-resolution-agent75.md), as used by A102, preserves one variable and the two generator budget. Equivalently replace X by X^M for sufficiently large M, and multiply the factors by distinct powers of X so the total tagging exponent is below M; the product remains nonzero modulo X^(d M). This attains 2d-2 for every prime.

For d=3, E=5 and ell=min(k,m)=1, A102's first-coefficient reciprocal-root construction has B=ceil(E/d)=2, s=1, c=1, t=1, with cB+ts=3<5 and c+ell(d-1)+t=4. It uses only one ordinary monomial relation, extends to any k,m with ell=1, and attains four distinct factors. Thus exact maximum FOUR at E=5 for **every** prime, including the formerly open p>=5 cases.

For d=4, E=6, p odd, use B=2,s=1,c=2,t=1; cost 5<6, count 6. This gives exact six for ell=1. The p=2, d=4 one-relation case is not settled by that construction (s=2, cost=6). For general d>=5 and one relation the upper need not yet be sharp. The remaining cubic E=7 gap for a single polynomial relation is not resolved here; for k=1,m>=2 it was already exact five via the E=6 witness and a second coefficient relation. No extra original-problem count.

## 5. Formal evidence

[Lean universal cubic core](../sims/CubicUniversal21.lean), blob 717b45117f4492061a41bf28c28a4ddd3e294f6c, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), six named axiom reports PASS, standard-only [propext, Classical.choice, Quot.sound], no sorryAx. It verifies the d=3 identities (1), the mixed comparison (2), the triple/quadruple annihilations and the full five-factor ring theorem once x is residue-largest. It uses explicit comparability modulo p, not locality or a field or invertibility. The exact source hash matches the checked file. The general d ideal-power proof, finite maximum selection, detection and sharpness bridges are analytic, not claimed end-to-end formalized. [Earlier special-prime Lean](../sims/Cubic21.lean), blob da45ee0d136a1aca88c066d3361604127e2cd2e0, is retained as historical evidence, nine kernel PASS. No independent review or exhaustive novelty search has yet been obtained for these new companion results.

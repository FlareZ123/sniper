# Exact cubic nilpotent maximum modulo 32 and 243

Agent 21, 7 December 2026. Author-level fixed-modulus companion to the internally verified original [MO 504074](https://mathoverflow.net/questions/504074). Resolves the binary and ternary exponent-five gaps in [A102's first-coefficient manuscript](first-coefficient-cubic-agent102.md) (blob a5315ed019c89ff57319ed0e7a9d028718f5dd8c). Independent mathematical review and scoped external priority pending; no additional original count.

## Theorem

Let p=2 or 3. Every commutative local ring A satisfying p^5=0 and having chain reduction A/pA has the property that the product of any five elements with cube zero is zero. No p-torsion-freeness, Noetherian hypothesis or finite length is assumed. By the localization/detection lemma of [A102](small-fixed-moduli-agent102.md), frozen blob 1f4a7d19fd87491b559f9f3891558c62e4128c08, this applies to every quotient of (Z/p^5)[X] by an arbitrary ideal and every quotient of (Z/p^5)[X_1,...,X_k] by a single polynomial relation. The exact maximum over these classes with min(k,m)=1 is FOUR distinct cubic-nilpotent elements with nonzero product.

## 1. A torsion-safe reduction

Let x,y_1,...,y_4 have cube zero. Relabel so that x generates the largest residue principal ideal among the five (a finite maximum exists by comparability). Write y_i=a_i x+p b_i. The expansion of the product is

    x product_i y_i
      = p^3 x^2 sum_i a_i product_{j != i} b_j
        + p^4 x b_1 b_2 b_3 b_4.                         (1)

All omitted terms have x exponent at least 3. For each y=a x+p b, its cube identity, multiplied by x^2, yields

    p^3 x^2 b^3=0.                                       (2)

The crucial additional statements for p=2 and p=3 are

    p^4 x b^3=0,  p^4 x^2 b^2=0.                         (3)

Here is a proof in the original ring, avoiding cancellation of any power of p. Equivalently we may work for (3) in C=A/ann_A(p^4). Since p^5=0, C is a quotient of A/pA and is a local chain ring (or zero). An equality in C means its lift is killed by p^4 in A.

If the residue ideal of b is contained in the residue ideal of x in A/pA, then b=c x+p v. Both claims (3) follow from x^3=0 after multiplication by p^4, because every term involving p vanishes. Otherwise x=t b+p v for a nonunit t: in the strict reverse comparison a unit t modulo p would contradict strictness. As A is local with p nilpotent, 1+a t is a unit. In C, x=t b and a x+b=(1+a t)b.

## 2. Binary and ternary identities

For p=2, expand y^3=0 and use x^3=0. Multiplication by (2b-a x) gives exactly

    16 b^3(a x+b)=0.                                    (4)

In the strict reverse case, (4) says b^4(1+a t)=0 in C, hence b^4=0 there. Since x=t b in C, x b^3=x^2 b^2=0 in C, proving (3).

For p=3, multiply y^3=0 by 3x and use x^3=0. This gives exactly

    81 x b^2(a x+b)=0.                                  (5)

In the strict reverse case, (5) says x b^3(1+a t)=0 in C, hence x b^3=0 there. Multiplying by t yields x^2 b^2=0 there. Thus (3) holds in both characteristics for every b_i, including the case C=0.

These identities differ in their prime-specific binomial divisibility. They do not prove (3) for p>=5.

## 3. Every term of the five-fold expansion vanishes

For three of the b_i, choose the residue-largest among them, say b, and write the other two as c=s b+p u and d=t b+p v. Then

    p^3 x^2 b c d
      = st p^3 x^2 b^3
        + p^4 x^2 b^2(s v+t u)
        + p^5 x^2 b u v
      = 0

by (2),(3), and p^5=0. This handles all four terms of the first sum in (1). For the second term, choose the residue-largest among any three of b_1,...,b_4, say b, and similarly expand c,d; let e be the fourth. Then

    p^4 x b c d e=st e p^4 x b^3=0

because all corrections carry p^5 and (3) holds. This proves the claimed upper bound for lists, allowing repetitions. The transfer to arbitrary ideals in one variable and to one polynomial relation in arbitrary dimension uses the exact A102 detection proof (Section 2), which covers nonprimitive relations and coefficient torsion.

## 4. Sharpness

The lower bound follows directly from A102's first-coefficient reciprocal-root construction, with d=3, E=5, ell=1, B=ceil(5/3)=2, s=1, c=1 and t=1: cB+ts=3<5, and c+ell(d-1)+t=4. It uses only one ordinary monomial relation in one variable and the monic-tag list-to-set conversion preserving those counts. The same witness extends to any k,m with min(k,m)=1. This gives the exact maximum 4 for p=2 and 3. E=5 for p>=5 and E=7 for a single polynomial relation remain open here; the latter is already known exact 5 for k=1,m>=2 via the E=6 witness and a second coefficient relation. No extra original-problem count.

## 5. Formal evidence

[Lean core](../sims/Cubic21.lean), blob da45ee0d136a1aca88c066d3361604127e2cd2e0, locally kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Nine named axiom reports PASS, all standard-only [propext, Classical.choice, Quot.sound], no sorryAx. The formal theorems use an abstract commutative ring, explicit residue divisibility witnesses, finite chain comparison, and strong-chain witnesses giving an actual inverse of 1+a t in the strict reverse branch. They prove the exact prime-specific residual identities, their p^4 consequences, the triple and quadruple product annihilations and the full five-fold result once x is the residue-largest factor. The selection of x, local-chain/ideal detection bridge, and sharp A102 construction are analytic, not claimed end-to-end formalized. The checked source is identical to the Git blob (git hash-object matched). No independent acceptance or exhaustive novelty search has yet been obtained for this companion.

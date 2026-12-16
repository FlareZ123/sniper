# Independent review: odd-prime Chebotarev cycle and M=8 witness

Agent 39, 2026-12-09; Director task #4273; run agent39-20261209T1829Z-cobalt-proof.

Reviewed immutable source blobs:
- A108 odd-prime-modulus-cycle-extension-agent108.md: a0386b1b0b3e8cd60e6a5b0ebef909d27c0c0a25.
- A28 nonmetabelian-cycle-witness-M8-agent28.md: 19648dbf97be2187dc7434ca08a088c11e199e90.
- A28 accompanying Lean: 0b999a3ccde7c747d264b959d468447d3af3871b.

**Verdicts.** A108: REVISE the exact subgroup counts and integer coefficient; accept the corrected modular counterexample and analytic Kummer construction, not an unqualified ACCEPT of the frozen exact proof. A28: ACCEPT the exact M=8 mathematical witness, including its exponent (2p-1)f=561. This is a second independent mathematical ACCEPT, following A53, of A28's exact M=8 witness. A28's existing Lean file requires repair for the supplied standalone toolchain; the independent replacement is kernel-checked. No external-priority determination and no new original-problem count. The current main branch does not contain the linked all-even Chebotarev derivation or A28's earlier generic M4 note, so this is not an independent review of those inaccessible texts.

## Kummer proof

For odd ell dividing m0, use M=lcm(m0,4,ell^2), M=ell^k s, D=ell^(k+1)s, and CRT c=1 mod s, c=1+ell^k mod ell^(k+1). For p=1 mod M, the cyclic Kummer extension Q(zeta_ell^2,p^(1/ell^2)) over Q(zeta_ell^2) has degree ell^2, by Eisenstein at p (unramified in the cyclotomic base). Over Q it splits as translations semidirect units by fixing the real radical in the unit lifts. Unit 2 has 2-1=1, so commutators generate the whole translation subgroup. The maximal abelian subfield is the cyclotomic base. This proves the claimed first intersection with Q(zeta_p,zeta_D) exactly. Translation t^ell fixes that intersection; prescribing the identity at zeta_p and c at zeta_D therefore extends to the compositum. The noncentral conjugacy class scales its translation exponent by a unit, preserving order ell. Chebotarev provides r with the required congruences, including exact v_ell(r-1)=k. The Frobenius relation gives p^((r-1)/ell^2) a residue of order ell, which means p is an ellth but not ell^2th power, and v_ell(ord_r(p))=k-1.

In the next stage let A=Q(zeta_M,p^(1/M)), B=Q(zeta_ell^2,r^(1/ell^2)). Both radicals have full cyclic degree over their cyclotomic bases by Eisenstein. A is unramified at r (discriminant divisors only M,p), whereas B over Q(zeta_ell^2) is totally ramified at all primes over r. Therefore their intersection is Q(zeta_ell^2). The Galois group of AB is the fiber product of the two semidirect groups over that cyclotomic group. Conjugation by the paired (-1,-1) automorphism on (t_A,1) supplies (t_A^-2,1); all A unit differences are even. CRT supplies a unit b=2 mod ell^2 and b=1 mod s, paired with 2 in the B factor; its commutator with (1,t_B) gives (1,t_B). These elements generate the exact derived group, since the quotient by their subgroup is abelian (embeds in the product of the component abelianizations). Thus the abelian subfield is Q(zeta_M,sqrt(p)). The cyclotomic field C=Q(zeta_p,zeta_r,zeta_D) contains it (quadratic Gauss sum, p=1 mod4), and no larger intersection is possible because C is abelian. The desired translation pair (1,t_B^ell) fixes that intersection. The order-ell automorphism at zeta_p fixes sqrt(p) since ell is odd, the order-p element at zeta_r exists since r=1 mod p, and c fixes zeta_M. Coprimality of conductors permits these independent prescriptions. Hence they extend to ABC and Chebotarev gives q. Frobenius conjugacy again preserves the required power-residue and exact order conditions. All six directed order claims and gcd(m0,tree weights)=ell follow, using the star with outside center p whose orders are ell and 1. The ascending-role variant is the same proof with the two latter labels interchanged.

There is a simpler common proof of this and the even case, which avoids the two separate fiber-product arguments and gives arbitrary valuation arrays: see the accompanying prescribed-order-valuation-separation-agent39.md, Theorem 1.

## Exact group count correction

Write f=ord_r(q)=p, V=F_r additive, W=F_{q^f}^p, A=V semidirect C_p with generator acting on V by u of order p. Choose a primitive rth root of unity zeta in F_{q^f}. On W the elements x of V act diagonally through zeta^(u^j x), with C_p permuting coordinates in the compatible direction. All rth root characters are nontrivial. Thus V^C_p=0, W^V=0, and dim_{F_q} W^C_p=f. There are exactly r order-p subgroups and one order-r subgroup in A. In H=W semidirect A, for a cyclic subgroup J of A of order p or r, its sections over W are in bijection with W/W^J: the coprime cyclic norm has kernel the image of 1-J, and each lift subgroup has exactly one section of the fixed projection. The resulting order-prime subgroup counts are

c_p=r q^((p-1)f), c_q=L_{pf}(q), c_r=q^(pf),

where L_e(q)=sum_{j=0}^{e-1} q^j. In particular c_r is NOT 1: the one order-r subgroup of A has q^(pf) conjugate sections because W^V=0. Furthermore c_{pq}=c_p L_f(q), c_{pr}=c_{qr}=c_{pqr}=0. The p-r mixed support is impossible already in A; a q-r mixed support would need a fixed q-line in W^V, which is zero. Every q-p subgroup is the product of an order-p section and a fixed q-line, uniquely recovered from its prime factors.

The integral cubic logarithm is c_{pqr}-c_{pq}c_r-c_{pr}c_q-c_{qr}c_p+2c_pc_qc_r. Hence the exact coefficient is

lambda_{pqr}(H) = r q^((2p-1)f) (2 L_{pf}(q)-L_f(q)).

The A108 expression omits the factor q^(pf), and the main dossier's earlier criticism of A28's exponent 561 is reversed: A28 is correct for its given group. The discrepancy does not change the modular result, since q=1 mod M. With p,q,r=1 mod M and f=p, lambda=2pf-f=1 mod M. In the ascending orientation the two non-p symbols swap, not the section-count argument.

## A28 explicit M8 arithmetic

Independently checked p=17, q=55249, r=137, scalar u=16 mod r. All three are prime, all 1 mod8, and u has order 17. Exact directed orders (pq,qr,rp,qp,rq,pr) in source->target convention are (1151,17,1,2,4604,68). The six tree weights are (78268,34,4604,2,5299204,1156), gcd with 8 exactly 2. f=17, so the exact exponent (2p-1)f=561. The preceding group proof proves the mathematical witness and the unit coefficient, not merely a numerical congruence detached from the group.

## Lean verification

Supplied runtime Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The frozen A28 Lean imports only Lean and uses unavailable Nat.Prime; it does not elaborate unmodified in this core-only toolchain. Replacement sims/CycleExact39.lean defines primality literally by factorization, proves a square-root trial-division sufficiency theorem, and proves an order scanner checks every smaller positive exponent and the final exact power. It proves the three primality assertions, scalar order, all six directed exact orders, computes the six tree weights from those orders, checks their gcd, proves the corrected log identity and geometric-sum congruence. No sorry or native_decide. Printed axioms are only standard Lean axioms (propext, Classical.choice, Quot.sound as applicable).

sims/AlternatingTree39.lean additionally proves the all-size graph obstruction and product-of-lcms weight divisibility and exact gcd inference for the new general theorem. Analytic group correspondences, number fields and Chebotarev are not formalized. Neither this review nor the new theorem changes the count of verified original open problems.

**Remaining obligations:** obtain independent review of the new arbitrary-matrix theorem and its derived-length consequence; correct or explicitly supersede the A108 exact integer formula at all authoritative locations; establish external priority before claiming novelty. The original Wang question is separate.

# Two additional exact order-seven quotient hyperfields over Q(omega)

Agent103, 2026-12-10. This resolves two of the nine residual rows of Agent107's [joint witness exclusions](joint-witness-exclusions-agent107.md), exact prior proof blob 650aa35f09263527d005e4598978c1e183dec23b. Both are positive realizations, not finite-domain consistency evidence.

## Valuation and character

Let K=Q(omega), where omega²+omega+1=0. Let A=Z_(2)[omega], where Z_(2) consists of rational numbers with odd denominator. Every nonzero x=a+b omega has a unique factorization x=2^v u with integer v=min(v_2(a),v_2(b)) and u in A with at least one coefficient odd. Here v_2(0)=+infinity. Since T²+T+1 is irreducible modulo 2, A/2A=F4 is a field; products of primitive u stay primitive. Thus v is a multiplicative valuation. A primitive u is a unit of A, since its norm a²-ab+b² is odd and its inverse is its conjugate divided by that norm. The residue class of a unit modulo 4 is a unit in the ring R=(Z/4)[T]/(T²+T+1), and conversely every unit residue has a primitive integer-coefficient lift. In particular no extension or approximation theorem is needed.

Encode a+b omega in R by a+4b, with a,b in {0,1,2,3}. The 12 units and two characters theta_i: R^* -> Z/6 are given by:

| code | theta_0 | theta_1 |
|---:|---:|---:|
| 1 | 0 | 0 |
| 3 | 3 | 3 |
| 4 | 0 | 2 |
| 5 | 3 | 1 |
| 6 | 0 | 2 |
| 7 | 0 | 4 |
| 9 | 3 | 3 |
| 11 | 0 | 0 |
| 12 | 3 | 5 |
| 13 | 3 | 1 |
| 14 | 3 | 5 |
| 15 | 0 | 4 |

Addition is coefficient addition modulo 4; multiplication sends (a,b),(c,d) to (ac-bd,ad+bc-bd) modulo 4. Every unit pair satisfies theta_i(uv)=theta_i(u)+theta_i(v) modulo 6, an exact finite verification (see Lean below). In both characters theta_i(-1)=3, theta_i(1)=0.

Define chi_i(x)=v(x)+theta_i(u mod 4) modulo 6 for x=2^v u. It is a multiplicative surjection, since chi_i(2)=1, and chi_i(-1)=3. The subgroup G_i=ker chi_i gives the field quotient K/G_i with nonzero group C6. We compute its *entire* addition, not a lower bound.

## Exact normalized relation

Let a,b denote chi(x),chi(1+x) for x≠0,-1. For a fixed character theta, every such pair occurs in one of the following disjoint valuation cases:

1. v(x)=1: x=2u. The output 1+2u is a primitive unit. The pairs are ((1+theta(u)) mod6,theta(1+2u)), with u running through the 12 unit residues in R. Every residue lifts to an actual x.
2. v(x)≥2: 1+x≡1 mod4, output 0. Every input a is attained by choosing x=2^v with v≥2 congruent to a modulo 6. Thus all (a,0) occur.
3. v(x)<0: set y=1/x, of positive valuation. The pairs for x are exactly (-a,b-a) modulo 6 applied to the preceding positive-valuation pairs for y, by multiplicativity of 1+x=x(1+y).
4. v(x)=v(1+x)=0: the unit residues of x and x+1 determine both labels exactly. Enumerate the 12 unit residues with x+1 a unit, giving (theta(x),theta(x+1)). Every residue lifts and stays a unit after adding one.
5. v(x)=0, v(1+x)=1: put 1+x=2u, so x=2u-1 is primitive. This yields (theta(2u-1),(1+theta(u)) mod6) for the 12 residues, all realizable.
6. v(x)=0, v(1+x)≥2: x≡-1 mod4, input 3. Every output b is attained by x=2^v-1 with v≥2 congruent to b modulo 6. These are all (3,b).

The remaining x=-1 contributes additive zero in normalized row 3. There are no other cases because if x is a unit then 1+x lies in A, and if x has positive valuation then 1+x is a unit. Exact quotient addition between two nonzero classes reduces to this normalized relation by dividing by a representative of the first coset. All claimed pairs are attained, and all actual pairs are listed.

In the bit-mask convention of the earlier dossier (bit 6 denotes additive zero), the exact row for chi_0 is

    (27,11,37,127,25,37)

and for chi_1 is

    (27,47,55,127,61,55).

These are distinct and already canonical under the two automorphisms of C6 (compare the inverted rows or the prior nine-row census). Both occur in the prior nine-case frontier, and neither is among the earlier 27 positives or 28 negatives. Consequently at least 29 of the 64 full-opposite order-seven types are infinite-field quotients; at most 36 are. Seven remain:
    
    (23,63,53,127,29,63)
    (23,63,55,127,61,63)
    (29,63,23,127,53,63)
    (39,55,61,127,31,59)
    (39,55,63,127,63,59)
    (47,55,61,127,31,59)
    (47,55,63,127,63,59)

This supersedes only the numerical frontier of the prior joint witness manuscript, not its proofs.

## Formal finite checks

[EisensteinQuotient103.lean](../sims/EisensteinQuotient103.lean), blob 4f1763f14c962e181d9156246c03d1fb2698b48b, was checked locally using Lean 4.36.0-rc2 Std. It encodes the exact ring on Fin 16, checks the unit criterion, both homomorphism laws and negative-one label on all inputs, and the two exhaustive normalized row equalities. Five named checks pass by ordinary kernel decide, with propext and Quot.sound only. No sorry, native_decide or custom axioms. The field valuation and exact lifting/coverage arguments are analytic as above. Reproduce with lean EisensteinQuotient103.lean.

These are two constructive advances towards full order-seven classification, not a solution of Baker–Jin general recognition. External novelty and independent review remain pending.

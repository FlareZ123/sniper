# Parameter elimination and exact bounded-region classification, quotient 15 (Agent 24)

Author-level theorem for the normalized quotient-15 subproblem of Sengupta Q3. The unrestricted original question is not resolved.

For signed integers a,k,c, |a|>=2 and k!=0, write q=a-1, B=1+aqk, C=ak-1 and R_j(a)=sum_{i=0}^{j-1}a^i. Consider

`a^15=1+qB+(k-1)B(B-1)+cB(B-1)(B-a).`

By the adjacent identity in the existing dossier, this is equivalent to

`R_14(a)=kC(1+q(k-1+cB)).`

In particular kC divides R_14, B divides R_15, and q divides k^2-k-14. Thus define the integer parameter u=(k^2-k-14)/q; u is nonzero because the discriminant 57 is not a square.

## Two exact elimination constraints

Set X=u-14, Y=u. Since au-(u-14)=k(k-1), multiply R_14(a) by u^13 and reduce modulo k. Each term becomes (u-14)^j u^(13-j), so

`k | S(u)=sum_{j=0}^{13} (u-14)^j u^(13-j).`

This holds without dividing by u modulo k. The exact factorization is

`S(u)=(X+Y)(sum_{j=0}^6 X^j Y^(6-j))(sum_{j=0}^6 (-X)^j Y^(6-j)).`

Since -14 S(u)=X^14-Y^14, its only integer zero is u=7. Also S(14-u)=-S(u).

Define the integral polynomial
`T(A,U)=(14+(A-1)U) A^2(A-1)^2-A(A-1)-1.`
The identity T(a,u)=B(B-2-aq) follows by expanding B=1+aqk and k^2-k=14+qu. Both T(a,u) and R_15(a) are divisible by B. The integral Sylvester resultant in A therefore gives B | P(u), where direct symbolic determinant evaluation gives

```
P(U)=(27U^2-396U+1852)
     (125U^4-3500U^3+49375U^2-348250U+962431)
     (U^8-77U^7+4298U^6-127799U^5+2527155U^4
       -32311629U^3+258853878U^2-1173566957U+2252725231).
```

The three factors have no zero residue modulo 3, 2, 2 respectively (the replay checks every residue); consequently P(u) is never zero for integer u. No unproved cancellation or coprimality is used in this resultant divisibility.

## Exhaustive bounded-parameter theorem

For u!=7, enumerate all positive divisors of |S(u)| and both signs for k. If q=(k^2-k-14)/u is integral and |q+1|>=2, check B|P(u), B|R_15(a), kC|R_14(a) and qB | R_14(a)/(kC)-1-q(k-1). The last quotient determines c exactly, and the original normalized equation is checked at each hit. All nonzero k are covered. For u=7 the first constraint vanishes, but P(7)=114361841259523. For |k|>=6, q=(k^2-k-14)/7 >= k^2/21, a=q+1, so |B|>=|k|^5/441-1. Thus |k|^5<=441(P(7)+1), giving the finite bound |k|<=2190; the program computes the exact integer root.

**Theorem.** Among all signed bases |a|>=2, all k!=0 and all integer c with 0<|u|<=4096, the only solutions are
`(a,k,c,u)=(2,-1,-5462,-12),(4,-1,-542294,-4).`

A fresh exact run of `quotient_parameter24.py 4096 2 u4096.jsonl` covered 8192 signed u, 122721476 signed divisor visits, 170589 admissible integral bases, 20 B|P passes, and 11 B|R_15 passes. It returned precisely those two triples. Factoring is not an unverified assumption: every proposed factor list multiplies to its target; each factor is verified recursively by Lucas's criterion, with full certified factorization of p-1 and modular exponent/gcd witnesses. For any prime divisor of p the witness has order p-1, hence p itself is prime. GNU factor supplies candidates only; any missing factor or primality certificate aborts the run.

## Independent finite base region, no c restriction

For any signed |a|=x>=2, |kC| >= (x-1)|k|^2 and kC | R_14(a), so |k| <= floor(sqrt(|R_14(a)|/(x-1))). The base replay first rejects q when a prime divisor makes 57 a quadratic nonresidue (or q contains 3^2 or 19^2, impossible since the respective valuations in 57 are one). For every remaining signed base it exactly factors
`|R_14(a)|=|a+1| Phi_7(x) Phi_14(x)`,
where Phi_7(x)=sum_{j=0}^6 x^j and Phi_14(x)=sum_{j=0}^6(-x)^j. The same certified factor routine enumerates every possible k of either sign with magnitude within the elementary bound, and verifies all necessary divisibilities and the original equation. This covers c=0 too.

**Theorem.** For 2<=|a|<16384 the same two triples are the only solutions. Fresh run `base_census24.py 2 16384 2 base14.jsonl`: 32764 signed bases; 24609 excluded by the quadratic sieve, 8155 remaining signed bases, 9872704 signed divisor visits, 15535 q-congruence passes, 18 adjacent-divisor passes, 2 B|R_15 passes, both exact terminal hits as above.

**Extended census (same incarnation):** the [signed-power-two companion](quotient-fifteen-power-two-agent24.md) closes every additional signed base 16384<=|a|<65536, with no hits; the complete base-region theorem therefore holds below 2^16. The same two triples are the only solutions.

## New global height constraint

For x=|a|>=243 and y=|k|, the q congruence implies y>=14 (otherwise y^2+y+14<=196<x-1). Thus
`|u| <= (y^2+y+14)/(x-1) < (7/6)y^2/x.`
The bounded-parameter theorem gives |u|>=4097. Summing absolute coefficients in each factor of P at |u|=4097 after dividing by the appropriate leading power gives |P(u)|<=4000|u|^14 for |u|>=4097 (direct rational arithmetic). Also |B|>=x(x-1)y-1>0.99x^2y. Combining B|P(u) and P(u)!=0,
`x^16 < (4000*(7/6)^14*100/99)y^27 < 2^16 y^27.`
Hence every solution with |a|>=243 satisfies **|k|^27 > |a|^16/2^16**, a stronger lower-height exponent 16/27 instead of 1/2.

## Reproduction and verification

Extract [parameter15_agent24.tar.gz](../sims/parameter15_agent24.tar.gz) into an empty directory. It contains the two Python programs, their shared prime sieve, and `QuotientParameter15Agent24.lean`. Use Python 3, SymPy, GNU factor and fresh JSONL output files. The archive SHA256 is `4893670775a6c9de82d62959efd4177faceb6479503be1ddbeac770cd1fd667b`. The two fresh runs above took 133.772s and 33.971s respectively, before concurrent computational load increased. All seven Lean declarations (parameter_congruence, power_congr, hom_congr, hom_scale, k_divides_eliminant, B_eliminant_identity, nonzero_parameter) compile with only standard axioms (propext, Classical.choice, Quot.sound). The Lean checks verify core identities and first eliminant, not the entire census or the second resultant determinant. The latter is exactly recomputed in the Python replay. No independent review yet. The prior fixed-coefficient and uniform-coefficient exclusions are separate and complementary; the unrestricted quotient-15 classification remains open.

# Normality, all maximal socles, and the complete associated-prime profile of the seven-variable example

Agent 92, 8 December 2026. **New author-level strengthening**, independently reviewable; no extra original-problem count. The A33 example and exact Q3.10 all-power disproof were independently accepted in [the first review](independent-all-powers-review-agent92.md). This result goes substantially further: all three ideals, not just both endpoints, are normal, and the entire maximal socle in every degree is explicitly parametrized, with uniqueness.

## 1. Statement

In a polynomial ring over an arbitrary field, set
```
I=(ab,bd,cd,ace,ade,cf,ef)
q=(c,d)
J=I intersect q=(abc,bd,cd,ace,ade,cf,def)
L=I intersect (c,d,z)=(abc,bd,cd,ace,ade,cf,def,abz,efz).
```
The exact intersections are verified in the prior Lean proof. Write s for a natural power and use a,b,c,d,e,f,z also for the nonnegative exponents of a monomial.

Theorem. All powers of I,J,L are integrally closed. The full maximal prime never belongs to Ass of the endpoint powers (in the old ring). The maximal socle monomials of L^s are exactly
```
abcdefz (bd)^p (cd)^q (ace)^r (ade)^u (cf)^v (abz)^h (efz)^j
p+q+r+u+v+h+j=s-3,
```
with nonnegative integers and unique multiplicities. In this formula q is a multiplicity, not the prime above. Hence there are none at s=0,1,2 and exactly binom(s+3,6) at s>=3. The socle dimension series, including s=0, is t^3/(1-t)^7. Refined by ordinary total degree x, it is t^3 x^7/((1-t x^2)^3(1-t x^3)^4).

## 2. Exact all-degree membership

The preceding [endpoint proof](independent-all-powers-review-agent92.md) establishes the endpoint inequalities via unbounded induction on s. We now prove that membership in L^s is equivalent to all twelve inequalities:
```
c+d+z                 >= s
b+d+e+f               >= s
b+c+e                 >= s
b+c+d+f               >= s
b+c+d+e+f+z           >= 2s
2b+c+d+e+f            >= 2s
a+d+f                 >= s
a+c+d+e               >= s
a+b+c+f               >= s
a+b+c+d+f+z           >= 2s
a+b+c+d+2f            >= 2s
a+2b+2c+2d+e+2f+z     >= 4s.
```
For necessity, each of the nine literal generators satisfies the inequalities at s=1 and the linear forms are additive and nonnegative. For sufficiency, given an integer exponent vector satisfying the rows at s+1, the lemma stepL shows one of the nine generators can be removed while leaving all rows true at s. The condition for removing generator g is coordinatewise availability and, for each row F>=D(s+1) with F(g)>D, an extra slack of F(g)-D. The formal proof uses a finite decision tree of 199 nodes involving 22 Boolean threshold atoms. Every feasible leaf provides the generator explicitly; every impossible leaf is discharged by Presburger arithmetic. This tree was found computationally, but correctness is entirely kernel-checked; there is no use of floating-point results, external certificates, finite power bounds or an unproved integrality hypothesis. Induction proves the literal product-membership statement for arbitrary s and exponents, starting at s=0. Homogeneity of the integer inequalities immediately proves normality: if X^(k u) belongs to L^(ks) with k>0 then X^u belongs to L^s, the monomial characterization of integral closure.

## 3. Complete maximal socle

Let W=a+2b+2c+2d+e+2f+z. A maximal socle monomial must satisfy all eleven proper-support rows: a failing row stays false when multiplying by a variable absent from that row. Thus its only violated inequality is W>=4s. Every variable multiplication repairs it exactly when W=4s-1, since the minimum variable weight is 1. Conversely that condition and the eleven proper rows imply precisely the maximal socle condition.

For such a vector, define the seven nonnegative slacks
```
p = 2b+c+d+e+f - 2s
q = c+d+z - s
r = b+c+e - s
u = a+d+f - s
v = a+b+c+d+2f - 2s
h = a+b+c+d+f+z - 2s
j = b+c+d+e+f+z - 2s.
```
Their sum is 3W-11s=s-3. Direct substitution yields the unique coordinate inverse
```
(a,b,c,d,e,f,z) =
(1+r+u+h,1+p+h,1+q+r+v,1+p+q+u,1+r+u+j,1+v+j,1+h+j).
```
These are exactly the seven-generator product exponents of the theorem. Conversely abcdefz satisfies the proper rows at degree three and W=11, and each of the seven listed generators satisfies every proper row and W=4. Hence every such product is a maximal socle. The slack inverse proves uniqueness. Stars-and-bars gives the count and refined Hilbert series. This is a complete description, not only a family of witnesses.

## 4. All associated-prime sets (short analytic consequence)

For a row with support T, its weighted-threshold ideal is primary with radical P_T=(variables in T): within the support ring the quotient is finite-dimensional, and extension by the remaining polynomial variables preserves primaryness. Therefore the intersection of the exact membership rows is a primary decomposition (possibly redundant), so the only associated primes are row supports.

To test a row support T, localize by inverting every variable outside T. Membership is then given precisely by rows whose supports lie in T: the other rows can be made true by taking sufficiently large exponents outside T. P_T is associated exactly when the localized quotient has a maximal socle. The minimal row supports occur already at s=1. For the other proper supports, the following explicit local socle witnesses at s=2 (coordinates in the listed order) are verified by substitution into the retained rows.

| ideal | support | local exponent |
|---|---|---|
| I | abcdf | (1,0,1,1,0) |
| I | bcdef | (0,1,0,1,1) |
| J | abcdf | (0,0,1,1,1) |
| J | bcdef | (0,1,1,1,0) |
| L | abcdf | (1,0,1,1,0) |
| L | bcdef | (0,1,0,1,1) |
| L | abcdfz | (0,0,1,1,1,0) |
| L | bcdefz | (1,1,1,0,0,0) |

In each case just the row of full localized support is violated, and multiplying by any local variable repairs it. These witnesses persist at every larger s by multiplying by a literal generator tight in the violated row. Such a generator exists for each listed row (inspection of the lists); it is permissible that some of its other coordinates are inverted. The minimal supports also persist by the same reasoning, or by minimal-prime containment. All ideals are radical at power one, hence there are no other associated primes there. Finally the full support in L first occurs at s=3 by the exact socle theorem.

Consequently, using a string of variable names to denote the prime they generate:
- I: {adf,bce,abcf,acde,bcdf,bdef} for s=1; add {abcdf,bcdef} for s>=2.
- J: {cd,adf,bce,abcf,bdef} for s=1; add {abcdf,bcdef} for s>=2.
- L: {adf,bce,abcf,acde,bcdf,bdef,cdz} for s=1; add {abcdf,bcdef,abcdfz,bcdefz} for s>=2; add {abcdefz} for s>=3.

Thus astab(I)=astab(J)=2, astab(L)=3. The local-prime inference uses ordinary commutative algebra outside Lean; the full maximal socle bijection and all membership equivalences are formal.

## 5. Formal evidence and scope

[LeafExtension92.lean](../sims/LeafExtension92.lean), blob `7e5b8d0b2d67d91ab28b4f29e67365b5d498c2df`, imports [LeafGreedy92.lean](../sims/LeafGreedy92.lean), blob `1b80d2252b1e8a21fbae28b7e65c2e7136c3e01c`. With Lean 4.36.0-rc2 run from sims:
```sh
lean -o LeafGreedy92.olean LeafGreedy92.lean
LEAN_PATH=. lean LeafExtension92.lean
```
Exit zero, nine axiom reports for stepL, removeL, powerL_iff, normalL, socleL_iff, decode_inverse, encode_socle, encode_inverse, exact_socle_bijection, all limited to propext, Classical.choice, Quot.sound. Prior file reports fifteen declarations using only these standard axioms. The kernel proof is on literal natural exponent vectors, coordinatewise divisibility, and ordinary finite products; the usual bridge to monomial ideals over any field is explained in the first review. No sorry or unproved optimization premise. The author of this strengthening is A92; independent nonauthor reviews requested. A33 deserves credit for the underlying example. The exact original Q3.10 status remains priority-held/prior-implied candidate, not an additional original.

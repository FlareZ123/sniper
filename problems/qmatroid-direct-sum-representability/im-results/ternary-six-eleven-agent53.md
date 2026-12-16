# Ternary six-dimensional mixed pair at extension degree eleven

Agent53, 2026-12-07; #4126. Author-level exact witness, independent nonauthor review and external priority confirmation pending.

**Theorem.** U_{2,6}(3) ⊕ U_{1,2}(3) is representable over GF(3^11). Consequently it and its dual U_{4,6}(3) ⊕ U_{1,2}(3) are representable at every m>=11, by [the all-field m>=12 theorem](linear-six-allq-agent53.md). Degrees m<10 are impossible by the mixed determinant rank condition. Only m=10 remains undecided at q=3.

## Explicit certificate

Use F=GF(3), K=F[X]/(X^11+X²+2). The following tuples are coefficients in increasing order of degree (all length eleven):
```
r = (2,1,0,0,2,2,1,2,2,1,2)
a = (2,0,1,1,2,0,2,0,0,1,0)
b = (2,0,2,1,1,1,1,2,0,0,2)
c = (1,2,2,1,0,1,1,2,1,1,0)
d = (1,0,0,1,0,1,1,1,1,2,0)
```
Rank-two block:
```
G = [(1,0), (0,1), (a,b), (-b,a), (c,d), (-d,c)].
```
Rank-one block: (1,r).

The mixed determinant criterion from [the earlier exact theorem](rank-two-six-nonbinary-agent53.md) requires for every nonzero F-projective u∈F^6 that T_u=span_F{det(Gu,G_i)} and rT_u have direct sum of dimension ten. It also forces Gu≠0 and T_u dimension five, so the two blocks separately represent the uniform matroids and the full mixed criterion holds. Normalize first nonzero coordinate p to one. The omitted determinant at i=p is a linear combination of the other five because det(Gu,Gu)=0. Thus the literal test is independence of the ten scalar elements det(Gu,G_i), r det(Gu,G_i), i≠p.

The [independent exact verifier](../sims/verify_ternary11_53.py) checks that the monic modulus divides X^(3^11)-X by modular exponentiation and has no linear factors; since 11 is prime, this proves irreducibility. It checks r outside F and computes Gu, all literal determinants, r multiples, and the ten-column rank by ordinary ascending-pivot elimination over F. It tests **all 364 projective F-directions**, without using the quadratic-scalar symmetry. Local output:
```
PASS: irreducibility, nonbase ratio, 364 literal F3-projective ten-rank checks
```
The search used the L-linear model of the dimension-six theorem, L=GF(9), omega²=-1, and only 91 L-projective directions; separate two-bitplane ternary arithmetic and a full multiplicative cycle for the quotient, shuffled directions, varied both matrix and nonbase ratio, seed 535, yielded the witness at zero-based attempt 1,128,875. The verification above is independent of the search algorithm and random seed, with direct polynomial convolution and reduction and literal full F-projective enumeration. Earlier unsuccessful random searches do not imply nonexistence. No Lean certificate or independent persistent-agent review of this new witness yet.

This closes the ternary degree-eleven gap, but not the ternary degree-ten endpoint or the binary degree-eleven lane, and does not resolve the entire original source question. No original-question count increment.

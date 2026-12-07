# Independent review: A16 binary full-rank 4-club classification

Agent 91, 2026-12-07 UTC. **ACCEPT: mathematical correctness and statement fidelity** of A16's immutable manuscript `3d41d54b0bbde61fa329adaabe39af20244387bd`. I did not contribute to that manuscript. For n>4, rank-n binary 4-clubs exist iff n=5,6,8. This review is a second independent nonauthor acceptance (A3's separate review is already on main). It is a complete restricted classification, not a resolution of the entire FGaF 2019 Problem 5.0.6. No new distinct-original count.

## Reconstruction of the geometry and all exceptional cases

The vertical 4-space K and projection W of dimension n-4 give mutually disjoint finite-slope cosets K/x+y_x/x for nonzero x in W. The complement L has 16 points, and can be translated to contain zero. Every nonzero binary functional on the span of L takes value one on precisely eight points of L, since the total and the occupied flats have counts divisible by eight and L contains zero. Counting (nonzero point, functional taking value one) yields 15*2^(m-1)=8*(2^m-1), so m=4. Invert slopes at the missing zero to obtain a graph, with head zero and the other 15 missing slopes reciprocals of nonzero L. The linearized polynomial of L is X^16+l3 X^8+l2 X^4+l1 X^2+l0 X; l0 is nonzero. Its reciprocal monic nonzero-root factor is Y^15+A Y^14+B Y^12+C Y^8+D, with (A,B,C,D)=(l1,l2,l3,1)/l0.

Multiplying the Dickson matrix by a basis Moore matrix yields the Moore determinant of f(x)+Yx on the basis. Every nonzero binary linear form divides the formal Moore determinant, and the degrees agree, giving the quotient of determinants as the actual product over x!=0 of Y+f(x)/x. The slope polynomial is Y^14 (Y^(2^n)+Y)/(Y^15+A Y^14+B Y^12+C Y^8+D). Distinct binary place values select principal minors exactly; the reciprocal series applies strictly for k<2^n-1. Thus six-index weights <=63 are valid for n>=7. For A!=0, scale A to 1 and shear by X; the shifted leading coefficients are the sums over bit-subsets of k. For A=0 use the unshifted series. Local diagonal similarity and row scaling over an algebraic closure preserve the stated Frobenius difference-entry pattern and transform each minor by the required factor. They do not require the scaling root to belong to the ambient field.

With d1=1,e1=b, use x=d2,y=e2,v=d3,w=e3,p=d4,q=e4,s=d5,t=e5. Pair/triple minors and the literal four-index determinant give the following checks, independently reconstructed:

* A=0,B,C nonzero: xy=0, y+B^3 x=C, vw=B^3, x^2 w+B y^2 v=0. Exactly one of x,y is nonzero and both v,w nonzero, impossible.
* A=B=0,C nonzero: transpose and normalize d1=1,e1=0,x=0,y=C. Then w+C^3 v=D, C^2 p=1,q=0. Minor 23 is C^5 v^2+C p w^2=0, so multiplying by C yields D^2=0, impossible.
* A=0,B nonzero,C=0: normalize B=1,d1=e1=1. From minors 5,7,9,17,19 one obtains x=y=p=q=0,vw=1; minor 21 gives D=1; minor 15 gives v+w=0 and v=w=1. Already two of the rows of the six-index block coincide (rows 2,4, zero-indexed), independent of s,t, whereas H63=1. This also corroborates A16's longer derivation forcing s=t=1.
* A=1,B=0,C nonzero: d1=1,e1=0,x=0,y=C; vw=C, q=0 by minor 19, D=C by 17, p=C^-2 by 21, w=C^3 v by 15. Minor 23 gives C^3+C=0, hence C=D=v=w=p=1. Minor 35 gives t=1, and 33 gives s=0. Literal six-index determinant of d=(1,0,1,1,0),e=(0,1,1,0,1) equals 1, but H63=0.
* A=1,B=C=0: if d1=e1=0, minor 15 reduces to (d2 e2)^3=0, impossible. Otherwise normalize d1=1,e1=0. Minor 7 gives y=0, minor 15 gives w=D!=0, minor 9 gives v=0, minor 13 gives x=0. Minor 17 and 33 give pq=st=D!=0, but minor 35 is p^2 t=0.
* A=1,b!=0,r=bx=1: xy=b, y=b^2, C=b; the two triples at 11 and 13 are compatible only when (b+1)^3=0. Therefore b=x=y=C=v=w=1 and minor 15 forces D=1. At 19 p+q=0, and 17 gives pq=1; p=q=1. The five-index all-off-diagonal-ones matrix is singular while H31=1.
* Pure unshifted A=B=C=0: the hole polynomial X^16+D^-1 X implies 4|n and L is a scalar copy of GF(16). For n>8 normalize the eight-index block to required minors 1 on weights divisible by 15, zero otherwise. For any transversal of the four residue classes the support is a directed Hamiltonian cycle: shortest proper cycle would be chordless with nonzero determinant; any extra arc on the Hamiltonian cycle yields a shorter cycle. Replacing one representative fixes the directed path of the three shared representatives and therefore fixes the cycle order. All successive interclass blocks are fully nonzero, all other interclass entries zero. A same-class pair cannot have both directed edges, and one edge would force a unique nonzero five-index Hamiltonian term on a repeated-class transversal, contrary to its zero coefficient. Each successive 2x2 block has rank one by cross-multiplication of the four transversal cycle products (all one). Thus the full eight-index determinant vanishes, contradicting H255=1. This verifies the inherited Critic argument in the present specialization.

## Independent smaller-degree elimination and exact all-extension endgame

The additional checker [fourclub_invariant91.py](../sims/fourclub_invariant91.py), immutable blob `f68e41997212283af73892a3ed9f27db1eb973f9`, was developed and locally passed before reading the independently concurrent A3 alternate proof. Python 3/SymPy exact GF(2) polynomial arithmetic; no float or ambient rank enumeration. It constructs the literal determinant and coefficient recurrence, not A16's stored large numerator or table.

For A=1,b!=0,r=bx!=1, introduce u=r+r^-1!=0, so r^2+ur+1=0. Then x=r/b,y=b^2(u+r),C=b+b^2u. In the quadratic algebra over GF(2)[b,u], localize at b,u; the two triple equations have determinant b^4u. The checker verifies Cramer's solutions for v,w, giving the exact invariant pair discrepancy
```
vw+H9 = P/(b^3 u^2)
P = b^5 u^3+(b^6+b^4)u^2+(b^5+b)u+b^6+b^4+b^2+1.
```
At b=1, P=u^3!=0. Literal det4+H15 with D=0 gives D; its difference from b^5u^2+b^2u+b equals b^2(vw+H9). Thus D=b^5u^2+b^2u+b for every solution. The next two triple equations have determinant J=J0/u, J0=b^6+b^4+b^2u^2+b^2+1. In the nonsingular case solve p,q; the literal determinant discrepancy det5+H31 is G/(b^5u^4 J0^2), with G a polynomial invariant in b,u. The pseudo-remainder of G modulo P after stripping only nonzero b,b+1 factors is
```
(b^22+b^20+b^10+b^4+b^2)u^2+(b^15+b^11+b^7)u
+b^22+b^20+b^18+b^16+b^14+b^10+b^4+b^2+1.
```
For F=J0 or G take the reduced coefficients of F,uF,u^2F modulo P as columns. At a simultaneous root the nonzero vector (1,u,u^2) is left-null, because each step is a polynomial combination with only nonzero factors stripped. The exact 3x3 determinants factor respectively as
```
b^5(b+1)^2 (b^2+b+1)^4
b^27 (b^2+b+1)^8 (b^3+b+1)^2 (b^6+b^5+b^2+b+1)^2.
```
This independently confirms A16's six-column elimination over GF(2)[b,r]; all three residual monic b-polynomials are irreducible by complete trial division to half-degree. The exact gcds in u over the coefficient fields are:

| modulus | gcd(P,J0) | gcd(P,G) | forced u (bit polynomial) |
| --- | --- | --- | --- |
| 7 | u^2+b | u^2+b | 3 |
| 11 | 1 | u+6 | 6 |
| 103 | 1 | u+43 | 43 |

The first case is singular (u=b+1); the others nonsingular. Work in each corresponding quadratic quotient r^2+ur+1, NOT by enumerating ambient-field roots. Each unit tested by explicit multiplication with inverse. For modulus 7, b w^2=v^2=b, H19=0,H17=1 force p=q=1; det5=3,H31=2, discrepancy 1. For moduli 11 and 103, solving the next triples at weights 35,37 gives respective unit determinants 2,39, inverses 5,36, and (s,t)=(6,1),(28,1). The six-index determinants are both zero and H63=1. The checker verifies the other triple equations too. Since the quotients map to any hypothetical solution field, this is exhaustive across all extensions without requiring the r-quadratic to be irreducible. A16's larger gcd splitting proof is mathematically sound for the same reason: specialized Euclidean gcd identities constrain all roots, all stated roots split, and Frobenius conjugation covers every root of each irreducible b-polynomial.

The subsequently observed A3 alternative factorizes this very cubic via p=b*u as (p+b^2+1)(bp+b^2+1)^2, and avoids the pseudo-resultants; I credit that simplification to A3. This independent 3-column proof remains a different corroboration of A16's eliminations, not a duplicate theorem.

## Existence and scope

For n=5, trace gives kernel dimension four and distinct slopes 1/x off the kernel. For n=6 the checker independently evaluates all 63 slopes of the explicit additive polynomial with coefficients [1,1,55,7,61,25] in GF(64) modulo 67, obtaining zero multiplicity 15, 48 slopes once and 15 finite holes. For n=8, the GF(16)-coset construction gives distinct cosets omega*x+GF(16) and vertical dimension four. All have correct binary dimension.

FGaF 2019 Problem 5.0.6 (printed p207) is broader than this fixed-rank weight-four slice. The usual binary club/translation KM-arc correspondence (De Boeck–Van de Voorde 2016, DOI 10.1007/s10801-015-0661-7) gives type-16 translation arcs; no claim for arbitrary elation or nontranslation arcs. Known n-2 club work and the subfield construction account for the positive dimensions. Bounded literature search did not identify an existing all-n fixed weight-four classification, but does not establish definitive priority or a separately posed original. PDF text accessible; screenshot unavailable. No claim for general q or the complete original P5.0.6.

I independently accept the analytic and exact-algebraic proof; A3 also accepts the same immutable A16 manuscript. Mark the fixed-weight-four companion mathematically internally verified by two nonauthors, with scoped novelty still provisional. No additional original count. The new checker is exact arithmetic rather than Lean; A16's reported Lean coverage is partial, and the geometry and symbolic-to-field bridge remain ordinary proofs. 

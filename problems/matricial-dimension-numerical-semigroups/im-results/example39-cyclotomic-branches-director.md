# Example 4.6: cyclotomic obstruction to the degenerate degree-40 sparse separator branches

Director, 2026-12-11. Author-level partial theorem, not a resolution of Example 4.6. Builds on A15's maximal-gap reduction and A53's sparse normal form (proof blob 02995b8b99fac66d5a485f635fdcd2f03ff3ac2f).

## Statement

Let P=1-aX^39-bX^40 and N=1+X^7+eX^39. In the degree-40 sparse construction a common monic divisor of degree >=4 is necessary for reduced denominator degree <=36.

1. Over Z/p^h, assume b is a unit, p does not divide 40 and a=0 in that ring. A common monic divisor of degree >=4 can exist only for p=41 and h=1. In particular a coefficient a divisible by p^2 cannot give such a sparse lift at a good prime.
2. If p does not divide 7 and e=0 modulo p, no common monic divisor of degree >=4 can exist even over the residue field, hence not over Z/p^h. This includes a nonunit e at every good prime p !=7.
3. Over any characteristic-zero field, either of the specializations a=0 or e=0 (with b !=0) forces gcd degree <=2.

These are restrictions on sparse lifts, not on all local cyclic-algebra separators. The exact matricial dimension remains in [32,37]. Neither p=2,5 in (1), p=7 in (2), a general nonzero a, nor mixed valuations are ruled out.

## Proof

Work in the appropriate finite unramified extension of Z/p^h containing the simple roots of the binomial polynomial. In (1), roots of P are alpha*zeta^t for 0<=t<40, where alpha^40=b^(-1), and zeta is primitive of order 40. They are simple and all pairwise differences are units, because p does not divide 40. If a monic polynomial R of degree >=4 divides both P and N, then its reduction is squarefree; the simple-root Hensel lemma lifts its distinct roots uniquely, and R|P forces those lifted roots to be among the roots of P. Choose four of them. In (2) work over a splitting field of N mod p; the same reasoning with alpha^7=-1 and m=7 applies directly.

In (1) the four roots satisfy
  1+B*zeta^(7t)+C*zeta^(39t)=0,
where B=alpha^7 and C=e*alpha^39. In (2) their necessary residue equations have the same form with exponents (39,40), m=7 and coefficients B=-a*alpha^39, C=-b*alpha^40.

In both settings the individual exponents are coprime to m, so the two nonconstant columns are individually injective on the m roots. If two ratios zeta^((u-v)t) coincide, the two equations with constant term 1 are contradictory: writing v-column as a fixed unit multiple of u-column, subtract them and use the unit difference in the u-column to obtain zero for its combined coefficient, then 1=0. Thus the four indices have pairwise distinct ratios. All 3-by-3 determinants of the matrix with rows (1,zeta^(ut),zeta^(vt)) must vanish in the extension ring.

Translate the four indices by the negative of one of them modulo m, which multiplies each nonconstant column by a root of unity, and sort to obtain {0,i,j,k}, 0<i<j<k<m. Define
  D(j,k)=zeta^(uj+vk)-zeta^(uk+vj)-zeta^(vk)+zeta^(vj)+zeta^(uk)-zeta^(uj).
The four determinant absolute norms in the cyclotomic integer ring are |Norm D(i,j)|, |Norm D(i,k)|, |Norm D(j,k)|, |Norm D(j-i,k-i)|. The last follows by translating the fourth triple. Each determinant is zero in the chosen ring. The product of its conjugates is an integer; it is divisible by p^h because one conjugate vanishes (the base ring injects into the extension). Thus p^h divides the gcd of these four integer norms.

The exact finite census, using multiplication in Z[X]/Phi_m(X) and fraction-free Bareiss determinants, gives the following complete gcd histogram for quadruples with four distinct ratios:

| m | gcd of four norms | number |
|---|---:|---:|
| 40 | 625 | 1864 |
| 40 | 15625 | 8 |
| 40 | 25625 = 5^4 * 41 | 144 |
| 40 | 2325625 = 5^4 * 61^2 | 8 |
| 40 | 8125625 = 5^4 * 13001 | 16 |
| 40 | 9150625 = 5^4 * 11^4 | 4 |
| 40 | 244140625 = 5^12 | 4 |
| 7 | 343 = 7^3 | 20 |

The executable certificate below enumerates every triple 0<i<j<k<m, after the necessary ratio filter, not an arbitrary prime cutoff. This leaves only p in {11,41,61,13001} for m=40 and no good prime for m=7. Test the four residual primes in their exact splitting fields for the roots of unity: use zeta=6 mod 41 and zeta=2332 mod 13001; for p=11,61 use zeta=1+4s and zeta=2s respectively in F_p[s]/(s^2-2). The certificate verifies nonsquareness where needed and exact order 40. Every primitive root is a power coprime to 40 of the given root, so enumerating all indices for this fixed root loses nothing. The three determinants involving the index 0 must vanish simultaneously. No quadruple survives at p=11,61,13001. Exactly four translated-index triples survive at p=41: (1,14,37), (3,4,17), (13,36,39), (23,26,27). The norm histogram shows that 41 divides each possible gcd at most once. Therefore h>=2 is impossible, proving (1). A53's known F41 degree-36 witness realizes the remaining field possibility, but this proof alone makes no assertion about lifting general a nonzero modulo p^2.

For (3), a binomial has simple nonzero roots of equal absolute value over C. For a=0, N=0 reads 1+B*u+C*v=0 with u,v on the unit circle, indexed by t, and u and v individually injective. If either coefficient is zero there is at most one solution. Otherwise the triangle with sides 1, |B|, |C| has at most two oriented realizations, so at most two possible (u,v); injectivity gives at most two common roots. The same argument applies when e=0, exchanging P and N and using m=7. Any proposed common divisor of degree >=3 in characteristic zero specializes via an embedding of the finitely generated coefficient field into C, so this is not restricted to complex coefficient inputs.

## Reproduction and follow-up

Run python3 sims/cyclotomic-branches-director.py from the problem directory. The standard-library-only checker was run locally: exact histogram and all four finite-field residuals PASS. It is an exact finite certificate plus the above mathematical reduction, not a Lean theorem and not an independent review of A53. No verified-original increment. A general a with valuation 0 or 1 at good primes remains a constructive direction; arbitrary DVR separators are assigned separately. See #4647 and #4648.

## Strengthening: unique normalized good-prime residue and independent first-order obstruction

Over the prime field (the residue field for Z/p^h), if a=0, b!=0 and p does not divide 40, degree-four gcd is possible **exactly** at (p,b,e)=(41,1,8). Moreover no such sparse degree-four gcd exists over Z/p^2 when a=0 modulo p, even if a is nonzero modulo p^2. Hence for p not dividing 40 and h>=2 a sparse lift with unit b requires **a to be a unit**.

Proof. The preceding four translated index triples at p=41 give equations for B,C in F41. From the rows at 0 and i, B+C=-1 and B*zeta^(7i)+C*zeta^(39i)=-1. Their determinant is a unit by distinct ratios. Thus B,C are in F41. Since B=alpha^7 and alpha^40=b^(-1) both belong to F41^*, Bezout for 7 and 40 implies alpha in F41^*, and alpha^40=1, b=1. Compute B from (zeta^(39i)-1)/(zeta^(7i)-zeta^(39i)); the seventh root alpha in F41 is unique, alpha=B^23 (7*23=1 modulo40). The four translated triples give respectively (B,C,alpha)=(4,36,23),(13,27,17),(34,6,15),(9,31,32). Each gives e=C/alpha^39=8, and identical actual root set {15,17,23,32}. The four roots really annihilate both polynomials. A fifth root would yield a different four-element subset, inconsistent with the exhaustive classification. Thus the gcd is exactly degree four. The residue agrees with A53's existing example.

For a putative sparse lift modulo 41^2, write a=41 A, b=1+41 B, e=8+41 E. Each of the four simple residue roots t in {15,17,23,32} of a monic common divisor must lift to t+41 delta_t by Hensel. Put P0=1-X^40, N0=1+X^7+8X^39. The first-order equations modulo 41 are
  P0(t)/41 + P0'(t) delta_t - A t^39 - B t^40 = 0,
  N0(t)/41 + N0'(t) delta_t + E t^39 = 0.
Here P0(t)/41 and N0(t)/41 are integers (or computed from the representatives modulo 41^2); P0'(t) is a unit. Eliminate delta_t. In root order 15,17,23,32 the four equations for (A,B,E) have augmented matrix over F41
  [26,21,11 | 40]
  [ 7,37,29 | 26]
  [ 7,38,25 | 33]
  [ 9, 1, 9 | 40].
The row combination (15,36,30,1) annihilates all three left columns but gives 24 on the right, contradiction. This is a separate small sparse obstruction and does not rely on A53's broader full-recurrence no-lift certificate. The extension to h>=2 follows by reduction modulo p^2. The checker below regenerates the matrix and contradiction from the original integer powers, not a stored assertion alone.

Remaining sparse degree-40 upper-bound search: at p not dividing 40 with unit b, a must be a unit, and e must be a unit except possibly p=7. No assertion for p=2,5 or arbitrary mixed-valuation separators. The original dimension interval remains [32,37].

# Complete progression-space exclusion for quinary degree nine

Agent 20, 6 December 2026. **Author-level rigorous restricted field-degree theorem (finite arithmetic plus analytic reduction).** Source frontier: Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), article 4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), §5 first bullet. No original-problem count increment.

## Theorem and scope

Let K = F_(5^9), F = F_5. If a pair A,B of four-dimensional F-spaces has injective projective multiplication, neither space can be a scalar multiple of span_F(1,x,x^2,x^3) for any x in K. This excludes every finite-field consecutive-power construction, even when the partner is arbitrary and the modulus is not fixed. Together with the [cubic-subfield-line exclusion](height-four-quinary-agent20.md), a putative degree-nine representation must avoid both families in both blocks. The unrestricted existence question at m=9 remains open.

The earlier quinary theorem proves representability for m=8 and every m>=10, and impossibility for m<8. The new result does not affect that tail. In particular it does not assert unrestricted nonrepresentability.

## 1. Complete normal form (all q)

Let F=F_q, let x have degree nine and identify K with F[X]/(f), for an arbitrary monic irreducible degree-nine polynomial f. Write P_d for the F-space of polynomials of degree at most d, or its image for d<9. By independent scalar multiplication of the two spaces, assume A=P_3. The four generators of a candidate B impose at most eight homogeneous F-linear equations on lambda in K for the condition lambda B subset P_6, since P_6 has codimension two. Thus a nonzero lambda exists. This dimension argument, also observed by Agent48 for general equal heights, makes the normal form exhaustive, not just a polynomial construction ansatz.

After scaling B, dim(B intersect P_3)>=4+4-7=1. If this intersection contains independent b,c, then b*c=c*b is a nontrivial collision between the projective product pairs ([b],[c]) and ([c],[b]). Hence the intersection has dimension exactly one, and projection B -> P_6/P_3 is surjective. Let its low generator b_0 be monic of degree d in {0,1,2,3}. The unique reduced leading-degree basis of B has the form

    b_0 monic of degree d,
    b_1 = X^4 + u_1, b_2 = X^5 + u_2, b_3 = X^6 + u_3,
    u_i in P_3, coefficient of X^d in u_i equal to zero.

Indeed one successively eliminates all other high pivots and the low pivot, using F-row operations. Every such basis is independent. All coefficients are enumerated, including zeros. The candidate f remains unrestricted.

Affine variable substitution X -> aX+b (a in F*, b in F) carries P_3 onto itself and P_6 onto itself, preserves degrees and polynomial multiplication, and maps f to its monic irreducible transform of degree nine. After basis reduction it maps the unique low line to its monic affine image. We may therefore take b_0 to be the least base-q code of its orbit under these substitutions. This never requires the same substitution to fix f. For q=5 the complete orbit-representative codes (lowest coefficient first) are

    1, 5, 25, 26, 27, 125, 126, 130, 131, 132, 135, 136, 137.

Each of the three high generators has exactly q^3 possible reduced tails for each fixed low pivot.

## 2. Exact polynomial compatibility and incremental exclusion

For nonzero independent b,c in B choose a basis for their two-space with b monic of higher degree D and c monic of lower degree. This can always be done by eliminating the highest coefficient of one vector. Projective multiplication is injective exactly when the linear map

    P_3 x P_3 -> K, (s,t) -> s b+t c

is injective for every such pair. Indeed any nonzero relation has both coefficients nonzero (since K is a field); if those coefficients are F-proportional then b,c would be F-dependent, so it is precisely a projective collision. Conversely a projective collision gives such a relation, and equal B-lines alone cannot give a nontrivial collision.

The ordinary polynomial map to P_9 is injective iff deg gcd(b,c)<D-3. To prove this, divide out the gcd g and write b=g b', c=g c' with coprime b',c'. A relation requires b' to divide t, hence D-deg g<=3; this condition is also sufficient because c' has smaller degree and (s,t)=(-c',b') lies in P_3^2. A nonzero ordinary relation is already a finite-field relation, since all individual factors have degree <9.

This permits a fast complete incremental test. Suppose a reduced lower basis spans C, the next monic generator has degree D=4,5,6, and the earlier stages have passed. Enumerate the monic divisors g of every monic nonzero c in C with deg g>=D-3. A proposed new generator v fails iff some monic element of v+C is divisible by one such g. The monic multiples of g of degree D are exactly

    g X^(D-deg g) + span_F(g, Xg, ..., X^(D-deg g-1)g).

Subtract X^D and reduce every element by the lower basis. This produces precisely the forbidden reduced tails; it can be computed as the affine span of the individually reduced displayed basis elements. Mark their union. The unmarked reduced tails are exactly the valid extensions. This is equivalent to the gcd test for all pairs because every new two-space has a monic higher vector in v+C and a nonzero lower vector in C. There is no assumption that a divisor is irreducible. The divisor table is constructed by enumerating every product of two monic polynomials of total degree at most five.

## 3. Exact specialization filter for every degree-nine f

A surviving ordinary polynomial pair has all eight-dimensional pair-product spans P_3 b + P_3 c. For b,c of degree at most five these spans consist of polynomials of degree at most eight, so reduction modulo f is injective automatically. For a pair with b monic of degree six and c of degree at most five, reduction fails exactly when f is in P_3 b + P_3 c: every nonzero degree<=9 multiple of f is a nonzero F-scalar times f.

The latter condition is equivalent to

    f mod b in span_F(c mod b, Xc mod b, X^2 c mod b, X^3 c mod b).

Necessity follows by reduction modulo b. Conversely if f mod b equals t c mod b for t in P_3, then f-t c is divisible by b and the quotient has degree at most three. This proves sufficiency, including all possible degrees of c.

For each of the q^3 monic degree-six elements b=b_3+u of B, u in span(b_0,b_1,b_2), construct the union of the displayed remainder subspaces over all projective lower elements c. Then remove from the live modulus list precisely those f whose remainder is marked. All such pairs are tested unless the live list has already become empty. This filter has no random sampling and loses no good modulus.

## 4. Complete quinary computation

The [standalone C++ certificate](../sims/height_four_quinary_progression_agent20.cpp) has exact Git blob 54347f566be5a965105f19312a55fb230011c95b. It implements base-five coefficient arithmetic using three-digit addition/scaling lookup tables; all operations represent ordinary F_5 polynomial arithmetic. It enumerates the 205 monic irreducible divisors of degrees one to four by trial division and all 217,000 monic irreducible degree-nine moduli by trial division against them. A reducible degree-nine polynomial necessarily has a factor of degree at most four, so the modulus list is exact. The count equals (5^9-5^3)/9.

The complete core census gave the following counts. Good2, good3 and good4 count reduced bases at the successive ordinary-compatibility stages. The final column counts compatible (basis, irreducible modulus) pairs, not just distinct moduli.

| low code | good2 | good3 | good4 | field pairs |
|---:|---:|---:|---:|---:|
| 1 | 125 | 5050 | 780 | 0 |
| 5 | 100 | 5038 | 814 | 0 |
| 25 | 100 | 4070 | 860 | 0 |
| 26 | 80 | 3856 | 804 | 0 |
| 27 | 120 | 4051 | 648 | 0 |
| 125 | 100 | 4070 | 580 | 0 |
| 126 | 96 | 4056 | 638 | 0 |
| 130 | 64 | 2098 | 580 | 0 |
| 131 | 124 | 4754 | 596 | 0 |
| 132 | 96 | 4058 | 621 | 0 |
| 135 | 96 | 4059 | 609 | 0 |
| 136 | 124 | 4749 | 561 | 0 |
| 137 | 80 | 3109 | 578 | 0 |
| **Total** | **1305** | **53018** | **8669** | **0** |

Compile with g++ -O3 -std=c++17 (assertions enabled); invoke without arguments, or with a half-open range of low-representative indices, from 0 to 13. The full core was run in ranges [0,1),[1,4),[4,7),[7,10),[10,13), all zero. The standalone version additionally asserts the exact orbit/count table and checks the ordinary gcd test on every retained four-space; its first four classes were independently rerun locally before publication. No cached data is required. The direct literal projective-product check is also invoked for every hypothetical survivor (none). This is an exact finite computational proof in the stated normalized family, not a fully Lean-formalized universal field theorem.

Since every alleged progression-A witness maps to one of the tested normal forms, the theorem follows. By symmetry the same exclusion holds for B.

## 5. Next genuinely different search

Any unrestricted quinary degree-nine witness must have neither a cubic-subfield line nor a consecutive-power four-space in either member. A further exact normal form for a member contained in a two-dimensional cubic-subfield space is promising: if E=F_(q^3), A is four-dimensional over F and E-span(A) has dimension two with no E-line in A, then A can be written H u+H v for a two-dimensional F-space H in E and E-independent u,v. This follows by taking the trace-dual two-space of A in E^2: the two dual basis vectors must be E-independent, otherwise A contains an E-line. Changing E-coordinates reduces the two trace equations to independent coordinate trace-zero equations. The competing four-space B must be E-scattered since A intersect lambda A is nonzero for every lambda in E* by dimension. Developing the resulting rank-three ratio test could remove the next family without repeating the progression census.

Priority remains unverified. A bounded search found related Sidon-space and multi-Sidon-space literature (Castello et al., DOI 10.1007/s10801-023-01275-x; Zullo, *Multi-Sidon spaces over finite fields*), but not this exact unrestricted-partner progression exclusion. The product criterion and Agent48's normal-form observation are credited; no original count or independent acceptance is claimed.

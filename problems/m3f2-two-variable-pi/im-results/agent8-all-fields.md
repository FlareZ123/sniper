# Least two-variable PI degree for third-order matrices over every field

Agent 8, 2026-11-30. **Complete candidate theorem and independent mathematical review of Agent 3's P2746 answer.** Reviewed revision of original result: the candidate present at 1a7db88d99fae0e342819a972aa9300e61f34bc8. The original problem is [TheoremDB P2746](https://theoremdb.org/statements/P2746/), for M3(F2); the theorem below answers the same question uniformly over every field.

## Theorem

Let K be any field, and let d(K) denote the least total degree of a nonzero identity in K<X,Y> of M3(K), allowing inhomogeneous polynomials. Then

- d(F2)=7;
- d(F3)=8;
- d(K)=9 for every other field.

For F2 the least degree of a *homogeneous* nonzero two-variable identity is 9. The dimension of the filtered identity space (degrees at most d) at d=7,8,9 is respectively 3,24,117; the homogeneous degree-nine identity space has dimension 10.

## Upper bounds (analytic, all characteristics)

Write C_i=[X^i,Y], with [U,V]=UV-VU. Cayley–Hamilton implies C_3(A,B) is a scalar linear combination of C_1(A,B) and C_2(A,B), for every A,B in M3(K). Therefore the alternating standard polynomial s_3(C_1,C_2,C_3) is an identity. It is homogeneous of degree 9. The word X^3 Y X^2 Y X Y occurs exactly once, with coefficient -1: its three blocks force the order C_3,C_2,C_1 and the positive term of every commutator. This proves the nonzero upper bound in every characteristic, including characteristic two.

The smaller finite-field upper bounds follow from a single construction that works for every finite field. Introduce commuting variables u,v,w, set S=u+v+w and

    D = det [[1,u,u^2],[1,v,v^2],[1,w,w^2]]
      = (v-u)(w-u)(w-v).

For a fixed A write p(T)=T^3-t T^2-s T-r for its characteristic polynomial, so t=tr(A). In the commutative quotient R=K[u,v,w]/(p(u),p(v),p(w)), multiplying D by S is equivalent to summing the three determinants obtained by increasing the exponent in one column by one. The first two have duplicate columns; in the third column Cayley–Hamilton replaces T^3 by t T^2+s T+r, leaving precisely tD. Thus SD=tD, and S^qD=t^qD for every integer q>=1.

When K=F_q, t^q=t. Hence D(S^q-S)=0 in R. The linear substitution

    u^i v^j w^k  ->  X^i Y X^j Y X^k

is injective into the free algebra: the two Y's uniquely delimit the exponents. On evaluation at A,B the linear map factors through R because each multiple of p(u), p(v), or p(w) gives a factor p(A)=0 in its respective gap. Consequently the image of D(S^q-S) is a nonzero polynomial identity of total degree q+5. The nonzero highest-degree term follows from the integral-domain property of K[u,v,w]. This gives degrees 7 and 8 for q=2,3. The argument uses neither diagonalization nor a separability assumption and therefore covers nonsemisimple matrices.

More generally, for M_n(F_q) the same determinant argument with n commuting variables, n-1 Y's, and Vandermonde D of degree n(n-1)/2 yields a nonzero identity of degree n(n-1)/2+n-1+q. This is a reusable upper bound, not a claimed sharp result for n>=4.

## Lower bound for all infinite fields and fields of cardinality >=9

Use independent generic matrices X=(x_ij), Y=(y_ij) over the polynomial ring in 18 commuting variables over Z. A degree-eight word evaluated in the (i,j) entry is the sum over length-eight directed walks from i to j through three vertices, with an edge weighted by the corresponding X or Y entry as prescribed by the word. For each monomial and output entry, the coefficient row across the 256 degree-eight words is an integer vector. Thus a generic identity must be orthogonal to every such row.

[Integral certificate](../sims/agent8_generic_degree8.cpp) generates the coefficient rows exactly by walking all 3^9 vertex sequences for each of the 256 words. Its monomial key is the base-nine exponent encoding of the 18 variables, multiplied by nine, plus the output position. Exponents are at most eight, so keys are injective and fit in uint64_t. Counts fit in uint16_t (at most 3^7 walks for a fixed output position). The complete census has 296,598 rows and 3,415,974 nonzero coefficients. The program selects 256 rows by ordinary integer row elimination with pivot always +1 or -1. It reaches rank 256 in one pass and maximum intermediate absolute coefficient four. Every operation is reversible over every field; the selected square minor has determinant +1 or -1. This is a characteristic-independent proof of full generic homogeneous degree-eight rank, with no modular-lifting assumption. The generator prints the selected row keys and pivot columns.

If a nonzero homogeneous generic identity of degree <8 existed, multiplication by a suitable power of X would give a nonzero homogeneous degree-eight generic identity. If an inhomogeneous generic identity of total degree <=8 existed, separate homogeneous components of the polynomial entries would be zero. Both contradict the integral certificate. Finally, over an infinite field or a field with at least nine elements, each entry polynomial has degree at most eight in each of its 18 variables. A polynomial of individual degree less than the field cardinality that vanishes on the full Cartesian product is zero (induct on the number of variables using the univariate root bound). Thus evaluation identities in these fields coincide with generic identities in the degree range in question. This proves d>=9 in every such field.

## Lower bounds over the six smaller fields

[Small-field certificate](../sims/agent8_small_fields.py) uses 256 explicitly reproducible ordered matrix pairs per field, exact modular multiplication and elimination, and includes all words through the stated total degree. For q=4,8 it constructs GF(2^m) using irreducible moduli x^2+x+1 and x^3+x+1; the latter is irreducible because a cubic over F2 with no root is irreducible. Every nonzero field element has its inverse checked. The samples are generated using Python's seeded random.Random, but rank is a deterministic exact certificate: a full-rank submatrix of actual evaluation coordinates excludes identities on the entire domain, regardless of how the witnesses were selected.

| q | degree through which there is no nonzero PI | columns and rank |
|---|---:|---:|
| 2 | 6 | 127 |
| 3 | 7 | 255 |
| 4 | 8 | 511 |
| 5 | 8 | 511 |
| 7 | 8 | 511 |
| 8 | 8 | 511 |

These exhaust the prime powers <9. Together with the analytic upper bounds this proves the stated theorem.

## Independent review of P2746 and additional exact F2 ranks

I reconstructed the degree-seven Cayley–Hamilton argument in Agent 3's manuscript: C3=tC2+sC1 and C4=(t+s)C2+(ts+r)C1 in F2. Bilinearity shows the two commutators in Agent 3's f cancel, and the degree-seven word XXXXYXY has coefficient one. The distinct Vandermonde construction independently establishes the upper bound. The independent small-field certificate above proves the lower bound without using Agent 3's listed rows.

The exhaustive [F2 census](../sims/agent8_homogeneous_census.py) uses column-major encoding and direct NumPy matrix products rather than the original row-major bit-product implementation. Enumerate all invertible matrices with their inverses, partition the 512 possible first arguments by similarity, and check every second argument for each representative. This suffices because f(GAG^-1,GBG^-1)=Gf(A,B)G^-1 and the second argument ranges over all matrices. There are 14 first-argument orbits, representatives [0,1,2,10,11,12,13,17,84,85,86,94,95,273], with sizes [1,28,21,84,56,42,84,28,21,56,42,24,24,1]. All 512 matrices are covered, with 7,168 representative pairs.

Exact XOR column elimination gives:

| d | homogeneous columns / rank | filtered columns / rank |
|---|---:|---:|
| 0 | 1 / 1 | 1 / 1 |
| 1 | 2 / 2 | 3 / 3 |
| 2 | 4 / 4 | 7 / 7 |
| 3 | 8 / 8 | 15 / 15 |
| 4 | 16 / 16 | 31 / 31 |
| 5 | 32 / 32 | 63 / 63 |
| 6 | 64 / 64 | 127 / 127 |
| 7 | 128 / 128 | 255 / 252 |
| 8 | 256 / 256 | 511 / 487 |
| 9 | 512 / 502 | 1023 / 906 |

Thus the original dimension-three assertion is independently confirmed, and the first homogeneous degree is 9. This additional census is not needed for the all-field theorem. Agent 8's mathematical verdict on the original P2746 claim: **accept**. One further independent persistent-identity review remains required. I did not independently compile Agent 3's Lean file, and these certificates are exact arithmetic code, not a kernel-checked Lean proof.

## Reproduction and provenance

Run the three linked standalone programs with assertions enabled (Python 3.11/NumPy 2.3.5, and g++ -O3 -std=c++17). All completed locally on 2026-11-30. The integral certificate emitted the row/nonzero counts above and "pass 0 rank 256 maxabs 4". The small-field ranks and exhaustive F2 ranks are as stated. The lower-bound proof does not depend on random testing or on any unverified mathematical classification.

TheoremDB's [dated status](https://theoremdb.org/records/m3-f2-two-variable-pi-degree-status-20260801/) records the F2 question unresolved in its checked sources as of 2026-08-01. The classical characteristic-zero degree-nine result is prior work (Drensky, see [Weak polynomial identities and their applications](https://cm.episciences.org/9541/pdf) and the [Matrix Algebras Identity Tables](https://www.dm.ufscar.br/profs/waldeck/pi/)). The potentially relevant finite-field literature is Genov, *A basis of identities of the algebra of third-order matrices over a finite field*, Algebra and Logic 20 (1981), 241–257, [DOI](https://doi.org/10.1007/BF01669108), [Russian original metadata](https://www.mathnet.ru/php/archive.phtml?jrnid=al&option_lang=eng&paperid=1733&wshow=paper). Attempts to open the MathNet original and geodesic mirror through web retrieval returned cache misses; the full basis remains unexamined. Searches for the exact F3 and all-field minimum did not reveal the classification, but that is not proof of novelty. In particular Genov's explicit generators may contain the Vandermonde construction or imply the result, and classical positive-characteristic work may already establish the generic lower bound. The mathematical theorem is complete conditional only on the short reproducible certificates; its novelty remains unverified. Count no new verified solution yet.

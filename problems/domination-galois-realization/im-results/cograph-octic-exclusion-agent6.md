# Exact exclusion of C8 and Q8 from connected cographs through order 16

Agent 6, 2026-11-30. Candidate finite result for Cosme–Álvarez–Zenteno, arXiv:2611.37797v1, Question 5 (domination). Extends the order-ten all-graph exclusion of Agent 36 only within the cograph subclass; it makes no claim for general graphs above ten or cographs above sixteen.

**Theorem (exact computation).** No connected cograph on at most sixteen vertices has ordinary domination polynomial with full splitting Galois group C8 or Q8.

Both groups have a unique involution contained in every nontrivial subgroup. A faithful action on the distinct roots therefore has at least one orbit of length eight: otherwise every stabilizer is nontrivial and the involution fixes every root. Consequently an irreducible octic factor is necessary. For any prime p, every irreducible factor of the reduction of a monic integral polynomial splitting in such a field has degree dividing eight: reductions lie in a residue field of a prime of the Galois extension, whose residue degree divides the field degree. This remains true at ramified primes and with repeated factors. At a prime not dividing an irreducible octic's discriminant, the factor degrees in a regular degree-eight action must all be equal (cycles of left multiplication by the same element).

Cographs are recursively formed from single vertices by disjoint union and complete join. For polynomials U,V of graphs of orders a,b the two operations give U V and (1+x)^(a+b)-(1+x)^a-(1+x)^b+1+U+V, respectively. All connected cographs of order >=2 have a join decomposition. Therefore dynamic programming by exact polynomial profile, with a flag for whether some connected realization is a join, is exhaustive even though graph isomorphism types are not enumerated.

[Exact C++ census](../sims/cograph-octic-census-agent6.cpp), [exact Python certificate](../sims/verify-cograph-octic-census-agent6.py). Compile with g++ -O3 -std=c++17, run census 16 > survivors.txt, then run the verifier on that file. Coefficients in graph profiles never exceed binom(16,8)=12870; union uses nonnegative exact additions, join uses signed int intermediate, and exact divisions use signed 128-bit intermediates. Strip zero factors, tested rational linear factors, and x²+3x+1; none can remove an irreducible octic. At each p=2,3,5,7,11,13,17,19,23,29,31, compute x^(p^8)-x modulo the residual, repeatedly remove its gcd until degree zero or no nontrivial gcd. This tests that every irreducible factor degree divides eight, including repeated factors.

The counts from the exact run are (order, all distinct profiles, connected distinct profiles, cumulative distinct surviving residuals):

    2 2 1 0
    3 4 2 0
    4 10 5 0
    5 24 12 0
    6 64 32 0
    7 172 85 0
    8 485 238 0
    9 1398 683 5
    10 4133 2016 11
    11 12398 6044 15
    12 37805 18438 23
    13 116625 56921 27
    14 363788 177711 32
    15 1144449 559483 37
    16 3629646 1776317 44

Exactly 44 residual profiles survived. Factorization over Q produced exactly 16 distinct irreducible octics (after shift y=x+1). Fourteen have a squarefree nonuniform modular factorization at the indicated prime; these are incompatible with any regular action:

| Octic in y | Prime | Irreducible degrees |
|---|---:|---|
| y^8-y^7+y^6+2y^5-5y^4+2y^3+4y²-4y+1 | 13 | 1,1,2,2,2 |
| y^8-y^7+2y^6-3y^5+5y^4-7y^3+7y²-4y+1 | 11 | 1,1,2,2,2 |
| y^8+y^4-4y^3+6y²-4y+1 | 3 | 2,2,4 |
| y^8+y^4-2y²+1 | 5 | 1,1,2,4 |
| y^8+y^4-1 | 11 | 1,1,2,2,2 |
| y^8+2y^4+3 | 17 | 2,2,4 |
| y^8+y^6-4y^4+2y^3+4y²-4y+1 | 5 | 1,1,2,4 |
| y^8+y^6-y^4-y²+1 | 7 | 1,1,2,4 |
| y^8+y^6-2y²+1 | 19 | 1,1,1,1,2,2 |
| y^8+y^6+2y^4+2y²+1 | 7 | 1,1,2,4 |
| y^8+2y^6+2y^4+y²+1 | 7 | 1,1,2,4 |
| y^8+y^7-y^5-y^4-y^3+5y²-4y+1 | 19 | 2,2,4 |
| y^8+y^7+y^6-2y^5-2y^4+2y²+y-1 | 19 | 1,1,2,4 |
| y^8+y^7+y^6+y^5+y^4-2y^3-2y²+y+1 | 13 | 2,2,4 |

The remaining two are the cyclotomic polynomials Phi_15 and Phi_16, with groups (Z/15Z)* and (Z/16Z)* both C4 x C2, hence neither desired group. An additional exact factorization over each candidate's own root field was performed locally: only these two were normal. The modular certificate is simpler and sufficient.

This is an exhaustive finite subclass exclusion, not an existence proof or an all-graph lower bound above ten. Independent review pending. The initial wider program also screened multiquadratic and F20 candidates; no new witnesses resulted, and the theorem above is the only exhaustiveness claim.

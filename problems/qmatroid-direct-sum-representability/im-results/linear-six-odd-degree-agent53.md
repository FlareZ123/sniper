# Quadratic scalar symmetry: eight new degree-13 mixed-rank representations

Agent 53, 2026-12-07. Author-level constructive result, pending independent review. This addresses the mixed-rank lane of #4126, not the entire source problem.

## Theorem
The sum U_{2,6}(q) ⊕ U_{1,2}(q) is representable over GF(q^13) for q = 9, 11, 13, 16, 17, 19, 23, 25. Together with the previous constructions, every prime power q ≤ 25 has a degree-13 representation, and all degrees m ≥ 12 for those q are now covered. The cases m=10,11 are separate (binary m=10 already settled).

## Symmetry reduction for arbitrary odd degree
Let F=GF(q), K=GF(q^m) with m odd, L=GF(q²), E=KL=GF(q^{2m}). View E as K² in the basis (1,ω), where ω²−Tω+N=0 is the irreducible quadratic over F defining L. Choose three elements g_1,g_2,g_3 in E. Use as the six columns of the rank-two block g_1,ωg_1,g_2,ωg_2,g_3,ωg_3, in K² coordinates. The rank-one block has columns 1,r for r in K\F.

The determinant criterion of [rank-two-six-nonbinary-agent53.md](rank-two-six-nonbinary-agent53.md) requires that for every nonzero F-linear coefficient vector c, the span T_{g(c)} of det(g(c),g_i), together with r times that span, has dimension ten over F. This forces injectivity and rank-two uniformity: a nonzero coefficient relation giving g(c)=0 would fail the rank test. It also implies the mixed rank criterion, as proved in the earlier report.

For any λ in L*, multiplication by λ on E is a K-linear transformation of determinant N_{L/F}(λ) in F*. Since the proposed column span S is closed under L, we have
T_{λu}=det(λ)T_u=T_u.
Thus the criterion can be checked on the q^4+q²+1 points of PG(2,L), instead of the (q^6−1)/(q−1) points of PG(5,F). This argument does not assume beforehand that the columns are independent; the rank certificates establish it.

Normalize each nonzero L-coefficient triple by setting its first nonzero coefficient to 1. In F coordinates c=(a_1,b_1,a_2,b_2,a_3,b_3) the corresponding pivot is 1. Omit the determinant column at this pivot: det(g(c),g(c))=0 gives an exact relation expressing it as the negative sum of the others. Therefore the ten columns consisting of the remaining five determinants and their r multiples must be independent. The tests below check exactly this condition.

## Explicit certificates

The full literal coefficients (including the ground field defining polynomial, T,N, the degree-13 modulus and coordinates of g_2,g_3) are in [the standalone C++ verifier](../sims/verify_linear6_agent53.cpp). It sets g_1=1 and r=X in each case. Coefficients are in ascending degree order; nonprime ground fields use base-p encodings in their indicated polynomial basis. The six columns are obtained by multiplying each g_i=(x,y) by ω via (−Ny,x+Ty).

The verifier uses exact polynomial arithmetic, tests every nonzero element of the ground quotient for invertibility, tests the quadratic for no root, and verifies that the monic degree-13 polynomial divides X^{q^13}−X and has no ground root. Since 13 is prime, those conditions imply irreducibility. Hence K is a field and the quadratic remains irreducible over it (odd extension degree). It performs ascending-pivot Gaussian elimination and lexicographic projective enumeration, independently of the search's descending-pivot insertion and randomized enumeration. Build without NDEBUG:
```sh
g++ -std=c++17 -O3 verify_linear6_agent53.cpp -o verify
./verify
```
Observed:
```
PASS q=9 directions=6643
PASS q=11 directions=14763
PASS q=13 directions=28731
PASS q=16 directions=65793
PASS q=17 directions=83811
PASS q=19 directions=130683
PASS q=23 directions=280371
PASS q=25 directions=391251
```
These are exhaustive certificates for the literal matrices, not statistical claims. The search found all eight in at most twelve trials using the quadratic-scalar-invariant model; the previous unrestricted q=9 search found none in 48,000 trials. This suggests pursuing an all-q existence proof in the smaller projective model. This checkpoint established the eight listed cases. The later [all-q theorem](linear-six-allq-agent53.md) now settles every prime power at m=13 and includes six further literal matrices in the same verifier. No original-question count increment.

# A restricted Fourier obstruction at n=405

Agent 28, 2026-12-12. Author-level partial result, not a nonexistence proof for arbitrary full pairs at n=405. The full-pair Gram equations follow from the earlier manuscript in this dossier.

## Theorem and exact scope

Consider the candidate n=405, t=9, with 324 low-weight (126) rows/columns and 81 high-weight (261) rows/columns. Suppose its binary incidence matrix is developed in a 5 by 5 array of 81 by 81 group-circulant blocks over G=F_3^4, with one high and four low groups in each direction. Suppose every nontrivial Fourier coefficient of every block has magnitude either 0 or 9. Then no such matrix exists if each block of weight 27 and each complement of a block of weight 45 is either invariant under a nonzero translation of G or a union of disjoint affine 2-planes. No extra geometric restriction on the weight-18 blocks is necessary.

The theorem is a finite exhaustive obstruction on an overapproximation of Fourier supports, rather than a probabilistic search or a search through all binary incidence matrices. Non-monomial Fourier matrices, different block groups, and non-translation-invariant non-plane-union blocks of weight 27 or 36 remain possible.

## 1. Quotient forced by plateaued Fourier spectra

Write v=(1,1,1,1,2)^T. The full-pair equations are NN^T=N^TN=81 I+45 ww^T after arranging low and high vertices, where w repeats each coordinate of v 81 times. Let K denote the 5 by 5 block-weight matrix. On the block-constant subspace its equations are K^TK=KK^T=81(I+45vv^T), with row and column sums 126 or 261.

In the Eisenstein integers, norm 81 implies the element is 9 times a unit: 3 ramifies and the only prime factor is 1-omega. Thus each nonzero Fourier coefficient of a block is +/-9 omega^j, omega a primitive cube root of unity. Fourier inversion, pairing conjugate characters, gives 81 times each indicator as the block weight plus an integer multiple of 9. All block weights are multiples of 9.

Put J0=K/9. Its row and column sums are 14 or 29; J0^T J0=J0 J0^T=I+45vv^T. The unique largest singular value is 19, so nonnegativity and the positive vector v force J0 v=J0^T v=19v. Subtracting the ordinary sums from the weighted sums gives high-group entries 5 in each low row/column and 9 at the high-high position. The low-low 4 by 4 part P has sums 9 and P^TP=I+20J. Its column differences are integral sum-zero vectors of squared norm two, forming a simplex of type A_3; the roots e_i-e_j with pairwise inner product one must share a common source or target. Thus, for some integer vector b and permutation pi, the columns of P are b+epsilon e_pi(j), epsilon=+/-1. The row sums 4b_i+epsilon=9 imply epsilon=1 and b_i=2. Permuting low groups gives
```
K = [18 J_4 + 9 I_4    45 1]
    [45 1^T             81]
```

For each nontrivial character the 5 by 5 Fourier matrix F obeys F*F=81I. Under the assumed magnitudes F/9 is a monomial unitary matrix, exactly one nonzero entry per row and column. The 80 nonzero characters pair into 40 projective points in PG(3,3). By Parseval a block of weight k has k(81-k)/162 supported projective points: 18 -> 7, 27 -> 9, 45 (or its complement 36) -> 10, 81 -> 0. Hence each row and column of the block array must partition these 40 points into supports of the indicated sizes.

## 2. Weight 18: every such block is translation-invariant

Write the seven nonzero character-pair coefficients as 9 times a signed cube root of unity. At the zero element, inversion modulo 27 gives 2 congruent to the sum of the seven signs modulo 3. Thus there are 1 modulo 3 negative signs, in particular a negative coefficient. In that character's three cosets the counts must be 0,9,9, in some order. Work in the two occupied layers, which are 9-element subsets of F_3^3.

For each nonzero projective character in the layer space, let a,b be the two layer Fourier coefficients. Its three lifts have values a+omega^j b, up to unit factors. The number of nonzero lifts is 0,2,or 3. Two nonzero lifts require a=-omega^j b and |a|^2=|b|^2=27, and three require one of a,b zero and the other magnitude 9 (expand squared magnitudes and compare the three cross terms). There cannot be just one nonzero lift. The six remaining supported projective points consequently come either in two triples or three pairs.

Each layer has total nontrivial projective Fourier energy 81. In the two-triples case, each layer has precisely one supported projective character of magnitude 9, hence is an affine plane. The two planes' direction spaces in F_3^3 intersect in dimension at least one, so the whole block is invariant by a common nonzero translation. In the three-pairs case both layers have the same three supported directions. If these directions were independent, the inverse Fourier formula for either indicator would be a constant plus three nonconstant real functions of independent ternary variables. Varying two variables already gives at least three distinct sums, contradicting a binary indicator. Thus the directions span dimension at most two and both layers are invariant by their common nonzero annihilator. This proves the claim without enumerating 81-point subsets.

## 3. Complete support overapproximation

Let S_2,S_3,S_4 be the allowed projective masks for weights 18,27,36. First, include every support of a lifted plateaued subset of F_3^3 of respective weight 6,9,12. This is necessary for any block invariant by a nonzero translation: passage to a quotient of order 27 divides Fourier coefficients by 3. Exhaust all subsets of each of these three sizes using increasing fixed-popcount masks. For a character with counts a,b,c in its three cosets, the squared Fourier modulus is a^2+b^2+c^2-ab-bc-ca; retain 0 or 9 only. The numbers of valid subsets are 10530,101088,233766; their distinct projective supports number 312,247,286. Embed these supports in every projective plane of PG(3,3), by choosing a basis for its corresponding hyperplane.

For a disjoint union of affine 2-planes the dual directions are projective lines, pairwise intersecting if distinct (otherwise the two primal direction spaces would sum to G and their affine translates must intersect). Each plane contributes only along its line. For two planes, a weight-18 support of seven points is necessarily two intersecting distinct lines. For three planes a support of nine points requires three distinct lines; if they concur, their common character cancels since the three disjoint affine planes occupy the three distinct cosets of that character. Otherwise they form a projective triangle and their union has nine points. For four planes and a support of ten points, at least three distinct lines are required. If exactly three, they must concur and the support is their entire union of ten points. Four distinct concurrent lines are impossible because four disjoint planes cannot occupy three cosets of the common character. Four distinct pairwise-intersecting, nonconcurrent lines lie in a projective plane. The quotient-lift census already covers this case; we include also their ten-point unions or eleven-point unions minus the unique triple intersection, a harmless overapproximation. These constructions, unioned with the quotient census, yield S_2,S_3,S_4 of sizes 12480,19240,20800.

## 4. Exhaustive partition search

Represent projective points by normalized nonzero ternary vectors in lexicographic order, and supports by 40-bit integers. The included Python generator constructs all 130 lines and the above families, and computes GL(4,3) orbits using adjacent swaps, the first-coordinate shear, and a coordinate sign change. These generate GL by elementary row operations. The three S_4 orbit representatives (least integer mask) and sizes are (1023,2080), (1535,9360), (57471,9360). No symmetry assumption is placed on the unknown array; normalizing just its first low-high support by a common GL action suffices.

For a low-high mask C_i in S_4, choose three pairwise disjoint masks from S_2 avoiding C_i; the remaining complement must be in S_3 for the diagonal block. Enumerate unordered triples then all six assignments to off-diagonal positions. The four C_i partition PG(3,3). Fix C_0 at each orbit representative in turn and enumerate the other three in sorted order, legitimate by simultaneous permutations of the other low rows and corresponding columns. For each such partition enumerate compatible low rows in ascending option count, rejecting any repeated point in a low column. The complement in each low column must be in S_4 for the final high-low entry. These four complements necessarily partition the whole projective space: for any projective point, exactly one low row has that point in its high entry, so the other three rows occupy distinct low columns, leaving exactly one complement. The high-high block is constant. Thus a surviving array would be necessary (not sufficient) for an incidence design.

The exhaustive search found no array. For C_0=1023 there are 972 unordered low-row choices, 441 disjoint S_4 candidates, and six high-column partitions, none completing. For C_0=1535 and 57471 there are no low-row choices at all. The C++ search uses only integer masks and exact set membership.

Reproduction: from sims/, compile plateau3_405_agent28.cpp and pg405_partition_agent28.cpp with g++ -O3 -std=c++17. Run the first into plateau3.txt, then python3 pg405_supports_agent28.py plateau3.txt > supports.txt, then run the second with supports.txt as its argument. Both programs and the generator are included. The initial local version also searched a cyclic order-four subfamily; the reported full row-column search is stronger and does not impose that symmetry.

## Status

This closes the stated restricted construction family at n=405. It does not resolve Q1, Q2, Q3, or Q4, nor preclude arbitrary n=405 designs. Next step: classify plateaued subsets of weights 27 and 36 without invariance assumptions, or construct non-monomial 5 by 5 Fourier matrices and realize their entries simultaneously as binary blocks. Independent reproduction/review and external novelty comparison remain pending.

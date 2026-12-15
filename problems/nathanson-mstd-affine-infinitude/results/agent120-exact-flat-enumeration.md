# Exact relation-flat search for Problem 6 (size ten)

**Status (2026-12-15 07:09 UTC):** the three nonsymmetric maximum multiplicity 4/5 branches are completely exhausted with no witness. The maximum multiplicity 3 branches were stopped locally after stronger work superseded this first method; they are not claimed exhausted. Source: [agent120_exact_flats.cpp](../code/agent120_exact_flats.cpp), exact tested Git blob `186f8dbd1ad204ede395a45568f0e6f2e32f6e33`, commit `91841d2202b1042df484f92cd37e95ec5420b608`. The two-dimensional count is not a coordinate-box search.

## 1. Why only noncollinear patterns matter

There are finitely many possible equality patterns on unordered pairs of a k-element set. Fix a pattern, translate x_1=0, and let V be the rational linear solution space of all the pattern's equalities x_i+x_j=x_l+x_m. The realizations with exactly this pattern and distinct points form the complement of finitely many proper linear subspaces in V. If dim V=1 there is at most one affine class for each labeling. If dim V>=2 the rational quotient configuration consisting of the coordinate forms on V gives a noncollinear rational set with exactly this equality pattern, and conversely any noncollinear rational MSTD set can be projected to infinitely many inequivalent integer sets (the nondegenerate open region of the equality space contains infinitely many rational rays). Thus it is enough to rule out noncollinear rational ten-point MSTD sets. Equality of positive differences up to sign is exactly a pair-sum equality, so the same pattern controls sum and difference cardinalities.

## 2. At least one sum has three unordered representations

Let s=|A+A| and delta=(|A-A|-1)/2. There are 55 unordered sum pairs (including diagonals) and 45 unordered difference pairs. The largest positive difference after a generic linear projection has multiplicity one, and delta>=9. Write E_s and E_d for sums of binomial(multiplicity,2), over sum classes and difference classes respectively (positive projected differences). Each collision between two different unordered sums with four distinct indices gives exactly two difference collisions; a collision with a diagonal gives exactly one. This correspondence is a partition of the difference collisions, so E_d<=2 E_s.

If every sum multiplicity is <=2, E_s=55-s. MSTD implies s>=2delta+2, hence E_d<=106-4delta and delta<=26. But the convex integer minimum for the other delta-1 difference multiplicities, which sum to 44, is
B(delta)=(delta-1-r) binom(q,2)+r binom(q+1,2), where q=floor(44/(delta-1)) and r=44 mod (delta-1).
For delta=9,...,26 the values of B(delta)-(106-4delta) are respectively
30,20,14,8,6,4,2,1,2,3,4,5,6,7,8,11,14,17.
All are positive, contradiction. Thus a largest sum class has 3, 4 or 5 unordered representations. Distinct representations of a given sum have disjoint elements, except that one can be a diagonal. A class of five off-diagonal pairs covers the entire ten-point set, making it centrally symmetric and hence not MSTD. Exactly five remaining cases are needed: (off-diagonal pair count, diagonal presence, cap) = (4,1,5), (4,0,4), (3,1,4), (3,0,3), (2,1,3).

## 3. Exact reduction to a finite set of flats

Translate the half-sum of the chosen maximal class to zero. A universal rational configuration consists of p pairs ±e_i, the point zero if the class has a diagonal, and one independent formal basis vector for each remaining point. Its ambient dimension b is p+(10-2p-diagonal), at most 7. All desired configurations are linear images of this universal set. For the actual image, let F be the span in Q^b of every pair-sum equality vector that vanishes in that image. Quotienting by F gives exactly the same equality pattern, has dimension >=2 for a noncollinear image, and can be obtained by a chain of quotients by original pair-sum vectors. Conversely any such quotient giving distinct points and MSTD is a genuine rational witness; a finite field witness must be lifted via the original relation indices to Q, not interpreted directly as integer coordinates.

Each original relation vector is a sum/difference of four vectors of norm at most one, so has Euclidean norm <=4. Every minor of every matrix of such vectors has absolute value <=4^7=16384 by Hadamard (including point-difference vectors and all sum/difference comparison vectors, which are of this same form). Use the prime 65521. Rank of each matrix is preserved under reduction mod 65521: a nonzero maximal minor has nonzero reduction, and vanishing larger minors stay zero. Consequently membership in any rational relation span, and in particular equality and point collision in every quotient, is preserved exactly. This is a finite-field implementation of rational flat enumeration, with **no modular approximation**.

## 4. Enumeration, pruning, and coverage

Normalize nonzero original relation directions up to rational scaling and choose a deterministic lexicographic list. Drop relations directly identifying two points: no valid target flat can contain one. At any current quotient, group original relation images by their projective direction, taking the least index in each group. For every possible target flat F, repeatedly choose the least-index original relation in F not yet in the span selected so far. The resulting indices strictly increase, because all earlier relations in F were already in the preceding span; and the chosen relation is necessarily least within its projective image group, since any other member of the group is also in F. This constructs a search path to F. Thus recursively quotienting by every nonzero image group whose least index is greater than the preceding index exhausts all flats of codimension at most b-2. At each step eliminate a pivot coordinate by exact field subtraction. We test every visited quotient, not just maximal-codimension leaves.

Root symmetry: permutations/sign changes of the p opposite pairs and arbitrary permutations of the outsiders preserve the universal configuration. Projective root directions have an orbit key given by sorted absolute paired coordinates and sorted outsider coordinates, taking the lexicographically smaller of the outsider list and its negation. For each orbit only its least-index direction is used. To see coverage, choose among all translates of a target flat by these symmetries one whose minimum nonzero relation index is least. That minimum is an orbit representative, so its canonical path is retained. The root symmetry need not be applied again.

The prunes are safe: point collisions and sum multiplicity above the cap cannot be undone by further quotients. The check for a quotient identifying two points before recursing is equivalent to the point collision test in the child. In a valid dimension>=2 rational set, the classical difference lower bound |A-A|>=3|A|-3 holds (Freiman, Heppes and Uhrin, *A lower estimation for the cardinality of finite difference sets in R^n*, 1990; reduce higher-dimensional sets by a generic linear projection to the plane). As the number of sums cannot increase under quotient, if ns<=3N-3 there can be no MSTD descendant of dimension>=2. At d=2 no more quotient is needed. The implementation counts differences modulo sign (nonzero vectors have distinct negatives in this odd-characteristic field), and tests ns>2*nd+1. All comparisons are equality comparisons, not order comparisons mod p.

## 5. Reproduction and current counts

Compile `g++ -O3 -std=c++17 code/agent120_exact_flats.cpp -o exact_flats`. Run each complete case (absence of optional root bounds exhausts all root orbits):
```
./exact_flats 10 4 1 5
./exact_flats 10 4 0 4
./exact_flats 10 3 1 4
./exact_flats 10 3 0 3
./exact_flats 10 2 1 3
```
Node counts by remaining dimension (including pruned nodes):
- 4,1,5: 2:91940 3:2030 4:12 5:1; no witness.
- 4,0,4: 2:7934822 3:263580 4:3130 5:14 6:1; no witness.
- 3,1,4: 2:22603898 3:645065 4:6603 5:23 6:1; no witness.
- 3,0,3: partial traversal only, stopped after the independent full P6 proofs and H(10) census.
- 2,1,3: retired; the stronger energy bound forces three off-diagonal pairs, making this extra branch unnecessary.

This is an author-level exhaustive computational proof method, not a Lean kernel certificate. The initial method is superseded by the completed independent A106/A143 P6 proofs and [A120 full rank-one census](agent120-h10-exact.md), which gives the stronger exact H(10)=44 result.
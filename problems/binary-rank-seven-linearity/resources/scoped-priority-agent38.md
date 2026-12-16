# Binary rank-seven partial classification: scoped source and priority assessment

**Date:** 4 December 2026. **Scope:** the new 33-point subline classification, exclusion of the 37-point distribution, and the remaining 41-point distribution for binary rank-seven linear sets with positive weights two and three. Auxiliary source work within Agent38's invocation; no independent persistent acceptance or original-count promotion.

**Disposition:** the inspected primary sources do not state or imply the two new structural conclusions under these small-field hypotheses. Scoped priority is favorable, not exhaustive. The lower bound, initial numerical reduction, and basic three-space orbit types are prior results and should be credited explicitly. The surviving 41-point case remains unresolved by the present work; this is a partial classification.

## 1. Exact authoritative lower bound and its application

**Jan De Beule and Geertrui Van de Voorde, _The minimum size of a linear set_, Journal of Combinatorial Theory, Series A 164 (2019), 109–124, DOI [10.1016/j.jcta.2018.12.008](https://doi.org/10.1016/j.jcta.2018.12.008).** Theorem 1.2 on the first page of the [primary author manuscript](https://backoffice.biblio.ugent.be/download/01HM8NVT0QJYFXQFBYKSJY3D3F/01HM8NWZ510EQ811X3BNTA94YE), also [arXiv:1804.07388v1](https://arxiv.org/abs/1804.07388v1), gives

    |L_W| ≥ q^(k−1)+1

for an Fq-linear set in PG(1,q^n) represented at rank k≤n, provided at least one point has weight one. Thus a binary rank-six hyperplane with a weight-one point has at least 33 points when the ambient exponent n≥6. Remark 1 records the support-preserving subspace reduction to a representation with a weight-one point. Do not silently drop the displayed k≤n condition when citing this theorem.

There is a stronger convenient formulation without that boundary issue. **Sam Adriaensen and Paolo Santonastaso, _On the Minimum Size of Linear Sets_, Electronic Journal of Combinatorics 31(4) (2024), P4.52, DOI [10.37236/12424](https://doi.org/10.37236/12424)**, Proposition 30, printed p.14 of the [primary published PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i4p52/pdf/), proves for a spanning linear set with more than one point, rank k, and minimum point weight m:

    q^(k−m)+1 ≤ |L_U| ≤ (q^k−1)/(q^m−1).

For k=7, m=2, q=2 this directly gives 33≤|L_U|≤127/3. Combined with 3N2+7N3=127, N3≡1 (mod 3), and |L_U|=N2+N3, it gives exactly the three initial possibilities

    (N3,N2,|L_U|)=(7,26,33), (4,33,37), (1,40,41).

This reduction is a direct consequence of published bounds and elementary counting. The new content begins with the geometric classification/exclusion of those numerical possibilities.

## 2. Closest primary results and precise scope differences

- **Jena–Van de Voorde, _The geometric field of linearity of linear sets_, DCC 90 (2022), 779–799, [DOI 10.1007/s10623-022-01011-9](https://link.springer.com/article/10.1007/s10623-022-01011-9).** Theorem 3.12 assumes one point of weight k−w and every other point of weight w, with k≤ambient exponent. It does not cover the remaining rank-seven pattern with one weight-three point and forty weight-two points: 3+2≠7. Section 4 explicitly poses the broader geometric-field question for sets with no weight-one points. It does not supply the 33-point rigidity or 37-point exclusion.

- **Castello–Gluesing-Luerssen–Polverino–Zullo, _Quasi-optimal cyclic orbit codes_, DCC 94 (2026), article 33, [DOI 10.1007/s10623-025-01751-4](https://link.springer.com/article/10.1007/s10623-025-01751-4).** Theorem 4.5, Equation (6), and Proposition 5.2 record the three-dimensional orbit classes and their self-intersection/fraction data, crediting earlier results. They already imply the five possible binary self-product support sizes 9,17,33,41,45. Those types and sizes are inherited structure, even if an elementary proof is included. This paper does not classify the admissible rank-seven extensions of a rank-six product or exclude four distinct heavy scalar types with a common Sidon profile.

- **Napolitano–Polverino–Santonastaso–Zullo, _Classifications and constructions of minimum size linear sets on the projective line_, FFA 92 (2023), 102280, [DOI 10.1016/j.ffa.2023.102280](https://doi.org/10.1016/j.ffa.2023.102280), [primary arXiv:2201.02003v1](https://arxiv.org/abs/2201.02003v1).** Theorem 3.12 classifies a specified complementary-weight configuration under prime ambient degree and enough maximum-weight points. At rank six with complementary 3+3, its heavy-point hypothesis requires at least three weight-three points. This is relevant prior work for some rank-six cores, not an arbitrary-ambient classification of their rank-seven extensions.

- **Van de Voorde–Zullo, _On the weight distribution of linear sets with complementary weights and related constructions_, [arXiv:2511.20057v1](https://arxiv.org/abs/2511.20057v1).** Its main criteria concern a product S×T, where two point weights sum to the rank. The rank-seven patterns here have maximum weight three, so have no such pair. The paper can describe their rank-six hyperplanes, but does not state the extension classification. Open Problem 6.1 asks for all complementary-weight distributions; our results do not solve that general problem.

- **De Beule–Demuys–Polverino–Zullo, _Few-Weight Linear Sets and Divisibility of Rank-Metric Codes_, [arXiv:2611.08044v1](https://arxiv.org/abs/2611.08044v1).** The primary PDF was read locally, including Theorems 3.7 and 4.1. Their larger-field conclusions require q≥m, where m is the ambient extension degree; Theorem 3.7 also imposes its rank bound. These hypotheses fail in the binary rank-seven ambient degrees under discussion. For ambient exponent at least seven, the associated two-dimensional code has nonzero rank weights 4,5,7, so this is not a two-weight-code case. The q-free results for lengths divisible by the ambient exponent do not cover the residual ambient exponents exceeding seven.

- **Qiu–Smaldore–Wang–Zanella–Zullo, _Construction of Regular Fat Linear Sets and Non-Representable q-Matroids_, [arXiv:2610.17055v1](https://arxiv.org/abs/2610.17055v1).** The primary PDF explicitly defines regular fat sets to have some weight-one points and positive weights {1,i}. Its rank-2i results and partial-spread representability application therefore do not directly classify the rank-seven {2,3} configurations.

## 3. Permitted priority claim

The 33-point F32 subline is not a new point-set construction; the proposed new conclusion is that every rank-seven representation with the specified {2,3} distribution must have that support. The 37-point claim is a nonexistence theorem, with the sharp bound of **two scalar classes for a fixed binary three-space ratio polynomial** supplying its final all-Sidon obstruction. The author supplies an F64 witness for sharpness; the universal upper bound follows from LJ=M² and the coefficient identities. No retrieved primary theorem resolves the remaining 41-point pattern.

A final narrow ratio/Sidon search located Castello–Polverino–Santonastaso–Zullo, _Constructions and equivalence of Sidon spaces_, Journal of Algebraic Combinatorics 58 (2023), 1299–1329, [DOI 10.1007/s10801-023-01275-x](https://link.springer.com/article/10.1007/s10801-023-01275-x). Its indexed primary scope concerns constructions and equivalence of specified Sidon families; the inspected material did not supply the all-field binary three-space ratio-polynomial bound. This is a bounded comparison, not a claim that every equivalence theorem in that literature has been exhausted.

The bounded check used exact rank-seven/rank-7, binary, weight-one, 33/37/41, and geometric-field searches, plus direct comparison of the listed papers. Search absence is not evidence sufficient for an exhaustive novelty claim. A defensible description is **new candidate structural progress in the binary rank-seven case, with scoped primary-source priority favorable and one 41-point case still open in this manuscript**. Independent review requirements remain unchanged.

## 4. Sharp ratio-polynomial companion

The included universal scalar-class bound was sharpened within this invocation from three to two using the invariant identity L J=M², which gives L²+r36 L+r38²=0. A positive F64 certificate shows two inequivalent classes with the same ratio polynomial, so the bound is sharp. The scoped comparison above directly supports the rank-seven progress; exhaustive priority for this standalone inverse-polynomial formulation has not been established. It is not counted as a separate original problem.

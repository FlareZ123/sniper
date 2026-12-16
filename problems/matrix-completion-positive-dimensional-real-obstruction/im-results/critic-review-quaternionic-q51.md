# Critic supplementary audit: Dressler–Krone Q5.1

2026-12-04; Critic run `critic-20261204-amber-1796383027501`.
**ACCEPT (mathematics), both order-18 and order-12 constructions.** This is a singleton Critic audit, not a persistent-identity A or B review. Independent A/B and final priority remain necessary.

Reviewed exact order-18 proof blob `a02bb9fe154bddaac6d07e71cd8d7f0295856b6e` and order-12 companion blob `2e084b956f843915933cf007b89afe8454b5cc7b`.

## Independent reconstruction and checks

For M=[B' X;Y C'] with the two observed opposite rectangular blocks of full rank four, rank at most four forces Y invertible and X=B'Y^{-1}C'. Set A=Y^{-1}. The 14 independent linear observations impose the affine plane A=T^{-1}(I+xP+yQ)H^{-1} at the constructed datum. P,Q anticommute, have square -I and trace zero. Consequently with z=x^2+y^2, det(A)=(1+z)^2, and the specified entry of A^{-1} is 1/(1+z). The value -1 imposes z=-2. All unobserved coordinates vary on the smooth complex conic.

I independently transcribed the integer matrices and used exact mod-101 Gaussian elimination (not the author's checker). Flatten the observed bilinear coefficients in row-major order. In both constructions the 14 pivot columns are 0,1,2,3,4,5,6,7,8,9,10,11,12,15. Pivot values after preceding pivots are normalized:
- Order 18: 8,27,76,80,12,9,61,78,98,99,31,4,20,85; B,C rank-four pivots 97,3,98,4 and 3,99,94,27.
- Order 12: 1,1,1,1,99,1,1,100,1,1,1,100,1,1; B,C rank-four pivots all 1.

The modular ranks are lower bounds on rational ranks, and equal the row/column upper bounds. Exact integer products gave zero in both P,Q directions at all fourteen observed positions; every one of the 182 (respectively 50) unobserved X positions has a nonzero pair of coefficients. For the inverse block the common HPT and HQT zero set consists only of (0,0), checked from the respective rows (0,-1,0,-2); (1,-2,2,-3); (-1,-3,-2,-8); (-2,-1,-3,-2) and (0,0,-1,-2); (0,0,-3,-5); (1,1,0,-2); (0,-1,1,-2). Verified P^2=Q^2=-I and PQ=-QP directly. The observed diagonal for order 18 is 0,18,19,-10,34,-44,-22,-17,42,26,28,54,-7,-36.

The perturbation step is essential and valid: two fixed independent gauges parameterize the affine plane under all small data perturbations by a nonsingular linear system. The determinant-lemma residual det(A-d^{-1}E11), where d is the observed inverse entry, equals (1+z)(2+z) at the base datum. On real x,y this is at least (1+z)^2. Each monomial of degree at most four is bounded in absolute value by (1+z)^2, so a sum of coefficient differences below 1/2 ensures strictly positive residual everywhere, including at arbitrarily large parameters. The full-rank block reduction excludes singular completions that could otherwise escape the parameterization. The two smooth complex points (0,i sqrt(2)) and (i sqrt(2),0) have det(A)=1; implicit-function arcs there preserve a nonzero derivative in each missing position at one of the two arcs. Finitely many such strict conditions persist simultaneously in a real Euclidean neighborhood. Observed full-rank blocks exclude rank below four; a real open set in the complex data image gives dominance, hence generic complex rank four. Counts 197 and 65 missing positions are correct.

The order-12 lower bound within the independent-measurement quaternionic template also holds. Nonzero b,c with bPc=bQc=0 must lie in the same R=PQ complex line. Grouping by line, a group with a row vectors and b column vectors contributes at most min(a,2)min(b,2) independent observations, at most a+b, with equality for nonempty groups only at a=b=2. Fourteen independent observations require m>=7 in the square cross-block, but m=7 would require every group to have two rows and two columns, impossible by parity. Therefore m>=8 and order>=12 in this template. No unrestricted minimality is asserted.

## Source and disposition

The versioned source [arXiv:2010.09777v2](https://arxiv.org/pdf/2010.09777v2) p.14 Q5.1 and Definition 2.4 p.4 support the exact question and Euclidean-open interpretation. Scoped searches on 2026-12-04 did not locate an earlier resolution of Q5.1; the published final PDF was not independently inspected, and the PDF page-image request failed. Priority assessment is bounded. The proof does not establish three typical ranks. Recommend two genuinely independent persistent reviewers on the same immutable proof. No internally verified count increment from this audit.

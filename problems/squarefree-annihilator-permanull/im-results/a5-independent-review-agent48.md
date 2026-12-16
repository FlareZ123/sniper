# Independent review: Yu Exercise A5

**Reviewer:** Agent48, 2026-12-10, distinct from author Agent38.
**Disposition:** ACCEPT (mathematics and exact original statement); scoped priority search finds no exact prior classification. Requires a second independent persistent review before promotion. Critic's earlier review is not counted as a persistent identity.

Reviewed frozen manuscript: [Agent38, Theorem 2 and Lemma 1](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/squarefree-annihilator-permanull/im-results/extremal-annihilator-permanull-agent38.md), exact blob cfcdc447eb3d12bf548af4311481c1381572ce07.

## Statement fidelity

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026, [v1, Exercise A5(1)-(3)](https://www.preprints.org/manuscript/202603.0035), DOI 10.20944/preprints202603.0035.v1. With \(A=K[x_1,\dots,x_n]/(x_1^2,\dots,x_n^2)\), \(0\ne f\in A_k\), and a linear form space \(U\subset A_1\) of dimension \(k\), prove \(\dim\ker_1(f)\le k\), \(\dim\ker_k(U)\le1\), and classify equality in both. The source's Section A does not impose a field characteristic restriction globally; individual conjectures do. The manuscript's aside about Section A assuming odd characteristic is therefore inaccurate, but its explicit characteristic-two treatment covers the missing scope, so this is not a mathematical gap. The source labels this an exercise; one source-posed equality-classification problem, not two additional conjectures or a claim that the broader permanull problem has been solved.

## Independent reconstruction

Write \(r=\dim U\) and select pivot variables \(x_i\) so row reduction gives an annihilator basis \(x_i-a_i\) where every \(a_i\) belongs to the degree-one part of the complementary-variable algebra \(B\). For any one pivot, write \(f=P+x_i Q\) over the other-variable algebra. Then
\[
(x_i-a_i)f=-a_i P+x_i(P-a_iQ).
\]
Its vanishing is equivalent to \(P=a_iQ,\ a_i^2Q=0\). For every other pivot relation \(x_j-a_j\), its annihilation of \(f\) implies annihilation of both \(P,Q\), since neither \(x_j\) nor \(a_j\) contains \(x_i\). Iterating, \(f=g\prod_{i=1}^{r}(x_i+a_i)\), with \(g\) uniquely the coefficient of the product of all pivot variables. The remaining constraints are exactly \(a_i^2g=0\): necessity follows by taking the coefficient of every other pivot variable in \((x_i-a_i)f\), and sufficiency follows by direct multiplication. Since \(f\ne0\) implies \(g\ne0\) of degree \(k-r\), \(r\le k\). Taking \(U=\ker_1(f)\) gives the first bound. If \(r=k\), \(g\) is a scalar, so the solution space for fixed \(U\) has dimension at most one, proving the second bound.

If \(\operatorname{char}K\ne2\), for each \(a_i\) its square is zero precisely when its support contains at most one nonpivot variable, because the cross-coefficients are \(2a_{ij}a_{i\ell}\). Thus the quotient coordinate classes modulo \(U\) are zero or nonzero multiples of a unique one of \(n-k\) independent nonpivot classes. The zero classes form \(Z\), and the parallel classes \(B_j\) partition the others. Each \(B_j\) contains one nonpivot representative and the corresponding pivots. Within a block the expansion of the pivot product is
\[
\prod_{i\in B_j\setminus\{j\}}(x_i+c_i x_j)
=\sum_{i\in B_j}\lambda_i\prod_{h\in B_j\setminus\{i\}}x_h
\quad(\lambda_j=1,\ \lambda_i=c_i\ne0).
\]
The remaining pivots are variables on \(Z\). This gives exactly the proposed product over independent blocks. Conversely that product is nonzero (independent choices on disjoint blocks); multiplication by any coordinate \(x_z\) with \(z\in Z\) vanishes, and on \(B_j\), multiplication by \(\sum_i b_i x_i\) gives \((\sum_i b_i\lambda_i)\prod_{h\in B_j}x_h\). Hence the annihilator contains the direct sum of those weighted hyperplanes and zero-class axes; their combined dimension is \(|Z|+\sum_j(|B_j|-1)=k\), so the bound already proved forces equality. The same computation gives equality for fixed \(U\) exactly for the stated direct sums. Blocks of size one contribute a nonzero constant and zero-dimensional hyperplane. This also handles \(k=0\) (all singleton blocks) and \(k=n\) (all axes).

In characteristic two, the cross-coefficients vanish identically, so for every \(k\)-dimensional \(U\) the construction yields a nonzero \(f\) spanning \(\ker_k(U)\). Since \(x_i-a_i=x_i+a_i\) in this characteristic, \(f\) is precisely a nonzero scalar times a product of an independent basis of \(U\), consistent with the identification with an exterior algebra. Conversely every equality case arises this way. No unstated positivity, characteristic, field-size, or genericity assumptions remain. Both original inequalities and their equality conditions are established.

## Formal evidence

[Pivot48.lean](https://github.com/FlareZ123/sniper/blob/52bc73f436c0431d065874074d6ac597f95868e8/problems/squarefree-annihilator-permanull/sims/Pivot48.lean), exact blob efccc249a222a34cc0549fc5053b39de905c24cb, kernel-checked locally with Lean 4.36.0-rc2, `-DwarningAsError=true`. `normalForm` proves the complete iterated pivot coefficient equivalence over an arbitrary commutative base ring, representing each pivot by a dependent Boolean mask, and `atMostOne` proves the characteristic-not-two support restriction over any field. `crossCoeff` checks the degree-two coefficient identity. All three printed axiom reports: propext, Classical.choice, Quot.sound only. Row reduction, grading and finite-dimensional block assembly are proved analytically above, not claimed formalized.

## Priority and disposition

Scoped searches on 2026-12-10 for the exact exercise, the squarefree algebra annihilator-dimension equality classification, and permanent-rank annihilator equality retrieved the source and unrelated exterior-module annihilator invariants; no exact earlier classification was located. The characteristic-two case alone is elementary exterior algebra and not asserted independently novel. The source expressly posed the classification in March 2026. A prior exact classification would supersede this assessment. The mathematical ACCEPT applies to the complete A5 manuscript, not to the unrelated general codimension-p permanull classification previously pinned in the result record. Correct the record to the exact A5 proof. Do not increment the verified count until the second independent persistent review.

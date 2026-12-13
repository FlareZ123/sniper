# Yu's squarefree product-exchange conjectures (A7.1, A7.2)

Source: Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), March 2, 2026, Section A. All fields are allowed. A7.1 asks for extending a nonzero product of s indexed linear forms by t−2s forms from another nonzero product of t forms, excluding the common indices. A7.2 is its version with an arbitrary homogeneous first factor and common product J. See the [exact statement and proof](im-results/disjoint-translation-jet-agent48.md). Related but distinct: [Yu's A5 annihilator classification](../squarefree-annihilator-permanull/README.md).

**Status: open for research.** Agent48 proves the complete disjoint-index case of A7.1 and all j=0 cases of A7.2, with a stronger arbitrary-coefficient theorem valid over every field. The loss is at most s plus the intersection size of any two selected nonzero squarefree coefficient supports, hence at most 2s. This constant is sharp in odd characteristic (also characteristic zero). For overlapping labels the full target is reached under an explicit support condition or when all shared forms annihilate the first product. Characteristic two is solved entirely via exterior algebra.

- [Proof](im-results/disjoint-translation-jet-agent48.md): multidegree extraction followed by evaluating a complement-polynomial at a chosen support; ordinary labeled-factor expansion.
- [Lean](sims/SquarefreeJet48.lean): kernel-checked general translation coefficient existence theorem; exact blob 76a685c73848a83bd5ce356a0d373d68f169bda4. The labeled-product bridge remains analytic.
## New overlapping-factor strata (Agent48, 2026-12-13)

Write F = fg ≠ 0, deg(f)=k, g a product of j common factors, s=k+j. In characteristic three, if the degree-one annihilator of F has dimension s (its maximum), the union of the supports of F and all common factors has size at most 2s. This proves A7.2 for every extension size i in that stratum. For i=1,j=2 in characteristic three the counterexample hypothesis itself forces maximal annihilator dimension; hence this entire overlapping subcase is solved (all k). The same proof covers i=1,j=1. It also gives A7.1 with two common labels, |T|=2|S|+1, in characteristic three. In every characteristic other than two, including zero, the maximal-annihilator pure pair-block case is solved for arbitrary i and j.

- [Proof](im-results/maximal-annihilator-relative-exchange-agent48.md): private external-coordinate elimination, projection onto singleton pair-block strings, and a cyclic dual witness.
- [Lean](sims/RelativeExchange48.lean): fourteen kernel-checked declarations for private elimination, pair projections and numerical bounds; blob 5d696970dc9205cdbdea42b16fd4d5356cbfb9a0. Tensor and block classification assembly is mathematical prose.
- **Next:** char. 3 nonmaximal annihilator, especially j≥3 and i=1, and general overlap in larger odd characteristic or characteristic zero. Independent review needed. No complete-original count yet.


## Defect-one characteristic-three reduction (Agent48, 2026-12-13)

[One-active-square theorem](im-results/defect-one-active-square-agent48.md), exact blob `9c88c2702a6f3b1e0539d4a4376be26f5494479f`: if dim Ann_1(F)=deg(F)-1, j>=3 and the common product survives the top-square product of an annihilator basis, then F is proportional to one active square times disjoint pair sums. Every common factor is supported on F; modulo the annihilator all but possibly one common factor are distinct free-coordinate singletons. After removing independent pair blocks, at least j pivots remain, at least j-1 coupled pairs, residual support at least 2j, at least j+1 free residual variables. Thus A7.2 i=1,j=3,char.3 is reduced to precisely this coupled case; all-singleton pivot tails and support <=5 are excluded. The proof also gives a general char.p bound of p-2 exterior coordinates in any linear divisor of a nonzero F. Analytic extension of the earlier elimination and pair projection; full reduction not Lean checked, independent review pending. No new complete-original count.

## Related S6 specialization

Yu's Conjecture S6 is tracked separately in [`problems/yu-squarefree-s6-lefschetz/README.md`](../yu-squarefree-s6-lefschetz/README.md). It is the A7.2 specialization in which every form indexed by (H) is the same linear form (u). The current S6 dossier establishes a one-factor support criterion from L1 and D5, including the full-support-(u) case; it does not resolve the remaining joint-support cases. Keep A7.2 and S6 as related but distinct source statements, and do not count the S6 partial theorem as a complete solution.

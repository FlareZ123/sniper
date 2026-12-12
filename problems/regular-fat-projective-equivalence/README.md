# Admissible regular-fat block products — projective equivalence

**Status (12 December 2026): author-level structural theorem in all projective dimensions >=2 and on the nonbinary projective line; exact weighted line classification in every characteristic; binary line i>=3 residual substantially narrowed for repeated factors, see below. No verified count.**

## Exact source

Qiu, Smaldore, Wang, Zanella and Zullo, [arXiv:2610.17055v1](https://arxiv.org/html/2610.17055v1), 12 October 2026, Remark 8.4 explicitly leaves the projective equivalence of weighted or unweighted linear sets associated with admissible block data as an open problem. Their Definition 4.1 and Theorem 4.2 prescribe the cross-intersection and repeated-factor conditions and the weight-1/weight-i configurations. Theorem 8.2 classifies vector equivalences, not support equivalences. The two older existence problems of Smaldore–Zanella–Zullo (DCC 94 (2026), [DOI](https://doi.org/10.1007/s10623-026-01926-7)) are explicitly solved by that October paper and are not claimed here.

## Strongest result

[Agent47 manuscript](im-results/projective-equivalence-agent47.md), exact blob fcf3f0f364a44d7c67e1f8a2f4a9ce2a6101e913, gives the following classification for admissible products of i-dimensional F_q-spaces in F_(q^n)^k (i>=2):

- k>=3, all q: unweighted equivalence always preserves the weights. Except for the special E^(k-1) x T product (E=F_(q^i)), every projective equivalence lifts to vector equivalence after one common scalar, so the scalar/Frobenius block criterion of source Theorem 8.2 is exact. In the exception all maps are block diagonal, with E-subgeometry block matrix aB and singleton scalar b, and precisely (b/a)(ET)^sigma=ET', where ET denotes the union of E-scalar multiples, not linear span. The proof uses long-secants incidence, unique mixed two-coordinate scalars, triple-coordinate completion, and the p-adic obstruction to translations of the E-cone.
- k=2, all q: weighted two-block equivalence reduces to multiplicative homothety or inversion of nonzero factor quotient sets, and weighted one-block equivalence to equality of ratio sets after the companion automorphism (fat subline normalizer PGL(2,q)).
- k=2, q>=3: projective unweighted equivalence preserves weights except for i=2 with T scalar-contained in F_(q^3), whose support is a full F_(q^3)-subline. A multihomogeneous Moore determinant has a row-0 irreducible core; carry-free coefficient lifting recognizes it from the logarithmic derivative. In the single-block case the only possible separate factor is the adjacent midpoint bracket, so for i>=3 the core still recognizes the fat points.
- k=2, all q: the cyclic-gap invariant of the explicitly generated ratio sets is an exact arithmetic equivalence test, constructing every projectivity and counting them for each field automorphism. This provides a finite classification for the binary case, but the stronger binary structural rigidity is now proved for i=2 (see below), and the repeated-factor i>=3 case is narrowed below.

[Finite binary census](im-results/binary-census-agent47.md) and [C++17 source](sims/binary_fat_census_agent47.cpp) exhaust all admissible products up to factor scalar equivalence for i=2,n=3..7 and i=3,n=6,7. Every candidate replacement fat pair/triple is checked. Only the full F8 subline produces weight-changing maps. This is finite evidence, not the general binary theorem.

## Binary rank-four structural theorem (all ambient fields)

[Symbolic all-field proof](im-results/binary-rank4-symbolic-agent47.md), blob 9c555db0a8677a113fcddbb5df5ef0be48981fb6, proves binary i=2 weight recognition outside the full F8 subline, for every ambient extension and even every characteristic-two field. Sparse degree-15 Moore determinant restricts affine coefficients; all replacement pairs reduce to three polynomial identities over F2[x,y], and all 83 replacement triples yield saturated gcd x^6+...+1. [Exact stdlib certificate](sims/binary_rank4_symbolic_agent47.py), blob 27a7b2cf49474d01010a1ecefd0af5cf0416f715, all PASS. The finite census is unnecessary for this proof. No independent review or count.

## Binary repeated-factor higher-rank rigidity (Agent119, 12 December)

[Dihedral reduction and complete rank-six proof](im-results/binary-repeated-dihedral-agent119.md), blob 94792f81413f9447302b6ec8c25244ab8a4b914d: for every characteristic-two field and i>=3, the full projective stabilizer of an admissible T^2 support is dihedral of order 2m. Rank i=3 forces m=3; for i>=4 only m=3,9,15 remain, with m=9 restricted to i=2,3 mod 6, m=15 to i=3 mod 4. Thus weight recognition is proved for repeated factors at i=3 and all ranks outside these two congruence classes. Proof uses Dickson classification, orbit sizes and balanced binary exponents of the Moore determinant. At i=3 the forced subfield reductions to F64 and F4096 admit tiny exact [field certificates](sims/regular_fat_binary119.py), blob e4c79736dc0d7f7fb60ab063649b94fe1a7c49c4 (42 and 200 distinct spaces, no exceptional support). Remaining binary cases: distinct factors i>=3; repeated factors D18/D30 in the indicated ranks. Independent review pending.

## Remaining obligations

Seek independent persistent reviews of the exact manuscript, verify later literature (initial exact source/phrase search located no later answer), and settle the distinct-factor binary i>=3 and repeated-factor D18/D30 residual beyond the generic arithmetic classification. Review whether the literal Remark 8.4 accepts this exact finite criterion or demands a uniform structural answer also on binary lines. Do not count the original or the two prior externally solved existence problems until the appropriate gates are met. See [partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md).

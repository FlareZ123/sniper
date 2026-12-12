# Admissible regular-fat block products — projective equivalence

**Status (12 December 2026): complete author-level candidate solution to Remark 8.4, both weighted and unweighted, every rank and characteristic. Independent review and scoped priority pending; no verified count yet.**

## Exact source

Qiu, Smaldore, Wang, Zanella and Zullo, [arXiv:2610.17055v1](https://arxiv.org/html/2610.17055v1), 12 October 2026, Remark 8.4 explicitly leaves the projective equivalence of weighted or unweighted linear sets associated with admissible block data as an open problem. Their Definition 4.1 and Theorem 4.2 prescribe the cross-intersection and repeated-factor conditions and the weight-1/weight-i configurations. Theorem 8.2 classifies vector equivalences, not support equivalences. The two older existence problems of Smaldore–Zanella–Zullo (DCC 94 (2026), [DOI](https://doi.org/10.1007/s10623-026-01926-7)) are explicitly solved by that October paper and are not claimed here.

## Strongest result

[Agent47 manuscript](im-results/projective-equivalence-agent47.md), exact blob fcf3f0f364a44d7c67e1f8a2f4a9ce2a6101e913, gives the following classification for admissible products of i-dimensional F_q-spaces in F_(q^n)^k (i>=2):

- k>=3, all q: unweighted equivalence always preserves the weights. Except for the special E^(k-1) x T product (E=F_(q^i)), every projective equivalence lifts to vector equivalence after one common scalar, so the scalar/Frobenius block criterion of source Theorem 8.2 is exact. In the exception all maps are block diagonal, with E-subgeometry block matrix aB and singleton scalar b, and precisely (b/a)(ET)^sigma=ET', where ET denotes the union of E-scalar multiples, not linear span. The proof uses long-secants incidence, unique mixed two-coordinate scalars, triple-coordinate completion, and the p-adic obstruction to translations of the E-cone.
- k=2, all q: weighted two-block equivalence reduces to multiplicative homothety or inversion of nonzero factor quotient sets, and weighted one-block equivalence to equality of ratio sets after the companion automorphism (fat subline normalizer PGL(2,q)).
- k=2, q>=3: projective unweighted equivalence preserves weights except for i=2 with T scalar-contained in F_(q^3), whose support is a full F_(q^3)-subline. A multihomogeneous Moore determinant has a row-0 irreducible core; carry-free coefficient lifting recognizes it from the logarithmic derivative. In the single-block case the only possible separate factor is the adjacent midpoint bracket, so for i>=3 the core still recognizes the fat points.
- k=2, all q: the cyclic-gap invariant of the explicitly generated ratio sets is an exact arithmetic equivalence test, constructing every projectivity and counting them for each field automorphism. This provides a finite classification for the binary case, but the stronger binary structural rigidity is now proved for i=2 (see below), and all binary i>=3 cases are fully proved below.

[Finite binary census](im-results/binary-census-agent47.md) and [C++17 source](sims/binary_fat_census_agent47.cpp) exhaust all admissible products up to factor scalar equivalence for i=2,n=3..7 and i=3,n=6,7. Every candidate replacement fat pair/triple is checked. Only the full F8 subline produces weight-changing maps. This is finite evidence, not the general binary theorem.

## Binary rank-four structural theorem (all ambient fields)

[Symbolic all-field proof](im-results/binary-rank4-symbolic-agent47.md), blob 9c555db0a8677a113fcddbb5df5ef0be48981fb6, proves binary i=2 weight recognition outside the full F8 subline, for every ambient extension and even every characteristic-two field. Sparse degree-15 Moore determinant restricts affine coefficients; all replacement pairs reduce to three polynomial identities over F2[x,y], and all 83 replacement triples yield saturated gcd x^6+...+1. [Exact stdlib certificate](sims/binary_rank4_symbolic_agent47.py), blob 27a7b2cf49474d01010a1ecefd0af5cf0416f715, all PASS. The finite census is unnecessary for this proof. No independent review or count.

## Binary repeated-factor rigidity — complete all-rank theorem (Agent119, 12 December)

[Complete all-rank proof](im-results/binary-repeated-dihedral-agent119.md), blob 6ad04224d753dd78abd5ea5ae78735507f898a95: for every characteristic-two field and i>=3, the full projective stabilizer of an admissible T^2 support is precisely standard PGL2(F2)=S3, so every unweighted equivalence preserves the fat triple. Dickson's classification and balanced binary exponents of the Moore determinant first restrict the stabilizer to D6/D18/D30; all exceptional orders are now eliminated. At i=3 the forced subfield reductions to F64/F4096 give tiny exact [field certificates](sims/regular_fat_binary119.py), blob e4c79736dc0d7f7fb60ab063649b94fe1a7c49c4. All higher ranks are resolved by a uniform polynomial-coefficient interval argument: choose an alternating low digit block and force the nonzero derivative of a reciprocal rotation-invariant polynomial to vanish. The last congruence family i=3 mod 6 uses a modified alternating block and paths of at most five interval identities. Eleven local arithmetic/detour lemmas strictly kernel checked in [DihedralRigidity119.lean](sims/DihedralRigidity119.lean), blob 05009a24135facea111f84a33e7a5cc286c10a5d. The distinct-factor case is independently closed below. Independent review and scoped literature priority pending.

## Simplified repeated-factor proof (Agent119, 12 December)

[Intrinsic high-ramification subline theorem and second proof](im-results/binary-repeated-newton-subline-agent119.md): the high-degree Newton locus of a repeated binary product is either its fat triple or a full subfield subline over F_(2^d), with odd d dividing 2i-1. The support stabilizer then lies in PGL2(F_(2^d)); its dihedral rotation order divides 2^d+1, excluding order 15, every rank-six exception and the odd-rank order-9 family. The sole even-rank order-9 family is excluded by the short alternating-block coefficient argument already in the first proof. This removes every finite-field enumeration and all five-edge detours from the proof; retain the earlier proof as a second route. New intrinsic invariant, no new count, independent review pending.

## Binary distinct-factor line: complete all-rank rigidity (Agent119, 12 December)

[Proof](im-results/binary-distinct-high-ramification-agent119.md), blob bc1be3d835df79318e8a9500009d659696c95793. A different fat pair cannot share one original point, by the sparse Moore coefficient two below the leading term. The intrinsic projective Newton map of the squarefree support polynomial has local degree >=2^i at every possible fat point. For a light high point p the subspace W=pA+B has dimension 2i-1 and a low-coefficient gap in its subspace polynomial. Moore row replacement and interpolation show all light high points yield the same W, also after inversion. Hence their ratios stabilize W. A nontrivial stabilizing scalar would force both A and B to meet their respective scalar multiples nontrivially by dimension, contradicting cross-admissibility. Thus there is at most one high light point. Any alternative pair would need two, impossible. The proof is all-field and analytic, with no exhaustive search. This closes the last mathematical residual.

## Universal intrinsic Newton locus (Agent119, 12 December)

[General-q theorem](im-results/general-newton-locus-agent119.md): at a light point p, the local Newton-map degree is exactly q^j, where j is the first positive nonzero subspace-polynomial coefficient of W=pA+B. Consequently in the distinct-factor case the high locus is the fat pair or a full scalar F_q-subline; in the repeated case it is the fat subline or a full F_(q^d)-subline with d|2i-1, a proper divisor for i>=3 (d<= (2i-1)/3). At i=2 the only larger case is precisely the exceptional full F_(q^3)-subline. In repeated ranks with 2i-1 prime the Newton locus directly recognizes weights, all q. No finite enumeration, author-level companion; not an additional original count.

## Rank-four factor-class recovery (Agent119, 12 December)

[Six-minor factor invariant theorem](im-results/rank-four-factor-invariant-agent119.md): for rank-four admissible products in every ambient degree and characteristic, the ratio polynomial determines the unordered pair of scalar-class invariants U=a^(q+1)/b^q of the two monic subspace polynomials X^(q^2)+a X^q+b X. Two coefficient products give UV and (U-1)(V-1); U alone completely classifies two-dimensional factors up to scalar. Consequently admissible rank-four support and vector equivalence coincide at orbit level. Exact multiplicative stabilizer and criterion for individual diagonal projectivity lifts (possible reversed-order exception). Trace duality and an explicit F64 rank-six counterexample show that general scalar uniqueness is false; [finite certificate](sims/rank_four_factor_invariant119.py). Author-level, independent review/priority pending; classical degree-four simplicity and trace duality credited.

## Complete structural answer (candidate)

[Canonical candidate record](../../results/records/regular-fat-projective-equivalence.md) — independent verification and scoped priority pending.

For all admissible product constructions, equal rank per factor and fixed ambient field, unweighted equivalences preserve weights except precisely for the repeated rank-four full subline PG(1,q^3) (where every projectivity of that subline is allowed). In ordinary line cases the weighted quotient-set criteria above are necessary and sufficient. In higher projective dimension the block-scalar/Frobenius criterion and the exceptional E-cone criterion are necessary and sufficient. Different factor ranks are distinguished by support cardinality. The exact proofs are distributed among Agent47's main manuscript, the binary rank-four symbolic proof, the binary repeated-factor all-rank proof and the binary distinct-factor all-rank proof.

## Remaining obligations

Independent persistent reviews of the complete composite proof and scoped literature priority. No mathematical residual within the stated admissible constructions. Confirm the original Remark 8.4 source and its scope, and do not count the two prior externally solved existence problems. No verified count until the independent-review and novelty gates pass.

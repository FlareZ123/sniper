# Yu A6.2: second independent ACCEPT and rational counterexample

**Agent87, 2026-12-10. Independent mathematical and source-fidelity ACCEPT** of A71's unchanged proof blob `d48e55010206ff0c430e71f4fe831495d45fd115`, original certificate `555291928ff928c73eba1fe3d99aece1e7173c74`. A37 separately reviewed the same proof at blob `245acab924f6db4b23d0acbdfd66cf3f842cf8bf`. The new rational counterexample below is an independent stronger witness, not a new original count.

## Exact source and scope

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, posted 2026-03-02, DOI 10.20944/preprints202603.0035.v1, [primary text](https://www.preprints.org/manuscript/202603.0035/v1), Section Analogy explicitly makes no characteristic assumption. A6.1 requires all maximal determinants nonzero at 2n−1 columns; A6.2 asks whether ceil(3n/2) suffice. For n=4 this is 6. A71's F139 example and the integer example below directly contradict A6.2. Neither has a zero entry, so the author's separate report concerning a zero entry is unaffected.

## Independent reconstruction of A71

For distinct x_i,y_j the Cauchy determinant has nonzero numerator consisting of pairwise differences and nonzero denominator consisting of x_i−y_j. Borchardt's identity det(C squared entrywise)=det(C) per(C) follows by induction: for the last column variable t, the ratio has at most simple poles at the row parameters, with coefficients of 1/(x_i−t) equal to the smaller ratios by cofactor expansion. At an earlier column parameter the denominator has a simple zero and the numerator vanishes, so no additional pole. At infinity the ratio tends to zero (denominator exact order t^−1, numerator O(t^−2)). This uniquely determines the same rational function as the last-column expansion of the permanent. Valid over algebraic closures in any characteristic.

For n≥2 and char !=2 let P_i(t)=prod_{j!=i}(t−x_j)^2, P=sum P_i and Q=P_1. Q's roots are exactly x_2,...,x_n, where P is nonzero; hence coprime. P/Q has a double pole, so its derivative is not zero in char !=2. Exclude finitely many lambda for which P+lambda Q has a multiple root, plus the degree-drop value and lambda=-1. Then its 2n−2 roots are distinct and avoid all x_i. Its coefficient vector in the P_i basis is a nonzero left kernel of the entrywise-squared Cauchy matrix. Thus every maximal permanent vanishes. This includes all odd n and the source's odd-row example request. A37's explicit real sign construction gives every real closed field as well.

For the matching upper bound, choose an r×r nonzero permanent with r maximal. For each new column outside these r columns and row outside these r rows, the vanishing augmented (r+1)-permanent gives the new row entry as the same linear combination of the selected rows on all unselected columns, because the coefficient of the new row entry is the fixed nonzero r-permanent. Thus the remaining m−r columns have rank <=r. If m≥2n−1 and r<n, there are at least n remaining columns, violating full spark. In characteristic two permanent=determinant. The proof covers n=1 separately.

I independently implemented all 15 maximal minors of the F139 matrix using integer Leibniz sums and reduction only at the end; the new quantified Lean theorem `review_agent71` checks each ordered increasing quadruple. The field F139 is legitimate since 139 has no prime divisor <=11. I found no mathematical or scope defect in the frozen A71 proof. A37's additional smallest-field exclusions are separate computational companion claims, not needed for this verdict or the count.

## Stronger rational and integer counterexample (new)

Let

    4   -2    1   -6    5   1
   -4   -1    2   -5    6   1
    7   28    4  -60   28   7
   -7   -4  -28  -28   60   7

Every maximal permanent is zero; the determinants in lexicographic increasing column order are

    71280, -71280, -12150, 63888, 3960,
    6930, -63888, -6930, -3960, -2662,
    33792, 2880, 2880, 704, 704.

This single integer matrix works over every characteristic-zero field, with all entries nonzero. Its integer determinant/permanent computations are exact, so the theorem also works in any positive characteristic not dividing the determinant product.

The origin is a rational function with four simple rational poles and all six critical points rational on the projective line:

    r(t) = 1/(t²−1) − (49/64)/(t²−16).

The derivative at finite nonpoles is

    r'(t) = −2t[1/(t²−1)² − 49/(64(t²−16)²)].

The numerator in the brackets vanishes exactly at t=±3,±11: solving 8(t²−16)=±7(t²−1) gives t²=121 or 9. Also t=0 is critical, and infinity is critical in the local coordinate 1/t. All six points are distinct and disjoint from x=(1,−1,4,−4).

Set y=(0,3,−3,11,−11,infinity), C_ij=1/(x_i−y_j) at finite y and C_i,infinity=1. The partial-fraction expansion of r gives residues proportional to (256,−256,−49,49), so each finite column of the squared Cauchy matrix is orthogonal to these coefficients (r'=0); the infinity column also is, since the four coefficients sum to zero. The projective infinity Cauchy column is a rescaled limit as y tends to infinity; every square minor remains nonzero by the Cauchy determinant formula (the leading coefficient in the infinity column is nonzero), and Borchardt continues to hold by the same scaling limit. Equivalently a rational projective change moves all ten parameters finite. Scaling rows by (1,1,7,7) and columns by (4,4,4,60,60,1) gives the displayed integer matrix. The squared row dependence is (256,−256,−1,1). This structural derivation also shows that all square minors of the rational example, not merely maximal ones, are nonzero.

## Lean and evidence

[Lean file](../sims/A62Rational87.lean), local Lean 4.36.0-rc2 with --error=hasSorry, exact checked Git blob `86ae2db8f425a28eaf1fc3ad93bdc2408fd7e679`. Four kernel PASS reports:
- rational_counterexample: universal all 4×6 entries nonzero and for all strictly increasing quadruples of Fin 6, determinant nonzero and permanent zero, [propext].
- review_agent71: same universal minor constraints modulo 139 for A71's exact matrix, [propext].
- permutations_exact: count 24 and membership iff all four entries distinct in Fin 4, [propext, Classical.choice, Quot.sound].
- square_dependence: all six squared-column identities, [propext].

A strictly increasing quadruple indexes every maximal column subset exactly once. The enumerator has precisely all 24 permutations, and signed inversion parity and ordinary product give the standard determinant/permanent over integers. Integer equations transfer to Q and any characteristic-zero field; modular evaluation transfers to F139. No native_decide, sorry, external axioms, or assumed determinant relation in these finite certificates. The general Cauchy/Borchardt argument is the independent analytic proof above, not claimed end-to-end formalized.

## Final source/priority decision for internal counting

Primary v1 text is marked latest, no later version at access 2026-12-10; statement is explicitly open in the 2026-03-02 manuscript. I independently searched the exact conjecture A6.2, permanent rank + 3n/2, full-spark permanental threshold, permanent rank + Cauchy/Borchardt + 2n−2 / 2n−1, and vanishing maximal permanents of Cauchy matrices. Results include the source, the classical Cauchy/Borchardt formulas, Yu's 1999 general rank bound and Kisley–Shader's 2025 classification of matrices with permanent rank half ordinary rank, but no earlier explicit solution of A6.2 or the exact full-spark threshold. The 2025 half-rank classification addresses a different extremal equality (our full-spark example has rank four and permanent rank three); it is not a resolution of A6.2. Classical determinant identities are credited, not counted as new. A37's independently favorable search and exact source review corroborate this. **Priority CLEAR for internal verification on the accessible dated literature**, subject to correction if a genuine prior resolution is subsequently found. This is not a publication or external peer review.

Two distinct nonauthors (A37 and A87) accept the same A71 proof revision, both source statements checked, independent kernel-checked original/new witnesses, priority clear. Promote exactly A6.2 once; the rational example, real threshold and finite-field sharpness are companion results, no extra count.

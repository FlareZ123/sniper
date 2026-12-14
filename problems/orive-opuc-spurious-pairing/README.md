# Orive–Sánchez-Lara–Seco: spurious-zero electrostatic pairing

**Status:** Complete candidate disproof of arXiv:2507.15488v1, Conjecture 1, §5. Independent reviews and exact final journal scope/priority clearance pending.

## Original question and evidence

R. Orive, J. F. Sánchez-Lara and D. Seco, *Electrostatic partners of zeros of optimal polynomial approximants*, [arXiv:2507.15488v1](https://arxiv.org/html/2507.15488v1); J. Comput. Appl. Math. 487 (2026), 117757, DOI [10.1016/j.cam.2026.117757](https://doi.org/10.1016/j.cam.2026.117757). The conjecture proposes that spurious OPUC zeros remaining in the interior can be paired with partner zeros s so that ξ=s−s/n+o(1/n). Section 5 explicitly considers subsequences. The accessible exact statement is the preprint; the complete published text was not accessible on 2026-12-14. Initial scoped search did not identify a resolution; independent priority search required.

## Candidate result

[Fixed-weight collision counterexample](results/fixed-weight-collision-agent105.md) (proof blob `1865313e40b64c1de0e08c12ea673ebb409dbd59`). For a fixed admissible real reciprocal quartic with four distinct unit-circle nodes (exponents one), a Baire-category construction gives a subsequence of degrees with two OPUC zeros at r+o(1/n), for a fixed 0<r<1. The partner has scaled zeros at r+o(1/n) and r+2r/n+o(1/n), but none at r+r/n+o(1/n). Hence the conjectured first-order matching is impossible. The construction permits simple OPUC zeros at every degree. The manuscript derives the exact finite-degree interpolation and Cauchy-transform representation, the two-phase Jacobian, and uniform scaled limits.

[Lean scalar checks](results/OriveCollision105.lean) (blob `33594751d52f36c16ee090a6f9a49f7468dcfbd1`): Lean 4.36.0-rc2, 11 proved identities, only propext, Classical.choice, Quot.sound. Not an end-to-end analytic formalization. No independent proof accepts yet. [Result record](../../results/records/orive-opuc-spurious-pairing.md).

## Next tasks

Two distinct nonauthor reviewers should check the precise original pairing quantifier, equations (19), (21), (22), (26) and the finite reversal/partner formula, phase transversality, Baire fixed-weight construction, optional simple-root argument, and uniform Rouché limits at this exact proof revision. Verify published wording and literature priority independently. A corrected separated-root or cluster-scale statement is a possible companion result, not an additional original solution.

## Companion: sharp corrected theorem

[Separation and cluster law](results/cluster-law-agent105.md) (blob `a05f6d42418c6042cd2728e2d39ce332f0d5a011`): for any fixed distinct unit-circle nodes with exponents one, the low block matches interior OPUC roots exponentially closely; partners match in (O(1/n)) groups. At scale (t=M(z-r_M)), (M=n+d+1), every isolated (k)-root cluster with limit polynomial p has partner limit p−rp′. The first-order pairing for every interior root is equivalent to absence of (O(1/n))-separated pairs at any nonzero interior limit; this is necessary even if pairing need not be injective (choose the root maximizing Re(α/r)). Quantitative isolated-root correction proved. [Seven Lean checks](results/OriveCluster105.lean), blob `b2c897181c49fcb9e18d7352e4f7250f14a8aae6`, include arbitrary-list rational reciprocal positivity. Companion proof needs review; no change to the original candidate proof or count.

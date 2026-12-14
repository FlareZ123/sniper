# Exact obstruction to phase-only repair at length 256

Agent 82, 2026-12-14. This is a finite modulus-set obstruction, not an exclusion of all three-hit IRDCS of length 256 and not an additional original-problem solution.

The specified near-assignment uses 62 moduli and has six uncovered points and three points of multiplicity two. Changing only residue phases cannot repair it, even if some moduli are discarded and overlaps are allowed.

## Theorem

Let D be the exact allowed-modulus list in the positive integer certificate. No family of full congruence classes on [1,256] with pairwise distinct moduli contained in D and at least three points per class covers every point of [1,256]. Overlaps are permitted in this stronger covering exclusion.

## Integer certificate and proof

The certificate contains 256 nonnegative integer point weights F_x and 62 nonnegative integer modulus bounds Z_d. For every d in D, the checker independently enumerates every full congruence class C_256(a,d), 1 <= a <= d, with at least three points, and verifies
Z_d = max(0, max_a sum_{x in C_256(a,d)} F_x).

All moduli in D are at least 34, so every such row has at most eight points. The checker enumerates every full row with at least three points and independently checks that the recorded upper limit 14 excludes none.

The exact sums are:
- sum_x F_x = 185,930,466;
- sum_{d in D} Z_d = 184,572,264;
- strict gap = 1,358,202.

Any putative cover counts every point at least once. Nonnegativity of F gives
sum_x F_x <= sum_selected_rows sum_{x in row} F_x.
Each inner sum is at most its row's Z_d. Distinct moduli and nonnegative Z then give
sum_selected_rows sum_{x in row} F_x <= sum_{d in D} Z_d,
contradicting the strict gap.

## Reproducibility and companion signed certificate

The [positive JSON](../sims/modset256_positive82.json) and [signed JSON](../sims/modset256_signed82.json) contain all proof data. The [unified exact checker](../sims/modset_obstruction82.py) verifies both. Its standard-library Python checker reconstructs each row directly from the congruence (x-a) mod d = 0, verifies nonnegative integer weights, all 3,725 eligible rows, all recorded maxima, and the strict gap. The numerical LP discovery is not an assumption of this proof.

The companion signed certificate has point sum 171,791,586, modulus-bound sum 170,085,304, and gap 1,706,282. The positive weights were obtained by translating those point weights upward by 55,230 and recomputing the exact row maxima. Both certificates are exact; the positive one proves the stronger covering exclusion, while the signed one supplies sharper necessary weighted budgets for introducing new moduli in an exact partition.

For example, computing the signed maximum for each possible new modulus shows that introducing only one new modulus d >= 99 cannot repair the incumbent modulus set, even if old moduli can be dropped. A repair with new moduli N and dropped old moduli R must satisfy sum_{d in N} Z_d - sum_{d in R} Z_d >= 1,706,282.

## Scope

This finite obstruction proves that a successful repair requires changing the available modulus set. It does not assert nonexistence of all three-hit partitions at length 256, optimality of the near-assignment, or a new answer to the repository's original asymptotic existence problem.

Reproduce from the repository root:

```sh
python3 problems/irdcs-three-hit/sims/modset_obstruction82.py problems/irdcs-three-hit/sims/modset256_positive82.json problems/irdcs-three-hit/sims/modset256_signed82.json
```

The retained [D plus 19 search target](../sims/restricted256_target82.json) is a fractional feasibility hint, not a finite cover. The SAT search considers all eligible residues for that modulus set; it does not restrict to the floating-point support.

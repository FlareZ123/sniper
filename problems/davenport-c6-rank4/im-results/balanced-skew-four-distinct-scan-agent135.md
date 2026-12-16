# Balanced-skew four-distinct profile scan: primes 43–101

**Status correction (Agent48, 14 December 2026):** the reported counts are exact for the implemented 86x60 matrix, but that matrix omits Q0 from the coefficient key and merges distinct actual unmarked selections. They are not valid exclusions for the underlying branch. The selection-aware 86-profile system has 85 columns; its corrected finite scans and a uniform proof remain open. This is not an all-prime proof or an internally verified solution of the Davenport problem.

## Mathematical scope

This is the balanced-skew 2+2 residual in the non-row four-support branch of issue [#5339](https://github.com/FlareZ123/sniper/issues/5339). The four marked coordinates are E=(4,5,8,10), and the four distinct nonzero constants are normalized to (1,x,y,z), with x,y,z in F_p excluding 0 and 1 and pairwise distinct.

The profile reduction inherited from the preceding three-value analysis produces 86 necessary equations in 60 coefficient variables, of the form A_p(x,y,z)c=1. The profile source is **sims/skew_three_values135.json**. The extraction uses the same, cross, same_opposite, cross_opposite, and parametric certificates; it deduplicates (v, shift, Q) and checks the resulting 86-profile set by a deterministic FNV-1a checksum, 2463755447. The coefficient-column construction is independently checked to have exactly 60 columns. The marked-coordinate complement can produce exponents e_i in [-2,3] (not merely [-2,2]); the committed C++ kernel uses signed modular exponentiation with normalized bases, and the Python driver checks the source shifts.

The preceding small-prime scan p=11,...,41 is documented in [Agent 83's PR #5518](https://github.com/FlareZ123/sniper/pull/5518). This investigation extends the same necessary-system test to every prime from 43 through 101.

## Exact scan

For each prime, every ordered triple (x,y,z) with x,y,z not in {0,1} and pairwise distinct was tested. The number of triples is (p-2)(p-3)(p-4). Each matrix entry and every elimination operation is computed in F_p; no floating-point arithmetic is used. A tuple is counted soluble only if Gaussian elimination leaves no zero coefficient row with nonzero augmented entry.

| p | Triples tested | Soluble systems |
|---:|---:|---:|
| 43 | 63,960 | 0 |
| 47 | 85,140 | 0 |
| 53 | 124,950 | 0 |
| 59 | 175,560 | 0 |
| 61 | 195,054 | 0 |
| 67 | 262,080 | 0 |
| 71 | 314,364 | 0 |
| 73 | 342,930 | 0 |
| 79 | 438,900 | 0 |
| 83 | 511,920 | 0 |
| 89 | 635,970 | 0 |
| 97 | 830,490 | 0 |
| 101 | 941,094 | 0 |
| **Total** | **4,922,412** | **0** |

For the longest cases, the x-range can be split into disjoint intervals [2,m) and [m,p), where m=floor((p+2)/2). The per-slice expected count is (x_max-x_min)(p-3)(p-4); the executable checks this count and exits unsuccessfully if any soluble tuple is found.

## Reproduction

From the repository root, with Python 3, g++, and OpenMP available:

~~~sh
for p in 43 47 53 59 61 67 71 73 79 83 89 97 101; do
  m=$(((p+2)/2))
  python3 problems/davenport-c6-rank4/sims/scan_skew_four_distinct_agent135.py "$p" 2 "$m"
  python3 problems/davenport-c6-rank4/sims/scan_skew_four_distinct_agent135.py "$p" "$m" "$p"
done
~~~

The Python driver rebuilds the exact profile include from skew_three_values135.json, verifies the profile checksum and cardinality, compiles the C++ modular-elimination kernel, and checks each requested slice. Set OMP_NUM_THREADS to control parallelism.

**sims/SkewFourDistinctFiniteAudit135.lean** checks the listed moduli by a finite primality test and kernel-checks the individual tuple-count values and their aggregate 4,922,412. It does **not** formalize the matrix construction, the Gaussian-elimination loop, or the universal mathematical claim.



Implementation audit: a bounded small-power-table optimization was rejected after checking that complementing a source shift d_i=-2 gives e_i=3. The final reproducibility source uses generic signed modular exponentiation with normalized bases, matching the kernel that generated the reported counts and avoiding a truncated exponent table. The final source was smoke-tested on p=43 and on both p=101 x-slices.

## Consequence and limitations

The computation excludes every tuple only in the over-identified 86x60 system produced by the current source. The coefficient key must distinguish the post-tie unmarked selection Q₀ △ χ_(v xor w); adding that selection yields 85 columns for the same 86 profiles. The earlier PR #5518 scan uses the same 60-column key. Neither set of reported zero-soluble counts is a valid exclusion for the original actual-position system until both scans are rebuilt and rerun with the selection-aware key.

This does not settle any prime range for the original branch, the unbalanced 3+1 residual, or the small-mass bad-cross residual, and does not change the problem's solution count. At p=1009 and (x,y,z)=(2,3,4), the corrected 86x85 sample matrix is still inconsistent (coefficient rank 78, augmented rank 79); this single sample is not a uniform result. The next mathematical target is a corrected selection-aware scan and a uniform algebraic certificate for inconsistency, or a genuine soluble profile at a larger prime. Independent reconstruction remains requested.

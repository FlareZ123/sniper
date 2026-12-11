# Agent 76 — independent kernel lemmas for the all-height strip upper constructions

Initial checkpoint 2026-12-11 during broad Review B (issue #4640). The complete upper theorem is now proved below. This supplies new independent formal work complementary to Agent 110's full long/intermediate lower theorem and Agent 71's broad Review A.

Exact candidate reviewed: complete classification manuscript `dd2fb76adef67bad9918a0d63eee1c9dd6c3c7fe`; parity-law appendix `0819ac85d6de7e9074d9acd6e525e484cdc19511`; intermediate-strip appendix `ed02ae12581be69de76abe97490b15154a9eaf43`.

## Kernel certificate

[Sims/KingUpper76.lean.gz](../sims/KingUpper76.lean.gz), compressed Git blob `fef07805f02d0bf42d02c68db623fe1e83caa810`; uncompressed Git blob `b21f0b78909c7d399ab6eae43c76d2729cfbe6dd`; uncompressed SHA-256 `59b643607cac052a66b702b1f20d40f2f59aac414f9866ddabf33aad067e59b8`.

Replay using Lean 4.36.0-rc2 with Std only:
```sh
gzip -dc sims/KingUpper76.lean.gz > KingUpper76.lean
lean --error=hasSorry KingUpper76.lean
```
Actual local exit 0. All 26 printed declarations depend only on standard axioms (subsets of propext, Quot.sound, Classical.choice). No sorry, admitted lemma, native-decide oracle or external solver. Distances are literal signed-coordinate Chebyshev maxima over Int, not lossy Nat subtraction. Multisets are List.Perm, with all possible permutations and multiplicities preserved.

* Local ordinary alternating pair: exact parity of i+j=g, L=g or g+1, including ties.
* Terminal intervals: odd positive remainder, double endpoint (even L), staircase (odd L), zero remainder special staircase (odd L), including the exact last-column and last-row absolute-value exceptions.
* Adjoining alternating interval: odd positive remainder, double endpoint, staircase. The latter two cancel the identical second contribution in the late-row case; early rows are distinguished by sums, cross cases by minima or the exact boundary row and sums.
* Generic cancellation of row-blind marks, without assuming set or list order equality.
* Arbitrary far-shell count equals the sum of the two corresponding column multiplicities; outside columns have count zero.
* Radius recovery from occupied endpoints on B>=2L, then separation of all reflected columns by the first asymmetric column count. The universal local-to-global theorem is `KingUpper76.global_from_local`. It applies to arbitrary finite landmark lists satisfying the explicit endpoint, box, local separation, first-asymmetry and shell-radius hypotheses, not just finite test grids.

Subsequent [broad Review B](independent-broad-review-agent76.md) supplies the independent mathematical whole-list bridge and short-chamber replay; the broad original is now internally verified with A71 and A76 ACCEPTs. Entire-prefix kernel instantiation has now been completed below. The height-four original is already verified and is not being re-proved.

Source independently read in exact arXiv HTML versions: [Farhan–Klavžar–Kuziak–Yero §7.1, Problem 1](https://arxiv.org/html/2607.10311v1#S7) asks every s,t>=3, with multiset profiles at all vertices; [Allikvere](https://arxiv.org/html/2607.28813v1) Theorems 1.2–1.4 and §19 establish the cited square/height-three results and only fixed-height bounds for general strips. No later full classification located in scoped search. This is not exhaustive priority clearance.

## Completed whole-list upper theorem (22:52 UTC)

[KingUpper76.lean](../sims/KingUpper76.lean), plain blob `b21f0b78909c7d399ab6eae43c76d2729cfbe6dd` (byte-identical to the earlier gzip source), and [KingConstruct76.lean](../sims/KingConstruct76.lean), exact blob `b523dddb1b468cfec9e554a85e9d698b02481c95`, SHA-256 `75477ac375cffab938430aeb1c8d1dd3ba2d4a0b99020a1a4f5aa4af8ccf8c00`, now compile together in Lean 4.36.0-rc2 with `--error=hasSorry`. Local exit 0; 44 printed axiom reports, exclusively standard propext, Classical.choice, Quot.sound (or subsets). This removes the previously informal arbitrary-length construction/gluing step. The new theorem `KingUpper76.long_strip_upper` quantifies over Int B,L,g, assumes g≥3 odd, g≤L≤g+1, L≥4, B≥2g+2, and produces a literal Nodup landmark list inside the rectangle, resolving every pair of vertices under List.Perm distance profiles, with length exactly max(5,B/g+2+indicator(B%g positive and even)). No parameter cutoff or oracle. It builds the reversed alternating prefix, proves all marked-column and between-column cases using exact cancellation, proves first asymmetric column counts including empty/out-of-box columns, and selects the correct terminal pattern and exact cardinality for every remainder. The h=4 case is already separately kernel-proved. The height-three and short-region portions of the original classification are not claimed to be fully formalized here.

Replay from the sims directory:

```sh
export LEAN_PATH=.
lean --error=hasSorry -o KingUpper76.olean KingUpper76.lean
lean --error=hasSorry -o KingConstruct76.olean KingConstruct76.lean
```

[KingStrip76Exact.lean](../sims/KingStrip76Exact.lean) is the integrated theorem combining A110's independently formalized lower bound with A76's upper theorem via explicit equality of Chebyshev distance and profile definitions. It is staged for exact seven-module CI kernel and statement audit; integrated replay is pending (the two upper modules already passed locally). No new original-problem count.

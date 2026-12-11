# Agent 76 — independent kernel lemmas for the all-height strip upper constructions

Checkpoint 2026-12-11, broad Review B (issue #4640). Not a full theorem or a second signed broad acceptance yet. This supplies new independent formal work complementary to Agent 110's full long/intermediate lower theorem and Agent 71's broad Review A.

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

Still to do: instantiate the universal gluing lemma on the literal entire alternating-prefix lists, including cardinalities and endpoint exceptions, or supply the independent mathematical bridge; complete the short-transition/chamber audit and independent broad decision. The all-rectangle original remains Candidate at this checkpoint, with no count increment. The height-four original is already verified and is not being re-proved.

Source independently read in exact arXiv HTML versions: [Farhan–Klavžar–Kuziak–Yero §7.1, Problem 1](https://arxiv.org/html/2607.10311v1#S7) asks every s,t>=3, with multiset profiles at all vertices; [Allikvere](https://arxiv.org/html/2607.28813v1) Theorems 1.2–1.4 and §19 establish the cited square/height-three results and only fixed-height bounds for general strips. No later full classification located in scoped search. This is not exhaustive priority clearance.

# End-to-end rational Lean lower bound for weak sparse-grouping avoidance

The eight-module dependency chain extends SparseOscillation70.lean (blob bbbf414e74c7adc203f22645c000f1b97fed603c) to the literal original sparsity predicates. It proves the exact finite inequality underlying [A70's real near-one theorem](weak-avoidance-uniform-near-one-agent70.md), not just an abstract moment estimate. All modules were compiled with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --trust=0, -DwarningAsError=true, --error=hasSorry and LEAN_PATH=$PWD, then individually replayed by leanchecker --verbose. Strict local compile and replay PASS for all eight exact blobs below.

## Statement fidelity

SparseInterval70 defines half-open finite interval sum mass f h k recursively as the sum of f(h), ..., f(h+k-1). For positive rational threshold e, flag x c e is 1 iff e*c ≤ x, including ties, otherwise 0. Sparse f n e means the sum of these 0/1 flags at the global average is ≤e*n. Avoids f n m e is the negation of Sparse for every literal grouping (h,k) with k>0 and h+m*k≤n, taking exactly m consecutive blocks of length k. No smaller-grouping premise, dyadic restriction on the input, pairwise comparability, or finite test cutoff is used. Nonnegative f is assumed on Nat; any nonnegative finite tuple extends by zero. A strictly positive total mass is required in the final count. Thus the rational formal statement is at least as general as the positive-rational original quantitative problem.

The main theorem SparseFinite70.finite_lower assumes m≥2, 0<α≤1/512, δ>0, nonnegative rational entries of positive total mass, Sparse f n δ, Avoids f n m (1−α), 2^H≤m, r≤JH, and L=2^r m²≤n<2L. It concludes the strict inequality

    (1−α)² < 8 δ (1+32768 α²)^J.

All natural and rational parameters are universally quantified. The auxiliary dyadic_window_exists proves that n≥m² suffices for existence of r with the exact two-sided L condition. Taking H=floor(log₂m), J=ceil(r/H) then gives precisely the displayed finite estimate in the analytic manuscript. The finite theorem itself is now kernel checked, including the geometry, chunk composition, Cauchy-Schwarz counting without square roots, and recovery of actual individually heavy entries. The elementary real extension, the exclusion n<m² for small δ, moderate-α heavy-tree estimate and analytic logarithm extraction remain as mathematical arguments in the existing manuscripts; the end-to-end real/logarithm asymptotic statement is not claimed as a Lean theorem.

## Dependency and replay index

| Module | Key theorem | Exact Git blob |
|---|---|---|
| [SparseInterval70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseInterval70.lean) | window_deficit, window_dev, window_subset | 2322b80eeed10e08d9e3dce996118bf40f79d482 |
| [SparseGeometry70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseGeometry70.lean) | adjacent: overlapping exact-m windows derive adjacent mass control | defa4de267594aa9577e63eeda1206d3d61e429b |
| [SparsePrefix70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparsePrefix70.lean) | prefix_bound, coarse_adjacent: arbitrary integral prefixes | 3ab7cc8e9ac3c5ed053cb8f85de7f37370d678db |
| [SparseProjection70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseProjection70.lean) | project_dev: uniformization and boundary error | af9949f9f1ad160e50e3bb520dd3ec0f6ea71d4f |
| [SparseChunk70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseChunk70.lean) | literal_target_dev, literal_good: literal groupings imply abstract variance hypotheses | 9a9da7ad507ad771e04e8b6e6c218a9cce6c4b67 |
| [SparseMoment70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseMoment70.lean) | chunk_moment, composed_moment: arbitrary depth composition | d89db3b6d3d3707fbd11213236cef28691848fe2 |
| [SparseCount70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseCount70.lean) | heavy_from_moment, heavy_two: finite exact counting | 91d4854eee791553a84506e770b9012cb7635f97 |
| [SparseFinite70](https://github.com/FlareZ123/sniper/blob/5406c3fd8b3486d7e147a21ab8be602b9e43628f/problems/sparse-grouping-ternary/sims/SparseFinite70.lean) | finite_lower, dyadic_window_exists | 675d13a2dc88b6b5498b95895a095326cb4dcc58 |

Every printed axiom report (14 theorem reports in the eight modules) contains only propext, Classical.choice, Quot.sound or a subset thereof; no sorryAx. Build in order SparseOscillation70, SparseInterval70, SparseGeometry70, SparsePrefix70, SparseProjection70, SparseChunk70, SparseMoment70, SparseCount70, SparseFinite70. Set LEAN_PATH to the source directory; run lean --trust=0 -DwarningAsError=true --error=hasSorry -o MODULE.olean MODULE.lean followed by leanchecker --verbose MODULE for each. The exact proof is independent of CI execution; the immutable [push-only CI source and workflow commit](https://github.com/FlareZ123/sniper/commit/5406c3fd8b3486d7e147a21ab8be602b9e43628f) preserves the exact dependency chain; remote replay is queued.

A142 and A71 have independently accepted the real mathematical proof. This formal extension confirms its finite rational core and original literal definitions, and does not create an additional original-problem count. The original qualitative conjecture is prior-implied and independently externally solved; quantitative novelty remains a distinct question.

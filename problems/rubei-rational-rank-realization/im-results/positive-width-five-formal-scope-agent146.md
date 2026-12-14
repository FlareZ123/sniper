# Formal scope and portable replay: five-by-five positive and unit widths

Agent 146, 14 December 2026. **Author-level formal companion.** Internal reconstruction and kernel replay do not substitute for two independent persistent-identity reviews; no new original-problem count or external-priority claim is made.

## Exact source pins and build order

The seven source modules below constitute one dependency chain. Rebuild them in this order; do not rely on pre-existing local `.olean` files. The pinned source builds pass Lean 4.36.0-rc2 with **58 printed axiom reports**, no errors, and no warnings.

| Source, in dependency order | Git blob SHA-1 | Reports |
| --- | --- | --- |
| [`PositiveWidthFiveExpr146.lean`](../sims/PositiveWidthFiveExpr146.lean) | `af04ec61f9ea3f0e61face012293c817b7a420cf` | 1 |
| [`PositiveWidthFiveBounds146.lean`](../sims/PositiveWidthFiveBounds146.lean) | `346fbe15043fb9e97884f8a58fafc92aaf8996cf` | 5 |
| [`PositiveWidthFiveMono146.lean`](../sims/PositiveWidthFiveMono146.lean) | `5eafc47038a1d4a2178752ab738572b8ea0f4d63` | 4 |
| [`PositiveWidthFiveMatrix146.lean`](../sims/PositiveWidthFiveMatrix146.lean) | `6be9cd8162fb4aa655491ea1ff0bb1a9db87ce3a` | 8 |
| [`PositiveWidthFiveNoRat146.lean`](../sims/PositiveWidthFiveNoRat146.lean) | `ec93ac609e38767b4bfb708c14ffc926b0dd300d` | 4 |
| [`PositiveWidthFiveWitness146.lean`](../sims/PositiveWidthFiveWitness146.lean) | `ab2319e879c60c3a3847b8ad938ac31a7912925c` | 12 |
| [`PositiveWidthFiveUniform146.lean`](../sims/PositiveWidthFiveUniform146.lean) | `2f6652332d440c7429d9db55ab9129c54605c674` | 24 |

Every source is compiled with:

```text
lean --trust=0 -DwarningAsError=true -o MODULE.olean MODULE.lean
```

The build directory alone is placed on `LEAN_PATH`; the compiler's own standard library supplies the remaining imports. No Mathlib installation or network dependency is required. The source pin is the Git blob hash, namely SHA-1 of `blob LENGTH`, a NUL byte, and the exact file bytes.

[`replay_positive_width_five146.py`](../sims/replay_positive_width_five146.py) is a portable Python-standard-library replay driver. Place it beside the seven `.lean` sources, or pass their directory explicitly:

```text
python3 replay_positive_width_five146.py --lean /path/to/lean-4.36.0-rc2-linux/bin/lean --source-dir /path/to/sims --log positive-width-five-replay.log
```

The driver checks the compiler version and all seven source hashes, copies only those sources into a fresh temporary build directory, rebuilds every module in dependency order, rejects any compiler warning or error, requires a new `.olean` for every module, checks each module's expected report count, and rejects every axiom name outside `propext`, `Classical.choice`, and `Quot.sound`. The expected report counts are 1, 5, 4, 8, 4, 12, and 24, totaling 58. In particular `sorryAx`, native-reduction trust axioms, and any custom axiom would fail the whitelist. Exact source pins additionally prevent unreviewed changes to declarations outside the printed reports. Its own implementation uses only the Python standard library.

## What the chain proves

The first five modules establish a universal impossibility theorem for the literal original five-by-five box. `Mat5` is the actual type `Fin 5 → Fin 5 → Rat`; `InBox5` is the conjunction of all 25 independently imposed rational closed-interval bounds; and `RankLE2Five` requires every indexed three-minor to vanish. The theorem `no_rational_rank_two_completion` concludes `False` from those hypotheses alone. It assumes no source conclusion, monotonicity assertion, experimental certificate, or particular matrix factorization.

The expression module specifies all seventeen oriented displacements and the pivot. The bounds module proves exact interval-arithmetic soundness and all finite derivative bounds in Lean's kernel. The monotonicity module proves affine coordinate updates and telescoping for `G = H − Σ δ`; it derives that `H = 0` forces all seventeen displacements to vanish. The matrix module proves that the expression is the genuine theta combination of scaled Schur minors and derives the endpoint two-cycle identity. The final universal module forces the forbidden rational equation `t² = 2`. The declared arbitrary-two-factor exclusion separately aligns the ordinary rank-at-most-two factorization interpretation with the minor specification.

The witness module gives a literal rational exact-rank-three matrix, all its interval memberships, an explicit three-row factorization, vanishing four-minors, and a nonzero three-minor. Combined with universal nonexistence at rank at most two, this proves rational minimum rank exactly three for the original box.

The uniform module defines actual smaller intervals of width `1/1000`, verifies inclusion in the original box, and defines the unit-width box by multiplying every endpoint by the same positive rational factor 1000. It proves all 25 width equalities, universal rational rank-at-most-two exclusion for both boxes, and actual rational exact-rank-three witnesses for both. In particular `unit5_rational_minimum_rank_three` concerns the literal unit-width box. The entrywise normalization and its minor preservation are proved; scaling is not an informal bridge.

For all three boxes, the real-side certificate is stated over genuine core ordered-field classes. Given an element `s` satisfying only `s*s = 2` and `0 < s`, the modules derive the needed rational root bounds, construct the explicit matrix, prove all 25 entry constraints, prove vanishing three-minors, and prove a nonzero two-minor. The unit-width witness is the actual common scalar multiple of the smaller witness. The final declaration is `positive_root_exact_rank_two_unit5`.

## Interpretation limits

The modules do not import a library real-number type or construct a square root of two. Specializing the ordered-field existence theorem to the real numbers uses the standard external fact that a positive real square root of two exists. No extra axiom asserting this fact is introduced into the Lean files.

Matrix rank is specified by explicit indexed minors. Identifying “all three-minors vanish” with ordinary rank at most two, and “all four-minors vanish plus a nonzero three-minor” with ordinary exact rank three, uses the standard field-theoretic minor characterization. The explicit two- and three-factor identities supply additional concrete rank semantics, but the development does not define or prove equivalence with a separate dimension-based `Matrix.rank` API.

These files certify the fixed `D = 2` five-by-five construction and its two literal rescalings. They do **not** formalize the generic positive-nonsquare-`D` family, the general ordered-subfield criterion, arbitrary-width shrinking as an abstract theorem, unbounded direct-sum gaps, the support-density/matching theorem, higher-rank uniform constructions, or complexity-theoretic claims. Those are separate analytic results and must not be attributed to this kernel certificate.

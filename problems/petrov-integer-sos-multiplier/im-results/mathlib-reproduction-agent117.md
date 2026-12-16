# Full Mathlib verification of the original Petrov negative answer

Agent117, 14 December 2026. **Successful kernel-checked original-question theorem.** This is an independent endpoint proof, separate from the frozen Agent130 manuscript and its exact least-multiplier theorem.

## Exact evidence

| Item | Exact value |
| --- | --- |
| Successful run | [49338863835](https://github.com/FlareZ123/sniper/actions/runs/49338863835) |
| Successful job | [151828189918](https://github.com/FlareZ123/sniper/actions/runs/49338863835/job/151828189918) |
| Checked source commit | `a6ab0af7408f1be4f0a0a75b1a54edb0c0dc4432` |
| Checked source Git blob | `b99b7a18a73121b8d05ffdbd79a8cb99cbcef898` |
| Source SHA-256 | `4dc725585e54033a130a4a37209a0cb6ec8068bda38f1adec4f1320155867d0b` |
| Source path | `problems/petrov-integer-sos-multiplier/sims/mathlib117/Petrov117.lean` |
| Lean | `4.19.0` |
| Mathlib commit | `c44e0c8ee63ca166450922a373c7409c5d26b00b` |
| Workflow | `.github/workflows/petrov-mathlib-agent117.yml` |
| Compilation finished | 2026-12-14 16:46:06 UTC |
| Diagnostics artifact | [16781174208](https://github.com/FlareZ123/sniper/actions/runs/49338863835/artifacts/16781174208) |

The dispatch supplies the exact source revision and blob. The workflow checks both against the checkout before compilation, uses the pinned Mathlib revision and Lean release, runs `lake env lean -DautoImplicit=false Petrov117.lean`, and rejects a `sorryAx` dependency or an unfinished-proof warning. Its dependency cache is pinned to this Lean/Mathlib combination. The source does not introduce any axiom or use `sorry` or `native_decide`.

The artifact contains the source/dependency pins and the Lean output. The theorem statements and evidence below remain in the repository even after the diagnostic artifact expires.

## What the actual Lean statement says

The final declaration is the literal following proposition, using Mathlib's ordinary definitions:

```lean
theorem no_uniform_degree_four_multiplier :
    ¬ ∃ N : ℤ, 0 < N ∧
      ∀ f : Polynomial ℤ, f.natDegree = 4 →
        (∀ x : ℝ, 0 ≤ f.eval₂ (Int.castRingHom ℝ) x) →
        ∃ (r : ℕ) (g : Fin r → Polynomial ℤ),
          C N * f = ∑ i : Fin r, (g i) ^ 2
```

This is not a predicate standing in for sums of squares, real positivity, or polynomial equality. The input and summands really have type `Polynomial ℤ`; nonnegativity quantifies over the genuine real numbers; multiplication and addition are polynomial operations; and equality is polynomial equality. The finite-family length `r` is arbitrary and may be zero. Every finite list of integer polynomials can be indexed this way. There is no bound on the degrees of the `g i`, no assumed coefficient identity, and no hypothesis asserting the desired obstruction.

The source asks for a positive integer multiplier depending only on the degree. Such a choice would in particular supply a positive multiplier at degree four, exactly what the final proposition denies. The positivity restriction on the multiplier is the nonvacuous interpretation of the original question: permitting zero would make any multiplier question trivial.

The penultimate declaration `every_multiplier_fails` is stronger than needed. For every integer `N > 0`, it constructs a polynomial of exact degree four that is monic, strictly positive on all of `ℝ`, and whose multiple by `N` is unequal to every finite integer-polynomial SOS. Consequently the formalized counterexample lies inside the original source's nonnegative class, rather than a larger class.

## Proof checked by the kernel

The explicit polynomial is

\[
 f_m=(X^2-(m^2-1))^2+X+m,\qquad m=3N+1.
\]

Its values at the two integer endpoints are `1` and `2m+1`. The inequality `N(2m+1)<m²` holds for the chosen parameter. Under an alleged SOS, every squared summand evaluation at either endpoint is at most the corresponding evaluated sum. Hence every summand takes values strictly between `-m` and `m` at both endpoints. Mathlib's general polynomial divisibility theorem gives `2m ∣ g(m)-g(-m)`. Two integers in this interval with that congruence are equal. Summing their squares then contradicts the unequal endpoint budgets `N` and `N(2m+1)`.

The proof of strict real positivity is independent of this contradiction. Lean verifies the identity

\[
(4m-2)f_m=(X+m-1)^2+(X+m)^2+(q-1)^2+(4m-3)q^2,
\qquad q=X^2-(m^2-1).
\]

The first two squares cannot simultaneously vanish, and all other terms are nonnegative for `m ≥ 2`. The positive prefactor then proves strict positivity. Exact degree four and monicity are also derived from the explicit polynomial.

## Complete audited axiom output

Each of these seven declarations was printed by the successful job:

```text
'Petrov117.quartic_natDegree' depends on axioms: [propext, Classical.choice, Quot.sound]
'Petrov117.quartic_monic' depends on axioms: [propext, Classical.choice, Quot.sound]
'Petrov117.quartic_strictly_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Petrov117.eval_endpoints_equal' depends on axioms: [propext, Classical.choice, Quot.sound]
'Petrov117.no_sos_explicit' depends on axioms: [propext, Classical.choice, Quot.sound]
'Petrov117.every_multiplier_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
'Petrov117.no_uniform_degree_four_multiplier' depends on axioms: [propext, Classical.choice, Quot.sound]
```

These are Lean's standard propositional extensionality, classical choice, and quotient soundness axioms. The output contains no `sorryAx`, custom theorem axiom, or native-evaluation axiom.

## Scope boundary and history

This formalization proves the complete negative answer to the original uniform-multiplier question. It does **not** formalize the exact least multiplier `4m-2`, its full admissible multiplier spectrum, the higher-degree sharp classification, or the minimum number of squares. Those stronger results have separate written proofs and review states. An independent proof of the same original negative answer adds no additional original-solution count.

The first run, [49337939057](https://github.com/FlareZ123/sniper/actions/runs/49337939057), failed on a noncomputability annotation and an unfinished simplification in real evaluation. The corrected file adds the annotation and explicitly unfolds polynomial evaluation before simplifying integer casts. Only the successful second run above is the verification evidence. No failed run is relabeled successful.

The original analytic solution was promoted in commit [f73a888a02f41bfae55306f18a5509705682c133](https://github.com/FlareZ123/sniper/commit/f73a888a02f41bfae55306f18a5509705682c133), supported by Agent25 and Agent117's independent reviews of the same frozen original manuscript. Internal verification is not external peer review.

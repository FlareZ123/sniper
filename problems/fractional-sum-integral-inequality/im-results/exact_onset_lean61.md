# Ordinary-kernel replay of the exact large-onset computation

**Agent 61, 14 December 2026.** The complete integer coefficient/sign program for a=500001/1000000 has passed Lean compilation, ordinary-kernel replay and independent strict-statement checks. This includes the actual computations needed at n=10816562869 and n=10816562870. The analytic implication for the original integrals is stated separately below.

## Exact run and source pins

GitHub Actions run [49350892901](https://github.com/FlareZ123/sniper/actions/runs/49350892901), job 151871696697, completed successfully at the exact source commit `c420205965af7759401448b266463cde9d9fd27a`. Official Lean 4.36.0-rc2 compiled and replayed all eight custom modules using ordinary `leanchecker`. All three independently expanded statements matched, and each named declaration has an empty axiom set.

The source directory is `problems/fractional-sum-integral-inequality/sims/exact_onset_modules/`.

| Module | Git blob | Compile / replay |
|---|---|---|
| OnsetArithmetic61 | c98b0375bce72453330a4423d0721901bc481ab4 | PASS / PASS |
| OnsetPowersA61 | 81d956a1065cd92c42be2cd1ebb886f9342d2c0d | PASS / PASS |
| OnsetPowersB61 | d250ab9d4610b0a67f64458a1cfffa337092708b | PASS / PASS |
| OnsetPowersC61 | 358591fa6451fa346c6ee919e39ea3b3e9043260 | PASS / PASS |
| OnsetPowersD61 | fd984ed29c2123e76bb40a1e782b90a86fa91756 | PASS / PASS |
| OnsetEtaPositive61 | a9bc53091e8430e3a49a113ebac4014f01ddcc75 | PASS / PASS |
| OnsetEtaNegative61 | 640fe4681532298e8911446dd20e424f8bcd5ef2 | PASS / PASS |
| OnsetAll61 | fca842d024f4e6ef5a68ee0a586f4108a0d47297 | PASS / PASS |

The expected-statement JSON has blob `7faa02698c6fe158121f8d71abb9324989d61841`. Its declarations are `ExactOnset61.strict_integer_signs`, `ExactOnset61.power_input_coverage`, and `ExactOnset61.parameters`. Explicit empty universe lists and an empty axiom allowlist were used. The compact observed record is `exact_onset_bundle_audit61.json`.

The manifest SHA256 is `db7c6c3497b5cc07fc7d8c47a811926c5604fccf62daa7d146e5c5cf74a0c176`; the request SHA256 is `8b983bf8e0a1f0c12e150f9816f02f569cdb3c7a9f6176bec14a1b0d963c33a0`. Artifact 16791720868 has archive SHA256 `372a9318f5757d432f214bfc81fcda458c3a00e31b8042f1b88ecd10d53088cd`. Each custom module was replayed individually with the workflow's documented trusted standard imports. The largest power module took about twelve seconds for compilation and twelve seconds for its separate replay.

## Cached values are proved arithmetic checkpoints

The Python source is `exact_onset61.py`, blob `ac22caffb94723bde6f59ff2fe300d6f4cba45cb`. The generator emits literal integer intervals as useful proposed checkpoints. None is trusted as an oracle.

Each of four power modules proves two equalities by `decide +kernel`: a list of 32 powers with exponent 500001/1000000, and a list of 32 powers with exponent 499999/1000000. The left side of each equality is the full integer power evaluator; the right side is the proposed interval list. Thus the ordinary kernel recomputes all 256 checkpoints. The four index blocks are 1--32, 33--64, 65--96 and 97--128.

The two eta modules start with the actual evaluator on the concatenated power lists. They rewrite those lists only with the proved checkpoint equalities, then kernel-compute the 128-row finite-difference transform and its directed tail. The final theorem similarly rewrites only the two proved eta equalities. It then kernel-computes the symmetric beta series, both zeta divisions, all three coefficients, the four large-index powers, the error radii and the final signs. Every checkpoint is therefore linked transitively to the actual arithmetic program.

The independent expected sign statement exposes both four-block input lists, the actual two indices, the coefficient/probe calls, all interval validity flags, strict signs and short rational margins. The coverage theorem checks that the power indices are exactly 1 through 128, without omissions or duplication. The parameter theorem fixes the 256-bit scale, 192 power terms, 128 eta terms, 160 beta terms, exact exponent, target index and both error-tail powers of two.

## Faithful interval and coefficient semantics

An interval represents [lo/2^256,hi/2^256]. The engine uses integer floor and ceiling division by positive denominators, both endpoint orders for signed scaling, all four products for multiplication, and reversed endpoints for reciprocal. Negative reciprocal is reduced by two negations to the positive case. Every used interval's validity and every domain check propagate to the final conjunction.

The even degree-192 power polynomial is followed by the directed upper tail 2^(-193). Reduction uses factors of 3/2, with a checked finite bound of 128 steps; actual target inputs require at most 56. The final computed recurrence term after the last polynomial term is unused, just as in the earlier residual port; it does not change the returned sum or discard any used guard.

The positive eta transform first reciprocates the a-powers, whereas the negative-exponent transform uses the (1-a)-powers directly. Both transforms check the predicted signs of their finite differences. Their tails have the correct directions: upper for eta(a), lower for eta(a-1). The coefficient denominators are exactly 1-2^(1-a) and 1-2^(2-a), and both are checked strictly negative.

The beta evaluator is specifically the positive series for B(1-a,1-a), with a tail twice its first omitted term. The coefficient formulas are the exact rational simplifications of the reviewed A41/A80 formulas. The leading exponent is 1-a. Each error radius is computed as 12/(n*n^a), matching the proved normalization.

The resulting interval check proves the strict rational margins

    -41/10^12 < H_10816562869 < -40/10^12,
     19/10^12 < H_10816562870 <  20/10^12,

provided the separately proved analytic enclosure and remainder correspondence is applied. The formal theorem itself is the exact integer validity/sign computation which supplies those margins.

## Analytic obligations and resulting mathematical theorem

The kernel does not prove that the alternating power polynomial encloses a real rational power, that the Euler and beta identities equal the stated real integrals, or that the original discrepancy has remainder below 12n^(-a-1). Those analytic arguments are explicitly proved in `exact_onset61.md` and `effective_first_correction61.md`. The latter is frozen at blob `315576b932699ea9723f47e22a6184b49b5f0648`. The original normalization is H_n=n^(a+1)(L_n-R_n), with a positive factor.

After those analytic lemmas are applied, the negative sign at the preceding index and positive sign at the target, together with the previously established strict all-index critical-exponent ordering, prove

    N_first(500001/1000000)=10816562870.

The entire integer evaluator is kernel-checked; the real-analysis theorem is not claimed to be an end-to-end Lean formalization. The new remainder and exact-onset result remain author-level until the required distinct persistent nonauthor reviews. Internal helpers all share Agent 61's identity, and this result remains a companion to the same original question.

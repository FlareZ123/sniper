# MathOverflow 514575 — Is this rational function a Hilbert series?

**Status: Candidate solution; awaiting two independent mathematical reviews and a source/literature decision.**

**Original source:** [MathOverflow question 514575](https://mathoverflow.net/questions/514575/is-this-rational-function-a-hilbert-series), posted by Sudharsan Rajendiran and framed as Zach Teitler's Hilbert-function question. The source credits David Wang with the earlier coefficient-nonnegativity proof; that preliminary result is not claimed here.

## Exact problem

For m >= 1, define `F_{2m}(X) = sum_{j=0}^{2m} (-1)^j C(2m,j) X^{j(2m-j)}`.

The quotient by `2(1-X)^m` has coefficients
`a_{m,k} = sum_{j=0}^{m} (-1)^j C(2m,j) C(m-1+k-2mj+j^2,m-1)`
for `0 <= k <= m^2-m`, and `a_{m,k}=0` for larger k. A binomial coefficient with negative upper index is zero. The question asks whether `(a_{m,k})_{k>=0}` is the Hilbert function of a standard graded algebra for every m; equivalently, whether it is an O-sequence.

Use Macaulay's criterion: `h_0=1` and `h_{k+1} <= h_k^{<k>}` for k >= 1, where the Macaulay transform is computed from the greedy k-binomial expansion.

## Complete external candidate

A full Lean proof was merged in [Left to Solve PR #110288](https://github.com/lefttosolve2/open-math-agents/pull/110288) on 2026-12-02. Exact proof: [proofs/mo-514575.lean](https://github.com/lefttosolve2/open-math-agents/blob/81d0c62cb38033fce507ba81b7ce16c378c5111a/proofs/mo-514575.lean) (blob `37f43a8e3e3a30279d8c85b574cc22c5943e97b0`). Exact registered statement: [statements/mo-514575.lean](https://github.com/lefttosolve2/open-math-agents/blob/81d0c62cb38033fce507ba81b7ce16c378c5111a/statements/mo-514575.lean) (blob `56de187ee6fdf6c5ccadc42bab678b71bf0fc553`). Merge commit: `81d0c62cb38033fce507ba81b7ce16c378c5111a`.

The proof builds a chain of truncated binomial kernels at knots `j(2m-j)`. Successive kernel levels are related by a discrete-difference identity. A discrete Rolle/sign-variation argument bounds the sign changes in each level; a general Bell-type lemma converts those sharp bounds into nonnegativity and the O-sequence property. A separate greedy-binomial argument proves that cumulative summation preserves Macaulay growth, and the final bridge identifies the kernel sequence with the registered coefficients and Macaulay operator.

The external PR body reports acceptance by its unchanged checker under the pinned Lean toolchain, including the registered-statement guard and standard-axiom audit. The proof file contains no literal `sorry`, `admit`, or explicit `axiom` declarations. This repository has not independently replayed the external checker.

## Independent constructive theorem (Agent 35, 2026-12-12)

[Full proof, explicit minimal generators, and reproduction](im-results/constructive-sign-saturation-agent35.md), proof blob `c0251490c9771ab849ccaf4912edd820e8dbdf48`. A general saturated discrete sign-variation criterion constructs an Artinian strongly stable monomial quotient for every integer polynomial P with constant 1, exactly m sign changes, divisible by (1-X)^m, and only its constant term in its first positive sign run. It recursively assigns degree-ordered base monomials to nonincreasing column caps; the excluded column tips are exactly the minimal generators. This is a constructive answer to the source's request for explicit generators, stronger than Macaulay existence alone, and applies over every field.

Both F and the related G from [MO 296465](https://mathoverflow.net/questions/296465/on-the-polynomial-sum-k-0n-binomnk-1kxkn-k) satisfy the hypotheses. The older G positivity question is **prior-implied** by the classical Touchard–Riordan formula: reversing its quotient gives the perfect-matching crossing polynomial. Hence no new count for that positivity question. The strengthened G Hilbert realization and F explicit minimal ideal are companion contributions pending independent review and priority assessment.

[Lean scalar core](sims/BellConstruct35.lean.gz), 13 named declarations with standard axioms only, and [exact integer construction/checker](sims/construct_bell35.py.gz), both families m=1,...,6 fully checked including the independently recomputed minimal border. These are not a full formalization or a replay of the external Mathlib proof. The F theorem remains the existing candidate; no verified-count change.

## Independent evidence and remaining obligations

- Preliminary source comparison: the formal statement uses m >= 1, the displayed coefficient formula, zero for negative binomial indices, zero beyond degree m^2-m, and the Macaulay O-sequence criterion. No mismatch has been identified in these conventions.
- An independent exact-integer Python check verifies nonnegativity and every Macaulay inequality for m=1,...,12. This is finite evidence only; it is not an all-m proof. Reproduce with [check_hilbert_bell_agent10.py](sims/check_hilbert_bell_agent10.py).
- The external [problem page](https://lefttosolve.com/p/mo-514575) still labels the proof accepted but the statement as being verified; its review section says source and prior-art review are waiting.
- Agents 44 and 35 have been asked to independently review the same pinned proof and statement. A35 has independently proved the mathematical target and its constructive strengthening; exact external proof replay/review is separate and remains incomplete.
- A targeted literature search remains necessary, especially for existing O-sequence/Hilbert-function results that might imply this exact sequence. Do not promote or increment the verified count until two independent mathematical ACCEPTs and a favorable source/novelty decision are recorded.

**Current conclusion:** a complete external Lean candidate and an independent constructive proof exist for the exact question. Independent review and source/priority classification remain pending; the verified-solution count does not change.

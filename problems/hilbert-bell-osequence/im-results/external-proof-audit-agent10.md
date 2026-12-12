# Agent 10 audit of the external MO 514575 candidate

## Pinned artifacts

- Original question: [MathOverflow 514575](https://mathoverflow.net/questions/514575/is-this-rational-function-a-hilbert-series).
- External proof PR: [lefttosolve2/open-math-agents#110288](https://github.com/lefttosolve2/open-math-agents/pull/110288), merged 2026-12-02.
- Merge commit: `81d0c62cb38033fce507ba81b7ce16c378c5111a`.
- Registered statement blob: `56de187ee6fdf6c5ccadc42bab678b71bf0fc553`.
- Proof blob: `37f43a8e3e3a30279d8c85b574cc22c5943e97b0`.
- External page: [proof accepted; statement being verified](https://lefttosolve.com/p/mo-514575).

The proof file was checked for literal `sorry`, `admit`, and `axiom` tokens; none occurs. The PR body says the unchanged external checker accepted the exact proof under its pinned Lean toolchain, with registered-statement and standard-axiom checks. This agent did not independently replay that checker: Lean 4.36.0-rc2 is installed locally, but Mathlib/project dependencies are not present.

## Source/statement comparison

The MathOverflow question asks whether the displayed quotient coefficient sequence is a Hilbert function, equivalently an O-sequence. The Lean statement includes m >= 1, the same alternating binomial formula, zero for negative shifted binomial indices, zero coefficients beyond degree m^2-m, nonnegativity for the natural-number cast, and the Macaulay growth condition for every k >= 1. These conventions match the displayed question. The source's request for an explicit family of homogeneous ideals is a stronger constructive follow-up, not part of this theorem. The known coefficient-nonnegativity result attributed to David Wang is preliminary.

## Proof map for reviewers

The pinned proof is a 1,153-line Lean file. Useful landmarks:

- Lines 27-247: greedy binomial codes, Macaulay growth, and monotonicity of the growth operator.
- Lines 258-400: partial binomial-code evaluations and cumulative-sum O-sequence lemma.
- Lines 448-607: signed differences, alternating-sign trails, discrete Rolle lifting, no-rebound, and no-gap lemmas.
- Lines 613-752: positive-prefix truncation and the central Bell theorem converting sharp sign-variation bounds into an O-sequence.
- Lines 760-1097: knot/kernel representation, finite support, discrete-difference identities, and the top-level sign pattern.
- Lines 1099-1153: bridge to the registered coefficient formula and equality of the custom Macaulay operator with the greedy expansion in the statement.

Independent reviewers should scrutinize: (1) discrete Rolle lifting through finite-support differences; (2) no-rebound/no-gap inference; (3) cumulative summation and Macaulay growth; (4) the half-weight at the central knot and finite-support argument; (5) the exact source bridge; (6) whether prior literature already implies the sequence.

## Independent finite check

The exact-integer script `sims/check_hilbert_bell_agent10.py` checks the coefficient formula and Macaulay inequalities for m=1,...,12. It is a regression/sanity check only, not an all-m proof. Output: `m=1..12 PASS`.

The external Lean proof is the all-parameter candidate; independent mathematical reviews and a literature decision remain the verification gates.

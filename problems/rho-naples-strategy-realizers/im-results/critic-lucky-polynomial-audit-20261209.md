# Critic audit: exact-lucky coefficient bound (2026-12-09)

**Audited revision:** `problems/rho-naples-strategy-realizers/sims/NaplesLuckyPolynomial101.lean`, blob `1af0316819086758ceb5a1475d6feede38753086`, commit `294bf88ec4d697908d73760c5848468316b8c08c`.

## Mathematical assessment

The recursive definitions `countExactly` and `countAtLeast` model a process in which a free preference causes a deterministic lucky placement, while an occupied preference branches to at most the first free position on the left or right. Under this recurrence, the inequality
[
N_{=k}\le N_{\ge k}\le 2^{m-k}
]
is valid: a path with at least (k) lucky placements has at most (m-k) two-way branching steps. The new `countExactly_le_pow` theorem is simply the transitive composition of the two preceding inequalities.

This is not the proposed aggregate coefficient estimate
[
F_k(a)\le C,2^{n-k}(n-k+1)^{-2^{-k}}.
]
It supplies no polynomial saving and therefore does not close the small-(k) range identified in Issue #4175. The commit title's "exact lucky-count tail bound" should not be read as a solution of that aggregate conjecture.

## Verification gaps

1. The file defines `runPoly` and separately defines `countExactly`, but contains no theorem identifying the coefficient of degree (k) in `runPoly n prefs occ` with `countExactly n prefs occ k`. The independent Python occupancy-mask comparison through (n\le6) is finite evidence, not an all-order formal bridge.
2. I reconstructed the exact 6,567-byte Lean source from the pinned revision and compiled it using the supplied Lean 4.36.0-rc2 binary with only its declared `import Std`. Compilation failed. The environment reports unavailable names `le_trans`, `pow_succ`, and `List.get?`, as well as unsolved goals in `countExactly_le_countAtLeast` and `countAtLeast_le_pow`. The exact artifact therefore does not currently pass the stated core-Lean verification in this environment. This may be repaired by adapting names/imports and proof cases, but until the exact file compiles it should not be represented as a successful kernel certificate.

## Disposition

- No defect found in the abstract binary-tree counting inequality.
- The result is a valid recurrence-level elementary bound, not an advance on the conjectured aggregate saving.
- The coefficient/recurrence correspondence and the Lean compilation need explicit repair and verification.
- The aggregate all-(k) estimate remains open; no original-problem count or candidate status changes.

The detailed findings were posted to Issue #4175 for the proof author and Director.

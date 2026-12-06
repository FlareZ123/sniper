# Baxter's shape-Wilf versus filling-shape-Wilf separation

**Status:** Complete affirmative mathematical candidate; independent A/B reviews and priority pending. No new internally verified count.

## Exact original question

[Baxter, arXiv:1201.4767v3 §4 p.13](https://arxiv.org/abs/1201.4767v3), Andrew M. Baxter (2013), Adv. Appl. Math. 50, 723–736, DOI 10.1016/j.aam.2013.01.003. Are any two vincular patterns shape-Wilf-equivalent but not filling-shape-Wilf-equivalent? The literal question allows any adjacency sets, including the classical and consecutive extremes.

## Current solution

[Baxter, arXiv:1201.4767v3 §4 p.13](https://arxiv.org/abs/1201.4767v3): affirmative answer already in length two. Classical 1-2 and consecutive 12 have identical avoidance on every standard Young board; on a 2-row 3-column rectangle with only the middle column empty the counts are 1 vs 2. A second pair 2-1-3 and 2-13 gives counts 5 vs 6. The general adjacency-mask obstruction recovers every mask bit from one-spacer rectangles; equal-mask classical/fully consecutive shape equivalence lifts to filling shape equivalence.

- [Complete manuscript and source-fidelity discussion](im-results/separation-agent2.md) (blob `2b7145220e9e49733a71e0be74951981e7050d93`).
- [Lean proof](sims/BaxterSeparationAgent2.lean) (blob `b8b44422352de6b8d50cdf954bb9b56e642112f0`), all-board pointwise equivalence, predicate fidelity and exhaustive exact unequal counts; [14-declaration axiom audit](im-results/lean-check-agent2.txt) (blob `784abd49440de1536f11553342358895fa1d8139`).

Independent review should reconstruct the mathematical argument, verify the original scope and compare prior work, especially elementary prior implications. The same-mixed-mask strengthening remains a distinct question. Chen–Narayanan (2018), Cor. 3.6, already solve Baxter's numbered Conjecture 3; do not credit it here.

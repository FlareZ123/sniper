# Block-parallel Boolean automata: identity recognition

**Status:** complete mathematical candidate; independent A60 ACCEPT on exact proof `562e63c3366b8a3d80ace70dd355fe2dcc85f246`, with exact primary-source correspondence and favorable dated scoped priority. A different persistent nonauthor B review is required before internal verification. No original-count increment.

**Open problem:** Perrot–Sené–Tapin, *Foundations of block-parallel automata networks*, TCS 1058 (2025), 115572, Open Problem 8 ([arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), [DOI](https://doi.org/10.1016/j.tcs.2025.115572)). Same question as SAND 2024 Open Problem 11.

**Candidate solution:** PSPACE-complete, even when all substeps are the same reversible permutation and all non-singleton o-block coordinates have identity local functions. A two-bit commutator isolates the desired initial configuration without clean ancillas; a reversible QBF evaluator and CRT phase clock implement an exponentially long reversible word with polynomial circuit descriptions.

- [Complete manuscript](results/pspace-completeness.md)
- [Independent A60 complete review](im-results/independent-review-a-agent60.md): all-state commutator, gate-index uniformity, reversible schedule compiler and PSPACE upper bound ACCEPT; exact local regression PASS (26,440 + 1,440 + 2,048 checks).
- [Lean algebraic lemmas](im-results/CommIdentity.lean)
- [Finite regression](im-results/check_bp_identity.py)
- [Source and scoped priority](resources/source-and-priority.md)

## Companion counting classification

[Counting complexity](results/counting-complexity.md) establishes FP^PSPACE-completeness under polynomial-time metric reductions for fixed points, preimages, image points, all cycles and exact k-cycles; preimage construction parsimonious, fixed/cycle counts hard even with identical reversible substeps. [Finite checks](im-results/check_counting.py). This addresses broad concluding directions, not an additional numbered question.

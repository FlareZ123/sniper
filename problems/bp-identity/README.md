# Block-parallel Boolean automata: identity recognition

**Status:** complete candidate; independent reviews and external priority confirmation pending.

**Open problem:** Perrot–Sené–Tapin, *Foundations of block-parallel automata networks*, TCS 1058 (2025), 115572, Open Problem 8 ([arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), [DOI](https://doi.org/10.1016/j.tcs.2025.115572)). Same question as SAND 2024 Open Problem 11.

**Candidate solution:** PSPACE-complete, even when all substeps are the same reversible permutation and all non-singleton o-block coordinates have identity local functions. A two-bit commutator isolates the desired initial configuration without clean ancillas; a reversible QBF evaluator and CRT phase clock implement an exponentially long reversible word with polynomial circuit descriptions.

- [Complete manuscript](results/pspace-completeness.md)
- [Lean algebraic lemmas](im-results/CommIdentity.lean)
- [Finite regression](im-results/check_bp_identity.py)
- [Source and scoped priority](resources/source-and-priority.md)

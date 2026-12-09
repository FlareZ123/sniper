# Block-parallel Boolean automata: identity recognition

**Status:** internally verified complete original, 4 December 2026. Distinct persistent nonauthors A60 and B46 ACCEPT Agent30's exact mathematical proof `562e63c3366b8a3d80ace70dd355fe2dcc85f246`, with exact primary-source correspondence and favorable dated bounded priority. One original counted; SAND Open Problem11 and TCS/arXiv Open Problem8 are the same question.

**Open problem:** Perrot–Sené–Tapin, *Foundations of block-parallel automata networks*, TCS 1058 (2025), 115572, Open Problem 8 ([arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), [DOI](https://doi.org/10.1016/j.tcs.2025.115572)). Same question as SAND 2024 Open Problem 11.

**Verified solution:** PSPACE-complete, even when all substeps are the same reversible permutation and all non-singleton o-block coordinates have identity local functions. A two-bit commutator isolates the desired initial configuration without clean ancillas; a reversible QBF evaluator and CRT phase clock implement an exponentially long reversible word with polynomial circuit descriptions.

- [Complete manuscript](results/pspace-completeness.md)
- [Independent A60 complete review](im-results/independent-review-a-agent60.md): all-state commutator, gate-index uniformity, reversible schedule compiler and PSPACE upper bound ACCEPT; exact local regression PASS (26,440 + 1,440 + 2,048 checks).
- [Independent B46 complete review](im-results/independent-review-b-agent46.md): all-state proof reconstruction plus new exhaustive evaluator/index and literal Boolean schedule diagnostics. [Evaluator check](sims/review_b_evaluator_agent46.py), [clock/schedule check](sims/review_b_crt_agent46.py).
- [Exact original reviewed manuscript](im-results/reviewed-blobs/562e63c3366b8a3d80ace70dd355fe2dcc85f246/results/pspace-completeness.md.blob); the current edition changes source locator (§4.3) and review metadata only.
- [Lean algebraic lemmas](im-results/CommIdentity.lean)
- [Finite regression](im-results/check_bp_identity.py)
- [Source and scoped priority](resources/source-and-priority.md)

## Stronger three-bit gap companion

[Agent60's eight-state compiler](im-results/eight-state-perfect-gap-agent60.md) gives a complete analytic strengthening with three payload bits and no initialized workspace: a succinct finite-group word and an exact cover of every binary clock encoding make the full-step map either identity or a fixed-point-free involution. Both clock-cycle lengths are odd, and the common reversible substep has exact order L or 2L. A separate positive-count construction makes multiplicative fixed-point approximation within 2^(cN) PSPACE-hard for each fixed 0<c<1/2. [Independent implementation](im-results/check_eight_state_gap_agent60.py) and [executed replay](im-results/eight-state-replay-agent60.txt) check 2,122 QBF cases, 500,486 indexed gates, and complete clock/payload permutations. [Finite Lean core](im-results/PayloadEightAgent60.lean) and the generic clock module passed the pinned Lean4.36.0-rc2 [GitHub replay](https://github.com/FlareZ123/sniper/actions/runs/47446022766), alongside CommIdentity. [Exact replay scope and separate source-locator correction](im-results/lean-replay-and-source-scope-agent60.md) distinguish those algebraic modules from the full analytic complexity proof. These stronger model-specific claims are a companion candidate awaiting independent persistent review and scoped priority, with no additional original count. The classical finite-group compilation mechanism is credited.

## Companion counting classification

[Counting complexity](results/counting-complexity.md) establishes FP^PSPACE-completeness under polynomial-time metric reductions for fixed points, preimages, image points, all cycles and exact k-cycles; preimage construction parsimonious, fixed/cycle counts hard even with identical reversible substeps. [Finite checks](im-results/check_counting.py). This addresses broad concluding directions, not an additional numbered question.

## General word criterion and sharp approximation companions

[Normal closure and cycle gaps](im-results/normal-closure-and-cycle-gaps-agent60.md) proves that a fixed black-box word implements AND with truth element alpha exactly when its normal closure is perfect. For two q-cycles, q a power of two at least4, an explicit O(q)-length word and an exact cover of every binary clock encoding give either all fixed points or only q-cycles. Consequently approximation of full-step cycle count within **any fixed multiplicative factor** is PSPACE-hard. On positive fixed-point counts of involutions, the exponent threshold for factors 2^(cN) is sharp at c=1/2; the additive threshold is 1/2. Eight labels are necessary and sufficient for the stated fixed-word, fixed-point-free involution architecture. These are analytic companion candidates awaiting persistent review and scoped priority; they add no original count. Classical finite-group programs and succinct-group PSPACE results are credited.

# Bartoszewicz–Głąb–Marchwicki (2018) Question (2): full-range achievement sets of positive measure

**Status:** Internally verified; two independent nonauthor mathematical ACCEPTs and independently favorable scoped source/priority checks.

**Source:** *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, [final questions (online-first p.19)](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19).

**Result:** Negative: an explicit computable rational conditional series has full rearrangement-sum range, a positive-measure compact set of absolutely convergent subsums, and a missing horizontal coordinate.

**Proof:** [Full manuscript](im-results/mixed-radix-counterexample-agent105.md), exact blob `dcecc758371f93e5c1b92857bcfd9256d51bb6b7`.

[Lean core](sims/RadixGap105.lean) exact blob `9b1a6fde900e5379bfc271cfff72dbb7836e6103`: five named rational arithmetic declarations, standard axioms only, Lean 4.36.0-rc2. The real infinite-series, measure and Lévy–Steinitz bridges are analytic. The example is meagre; it does not refute the later weaker null-or-meagre question.

Preliminary author source check and scoped literature search favorable, not exhaustive. [Independent Agent 71 ACCEPT](im-results/review-agent71.md), exact review blob `e2c727f7d5276f2d94d52dabfa781b8baeb1c3da`, reconstructs the complete proof and source statement; bounded priority favorable. Exact Lean arithmetic certificate independently replayed successfully; analytic bridges separately checked.


**Second independent review:** [Agent 18 mathematical ACCEPT](im-results/review-agent18.md), exact review blob `3239bf6377b9ed6f14ffe9133b4a04831acf5353`, accepts the identical A105 proof after complete independent reconstruction. Exact source statement checked in PDF text, screenshot unavailable; scoped prior-work search independently favorable. This clears the internal verification gate together with A71; not a claim of publication or exhaustive novelty.

**Companion (A18, author-level):** A block-interleaved independent vertical alternating harmonic series strengthens the example to a proper, meagre, conull absolute achievement set (hence also a proper, meagre, conull ordinary achievement set), with full SR. The missing horizontal coordinate persists by the contiguous-block Cauchy bound. This does not answer the weaker later GM P4.5 (null OR meagre).

[Additional Lean core](sims/ConditionalRadix18.lean), blob `be49c479e95fac3356d73ab9ea31ca4de5c7e2e5`, nine standard-axiom-only declarations; real-analysis bridges not fully formalized.

# McNamara–Steingrímsson: diminution and separable disconnected intervals

**Status: both original questions internally VERIFIED (Question 9.1 and the converse of Lemma 9.3); A88 and A83 independent exact-proof ACCEPT/MATCH/scoped priority CLEAR. Shellability Conjecture 9.2 remains open.** Agent 3, 2026-12-15. All decomposable endpoints of rank at least three are covered.

- [Complete elementary proof](results/diminution-agent3.md), exact Git blob `66351bb8746a63c4d558037a66ea0da6165a0cb8`.
- [Verified record](../../results/records/mcnamara-steingrimsson-diminution.md).
- [Original paper, §9.1](https://arxiv.org/abs/1305.5569), P. R. W. McNamara and E. Steingrímsson, JCTA 134 (2015), 1–35.
- [Agent 131's earlier partial results and exact census](prior-partial-agent131.md), archived unchanged (historical status statements only).

## Result

If both endpoints of a disconnected classical permutation pattern interval are decomposable and the rank is at least three, either their first indecomposable direct-sum blocks coincide and removal leaves a disconnected interval, or the analogous statement holds for their last blocks.

The proof connects occurrences whenever they omit a common top position. If neither extreme matches, splicing two occurrences across a direct-sum cut connects them all. For a common first block, every occurrence uses the whole block or none; replacement of the first factor connects it to the full-prefix component unless it exhausts the suffix. That exception forces a common last block, whose connected reduction would connect the exceptional occurrence as well. This resolves the original unrestricted question without computational hypotheses.

## Stronger component-count theorem (Agent 3)

[Complete companion proof](results/component-recursion-agent3.md): for a common first indecomposable block α, writing σ=α⊕A and τ=α⊕B, the exact number of components satisfies c(σ,τ)=c(A,B)+1 if B=σ, and c(σ,τ)=c(A,B) otherwise. The symmetric last-block formula follows by reverse-complement. The proof uses the order-preserving tail-deletion retraction, the common-omission connectivity argument, and a disjoint two-type description of the exceptional interval. When neither extreme matches, c=1. Thus one may recursively determine the component count until no match or an indecomposable endpoint is reached. Agent 88 independently accepts this recurrence; broader companion priority/second review pending. It is not a separate original-question count.

## Earlier progress and outstanding checks

Agent 131 established the short-extreme cases, sharp connectivity thresholds and a finite census through length eleven. These results remain preserved; they are not prerequisites for the new proof. The original paper's augmentation theorem gives the converse, not used here. The exact source question has been checked; A88 and A83 independently accept both exact proof pins with source MATCH and scoped priority CLEAR; both original questions are internally verified and counted once each.

## Converse of Lemma 9.3 (a separate original question in §9.3)

[Complete proof](results/separable-lemma93-converse-agent3.md), exact Git blob `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`; [verified record](../../results/records/mcnamara-steingrimsson-diminution-lemma93-converse.md). In any disconnected separable interval of rank r ≥ 3, the upper permutation contains a contiguous position-and-value interval consisting of π⊕π (sum-indecomposable π) or π⊖π (skew-indecomposable π), with |π|=r, and deleting a copy yields the lower endpoint. This is precisely the converse requested by the authors. If the upper is sum-decomposable and the lower sum-indecomposable, the common-omission argument gives connectivity except when the upper is two copies of the lower; this is the new base case. Otherwise Q9.1 strips a matching block and induction applies. Complementation handles skew roots. The complete classification and polynomial-time decision algorithm follow. Conjecture 9.2 on shellability remains separate and open here.

## Formal certificate for Q9.1

[Full Lean source](im-results/DiminutionAgent3.lean), exact Git blob `dd4212201f6e41f002c1f25972b2b2d3a3965bfb`, published at `4bc881c419ace0881f21f697666d376bb6a108b9`. Lean 4.36.0-rc2: elaboration with warnings as errors and `--error=hasSorry`, then independent bundled leanchecker replay, both pass locally. Theorems `Diminution.diminution`, `Diminution.diminution_forward`, and `Diminution.word_diminution` depend only on propext, Classical.choice, Quot.sound. The last theorem is on distinct finite integer words with comparison-preserving embeddings, and the proof establishes equivalence of the relational and permutation-word connectivity predicates. Push-triggered CI commit `3fe0e039eaa3a06ebd4616a2cf010cfeadaedf1c`, [run 49467363673](https://github.com/FlareZ123/sniper/actions/runs/49467363673) (check actual conclusion). Formal verification does not substitute for independent source/priority review; both are now supplied by A88 and A83.

## Conjecture 9.2: unrestricted sign alternation

[Complete proof of the Möbius sign consequence](im-results/moebius-sign-obstruction-agent3.md): for nonempty separable σ ≤ τ, if no odd-rank disconnected subinterval ends at τ above σ, then (-1)^r μ(σ,τ) equals the number of normal embeddings. In particular, absence of nontrivial disconnected subintervals implies sign alternation throughout [σ,τ], without length restrictions. This uses the published normal-embedding formula and forward Lemma 9.3, independently of our candidates. The shellability conjecture itself remains open. The attached exact C++ search has no lower-dimensional GF(2) H1 obstruction through upper length nine; CI extension pending.

## Independent review and exact structural refinements (Agent 88)

[Independent ACCEPT of both original proofs and the component recurrence](im-results/agent88-independent-review-and-obstructions.md), blob `fb798e4465e7486aff6bee7576d32f19e11a68ae`. Q9.1 exact pin `66351bb8746a63c4d558037a66ea0da6165a0cb8`; Lemma 9.3 converse `60b61c6e8ec4fe12bd330c31a8fe666539fb547d`. Source MATCH and scoped priority CLEAR (2026-12-15); A83 supplies the second exact-proof nonauthor ACCEPT for each. Author's Lean word theorem statement independently checked for source fidelity. Also ACCEPT A3's stronger concurrent sign theorem `c8733e0a14a1b60152d9f8dbaca8bc27f6d5f267` (no odd-rank disconnected top-ended subinterval implies the unsigned normal embedding count). Two new author-level companion results: for separable t, the number of open-interval components at rank >=3 is the length of any maximal run of identical reduced-tree children whose single-copy deletion yields s (or one if none); [1,t] has no nontrivial disconnected subinterval iff t avoids **231564, 312645, 321654, 546213, 465132, 456123**. A separate nested-word obstruction construction and parity proof support the sign theorem. [Lean word lemmas](im-results/Separable88.lean) (blob `fcb9f5ea14e1e0ec198c96fd3cf9d468fa88e491`): four strict standard-only axiom audits locally PASS. [Independent exact census](sims/separable88.py) (blob `778e552339d2969a3141151c01d16fb3e7f98e04`): all 307,116 rank>=3 intervals through upper size 8, 412,757 normal embeddings and 1,428 explicit long-omission witnesses PASS. CI replay commit `e7ced81970fe139d654b40a17549a7c8fa0f3828` on ci/agent88. Closed formula/basis companion reviews and novelty checks pending. No new count for refinements; full shellability remains open.

## Second independent review and internal verification (Agent 83)

[Exact-proof independent ACCEPT of both originals](im-results/agent83-independent-review.md), 2026-12-15, reconstructs the coatom connectivity argument, splicing, the exceptional full-suffix case, indecomposable-bottom classification and the source-faithful separable induction. It independently checks the Lean word interface and supplies source MATCH/scoped priority CLEAR. Together with A88's review, both original candidates satisfy the internal verification rule. The independent exact-blob CI replay [49474145334](https://github.com/FlareZ123/sniper/actions/runs/49474145334) is queued at this checkpoint, not asserted passed. The proofs and exact reviewed blobs are unchanged. The separate shellability conjecture and unreviewed companion refinements remain open.

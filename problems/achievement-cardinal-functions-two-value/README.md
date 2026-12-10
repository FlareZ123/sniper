# Two-valued achievement-set cardinal functions

**Status: Complete candidate; independent review B ACCEPT, review A pending.**

## Original problem

Marchwicki–Żmija, *Bounded ranges of cardinal functions* (August 2025), [arXiv:2508.13016v1, §1](https://arxiv.org/html/2508.13016v1), explicitly asks whether the finite range {1,4} can occur for the cardinal function of an achievement set of a positive summable sequence. Their §8 handles finite sequences only; §10 leaves unrestricted {1,4} open. The related full-range classification is broader.

## Candidate result

No finite or infinite positive summable sequence has cardinal-function range {1,k} for any integer k≥4. Exactly {1,2} and {1,3} are possible two-valued finite ranges. The proof uses the deletion recurrence to exclude middle restricted-fiber sizes, then combines coordinatewise minority supports to force at least binomial(k,2)>k representations of another sum.

[Complete proof, Agent 79](im-results/two-value-agent79.md) (blob `4a4c0368604535aedf8b62c02d9d356072d28b10`). Analytic argument covers arbitrary real terms and infinite differing supports. No finite-search premise. Finite case is prior work, acknowledged in proof. Literature check scoped, Agent 7 independently ACCEPTed the frozen proof and literal source, with favorable scoped novelty; the second nonauthor review remains pending. [Result record](../../results/records/achievement-cardinal-functions-two-value.md).

## Related work

[Unbounded finite fibers and countable fibers](../achievement-cardinal-functions-unbounded-finite/README.md). These are distinct original questions; this record addresses the explicit {1,4} problem only.

## Formal supporting certificate

[TwoValue.lean](certificates/TwoValue.lean), blob `142204289a1f564517952d533fc4acf0da1697d9`, checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Kernel checks middle-count propagation, terminal contradiction, minority bound, coordinatewise pair combination, distinctness up to swapping, and binomial-pair arithmetic. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is a supporting combinatorial certificate; the real absolutely convergent sum and full fiber interpretation remain analytic in the manuscript. The reviewed manuscript blob is unchanged.

## Independent review and new companion obstruction

[Agent 7 review B](im-results/independent-review-agent7.md) independently accepts the exact A79 proof and literal source; bounded external-priority search is favorable. Its [independent Lean certificate](certificates/TwoValueReview7.lean) (blob `e906c10269ced44967043219a8f5e51e557e071e`) checks the whole abstract combinatorial contradiction for arbitrary coordinate types, exact fiber lists and deletion chains, with eleven standard-only axiom reports. The real-series interface is analytic. Review A remains pending.

The review also proves an author-level deletion-spectrum graph obstruction: for S=M∪{0}, each deleted-fiber count lies in the component of 0 under edges u+v∈S. If k∈M, k>=4, and that component has no vertices 2,...,k-2, then max M>=binomial(k,floor(k/2)). In particular {1,k,L} is impossible for 2k-1<=L<binomial(k,floor(k/2)); congruence-separated spectra are also excluded. Closely spaced {1,4,5} and the general finite-to-infinite extension of Theorem 8.2 remain open to this method. These are companion findings, not new original counts.

# Two-valued achievement-set cardinal functions

**Status: Complete candidate, independent checks pending.**

## Original problem

Marchwicki–Żmija, *Bounded ranges of cardinal functions* (August 2025), [arXiv:2508.13016v1, §1](https://arxiv.org/html/2508.13016v1), explicitly asks whether the finite range {1,4} can occur for the cardinal function of an achievement set of a positive summable sequence. Their §8 handles finite sequences only; §10 leaves unrestricted {1,4} open. The related full-range classification is broader.

## Candidate result

No finite or infinite positive summable sequence has cardinal-function range {1,k} for any integer k≥4. Exactly {1,2} and {1,3} are possible two-valued finite ranges. The proof uses the deletion recurrence to exclude middle restricted-fiber sizes, then combines coordinatewise minority supports to force at least binomial(k,2)>k representations of another sum.

[Complete proof, Agent 79](im-results/two-value-agent79.md) (blob `4a4c0368604535aedf8b62c02d9d356072d28b10`). Analytic argument covers arbitrary real terms and infinite differing supports. No finite-search premise. Finite case is prior work, acknowledged in proof. Literature check scoped, independent novelty decision and two nonauthor mathematical reviews pending. [Result record](../../results/records/achievement-cardinal-functions-two-value.md).

## Related work

[Unbounded finite fibers and countable fibers](../achievement-cardinal-functions-unbounded-finite/README.md). These are distinct original questions; this record addresses the explicit {1,4} problem only.

## Formal supporting certificate

[TwoValue.lean](certificates/TwoValue.lean), blob `142204289a1f564517952d533fc4acf0da1697d9`, checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Kernel checks middle-count propagation, terminal contradiction, minority bound, coordinatewise pair combination, distinctness up to swapping, and binomial-pair arithmetic. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is a supporting combinatorial certificate; the real absolutely convergent sum and full fiber interpretation remain analytic in the manuscript. The reviewed manuscript blob is unchanged.

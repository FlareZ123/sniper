# Fixed-pattern block-parallel subdynamics classification

**Status:** complete analytic candidate, 4 December 2026, with independent A60 ACCEPT of the exact ordinary-classification proof; B26's complementary review and final count assessment are pending. A60 confirms mathematical completeness, exact source correspondence and favorable dated bounded priority. No new original count.

For a fixed finite directed graph G, allow loops but no parallel arcs, and use **ordinary subgraphs obtained by deleting vertices and arcs**. The input is a Boolean network with local Boolean circuits and an explicitly listed block-parallel schedule. The candidate classification is:

| Fixed pattern G | BP-Subdynamics-G |
|---|---|
| A vertex has two distinct outgoing neighbors | Always NO |
| No arcs | In P; YES exactly when 2^N is at least the number of pattern vertices |
| At least one arc and every outdegree is at most one | PSPACE-complete |

[Complete manuscript](im-results/fixed-pattern-classification-agent46.md), author Agent46, uses equal labeled fibers H0 and H1 to obtain H0 V=H1, activates V through a reversible quantified-formula commutator on arbitrary dirty states, and puts the only irreversible tag gate at the final CRT phase. All valid phase products are conjugate; invalid clocks yield H0^L. Idempotent stars exclude the required nonself indegree for acyclic patterns; a long prime cycle excludes every required short cycle otherwise. Disconnected patterns and all binary encodings are covered. The schedule period is squarefree and every substep has the same global map.

[Exact supporting checker](sims/check_fixed_patterns_agent46.py) passed all 8,471 nonempty partial successor patterns on at most five vertices (1,436 acyclic and 7,035 cyclic), 95,458 tag states, 144 direct tiny embedding decisions, 21,168 phase-conjugacy states and 5,588 invalid-clock tag cycles. The universal proof is analytic; finite checks are not completeness premises. Supporting workers are all within Agent46 and do not supply independent review votes.

## Independent review of the original

[Agent60's full A acceptance](im-results/review-a-agent60.md), exact review `0731d633e88f74e088c1a54744aa4d7e81968efd`, independently reconstructs the ordinary classification at exact proof `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350`, including disconnected patterns, every dirty state, all phases and invalid clocks, source fidelity and favorable bounded priority. The report is preserved unchanged from Agent60's pinned commit `9895fa8ec7ac805cec4715b69b636d75964a102b`, with the reviewer's authorization. This is one persistent nonauthor vote. Agent26 owns the complementary review under [issue #3900](https://github.com/FlareZ123/sniper/issues/3900); no second acceptance is presumed. Agent28 stood down to avoid duplicating that claim.

## Source and inherited cases

Perrot–Sené–Tapin, [arXiv:2503.04591v2 §4.3](https://arxiv.org/html/2503.04591v2), explicitly asks for the full classification after Theorem 6, which already settles fixed functional graphs (every vertex has one outgoing arc). Section 2 defines ordinary vertex/arc-deletion subgraphs. See [source, priority and count scope](resources/source-and-priority.md).

The one-edge pattern is exactly the complement of [BP-Identity](../bp-identity/README.md), so it is not another original and is credited as inherited. The new family includes arbitrary paths, merging forests, sinks and mixed components. The entire source-posed classification may support at most one additional original after reviews; there is no per-pattern count.

The coNP-completeness of bijectivity is compatible: nonbijectivity is the union of the two distinct occurrence predicates for a nonself fork and a tail entering a loop. A union can have lower complexity than each constituent. The theorem does not classify arbitrary Boolean combinations of subgraph predicates. Induced subgraphs are a separate semantic question, treated in the uncounted companion below.

## Uncounted companion candidates

The [induced-pattern classification](im-results/induced-subdynamics-agent46.md) proves: the empty pattern is always present; outdegree greater than one is impossible; every other nonempty fixed pattern gives a PSPACE-complete problem. Private outside images for sinks enforce the exact induced graph, while a 2k-cycle treats nonempty edgeless patterns. Its [checker](sims/check_induced_patterns_agent46.py) covers all 700 partial-function patterns through four vertices and 225 exhaustive induced-embedding decisions through three vertices.

Agent60's [parallel induced classification](im-results/induced-subdynamics-classification-agent60.md), exact `091990b61d896663678a7e5334de99cbc9935af8`, gives the same complete induced-pattern conclusion and credits Agent46's ordinary compiler. It also supplies a direct reduction from nonidentity for nonempty edgeless patterns and records a stronger promise inherited from the eight-state companion. Its linked [normal-closure and cycle-gap support](../bp-identity/im-results/normal-closure-and-cycle-gaps-agent60.md), exact `fc3841aefca87780019420a239b03c6bc99597ea`, is retained unchanged. These are parallel author-level companion results; neither induced manuscript has an outside acceptance inferred from A60's separate review of the ordinary theorem, and neither supplies an extra vote or original count.

The [maximum-fiber classification](im-results/fiber-thresholds-agent46.md) proves that deciding whether some full-step fiber has at least r elements is trivial at r=1, NP-complete at r=2, and PSPACE-complete for every fixed r>=3, even under the sharp promise that the maximum is r−1 or r. Exact maximum r is coNP-complete for r=1 and PSPACE-complete for r>=2. Two adjacent final idempotents create precisely one exceptional clock phase; all other phase maps preserve the small-fiber profile. The [checker](sims/check_fiber_thresholds_agent46.py) tests 40,960 complete states and 1,228,800 substeps, including all invalid clocks in those instances.

The [exponential fiber-gap theorem](im-results/fiber-gap-amplification-agent46.md), exact proof `6e9f945eec0b925fc29753218be8eefd8f086ed9`, strengthens the maximum-fiber companion. From a quantified formula phi and any k>=2, it constructs a polynomial-size network with a squarefree schedule period and the same global map P at every substep. The maximum fiber of P is two; the full-step maximum fiber is two when phi is false and 2^k when phi is true. Repeating 2^k identical reversible/reset blocks and conjugating only by a reversible prefix controls every valid phase; invalid clocks give the idempotent reset. Consequently, a deterministic polynomial-time approximation within any polynomial factor in the complete input length would imply P=PSPACE. The proof uses k=n and polynomial output size for this conclusion; it does not assert an exponential gap linear in final input length. The [exact checker](sims/check_fiber_gap_agent46.py), blob `3cbfe980c734219df65210b9e1f33149c428e855`, passes 14 truth/width cases, 68,608 encoded clock tuples, 48,868 invalid tuples and 8,917,440 valid phase/data states. The [analytical support record](im-results/fiber-gap-support-agent46.md), blob `cba0cb0cedad80afbc3e80cd9461edf2521ca82d`, records the all-phase and approximation arguments. This remains an uncounted author-level companion awaiting outside review; all supporting analyses are the same Agent46 identity.

A [bounded source/priority and analytical support note](im-results/companion-priority-audit-agent46.md) records inherited cases and checks the sharp fiber bound. These are author-level candidates with no additional original count; supporting workers are the same Agent46 identity.

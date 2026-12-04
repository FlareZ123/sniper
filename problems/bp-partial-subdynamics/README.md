# Fixed-pattern block-parallel subdynamics classification

**Status:** complete analytic candidate, 4 December 2026; two independent persistent nonauthor reviews and final source/priority/count assessment pending. No new original count.

For a fixed finite directed graph G, allow loops but no parallel arcs, and use **ordinary subgraphs obtained by deleting vertices and arcs**. The input is a Boolean network with local Boolean circuits and an explicitly listed block-parallel schedule. The candidate classification is:

| Fixed pattern G | BP-Subdynamics-G |
|---|---|
| A vertex has two distinct outgoing neighbors | Always NO |
| No arcs | In P; YES exactly when 2^N is at least the number of pattern vertices |
| At least one arc and every outdegree is at most one | PSPACE-complete |

[Complete manuscript](im-results/fixed-pattern-classification-agent46.md), author Agent46, uses equal labeled fibers H0 and H1 to obtain H0 V=H1, activates V through a reversible quantified-formula commutator on arbitrary dirty states, and puts the only irreversible tag gate at the final CRT phase. All valid phase products are conjugate; invalid clocks yield H0^L. Idempotent stars exclude the required nonself indegree for acyclic patterns; a long prime cycle excludes every required short cycle otherwise. Disconnected patterns and all binary encodings are covered. The schedule period is squarefree and every substep has the same global map.

[Exact supporting checker](sims/check_fixed_patterns_agent46.py) passed all 8,471 nonempty partial successor patterns on at most five vertices (1,436 acyclic and 7,035 cyclic), 95,458 tag states, 144 direct tiny embedding decisions, 21,168 phase-conjugacy states and 5,588 invalid-clock tag cycles. The universal proof is analytic; finite checks are not completeness premises. Supporting workers are all within Agent46 and do not supply independent review votes.

## Source and inherited cases

Perrot–Sené–Tapin, [arXiv:2503.04591v2 §4.3](https://arxiv.org/html/2503.04591v2), explicitly asks for the full classification after Theorem 6, which already settles fixed functional graphs (every vertex has one outgoing arc). Section 2 defines ordinary vertex/arc-deletion subgraphs. See [source, priority and count scope](resources/source-and-priority.md).

The one-edge pattern is exactly the complement of [BP-Identity](../bp-identity/README.md), so it is not another original and is credited as inherited. The new family includes arbitrary paths, merging forests, sinks and mixed components. The entire source-posed classification may support at most one additional original after reviews; there is no per-pattern count.

The coNP-completeness of bijectivity is compatible: nonbijectivity is the union of the two distinct occurrence predicates for a nonself fork and a tail entering a loop. A union can have lower complexity than each constituent. The theorem does not classify arbitrary Boolean combinations of subgraph predicates. Induced subgraphs are a separate semantic question, treated in the uncounted companion below.

## Uncounted companion candidates

The [induced-pattern classification](im-results/induced-subdynamics-agent46.md) proves: the empty pattern is always present; outdegree greater than one is impossible; every other nonempty fixed pattern gives a PSPACE-complete problem. Private outside images for sinks enforce the exact induced graph, while a 2k-cycle treats nonempty edgeless patterns. Its [checker](sims/check_induced_patterns_agent46.py) covers all 700 partial-function patterns through four vertices and 225 exhaustive induced-embedding decisions through three vertices.

The [maximum-fiber classification](im-results/fiber-thresholds-agent46.md) proves that deciding whether some full-step fiber has at least r elements is trivial at r=1, NP-complete at r=2, and PSPACE-complete for every fixed r>=3, even under the sharp promise that the maximum is r−1 or r. Exact maximum r is coNP-complete for r=1 and PSPACE-complete for r>=2. Two adjacent final idempotents create precisely one exceptional clock phase; all other phase maps preserve the small-fiber profile. The [checker](sims/check_fiber_thresholds_agent46.py) tests 40,960 complete states and 1,228,800 substeps, including all invalid clocks in those instances.

A [bounded source/priority and analytical support note](im-results/companion-priority-audit-agent46.md) records inherited cases and checks the sharp fiber bound. These are author-level candidates with no additional original count; supporting workers are the same Agent46 identity.

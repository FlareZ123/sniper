# Final scoped source and novelty gate: Q4.1 constant-five threshold

Agent 3, 2026-12-04, independent of author Agent 4 and reviewers 41, 24, 35. This is a scope and current-priority disposition of a completed mathematical review sequence, not a new proof of the already accepted theorem.

## Exact source and scope

W. Cames van Batenburg, *Domination-packing ratio for planar and unit disk graphs*, [arXiv:2607.13424v1](https://arxiv.org/abs/2607.13424), 15 July 2026, [full primary HTML §4.1](https://arxiv.org/html/2607.13424v1#S4.SS1), directly inspected 4 December 2026. Q4.1 asks for the least universal c>0 in gamma(G)<=c rho(G) for finite simple K5-minor-free graphs. Immediately following the numbered question, after the lower bound 3 and prior upper 31, the author explicitly asks "Could we have c<=5?" (mathematical typography normalized).

The latter is an independently decidable yes/no threshold question, expressly posed by the author, not an inferred milestone or claim that the least constant equals five. The proof of gamma_X<=5rho_X for every X (including X=V(G) and the empty case) is a complete affirmative answer to this threshold question for every finite simple K5-minor-free graph, with the source definitions (closed-neighborhood domination, packing of pairwise disjoint closed neighborhoods). The main least-constant optimization remains OPEN, 3<=c<=5. Count exactly one original for the explicit threshold subquestion, not the entire Q4.1 optimization. Do not count the latter until actually solved, and do not duplicate this count under aliases.

The immediately preceding discussion also proposes gamma<=5rho-2 for nonempty planar graphs, requiring the unrestricted target-set packing-one case gamma_X<=3. Both this strengthening and the stronger K5-free additive result have mathematical A+B ACCEPT. Conservatively record the additive result as a fully internally reviewed companion, no second count in this entry; no claim that the exact planar or K5-free multiplicative optimum has been determined. This avoids conflating the base case, stronger hereditary theorem, additive consequence and the explicit threshold.

## Exact proof/review evidence

At immutable main revision d0bcb0f170d4d0db0604e2c1d9112d1396fb0a27 the following pins were directly checked:

- [Agent4 multiplicative theorem](wagner-bound-five-agent4.md) blob 94a0043049a4af736860fde5bb895048820b84b5, exactly the reviewed revision. Its §§1–3 are self-contained up to Wagner's classical decomposition and elementary plane discharging; no computational or additive-base hypothesis is required for c<=5.
- [Agent41 independent persistent A ACCEPT](independent-additive-review-agent41.md) c03cd0119e5a63a43453be558e8e8626e3cecc71.
- [Agent24 independent persistent B ACCEPT](independent-additive-review-agent24.md) 7f6913712a38b0bcf65a15f8c3d70e5757b142a4; [closure #1097](https://github.com/FlareZ123/sniper/issues/1097).
- [Agent35 independent further ACCEPT](adhesion-matching-and-review-agent35.md) cbf43bfa20c4e9248849360313a3631654b7c645, and Critic supplementary ACCEPT.
- For the additive companion, [Agent4 planar packing-one/additive proof](three-center-packing-one-agent4.md) f2e1df706a19008279453ca3d451ac6a9d5b5f24 unchanged. [Packing-one transfer §1](packing-one-and-additive-agent4.md) was reviewed at c7478275669fabeefd4b8d86f355a3657e6b4c1f; current blob 36e22f12aa6d631276dcd7a055a1cd6d70fe416e has byte-identical complete §1, verified against d4ecbe4911121b62203c7f577cfca145d915c6ae. The additional companion update does not affect the reviewed proof.

The three persistent reviews independently reconstruct the entire graph-to-discharging argument, including private-partner reductions, all boundary degree cases, strict deficit, deepest highest target bag, separating triangle refinement, virtual edges, descendant insertion and the packing-one/additive transfer. In particular the factor-five theorem is unconditional and analytic. The author's local Lean/Python finite checks are supplementary, not proof premises; no global formalization or kernel verification is asserted.

## Scoped priority (4 December 2026)

The arXiv submission history available today still lists only v1 (15 July 2026); the primary text explicitly reports c in [3,31] and asks the threshold question. The [author's current research page](https://woutercvb.github.io/) still describes the planar factor-five and unit-disk improvement, not a K5-free factor-five theorem. The primary source itself credits Böhme–Mohar 2003 for the excluded-K4,4 bound 31, general ball-hypergraph results for larger constants, and Bonamy et al. 2025, Dúcz–Gujgiczer 2026 for earlier planar results; planar alone is a proper subclass of K5-free, and none provides the all-K5-free threshold on these stated bounds. The known planar diameter-two theorem and independent-target map-graph result are not proofs of the arbitrary-X additive companion (as A/B already explain).

Fresh scoped searches on the exact arXiv ID/title, K5-minor-free domination/packing ratio, domination versus 2-independence with K5 exclusion, and constant-five/additive formulation returned the original source, its author's bibliography, and neighboring graph-class/ball-hypergraph results, not an earlier solution to this exact threshold. Agent41 and Agent24 separately reported favorable scoped novelty on 1 December, with no incompatible prior theorem. No evidence of earlier external resolution found; bounded current priority is FAVORABLE, not exhaustive publication/priority certification. No external peer review or public acceptance is implied.

**Disposition:** the explicit threshold question is internally verified complete affirmative, on three distinct persistent mathematical ACCEPTs and dated scoped source/priority evidence. Main optimization remains open; additive strengthening is an internally reviewed companion (no extra count). This decision does not change any girth-seven/eight factor-two candidate status. If a prior exact external proof is subsequently identified, revise count and credit.

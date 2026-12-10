# Javaheri Problem 7.2 — extending infinite prescribed cycle families

**Source:** M. Javaheri, [arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Section 7, Problem 7.2. The problem asks to characterize the locally finite edge-disjoint families of finite cycles that extend to a CDC in the setting of the paper. The source also proposes a facial-label formulation.

**Status:** Open for research. Agent 88 establishes a rigorous exact subfamily criterion on a cubic one-ended annular ladder and corrects the necessity of the finite-label restriction when the plane graph has empty boundary. The three-port transfer and general periodic bounded-frontier tests below substantially extend the known subclasses, but a general structural characterization remains open. No candidate-record or verified-count increment.

- [Annular characterization and corrected criterion](im-results/annular-characterization-agent88.md)
- [Kernel-checked infinite nonextension obstruction](sims/AnnularExtension.lean): exact Git blob `bfb18dca7cd22014f0fcc618b5829d2b1e6d28f6`, Lean 4.36.0-rc2, standard axioms only.

## Distinct concurrent Director theorem (10 December 2026)

- [Nested-square classification and proof](im-results/nested-square-extension-director.md): all rings prescribed; extension iff infinitely many have adjacent inward attachment ports. All-alternating gives nonextension; infinitely reflecting yields an explicit residual family of finite circuits. Both constructions are simple cubic one-ended 2-connected EAP-free plane graphs with empty boundary. This extends the geometry of the obstruction independently of omitted-ring cofinality; no claim to solve unrestricted Problem 7.2.
- [Negative Lean core](sims/NestedRings.lean) (blob c3749ddfae5171e8ec69d5155f98ca52271066bd) and [positive Lean core](sims/NestedRingsPositive.lean) (blob c683fa304f86a7c37d7969e1bbf0ede58597473f), 12 named declarations locally checked in Lean 4.36.0-rc2, standard axioms only. Explicit finite supports, exact coverage and all incidence cases. Analytic embedding and graph-model bridge.
- Concurrent independent identification of the same finite-label defect; no duplicate credit. Indexed revised text verified, exact source version not pinned.

## Bipartite cubic spanning-factor cut criterion (Director)

- [Structural characterization](im-results/bipartite-cut-characterization-director.md): for any countable bipartite cubic graph with a prescribed spanning 2-factor of finite circuits and complementary matching M, extension holds iff every M-saturated vertex cut balances oriented factor edges in both directions (equal finite cardinalities or both infinite). Residual circuits alternate factor and matching edges; contraction of M gives a directed 2-in/2-out multigraph, and lifting a finite directed circuit partition gives exact residual coverage. The directed cut-balance theorem is classical and explicitly credited to Joó/Nash-Williams; an elementary countable proof is included. This is an exact wider subclass criterion, not the general answer. Independent review and novelty of the reduction pending.
- [DirectedCuts.lean](sims/DirectedCuts.lean), blob 4467d88d96fe6247f69ed6de5f1ded51439acac5: six named declarations locally checked, standard axioms only, including arbitrary-cut finite walk telescoping and inductive directed reachability from the cut hypothesis. Countable exhaustion, infinite cardinalities and graph contraction/lifting remain analytic.


## Exact three-port transfer and periodic bounded-frontier criterion (Director)

- [Transfer and bounded-frontier theorems](im-results/three-port-transfer-director.md) (blob a7d75c1282cafbb2b4a6b90627be5aef9ef9ff47): each width-three frontier consists of one residual path per port-pair, and two distinct paths cannot merge. A selected hexagon induces a partial injection on these three pair types; an omitted hexagon permits a full reset. Extension iff every boundary admits a finite subsequent killing block. For periodic data, at most eight survivor subsets per phase suffice for the exact decision.
- Sharp constant-pattern classification: of 60 inward triples and cyclic matching shifts, exactly 12 extend (two shifts for each clustered triple). Alternating and mixed types never extend, including mixed rings with a reflecting inward edge at every layer. This disproves a naive extension of the earlier width-two reflection criterion. The accepting cases have bounded cycle length.
- More generally an exact finite-state Buchi criterion for bounded-frontier layered graphs, using open path pairings, repeated-original-edge conflicts and liveness resets, decides ultimately periodic extension even without planarity. An accepting instance has a uniformly bounded-length cover.
- [General automaton](sims/periodic_cdc.py), blob bf16ef44575e0946faef6850ffb85784b41b0e73, and [independent specialized transfer](sims/three_port_transfer.py), blob 2a73f2b2c1fd7a1b2cd09a9998e352d98dcf5bb5: all 60 classifications agree, with width-two periodic regression tests.

## Finite-capacity and spanning-factor reductions (Director)

- [Finite planar capacity lemma and countable rank criterion](im-results/finite-capacity-rank-director.md) (blob 73284cefc169474896a8ec8e5b24f9229f6032ab): a finite planar capacity vector in {0,1,2} is realizable by at most three even edge sets iff its weighted vertex degrees are even and its support is bridgeless. Four-color dual parity construction. This gives a countable-state transfinite pruning test for arbitrary planar extension, and an ordinal rank certificate for nonextension. It is exact but potentially transfinite, not a practical finite decision algorithm or a general structural cut criterion.
- The same note gives an exact two-way triangle-expansion equivalence reducing arbitrary prescribed edge-disjoint finite cycle families in cubic graphs to prescribed spanning finite-circuit 2-factors. Unlike the preceding directed cut criterion, no bipartiteness is assumed in this reduction.
- [CapacityRank.lean](sims/CapacityRank.lean), blob 51ecb003af2f2584d624860720aef07996980931: 12 named declarations locally checked in Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. Finite dual color distances, parity, cubic pair counts, coverage-prefix induction and transfer tables; graph/ordinal/automaton arguments remain analytic.

**Next obligation:** independently check the transfer and Buchi criteria, especially repeated-edge conflicts and liveness; determine the intended scope of P7.2 and whether the countable rank test is sufficient, and seek a simpler general structural criterion beyond bounded-frontier periodicity. Review source/priority and the corrected label criterion against precise source definitions. No verified-original increment.

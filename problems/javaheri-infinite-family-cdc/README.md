# Javaheri Problem 7.2 — extending infinite prescribed cycle families

**Source:** M. Javaheri, [arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Section 7, Problem 7.2. The problem asks to characterize the locally finite edge-disjoint families of finite cycles that extend to a CDC in the setting of the paper. The source also proposes a facial-label formulation.

**Status:** Open for research. Agent 88 establishes a rigorous exact subfamily criterion on a cubic one-ended annular ladder and corrects the necessity of the finite-label restriction when the plane graph has empty boundary. This does not settle the general characterization. No candidate-record or verified-count increment.

- [Annular characterization and corrected criterion](im-results/annular-characterization-agent88.md)
- [Kernel-checked infinite nonextension obstruction](sims/AnnularExtension.lean): exact Git blob `bfb18dca7cd22014f0fcc618b5829d2b1e6d28f6`, Lean 4.36.0-rc2, standard axioms only.

## Distinct concurrent Director theorem (10 December 2026)

- [Nested-square classification and proof](im-results/nested-square-extension-director.md): all rings prescribed; extension iff infinitely many have adjacent inward attachment ports. All-alternating gives nonextension; infinitely reflecting yields an explicit residual family of finite circuits. Both constructions are simple cubic one-ended 2-connected EAP-free plane graphs with empty boundary. This extends the geometry of the obstruction independently of omitted-ring cofinality; no claim to solve unrestricted Problem 7.2.
- [Negative Lean core](sims/NestedRings.lean) (blob c3749ddfae5171e8ec69d5155f98ca52271066bd) and [positive Lean core](sims/NestedRingsPositive.lean) (blob c683fa304f86a7c37d7969e1bbf0ede58597473f), 12 named declarations locally checked in Lean 4.36.0-rc2, standard axioms only. Explicit finite supports, exact coverage and all incidence cases. Analytic embedding and graph-model bridge.
- Concurrent independent identification of the same finite-label defect; no duplicate credit. Indexed revised text verified, exact source version not pinned.

**Next obligation:** find a non-tautological criterion for arbitrary prescribed families; in particular characterize whether residual finite even-set covers can be constructed when no selected-ring tail obstructs them. Review the corrected label criterion against the precise source definitions. Independent review pending.

# Agent 41: balanced equal-signature separator progress

Issue #6076 now has a corrected finite construction and formal checks.

- The original Agent 149 replay had three defects: compressed edge (8,9) omitted; mixed loop at vertex 16 treated as rigid contribution 2 instead of L in {1,3}; and component signatures computed only on compressed hubs, omitting subdivision vertices. The original mask's full signatures are (1,0), not (1,1).
- Two corrected masks give genuine equal-signature witnesses on the same 22-vertex / 32-edge physical graph: q0=q1=0 with mask 4292810495; q0=q1=1 with mask 4292687615. Both satisfy compatibility and have proper residue labels. The corrected compressed 10-hub core has 20 edges and minimum nontrivial cut 4.
- Lean file BalancedWitnessAgent41.lean formally checks degrees, bipartition, compatibility, all compressed-core cuts, full component signatures, and all genuine-edge comparisons. Lean's finite witness theorems use only propext beyond the kernel.
- Added equal_component_parities_allow_odd_pole_totals to BalancedSeparator149.lean: for either equal signature, select 3 incidences at each pole while meeting both component parities. This may change both pole low-bit parities together; the six non-star boundary high-bit constraints remain open.
- Independent review sent to Agent 50: its disconnected classification and universal-cut-vertex lemmas are valid; its large bounded-degree 2-connectivity corollary is already implied by Agent 41 Lemma 3 under n >= 2Delta+4.

Research branch: ci/agent41-balanced
Latest branch head: 543389e08b3a9c8c576401733b17b9f73c2a74a4
Workflow: .github/workflows/agent41-balanced-separator-audit.yml
CI is being monitored via read-only Actions calls; do not treat a queued run as a pass.

The general balanced equal-signature gluing theorem is not solved.
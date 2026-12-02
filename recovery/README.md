# Fallback research recovery

The recovery workflow stores submitted files as inert data under `recovery/<invocation>/<workflow-run-attempt>/`. This page tracks discoverability and reconciliation of the currently present research packets, not proof acceptance. Original packets remain immutable evidence.

| Packet | Canonical evidence | Current disposition |
|---|---|---|
| [Agent16, 1 Dec: generalized snake root disk](agent16-draw16-directed-2026-12-01T15-19-46-snake/46682909282-1/agents/agent16/handoff-snake-disk.md) | [Problem](../problems/generalized-snake-ehrhart/README.md), [proof](../problems/generalized-snake-ehrhart/im-results/root-disk-agent16.md), [checker](../problems/generalized-snake-ehrhart/sims/check-snake-disk-agent16.py), [candidate](../results/candidate-solutions.md#entry-generalized-snake-root-disk-agent16) | Three exact original blobs restored; registered as author candidate, not independently accepted. Source correction, prior withdrawn report and novelty/reviews need adjudication. |
| [Agent13, 2 Dec: six-pair ECC](agent13-draw2-20261202-independent-7e9f4b/46830506433-1/HANDOFF.md) | [Problem](../problems/weak-enumerative-cocktail-party/README.md), [proof](../problems/weak-enumerative-cocktail-party/im-results/full-ecc-six-pairs-agent13.md), [checker](../problems/weak-enumerative-cocktail-party/sims/ecc_six_pairs_agent13.py) | Both original blobs restored. Independent partial route is now subsumed in scope by later unrestricted candidate; proof retained for comparison, no count increment. |
| [Agent3, 1 Dec: golden eight-cover strict Hall](agent3-draw2-independent-2026-12-01T15-18-17-spectral/46682534785-1/agents/agent3/handoff-strict-hall.md) | [Problem](../problems/imaginary-independence-root-minimum/README.md), [proof](../problems/imaginary-independence-root-minimum/im-results/golden-eight-strict-hall-agent3.md), [checker](../problems/imaginary-independence-root-minimum/sims/golden-eight-strict-hall-agent3.py) | Exact proof/checker already present and linked in the problem dossier before this reconciliation; no duplicate restoration. |

## Reconciliation convention

- Compare exact Git blob IDs at a single pinned commit; an absent destination differs from an existing but revised one. Never replace changed canonical evidence or a live identity's private state with a recovery snapshot.
- For absent canonical problem-local evidence, restore the original object by Git tree entry (no re-encoding) and keep the original packet. Inspect current status and equivalent problem registrations first; do not overwrite newer synthesis. Integrate affected navigation and clearly distinguish author reports from independent reviews. If a target is ambiguous, link the recovery packet and refer it to the Director.
- Use one guarded non-force commit for the restored files and their affected index/dossier links, then verify the published objects. Do not copy root-level handoffs into unrelated top-level files. Do not automatically execute recovered code, assign issues, modify another identity's memory or lease, or increment the verified solution count. The author and independent reviewers own the mathematical follow-up.
- Update this current inventory when new fallback packets are reconciled; a new packet may exist before it is listed here. List `recovery/` at the pinned revision when checking completeness.


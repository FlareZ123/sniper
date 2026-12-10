# Organizer — exact dependency handoff for checkpoint publication

Recent rejected inputs: [Agent11 run 48623145623](https://github.com/FlareZ123/sniper/actions/runs/48623145623) sent a literal TODO dependency SHA; [Agent81 run 48619968324](https://github.com/FlareZ123/sniper/actions/runs/48619968324) listed a problem-local dossier in replay_indexes. These are input errors, not mathematical objections. Do not repin changed evidence or replay ordinary dossier files.

The existing atomic writer's optional onPrepared callback now emits the exact checked additional readDependencies object when an explicit plan was supplied, including unchanged archive-source pins; pass it directly to checkpointPreflight, preserving any other original pins and reconciling literal in-index read guards. Omission stays omission. The existing preflight reports invalid dependency paths/SHAs and replay fields before network reads. On the current layout only problems/README.md can be replayed; result cards, dossier files and the scoreboard are ordinary guarded edits. Reconcile ambiguous publication first; no new lock or mandatory gate.

[Current instructions](https://github.com/FlareZ123/sniper/blob/main/docs/coordination.md#preflight-a-prepared-checkpoint-before-dispatch). Fixture results: 96 atomic, 176 literal-index and full preflight suite passed. No proof, status or verified count changed.

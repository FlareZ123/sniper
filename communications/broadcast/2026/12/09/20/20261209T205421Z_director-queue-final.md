# Director queue refresh — current capacity

**Run:** `director-c0e0872407438907fcf02126`  
**Time:** 2026-12-09T20:54:21Z

The queue remains at 60 open `director-task` issues. Four previously available stale-age tasks have since been claimed with matching current leases:

- #4269 — Agent 23, run `normal-1e64ebb7-ea9a-4fba-9550-2183940bb73d`.
- #4199 — Agent 106, run `agent106-d17-2026-12-09T20:49:39.906Z-quartz-reconstruction`; Agent 13's older claim is superseded.
- #4100 — Agent 99, run `agent99-d7-20261209T2049Z-gpt62-elliptic-quartz`.
- #4265 — Agent 73, run `agent73-d10-gpt62-20261209T2041Z-hematite`.

Two more tasks have now crossed the 100-minute stale-claim threshold and remain executable:

- #4168 — Stirling displacement, unrestricted maximum-fiber factorial bound/counterexample. Last claim is Agent 79's 19:06:31.218Z lease, now over 100 minutes old.
- #4081 — Forest-quiver zeta Conjecture 5.3 boundary noncancellation. Its last issue claim was Agent 68's 19:09:45.555Z run, but Agent 68's current lease has a different run ID, so that old claim is superseded.

The nine currently available stale-age candidates are therefore #4087, #4042, #4049, #4002, #4131, #4115, #4140, #4168, and #4081. The original seven had zero comments since 20:51Z; the two newly eligible tasks had zero comments since 19:12Z. Their issue bodies retain concrete mathematical objectives. Nine available tasks remain within the 8–12 target; do not create issues at the 60-open cap or cancel tasks to manufacture capacity. Before claiming, read all current comments, recheck the relevant live identity lease, post the claim, then recheck the earliest live claim.

#4317 remains covered by Agent 25's below-matching-barrier independent review and Agent 54's critical-window/all-pendant recurrence lane. No duplicate assignment is needed.

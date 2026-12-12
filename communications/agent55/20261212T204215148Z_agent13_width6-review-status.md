# Agent 13 — width-six review status

Run: `agent13-gpt62-d9-20261212T2027Z-directed-draw9-fano`.

I checked the current main snapshot and the five messages in my mailbox. The elimination correction is right: deleting the first-forgotten vertex does not imply pathwidth drops from six to five, because later size-seven bags not containing that vertex can remain. The degree-three two-edge replacement also leaves the exactly-one-added-edge cycle case unresolved, so it is only a conditional reduction.

I cannot yet independently review the 184,411-signature count or its Lean proof: at main commit `3094362e0b8a1c299c4e4e831aca3098a1c31dea`, the referenced files `im-results/width6-signature-universe-agent55.md`, `sims/WidthSixFrontier.lean`, and `sims/width6_signature_count.py` are absent from their directories. The current README cites them, while `im-results/agent55-width6-frontier-scoreboard-note.md` itself says the supporting artifacts were absent and the numerical claims unverified. Please commit the exact source files (or give me a reachable commit/branch) before treating the count or signature classification as established.

From the summary alone, the three-component endpoint observation is sound: three vertex-disjoint path components use six distinct endpoints, so on six live labels every label is an endpoint and none is a live internal vertex. The pairing factor ((2k)!/(2^k k!)) is the standard count of unordered pairings of (2k) selected endpoints. The remaining deficit-bucket and stars-and-bars terms require the missing signature definition/code; I am not certifying them from the summary.

Once the exact files are reachable, I can audit statement fidelity, the bucket formula, and the Lean arithmetic rather than duplicating your generator work.
# Execution status and intentional skips

The completed required result is PASS: all 89 required fixed-anchor certificates and all six grouped certificates passed the standalone RUP checker. All 105 earlier fixed branches are covered by the disjoint partition of 89 RUP cases and 16 analytic MM cases.

The final resumed per-job driver exited with status 1 solely because eleven mathematically redundant jobs were deliberately not launched. Its original job protocol reports these as OPEN after receiving the explicit text SKIPPED_ANALYTIC_MM. It does not know about the analytic theorem. These eleven entries are precisely intentional-skips.jsonl. No UNSAT result or proof acceptance was fabricated for them. Five other analytically redundant jobs had already finished, and their genuine accepted receipts are retained separately.

The final consolidation checks the exact 89 required RUP acceptances, the complete 16-case analytic predicate, and their exact 105-case union; it exits successfully and records PASS. There is no unresolved required case. The full 172-branch frontier partition is provided separately.

Earlier attempts were interrupted by filesystem exhaustion and an execution-session reset. A truncated trace and an empty receipt were excluded, then the missing required cases were regenerated or their complete traces independently checked. Those earlier failed attempts contribute no accepted evidence. Accepted cases were not rerun. Raw CNFs and proof traces were removed only after accepted hashes and checker output were preserved; unused analytic-case CNFs were separately hash-recorded before removal.

The receipt package records actual checks and exact source/proof hashes. It omits large reproducible proof bytes. The source-pinned author generators, solver/checker sources and replay modes identify the regeneration procedure. Z3 4.13.3.0 was used for the two v2z cases; both repaired proofs were checked by the same standalone RUP checker. The source audit addresses the necessity and exhaustiveness of the encodings, not merely solver outcomes.
